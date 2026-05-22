This is a Shopify app build per PODPRINT_PRD.md.

Default workflow:
1. Read PODPRINT_PRD.md
2. Identify which section is being asked about
3. Cross-reference acceptance criteria (section 22)
4. Implement
5. Write tests
6. Run `pnpm test` and `pnpm typecheck`
7. Verify bundle budgets with `pnpm size`
8. Report back which acceptance criteria are now satisfied

Branch naming: feat/podprint-{section-number}-{short-name}
Commit messages: conventional commits, reference PRD sections.
