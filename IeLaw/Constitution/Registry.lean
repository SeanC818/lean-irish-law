import IeLaw.Constitution.Corpus
import IeLaw.Constitution.Presidency
import IeLaw.Constitution.Oireachtas
import IeLaw.Constitution.Emergency
import IeLaw.Constitution.Government
import IeLaw.Constitution.CourtsAndEU
import IeLaw.Constitution.Theorems

/-!
# IeLaw.Constitution.Registry

Complete 52-Article Clause Coverage Ledger for Bunreacht na hÉireann (Articles 1–50, 28A, 42A).
Lean's kernel proves `registry_covers_all_52_articles` so no constitutional article can be
silently skipped or forgotten.
-/

namespace IeLaw.Constitution.Registry

inductive FormalTier where
  | tierA_exact         -- Executable rules, guards, arithmetic, or transition proofs
  | tierB_parameterized -- Structure formalized; judicial/factual standards parameterized
  | tierC_declaratory   -- Declaratory / archival text or proved non-justiciable quarantine
  deriving DecidableEq, Repr

structure ArticleEntry where
  articleId : String
  title     : String
  tier      : FormalTier
  module    : String
  deriving DecidableEq, Repr

def entries : List ArticleEntry :=
  [ ⟨"1",   "The Nation: right to choose form of Government", .tierC_declaratory,   "Corpus"⟩
  , ⟨"2",   "Birthright entitlement to be part of the Irish Nation", .tierC_declaratory, "Corpus"⟩
  , ⟨"3",   "Firm will for united Ireland by peaceful consent", .tierC_declaratory, "Corpus"⟩
  , ⟨"4",   "Name of the State: Éire / Ireland", .tierA_exact, "Corpus"⟩
  , ⟨"5",   "Sovereign, independent, democratic state", .tierC_declaratory, "Corpus"⟩
  , ⟨"6",   "All powers of government derive from the people", .tierC_declaratory, "Corpus"⟩
  , ⟨"7",   "National flag", .tierA_exact, "Corpus"⟩
  , ⟨"8",   "Official languages (Irish first, English second)", .tierA_exact, "Bilingual"⟩
  , ⟨"9",   "Citizenship", .tierB_parameterized, "Corpus"⟩
  , ⟨"10",  "Natural resources and State property", .tierC_declaratory, "Corpus"⟩
  , ⟨"11",  "Central Fund", .tierA_exact, "Corpus"⟩
  , ⟨"12",  "The President: election, term, two-term cap, age 35, impeachment", .tierA_exact, "Presidency"⟩
  , ⟨"13",  "Powers and functions of the President", .tierA_exact, "Legislation"⟩
  , ⟨"14",  "Presidential Commission & failover", .tierA_exact, "Legislation"⟩
  , ⟨"15",  "The National Parliament (Oireachtas), voting, Art. 15.5.2° death penalty ban", .tierA_exact, "Oireachtas"⟩
  , ⟨"16",  "Dáil Éireann: 20k–30k ratio, min 3 seats, 30-day election/assembly", .tierA_exact, "Oireachtas"⟩
  , ⟨"17",  "Financial estimates and appropriation message", .tierA_exact, "Legislation"⟩
  , ⟨"18",  "Seanad Éireann: 60-seat composition (11+6+43)", .tierA_exact, "Oireachtas"⟩
  , ⟨"19",  "Direct functional/vocational election provision", .tierB_parameterized, "Oireachtas"⟩
  , ⟨"20",  "Initiation and passage of Bills", .tierA_exact, "Legislation"⟩
  , ⟨"21",  "Money Bills: Dáil initiation & 21-day Seanad rule", .tierA_exact, "Legislation"⟩
  , ⟨"22",  "Money Bill definition, certificate & Committee of Privileges", .tierA_exact, "Legislation"⟩
  , ⟨"23",  "Non-Money Bills: 90-day period + 180-day Dáil override", .tierA_exact, "Legislation"⟩
  , ⟨"24",  "Urgent Bills abridged time & 90-day sunset", .tierA_exact, "Legislation"⟩
  , ⟨"25",  "Presidential signature (5–7 day window) & Art. 25.5.4° Irish primacy", .tierA_exact, "Bilingual"⟩
  , ⟨"26",  "Reference of Bills to Supreme Court (7-day refer, 60-day decision)", .tierA_exact, "Legislation"⟩
  , ⟨"27",  "Reference of Bills to the People (joint petition)", .tierA_exact, "Legislation"⟩
  , ⟨"28",  "The Government: 7–15 members, min 5 TDs, caretaker continuity, Art. 28.3.3° emergency", .tierA_exact, "Government"⟩
  , ⟨"28a", "Local Government", .tierB_parameterized, "Corpus"⟩
  , ⟨"29",  "International Relations, Treaty Dualism & EU Art. 29.4.6°", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"30",  "The Attorney General", .tierA_exact, "Corpus"⟩
  , ⟨"31",  "The Council of State", .tierA_exact, "Legislation"⟩
  , ⟨"32",  "Consultation of Council of State", .tierA_exact, "Legislation"⟩
  , ⟨"33",  "Comptroller and Auditor General", .tierA_exact, "Corpus"⟩
  , ⟨"34",  "The Courts: validity jurisdiction (34.3.2°) & Art. 26 immunity (34.3.3°)", .tierA_exact, "CourtsAndEU"⟩
  , ⟨"35",  "Judges: independence & removal by both Houses (35.4)", .tierA_exact, "CourtsAndEU"⟩
  , ⟨"36",  "Regulation of courts by law", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"37",  "Limited functions and powers of a judicial nature", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"38",  "Trial of offences (jury, minor offences, special courts)", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"39",  "Treason definition", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"40",  "Personal rights (open-world catalogue, proportionality, habeas corpus)", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"41",  "The Family & Marriage", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"42",  "Education", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"42a", "Children", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"43",  "Private Property", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"44",  "Religion", .tierB_parameterized, "CourtsAndEU"⟩
  , ⟨"45",  "Directive Principles of Social Policy (proved non-justiciable quarantine)", .tierC_declaratory, "Theorems"⟩
  , ⟨"46",  "Amendment of the Constitution (Dáil initiation + both Houses + referendum)", .tierA_exact, "Legislation"⟩
  , ⟨"47",  "The Referendum (Art. 47.1 vs 47.2 asymmetry)", .tierA_exact, "Referendum"⟩
  , ⟨"48",  "Repeal of Constitution of Saorstát Éireann", .tierC_declaratory, "Corpus"⟩
  , ⟨"49",  "Succession of State powers to the Government", .tierA_exact, "Corpus"⟩
  , ⟨"50",  "Continuance of pre-1937 laws iff consistent with Constitution", .tierB_parameterized, "CourtsAndEU"⟩
  ]

/-- Lean kernel proof: the registry accounts for every single one of the 52 articles
    ingested from the official bilingual Irish Statute Book text, in exact order. -/
theorem registry_matches_official_corpus_100_percent :
    entries.map (·.articleId) = Corpus.articles.map (·.id) := by
  decide

theorem registry_total_is_52 : entries.length = 52 := by
  decide

end IeLaw.Constitution.Registry
