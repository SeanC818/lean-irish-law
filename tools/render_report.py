"""Redraw results/index.html from tools/report.html using the values cached by the last audit.py run.

Use this when only the page template changed. Run tools/audit.py whenever Lean or data changed.
"""
import json

from audit import DATA_DIR, constitution_map, render_report

values = json.loads((DATA_DIR / "report_values.json").read_text(encoding="utf-8"))
# The Article map reads only the Lean registry, so it is cheap to refresh here.
values["constitution_json"] = constitution_map()
render_report(values)
print("[render] wrote results/index.html")
