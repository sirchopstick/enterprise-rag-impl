# oidc — keyless GitHub Actions deploy role

**State key:** `oidc/terraform.tfstate` · **Status:** written, **not applied** · **Applies in:** M2

Gives CI an IAM role it assumes via GitHub's OIDC provider — no long-lived AWS
keys stored in GitHub.

## Why not applied yet
The trust policy is final (repo + branch scoped), but the **deploy permissions are
not** — least-privilege needs the real resource set, which only exists once the app
stacks land (M2). Applying now would mean either a role that can do nothing or an
over-broad grant. So it ships as reviewed code and is applied when CI first deploys.

## Apply (later)
```sh
cp backend.hcl.example backend.hcl            # fill the state bucket
cp terraform.tfvars.example terraform.tfvars  # fill owner/repo + branch
terraform init -backend-config=backend.hcl
terraform apply
```
Then add `role-to-assume: <role ARN>` with `permissions: id-token: write` to the
deploy job in `.github/workflows/`, and attach a per-stack least-privilege policy
to the role.

## Files
- `oidc.tf` — OIDC provider + trust policy + role (no permissions attached yet).
- `variables.tf` — `github_repo`, `github_branch`, `role_name`.
- `terraform.tfvars` / `backend.hcl` — gitignored; `.example` shows the shape.
