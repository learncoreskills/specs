import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

import { afterEach, beforeEach, describe, expect, it } from "vitest";

import {
  buildContentIndex,
  collectDocsSourceFiles,
  extractTitle,
  idFromFilename,
} from "../scripts/buildDocsIndex.js";

describe("idFromFilename", () => {
  it("prefixes a product doc's id with 'product-'", () => {
    expect(idFromFilename("vision.md", "product")).toBe("product-vision");
  });

  it("prefixes an architecture doc's id with 'architecture-' and lowercases it", () => {
    expect(idFromFilename("ARCHITECTURE.md", "architecture")).toBe("architecture-architecture");
  });
});

describe("extractTitle", () => {
  it("returns the first '# Heading' line", () => {
    expect(extractTitle("# Vision\n\nBody.", "fallback")).toBe("Vision");
  });

  it("falls back when there is no heading", () => {
    expect(extractTitle("Just a paragraph.", "fallback-id")).toBe("fallback-id");
  });
});

function makeDocsFixture(): string {
  const dir = mkdtempSync(join(tmpdir(), "lcs-specs-builddocsindex-"));
  mkdirSync(join(dir, "product"), { recursive: true });
  mkdirSync(join(dir, "architecture", "decisions"), { recursive: true });

  writeFileSync(join(dir, "product", "vision.md"), "# Vision\n\nWhat this product is for.\n");
  writeFileSync(
    join(dir, "architecture", "ARCHITECTURE.md"),
    "# Architecture\n\nHow the system is put together.\n",
  );
  writeFileSync(
    join(dir, "architecture", "decisions", "0001-frontend-stack.md"),
    "# ADR-0001: Frontend stack\n\nWhy React.\n",
  );

  return dir;
}

describe("collectDocsSourceFiles", () => {
  let dir: string;

  beforeEach(() => {
    dir = makeDocsFixture();
  });

  afterEach(() => {
    rmSync(dir, { recursive: true, force: true });
  });

  it("collects product, top-level architecture, and architecture/decisions files (no ambiguous globstar)", () => {
    const files = collectDocsSourceFiles(dir);

    expect(files).toHaveLength(3);
    expect(files.map((f) => f.category)).toEqual(["product", "architecture", "architecture"]);
  });
});

describe("buildContentIndex", () => {
  let dir: string;

  beforeEach(() => {
    dir = makeDocsFixture();
  });

  afterEach(() => {
    rmSync(dir, { recursive: true, force: true });
  });

  it("emits one ContentEntry per doc, matching ContentIndex/ContentEntry with no date/summary (contracts/content-index-contract.md §1)", () => {
    const index = buildContentIndex(dir);

    expect(index.entries).toEqual(
      expect.arrayContaining([
        {
          id: "product-vision",
          title: "Vision",
          contentUrl: "product-vision.md",
        },
        {
          id: "architecture-architecture",
          title: "Architecture",
          contentUrl: "architecture-architecture.md",
        },
        {
          id: "architecture-0001-frontend-stack",
          title: "ADR-0001: Frontend stack",
          contentUrl: "architecture-0001-frontend-stack.md",
        },
      ]),
    );
    expect(index.entries.every((entry) => !("date" in entry) && !("summary" in entry))).toBe(
      true,
    );
    expect(typeof index.generatedAt).toBe("string");
    expect(() => new Date(index.generatedAt).toISOString()).not.toThrow();
  });

  it("computes title identically to extractTitle for the same content (SC-004)", () => {
    const index = buildContentIndex(dir);
    const vision = index.entries.find((entry) => entry.id === "product-vision");

    expect(vision?.title).toBe(
      extractTitle("# Vision\n\nWhat this product is for.\n", "product-vision"),
    );
  });

  it("finds the top-level architecture doc and at least one ADR, matching today's loadNarrativeDocs.ts expectations", () => {
    const index = buildContentIndex(dir);
    const ids = index.entries.map((entry) => entry.id);

    expect(ids).toContain("architecture-architecture");
    expect(ids).toContain("architecture-0001-frontend-stack");
  });
});
