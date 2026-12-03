# FinCore

> Workspace for architecture and integration of the distributed FinCore financial platform.

FinCore is developed as independently versioned services. This repository is the cross-service workspace: it owns shared architecture, the composed local environment, integration tooling, and cross-service planning. It is not the deployment unit for the services.

## Service repositories

| Service | Repository | Responsibility |
| --- | --- | --- |
| Customer | [fincore-customer](https://github.com/Limawes/fincore-customer) | Customer profiles, CPF protection, and Customer lifecycle |
| Auth | [fincore-auth](https://github.com/Limawes/fincore-auth) | Credentials, roles, identity linking, and token issuance |
| Account | [fincore-account](https://github.com/Limawes/fincore-account) | Account lifecycle, balances, and account transactions |
| Transaction | [fincore-transaction](https://github.com/Limawes/fincore-transaction) | Transfers, idempotency, orchestration, and compensation |

The Customer repository contains the complete existing application history. Its initial code still includes the legacy Auth implementation, which will be extracted in the Auth delivery slice. The other service repositories are established independently and will receive their implementations incrementally.

## Ownership

- Each service owns its implementation, database, schema, build, and service-level tests.
- Cross-service REST and Kafka contracts are coordinated here; services do not share database tables.
- Service-specific issues belong in their service repository. Cross-service specs, integration work, and the composed workspace belong here.
- This repository coordinates integrated CI and end-to-end validation without making service builds depend on a monorepo.

## Architecture and domain documentation

- [Service boundaries](docs/architecture/service-boundaries.md)
- [Shared domain glossary](GLOSSARY.md)
- [Architecture decisions](docs/adr/)
- [Issue tracker conventions](docs/agents/issue-tracker.md)

## Roadmap

The current MVP specification and its dependency-linked tickets are tracked in [issue #1](https://github.com/Limawes/fincore/issues/1). The local Compose environment, service behavior, event processing, observability, and integrated CI will be delivered incrementally by those tickets.

## License

See [LICENSE](LICENSE).
