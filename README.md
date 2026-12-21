# enterprise-rag-impl

Implementation of the **Policy Intelligence Assistant** — an AWS-native, scale-to-zero,
cited RAG assistant over a managed policy knowledge base.

Spec lives in [`../enterprise-rag-docs/PLAN.md`](../enterprise-rag-docs/PLAN.md) (source of
truth) with companions `PLAN-NTH.md` / `PLAN-NOT-RUN.md`. Tickets in
`../enterprise-rag-docs/tickets/`.

## Layout (uv workspace)

| Path | What | Runtime |
|---|---|---|
| `packages/common/` | shared DB adapter (`psycopg` + Data API backends) + domain config/prompt seam | library |
| `api/` | FastAPI query path | Lambda (Function URL, streaming) |
| `ingest/` | parse → chunk → contextualize → embed → upsert | local `make ingest` + Fargate |
| `eval/` | Ragas golden set + CI eval gate | CI |
| `web/` | React/Vite SPA | S3 + CloudFront |
| `infra/` | Terraform (`bootstrap/` state backend, then `stacks/`) | — |

Domain coupling (metadata schema, prompts, eval set) stays behind config seams so a second
corpus is config + re-ingest, not a refactor (BYOC-readiness — `PLAN-NTH.md`).

## Dev quickstart

```sh
uv sync                # create .venv on Python 3.12, install workspace + dev tools
make dev               # run the API/frontend locally   (stub)
make ingest            # run ingest against local Postgres (stub)
make down              # tear the AWS stack down to ~$0  (stub)
```

**Region is pinned to `ap-northeast-1` (Tokyo)** everywhere — never rely on the creds'
`ap-southeast-1` default.
