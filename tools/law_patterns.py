#!/usr/bin/env python3
"""Shared deterministic regex patterns across all Irish-law parsers and scanners
so intra-Act, cross-Act, and Lean corpus generators always classify identically."""

from __future__ import annotations

import re

# Section titles indicating repealing, revoking, or amending provisions (not live citations)
AMENDING_OR_REPEAL_TITLE_RE = re.compile(
    r"^(?:[FICE]\d+\s*\[\s*)?"
    r"(?:(?:Consequential|Miscellaneous|Minor|Technical)\s+)?"
    r"(?:Amendment|Amendments|Insertion|Substitution|Repeal|Repeals|Revocation|Revocations|Transfer\s+of)\b",
    re.IGNORECASE,
)

# Explicit transitional / saving / historical reference wording (excluded from dangling-ref count)
SAVING_REPEAL_RE = re.compile(
    r"\b(?:"
    r"notwithstanding\s+(?:the\s+)?repeal|"
    r"despite\s+(?:the\s+)?repeal|"
    r"prior\s+to\s+(?:its|the|such)\s+repeal|"
    r"before\s+(?:its|the|such)\s+repeal|"
    r"immediately\s+before\s+(?:the|that|such)\s+(?:commencement|repeal|dissolution|transfer|establishment|passing|operative)|"
    r"in\s+force\s+(?:immediately\s+)?before\s+(?:the|that|such)|"
    r"as\s+in\s+force\s+(?:at\s+any\s+time\s+)?before|"
    r"on\s+a\s+date\s+before\s+such\s+commencement|"
    r"shall,\s+after\s+the\s+commencement\s+of\s+this\s+section,\s+be\s+construed|"
    r"continue(?:s|d)?\s+to\s+(?:have\s+effect|apply|be\s+in\s+force)|"
    r"shall\s+continue\s+(?:in\s+force|to\s+apply|to\s+have\s+effect)|"
    r"has\s+not\s+yet\s+been\s+(?:determined|decided|completed|finalised)|"
    r"repealed\s+by\s+(?:this\s+Act|section)|"
    r"former\s+section|"
    r"as\s+it\s+stood\s+before|"
    r"transitional\s+provisions?|"
    r"saving\s+for"
    r")\b",
    re.IGNORECASE,
)

# Repeal/substitution operative wording in body text (indicates the clause is enacting a repeal/amendment)
OPERATIVE_REPEAL_OR_AMEND_RE = re.compile(
    r"\b(?:"
    r"(?:is|are)\s+(?:hereby\s+)?(?:repealed|deleted|revoked|substituted)|"
    r"substituted\s+for\s+section|"
    r"the\s+following\s+(?:are|is)\s+(?:hereby\s+)?repealed"
    r")\b",
    re.IGNORECASE,
)

# Parenthetical amendment-history notes ("(inserted by section 11 of ...)", "(as amended by ...)")
HISTORY_PRECEDING_RE = re.compile(
    r"(?:(?:as\s+)?(?:inserted|amended|substituted|repealed)\s+by|substituted\s+for)\s+$",
    re.IGNORECASE,
)

# Strip balanced parentheticals containing amendment-history qualifiers (up to 2 nesting levels)
AMEND_PAREN_NESTED_RE = re.compile(
    r"\(\s*(?:as\s+)?(?:inserted|amended|substituted|repealed|with\s+all\s+necessary\s+modifications)\b"
    r"(?:[^()]|\([^()]*\))*\)",
    re.IGNORECASE,
)
