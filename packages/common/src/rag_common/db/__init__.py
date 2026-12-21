"""DB adapter seam.

One query API over two backends, each matched to its load (PLAN.md → Knowledge store):
- Data API backend  — read/query path, VPC-less (HTTPS), used by `api/`.
- psycopg backend    — bulk-write/ingest path, used by `ingest/` (local + Fargate).

Backends land in E1/E2; this package exists now so callers depend on the seam, not a driver.
"""
