# network — VPC for Aurora + Fargate ingest

**State key:** `network/terraform.tfstate` · **Fills in:** E2 (data path), E3 (ingest)

Skeleton only — no resources yet.

## Scope (planned)
- VPC with **private** subnets (no public subnets, **no NAT Gateway** — scale-to-zero).
- Security groups: Aurora (5432 from ingest only), Fargate ingest task.
- Gateway/interface VPC endpoints as needed (S3 gateway endpoint for pulls; Bedrock
  is reached over the public path from Lambda via the internet-free Data API read path —
  see PLAN.md → Networking).

## Not here
- The API Lambda uses a **Function URL + RDS Data API**, so it needs **no VPC**.
- Anything with a standing hourly charge. No NAT, no always-on ENI-backed endpoints
  unless a cost check clears them.
