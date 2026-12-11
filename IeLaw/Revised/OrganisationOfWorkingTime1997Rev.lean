import IeLaw.Kernel

/-!
# IeLaw.Revised.OrganisationOfWorkingTime1997Rev (Generated)

Official LRC Revised Act: https://revisedacts.lawreform.ie/eli/1997/act/20/revised/en/html
Title: Organisation of Working Time Act 1997 (Revised) (Updated to: 20 January 2025)
Sections: 42 (6 repealed) | Proved-valid live refs: 53 | Kernel-proved broken/repealed refs: 1
-/

namespace IeLaw.Revised.OrganisationOfWorkingTime1997Rev

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

def sections_0 : Array Section :=
  #[
    { number := "1", title := "Short title and commencement.", subsections := [], status := .inForce, sha256 := "735f1f056fbdc818" },
    { number := "2", title := "Interpretation.", subsections := [], status := .inForce, sha256 := "6cb498bb68d36e5d" },
    { number := "3", title := "Non-application of Act or provisions thereof.", subsections := [], status := .inForce, sha256 := "aba965c9dc7b2bdb" },
    { number := "4", title := "Exemptions.", subsections := [], status := .inForce, sha256 := "b0f932337e448a35" },
    { number := "5", title := "Employer relieved from complying with certain provisions in certain circumstance", subsections := [], status := .inForce, sha256 := "f419d16e6def191e" },
    { number := "6", title := "Compensatory rest periods.", subsections := [], status := .inForce, sha256 := "214083406a43940c" },
    { number := "7", title := "Regulations and orders.", subsections := [], status := .inForce, sha256 := "ca9c254adc07e585" },
    { number := "8", title := "Inspectors.", subsections := [], status := .repealed, sha256 := "6dc73fb13f2d2617" },
    { number := "9", title := "Repeals.", subsections := [], status := .inForce, sha256 := "6677961e06ed29d2" },
    { number := "10", title := "Expenses.", subsections := [], status := .inForce, sha256 := "d0656bba7a73b906" },
    { number := "11", title := "Daily rest period.", subsections := [], status := .inForce, sha256 := "2ec1b89569509376" },
    { number := "12", title := "Rests and intervals at work.", subsections := [], status := .inForce, sha256 := "535a1f072d4a230d" },
    { number := "13", title := "Weekly rest periods.", subsections := [], status := .inForce, sha256 := "a1997bbc919c1fa2" },
    { number := "14", title := "Sunday work: supplemental provisions.", subsections := [], status := .inForce, sha256 := "659db102e48d2052" },
    { number := "15", title := "Weekly working hours.", subsections := [], status := .inForce, sha256 := "967013a4f9c09210" },
    { number := "16", title := "Nightly working hours.", subsections := [], status := .inForce, sha256 := "16eec88ee703ff55" },
    { number := "17", title := "Provision of information in relation to working time.", subsections := [], status := .inForce, sha256 := "7577ab2a05f8d87b" },
    { number := "18", title := "Prohibition of zero hours working practices in certain circumstances and minimum", subsections := [], status := .inForce, sha256 := "600d3f289391a122" },
    { number := "18A", title := "Banded hours", subsections := [], status := .inForce, sha256 := "0851ad5f810b92a0" },
    { number := "19", title := "Entitlement to annual leave.", subsections := [], status := .inForce, sha256 := "b5838cb84db624b0" },
    { number := "20", title := "Times and pay for annual leave.", subsections := [], status := .inForce, sha256 := "1e76cde144a5dde6" },
    { number := "21", title := "Entitlement in respect of public holidays.", subsections := [], status := .inForce, sha256 := "8f7dd6e1071d24ef" },
    { number := "22", title := "Public holidays: supplemental provisions.", subsections := [], status := .inForce, sha256 := "671be6cdac9b4964" },
    { number := "23", title := "Compensation on cesser of employment.", subsections := [], status := .inForce, sha256 := "d4232c260527090d" },
    { number := "24", title := "Approval of collective agreements by Labour Court.", subsections := [], status := .inForce, sha256 := "1d094153774d9f32" },
    { number := "25", title := "Records.", subsections := [], status := .inForce, sha256 := "e53ccfbf6f374ef0" },
    { number := "26", title := "Refusal by an employee to co-operate with employer in breaching Act.", subsections := [], status := .inForce, sha256 := "1ed53e7d30b22971" },
    { number := "27", title := "Complaints to rights commissioner.", subsections := [], status := .inForce, sha256 := "39484fee54bae08f" },
    { number := "28", title := "Decision of Labour Court on appeal from decision referred to in section 27(3).", subsections := [], status := .inForce, sha256 := "2d889955e07c4b3d" },
    { number := "29", title := "Enforcement of determinations of Labour Court.", subsections := [], status := .repealed, sha256 := "1cb6db8f70902081" },
    { number := "30", title := "Evidence of failure to attend before or give evidence or produce documents to La", subsections := [], status := .repealed, sha256 := "100cee6676828492" },
    { number := "31", title := "References to rights commissioner by Minister.", subsections := [], status := .repealed, sha256 := "fd3644aca058c6c8" },
    { number := "32", title := "Provisions in relation to outworkers who are employees.", subsections := [], status := .inForce, sha256 := "1b2a12ebe9dbe267" },
    { number := "33", title := "Prohibition on double employment.", subsections := [], status := .inForce, sha256 := "335d7ad538e19e29" },
    { number := "34", title := "Penalties, proceedings, etc.", subsections := [], status := .inForce, sha256 := "db786c23373a903a" },
    { number := "35", title := "Codes of practice.", subsections := [], status := .inForce, sha256 := "7629d0161c43bd8b" },
    { number := "36", title := "Provisions in relation to Protection of Young Persons (Employment) Act, 1996 .", subsections := [], status := .inForce, sha256 := "e60eb8151e5ff8b9" },
    { number := "37", title := "Voidance of certain provisions.", subsections := [], status := .inForce, sha256 := "3713ca089cb0b29a" },
    { number := "38", title := "Amendment of section 51 of Safety, Health and Welfare at Work Act, 1989 .", subsections := [], status := .repealed, sha256 := "4e1c7eb6811d958a" },
    { number := "39", title := "Powers of rights commissioner, Employment Appeals Tribunal or Labour Court in ce", subsections := [], status := .inForce, sha256 := "0a0ace673cd27a99" },
    { number := "40", title := "Alternative means of claiming relief in cases of non-compliance with Part III .", subsections := [], status := .inForce, sha256 := "8b0a025bac752ad7" },
    { number := "41", title := "Increase of penalties under certain enactments.", subsections := [], status := .repealed, sha256 := "96ac8c1675e0a4c8" }
  ]

def sectionChunks : Array (Array Section) := #[sections_0]

def validCrossRefs_0 : List CrossRef :=
  [
    { sourceSection := "2", targetSection := "19", targetIdx := some 19, quote := "ll be construed in accordance with section 19 ; “ collective agreement ” means an agreemen" },
    { sourceSection := "3", targetSection := "7", targetIdx := some 6, quote := "amended by an order in force under section 7 (4) , be construed as a reference to the firs" },
    { sourceSection := "4", targetSection := "6", targetIdx := some 5, quote := "4. — (1) Without prejudice to section 6 , section 11 or 13 or, as appropriate, both" },
    { sourceSection := "4", targetSection := "11", targetIdx := some 10, quote := ") Without prejudice to section 6 , section 11 or 13 or, as appropriate, both these section" },
    { sourceSection := "4", targetSection := "11", targetIdx := some 10, quote := "of the rest period referred to in section 11 or 13 or, as the case may be, both those sec" },
    { sourceSection := "4", targetSection := "6", targetIdx := some 5, quote := "sections. (2) Without prejudice to section 6 , sections 11 and 13 shall not apply to a pe" },
    { sourceSection := "4", targetSection := "11", targetIdx := some 10, quote := "ons exempt from the application of section 11 , 12 , 13 , 16 or 17 any activity referred t" },
    { sourceSection := "4", targetSection := "6", targetIdx := some 5, quote := "bsection may, without prejudice to section 6 , provide that any such exemption shall not" },
    { sourceSection := "4", targetSection := "6", targetIdx := some 5, quote := "ulations. (5) Without prejudice to section 6 , if— ( a) a collective agreement that for t" },
    { sourceSection := "4", targetSection := "24", targetIdx := some 24, quote := "roved of by the Labour Court under section 24 , or ( b ) a registered employment agreement" },
    { sourceSection := "4", targetSection := "11", targetIdx := some 10, quote := "lass or classes of such employees, section 11 , 12 or 13 , as the case may be, shall not a" },
    { sourceSection := "4", targetSection := "6", targetIdx := some 5, quote := "mployees. (6) Without prejudice to section 6 , an employment regulation order may include" },
    { sourceSection := "5", targetSection := "6", targetIdx := some 5, quote := "5. — Without prejudice to section 6 , an employer shall not be obliged to comply" },
    { sourceSection := "5", targetSection := "11", targetIdx := some 10, quote := "hall not be obliged to comply with section 11 , 12 , 13 , 16 , 17 or 18A ] where due to ex" },
    { sourceSection := "6", targetSection := "4", targetIdx := some 3, quote := "nt regulation order referred to in section 4 that exempt any activity from the applicatio" },
    { sourceSection := "6", targetSection := "11", targetIdx := some 10, quote := "y activity from the application of section 11 , 12 or 13 or provide that any of these sect" },
    { sourceSection := "6", targetSection := "11", targetIdx := some 10, quote := "s the case may be, provided for by section 11 , 12 or 13 . (2) Where by reason of the oper" },
    { sourceSection := "6", targetSection := "4", targetIdx := some 3, quote := "ration of subsection (1) or (2) of section 4 , or section 5 , an employee is not entitled" },
    { sourceSection := "6", targetSection := "5", targetIdx := some 4, quote := "ction (1) or (2) of section 4 , or section 5 , an employee is not entitled to the rest pe" },
    { sourceSection := "6", targetSection := "11", targetIdx := some 10, quote := "est period or break referred to in section 11 , 12 , or 13 the employer concerned shall— (" },
    { sourceSection := "6", targetSection := "4", targetIdx := some 3, quote := "ration of subsection (1) or (2) of section 4 , or section 5 . (3) The reference in subsec" },
    { sourceSection := "6", targetSection := "5", targetIdx := some 4, quote := "ction (1) or (2) of section 4 , or section 5 . (3) The reference in subsection (2) (b) to" },
    { sourceSection := "7", targetSection := "1", targetIdx := some 0, quote := "his Act (other than an order under section 1 (2) but including an order under this subsect" },
    { sourceSection := "7", targetSection := "1", targetIdx := some 0, quote := "his Act (other than an order under section 1 (2) ) shall be laid before each House of the " },
    { sourceSection := "13", targetSection := "11", targetIdx := some 10, quote := "means a rest period referred to in section 11 . (2) Subject to subsection (3) , an employe" },
    { sourceSection := "15", targetSection := "5", targetIdx := some 4, quote := "e due to any matter referred to in section 5 , it would not be practicable (if a referenc" },
    { sourceSection := "15", targetSection := "24", targetIdx := some 24, quote := "roved of by the Labour Court under section 24 may specify, for the purposes of subsection" },
    { sourceSection := "16", targetSection := "15", targetIdx := some 14, quote := "hat year. (2) Without prejudice to section 15 , an employer shall not permit a night worke" },
    { sourceSection := "16", targetSection := "24", targetIdx := some 24, quote := "roved of by the Labour Court under section 24 . (3) In subsection (2) “ special category n" },
    { sourceSection := "16", targetSection := "13", targetIdx := some 12, quote := "ed to the employee concerned under section 13 (2) (save so much of it as exceeds 24 hours)" },
    { sourceSection := "16", targetSection := "13", targetIdx := some 12, quote := "ed to the employee concerned under section 13 (3) (save so much of each of those periods a" },
    { sourceSection := "18A", targetSection := "5", targetIdx := some 4, quote := "d, ( c ) in circumstances to which section 5 applies, or ( d ) where the average of the h" },
    { sourceSection := "18A", targetSection := "27", targetIdx := some 27, quote := "and of hours. (10) Notwithstanding section 27(3)(c) , a decision in accordance with subsec" },
    { sourceSection := "18A", targetSection := "18", targetIdx := some 17, quote := "diately before the commencement of section 18 A shall be reckonable for the purposes of th" },
    { sourceSection := "22", targetSection := "21", targetIdx := some 21, quote := "paid in respect of a day off under section 21 , and ( b ) of an employee’s additional day’" },
    { sourceSection := "22", targetSection := "21", targetIdx := some 21, quote := "t section. (2) For the purposes of section 21 , time off granted to an employee under that" },
    { sourceSection := "22", targetSection := "19", targetIdx := some 19, quote := "an employee under that section or section 19 shall be regarded as time worked by the empl" },
    { sourceSection := "23", targetSection := "20", targetIdx := some 20, quote := "paragraph (c) of subsection (1) of section 20 applies, the current leave year, (ii) in rel" },
    { sourceSection := "24", targetSection := "4", targetIdx := some 3, quote := "ollective agreement referred to in section 4 , 15 or 16 or paragraph 4 (a) of the First S" },
    { sourceSection := "24", targetSection := "4", targetIdx := some 3, quote := "ollective agreement referred to in section 4 , 15 or 16 or regulation 9(4) or 10(2) of th" },
    { sourceSection := "27", targetSection := "6", targetIdx := some 5, quote := "of the following sections, namely, section 6 (2) , sections 11 to 23 , or section 26 , ( a" },
    { sourceSection := "27", targetSection := "26", targetIdx := some 26, quote := "ion 6 (2) , sections 11 to 23 , or section 26 , ( aa ) any of the following regulations of" },
    { sourceSection := "28", targetSection := "27", targetIdx := some 27, quote := "r referred to in subsection (3) of section 27 shall affirm, vary or set aside the decision" },
    { sourceSection := "35", targetSection := "6", targetIdx := some 5, quote := "ny section of this Act (other than section 6 (2) ) or, in the case of a request by the Min" },
    { sourceSection := "35", targetSection := "6", targetIdx := some 5, quote := "a section of this Act (other than section 6 (2) ) specified in the request. (3) The Commis" },
    { sourceSection := "35", targetSection := "6", targetIdx := some 5, quote := "de of practice for the purposes of section 6 (2) . (4) In preparing a code of practice ref" },
    { sourceSection := "40", targetSection := "27", targetIdx := some 27, quote := "in respect of such a failure under section 27 , include in proceedings to be instituted by" },
    { sourceSection := "40", targetSection := "39", targetIdx := some 39, quote := "ctment referred to in the Table to section 39 (2) a claim for relief in respect of such a " },
    { sourceSection := "40", targetSection := "27", targetIdx := some 27, quote := ", ( b ) subsections (4) and (5) of section 27 shall apply to the hearing of the holidays c" },
    { sourceSection := "40", targetSection := "27", targetIdx := some 27, quote := "o the hearing of a complaint under section 27 by a rights commissioner. (3) In this sectio" },
    { sourceSection := "40", targetSection := "39", targetIdx := some 39, quote := "has the same meaning as it has in section 39 . (4) References in this section to the inst" },
    { sourceSection := "40", targetSection := "39", targetIdx := some 39, quote := "ctment referred to in the Table to section 39 (2) shall be construed in accordance with su" },
    { sourceSection := "40", targetSection := "39", targetIdx := some 39, quote := "accordance with subsection (5) of section 39 ." }
  ]

def validCrossRefs : List CrossRef := validCrossRefs_0

def brokenCrossRefs_0 : List CrossRef :=
  [
    { sourceSection := "34", targetSection := "8", targetIdx := none, quote := ") Proceedings for an offence under section 8 or a further offence, in relation to such an" }
  ]

def brokenCrossRefs : List CrossRef := brokenCrossRefs_0

def doc : ActDoc :=
  { slug := "organisation_of_working_time_1997_rev",
    title := "Organisation of Working Time Act 1997 (Revised)",
    year := 1997,
    number := 20,
    enacted := "20 January 2025",
    url := "https://revisedacts.lawreform.ie/eli/1997/act/20/revised/en/html",
    sha256 := "3560eec2d8f00f6f",
    chunkSize := 180,
    sectionChunks := sectionChunks,
    refs := validCrossRefs ++ brokenCrossRefs }

private theorem valid_refs_chunk_0 : doc.allWitnessedRefsValid validCrossRefs_0 = true := by decide

/-- O(1)-witnessed Lean kernel theorem: every live cross-reference in `validCrossRefs`
    resolves to an IN-FORCE section of the consolidated Revised Act. -/
theorem valid_refs_checked : doc.allWitnessedRefsValid validCrossRefs = true :=
  valid_refs_chunk_0

private theorem broken_refs_chunk_0 : brokenCrossRefs_0.all (fun r => !doc.refExistsAnywhere r) = true := by decide

/-- Lean kernel theorem: EVERY reference in `brokenCrossRefs` genuinely fails to resolve
    to any in-force section (either repealed/deleted or absent from the Revised Act). -/
theorem broken_refs_proved : brokenCrossRefs_0.all (fun r => !doc.refExistsAnywhere r) = true := broken_refs_chunk_0

end IeLaw.Revised.OrganisationOfWorkingTime1997Rev
