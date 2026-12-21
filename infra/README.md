# infra — Terraform (region pinned to `ap-northeast-1`)

- `bootstrap/` — one-time: S3 state bucket with **native S3 locking** (versioned, encrypted).
  Uses **local state** itself (chicken-and-egg), then every other stack uses the S3 backend.
  See E0-15. Terraform **≥1.10** required for S3 native locking.
- `stacks/` — one directory per stack, each with its own S3 state key.

No NAT Gateway, no always-on resources — scale-to-zero by design (PLAN.md → Networking).

## Stacks

| Stack | State key | Status | Scope | Applies in |
|---|---|---|---|---|
| `guardrails` | `guardrails/…` | **applied** | Budgets, anomaly detection, billing alarm | E0 ✓ |
| `oidc` | `oidc/…` | written | Keyless GitHub Actions deploy role | M2 |
| `network` | `network/…` | skeleton | VPC, private subnets, security groups | E2/E3 |
| `data` | `data/…` | skeleton | Aurora Serverless v2 (pgvector, auto-pause), SSM | E2 |
| `app` | `app/…` | skeleton | API Lambda + URL, Cognito, S3/CloudFront, Fargate ingest | E2/E3 |

**Apply order** (once filled): `oidc` → `network` → `data` → `app`. `guardrails` is independent.

## Conventions

- **Backend:** every stack uses the shared S3 bucket (from `bootstrap/`) with a **unique
  `key`** set in its own `versions.tf`; the bucket name lives in gitignored `backend.hcl`
  (`cp backend.hcl.example backend.hcl`). Native S3 locking (`use_lockfile`), no DynamoDB.
- **Region:** `ap-northeast-1`, pinned in every provider block — never the creds' default.
- **Secrets:** real values (`backend.hcl`, `terraform.tfvars`) are gitignored; only
  `*.example` files with placeholders are committed.
- **Naming:** resources are prefixed `enterprise-rag-`.
