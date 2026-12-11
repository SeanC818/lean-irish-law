import IeLaw.Kernel

/-!
# IeLaw.Acts.OrganisationOfWorkingTime1997 (Generated)

Official eISB XML: https://www.irishstatutebook.ie/eli/1997/act/20/enacted/en/xml
Title: ORGANISATION OF WORKING TIME ACT, 1997 (No. 20 of 1997)
Sections: 41 | Valid internal refs: 75 | Flagged refs: 1
-/

namespace IeLaw.Acts.OrganisationOfWorkingTime1997

def sections : List Section :=
  [
    { number := "1", title := "Short title and commencement.", subsections := ["1", "2"], sha256 := "0e5322a51ec4b620" },
    { number := "2", title := "Interpretation.", subsections := ["1", "2", "3"], sha256 := "2bd8bd438ac9f98e" },
    { number := "3", title := "Non-application of Act or provisions thereof.", subsections := ["1", "2", "3", "4", "5", "6"], sha256 := "74b9b37ca3d9b023" },
    { number := "4", title := "Exemptions.", subsections := ["1", "2", "3", "4", "5", "6"], sha256 := "371a15734eee15b6" },
    { number := "5", title := "Employer relieved from complying with certain provisions in certain circumstances.", subsections := [], sha256 := "ce0b24f56a951f59" },
    { number := "6", title := "Compensatory rest periods.", subsections := ["1", "2", "3"], sha256 := "b1762ede741d9077" },
    { number := "7", title := "Regulations and orders.", subsections := ["1", "2", "3", "4", "5"], sha256 := "c2197d27e05f3708" },
    { number := "8", title := "Inspectors.", subsections := ["1", "2", "3", "4", "5", "6", "7", "8", "9"], sha256 := "10581aac7491ee79" },
    { number := "9", title := "Repeals.", subsections := [], sha256 := "e60b657f382001f7" },
    { number := "10", title := "Expenses.", subsections := [], sha256 := "39f873bf1bfa5c88" },
    { number := "11", title := "Daily rest period.", subsections := [], sha256 := "4ad9ab9f32e9c70c" },
    { number := "12", title := "Rests and intervals at work.", subsections := ["1", "2", "3", "4"], sha256 := "e2f81a15967b5bc8" },
    { number := "13", title := "Weekly rest periods.", subsections := ["1", "2", "3", "4", "5", "6"], sha256 := "b6ab8c8b0120ebf8" },
    { number := "14", title := "Sunday work: supplemental provisions.", subsections := ["1", "2", "3", "4", "5", "6"], sha256 := "add629092fc80766" },
    { number := "15", title := "Weekly working hours.", subsections := ["1", "2", "3", "4", "5"], sha256 := "abf4fc6390314e38" },
    { number := "16", title := "Nightly working hours.", subsections := ["1", "2", "3", "4", "5"], sha256 := "cd742ab3f85ce4c4" },
    { number := "17", title := "Provision of information in relation to working time.", subsections := ["1", "2", "3", "4", "5"], sha256 := "e38b021761f1b8b6" },
    { number := "18", title := "Provision in relation to zero hours working practices.", subsections := ["1", "2", "3", "4", "5", "6"], sha256 := "4f65a4affefd100e" },
    { number := "19", title := "Entitlement to annual leave.", subsections := ["1", "2", "3", "4", "5", "6"], sha256 := "b8d602f182d7467d" },
    { number := "20", title := "Times and pay for annual leave.", subsections := ["1", "2", "3", "4"], sha256 := "c100b115a6463d0e" },
    { number := "21", title := "Entitlement in respect of public holidays.", subsections := ["1", "2", "3", "4", "5", "6"], sha256 := "417fb5f1b9ebd97f" },
    { number := "22", title := "Public holidays: supplemental provisions.", subsections := ["1", "2"], sha256 := "ad634ca1aee89fd2" },
    { number := "23", title := "Compensation on cesser of employment.", subsections := ["1", "2", "3", "4", "5"], sha256 := "0920abb1a7ac377d" },
    { number := "24", title := "Approval of collective agreements by Labour Court.", subsections := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"], sha256 := "1e12fd80b161ad43" },
    { number := "25", title := "Records.", subsections := ["1", "2", "3", "4"], sha256 := "77f9d8d3ea14a46b" },
    { number := "26", title := "Refusal by an employee to co-operate with employer in breaching Act.", subsections := ["1", "2"], sha256 := "20dc8a732a122c44" },
    { number := "27", title := "Complaints to rights commissioner.", subsections := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"], sha256 := "6a12a1dc97d74cab" },
    { number := "28", title := "Appeals from and enforcement of recommendations of rights commissioner.", subsections := ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"], sha256 := "db38df918d5f720c" },
    { number := "29", title := "Enforcement of determinations of Labour Court.", subsections := ["1", "2", "3", "4"], sha256 := "ec8af4b0f17a129b" },
    { number := "30", title := "Evidence of failure to attend before or give evidence or produce documents to Labour Court.", subsections := [], sha256 := "dd9fe2d00cfb9310" },
    { number := "31", title := "References to rights commissioner by Minister.", subsections := [], sha256 := "3efa544fcf55eab9" },
    { number := "32", title := "Provisions in relation to outworkers who are employees.", subsections := ["1", "2", "3"], sha256 := "b35b11b3e8bb7854" },
    { number := "33", title := "Prohibition on double employment.", subsections := ["1", "2", "3", "4"], sha256 := "44f0cbc5fce07d2a" },
    { number := "34", title := "Penalties, proceedings, etc.", subsections := ["1", "2", "3", "4", "5"], sha256 := "df5e5fde651265c6" },
    { number := "35", title := "Codes of practice.", subsections := ["1", "2", "3", "4", "5", "6", "7", "8"], sha256 := "80a82e81d2cbaf77" },
    { number := "36", title := "Provisions in relation to Protection of Young Persons (Employment) Act, 1996.", subsections := ["1", "2", "3", "4"], sha256 := "43e5afefda4ffdbd" },
    { number := "37", title := "Voidance of certain provisions.", subsections := [], sha256 := "01b7681bc4085626" },
    { number := "38", title := "Amendment of section 51 of Safety, Health and Welfare at Work Act, 1989.", subsections := [], sha256 := "83915b5641ece8b0" },
    { number := "39", title := "Powers of rights commissioner, Employment Appeals Tribunal or Labour Court in certain cases.", subsections := ["1", "2", "3", "4", "5"], sha256 := "29ca4b4bcfdf9a94" },
    { number := "40", title := "Alternative means of claiming relief in cases of non-compliance with Part III.", subsections := ["1", "2", "3", "4"], sha256 := "083df3bae5e2947a" },
    { number := "41", title := "Increase of penalties under certain enactments.", subsections := ["1", "2", "3", "4"], sha256 := "2fcc1efb6fc92049" }
  ]

def validCrossRefs : List CrossRef :=
  [
    { sourceSection := "2", targetSection := "19", targetSubsection := "", quote := "construed in accordance with section 19; collective agreement means an agreemen" },
    { sourceSection := "2", targetSection := "4", targetSubsection := "", quote := "on order means an order under section 48 of the Industrial Relations Act, 1990;" },
    { sourceSection := "2", targetSection := "2", targetSubsection := "", quote := "the meaning assigned to it by section 25 of the Industrial Relations Act, 1946;" },
    { sourceSection := "3", targetSection := "7", targetSubsection := "", quote := "ed by an order in force under section 7 (4), be construed as a reference to the" },
    { sourceSection := "4", targetSection := "6", targetSubsection := "", quote := "4 4.(1) Without prejudice to section 6, section 11 or 13 or, as appropriate, b" },
    { sourceSection := "4", targetSection := "11", targetSubsection := "", quote := "thout prejudice to section 6, section 11 or 13 or, as appropriate, both these se" },
    { sourceSection := "4", targetSection := "11", targetSubsection := "", quote := "he rest period referred to in section 11 or 13 or, as the case may be, both thos" },
    { sourceSection := "4", targetSection := "6", targetSubsection := "", quote := "ons. (2) Without prejudice to section 6, sections 11 and 13 shall not apply to" },
    { sourceSection := "4", targetSection := "11", targetSubsection := "", quote := "xempt from the application of section 11, 12, 13, 16 or 17 any activity referred" },
    { sourceSection := "4", targetSection := "6", targetSubsection := "", quote := "ion may, without prejudice to section 6, provide that any such exemption shall" },
    { sourceSection := "4", targetSection := "6", targetSubsection := "", quote := "ons. (5) Without prejudice to section 6, if (a) a collective agreement that for" },
    { sourceSection := "4", targetSection := "24", targetSubsection := "", quote := "of by the Labour Court under section 24, or (b) a registered employment agreeme" },
    { sourceSection := "4", targetSection := "11", targetSubsection := "", quote := "ment agreement, provides that section 11, 12 or 13 shall not apply in relation t" },
    { sourceSection := "4", targetSection := "11", targetSubsection := "", quote := "or classes of such employees, section 11, 12 or 13, as the case may be, shall no" },
    { sourceSection := "4", targetSection := "6", targetSubsection := "", quote := "ees. (6) Without prejudice to section 6, an employment regulation order may inc" },
    { sourceSection := "4", targetSection := "11", targetSubsection := "", quote := "ore provisions providing that section 11, 12 or 13 shall not apply in relation t" },
    { sourceSection := "5", targetSection := "6", targetSubsection := "", quote := "ces. 5 5.Without prejudice to section 6, an employer shall not be obliged to co" },
    { sourceSection := "5", targetSection := "11", targetSubsection := "", quote := "not be obliged to comply with section 11, 12, 13, 16 or 17 where due to exceptio" },
    { sourceSection := "6", targetSection := "4", targetSubsection := "", quote := "gulation order referred to in section 4 that exempt any activity from the appli" },
    { sourceSection := "6", targetSection := "11", targetSubsection := "", quote := "ivity from the application of section 11, 12 or 13 or provide that any of these" },
    { sourceSection := "6", targetSection := "11", targetSubsection := "", quote := "case may be, provided for by section 11, 12 or 13. (2) Where by reason of the o" },
    { sourceSection := "6", targetSection := "4", targetSubsection := "", quote := "n of subsection (1) or (2) of section 4, or section 5, an employee is not entit" },
    { sourceSection := "6", targetSection := "5", targetSubsection := "", quote := "n (1) or (2) of section 4, or section 5, an employee is not entitled to the res" },
    { sourceSection := "6", targetSection := "11", targetSubsection := "", quote := "eriod or break referred to in section 11, 12, or 13 the employer concerned shall" },
    { sourceSection := "6", targetSection := "4", targetSubsection := "", quote := "n of subsection (1) or (2) of section 4, or section 5. (3) The reference in sub" },
    { sourceSection := "6", targetSection := "5", targetSubsection := "", quote := "n (1) or (2) of section 4, or section 5. (3) The reference in subsection (2) (b" },
    { sourceSection := "7", targetSection := "1", targetSubsection := "", quote := "ct (other than an order under section 1 (2) but including an order under this s" },
    { sourceSection := "7", targetSection := "1", targetSubsection := "", quote := "ct (other than an order under section 1 (2)) shall be laid before each House of" },
    { sourceSection := "13", targetSection := "11", targetSubsection := "", quote := "a rest period referred to in section 11. (2) Subject to subsection (3), an empl" },
    { sourceSection := "15", targetSection := "5", targetSubsection := "", quote := "to any matter referred to in section 5, it would not be practicable (if a refe" },
    { sourceSection := "15", targetSection := "24", targetSubsection := "", quote := "of by the Labour Court under section 24 may specify, for the purposes of subsec" },
    { sourceSection := "16", targetSection := "15", targetSubsection := "", quote := "ear. (2) Without prejudice to section 15, an employer shall not permit a night w" },
    { sourceSection := "16", targetSection := "24", targetSubsection := "", quote := "of by the Labour Court under section 24. (3) In subsection (2) special category" },
    { sourceSection := "16", targetSection := "28", targetSubsection := "", quote := "uirement of regulations under section 28 (1) of the Safety, Health and Welfare a" },
    { sourceSection := "16", targetSection := "13", targetSubsection := "", quote := "the employee concerned under section 13 (2) (save so much of it as exceeds 24 h" },
    { sourceSection := "16", targetSection := "13", targetSubsection := "", quote := "the employee concerned under section 13 (3) (save so much of each of those peri" },
    { sourceSection := "22", targetSection := "21", targetSubsection := "", quote := "in respect of a day off under section 21, and (b) of an employee's additional da" },
    { sourceSection := "22", targetSection := "21", targetSubsection := "", quote := "tion. (2) For the purposes of section 21, time off granted to an employee under" },
    { sourceSection := "22", targetSection := "19", targetSubsection := "", quote := "mployee under that section or section 19 shall be regarded as time worked by the" },
    { sourceSection := "23", targetSection := "21", targetSubsection := "", quote := "his or her entitlements under section 21 in respect of the said public holiday," },
    { sourceSection := "24", targetSection := "4", targetSubsection := "", quote := "tive agreement referred to in section 4, 15 or 16 or paragraph 4 (a) of the Fir" },
    { sourceSection := "24", targetSection := "4", targetSubsection := "", quote := "tive agreement referred to in section 4, 15 or 16, the Labour Court is satisfie" },
    { sourceSection := "27", targetSection := "6", targetSubsection := "2", quote := "e following sections, namely, section 6(2), sections 11 to 23, or section 26, (b)" },
    { sourceSection := "27", targetSection := "26", targetSubsection := "", quote := "n 6(2), sections 11 to 23, or section 26, (b) the provision referred to in secti" },
    { sourceSection := "27", targetSection := "6", targetSubsection := "1", quote := "the provision referred to in section 6(1) of regulations, a collective agreement," },
    { sourceSection := "28", targetSection := "27", targetSubsection := "", quote := "f a rights commissioner under section 27 and, if the party does so, the Labour C" },
    { sourceSection := "28", targetSection := "39", targetSubsection := "", quote := "be final and conclusive. (7) Section 39 (17) of the Redundancy Payments Act, 19" },
    { sourceSection := "29", targetSection := "27", targetSubsection := "", quote := "relation to a complaint under section 27 within 6 weeks from the date on which t" },
    { sourceSection := "29", targetSection := "2", targetSubsection := "", quote := "on at the rate referred to in section 22 of the Courts Act, 1981, in respect of" },
    { sourceSection := "30", targetSection := "39", targetSubsection := "", quote := "notice under paragraph (c) of section 39 (17) of the Redundancy Payments Act, 19" },
    { sourceSection := "30", targetSection := "28", targetSubsection := "", quote := "ents Act, 1967 (as adapted by section 28 (7)) required to attend before the Labo" },
    { sourceSection := "30", targetSection := "39", targetSubsection := "", quote := "der paragraph (e) of the said section 39 (17) (as so adapted) be evidence of the" },
    { sourceSection := "31", targetSection := "27", targetSubsection := "", quote := "vision (within the meaning of section 27) in relation to a particular employee," },
    { sourceSection := "31", targetSection := "27", targetSubsection := "", quote := "ployee, (b) a complaint under section 27, in relation to the matter, has not bee" },
    { sourceSection := "31", targetSection := "27", targetSubsection := "", quote := "the employee concerned under section 27." },
    { sourceSection := "34", targetSection := "8", targetSubsection := "", quote := "ceedings for an offence under section 8 or a further offence, in relation to su" },
    { sourceSection := "34", targetSection := "10", targetSubsection := "", quote := "Minister. (5) Notwithstanding section 10 (4) of the Petty Sessions (Ireland) Act" },
    { sourceSection := "35", targetSection := "6", targetSubsection := "", quote := "ction of this Act (other than section 6 (2)) or, in the case of a request by th" },
    { sourceSection := "35", targetSection := "6", targetSubsection := "", quote := "ction of this Act (other than section 6 (2)) specified in the request. (3) The" },
    { sourceSection := "35", targetSection := "6", targetSubsection := "", quote := "practice for the purposes of section 6 (2). (4) In preparing a code of practic" },
    { sourceSection := "36", targetSection := "1", targetSubsection := "", quote := "ligation of an employer under section 15 of the Act of 1996 to keep the records" },
    { sourceSection := "36", targetSection := "2", targetSubsection := "", quote := "rolled. (4) Subsection (2) of section 22 of the Act of 1996 is hereby amended b" },
    { sourceSection := "38", targetSection := "5", targetSubsection := "", quote := "fare at Work Act, 1989. 38 38.Section 51 of the Safety, Health and Welfare at W" },
    { sourceSection := "40", targetSection := "27", targetSubsection := "", quote := "spect of such a failure under section 27, include in proceedings to be institute" },
    { sourceSection := "40", targetSection := "39", targetSubsection := "", quote := "t referred to in the Table to section 39 (2) a claim for relief in respect of su" },
    { sourceSection := "40", targetSection := "27", targetSubsection := "", quote := "commissioner may grant under section 27 (3) in respect of such a claim and in s" },
    { sourceSection := "40", targetSection := "27", targetSubsection := "", quote := "ployee the limit specified in section 27 (3) in relation to compensation under t" },
    { sourceSection := "40", targetSection := "27", targetSubsection := "", quote := "b) subsections (4) and (5) of section 27 shall apply to the hearing of the holid" },
    { sourceSection := "40", targetSection := "27", targetSubsection := "", quote := "hearing of a complaint under section 27 by a rights commissioner. (3) In this s" },
    { sourceSection := "40", targetSection := "39", targetSubsection := "", quote := "the same meaning as it has in section 39. (4) References in this section to the" },
    { sourceSection := "40", targetSection := "39", targetSubsection := "", quote := "t referred to in the Table to section 39 (2) shall be construed in accordance wi" },
    { sourceSection := "40", targetSection := "39", targetSubsection := "", quote := "rdance with subsection (5) of section 39." },
    { sourceSection := "41", targetSection := "4", targetSubsection := "", quote := "certain enactments. 41 41.(1) Section 49 of the Safety, Health and Welfare at W" },
    { sourceSection := "41", targetSection := "5", targetSubsection := "", quote := "rous Substances Act, 1972) of section 58 of the Safety, Health and Welfare at W" },
    { sourceSection := "41", targetSection := "3", targetSubsection := "", quote := "occurs in that paragraph. (3) Section 39 of the Safety, Health and Welfare (Off" }
  ]

def flaggedCrossRefs : List CrossRef :=
  [
    { sourceSection := "38", targetSection := "51", targetSubsection := "", quote := "Amendment of section 51 of Safety, Health and Welfare at Work A" }
  ]

def doc : ActDoc :=
  { slug := "organisation_of_working_time_1997",
    title := "ORGANISATION OF WORKING TIME ACT, 1997",
    year := 1997,
    number := 20,
    enacted := "19970507",
    url := "https://www.irishstatutebook.ie/eli/1997/act/20/enacted/en/xml",
    sha256 := "b510aaacf2b23572",
    sections := sections,
    refs := validCrossRefs ++ flaggedCrossRefs }

set_option maxRecDepth 100000 in
/-- Lean kernel theorem: all section designations in this Act are unique. -/
theorem unique_section_numbers : doc.hasUniqueSectionNumbers = true := by decide

set_option maxRecDepth 100000 in
/-- Lean kernel theorem: every internal cross-reference in `validCrossRefs`
    resolves to an existing in-force section (and subsection where present). -/
theorem valid_refs_checked : doc.allRefsValid validCrossRefs = true := by decide

set_option maxRecDepth 100000 in
/-- Lean kernel theorem: every reference in `flaggedCrossRefs` fails resolution
    against this Act's parsed structure (kernel-proved reference candidates). -/
theorem flagged_refs_all_fail :
    flaggedCrossRefs.all (fun r => !doc.refValid r) = true := by decide

end IeLaw.Acts.OrganisationOfWorkingTime1997
