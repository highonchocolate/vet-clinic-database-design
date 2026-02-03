# Vet Clinic Database Design

A portfolio project demonstrating end-to-end **relational database design** for a veterinary clinic system: conceptual modelling → logical modelling → normalization → SQL implementation.

## What’s included
- Conceptual, logical and normalization diagrams (screenshots)
- Oracle-compatible SQL schema (DDL) with constraints
- Example SQL tasks/queries (DML/SELECT/ALTER/transactions)
- A small Mongo/NoSQL script (optional component)

## Screenshots

### Conceptual model
![Conceptual model](docs/screenshots/conceptual.png)

### Logical model
![Logical model](docs/screenshots/logical.png)

### Normalization
![Normalization](docs/screenshots/normalization.png)

## How to run

> Designed for Oracle SQL / SQL Developer. Other SQL databases may require small syntax changes.

1) Create the schema:
```bash
# run in your SQL tool
@sql/schema/schema.sql
```

2) Run sample scripts:
- See `sql/queries/` for inserts/selects/alters/transactions.

## Notes
- This repo is intended as a **portfolio artefact**.
- Data files (if any) are intentionally not included.

## License
MIT
