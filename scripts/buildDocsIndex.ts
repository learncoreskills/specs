/**
 * Publish-time index generator (029-independent-deployment T052, US4 — mirrors blog/scripts/
 * buildIndex.ts's Decision 6: relocate, don't reimplement). Walks this repo's own
 * docs/product/*.md, docs/architecture/*.md, and docs/architecture/decisions/*.md (the same two
 * explicit patterns app/apps/web/src/content/loadNarrativeDocs.ts uses today, per its own comment
 * about globstar ambiguity), computes each entry's id/title the same way
 * loadNarrativeDocs.ts's idFromPath/extractTitle used to at framework build time, and emits a
 * ContentIndex (contracts/content-index-contract.md §1) at dist/index.json, alongside a copy of
 * each source .md file so contentUrl resolves once this dist/ is published to distrib/docs/
 * (ci-cd.yml). Per contracts/content-index-contract.md §1, docs entries have no date/summary.
 *
 * Run as: node --experimental-strip-types scripts/buildDocsIndex.ts
 * Reads: docs/product/*.md, docs/architecture/*.md, docs/architecture/decisions/*.md
 * Writes: dist/index.json, dist/<id>.md (one copy per doc)
 */
import { copyFileSync, mkdirSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { resolve } from "node:path";
import { fileURLToPath } from "node:url";

const rootDir = fileURLToPath(new URL("..", import.meta.url));

export type DocsCategory = "product" | "architecture";

export interface DocsSourceFile {
  category: DocsCategory;
  /** Absolute path to the source .md file. */
  path: string;
  /** Category-prefixed id (idFromFilename's output), precomputed here so callers never need to
   *  re-derive a filename from `path` themselves. */
  id: string;
}

/** Ported unchanged from app/apps/web/src/content/extractTitle.ts (Decision 6). */
export function extractTitle(markdown: string, fallback: string): string {
  const match = /^#\s+(.+)$/m.exec(markdown);
  return match?.[1]?.trim() ?? fallback;
}

/** Ported unchanged from app/apps/web/src/content/loadNarrativeDocs.ts's idFromPath (Decision 6):
 *  the spec folder/category-prefixed id used as the stable /docs/:id URL segment (FR-012). */
export function idFromFilename(filename: string, category: DocsCategory): string {
  const withoutExtension = filename.replace(/\.md$/, "");
  return `${category}-${withoutExtension.toLowerCase()}`;
}

function mdFilesIn(dir: string): string[] {
  return readdirSync(dir).filter((filename) => filename.endsWith(".md"));
}

/** Same two explicit patterns loadNarrativeDocs.ts walks today: docs/product/*.md,
 *  docs/architecture/*.md, and docs/architecture/decisions/*.md — not a single recursive glob,
 *  so the top-level ARCHITECTURE.md and the decisions/*.md files are both unambiguously included
 *  regardless of globstar edge-case behavior (same rationale as the original comment). */
export function collectDocsSourceFiles(docsDir: string): DocsSourceFile[] {
  function entriesFor(dir: string, category: DocsCategory): DocsSourceFile[] {
    return mdFilesIn(dir).map((filename) => ({
      category,
      path: resolve(dir, filename),
      id: idFromFilename(filename, category),
    }));
  }

  return [
    ...entriesFor(resolve(docsDir, "product"), "product"),
    ...entriesFor(resolve(docsDir, "architecture"), "architecture"),
    ...entriesFor(resolve(docsDir, "architecture", "decisions"), "architecture"),
  ];
}

export interface ContentEntry {
  id: string;
  date?: string;
  title: string;
  summary?: string;
  contentUrl: string;
}

export interface ContentIndex {
  entries: ContentEntry[];
  generatedAt: string;
}

/** Builds the ContentIndex for the docs area — contracts/content-index-contract.md §1: no
 *  `date`/`summary` fields for docs entries. `contentUrl` is relative ("<id>.md"): once dist/ is
 *  published to distrib/docs/, the framework resolves it against /docs/, matching where
 *  index.json itself lives. No ordering guarantee is made here (§2 — docs ordering is unchanged
 *  by this feature); entries are emitted in directory-listing order, product before architecture,
 *  matching loadNarrativeDocs.ts's existing concatenation order. */
export function buildContentIndex(docsDir: string): ContentIndex {
  const entries: ContentEntry[] = collectDocsSourceFiles(docsDir).map(({ id, path }) => {
    const content = readFileSync(path, "utf-8");
    return {
      id,
      title: extractTitle(content, id),
      contentUrl: `${id}.md`,
    };
  });

  return { entries, generatedAt: new Date().toISOString() };
}

function main(): void {
  const docsDir = resolve(rootDir, "docs");
  const outDir = resolve(rootDir, "dist");
  mkdirSync(outDir, { recursive: true });

  const index = buildContentIndex(docsDir);
  writeFileSync(resolve(outDir, "index.json"), `${JSON.stringify(index, null, 2)}\n`);

  for (const { id, path } of collectDocsSourceFiles(docsDir)) {
    copyFileSync(path, resolve(outDir, `${id}.md`));
  }

  console.log(`Wrote ${outDir}/index.json (${index.entries.length} doc(s))`);
}

main();
