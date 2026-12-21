# data — Aurora Serverless v2 (pgvector) + SSM params

**State key:** `data/terraform.tfstate` · **Depends on:** `network` · **Fills in:** E2

Skeleton only — no resources yet.

## Scope (planned)
- **Aurora Serverless v2 PostgreSQL** with **auto-pause** (mandatory — without it Aurora
  floors at ~$43/mo and breaks the budget) and the **RDS Data API enabled** (the API
  Lambda's read path, no VPC).
- `pgvector` extension + schema/migrations bootstrap.
- **SSM Parameter Store** entries (DB identifiers, cluster ARN, secret ARN) — not Secrets
  Manager (no standing charge).

## Guardrails
- Min ACU low enough to idle near zero; auto-pause ON.
- Region pinned `ap-northeast-1`.
