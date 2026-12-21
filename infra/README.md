# infra — Terraform (region pinned to `ap-northeast-1`)

- `bootstrap/` — one-time: S3 state bucket with **native S3 locking** (versioned, encrypted).
  Uses **local state** itself (chicken-and-egg), then every other stack uses the S3 backend.
  See E0-15. Terraform **≥1.10** required for S3 native locking.
- `stacks/` — the application stacks (Aurora, Lambda, Cognito, S3/CloudFront, SQS, Step
  Functions, Fargate). Built from E2 onward.

No NAT Gateway, no always-on resources — scale-to-zero by design (PLAN.md → Networking).
