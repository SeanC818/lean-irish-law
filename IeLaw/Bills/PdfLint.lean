import IeLaw.Kernel

/-!
# IeLaw.Bills.PdfLint (Generated)

Pre-enactment Lean 4 cross-reference verification on live 2026 Oireachtas Bill PDFs
fetched directly from `api.oireachtas.ie`.
-/

namespace IeLaw.Bills.PdfLint

set_option maxRecDepth 50000
set_option maxHeartbeats 2000000

def bill_121_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "c22c999611b45424" },
  { number := "2", title := "", subsections := [], sha256 := "6a492d0f8ec9642c" },
  { number := "3", title := "", subsections := [], sha256 := "d055aef408eb0cea" },
  { number := "4", title := "", subsections := [], sha256 := "c8d2e43d59e60f61" },
  { number := "5", title := "", subsections := [], sha256 := "0d6cde7323167c0c" }
]

def bill_121_2026_validRefs : List CrossRef := [
]

def bill_121_2026_doc : ActDoc :=
  { slug := "bill_121_2026", title := "Appropriation Bill 2026", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/121/eng/initiated/b12126d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_121_2026_sections], refs := bill_121_2026_validRefs }

theorem bill_121_2026_valid_refs_proved : bill_121_2026_doc.allWitnessedRefsValid bill_121_2026_validRefs = true := by decide

def bill_120_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "4b09460111a1c1d6" },
  { number := "2", title := "", subsections := [], sha256 := "45e02a1ed54c05da" },
  { number := "3", title := "", subsections := [], sha256 := "79cc68aec22a7f10" },
  { number := "4", title := "", subsections := [], sha256 := "b1f3915f7d3a475c" },
  { number := "5", title := "", subsections := [], sha256 := "008158351c7411d1" },
  { number := "6", title := "", subsections := [], sha256 := "7682c8d27a2cb198" },
  { number := "7", title := "", subsections := [], sha256 := "e6f421def9bf96d8" },
  { number := "8", title := "", subsections := [], sha256 := "f2b52c6e5013faaf" },
  { number := "9", title := "", subsections := [], sha256 := "6827d5b74d5707a2" },
  { number := "10", title := "", subsections := [], sha256 := "5531616f38a39d9e" },
  { number := "11", title := "", subsections := [], sha256 := "d7985355fcdf3a14" },
  { number := "12", title := "", subsections := [], sha256 := "1b9bdad9e1ae127d" },
  { number := "13", title := "", subsections := [], sha256 := "0375307513077d34" },
  { number := "14", title := "", subsections := [], sha256 := "37f448a754f42e2e" },
  { number := "15", title := "", subsections := [], sha256 := "d3c3d889fc0a2a71" },
  { number := "16", title := "", subsections := [], sha256 := "4b2677adc97ba562" },
  { number := "17", title := "", subsections := [], sha256 := "ac6b763d5260aa89" },
  { number := "18", title := "", subsections := [], sha256 := "eac57a50508baad2" },
  { number := "19", title := "", subsections := [], sha256 := "1566ec6dfce0ed3a" },
  { number := "20", title := "", subsections := [], sha256 := "ce42bb27ec7eb6d4" },
  { number := "21", title := "", subsections := [], sha256 := "6a640d0ff138c7ee" },
  { number := "22", title := "", subsections := [], sha256 := "a8ca0d7f76835ca8" },
  { number := "23", title := "", subsections := [], sha256 := "89a9352e47ebb42e" },
  { number := "24", title := "", subsections := [], sha256 := "51b23c55ff56fa7f" },
  { number := "25", title := "", subsections := [], sha256 := "b6db0ff6de715d09" },
  { number := "26", title := "", subsections := [], sha256 := "2fd3fe9f752ad39b" },
  { number := "27", title := "", subsections := [], sha256 := "fcb15710801fa549" },
  { number := "28", title := "", subsections := [], sha256 := "d3cb3b1d4867d132" },
  { number := "29", title := "", subsections := [], sha256 := "a4c746e9c61b6631" },
  { number := "30", title := "", subsections := [], sha256 := "eecead7eafdbc383" },
  { number := "31", title := "", subsections := [], sha256 := "019f769bff0820bc" },
  { number := "32", title := "", subsections := [], sha256 := "0530d1b0cf6204b7" },
  { number := "33", title := "", subsections := [], sha256 := "7bad269128b4868f" },
  { number := "34", title := "", subsections := [], sha256 := "0c5a5c63bbf41c2b" },
  { number := "35", title := "", subsections := [], sha256 := "85f898579e20d0fd" },
  { number := "36", title := "", subsections := [], sha256 := "d86996f8b702a987" },
  { number := "37", title := "", subsections := [], sha256 := "e0ffecbcdc45b2e1" },
  { number := "38", title := "", subsections := [], sha256 := "b9749c37c633f1aa" },
  { number := "39", title := "", subsections := [], sha256 := "a99600103e14f092" },
  { number := "40", title := "", subsections := [], sha256 := "fe380b16c72ab267" },
  { number := "41", title := "", subsections := [], sha256 := "f957883d60110c64" },
  { number := "42", title := "", subsections := [], sha256 := "1fa8f479d9095490" },
  { number := "43", title := "", subsections := [], sha256 := "476a0202311858e1" },
  { number := "44", title := "", subsections := [], sha256 := "398aa2f46d8dfc37" },
  { number := "45", title := "", subsections := [], sha256 := "f0e4bea40284fef6" },
  { number := "46", title := "", subsections := [], sha256 := "8c498e9b57c5e65e" },
  { number := "47", title := "", subsections := [], sha256 := "9fa2c0b159691a9a" },
  { number := "48", title := "", subsections := [], sha256 := "c81fbc42b351baa6" },
  { number := "49", title := "", subsections := [], sha256 := "cef36ed7a49f98c5" },
  { number := "50", title := "", subsections := [], sha256 := "c07b34ac6ec89fad" },
  { number := "51", title := "", subsections := [], sha256 := "a5db9143fcb88e98" },
  { number := "52", title := "", subsections := [], sha256 := "326cb7e3bc86b7bb" },
  { number := "53", title := "", subsections := [], sha256 := "b1678fd060b1c43b" },
  { number := "54", title := "", subsections := [], sha256 := "f0f4fcc4ec552ceb" },
  { number := "55", title := "", subsections := [], sha256 := "dc009497b3461105" },
  { number := "56", title := "", subsections := [], sha256 := "fcd99521708ba347" },
  { number := "57", title := "", subsections := [], sha256 := "8e23d6d60fb470b9" },
  { number := "58", title := "", subsections := [], sha256 := "16aaa1b52efd45cd" },
  { number := "59", title := "", subsections := [], sha256 := "a296f863834aee47" },
  { number := "60", title := "", subsections := [], sha256 := "716de974820a6825" },
  { number := "61", title := "", subsections := [], sha256 := "b630574ea1936d9f" },
  { number := "62", title := "", subsections := [], sha256 := "0e0eb2c9190ecf4b" },
  { number := "63", title := "", subsections := [], sha256 := "f83e783771dd0f7e" },
  { number := "64", title := "", subsections := [], sha256 := "0ebba943c5f940e5" },
  { number := "65", title := "", subsections := [], sha256 := "6152ea27afd7a64f" },
  { number := "66", title := "", subsections := [], sha256 := "726b391fb5331b33" },
  { number := "67", title := "", subsections := [], sha256 := "fcbc1c31f31862d7" },
  { number := "68", title := "", subsections := [], sha256 := "939ecbbe6a669ea5" },
  { number := "69", title := "", subsections := [], sha256 := "1eeb594d1dd4e84e" },
  { number := "70", title := "", subsections := [], sha256 := "f4ac8026bfa22d22" },
  { number := "71", title := "", subsections := [], sha256 := "48e8d51b577a8cc4" },
  { number := "72", title := "", subsections := [], sha256 := "0e9b18d54c2383fe" },
  { number := "73", title := "", subsections := [], sha256 := "e5e2fcc8395e8a4c" },
  { number := "74", title := "", subsections := [], sha256 := "4ef32c02bd2299ee" },
  { number := "75", title := "", subsections := [], sha256 := "59cff22f5143149a" },
  { number := "76", title := "", subsections := [], sha256 := "b6886e2853e52970" },
  { number := "77", title := "", subsections := [], sha256 := "fd0308906402e2df" },
  { number := "78", title := "", subsections := [], sha256 := "8717c1fdbbe58fa6" },
  { number := "79", title := "", subsections := [], sha256 := "af56868a74bfcc07" },
  { number := "80", title := "", subsections := [], sha256 := "bf6c62b079640afc" },
  { number := "81", title := "", subsections := [], sha256 := "117bdac4c29cbe75" },
  { number := "82", title := "", subsections := [], sha256 := "2e8c3d23d54ddd02" },
  { number := "83", title := "", subsections := [], sha256 := "837288de177289fc" },
  { number := "84", title := "", subsections := [], sha256 := "7a9a197e93edb209" },
  { number := "85", title := "", subsections := [], sha256 := "bd9c69886cd906e0" },
  { number := "86", title := "", subsections := [], sha256 := "b71f5c822b1369c5" },
  { number := "87", title := "", subsections := [], sha256 := "69e38e5cfd93d5dc" },
  { number := "88", title := "", subsections := [], sha256 := "d6b61e46f1706873" },
  { number := "89", title := "", subsections := [], sha256 := "f7ff79344ebaae88" },
  { number := "90", title := "", subsections := [], sha256 := "2d55a6a898b3ebf6" },
  { number := "91", title := "", subsections := [], sha256 := "f799bfc1ae3e0000" },
  { number := "92", title := "", subsections := [], sha256 := "0c877b050ba89f2a" },
  { number := "93", title := "", subsections := [], sha256 := "b301d92f0dd5d735" },
  { number := "94", title := "", subsections := [], sha256 := "119aece7377f1164" },
  { number := "95", title := "", subsections := [], sha256 := "c2bfcd0917b937c7" },
  { number := "96", title := "", subsections := [], sha256 := "c004a939385143ae" },
  { number := "97", title := "", subsections := [], sha256 := "baa5f0b4d228631c" },
  { number := "98", title := "", subsections := [], sha256 := "3813e34ddd247888" },
  { number := "99", title := "", subsections := [], sha256 := "5c172c156b02cdd2" },
  { number := "100", title := "", subsections := [], sha256 := "1cda416827eb6da4" },
  { number := "101", title := "", subsections := [], sha256 := "6de3a0f290148784" },
  { number := "102", title := "", subsections := [], sha256 := "2eb81b8ec24201fe" },
  { number := "103", title := "", subsections := [], sha256 := "136cf759507ce0e1" },
  { number := "104", title := "", subsections := [], sha256 := "c430da4d4c0cfbdb" },
  { number := "105", title := "", subsections := [], sha256 := "e5968874a2a12997" },
  { number := "106", title := "", subsections := [], sha256 := "d3ae0e9dd554a4ce" },
  { number := "107", title := "", subsections := [], sha256 := "667c2977fc6a520b" },
  { number := "108", title := "", subsections := [], sha256 := "ff92702c6aae2509" },
  { number := "109", title := "", subsections := [], sha256 := "ea0df9ca3accb7f7" },
  { number := "110", title := "", subsections := [], sha256 := "79c2ffb65e2975ba" },
  { number := "111", title := "", subsections := [], sha256 := "7aad5f4a0324da33" },
  { number := "112", title := "", subsections := [], sha256 := "e444233bea255e98" },
  { number := "113", title := "", subsections := [], sha256 := "409338abb021311c" },
  { number := "114", title := "", subsections := [], sha256 := "6b8f453294330874" },
  { number := "115", title := "", subsections := [], sha256 := "9f451de8c700c6e4" },
  { number := "116", title := "", subsections := [], sha256 := "fa4ea1297f9e86b2" },
  { number := "117", title := "", subsections := [], sha256 := "89a45512c061a141" },
  { number := "118", title := "", subsections := [], sha256 := "8fe4455339d687d4" },
  { number := "119", title := "", subsections := [], sha256 := "919193cb2e08ba9f" },
  { number := "120", title := "", subsections := [], sha256 := "1e5c44feb269ec7a" },
  { number := "121", title := "", subsections := [], sha256 := "49776337bb5826ca" },
  { number := "122", title := "", subsections := [], sha256 := "309e3744e8cd30da" },
  { number := "123", title := "", subsections := [], sha256 := "32d1370a538c9dcc" },
  { number := "124", title := "", subsections := [], sha256 := "040936a019b1d1bc" },
  { number := "125", title := "", subsections := [], sha256 := "3941d79712a0df62" },
  { number := "126", title := "", subsections := [], sha256 := "6ff25257829e612e" },
  { number := "127", title := "", subsections := [], sha256 := "46eb7dd8601c34a3" },
  { number := "128", title := "", subsections := [], sha256 := "a31c5255c9ee5f8e" },
  { number := "129", title := "", subsections := [], sha256 := "a73fcbd5300db293" },
  { number := "130", title := "", subsections := [], sha256 := "6c4ee4b7a569db19" },
  { number := "131", title := "", subsections := [], sha256 := "a8594e3a4b071b16" }
]

def bill_120_2026_validRefs : List CrossRef := [
  { sourceSection := "1", targetSection := "123", targetIdx := some 122, quote := "ulation Acts 1999 to 2021 and section 123 may be cited together as the Electricity Reg" },
  { sourceSection := "1", targetSection := "126", targetIdx := some 125, quote := "Health Acts 1947 to 2024 and section 126 may be cited together as the Health Acts 194" },
  { sourceSection := "1", targetSection := "124", targetIdx := some 123, quote := "ulation Acts 2002 to 2023 and section 124 may be cited together as the Communications" },
  { sourceSection := "1", targetSection := "127", targetIdx := some 126, quote := "Data) Acts 2011 and 2014 and section 127 may be cited together as the Communications" },
  { sourceSection := "1", targetSection := "123", targetIdx := some 122, quote := "or different provisions. (10) Section 123 shall come into operation on such day or day" },
  { sourceSection := "1", targetSection := "131", targetIdx := some 130, quote := "or different provisions. (12) Section 131 shall come into operation on such day or day" },
  { sourceSection := "2", targetSection := "10", targetIdx := some 9, quote := "construed in accordance with section 10; “appointed day” means the day appointed und" },
  { sourceSection := "2", targetSection := "9", targetIdx := some 8, quote := "means the day appointed under section 9; “authorised officer”, in relation to the re" },
  { sourceSection := "2", targetSection := "57", targetIdx := some 56, quote := "eans a person appointed under section 57(1) by that competent authority to be an authori" },
  { sourceSection := "2", targetSection := "35", targetIdx := some 34, quote := "authority in the State under section 35(1) for one or more than one sector as provided" },
  { sourceSection := "2", targetSection := "44", targetIdx := some 43, quote := "construed in accordance with section 44; “cyber security” means cybersecurity as def" },
  { sourceSection := "2", targetSection := "12", targetIdx := some 11, quote := "construed in accordance with section 12; “DNS” means domain name system; “DNS servic" },
  { sourceSection := "2", targetSection := "28", targetIdx := some 27, quote := "rejudice to the generality of section 28(6)— (a) a Minister of the Government, (b) a loc" },
  { sourceSection := "2", targetSection := "3", targetIdx := some 2, quote := "ion or group prescribed under section 3 for the purposes of this paragraph; “public" },
  { sourceSection := "2", targetSection := "7", targetIdx := some 6, quote := "construed in accordance with section 7; “registrar” means a person or entity that," },
  { sourceSection := "2", targetSection := "58", targetIdx := some 57, quote := "irection or requirement under section 58, 61, 62, 63 or 64; “regulatory provision” me" },
  { sourceSection := "2", targetSection := "35", targetIdx := some 34, quote := "that sector is assigned under section 35(1), and (b) in relation to an EIE which falls w" },
  { sourceSection := "2", targetSection := "52", targetIdx := some 51, quote := "of contact in the State under section 52; “social networking services platform” means" },
  { sourceSection := "11", targetSection := "24", targetIdx := some 23, quote := "11. (1) Subject to section 24(3) and (4), the functions of ALNC are to— (a) p" },
  { sourceSection := "12", targetSection := "12", targetIdx := some 11, quote := ". Provisions supplementary to section 12" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "d, second, has been granted a section 20 order to do so and, accordingly, pursuant to" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "For the purposes of seeking a section 20 order, ALNC shall make an ex parte applicati" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "e State. (5) The hearing of a section 20 application shall be held otherwise than in" },
  { sourceSection := "20", targetSection := "6", targetIdx := some 5, quote := "han in public. (6) Subject to section 6, the authorising judge shall grant the order" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "grant the order sought by the section 20 application where he or she is satisfied tha" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "uity of EIE services. (7) The section 20 order shall be for a limited period and only" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "intelligence purposes. (11) A section 20 application to an authorising judge may be m" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "on (1) in respect of whom the section 20 order is sought is resident or located in th" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "or not the data to which the section 20 application relates is retained, by the prov" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "ms of EIEs or public bodies; “section 20 application” means an application under subs" },
  { sourceSection := "20", targetSection := "20", targetIdx := some 19, quote := "cation under subsection (4); “section 20 order” means an order under subsection (6)." },
  { sourceSection := "21", targetSection := "11", targetIdx := some 10, quote := "rmance of its functions under section 11. (2) Subsection (1) shall not apply to the p" },
  { sourceSection := "24", targetSection := "11", targetIdx := some 10, quote := "24. (1) (a) Subject to section 11(2), the Minister may give general directions to" },
  { sourceSection := "25", targetSection := "25", targetIdx := some 24, quote := ". Provisions supplementary to section 25" },
  { sourceSection := "26", targetSection := "86", targetIdx := some 85, quote := "icator (within the meaning of section 86) or competent authority (the State), the cou" },
  { sourceSection := "26", targetSection := "25", targetIdx := some 24, quote := "may be, shall have regard to section 25 guidelines in determining any question arisi" },
  { sourceSection := "26", targetSection := "25", targetIdx := some 24, quote := "ALNC shall have regard to any section 25 guidelines in determining any question arisi" },
  { sourceSection := "26", targetSection := "25", targetIdx := some 24, quote := "ator shall have regard to any section 25 guidelines in determining any question arisi" },
  { sourceSection := "26", targetSection := "25", targetIdx := some 24, quote := "estion. (4) In this section, “section 25 guidelines” means guidelines issued under se" },
  { sourceSection := "26", targetSection := "25", targetIdx := some 24, quote := "means guidelines issued under section 25. National Cyber Security Strategy" },
  { sourceSection := "27", targetSection := "47", targetIdx := some 46, quote := "ulnerability disclosure under section 47, (d) related to sustaining the general avail" },
  { sourceSection := "29", targetSection := "30", targetIdx := some 29, quote := "tion entities as specified in section 30; (e) any other entities, of a type falling w" },
  { sourceSection := "29", targetSection := "31", targetIdx := some 30, quote := "ssential entities pursuant to section 31; (f) an entity identified as a critical enti" },
  { sourceSection := "29", targetSection := "8", targetIdx := some 7, quote := "ation of those Regulations by section 8. (2) Subject to section 30(2), for the purpo" },
  { sourceSection := "29", targetSection := "30", targetIdx := some 29, quote := "by section 8. (2) Subject to section 30(2), for the purposes of this Act, entities of a" },
  { sourceSection := "29", targetSection := "31", targetIdx := some 30, quote := "d as important entities under section 31). (3) (a) Subject to paragraphs (b) and (c)," },
  { sourceSection := "29", targetSection := "29", targetIdx := some 28, quote := "s section referred to as the “section 29 list”). (b) ALNC and the relevant competent" },
  { sourceSection := "29", targetSection := "29", targetIdx := some 28, quote := "uracy and completeness of the section 29 list, review the list on a regular basis so" },
  { sourceSection := "29", targetSection := "29", targetIdx := some 28, quote := "purposes of establishing the section 29 list, ALNC shall, as soon as is practicable" },
  { sourceSection := "29", targetSection := "29", targetIdx := some 28, quote := "purposes of establishing the section 29 list, ALNC shall consult with the relevant c" },
  { sourceSection := "29", targetSection := "29", targetIdx := some 28, quote := "e purpose of establishing the section 29 list, an EIE or entity referred to in subsec" },
  { sourceSection := "29", targetSection := "28", targetIdx := some 27, quote := "scope of this Act pursuant to section 28. (6) An EIE or entity referred to in subsect" },
  { sourceSection := "29", targetSection := "29", targetIdx := some 28, quote := "number of EIEs listed on the section 29 list for each sector, and (ii) the Commissio" },
  { sourceSection := "29", targetSection := "31", targetIdx := some 30, quote := "f EIEs designated pursuant to section 31(2), the sectors in which they operate, the type" },
  { sourceSection := "30", targetSection := "29", targetIdx := some 28, quote := "portant entity referred to in section 29(2). (3) Where a public body falls within neithe" },
  { sourceSection := "30", targetSection := "29", targetIdx := some 28, quote := "portant entity referred to in section 29(2) where the first- mentioned Minister is satis" },
  { sourceSection := "32", targetSection := "29", targetIdx := some 28, quote := "tative designated pursuant to section 29(11); (d) up to date contact details, including e" },
  { sourceSection := "32", targetSection := "29", targetIdx := some 28, quote := "tative designated pursuant to section 29(11); (e) the Member States in which the entity p" },
  { sourceSection := "32", targetSection := "29", targetIdx := some 28, quote := "l mechanism established under section 29(4)(c). (b) The single point of contact shall cons" },
  { sourceSection := "33", targetSection := "34", targetIdx := some 33, quote := "Subject to subsection (2) and section 34, a registration body (domain names) shall co" },
  { sourceSection := "34", targetSection := "33", targetIdx := some 32, quote := "n the database referred to in section 33(1) is accurate and complete, and (b) make those" },
  { sourceSection := "35", targetSection := "73", targetIdx := some 72, quote := "35. (1) Subject to section 73, the following bodies are designated as the" },
  { sourceSection := "39", targetSection := "40", targetIdx := some 39, quote := "e EIE in order to comply with section 40, (b) oversee the implementation of section 4" },
  { sourceSection := "39", targetSection := "40", targetIdx := some 39, quote := "oversee the implementation of section 40 by the EIE, and (c) be held liable for contr" },
  { sourceSection := "41", targetSection := "40", targetIdx := some 39, quote := "than one of the provisions of section 40, an EIE may be required in writing by the re" },
  { sourceSection := "42", targetSection := "40", targetIdx := some 39, quote := "lent in effect to those under section 40(1) and (2), or (b) the sector-specific European" },
  { sourceSection := "42", targetSection := "45", targetIdx := some 44, quote := "lent in effect to those under section 45(1) to (7). (3) In this section, references to “" },
  { sourceSection := "43", targetSection := "28", targetIdx := some 27, quote := "scope of this Act pursuant to section 28 and, where relevant, other entities not fall" },
  { sourceSection := "43", targetSection := "27", targetIdx := some 26, quote := "aring policies referred to in section 27(3)(h) for this purpose. (4) ALNC may consult with" },
  { sourceSection := "44", targetSection := "43", targetIdx := some 42, quote := "nformation in accordance with section 43 with sectoral or cross-sectoral communities" },
  { sourceSection := "44", targetSection := "47", targetIdx := some 46, quote := "ulnerability disclosure under section 47(1). (6) The CSIRT (the State) shall establish r" },
  { sourceSection := "44", targetSection := "47", targetIdx := some 46, quote := "ulnerability disclosure under section 47(1). (7) A reference in this section to a stakeh" },
  { sourceSection := "45", targetSection := "50", targetIdx := some 49, quote := "dance with subsection (1) and section 50(3). (13) The CSIRT (the State) shall provide to" },
  { sourceSection := "45", targetSection := "48", targetIdx := some 47, quote := "dance with subsection (1) and section 48 by entities identified as critical entities" },
  { sourceSection := "46", targetSection := "45", targetIdx := some 44, quote := "a significant incident under section 45(1)(a), the CSIRT (the State) determines that the i" },
  { sourceSection := "46", targetSection := "45", targetIdx := some 44, quote := "n 45(1)(a) in accordance with section 45(6)(a)(i) or, in the case of a trust service provi" },
  { sourceSection := "46", targetSection := "45", targetIdx := some 44, quote := "provider, in accordance with section 45(6)(a)(i) and (7), an EE shall submit to the releva" },
  { sourceSection := "46", targetSection := "45", targetIdx := some 44, quote := "early warning referred to in section 45(6)(a)(i), a response to the notifying EE, includin" },
  { sourceSection := "46", targetSection := "45", targetIdx := some 44, quote := "t perform its functions under section 45(9), (b) Where the single point of contact perfo" },
  { sourceSection := "46", targetSection := "45", targetIdx := some 44, quote := "performs its functions under section 45(9), the relevant competent authority (the State" },
  { sourceSection := "46", targetSection := "45", targetIdx := some 44, quote := "ncidents received pursuant to section 45(1)(a) to the single points of contact of other af" },
  { sourceSection := "48", targetSection := "45", targetIdx := some 44, quote := "rejudice to the generality of section 45— (a) an EE may, on a voluntary basis, give n" },
  { sourceSection := "48", targetSection := "45", targetIdx := some 44, quote := "ance with the procedure under section 45 and may, in doing so, prioritise processing" },
  { sourceSection := "50", targetSection := "45", targetIdx := some 44, quote := "he State), in accordance with section 45, of any significant incident. (3) The CSIRT" },
  { sourceSection := "58", targetSection := "39", targetIdx := some 38, quote := "ce with its obligations under section 39, 40 or 45 and, for that purpose, may appoint" },
  { sourceSection := "59", targetSection := "63", targetIdx := some 62, quote := "t or in such place. (2) Where section 63(1) applies in respect of an IE, subsection (1)" },
  { sourceSection := "59", targetSection := "60", targetIdx := some 59, quote := "(b) obtained a warrant under section 60 authorising such entry. (5) A person who— (a" },
  { sourceSection := "60", targetSection := "59", targetIdx := some 58, quote := "n an authorised officer under section 59. Supervisory and enforcement measures in rel" },
  { sourceSection := "62", targetSection := "65", targetIdx := some 64, quote := "o the penalties as set out in section 65. (4) Subject to subsection (9), a compliance" },
  { sourceSection := "62", targetSection := "39", targetIdx := some 38, quote := "ent measures— (a) comply with section 39, (b) comply with section 40, or (c) fulfil t" },
  { sourceSection := "62", targetSection := "40", targetIdx := some 39, quote := "h section 39, (b) comply with section 40, or (c) fulfil the reporting obligations und" },
  { sourceSection := "62", targetSection := "45", targetIdx := some 44, quote := "e reporting obligations under section 45, in a manner, and within a period, specified" },
  { sourceSection := "63", targetSection := "59", targetIdx := some 58, quote := "rejudice to the generality of section 59(2), all such measures shall be construed, with" },
  { sourceSection := "64", targetSection := "65", targetIdx := some 64, quote := "o the penalties as set out in section 65. (4) Subject to subsection (9), a compliance" },
  { sourceSection := "64", targetSection := "39", targetIdx := some 38, quote := "ent measures— (a) comply with section 39, (b) comply with section 40, or (c) fulfil t" },
  { sourceSection := "64", targetSection := "40", targetIdx := some 39, quote := "h section 39, (b) comply with section 40, or (c) fulfil the reporting obligations und" },
  { sourceSection := "64", targetSection := "45", targetIdx := some 44, quote := "e reporting obligations under section 45, in a manner, and within a period, specified" },
  { sourceSection := "65", targetSection := "62", targetIdx := some 61, quote := "ith a compliance notice under section 62 served on it in respect of such breach, the" },
  { sourceSection := "65", targetSection := "62", targetIdx := some 61, quote := "o the compliance notice under section 62, (b) the person concerned has, when requeste" },
  { sourceSection := "65", targetSection := "40", targetIdx := some 39, quote := "isk-management measures under section 40 or notification obligations under section 45" },
  { sourceSection := "65", targetSection := "45", targetIdx := some 44, quote := "otification obligations under section 45, (b) the duration of the contravention, (c)" },
  { sourceSection := "65", targetSection := "62", targetIdx := some 61, quote := "comply with a direction under section 62 or 64 shall be guilty of an offence and shal" },
  { sourceSection := "65", targetSection := "58", targetIdx := some 57, quote := "irection or requirement under section 58, 61, 62, 63 or 64, the subject of such breac" },
  { sourceSection := "67", targetSection := "40", targetIdx := some 39, quote := "EIE of its obligations under section 40 or 45 may entail a personal data breach, whi" },
  { sourceSection := "67", targetSection := "74", targetIdx := some 73, quote := "enalty (within the meaning of section 74) pursuant to section 101 for a contravention" },
  { sourceSection := "67", targetSection := "101", targetIdx := some 100, quote := "ng of section 74) pursuant to section 101 for a contravention referred to in subsectio" },
  { sourceSection := "67", targetSection := "61", targetIdx := some 60, quote := "er, exercise its powers under section 61, 62, 63, 64 or 65(1), as appropriate. (3) (a" },
  { sourceSection := "72", targetSection := "61", targetIdx := some 60, quote := "rmance of its functions under section 61 or 63, or both such sections, on a risk-base" },
  { sourceSection := "73", targetSection := "29", targetIdx := some 28, quote := "or suspected contravention of section 29, 32, 33 or 34 by an entity providing domain" },
  { sourceSection := "73", targetSection := "64", targetIdx := some 63, quote := "n services, the references in section 64 or 65 to an IE shall be construed as includi" },
  { sourceSection := "74", targetSection := "100", targetIdx := some 99, quote := "ision by an adjudicator under section 100, and (b) any decision of the adjudicator und" },
  { sourceSection := "74", targetSection := "101", targetIdx := some 100, quote := "sion of the adjudicator under section 101 on foot of that decision, or either such dec" },
  { sourceSection := "74", targetSection := "86", targetIdx := some 85, quote := "construed in accordance with section 86; “administrative sanction” means— (a) a requ" },
  { sourceSection := "74", targetSection := "101", targetIdx := some 100, quote := "ancial penalty, imposed under section 101 and “administrative sanctions proceedings” s" },
  { sourceSection := "74", targetSection := "59", targetIdx := some 58, quote := "er of any of the powers under section 59; “Minister”, in relation to the relevant com" },
  { sourceSection := "74", targetSection := "75", targetIdx := some 74, quote := "as the meaning given to it by section 75; “notified EIE” means an EIE on whom a notic" },
  { sourceSection := "74", targetSection := "81", targetIdx := some 80, quote := "construed in accordance with section 81; “supplementary notice of suspected non-comp" },
  { sourceSection := "74", targetSection := "76", targetIdx := some 75, quote := "construed in accordance with section 76. (2) A requirement under section 98(1) to pa" },
  { sourceSection := "74", targetSection := "98", targetIdx := some 97, quote := "n 76. (2) A requirement under section 98(1) to pay costs shall be deemed to be part of t" },
  { sourceSection := "79", targetSection := "80", targetIdx := some 79, quote := "ferred for adjudication under section 80(2)— (a) the authorised officer shall give notic" },
  { sourceSection := "79", targetSection := "83", targetIdx := some 82, quote := "rned of the withdrawal, under section 83(1), of the referral under section 80(2), and (b" },
  { sourceSection := "79", targetSection := "80", targetIdx := some 79, quote := "83(1), of the referral under section 80(2), and (b) the matter shall be deemed to have" },
  { sourceSection := "79", targetSection := "114", targetIdx := some 113, quote := "adjudication on consent under section 114(5), the notified EIE fails to comply with any o" },
  { sourceSection := "79", targetSection := "114", targetIdx := some 113, quote := "on on consent confirmed under section 114(5), the High Court may make an order requiring" },
  { sourceSection := "79", targetSection := "114", targetIdx := some 113, quote := "order of the High Court under section 114(5). Actions by authorised officer and relevant" },
  { sourceSection := "80", targetSection := "82", targetIdx := some 81, quote := "the matter in accordance with section 82 for adjudication. (3) An authorised officer" },
  { sourceSection := "82", targetSection := "75", targetIdx := some 74, quote := "the authorised officer under section 75, and any supplementary notice of suspected n" },
  { sourceSection := "82", targetSection := "76", targetIdx := some 75, quote := "the authorised officer under section 76, (b) the referral report, (c) a copy of all" },
  { sourceSection := "82", targetSection := "80", targetIdx := some 79, quote := "rity’s opinion referred to in section 80(2)(b), and (d) any submissions made by the notifi" },
  { sourceSection := "83", targetSection := "79", targetIdx := some 78, quote := "83. (1) A referral under section 79(3)(c) or 80(2) may be withdrawn by the relevant co" },
  { sourceSection := "84", targetSection := "82", targetIdx := some 81, quote := "atter has been referred under section 82, provide a copy of any related notice or doc" },
  { sourceSection := "84", targetSection := "75", targetIdx := some 74, quote := "ce or document referred to in section 75, 76, 82 or 92 to such other persons as that" },
  { sourceSection := "84", targetSection := "82", targetIdx := some 81, quote := "atter has been referred under section 82. (3) A person who receives— (a) a copy of a" },
  { sourceSection := "84", targetSection := "75", targetIdx := some 74, quote := "(b) copies of materials under section 75(4) or 82(2), shall not, without the prior autho" },
  { sourceSection := "85", targetSection := "86", targetIdx := some 85, quote := "pointed by the Minister under section 86. (2) The relevant competent authority (the S" },
  { sourceSection := "86", targetSection := "85", targetIdx := some 84, quote := "t authority (the State) under section 85 unless the Minister— (a) is not satisfied th" },
  { sourceSection := "86", targetSection := "85", targetIdx := some 84, quote := "ated person is eligible under section 85(3) to be nominated, or (b) considers that the n" },
  { sourceSection := "86", targetSection := "85", targetIdx := some 84, quote := "t authority (the State) under section 85 are appointed as adjudicators under this sec" },
  { sourceSection := "87", targetSection := "89", targetIdx := some 88, quote := "o, any regulations made under section 89. (3) Where an adjudicator believes that perf" },
  { sourceSection := "87", targetSection := "105", targetIdx := some 104, quote := "de upon— (a) guidelines under section 105 (other than subsection (1)(d) of that sectio" },
  { sourceSection := "87", targetSection := "79", targetIdx := some 78, quote := "the making of referrals under section 79(3)(c) or 82, and (ii) administrative sanctions th" },
  { sourceSection := "87", targetSection := "101", targetIdx := some 100, quote := "ons that may be imposed under section 101, but may be consulted in the drawing up or d" },
  { sourceSection := "87", targetSection := "90", targetIdx := some 89, quote := "o assist an adjudicator under section 90, shall not be required by the competent auth" },
  { sourceSection := "87", targetSection := "90", targetIdx := some 89, quote := "o assist an adjudicator under section 90, the independence of an adjudicator whom he" },
  { sourceSection := "89", targetSection := "85", targetIdx := some 84, quote := "scribed by the Minister under section 85(3), (b) with the consent of the Minister for Pu" },
  { sourceSection := "90", targetSection := "100", targetIdx := some 99, quote := "udicator for a decision under section 100, the adjudicator shall be consulted on decis" },
  { sourceSection := "91", targetSection := "90", targetIdx := some 89, quote := "to assist adjudicators under section 90(1)(a) when assisting an adjudicator. (2) The appoi" },
  { sourceSection := "91", targetSection := "87", targetIdx := some 86, quote := "dependence requirements under section 87 to an adjudicator, nothing in this Part shal" },
  { sourceSection := "91", targetSection := "90", targetIdx := some 89, quote := "to assist adjudicators under section 90(1)(a) when assisting an adjudicator. CHAPTER 4 Pro" },
  { sourceSection := "92", targetSection := "79", targetIdx := some 78, quote := "made to an adjudicator under section 79(3)(c) or 82, the adjudicator shall serve on the no" },
  { sourceSection := "92", targetSection := "79", targetIdx := some 78, quote := "the case of a referral under section 79(3)(c), a notice stating that the matter has been r" },
  { sourceSection := "92", targetSection := "114", targetIdx := some 113, quote := "adjudication on consent under section 114, and asking the EIE to confirm the matters s" },
  { sourceSection := "92", targetSection := "79", targetIdx := some 78, quote := "t prepared in accordance with section 79(3)(a) within the period of 15 days from the date " },
  { sourceSection := "92", targetSection := "82", targetIdx := some 81, quote := "the case of a referral under section 82, a notice stating that the EIE may make subm" },
  { sourceSection := "92", targetSection := "79", targetIdx := some 78, quote := "ions following referral under section 79(3)(c)" },
  { sourceSection := "93", targetSection := "92", targetIdx := some 91, quote := "h a notice in accordance with section 92(b) confirms the matters set out in the report p" },
  { sourceSection := "93", targetSection := "79", targetIdx := some 78, quote := "t prepared in accordance with section 79(3)(a), an adjudicator may, at any time following " },
  { sourceSection := "93", targetSection := "104", targetIdx := some 103, quote := "al penalty in accordance with section 104. Actions following referral under section 82" },
  { sourceSection := "93", targetSection := "82", targetIdx := some 81, quote := "ions following referral under section 82" },
  { sourceSection := "94", targetSection := "82", targetIdx := some 81, quote := "the case of a referral under section 82, the adjudicator may do any of the following" },
  { sourceSection := "94", targetSection := "97", targetIdx := some 96, quote := "rcise any of the powers under section 97; (b) require, within a period specified in t" },
  { sourceSection := "94", targetSection := "95", targetIdx := some 94, quote := "conduct an oral hearing under section 95. (2) Where there is a dispute of fact which" },
  { sourceSection := "94", targetSection := "90", targetIdx := some 89, quote := ") who has been required under section 90(1)(a) to assist the adjudicator in the performanc" },
  { sourceSection := "95", targetSection := "99", targetIdx := some 98, quote := "ted by regulations made under section 99 or by an adjudicator. (8) At the oral hearin" },
  { sourceSection := "95", targetSection := "99", targetIdx := some 98, quote := "nd any regulations made under section 99. (9) A person to whom notice is given under" },
  { sourceSection := "97", targetSection := "80", targetIdx := some 79, quote := "y time after a referral under section 80(2), an adjudicator may, on an application by th" },
  { sourceSection := "97", targetSection := "95", targetIdx := some 94, quote := "pose of an oral hearing under section 95 may be substituted for, and is the equivalen" },
  { sourceSection := "97", targetSection := "95", targetIdx := some 94, quote := "is served with a notice under section 95(2) and does not comply with that notice, (b) is" },
  { sourceSection := "97", targetSection := "95", targetIdx := some 94, quote := "d before an adjudicator under section 95(2) fails without reasonable excuse to attend at" },
  { sourceSection := "97", targetSection := "95", targetIdx := some 94, quote := "ator at an oral hearing under section 95 refuses to— (i) give evidence in the manner" },
  { sourceSection := "97", targetSection := "95", targetIdx := some 94, quote := "ement of an adjudicator under section 95, with a direction under subsection (1), or w" },
  { sourceSection := "97", targetSection := "95", targetIdx := some 94, quote := "under subsection (1) or under section 95(2), he or she intentionally or recklessly destr" },
  { sourceSection := "99", targetSection := "82", targetIdx := some 81, quote := "erred to an adjudicator under section 82 (in this section referred to as “proceedings" },
  { sourceSection := "100", targetSection := "82", targetIdx := some 81, quote := "referred to him or her under section 82: (a) the notice of suspected non-compliance" },
  { sourceSection := "100", targetSection := "75", targetIdx := some 74, quote := "d non-compliance served under section 75 (and any supplementary notice of suspected n" },
  { sourceSection := "100", targetSection := "76", targetIdx := some 75, quote := "d non-compliance served under section 76), (b) the referral report; (c) any submissio" },
  { sourceSection := "100", targetSection := "114", targetIdx := some 113, quote := "irmed by the High Court under section 114. (2) In any matter referred to an adjudicato" },
  { sourceSection := "100", targetSection := "82", targetIdx := some 81, quote := "erred to an adjudicator under section 82, the adjudicator may make a decision as to w" },
  { sourceSection := "100", targetSection := "111", targetIdx := some 110, quote := "of appeal provided for under section 111 where a final decision has been made, (e) th" },
  { sourceSection := "101", targetSection := "100", targetIdx := some 99, quote := "icator makes a decision under section 100(2) that an EIE has committed a regulatory breac" },
  { sourceSection := "101", targetSection := "67", targetIdx := some 66, quote := "ke breach, and (b) subject to section 67(2)(a), may impose a financial penalty on the EIE " },
  { sourceSection := "101", targetSection := "104", targetIdx := some 103, quote := "on the EIE in accordance with section 104. (2) A decision under this section shall spe" },
  { sourceSection := "101", targetSection := "104", targetIdx := some 103, quote := "rd to the matters outlined in section 104. (4) After reaching a decision under section" },
  { sourceSection := "101", targetSection := "100", targetIdx := some 99, quote := "ter reaching a decision under section 100(2) and prior to making a decision under subsect" },
  { sourceSection := "101", targetSection := "100", targetIdx := some 99, quote := "a copy of the decision under section 100(2) and shall inform that competent authority an" },
  { sourceSection := "101", targetSection := "104", targetIdx := some 103, quote := "on to the matters outlined in section 104, the amount of any financial penalty that ma" },
  { sourceSection := "101", targetSection := "105", targetIdx := some 104, quote := "hat competent authority under section 105(1)(f). (7) Where the relevant competent authorit" },
  { sourceSection := "101", targetSection := "104", targetIdx := some 103, quote := "on to the matters outlined in section 104, the amount of any financial penalty and in" },
  { sourceSection := "101", targetSection := "105", targetIdx := some 104, quote := "t authority (the State) under section 105(1)(f). (9) The adjudicator may by notice request" },
  { sourceSection := "102", targetSection := "114", targetIdx := some 113, quote := "irmed by the High Court under section 114 subject to any order made by a court on an a" },
  { sourceSection := "103", targetSection := "101", targetIdx := some 100, quote := "tor has made a decision under section 101, the adjudicator shall provide the relevant" },
  { sourceSection := "103", targetSection := "101", targetIdx := some 100, quote := "sion of the adjudicator under section 101, give notice of the decision to the EIE conc" },
  { sourceSection := "103", targetSection := "100", targetIdx := some 99, quote := "sion of the adjudicator under section 100(2), (b) state that, in so far as it imposes any" },
  { sourceSection := "103", targetSection := "114", targetIdx := some 113, quote := "High Court in accordance with section 114, and (c) state that, if the EIE concerned do" },
  { sourceSection := "103", targetSection := "111", targetIdx := some 110, quote := "imposed by the decision under section 111, the relevant competent authority (the State" },
  { sourceSection := "103", targetSection := "114", targetIdx := some 113, quote := "judication in accordance with section 114. (4) The relevant competent authority (the S" },
  { sourceSection := "104", targetSection := "65", targetIdx := some 64, quote := "ty, and (q) the provisions of section 65(6). (2) The adjudicator may, having imposed a f" },
  { sourceSection := "105", targetSection := "79", targetIdx := some 78, quote := "— (a) making a referral under section 79(3)(c), (b) withdrawing a referral under section 8" },
  { sourceSection := "105", targetSection := "83", targetIdx := some 82, quote := "withdrawing a referral under section 83, (c) the implementation of section 104, (d)" },
  { sourceSection := "105", targetSection := "104", targetIdx := some 103, quote := "83, (c) the implementation of section 104, (d) making an application for an adjudicati" },
  { sourceSection := "105", targetSection := "114", targetIdx := some 113, quote := "adjudication on consent under section 114(1), (e) the conduct of oral hearings under sect" },
  { sourceSection := "105", targetSection := "95", targetIdx := some 94, quote := "onduct of oral hearings under section 95, (f) the imposition of administrative sancti" },
  { sourceSection := "105", targetSection := "101", targetIdx := some 100, quote := "l penalty to be imposed under section 101, and the method of calculation of financial" },
  { sourceSection := "106", targetSection := "105", targetIdx := some 104, quote := "for any matter referred to in section 105(1) where the Minister is satisfied that— (a) no" },
  { sourceSection := "106", targetSection := "105", targetIdx := some 104, quote := "that— (a) no guidelines under section 105 have been made for one or more than one of t" },
  { sourceSection := "106", targetSection := "105", targetIdx := some 104, quote := ", or (b) the guidelines under section 105 which have been made by two or more than two" },
  { sourceSection := "108", targetSection := "100", targetIdx := some 99, quote := "er by making a decision under section 100 or 101: (a) information that was prepared by" },
  { sourceSection := "108", targetSection := "79", targetIdx := some 78, quote := "ions made for the purposes of section 79 that have been withdrawn. (7) In this sectio" },
  { sourceSection := "110", targetSection := "111", targetIdx := some 110, quote := "han by way of an appeal under section 111. (2) Subject to subsection (3), in respect o" },
  { sourceSection := "110", targetSection := "100", targetIdx := some 99, quote := "n respect of a decision under section 100 or 101, no proceedings may be brought before" },
  { sourceSection := "110", targetSection := "100", targetIdx := some 99, quote := "the case of a decision under section 100 or 101 or an application to have the decisio" },
  { sourceSection := "110", targetSection := "114", targetIdx := some 113, quote := "the decision confirmed under section 114. (3) Neither subsection (1) nor (2) shall ap" },
  { sourceSection := "111", targetSection := "103", targetIdx := some 102, quote := "ate the notice is given under section 103(2). (2) On application, the High Court may exte" },
  { sourceSection := "111", targetSection := "114", targetIdx := some 113, quote := "mation has been brought under section 114, that the High Court has neither heard nor d" },
  { sourceSection := "114", targetSection := "111", targetIdx := some 110, quote := "in the period provided for in section 111(1), the relevant competent authority (the State" },
  { sourceSection := "114", targetSection := "113", targetIdx := some 112, quote := "tion under this section as if section 113 applied to such an award. (10) Where the Hig" },
  { sourceSection := "115", targetSection := "114", targetIdx := some 113, quote := "irmed by the High Court under section 114 publicly available (save where making such a" },
  { sourceSection := "116", targetSection := "82", targetIdx := some 81, quote := "e subject of a referral under section 82, refer to the High Court for decision by way" },
  { sourceSection := "116", targetSection := "82", targetIdx := some 81, quote := "a hearing on a referral under section 82. (2) Where a question has been referred unde" },
  { sourceSection := "116", targetSection := "82", targetIdx := some 81, quote := "relation to a referral under section 82 to which the hearing relates— (a) make a dec" },
  { sourceSection := "116", targetSection := "100", targetIdx := some 99, quote := "es— (a) make a decision under section 100 or 101 to which the question is relevant whi" },
  { sourceSection := "116", targetSection := "100", targetIdx := some 99, quote := "ner, or make a decision under section 100 or 101, that is inconsistent with the High C" },
  { sourceSection := "117", targetSection := "100", targetIdx := some 99, quote := "ision by an adjudicator under section 100 or 101. (2) The determination of the High Co" },
  { sourceSection := "117", targetSection := "114", targetIdx := some 113, quote := "cation for confirmation under section 114, or (b) a reference to the High Court by way" },
  { sourceSection := "117", targetSection := "116", targetIdx := some 115, quote := "tated by an adjudicator under section 116, shall be final and no appeal shall lie from" },
  { sourceSection := "117", targetSection := "114", targetIdx := some 113, quote := "cation for confirmation under section 114, where the point of law which would otherwis" },
  { sourceSection := "117", targetSection := "111", targetIdx := some 110, quote := "ght by way of an appeal under section 111, the High Court may only in exceptional circ" }
]

def bill_120_2026_doc : ActDoc :=
  { slug := "bill_120_2026", title := "National Cyber Security Bill 2026", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/120/eng/initiated/b12026d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_120_2026_sections], refs := bill_120_2026_validRefs }

theorem bill_120_2026_valid_refs_proved : bill_120_2026_doc.allWitnessedRefsValid bill_120_2026_validRefs = true := by decide

def bill_119_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "d7bc6589ea4d1d65" },
  { number := "2", title := "", subsections := [], sha256 := "41d0a55dded96e7e" },
  { number := "3", title := "", subsections := [], sha256 := "8740b15f1e40b18f" },
  { number := "4", title := "", subsections := [], sha256 := "fae9ae3c5a762794" },
  { number := "5", title := "", subsections := [], sha256 := "e5228ab47044d2a8" }
]

def bill_119_2026_validRefs : List CrossRef := [
]

def bill_119_2026_doc : ActDoc :=
  { slug := "bill_119_2026", title := "Child Trafficking and Pornography (Amendment) Bill 2026", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/119/eng/initiated/b11926d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_119_2026_sections], refs := bill_119_2026_validRefs }

theorem bill_119_2026_valid_refs_proved : bill_119_2026_doc.allWitnessedRefsValid bill_119_2026_validRefs = true := by decide

def bill_118_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "9c56ec536c97a044" },
  { number := "2", title := "", subsections := [], sha256 := "c8ad34bcf6ff782a" },
  { number := "3", title := "", subsections := [], sha256 := "94da38cd54160eda" }
]

def bill_118_2026_validRefs : List CrossRef := [
]

def bill_118_2026_doc : ActDoc :=
  { slug := "bill_118_2026", title := "Electricity Regulation (Consumer Protection) Bill 2026", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/118/eng/initiated/b11826d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_118_2026_sections], refs := bill_118_2026_validRefs }

theorem bill_118_2026_valid_refs_proved : bill_118_2026_doc.allWitnessedRefsValid bill_118_2026_validRefs = true := by decide

def bill_117_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "b555db0fdaa7af3e" },
  { number := "2", title := "", subsections := [], sha256 := "5b1b017f17d91977" },
  { number := "3", title := "", subsections := [], sha256 := "67857b20b7fb33f7" },
  { number := "4", title := "", subsections := [], sha256 := "c28861ad2c2b27dc" },
  { number := "5", title := "", subsections := [], sha256 := "bdfa3e7f79652337" },
  { number := "6", title := "", subsections := [], sha256 := "2cab26d8fde0619d" },
  { number := "7", title := "", subsections := [], sha256 := "c5fdc64b7c97c7b1" },
  { number := "8", title := "", subsections := [], sha256 := "0996f7f8c7b26803" },
  { number := "9", title := "", subsections := [], sha256 := "65a6a3efbe04d5c9" },
  { number := "10", title := "", subsections := [], sha256 := "9fc53acbf6821c04" },
  { number := "11", title := "", subsections := [], sha256 := "e275548f54a64274" },
  { number := "12", title := "", subsections := [], sha256 := "d11e1723d7de036f" },
  { number := "13", title := "", subsections := [], sha256 := "834dbf420cba36be" },
  { number := "14", title := "", subsections := [], sha256 := "f3471e345eeef46a" },
  { number := "15", title := "", subsections := [], sha256 := "c8236b92d50a34be" },
  { number := "16", title := "", subsections := [], sha256 := "79b8c38f6b8461fc" },
  { number := "17", title := "", subsections := [], sha256 := "72b2b93eb40ab680" },
  { number := "18", title := "", subsections := [], sha256 := "22654db8ac1fd0aa" },
  { number := "19", title := "", subsections := [], sha256 := "68c7dba49f10c876" },
  { number := "20", title := "", subsections := [], sha256 := "54344f072139fe5d" },
  { number := "21", title := "", subsections := [], sha256 := "b563318543aa1157" },
  { number := "22", title := "", subsections := [], sha256 := "915998d1aa555728" },
  { number := "23", title := "", subsections := [], sha256 := "5652e31ce69d17e1" },
  { number := "24", title := "", subsections := [], sha256 := "b4c40f2b3adea6bb" },
  { number := "25", title := "", subsections := [], sha256 := "cac01ed325a10b51" },
  { number := "26", title := "", subsections := [], sha256 := "a71065773ae4c73e" },
  { number := "27", title := "", subsections := [], sha256 := "65584fb1139dcece" },
  { number := "28", title := "", subsections := [], sha256 := "7ab83285ae6825e0" },
  { number := "29", title := "", subsections := [], sha256 := "03bcc35babd4a348" },
  { number := "30", title := "", subsections := [], sha256 := "d16f2e681ab6449a" },
  { number := "31", title := "", subsections := [], sha256 := "ee52b4d2e7825a21" },
  { number := "32", title := "", subsections := [], sha256 := "3254b21e1ca5027d" },
  { number := "33", title := "", subsections := [], sha256 := "fac76f9d7f8018f9" },
  { number := "34", title := "", subsections := [], sha256 := "0b7aea5984ed6faf" },
  { number := "35", title := "", subsections := [], sha256 := "29c5a6611eaa9c36" },
  { number := "36", title := "", subsections := [], sha256 := "5b7b99e23a01d6b1" },
  { number := "37", title := "", subsections := [], sha256 := "c1ccfdd39594eb19" },
  { number := "38", title := "", subsections := [], sha256 := "12b9666469edaaf4" },
  { number := "39", title := "", subsections := [], sha256 := "a01148ed5edd0ef3" },
  { number := "40", title := "", subsections := [], sha256 := "573e19d255c44d52" },
  { number := "41", title := "", subsections := [], sha256 := "7ec57e7f7cea3f82" },
  { number := "42", title := "", subsections := [], sha256 := "40048f5eb463d6ef" },
  { number := "43", title := "", subsections := [], sha256 := "a2502bb326054c40" },
  { number := "44", title := "", subsections := [], sha256 := "e9079def3a9a34bf" },
  { number := "45", title := "", subsections := [], sha256 := "c85c37e48a7e9db6" },
  { number := "46", title := "", subsections := [], sha256 := "cfe45182c25d07e4" },
  { number := "47", title := "", subsections := [], sha256 := "0db564683c1e6832" },
  { number := "48", title := "", subsections := [], sha256 := "7ad31ab43d9709cb" },
  { number := "49", title := "", subsections := [], sha256 := "6c53715cc969e584" },
  { number := "50", title := "", subsections := [], sha256 := "3dce3ef8dd94a0bb" },
  { number := "51", title := "", subsections := [], sha256 := "012df950a703bde6" },
  { number := "52", title := "", subsections := [], sha256 := "5a6b14bc118d7f9c" },
  { number := "53", title := "", subsections := [], sha256 := "cb8d70dcb49f7a56" },
  { number := "54", title := "", subsections := [], sha256 := "7a89480b7b8042bd" },
  { number := "55", title := "", subsections := [], sha256 := "8dbaed9da268b334" },
  { number := "56", title := "", subsections := [], sha256 := "8702b88e40b92f70" },
  { number := "57", title := "", subsections := [], sha256 := "ad0dbb80049ee7bb" },
  { number := "58", title := "", subsections := [], sha256 := "45e0997bd11088ed" },
  { number := "59", title := "", subsections := [], sha256 := "66168d41adf338de" }
]

def bill_117_2026_validRefs : List CrossRef := [
  { sourceSection := "2", targetSection := "12", targetIdx := some 11, quote := "eans a person appointed under section 12; “Meaningful Human Control” means effective" }
]

def bill_117_2026_doc : ActDoc :=
  { slug := "bill_117_2026", title := "Agentic Artificial Intelligence in Public Services Bill 2026", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/117/eng/initiated/b11726d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_117_2026_sections], refs := bill_117_2026_validRefs }

theorem bill_117_2026_valid_refs_proved : bill_117_2026_doc.allWitnessedRefsValid bill_117_2026_validRefs = true := by decide

def bill_116_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "cfe1c952c65cebc5" },
  { number := "2", title := "", subsections := [], sha256 := "e3c2b25a58ba98df" },
  { number := "3", title := "", subsections := [], sha256 := "fb5f8991179cc475" },
  { number := "4", title := "", subsections := [], sha256 := "f0a1d2ee537c14d2" },
  { number := "5", title := "", subsections := [], sha256 := "80f43cffdf652bb9" },
  { number := "6", title := "", subsections := [], sha256 := "8566093e51477795" }
]

def bill_116_2026_validRefs : List CrossRef := [
  { sourceSection := "6", targetSection := "5", targetIdx := some 4, quote := "2025 and this Act, other than section 5, may be cited together as the Health Insuran" },
  { sourceSection := "6", targetSection := "5", targetIdx := some 4, quote := "or different provisions. (4) Section 5 shall come into operation on 1 January 2027." }
]

def bill_116_2026_doc : ActDoc :=
  { slug := "bill_116_2026", title := "Health Insurance (Amendment) Bill 2026", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/116/eng/initiated/b11626d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_116_2026_sections], refs := bill_116_2026_validRefs }

theorem bill_116_2026_valid_refs_proved : bill_116_2026_doc.allWitnessedRefsValid bill_116_2026_validRefs = true := by decide

def bill_115_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "f8498e2a8c597c64" },
  { number := "2", title := "", subsections := [], sha256 := "a051a1f9013febfa" },
  { number := "3", title := "", subsections := [], sha256 := "9c88c284ae2aca63" },
  { number := "4", title := "", subsections := [], sha256 := "5bf7d792b17907f5" },
  { number := "5", title := "", subsections := [], sha256 := "01399a9b2cd6f12e" },
  { number := "6", title := "", subsections := [], sha256 := "f53bf69defa08703" },
  { number := "7", title := "", subsections := [], sha256 := "1541a40a47f4927e" },
  { number := "8", title := "", subsections := [], sha256 := "e0b287bdc1e0d40f" },
  { number := "9", title := "", subsections := [], sha256 := "3e90ac6c9ec2e2d9" }
]

def bill_115_2026_validRefs : List CrossRef := [
  { sourceSection := "1", targetSection := "2", targetIdx := some 1, quote := "ation) Act 2011. Amendment of section 2 (interpretation) of Act of 2011" }
]

def bill_115_2026_doc : ActDoc :=
  { slug := "bill_115_2026", title := "Property Services (Regulation) (Amendment) Bill 2026", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/115/eng/initiated/b11526d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_115_2026_sections], refs := bill_115_2026_validRefs }

theorem bill_115_2026_valid_refs_proved : bill_115_2026_doc.allWitnessedRefsValid bill_115_2026_validRefs = true := by decide

def bill_114_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "569acc0234637325" },
  { number := "2", title := "", subsections := [], sha256 := "08e2f197b16a7447" },
  { number := "3", title := "", subsections := [], sha256 := "c601fc900b8bcfec" }
]

def bill_114_2026_validRefs : List CrossRef := [
]

def bill_114_2026_doc : ActDoc :=
  { slug := "bill_114_2026", title := "Electricity Regulation (Amendment) (Hardship Meters) Bill 2026", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/114/eng/initiated/b11426d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_114_2026_sections], refs := bill_114_2026_validRefs }

theorem bill_114_2026_valid_refs_proved : bill_114_2026_doc.allWitnessedRefsValid bill_114_2026_validRefs = true := by decide

def bill_113_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "0f98089e1ff8d4bd" },
  { number := "2", title := "", subsections := [], sha256 := "b64afb4107d24865" },
  { number := "3", title := "", subsections := [], sha256 := "c15c2de4c432ca84" },
  { number := "4", title := "", subsections := [], sha256 := "c73d9fe292bf9769" },
  { number := "5", title := "", subsections := [], sha256 := "903ee9e8179eee84" }
]

def bill_113_2026_validRefs : List CrossRef := [
]

def bill_113_2026_doc : ActDoc :=
  { slug := "bill_113_2026", title := "Data Centre Transparency Bill 2026  ", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/113/eng/initiated/b11326d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_113_2026_sections], refs := bill_113_2026_validRefs }

theorem bill_113_2026_valid_refs_proved : bill_113_2026_doc.allWitnessedRefsValid bill_113_2026_validRefs = true := by decide

def bill_112_2026_sections : Array Section := #[
  { number := "1", title := "", subsections := [], sha256 := "d0814ade7a8e680d" },
  { number := "2", title := "", subsections := [], sha256 := "ef97897a054e3291" },
  { number := "3", title := "", subsections := [], sha256 := "80a5d17f21721e2b" }
]

def bill_112_2026_validRefs : List CrossRef := [
]

def bill_112_2026_doc : ActDoc :=
  { slug := "bill_112_2026", title := "Power of Local Authorities to Set Rents Bill 2026", year := 2026, number := 0, enacted := "pending", url := "https://data.oireachtas.ie/ie/oireachtas/bill/2026/112/eng/initiated/b11226d.pdf", sha256 := "", chunkSize := 500, sectionChunks := #[bill_112_2026_sections], refs := bill_112_2026_validRefs }

theorem bill_112_2026_valid_refs_proved : bill_112_2026_doc.allWitnessedRefsValid bill_112_2026_validRefs = true := by decide

end IeLaw.Bills.PdfLint
