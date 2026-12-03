# FinCore

> Workspace for architecture and integration of the distributed FinCore financial platform.

FinCore is developed as independently versioned services. This repository is the cross-service workspace: it owns shared architecture and cross-service planning, and will host the composed local environment and integrated validation as those are delivered. It is not the deployment unit for the services.

## Service repositories

See [service boundaries](docs/architecture/service-boundaries.md) for repository ownership and responsibilities.

The Customer repository contains the complete existing application history. Its initial code still includes the legacy Auth implementation, which will be extracted in the Auth delivery slice. The other service repositories are established independently and will receive their implementations incrementally.

## Ownership

- Each service owns its implementation, database, schema, build, and service-level tests.
- Cross-service REST and Kafka contracts are coordinated here; services do not share database tables.
- Service-specific issues belong in their service repository. Cross-service specs, integration work, and the composed workspace belong here.
- This repository will coordinate integrated CI and end-to-end validation without making service builds depend on a monorepo; those workflows are delivered in later roadmap tickets.

## Architecture and domain documentation

- [Service boundaries](docs/architecture/service-boundaries.md)
- [Shared domain glossary](GLOSSARY.md)
- [Architecture decisions](docs/adr/)
- [Issue tracker conventions](docs/agents/issue-tracker.md)

## Roadmap

The current MVP specification and its dependency-linked tickets are tracked in [issue #1](https://github.com/Limawes/fincore/issues/1). The local Compose environment, service behavior, event processing, observability, and integrated CI will be delivered incrementally by those tickets.

## License

See [LICENSE](LICENSE).
