#!/usr/bin/env python3
"""Fetch current live Bills before the Houses of the Oireachtas via api.oireachtas.ie."""

from __future__ import annotations

import json
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data" / "bills"
USER_AGENT = "lean-irish-law/0.1 (research; https://github.com/SeanC818/lean-irish-law)"
API_URL = "https://api.oireachtas.ie/v1/legislation?bill_status=Current&limit=25"


def main() -> None:
    DATA_DIR.mkdir(parents=True, exist_ok=True)
    out_path = DATA_DIR / "current_bills.json"
    # Refresh if missing or older schema (< 20 bills)
    need_fetch = not out_path.exists()
    if not need_fetch:
        existing = json.loads(out_path.read_text(encoding="utf-8"))
        if len(existing.get("results", [])) < 20:
            need_fetch = True
    if need_fetch:
        req = urllib.request.Request(API_URL, headers={"User-Agent": USER_AGENT})
        with urllib.request.urlopen(req, timeout=30) as resp:
            raw = resp.read()
        out_path.write_bytes(raw)

    data = json.loads(out_path.read_text(encoding="utf-8"))
    results = data.get("results", [])
    print(
        f"[bills] cached {len(results)} live current Oireachtas Bills "
        f"(total active: {data.get('head', {}).get('counts', {}).get('billCount', '?')})"
    )
    for item in results[:5]:
        b = item.get("bill", {})
        origin = (b.get("originHouse") or {}).get("showAs", "?")
        print(f"  - Bill {b.get('billNo')}/{b.get('billYear')}: {b.get('shortTitleEn')} [{origin}]")


if __name__ == "__main__":
    main()
