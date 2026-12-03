# Domain Docs

How engineering agents should consume domain documentation in this workspace and its service repositories.

## Before exploring, read these

- In this central workspace, read **`GLOSSARY.md`** for shared product language and **`docs/adr/`** for cross-service decisions.
- In a service repository, also read its root **`GLOSSARY.md`** and **`docs/adr/`** for context-specific terms and decisions.
- If **`GLOSSARY-MAP.md`** exists in a repository, follow it to the relevant context glossaries.

If any of these files don't exist, **proceed silently**. Don't flag their absence or suggest creating them upfront. The `/domain-modeling` skill creates them lazily when terms or decisions actually get resolved.

## File structure

The central workspace describes the shared platform context:

```
/
├── GLOSSARY.md
├── docs/adr/
└── docs/architecture/
```

Each service repository may add its own glossary and ADRs for decisions local to that service. Do not copy service-specific implementation decisions into this workspace's glossary.

## Use the glossary's vocabulary

When your output names a domain concept, use the term as defined in `GLOSSARY.md`. Don't drift to synonyms the glossary explicitly avoids.

If the concept you need isn't in the glossary yet, reconsider whether you're inventing terminology or whether there is a real glossary gap for `/domain-modeling`.

## Flag ADR conflicts

If your output contradicts an existing ADR, surface it explicitly rather than silently overriding:

> _Contradicts ADR-0007 (event-sourced orders), but worth reopening because…_
