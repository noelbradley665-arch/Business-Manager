# Business Manager - Development Progress

## Project Status

Current stage: Database development

## Completed Work

### PostgreSQL Database Foundation

- Installed and configured PostgreSQL and pgAdmin 4.
- Created the Business Manager database.
- Created the following tables:
  - businesses
  - branches
  - categories
  - products
  - invoices
  - invoice_items
  - stock_movements

### Database Design and Constraints

- Implemented primary keys and foreign keys.
- Applied NOT NULL, UNIQUE and CHECK constraints.
- Used default values and identity columns.
- Implemented relationships between businesses, branches, categories and products.

### SQL Learning and Implementation

- Practised SELECT, WHERE and ORDER BY.
- Learned and applied JOIN and LEFT JOIN.
- Used GROUP BY, COUNT and SUM.
- Learned the distinction between WHERE and HAVING.
- Applied COALESCE to handle NULL values.
- Developed inventory reporting queries.
- Used CASE expressions to classify stock levels.

### Inventory Reporting

- Calculated current recorded stock using stock movements.
- Identified products below their reorder levels.
- Distinguished products with no stock movement records from products with recorded movements.
- Identified negative stock balances as inventory discrepancies.

## Outstanding Work

- Complete and validate the database schema.
- Implement negative-stock prevention.
- Develop payment and expense management.
- Complete inventory and sales reporting.
- Test database constraints and business rules.
- Connect the database to a Python backend.

## Future Development

- FastAPI backend.
- React frontend.
- Business analytics and visualisation.
- Predictive analytics capabilities.
- Testing and deployment.
