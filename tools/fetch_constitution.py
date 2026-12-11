#!/usr/bin/env python3
"""Fetch and parse official bilingual Bunreacht na hÉireann from irishstatutebook.ie."""

from __future__ import annotations

import hashlib
import json
import re
import time
import urllib.request
from html import unescape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data" / "constitution"
USER_AGENT = "lean-irish-law/0.1 (research; https://github.com/SeanC818/lean-irish-law)"

SOURCES = {
    "en": "https://www.irishstatutebook.ie/eli/cons/en/html",
    "ga": "https://www.irishstatutebook.ie/eli/cons/ga/html",
}


def fetch_cached(url: str, dest: Path, force: bool = False) -> bytes:
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists() and not force:
        return dest.read_bytes()
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=30) as resp:
        raw = resp.read()
    dest.write_bytes(raw)
    time.sleep(0.6)
    return raw


def strip_html(fragment: str) -> str:
    text = re.sub(r"<br\s*/?>", "\n", fragment, flags=re.IGNORECASE)
    text = re.sub(r"</(?:p|div|tr|h[1-6]|li)\s*>", "\n", text, flags=re.IGNORECASE)
    text = re.sub(r"<[^>]+>", "", text)
    # Clean occasional broken unclosed HTML fragments in eISB source (e.g. `a name="article19"...>` or stray `H5>`)
    text = re.sub(r'(?:^|\n)\s*a\s+name="[^"]*"[^>]*>\s*', "\n", text)
    text = re.sub(r'(?:^|\n)\s*H[1-6]>\s*', "\n", text)
    text = unescape(text)
    lines = [re.sub(r"[ \t]+", " ", ln).strip() for ln in text.splitlines()]
    return "\n".join(ln for ln in lines if ln)


def parse_articles(html_text: str, lang: str) -> dict[str, dict[str, str]]:
    """Extract articles keyed by normalized ID ('1', '28a', '42a', ...),
    bounded cleanly at the end of Article 50 (before the closing motto / index / footer)."""
    # Cut cleanly before the closing motto ("Dochum Glóire Dé") so Article 50 never swallows the index/footer
    end_marker = html_text.find("Dochum Glóire")
    chunk = html_text[:end_marker] if end_marker != -1 else html_text

    body_match = re.search(r'<div[^>]+id="act"[^>]*>(.*)', chunk, re.S | re.I)
    if body_match:
        chunk = body_match.group(1)

    text = strip_html(chunk)

    heading_word = "ARTICLE" if lang == "en" else "AIRTEAGAL"
    pattern = re.compile(
        rf"^{heading_word}\s+(\d+[A-Z]?)\b\.?\s*$",
        re.MULTILINE,
    )
    matches = list(pattern.finditer(text))
    articles: dict[str, dict[str, str]] = {}
    for idx, m in enumerate(matches):
        art_key = m.group(1).lower()
        start = m.start()
        end = matches[idx + 1].start() if idx + 1 < len(matches) else len(text)
        body = text[start:end].strip()
        if art_key not in articles or len(body) > len(articles[art_key]["text"]):
            articles[art_key] = {
                "id": art_key,
                "heading": m.group(0).strip(),
                "text": body,
                "sha256": hashlib.sha256(body.encode("utf-8")).hexdigest(),
            }
    return articles


def main() -> None:
    parsed: dict[str, dict[str, dict[str, str]]] = {}
    raw_hashes: dict[str, str] = {}
    for lang, url in SOURCES.items():
        raw_path = DATA_DIR / f"cons_{lang}.html"
        raw = fetch_cached(url, raw_path)
        raw_hashes[lang] = hashlib.sha256(raw).hexdigest()
        html_text = raw.decode("utf-8", errors="replace")
        parsed[lang] = parse_articles(html_text, lang)
        art50_len = len(parsed[lang].get("50", {}).get("text", ""))
        print(f"[constitution:{lang}] cached {len(raw):,} bytes -> {len(parsed[lang])} articles (Art. 50: {art50_len} chars)")

    all_keys = sorted(
        set(parsed["en"].keys()) | set(parsed["ga"].keys()),
        key=lambda k: (int(re.match(r"\d+", k).group()), k),
    )
    combined = {
        "sources": SOURCES,
        "source_sha256": raw_hashes,
        "article_count": len(all_keys),
        "articles": [
            {
                "id": k,
                "en": parsed["en"].get(k, {}).get("text", ""),
                "ga": parsed["ga"].get(k, {}).get("text", ""),
                "en_sha256": parsed["en"].get(k, {}).get("sha256", ""),
                "ga_sha256": parsed["ga"].get(k, {}).get("sha256", ""),
            }
            for k in all_keys
        ],
    }
    out_path = DATA_DIR / "bunreacht.json"
    out_path.write_text(json.dumps(combined, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"[constitution] wrote {out_path} ({len(all_keys)} bilingual articles)")


if __name__ == "__main__":
    main()
