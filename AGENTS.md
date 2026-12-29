# Instructions for AI agents: specs (rules and documentation)

- Read [CONTRIBUTING.md](CONTRIBUTING.md) and the [documentation](https://github.com/learncoreskills/specs/blob/main/docs/contributing/getting-started.md) first.
- Specifications describe behaviour; decisions go in `docs/architecture/decisions/`.
- The constitution in `.specify/memory/constitution.md` wins over any other document.
- Run `npm run lint && npm run typecheck && npm test` and report what failed.
- Never give a content tool any data about a child
  ([content pipeline](https://github.com/learncoreskills/specs/blob/main/docs/contributing/content-pipeline.md)).
- Never add secrets, personal data, advertising, tracking or a new third-party service.
