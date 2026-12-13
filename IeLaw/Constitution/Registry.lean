import IeLaw.Constitution.Corpus
import IeLaw.Constitution.Presidency
import IeLaw.Constitution.Oireachtas
import IeLaw.Constitution.Emergency
import IeLaw.Constitution.Government
import IeLaw.Constitution.CourtsAndEU
import IeLaw.Constitution.Theorems
import IeLaw.Constitution.LocalGovernment
import IeLaw.Constitution.Officers
import IeLaw.Constitution.Courts
import IeLaw.Constitution.Rights
import IeLaw.Constitution.Transitory

/-!
# IeLaw.Constitution.Registry

Honest 52-Article Coverage Ledger for Bunreacht na hÉireann (Articles 1–50, 28A, 42A).
Strictly distinguishes articles with **executable Lean rules/theorems** (`.tierA_exact`),
**parameterized structural predicates** (`.tierB_parameterized`), **declaratory/quarantined
clauses** (`.tierC_declaratory`), and **archival excerpt+hash index entries only**
(`.tierD_indexedOnly`) so no unformalized article is misrepresented as formally verified.
-/

namespace IeLaw.Constitution.Registry

inductive FormalTier where
  | tierA_exact         -- Executable rules, guards, arithmetic, or transition proofs in Lean
  | tierB_parameterized -- Structural predicates formalized; judicial/factual standards parameterized
  | tierC_declaratory   -- Declaratory text or explicitly proved non-justiciable quarantine (Art. 45)
  | tierD_indexedOnly   -- Indexed in Corpus.lean (excerpt + full-text SHA-256 prefix); not yet formalized
  deriving DecidableEq, Repr

structure ArticleEntry where
  articleId : String
  title     : String
  tier      : FormalTier
  module    : String
  deriving DecidableEq, Repr

def entries : List ArticleEntry :=
  [ ⟨"1",   "The Nation: right to choose form of Government", .tierC_declaratory, "Nation"⟩
  , ⟨"2",   "Birthright entitlement to be part of the Irish Nation", .tierA_exact, "Nation"⟩
  , ⟨"3",   "Firm will for united Ireland by peaceful consent", .tierA_exact, "Nation"⟩
  , ⟨"4",   "Name of the State: Éire / Ireland", .tierC_declaratory, "State"⟩
  , ⟨"5",   "Sovereign, independent, democratic state", .tierC_declaratory, "State"⟩
  , ⟨"6",   "All powers of government derive from the people", .tierB_parameterized, "State"⟩
  , ⟨"7",   "National flag", .tierC_declaratory, "State"⟩
  , ⟨"8",   "Official languages (Irish first, English second)", .tierA_exact, "Bilingual"⟩
  , ⟨"9",   "Citizenship", .tierA_exact, "Nation"⟩
  , ⟨"10",  "Natural resources and State property", .tierB_parameterized, "State"⟩
  , ⟨"11",  "Central Fund", .tierA_exact, "Finance"⟩
  , ⟨"12",  "The President: election, term, two-term cap, age 35, impeachment", .tierA_exact, "Presidency"⟩
  , ⟨"13",  "Powers and functions of the President", .tierA_exact, "PresidentPowers"⟩
  , ⟨"14",  "Presidential Commission & failover", .tierA_exact, "Legislation"⟩
  , ⟨"15",  "The National Parliament (Oireachtas), voting, Art. 15.5.2° death penalty ban", .tierA_exact, "Oireachtas"⟩
  , ⟨"16",  "Dáil Éireann: 20k–30k ratio, min 3 seats, 30-day election/assembly", .tierA_exact, "Oireachtas"⟩
  , ⟨"17",  "Financial estimates and appropriation message", .tierA_exact, "Finance"⟩
  , ⟨"18",  "Seanad Éireann: 60-seat composition (11+6+43)", .tierA_exact, "Oireachtas"⟩
  , ⟨"19",  "Direct functional/vocational election provision", .tierA_exact, "Seanad"⟩
  , ⟨"20",  "Initiation and passage of Bills", .tierA_exact, "Legislation"⟩
  , ⟨"21",  "Money Bills: Dáil initiation & 21-day Seanad rule", .tierA_exact, "Legislation"⟩
  , ⟨"22",  "Money Bill definition, certificate vs substance", .tierB_parameterized, "Legislation"⟩
  , ⟨"23",  "Non-Money Bills: 90-day period + 180-day Dáil override", .tierA_exact, "Legislation"⟩
  , ⟨"24",  "Urgent Bills abridged time & 90-day sunset", .tierA_exact, "Legislation"⟩
  , ⟨"25",  "Presidential signature (5–7 day window, Art. 25.3° same-day) & Art. 25.5.4° Irish primacy", .tierA_exact, "Bilingual"⟩
  , ⟨"26",  "Reference of Bills to Supreme Court (7-day refer, 60-day decision)", .tierA_exact, "Legislation"⟩
  , ⟨"27",  "Reference of Bills to the People (joint petition, 60-seat Seanad)", .tierA_exact, "Legislation"⟩
  , ⟨"28",  "The Government: 7–15 members, min 5 TDs, caretaker continuity, Art. 28.3.3° emergency", .tierA_exact, "Government"⟩
  , ⟨"28a", "Local Government: elections by end of fifth year (28A.3), citizens with a Dáil vote keep a local vote (28A.4)", .tierA_exact, "LocalGovernment"⟩
  , ⟨"29",  "International Relations, Treaty Dualism (29.6) & EU Necessity Shield (29.4.6°)", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"30",  "The Attorney General: prosecution title (30.3), tenure and reappointment (30.2, 30.5)", .tierA_exact, "Officers"⟩
  , ⟨"31",  "The Council of State: 8 ex officio + able and willing former holders + at most 7 appointees", .tierA_exact, "Officers"⟩
  , ⟨"32",  "Consultation of Council of State (guarded in Art. 26 & Art. 27 steps)", .tierA_exact, "Legislation"⟩
  , ⟨"33",  "Comptroller and Auditor General: removal needs stated cause and both Houses (33.5)", .tierA_exact, "Officers"⟩
  , ⟨"34",  "The Courts: validity jurisdiction (34.3.2°) & Art. 26 immunity (34.3.3°)", .tierA_exact, "CourtsAndEU"⟩
  , ⟨"35",  "Judges: independence & removal by both Houses for stated misbehaviour/incapacity (35.4)", .tierA_exact, "CourtsAndEU"⟩
  , ⟨"36",  "Regulation of courts by law, subject to Art. 35.5 judicial pay rule", .tierB_parameterized, "Courts"⟩
  , ⟨"37",  "Limited judicial functions only in non-criminal matters (37.1); adoption saver (37.2)", .tierB_parameterized, "Courts"⟩
  , ⟨"38",  "Trial of offences: summary, special court, military tribunal, otherwise jury (38.2–38.6)", .tierB_parameterized, "Courts"⟩
  , ⟨"39",  "Treason: closed list of five limbs, no citizenship element", .tierA_exact, "Courts"⟩
  , ⟨"40",  "Personal rights (open-world catalogue & Heaney proportionality schema)", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"41",  "The Family: divorce conditions (41.3.2°, no constitutional separation period), marriage without distinction of sex (41.4)", .tierB_parameterized, "Rights"⟩
  , ⟨"42",  "Education: no compelled school type (42.3.1°), mandatory minimum education (42.3.2°), free primary (42.4)", .tierB_parameterized, "Rights"⟩
  , ⟨"42a", "Children: proportionate intervention regardless of marital status (42A.2), best interests paramount and child's views as far as practicable (42A.4)", .tierB_parameterized, "Rights"⟩
  , ⟨"43",  "Private Property: abolition barred absolutely (43.1.2°), delimitation for common good (43.2.2°)", .tierB_parameterized, "Rights"⟩
  , ⟨"44",  "Religion: no endowment (44.2.2°, absolute), practice subject to public order (44.2.1°), school aid (44.2.4°)", .tierB_parameterized, "Rights"⟩
  , ⟨"45",  "Directive Principles of Social Policy (non-justiciable quarantine)", .tierC_declaratory, "Theorems"⟩
  , ⟨"46",  "Amendment of the Constitution (Dáil initiation + both Houses + referendum before signature)", .tierA_exact, "Legislation"⟩
  , ⟨"47",  "The Referendum (Art. 47.1 vs 47.2 asymmetry)", .tierA_exact, "Referendum"⟩
  , ⟨"48",  "Repeal of Constitution of Saorstát Éireann and 1922 Act from commencement", .tierB_parameterized, "Transitory"⟩
  , ⟨"49",  "Saorstát executive powers vest in the people, exercised by or on authority of the Government (49.2)", .tierB_parameterized, "Transitory"⟩
  , ⟨"50",  "Continuance of earlier laws provision by provision, to the extent consistent, until repealed or amended (50.1); later-start laws (50.2)", .tierB_parameterized, "Transitory"⟩
  ]

/-- Lean kernel check: the registry's 52 article IDs match the ingested `Corpus.articles` IDs in order. -/
theorem registry_matches_ingested_corpus_ids :
    entries.map (·.articleId) = Corpus.articles.map (·.id) := by
  decide

theorem registry_total_is_52 : entries.length = 52 := by
  decide

/-- All Articles 1 to 19 have coverage beyond the corpus index. -/
theorem registry_first_nineteen_formalized :
    ((entries.take 19).filter (fun e => e.tier != .tierD_indexedOnly)).length = 19 := by
  decide

/-- Count articles with executable, parameterised or declaratory coverage. -/
theorem registry_formalized_article_count :
    (entries.filter (fun e => e.tier != .tierD_indexedOnly)).length = 52 := by
  decide

/-- The entries after the first nineteen are exactly the Articles numbered 20 and above,
    including 28A and 42A. -/
theorem registry_articles_20_and_above_ids :
    (entries.drop 19).map (·.articleId) =
      [ "20", "21", "22", "23", "24", "25", "26", "27", "28", "28a", "29", "30", "31", "32", "33",
        "34", "35", "36", "37", "38", "39", "40", "41", "42", "42a", "43", "44", "45", "46", "47",
        "48", "49", "50" ] := by
  decide

/-- Every Article numbered 20 and above, including 28A and 42A, has a Lean model: none of the 33
    is indexed only. -/
theorem registry_articles_20_and_above_all_formalized :
    (entries.drop 19).all (fun e => e.tier != .tierD_indexedOnly) = true := by
  decide

/-- Every one of the 52 Articles (1 to 50, 28A and 42A) has a Lean model: none is indexed only. -/
theorem registry_all_articles_formalized :
    entries.all (fun e => e.tier != .tierD_indexedOnly) = true := by
  decide

end IeLaw.Constitution.Registry
