# app — API Lambda, Cognito, web (S3/CloudFront), ingest (Fargate)

**State key:** `app/terraform.tfstate` · **Depends on:** `network`, `data` · **Fills in:** E2 (API/web/auth), E3 (ingest)

Skeleton only — no resources yet.

## Scope (planned)
- **API Lambda + Function URL** (response streaming); reads via **RDS Data API** — no VPC.
- **Cognito** user pool (single org, RBAC/ACL — not multi-tenant).
- **Web:** private S3 origin + CloudFront (default `*.cloudfront.net` domain).
- **Ingest:** Fargate task + cluster, same `psycopg` path as `make ingest` (dev/prod parity);
  runs on demand, scales to zero.

## Guardrails
- Everything scale-to-zero; `make down` must return the account to ~$0 idle.
