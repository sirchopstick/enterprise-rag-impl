"""Domain config/prompt seam (BYOC-readiness — E0-18, PLAN-NTH.md).

Everything domain-coupled is loaded from here rather than hardcoded:
- metadata schema (domain, section_path, doc_type, version, effective_date, acl_group)
- self-query / generation / groundedness prompts
- the named eval set

Law is the seed corpus. Swapping to another single-org corpus should be a config change
here plus a re-ingest — not edits scattered through the code.
"""
