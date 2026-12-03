# FinCore

Shared language for the financial platform's cross-service architecture and product domain.

## Language

**Customer**:
A person or organization with a financial relationship to FinCore.
_Avoid_: User, account holder

**User**:
An authenticated identity with credentials and access roles, optionally linked to a **Customer**.
_Avoid_: Customer

**Account**:
A financial resource owned by a **Customer** and denominated in one currency.
_Avoid_: Customer account when referring to the person

**Transfer**:
A request and lifecycle for moving a specified amount between two **Accounts**.
_Avoid_: Transaction when referring to the transfer's intent

**Account Transaction**:
A record of a debit, credit, or compensating movement applied to an **Account**.
_Avoid_: Transfer
