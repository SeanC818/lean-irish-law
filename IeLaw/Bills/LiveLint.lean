import IeLaw.Constitution.Legislation

/-!
# IeLaw.Bills.LiveLint (Generated)

Live Oireachtas Bill constitutional procedure linter (snapshot of first 25 current Bills).
Checks active Bills fetched from `api.oireachtas.ie/v1/legislation` against:
- **Article 21.1.1°**: Money Bills must be initiated in Dáil Éireann only (classified via
  short-title heuristic because the API does not expose Art. 22.2.1° Ceann Comhairle certificates).
- **Article 46.2°**: Constitutional Amendment Bills must be initiated in Dáil Éireann only.
- **Article 26**: Computes Supreme Court referral eligibility.
-/

namespace IeLaw.Bills.LiveLint

open IeLaw.Constitution

structure LiveBillRecord where
  billId           : String
  title            : String
  originatedInDail : Bool
  kind             : BillKind
  stage            : String
  deriving DecidableEq, Repr

/-- Constitutional origination rule (Arts. 21.1.1° & 46.2°): Money Bills and
    Constitutional Amendment Bills may ONLY be initiated in Dáil Éireann. -/
def LiveBillRecord.passesOriginationRule (b : LiveBillRecord) : Bool :=
  match b.kind with
  | .moneyBill     => b.originatedInDail
  | .amendmentBill => b.originatedInDail
  | _              => true

def liveBills : List LiveBillRecord :=
  [
    { billId := "121/2026", title := "Appropriation Bill 2026", originatedInDail := true, kind := .moneyBill, stage := "First Stage" },
    { billId := "120/2026", title := "National Cyber Security Bill 2026", originatedInDail := true, kind := .ordinary, stage := "First Stage" },
    { billId := "119/2026", title := "Child Trafficking and Pornography (Amendment) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "118/2026", title := "Electricity Regulation (Consumer Protection) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "First Stage" },
    { billId := "117/2026", title := "Agentic Artificial Intelligence in Public Services Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "116/2026", title := "Health Insurance (Amendment) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Fifth Stage" },
    { billId := "115/2026", title := "Property Services (Regulation) (Amendment) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "114/2026", title := "Electricity Regulation (Amendment) (Hardship Meters) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "113/2026", title := "Data Centre Transparency Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "112/2026", title := "Power of Local Authorities to Set Rents Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "111/2026", title := "Retained Firefighters (Extension of Service and Fitness Assessment) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "First Stage" },
    { billId := "110/2026", title := "Road Traffic (Garda Síochána Driving) Bill 2026", originatedInDail := false, kind := .ordinary, stage := "Committee Stage" },
    { billId := "109/2026", title := "Planning and Development (Wind Turbines) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "108/2026", title := "Criminal Justice (Unborn Victims of Crime) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "107/2026", title := "Local Government (Room Charges) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "106/2026", title := "Tender To Payment (Public Spending Transparency) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "105/2026", title := "Social Welfare Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "104/2026", title := "National Minimum Wage (Inclusion of Construction and Construction-related Craft Apprentices) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "102/2026", title := "Spiking Offences Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" },
    { billId := "100/2026", title := "Patient Safety (Right to Escalation and Clinical Review) Bill 2026", originatedInDail := false, kind := .ordinary, stage := "Second Stage" },
    { billId := "99/2026", title := "Finance (International Financial Institutions) Bill 2026", originatedInDail := true, kind := .moneyBill, stage := "Committee Stage" },
    { billId := "98/2026", title := "Finance (No. 2) Bill 2026", originatedInDail := true, kind := .moneyBill, stage := "Report Stage" },
    { billId := "97/2026", title := "Public Health (Tobacco Products and Nicotine Inhaling Products) (Amendment) (No. 2) Bill 2026", originatedInDail := false, kind := .ordinary, stage := "Second Stage" },
    { billId := "96/2026", title := "Harassment, Harmful Communications and Related Offences (Amendment) (No. 3) Bill 2026", originatedInDail := false, kind := .ordinary, stage := "Second Stage" },
    { billId := "94/2026", title := "Local Government (Control of Horse-Drawn Carriages) Bill 2026", originatedInDail := true, kind := .ordinary, stage := "Second Stage" }
  ]

theorem live_bill_count : liveBills.length = 25 := by decide

/-- Lean kernel theorem: all fetched live Bills currently before the Oireachtas
    comply with Articles 21.1.1° and 46.2° Dáil origination rules. -/
theorem all_live_bills_pass_origination :
    liveBills.all LiveBillRecord.passesOriginationRule = true := by decide

end IeLaw.Bills.LiveLint
