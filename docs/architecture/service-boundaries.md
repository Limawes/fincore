# FinCore service boundaries

FinCore is developed as independent services coordinated by the `fincore` workspace. The service repositories own implementation and data; the central repository owns cross-service architecture, integration tooling, and cross-service planning.

## Repository ownership

| Context | Repository | Owns |
| --- | --- | --- |
| Workspace | [fincore](https://github.com/Limawes/fincore) | Shared architecture, cross-service issues, local composition, and integrated CI coordination |
| Customer | [fincore-customer](https://github.com/Limawes/fincore-customer) | Customer profile, CPF protection, and Customer lifecycle |
| Auth | [fincore-auth](https://github.com/Limawes/fincore-auth) | Credentials, roles, identity lifecycle, Customer linking, and token issuance |
| Account | [fincore-account](https://github.com/Limawes/fincore-account) | Account lifecycle, currency, balances, and account transactions |
| Transaction | [fincore-transaction](https://github.com/Limawes/fincore-transaction) | Transfer lifecycle, transfer idempotency, orchestration, and compensation |

The Customer repository starts with the complete existing application history. Its initial code still contains the legacy Auth implementation; extracting Auth into its own repository is follow-up work. The Auth, Account, and Transaction repositories are established independently and will receive their service implementations in their respective vertical slices.

## Data and integration ownership

- Each service owns its database and schema. Other services must not read or write that database directly.
- Customer owns Customer profile data. Auth owns User credentials, roles, and issued identity tokens; a User and a Customer are distinct.
- Account owns account state and balance-changing commands. Transaction owns the Transfer lifecycle and coordinates those commands.
- Cross-service REST APIs and Kafka events are contracts, not shared persistence models. Changes to a contract must be coordinated without coupling service builds to a monorepo.
- Each service owns its build and service-level tests. The central workspace coordinates the composed environment and end-to-end checks.

## Planning and CI

Cross-service specifications and integration issues remain in this repository. New implementation issues belong in the repository that owns the service, unless the work genuinely spans service boundaries. The existing MVP specification and its child issues remain here so their references and dependency graph are preserved.

Service repositories own their independent CI. The central workspace may invoke or coordinate service workflows and owns integrated Compose-based checks; service builds must remain runnable without this repository. The concrete workflows are introduced with the CI delivery ticket.
