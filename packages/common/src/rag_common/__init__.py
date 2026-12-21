"""Shared library: DB adapter and the domain config/prompt seam.

Keep domain-coupled values (metadata schema, prompts, eval set) in `rag_common.config`,
not inline across the codebase, so a second corpus is config + re-ingest, not a refactor
(BYOC-readiness — see PLAN-NTH.md).
"""

__all__ = ["__version__"]
__version__ = "0.0.0"
