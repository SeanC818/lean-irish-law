import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard14 (Generated) — 34 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard14
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1926_45_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"3A", false⟩, ⟨"3B", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"12B", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩]
def doc : CompactAct := ⟨"act_1926_45_rev", 1926, 45, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "9", some 11⟩, ⟨"5", "6", some 8⟩, ⟨"6", "5", some 7⟩, ⟨"7", "5", some 7⟩, ⟨"10A", "3", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1926_45_rev

namespace act_1952_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩]
def doc : CompactAct := ⟨"act_1952_24_rev", 1952, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1952_24_rev

namespace act_1954_25_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩]
def doc : CompactAct := ⟨"act_1954_25_rev", 1954, 25, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"8", "5", some 4⟩, ⟨"8", "6", some 5⟩, ⟨"8", "7", some 6⟩, ⟨"29", "28", some 27⟩, ⟨"30", "28", some 27⟩, ⟨"31", "28", some 27⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"28", "223", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1954_25_rev

namespace act_1956_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"9A", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"20", true⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"22A", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", true⟩, ⟨"26A", true⟩, ⟨"27", false⟩, ⟨"27A", true⟩, ⟨"27B", true⟩, ⟨"28", true⟩, ⟨"28A", false⟩, ⟨"29", false⟩, ⟨"30", true⟩, ⟨"31", false⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", false⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", false⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"50A", true⟩, ⟨"51", true⟩]
def doc : CompactAct := ⟨"act_1956_2_rev", 1956, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "19", some 19⟩, ⟨"2", "28", some 33⟩, ⟨"12", "13", some 13⟩, ⟨"15", "13", some 13⟩, ⟨"26A", "26", some 28⟩, ⟨"27A", "26", some 28⟩, ⟨"44", "4", some 3⟩, ⟨"44", "30", some 36⟩, ⟨"44", "41", some 47⟩, ⟨"47", "4", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1956_2_rev

namespace act_1958_19_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", true⟩]
def doc : CompactAct := ⟨"act_1958_19_rev", 1958, 19, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"8", "22", some 21⟩, ⟨"15", "14", some 13⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1958_19_rev

namespace act_1960_44_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩]
def doc : CompactAct := ⟨"act_1960_44_rev", 1960, 44, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "86A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1960_44_rev

namespace act_1964_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", true⟩, ⟨"17", false⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"49A", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", false⟩, ⟨"100", true⟩, ⟨"101", false⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", false⟩, ⟨"110", false⟩, ⟨"111", false⟩, ⟨"112", false⟩, ⟨"113", false⟩, ⟨"114", false⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩]
def doc : CompactAct := ⟨"act_1964_16_rev", 1964, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "24", some 23⟩, ⟨"3", "18", some 17⟩, ⟨"3", "126", some 126⟩, ⟨"3", "7", some 6⟩, ⟨"3", "84", some 84⟩, ⟨"23", "24", some 23⟩, ⟨"25", "23", some 22⟩, ⟨"26", "23", some 22⟩, ⟨"34", "72", some 72⟩, ⟨"35", "36", some 35⟩, ⟨"37", "72", some 72⟩, ⟨"41", "72", some 72⟩, ⟨"42", "43", some 42⟩, ⟨"44", "72", some 72⟩, ⟨"49A", "69", some 69⟩, ⟨"49A", "8", some 7⟩, ⟨"50", "120", some 120⟩, ⟨"52", "72", some 72⟩, ⟨"55", "72", some 72⟩, ⟨"59", "72", some 72⟩, ⟨"68", "72", some 72⟩, ⟨"69", "72", some 72⟩, ⟨"70", "69", some 69⟩, ⟨"71", "72", some 72⟩, ⟨"72", "59", some 59⟩, ⟨"73", "72", some 72⟩, ⟨"74", "72", some 72⟩, ⟨"80", "120", some 120⟩, ⟨"83", "8", some 7⟩, ⟨"115", "72", some 72⟩, ⟨"120", "32", some 31⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"3", "28", some 27⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1964_16_rev

namespace act_1971_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩]
def doc : CompactAct := ⟨"act_1971_8_rev", 1971, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1971_8_rev

namespace act_1986_32_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", false⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", false⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩]
def doc : CompactAct := ⟨"act_1986_32_rev", 1986, 32, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"13", "2", some 1⟩, ⟨"17", "27", some 26⟩, ⟨"17", "30", some 29⟩, ⟨"27", "9", some 8⟩, ⟨"28", "27", some 26⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1986_32_rev

namespace act_1995_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", false⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", true⟩, ⟨"55", true⟩]
def doc : CompactAct := ⟨"act_1995_26_rev", 1995, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "38", some 38⟩, ⟨"2", "11", some 10⟩, ⟨"2", "8", some 7⟩, ⟨"2", "7", some 6⟩, ⟨"2", "24", some 24⟩, ⟨"2", "12", some 11⟩, ⟨"2", "9", some 8⟩, ⟨"2", "23", some 23⟩, ⟨"8", "18", some 18⟩, ⟨"10", "36", some 36⟩, ⟨"12", "10", some 9⟩, ⟨"12", "40", some 40⟩, ⟨"12", "8", some 7⟩, ⟨"13", "40", some 40⟩, ⟨"14", "8", some 7⟩, ⟨"15", "9", some 8⟩, ⟨"15A", "8", some 7⟩, ⟨"15A", "14", some 13⟩, ⟨"16", "7", some 6⟩, ⟨"17", "8", some 7⟩, ⟨"18", "10", some 9⟩, ⟨"18", "12", some 11⟩, ⟨"18", "13", some 12⟩, ⟨"18", "16", some 16⟩, ⟨"18", "11", some 10⟩, ⟨"18", "7", some 6⟩, ⟨"18", "15", some 14⟩, ⟨"18", "9", some 8⟩, ⟨"19", "7", some 6⟩, ⟨"19", "8", some 7⟩, ⟨"19", "18", some 18⟩, ⟨"19", "16", some 16⟩, ⟨"20", "18", some 18⟩, ⟨"20", "9", some 8⟩, ⟨"23", "6", some 5⟩, ⟨"23", "8", some 7⟩, ⟨"23", "10", some 9⟩, ⟨"23", "13", some 12⟩, ⟨"23", "15", some 14⟩, ⟨"23", "16", some 16⟩, ⟨"23", "27", some 27⟩, ⟨"23", "18", some 18⟩, ⟨"24", "23", some 23⟩, ⟨"24", "27", some 27⟩, ⟨"25", "16", some 16⟩, ⟨"25", "8", some 7⟩, ⟨"28", "27", some 27⟩, ⟨"28", "9", some 8⟩, ⟨"28", "14", some 13⟩, ⟨"28", "25", some 25⟩, ⟨"30", "29", some 29⟩, ⟨"35", "7", some 6⟩, ⟨"35", "10", some 9⟩, ⟨"35", "11", some 10⟩, ⟨"35", "18", some 18⟩, ⟨"35", "23", some 23⟩, ⟨"35", "27", some 27⟩, ⟨"36", "2", some 1⟩, ⟨"38", "8", some 7⟩, ⟨"42", "41", some 41⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"1", "32", some 32⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"2", "235", none⟩, ⟨"2", "235A", none⟩, ⟨"21", "98", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1995_26_rev

namespace act_1996_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"11B", true⟩, ⟨"11C", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"29", true⟩, ⟨"30", true⟩]
def doc : CompactAct := ⟨"act_1996_17_rev", 1996, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "15", some 19⟩, ⟨"1", "8", some 8⟩, ⟨"1", "6", some 5⟩, ⟨"1", "22", some 26⟩, ⟨"1", "17", some 21⟩, ⟨"1", "14", some 18⟩, ⟨"3", "17", some 21⟩, ⟨"3", "4", some 3⟩, ⟨"9", "8", some 8⟩, ⟨"9", "11", some 12⟩, ⟨"9A", "8", some 8⟩, ⟨"9A", "9", some 9⟩, ⟨"9A", "11C", some 15⟩, ⟨"9A", "22", some 26⟩, ⟨"10", "9", some 9⟩, ⟨"10", "8", some 8⟩, ⟨"11", "8", some 8⟩, ⟨"11", "9", some 9⟩, ⟨"11A", "11", some 12⟩, ⟨"11A", "12", some 16⟩, ⟨"11A", "22", some 26⟩, ⟨"11A", "13", some 17⟩, ⟨"11B", "17", some 21⟩, ⟨"11B", "8", some 8⟩, ⟨"11B", "3", some 2⟩, ⟨"11B", "11C", some 15⟩, ⟨"11B", "9", some 9⟩, ⟨"11B", "16", some 20⟩, ⟨"12", "8", some 8⟩, ⟨"12", "2", some 1⟩, ⟨"13", "11", some 12⟩, ⟨"13", "16", some 20⟩, ⟨"13", "12", some 16⟩, ⟨"13", "8", some 8⟩, ⟨"16", "13", some 17⟩, ⟨"16", "9", some 9⟩, ⟨"16", "11", some 12⟩, ⟨"17", "13", some 17⟩, ⟨"17", "16", some 20⟩, ⟨"18", "17", some 21⟩, ⟨"18", "3", some 2⟩, ⟨"19", "16", some 20⟩, ⟨"20", "8", some 8⟩, ⟨"24", "2", some 1⟩, ⟨"24", "3", some 2⟩, ⟨"27", "17", some 21⟩, ⟨"28", "8", some 8⟩, ⟨"28A", "8", some 8⟩, ⟨"28A", "11", some 12⟩, ⟨"28A", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_17_rev

namespace act_1996_30_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"1B", true⟩, ⟨"1C", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"16B", true⟩, ⟨"17", true⟩, ⟨"18", true⟩]
def doc : CompactAct := ⟨"act_1996_30_rev", 1996, 30, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "1A", some 1⟩, ⟨"1", "3", some 5⟩, ⟨"1", "4", some 6⟩, ⟨"1", "2", some 4⟩, ⟨"1A", "1B", some 2⟩, ⟨"3", "8", some 11⟩, ⟨"3", "4A", some 7⟩, ⟨"3", "6", some 9⟩, ⟨"4A", "3", some 5⟩, ⟨"8", "2", some 4⟩, ⟨"8", "3", some 5⟩, ⟨"9", "2", some 4⟩, ⟨"11", "2", some 4⟩, ⟨"13", "2", some 4⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_30_rev

namespace act_1998_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"14B", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"20A", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", false⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", false⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", false⟩, ⟨"59", false⟩, ⟨"60", false⟩, ⟨"61", false⟩, ⟨"62", false⟩, ⟨"63", false⟩, ⟨"64", false⟩, ⟨"65", false⟩, ⟨"66", false⟩, ⟨"67", false⟩, ⟨"68", false⟩, ⟨"69", false⟩, ⟨"70", false⟩, ⟨"71", false⟩, ⟨"72", false⟩, ⟨"73", false⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"77A", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"85A", true⟩, ⟨"85B", true⟩, ⟨"85C", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", false⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"99A", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"101A", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩]
def doc : CompactAct := ⟨"act_1998_21_rev", 1998, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6", some 5⟩, ⟨"2", "21", some 24⟩, ⟨"2", "30", some 33⟩, ⟨"2", "19", some 21⟩, ⟨"2", "7", some 6⟩, ⟨"2", "13", some 12⟩, ⟨"2", "12", some 11⟩, ⟨"3", "1", some 0⟩, ⟨"5", "4", some 3⟩, ⟨"6", "37", some 40⟩, ⟨"9", "8", some 7⟩, ⟨"10", "85", some 89⟩, ⟨"12", "76", some 79⟩, ⟨"12", "3", some 2⟩, ⟨"14A", "12", some 11⟩, ⟨"14A", "11", some 10⟩, ⟨"14B", "14A", some 15⟩, ⟨"14B", "74", some 77⟩, ⟨"16", "12", some 11⟩, ⟨"18", "6", some 5⟩, ⟨"20", "19", some 21⟩, ⟨"21", "8", some 7⟩, ⟨"22", "11", some 10⟩, ⟨"22", "8", some 7⟩, ⟨"22", "12", some 11⟩, ⟨"27", "25", some 28⟩, ⟨"29", "19", some 21⟩, ⟨"29", "28", some 31⟩, ⟨"30", "28", some 31⟩, ⟨"30", "8", some 7⟩, ⟨"31", "22", some 25⟩, ⟨"31", "28", some 31⟩, ⟨"31", "11", some 10⟩, ⟨"31", "12", some 11⟩, ⟨"31", "8", some 7⟩, ⟨"34", "28", some 31⟩, ⟨"34", "2", some 1⟩, ⟨"34", "12", some 11⟩, ⟨"34", "29", some 32⟩, ⟨"74", "77", some 80⟩, ⟨"74", "75", some 78⟩, ⟨"75", "77", some 80⟩, ⟨"76", "77", some 80⟩, ⟨"76", "28", some 31⟩, ⟨"77", "76", some 79⟩, ⟨"77", "104", some 113⟩, ⟨"79", "77", some 80⟩, ⟨"79", "78", some 82⟩, ⟨"79", "19", some 21⟩, ⟨"79", "76", some 79⟩, ⟨"79", "82", some 86⟩, ⟨"80", "77", some 80⟩, ⟨"80", "79", some 83⟩, ⟨"81", "77", some 80⟩, ⟨"81", "79", some 83⟩, ⟨"81", "76", some 79⟩, ⟨"82", "79", some 83⟩, ⟨"82", "77", some 80⟩, ⟨"82", "85", some 89⟩, ⟨"83", "79", some 83⟩, ⟨"84", "83", some 87⟩, ⟨"84", "79", some 83⟩, ⟨"85", "8", some 7⟩, ⟨"85", "10", some 9⟩, ⟨"85", "14", some 14⟩, ⟨"85", "77", some 80⟩, ⟨"85", "79", some 83⟩, ⟨"85", "82", some 86⟩, ⟨"85A", "85", some 89⟩, ⟨"85A", "9", some 8⟩, ⟨"85B", "20A", some 23⟩, ⟨"85C", "20A", some 23⟩, ⟨"85C", "77A", some 81⟩, ⟨"85C", "79", some 83⟩, ⟨"85C", "89", some 96⟩, ⟨"86", "9", some 8⟩, ⟨"86", "87", some 94⟩, ⟨"86", "78", some 82⟩, ⟨"86", "79", some 83⟩, ⟨"87", "86", some 93⟩, ⟨"87", "9", some 8⟩, ⟨"87", "83", some 87⟩, ⟨"88", "79", some 83⟩, ⟨"88", "77", some 80⟩, ⟨"88", "83", some 87⟩, ⟨"88", "85", some 89⟩, ⟨"88", "85C", some 92⟩, ⟨"88", "86", some 93⟩, ⟨"88", "87", some 94⟩, ⟨"89", "88", some 95⟩, ⟨"91", "79", some 83⟩, ⟨"93", "91", some 98⟩, ⟨"93", "77", some 80⟩, ⟨"94", "80", some 84⟩, ⟨"95", "80", some 84⟩, ⟨"96", "94", some 101⟩, ⟨"96", "95", some 102⟩, ⟨"97", "89", some 96⟩, ⟨"97", "96", some 103⟩, ⟨"98", "74", some 77⟩, ⟨"98", "82", some 86⟩, ⟨"98", "81", some 85⟩, ⟨"99", "94", some 101⟩, ⟨"99A", "99", some 106⟩, ⟨"101", "77", some 80⟩, ⟨"101", "79", some 83⟩, ⟨"102", "77", some 80⟩, ⟨"102", "86", some 93⟩, ⟨"103", "83", some 87⟩, ⟨"103", "79", some 83⟩, ⟨"103", "85", some 89⟩, ⟨"103", "77", some 80⟩, ⟨"103", "6", some 5⟩, ⟨"104", "77", some 80⟩, ⟨"106", "77", some 80⟩, ⟨"106", "75", some 78⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"3", "56", some 59⟩, ⟨"78", "39", some 42⟩, ⟨"85", "67", some 70⟩, ⟨"91", "41", some 44⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"24", "289", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1998_21_rev

namespace act_1998_51_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"29A", true⟩, ⟨"29B", true⟩, ⟨"29C", true⟩, ⟨"29D", true⟩, ⟨"29E", true⟩, ⟨"29F", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"37A", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩]
def doc : CompactAct := ⟨"act_1998_51_rev", 1998, 51, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "14", some 13⟩, ⟨"2", "10", some 9⟩, ⟨"2", "15", some 14⟩, ⟨"2", "39", some 45⟩, ⟨"2", "30", some 35⟩, ⟨"2", "49", some 55⟩, ⟨"2", "13", some 12⟩, ⟨"2", "26", some 25⟩, ⟨"2", "8", some 7⟩, ⟨"2", "21", some 20⟩, ⟨"2", "7", some 6⟩, ⟨"7", "6", some 5⟩, ⟨"7", "10", some 9⟩, ⟨"8", "37A", some 43⟩, ⟨"9", "30", some 35⟩, ⟨"9", "37A", some 43⟩, ⟨"9", "67", some 73⟩, ⟨"10", "30", some 35⟩, ⟨"11", "10", some 9⟩, ⟨"15", "37A", some 43⟩, ⟨"15", "67", some 73⟩, ⟨"15", "12", some 11⟩, ⟨"16", "14", some 13⟩, ⟨"17", "16", some 15⟩, ⟨"18", "12", some 11⟩, ⟨"20", "21", some 20⟩, ⟨"23", "22", some 21⟩, ⟨"24", "33", some 38⟩, ⟨"29", "29B", some 30⟩, ⟨"29", "29C", some 31⟩, ⟨"29A", "29", some 28⟩, ⟨"29A", "29B", some 30⟩, ⟨"29B", "29", some 28⟩, ⟨"29B", "29C", some 31⟩, ⟨"29B", "29F", some 34⟩, ⟨"29C", "29", some 28⟩, ⟨"29D", "29B", some 30⟩, ⟨"29D", "29", some 28⟩, ⟨"29E", "29B", some 30⟩, ⟨"29E", "29", some 28⟩, ⟨"29F", "29", some 28⟩, ⟨"29F", "29B", some 30⟩, ⟨"29F", "29A", some 29⟩, ⟨"29F", "67", some 73⟩, ⟨"49", "50", some 56⟩, ⟨"54", "5", some 4⟩, ⟨"55", "54", some 60⟩, ⟨"58", "54", some 60⟩, ⟨"60", "61", some 67⟩, ⟨"60", "63", some 69⟩, ⟨"60", "62", some 68⟩, ⟨"61", "37A", some 43⟩, ⟨"61", "67", some 73⟩, ⟨"61", "7", some 6⟩, ⟨"62", "10", some 9⟩, ⟨"62", "64", some 70⟩, ⟨"62", "29", some 28⟩, ⟨"62", "65", some 71⟩, ⟨"63", "65", some 71⟩, ⟨"65", "62", some 68⟩, ⟨"67", "37A", some 43⟩, ⟨"68", "64", some 70⟩, ⟨"68", "29D", some 32⟩, ⟨"68", "69", some 75⟩, ⟨"69", "64", some 70⟩, ⟨"69", "29D", some 32⟩, ⟨"70", "69", some 75⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1998_51_rev

namespace act_2002_22_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩]
def doc : CompactAct := ⟨"act_2002_22_rev", 2002, 22, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"7", "13", some 12⟩, ⟨"10", "8", some 7⟩, ⟨"13", "11", some 10⟩, ⟨"13", "8", some 7⟩, ⟨"13", "9", some 8⟩, ⟨"14", "10", some 9⟩, ⟨"19", "18", some 17⟩, ⟨"21", "13", some 12⟩, ⟨"21", "18", some 17⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2002_22_rev

namespace act_2004_44_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"10C", true⟩, ⟨"10D", true⟩, ⟨"10E", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", false⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", false⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", false⟩]
def doc : CompactAct := ⟨"act_2004_44_rev", 2004, 44, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "10", some 11⟩, ⟨"2", "10A", some 12⟩, ⟨"2", "9", some 9⟩, ⟨"2", "9A", some 10⟩, ⟨"9", "10D", some 15⟩, ⟨"9", "9A", some 10⟩, ⟨"10A", "10C", some 14⟩, ⟨"10D", "9", some 9⟩, ⟨"12", "9", some 9⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"1", "36", some 42⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"12", "95", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2004_44_rev

namespace act_2005_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩]
def doc : CompactAct := ⟨"act_2005_9_rev", 2005, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "28", some 27⟩, ⟨"1", "29", some 28⟩, ⟨"2", "17", some 16⟩, ⟨"2", "23", some 22⟩, ⟨"2", "9", some 8⟩, ⟨"3", "1", some 0⟩, ⟨"4", "1", some 0⟩, ⟨"6", "15", some 14⟩, ⟨"6", "13", some 12⟩, ⟨"19", "18", some 17⟩, ⟨"20", "18", some 17⟩, ⟨"21", "18", some 17⟩, ⟨"23", "15", some 14⟩, ⟨"24", "15", some 14⟩, ⟨"25", "24", some 23⟩, ⟨"28", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_9_rev

namespace act_2005_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"10C", true⟩, ⟨"10D", true⟩, ⟨"10E", true⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_2005_28_rev", 2005, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "10", some 10⟩, ⟨"1", "8", some 7⟩, ⟨"1", "5", some 4⟩, ⟨"7", "8", some 7⟩, ⟨"8", "7", some 6⟩, ⟨"8", "10B", some 12⟩, ⟨"9", "8", some 7⟩, ⟨"9", "7", some 6⟩, ⟨"9A", "6", some 5⟩, ⟨"9A", "7", some 6⟩, ⟨"10", "8", some 7⟩, ⟨"10", "9", some 8⟩, ⟨"10", "7", some 6⟩, ⟨"10A", "10B", some 12⟩, ⟨"10A", "8", some 7⟩, ⟨"10B", "8", some 7⟩, ⟨"10C", "10", some 10⟩, ⟨"10E", "10B", some 12⟩, ⟨"10E", "8", some 7⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"10", "11", some 16⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"10", "38", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2005_28_rev

namespace act_2006_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩]
def doc : CompactAct := ⟨"act_2006_14_rev", 2006, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "2", some 1⟩, ⟨"1", "11", some 10⟩, ⟨"19", "18", some 17⟩, ⟨"20", "18", some 17⟩, ⟨"26", "26", some 25⟩, ⟨"28", "4", some 3⟩, ⟨"28", "6", some 5⟩, ⟨"28", "27", some 26⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_14_rev

namespace act_2006_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩]
def doc : CompactAct := ⟨"act_2006_20_rev", 2006, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"3", "86A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2006_20_rev

namespace act_2006_30_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"50A", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"64A", true⟩, ⟨"65", true⟩, ⟨"66", true⟩]
def doc : CompactAct := ⟨"act_2006_30_rev", 2006, 30, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "8", some 7⟩, ⟨"2", "6", some 5⟩, ⟨"2", "64A", some 65⟩, ⟨"2", "9", some 8⟩, ⟨"2", "25", some 24⟩, ⟨"2", "18", some 17⟩, ⟨"8", "7", some 6⟩, ⟨"9", "7", some 6⟩, ⟨"12", "11", some 10⟩, ⟨"12", "3", some 2⟩, ⟨"13", "3", some 2⟩, ⟨"15", "22", some 21⟩, ⟨"18", "26", some 25⟩, ⟨"18", "25", some 24⟩, ⟨"18", "30", some 29⟩, ⟨"20", "19", some 18⟩, ⟨"21", "22", some 21⟩, ⟨"23", "20", some 19⟩, ⟨"24", "26", some 25⟩, ⟨"24", "19", some 18⟩, ⟨"25", "23", some 22⟩, ⟨"25", "19", some 18⟩, ⟨"25", "26", some 25⟩, ⟨"27", "29", some 28⟩, ⟨"29", "20", some 19⟩, ⟨"29", "30", some 29⟩, ⟨"31", "30", some 29⟩, ⟨"33", "31", some 30⟩, ⟨"33", "35", some 34⟩, ⟨"34", "24", some 23⟩, ⟨"37", "40", some 39⟩, ⟨"37", "38", some 37⟩, ⟨"37", "30", some 29⟩, ⟨"38", "4", some 3⟩, ⟨"38", "40", some 39⟩, ⟨"38", "60", some 60⟩, ⟨"40", "4", some 3⟩, ⟨"40", "60", some 60⟩, ⟨"40", "49", some 48⟩, ⟨"40", "39", some 38⟩, ⟨"42", "38", some 37⟩, ⟨"44", "38", some 37⟩, ⟨"45", "49", some 48⟩, ⟨"50", "50A", some 50⟩, ⟨"50", "4", some 3⟩, ⟨"50", "3", some 2⟩, ⟨"50A", "50", some 49⟩, ⟨"51", "4", some 3⟩, ⟨"52", "4", some 3⟩, ⟨"53", "4", some 3⟩, ⟨"54", "4", some 3⟩, ⟨"55", "4", some 3⟩, ⟨"59", "4", some 3⟩, ⟨"62", "11", some 10⟩, ⟨"63", "38", some 37⟩, ⟨"64A", "3", some 2⟩, ⟨"64A", "4", some 3⟩, ⟨"64A", "63", some 63⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"50", "97", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2006_30_rev

namespace act_2007_34_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_2007_34_rev", 2007, 34, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"12", "35", none⟩, ⟨"14", "215", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2007_34_rev

namespace act_2008_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩]
def doc : CompactAct := ⟨"act_2008_2_rev", 2008, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"9", "28", some 27⟩, ⟨"10", "4", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2008_2_rev

namespace act_2009_34_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩]
def sc_1 : Array CompactSec := #[⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", false⟩, ⟨"211", true⟩, ⟨"212", true⟩, ⟨"213", true⟩, ⟨"214", true⟩, ⟨"215", true⟩, ⟨"216", true⟩, ⟨"217", true⟩, ⟨"218", true⟩, ⟨"219", true⟩, ⟨"220", true⟩, ⟨"221", true⟩, ⟨"222", true⟩, ⟨"223", true⟩, ⟨"224", true⟩, ⟨"225", true⟩, ⟨"226", true⟩, ⟨"227", true⟩, ⟨"228", true⟩, ⟨"229", true⟩, ⟨"230", true⟩, ⟨"231", true⟩, ⟨"232", true⟩, ⟨"233", true⟩, ⟨"234", true⟩, ⟨"235", true⟩, ⟨"236", true⟩, ⟨"237", true⟩, ⟨"238", true⟩, ⟨"239", true⟩, ⟨"240", true⟩, ⟨"241", false⟩]
def doc : CompactAct := ⟨"act_2009_34_rev", 2009, 34, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"1", "232", some 231⟩, ⟨"4", "62", some 61⟩, ⟨"4", "19", some 18⟩, ⟨"4", "70", some 69⟩, ⟨"4", "25", some 24⟩, ⟨"4", "37", some 36⟩, ⟨"4", "38", some 37⟩, ⟨"4", "97", some 96⟩, ⟨"4", "202", some 201⟩, ⟨"4", "87", some 86⟩, ⟨"4", "69", some 68⟩, ⟨"4", "8", some 7⟩, ⟨"4", "42", some 41⟩, ⟨"4", "67", some 66⟩, ⟨"4", "55", some 54⟩, ⟨"7", "202", some 201⟩, ⟨"10", "2", some 1⟩, ⟨"12", "14", some 13⟩, ⟨"13", "2", some 1⟩, ⟨"14", "2", some 1⟩, ⟨"17", "34", some 33⟩, ⟨"22", "19", some 18⟩, ⟨"22", "30", some 29⟩, ⟨"25", "22", some 21⟩, ⟨"25", "19", some 18⟩, ⟨"32", "30", some 29⟩, ⟨"33", "30", some 29⟩, ⟨"34", "32", some 31⟩, ⟨"35", "43", some 42⟩, ⟨"36", "22", some 21⟩, ⟨"36", "30", some 29⟩, ⟨"40", "30", some 29⟩, ⟨"44", "12", some 11⟩, ⟨"44", "128", some 127⟩, ⟨"49", "92", some 91⟩, ⟨"50", "47", some 46⟩, ⟨"55", "13", some 12⟩, ⟨"55", "14", some 13⟩, ⟨"55", "54", some 53⟩, ⟨"62", "66", some 65⟩, ⟨"64", "67", some 66⟩, ⟨"65", "135", some 134⟩, ⟨"67", "62", some 61⟩, ⟨"68", "128", some 127⟩, ⟨"68", "205", some 204⟩, ⟨"70", "69", some 68⟩, ⟨"76", "78", some 77⟩, ⟨"76", "79", some 78⟩, ⟨"77", "78", some 77⟩, ⟨"83", "80", some 79⟩, ⟨"84", "80", some 79⟩, ⟨"85", "80", some 79⟩, ⟨"88", "80", some 79⟩, ⟨"88", "114", some 113⟩, ⟨"90", "87", some 86⟩, ⟨"90", "86", some 85⟩, ⟨"90", "91", some 90⟩, ⟨"90", "80", some 79⟩, ⟨"90", "85", some 84⟩, ⟨"90", "117", some 116⟩, ⟨"90", "89", some 88⟩, ⟨"92", "117", some 116⟩, ⟨"92", "49", some 48⟩, ⟨"92", "91", some 90⟩, ⟨"94", "71", some 70⟩, ⟨"99", "101", some 100⟩, ⟨"110", "111", some 110⟩, ⟨"110", "2", some 1⟩, ⟨"111", "110", some 109⟩, ⟨"111", "3", some 2⟩, ⟨"112", "85", some 84⟩, ⟨"112", "116", some 115⟩, ⟨"114", "80", some 79⟩, ⟨"115", "85", some 84⟩, ⟨"116", "115", some 114⟩, ⟨"118", "117", some 116⟩, ⟨"119", "122", some 121⟩, ⟨"120", "124", some 123⟩, ⟨"121", "122", some 121⟩, ⟨"123", "122", some 121⟩, ⟨"124", "73", some 72⟩, ⟨"124", "122", some 121⟩, ⟨"124", "123", some 122⟩, ⟨"125", "123", some 122⟩, ⟨"125", "124", some 123⟩, ⟨"126", "122", some 121⟩, ⟨"127", "125", some 124⟩, ⟨"127", "126", some 125⟩, ⟨"135", "105", some 104⟩, ⟨"137", "153", some 152⟩, ⟨"142", "140", some 139⟩, ⟨"143", "142", some 141⟩, ⟨"143", "72", some 71⟩, ⟨"152", "154", some 153⟩, ⟨"153", "152", some 151⟩, ⟨"154", "153", some 152⟩, ⟨"155", "154", some 153⟩, ⟨"157", "163", some 162⟩, ⟨"157", "167", some 166⟩, ⟨"157", "160", some 159⟩, ⟨"158", "10", some 9⟩, ⟨"159", "161", some 160⟩, ⟨"160", "161", some 160⟩, ⟨"163", "162", some 161⟩, ⟨"163", "158", some 157⟩, ⟨"165", "163", some 162⟩, ⟨"166", "63", some 62⟩, ⟨"166", "165", some 164⟩, ⟨"167", "165", some 164⟩, ⟨"169", "163", some 162⟩, ⟨"170", "163", some 162⟩, ⟨"172", "70", some 69⟩, ⟨"182", "96", some 95⟩, ⟨"188", "185", some 184⟩, ⟨"194", "182", some 181⟩, ⟨"195", "182", some 181⟩, ⟨"202", "199", some 198⟩, ⟨"205", "67", some 66⟩, ⟨"206", "2", some 1⟩, ⟨"211", "74", some 73⟩, ⟨"225", "227", some 226⟩, ⟨"229", "41", some 40⟩, ⟨"229", "45", some 44⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"212", "616", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2009_34_rev

namespace act_2011_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"37A", true⟩, ⟨"38", true⟩, ⟨"38A", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", false⟩]
def doc : CompactAct := ⟨"act_2011_20_rev", 2011, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "3", some 2⟩, ⟨"4", "2", some 1⟩, ⟨"4", "8", some 7⟩, ⟨"4", "22", some 21⟩, ⟨"4", "40", some 41⟩, ⟨"4", "9", some 8⟩, ⟨"4", "19", some 18⟩, ⟨"4", "26", some 25⟩, ⟨"5", "3", some 2⟩, ⟨"6", "3", some 2⟩, ⟨"6", "4", some 3⟩, ⟨"7", "3", some 2⟩, ⟨"37A", "37", some 36⟩, ⟨"38A", "38", some 38⟩, ⟨"47", "12", some 11⟩, ⟨"47", "13", some 12⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"4", "63", none⟩, ⟨"4", "81", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2011_20_rev

namespace act_2011_40_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩]
def doc : CompactAct := ⟨"act_2011_40_rev", 2011, 40, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"1", "28", some 27⟩, ⟨"2", "46", some 45⟩, ⟨"2", "14", some 13⟩, ⟨"2", "74", some 73⟩, ⟨"2", "9", some 8⟩, ⟨"2", "10", some 9⟩, ⟨"2", "19", some 18⟩, ⟨"2", "18", some 17⟩, ⟨"2", "87", some 86⟩, ⟨"2", "63", some 62⟩, ⟨"2", "8", some 7⟩, ⟨"2", "2", some 1⟩, ⟨"2", "77", some 76⟩, ⟨"2", "28", some 27⟩, ⟨"2", "27", some 26⟩, ⟨"2", "65", some 64⟩, ⟨"2", "31", some 30⟩, ⟨"2", "79", some 78⟩, ⟨"2", "43", some 42⟩, ⟨"2", "29", some 28⟩, ⟨"2", "97", some 96⟩, ⟨"2", "11", some 10⟩, ⟨"3", "96", some 95⟩, ⟨"5", "11", some 10⟩, ⟨"10", "12", some 11⟩, ⟨"10", "13", some 12⟩, ⟨"13", "21", some 20⟩, ⟨"15", "96", some 95⟩, ⟨"20", "19", some 18⟩, ⟨"23", "22", some 21⟩, ⟨"24", "23", some 22⟩, ⟨"30", "2", some 1⟩, ⟨"30", "38", some 37⟩, ⟨"30", "97", some 96⟩, ⟨"30", "31", some 30⟩, ⟨"31", "34", some 33⟩, ⟨"31", "30", some 29⟩, ⟨"31", "95", some 94⟩, ⟨"33", "16", some 15⟩, ⟨"34", "31", some 30⟩, ⟨"35", "36", some 35⟩, ⟨"41", "95", some 94⟩, ⟨"43", "2", some 1⟩, ⟨"45", "4", some 3⟩, ⟨"46", "48", some 47⟩, ⟨"52", "49", some 48⟩, ⟨"52", "48", some 47⟩, ⟨"53", "46", some 45⟩, ⟨"56", "55", some 54⟩, ⟨"59", "96", some 95⟩, ⟨"61", "46", some 45⟩, ⟨"64", "72", some 71⟩, ⟨"64", "70", some 69⟩, ⟨"65", "63", some 62⟩, ⟨"65", "2", some 1⟩, ⟨"65", "68", some 67⟩, ⟨"65", "66", some 65⟩, ⟨"68", "66", some 65⟩, ⟨"68", "69", some 68⟩, ⟨"68", "65", some 64⟩, ⟨"68", "73", some 72⟩, ⟨"68", "2", some 1⟩, ⟨"69", "64", some 63⟩, ⟨"69", "68", some 67⟩, ⟨"69", "70", some 69⟩, ⟨"70", "68", some 67⟩, ⟨"70", "73", some 72⟩, ⟨"71", "70", some 69⟩, ⟨"71", "68", some 67⟩, ⟨"72", "70", some 69⟩, ⟨"72", "71", some 70⟩, ⟨"72", "2", some 1⟩, ⟨"73", "70", some 69⟩, ⟨"73", "2", some 1⟩, ⟨"76", "74", some 73⟩, ⟨"76", "75", some 74⟩, ⟨"77", "96", some 95⟩, ⟨"78", "2", some 1⟩, ⟨"82", "2", some 1⟩, ⟨"87", "95", some 94⟩, ⟨"88", "87", some 86⟩, ⟨"88", "95", some 94⟩, ⟨"89", "28", some 27⟩, ⟨"89", "66", some 65⟩, ⟨"89", "94", some 93⟩, ⟨"91", "28", some 27⟩, ⟨"91", "70", some 69⟩, ⟨"91", "68", some 67⟩, ⟨"92", "95", some 94⟩, ⟨"94", "28", some 27⟩, ⟨"95", "31", some 30⟩, ⟨"95", "41", some 40⟩, ⟨"96", "3", some 2⟩, ⟨"96", "77", some 76⟩, ⟨"98", "30", some 29⟩, ⟨"98", "99", some 98⟩, ⟨"98", "31", some 30⟩, ⟨"98", "76", some 75⟩, ⟨"99", "100", some 99⟩, ⟨"99", "30", some 29⟩, ⟨"99", "7", some 6⟩, ⟨"100", "99", some 98⟩, ⟨"100", "30", some 29⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"32", "127", none⟩, ⟨"32", "1094", none⟩, ⟨"33", "370", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2011_40_rev

namespace act_2012_44_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", false⟩, ⟨"22", false⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"49A", true⟩, ⟨"49B", true⟩, ⟨"49C", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"54A", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"74A", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"111A", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"115A", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"119A", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"140A", false⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩]
def sc_1 : Array CompactSec := #[⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"176A", true⟩, ⟨"176B", true⟩, ⟨"176C", true⟩, ⟨"176D", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩]
def doc : CompactAct := ⟨"act_2012_44_rev", 2012, 44, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"2", "5", some 4⟩, ⟨"2", "7", some 6⟩, ⟨"2", "8", some 7⟩, ⟨"2", "3", some 2⟩, ⟨"3", "1", some 0⟩, ⟨"9", "133", some 141⟩, ⟨"9", "47", some 47⟩, ⟨"9", "23", some 23⟩, ⟨"10", "11", some 10⟩, ⟨"15", "14", some 13⟩, ⟨"19", "18", some 17⟩, ⟨"23", "157", some 166⟩, ⟨"25", "29", some 29⟩, ⟨"25", "47", some 47⟩, ⟨"25", "31", some 31⟩, ⟨"25", "27", some 27⟩, ⟨"25", "32", some 32⟩, ⟨"25", "34", some 34⟩, ⟨"25", "43", some 43⟩, ⟨"26", "29", some 29⟩, ⟨"26", "135", some 143⟩, ⟨"26", "23", some 23⟩, ⟨"26", "31", some 31⟩, ⟨"27", "26", some 26⟩, ⟨"27", "29", some 29⟩, ⟨"28", "29", some 29⟩, ⟨"29", "27", some 27⟩, ⟨"29", "26", some 26⟩, ⟨"29", "28", some 28⟩, ⟨"29", "30", some 30⟩, ⟨"29", "31", some 31⟩, ⟨"30", "29", some 29⟩, ⟨"30", "26", some 26⟩, ⟨"31", "30", some 30⟩, ⟨"31", "29", some 29⟩, ⟨"31", "26", some 26⟩, ⟨"32", "31", some 31⟩, ⟨"33", "31", some 31⟩, ⟨"33", "43", some 43⟩, ⟨"33", "27", some 27⟩, ⟨"33", "133", some 141⟩, ⟨"34", "33", some 33⟩, ⟨"34", "40", some 40⟩, ⟨"34", "42", some 42⟩, ⟨"34", "37", some 37⟩, ⟨"34", "41", some 41⟩, ⟨"35", "33", some 33⟩, ⟨"36", "29", some 29⟩, ⟨"36", "38", some 38⟩, ⟨"37", "36", some 36⟩, ⟨"38", "36", some 36⟩, ⟨"38", "37", some 37⟩, ⟨"40", "30", some 30⟩, ⟨"41", "36", some 36⟩, ⟨"41", "42", some 42⟩, ⟨"41", "43", some 43⟩, ⟨"41", "44", some 44⟩, ⟨"41", "29", some 29⟩, ⟨"42", "36", some 36⟩, ⟨"43", "26", some 26⟩, ⟨"43", "29", some 29⟩, ⟨"43", "36", some 36⟩, ⟨"43", "44", some 44⟩, ⟨"44", "26", some 26⟩, ⟨"44", "29", some 29⟩, ⟨"44", "36", some 36⟩, ⟨"45", "36", some 36⟩, ⟨"45", "37", some 37⟩, ⟨"45", "35", some 35⟩, ⟨"46", "36", some 36⟩, ⟨"47", "27", some 27⟩, ⟨"47", "20", some 19⟩, ⟨"47", "31", some 31⟩, ⟨"47", "28", some 28⟩, ⟨"49", "48", some 48⟩, ⟨"49", "49A", some 50⟩, ⟨"49", "49B", some 51⟩, ⟨"49", "49C", some 52⟩, ⟨"49A", "49", some 49⟩, ⟨"49B", "49", some 49⟩, ⟨"49C", "49", some 49⟩, ⟨"50", "49", some 49⟩, ⟨"52", "50", some 53⟩, ⟨"52", "57", some 61⟩, ⟨"52", "49", some 49⟩, ⟨"53", "52", some 55⟩, ⟨"54", "53", some 56⟩, ⟨"54", "57", some 61⟩, ⟨"54A", "161", some 170⟩, ⟨"55", "57", some 61⟩, ⟨"57", "61", some 65⟩, ⟨"57", "59", some 63⟩, ⟨"59", "54", some 57⟩, ⟨"59", "57", some 61⟩, ⟨"59", "60", some 64⟩, ⟨"59", "61", some 65⟩, ⟨"60", "59", some 63⟩, ⟨"60", "57", some 61⟩, ⟨"61", "60", some 64⟩, ⟨"61", "59", some 63⟩, ⟨"61", "57", some 61⟩, ⟨"61", "76", some 81⟩, ⟨"61", "49A", some 50⟩, ⟨"61", "133", some 141⟩, ⟨"61", "63", some 67⟩, ⟨"61", "62", some 66⟩, ⟨"61", "73", some 77⟩, ⟨"62", "68", some 72⟩, ⟨"62", "61", some 65⟩, ⟨"64", "67", some 71⟩, ⟨"64", "72", some 76⟩, ⟨"65", "58", some 62⟩, ⟨"65", "69", some 73⟩, ⟨"65", "82", some 87⟩, ⟨"65", "23", some 23⟩, ⟨"66", "67", some 71⟩, ⟨"66", "58", some 62⟩, ⟨"66", "65", some 69⟩, ⟨"68", "62", some 66⟩, ⟨"70", "74", some 78⟩, ⟨"70", "71", some 75⟩, ⟨"71", "57", some 61⟩, ⟨"71", "65", some 69⟩, ⟨"71", "50", some 53⟩, ⟨"71", "70", some 74⟩, ⟨"72", "70", some 74⟩, ⟨"72", "74", some 78⟩, ⟨"72", "73", some 77⟩, ⟨"72", "61", some 65⟩, ⟨"73", "72", some 76⟩, ⟨"73", "74", some 78⟩, ⟨"74A", "71", some 75⟩, ⟨"74A", "61", some 65⟩, ⟨"74A", "73", some 77⟩, ⟨"75", "73", some 77⟩, ⟨"75", "57", some 61⟩, ⟨"75", "65", some 69⟩, ⟨"75", "74A", some 79⟩, ⟨"77", "87", some 92⟩, ⟨"77", "75", some 80⟩, ⟨"77", "61", some 65⟩, ⟨"78", "75", some 80⟩, ⟨"78", "76", some 81⟩, ⟨"78", "57", some 61⟩, ⟨"78", "65", some 69⟩, ⟨"78", "73", some 77⟩, ⟨"80", "82", some 87⟩, ⟨"82", "67", some 71⟩, ⟨"82", "87", some 92⟩, ⟨"82", "65", some 69⟩, ⟨"82", "78", some 83⟩, ⟨"82", "74A", some 79⟩, ⟨"82", "73", some 77⟩, ⟨"82", "72", some 76⟩, ⟨"82", "83", some 88⟩, ⟨"83", "87", some 92⟩, ⟨"83", "57", some 61⟩, ⟨"83", "82", some 87⟩, ⟨"87", "77", some 82⟩, ⟨"87", "83", some 88⟩, ⟨"87", "61", some 65⟩, ⟨"87", "57", some 61⟩, ⟨"88", "59", some 63⟩, ⟨"89", "91", some 96⟩, ⟨"91", "95", some 100⟩, ⟨"91", "93", some 98⟩, ⟨"93", "91", some 96⟩, ⟨"93", "94", some 99⟩, ⟨"93", "95", some 100⟩, ⟨"94", "93", some 98⟩, ⟨"94", "91", some 96⟩, ⟨"95", "94", some 99⟩, ⟨"95", "93", some 98⟩, ⟨"95", "91", some 96⟩, ⟨"95", "49A", some 50⟩, ⟨"95", "133", some 141⟩, ⟨"95", "97", some 102⟩, ⟨"95", "96", some 101⟩, ⟨"95", "110", some 115⟩, ⟨"95", "113", some 119⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"98", "101", some 106⟩, ⟨"98", "102", some 107⟩, ⟨"99", "92", some 97⟩, ⟨"99", "104", some 109⟩, ⟨"99", "119", some 126⟩, ⟨"99", "23", some 23⟩, ⟨"100", "101", some 106⟩, ⟨"100", "92", some 97⟩, ⟨"100", "99", some 104⟩, ⟨"101", "103", some 108⟩, ⟨"102", "100", some 105⟩, ⟨"102", "103", some 108⟩, ⟨"103", "105", some 110⟩, ⟨"105", "102", some 107⟩, ⟨"106", "111", some 116⟩, ⟨"106", "107", some 112⟩, ⟨"107", "91", some 96⟩, ⟨"107", "99", some 104⟩, ⟨"107", "50", some 53⟩, ⟨"107", "106", some 111⟩, ⟨"108", "110", some 115⟩, ⟨"108", "111", some 116⟩, ⟨"108", "115A", some 122⟩, ⟨"108", "95", some 100⟩, ⟨"109", "106", some 111⟩, ⟨"109", "111", some 116⟩, ⟨"110", "105", some 110⟩, ⟨"111A", "107", some 112⟩, ⟨"111A", "115A", some 122⟩, ⟨"111A", "95", some 100⟩, ⟨"111A", "110", some 115⟩, ⟨"112", "110", some 115⟩, ⟨"112", "108", some 113⟩, ⟨"112", "91", some 96⟩, ⟨"112", "99", some 104⟩, ⟨"112", "111A", some 117⟩, ⟨"114", "120", some 128⟩, ⟨"114", "112", some 118⟩, ⟨"114", "95", some 100⟩, ⟨"115", "112", some 118⟩, ⟨"115", "113", some 119⟩, ⟨"115", "91", some 96⟩, ⟨"115", "99", some 104⟩, ⟨"115", "110", some 115⟩, ⟨"115", "108", some 113⟩, ⟨"115A", "111A", some 117⟩, ⟨"115A", "107", some 112⟩, ⟨"115A", "91", some 96⟩, ⟨"115A", "99", some 104⟩, ⟨"115A", "120", some 128⟩, ⟨"115A", "104", some 109⟩, ⟨"115A", "95", some 100⟩, ⟨"115A", "98", some 103⟩, ⟨"115A", "102", some 107⟩, ⟨"115A", "110", some 115⟩, ⟨"115A", "108", some 113⟩, ⟨"117", "119", some 126⟩, ⟨"119", "119A", some 127⟩, ⟨"119", "101", some 106⟩, ⟨"119", "120", some 128⟩, ⟨"119", "99", some 104⟩, ⟨"119", "102", some 107⟩, ⟨"119", "103", some 108⟩, ⟨"119", "105", some 110⟩, ⟨"119", "108", some 113⟩, ⟨"119", "115", some 121⟩, ⟨"119", "111A", some 117⟩, ⟨"119", "110", some 115⟩, ⟨"119", "109", some 114⟩, ⟨"119", "122", some 130⟩, ⟨"119A", "115A", some 122⟩, ⟨"119A", "119", some 126⟩, ⟨"119A", "101", some 106⟩, ⟨"119A", "120", some 128⟩, ⟨"119A", "99", some 104⟩, ⟨"119A", "102", some 107⟩, ⟨"119A", "103", some 108⟩, ⟨"119A", "105", some 110⟩, ⟨"119A", "111A", some 117⟩, ⟨"120", "114", some 120⟩, ⟨"120", "122", some 130⟩, ⟨"120", "95", some 100⟩, ⟨"120", "91", some 96⟩, ⟨"121", "93", some 98⟩, ⟨"122", "120", some 128⟩, ⟨"122", "91", some 96⟩, ⟨"122", "119", some 126⟩, ⟨"125", "99", some 104⟩, ⟨"126", "29", some 29⟩, ⟨"126", "59", some 63⟩, ⟨"126", "93", some 98⟩, ⟨"127", "36", some 36⟩, ⟨"127", "81", some 86⟩, ⟨"127", "118", some 125⟩, ⟨"128", "36", some 36⟩, ⟨"128", "29", some 29⟩, ⟨"129", "36", some 36⟩, ⟨"129", "29", some 29⟩, ⟨"139", "25", some 25⟩, ⟨"140", "5", some 4⟩, ⟨"159", "173", some 182⟩, ⟨"159", "176B", some 187⟩, ⟨"159", "178", some 191⟩, ⟨"159", "176", some 185⟩, ⟨"159", "180", some 193⟩, ⟨"159", "162", some 171⟩, ⟨"163", "159", some 168⟩, ⟨"163", "179", some 192⟩, ⟨"163", "168", some 177⟩, ⟨"164", "165", some 174⟩, ⟨"164", "163", some 172⟩, ⟨"165", "169", some 178⟩, ⟨"165", "164", some 173⟩, ⟨"166", "167", some 176⟩, ⟨"169", "164", some 173⟩, ⟨"169", "178", some 191⟩, ⟨"172", "161", some 170⟩, ⟨"176C", "176A", some 186⟩, ⟨"176D", "176C", some 188⟩, ⟨"176D", "180", some 193⟩, ⟨"177", "180", some 193⟩, ⟨"178", "137", some 145⟩, ⟨"180", "178", some 191⟩, ⟨"180", "181", some 194⟩, ⟨"182", "181", some 194⟩, ⟨"182", "159", some 168⟩, ⟨"183", "182", some 195⟩, ⟨"183", "184", some 197⟩, ⟨"185", "160", some 169⟩, ⟨"186", "176A", some 186⟩, ⟨"186", "176", some 185⟩, ⟨"186", "176B", some 187⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"23", "85D", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2012_44_rev

namespace act_2013_39_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"7A", true⟩, ⟨"7B", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩]
def doc : CompactAct := ⟨"act_2013_39_rev", 2013, 39, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "47", some 48⟩, ⟨"2", "7A", some 7⟩, ⟨"2", "7B", some 8⟩, ⟨"2", "21", some 22⟩, ⟨"2", "5", some 4⟩, ⟨"2", "15", some 16⟩, ⟨"2", "13", some 14⟩, ⟨"2", "25", some 26⟩, ⟨"5", "3", some 2⟩, ⟨"7A", "7B", some 8⟩, ⟨"7A", "10", some 11⟩, ⟨"7B", "7A", some 7⟩, ⟨"15", "14", some 15⟩, ⟨"19", "16", some 17⟩, ⟨"29", "26", some 27⟩, ⟨"31", "26", some 27⟩, ⟨"31", "30", some 31⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"10", "194", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2013_39_rev

namespace act_2014_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_2014_16_rev", 2014, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2014_16_rev

namespace act_2015_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩]
def doc : CompactAct := ⟨"act_2015_27_rev", 2015, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "36", some 35⟩, ⟨"1", "39", some 38⟩, ⟨"6", "7", some 6⟩, ⟨"7", "8", some 7⟩, ⟨"7", "9", some 8⟩, ⟨"7", "10", some 9⟩, ⟨"9", "8", some 7⟩, ⟨"10", "8", some 7⟩, ⟨"13", "17", some 16⟩, ⟨"15", "14", some 13⟩, ⟨"16", "15", some 14⟩, ⟨"17", "16", some 15⟩, ⟨"18", "14", some 13⟩, ⟨"19", "14", some 13⟩, ⟨"20", "23", some 22⟩, ⟨"23", "20", some 19⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_27_rev

namespace act_2017_36_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩]
def doc : CompactAct := ⟨"act_2017_36_rev", 2017, 36, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "8", some 7⟩, ⟨"3", "2", some 1⟩, ⟨"4", "2", some 1⟩, ⟨"4", "3", some 2⟩, ⟨"5", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2017_36_rev

namespace act_2021_13_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩]
def doc : CompactAct := ⟨"act_2021_13_rev", 2021, 13, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"1", "3", some 2⟩, ⟨"17", "16", some 15⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"1", "77", none⟩, ⟨"2", "77", none⟩, ⟨"6", "77", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2021_13_rev

namespace act_2022_31_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩]
def doc : CompactAct := ⟨"act_2022_31_rev", 2022, 31, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "5", some 4⟩, ⟨"2", "7", some 6⟩, ⟨"2", "69", some 68⟩, ⟨"2", "37", some 36⟩, ⟨"2", "25", some 24⟩, ⟨"2", "53", some 52⟩, ⟨"2", "54", some 53⟩, ⟨"2", "3", some 2⟩, ⟨"2", "59", some 58⟩, ⟨"3", "1", some 0⟩, ⟨"5", "31", some 30⟩, ⟨"7", "5", some 4⟩, ⟨"9", "19", some 18⟩, ⟨"9", "14", some 13⟩, ⟨"12", "20", some 19⟩, ⟨"15", "20", some 19⟩, ⟨"15", "21", some 20⟩, ⟨"16", "7", some 6⟩, ⟨"18", "17", some 16⟩, ⟨"20", "7", some 6⟩, ⟨"20", "33", some 32⟩, ⟨"20", "35", some 34⟩, ⟨"21", "19", some 18⟩, ⟨"21", "8", some 7⟩, ⟨"21", "20", some 19⟩, ⟨"21", "33", some 32⟩, ⟨"21", "23", some 22⟩, ⟨"23", "21", some 20⟩, ⟨"25", "7", some 6⟩, ⟨"28", "27", some 26⟩, ⟨"30", "5", some 4⟩, ⟨"30", "7", some 6⟩, ⟨"30", "29", some 28⟩, ⟨"31", "29", some 28⟩, ⟨"31", "30", some 29⟩, ⟨"31", "7", some 6⟩, ⟨"31", "5", some 4⟩, ⟨"33", "7", some 6⟩, ⟨"34", "33", some 32⟩, ⟨"35", "33", some 32⟩, ⟨"35", "36", some 35⟩, ⟨"36", "35", some 34⟩, ⟨"36", "53", some 52⟩, ⟨"37", "19", some 18⟩, ⟨"38", "37", some 36⟩, ⟨"38", "143", some 142⟩, ⟨"39", "38", some 37⟩, ⟨"40", "37", some 36⟩, ⟨"41", "40", some 39⟩, ⟨"41", "37", some 36⟩, ⟨"42", "40", some 39⟩, ⟨"42", "41", some 40⟩, ⟨"42", "37", some 36⟩, ⟨"42", "69", some 68⟩, ⟨"46", "7", some 6⟩, ⟨"49", "9", some 8⟩, ⟨"51", "9", some 8⟩, ⟨"54", "55", some 54⟩, ⟨"54", "69", some 68⟩, ⟨"55", "7", some 6⟩, ⟨"55", "54", some 53⟩, ⟨"56", "55", some 54⟩, ⟨"57", "7", some 6⟩, ⟨"57", "56", some 55⟩, ⟨"58", "57", some 56⟩, ⟨"58", "55", some 54⟩, ⟨"61", "53", some 52⟩, ⟨"61", "36", some 35⟩, ⟨"62", "53", some 52⟩, ⟨"62", "61", some 60⟩, ⟨"62", "36", some 35⟩, ⟨"63", "53", some 52⟩, ⟨"63", "37", some 36⟩, ⟨"64", "143", some 142⟩, ⟨"64", "65", some 64⟩, ⟨"65", "64", some 63⟩, ⟨"65", "66", some 65⟩, ⟨"65", "67", some 66⟩, ⟨"65", "68", some 67⟩, ⟨"65", "69", some 68⟩, ⟨"66", "65", some 64⟩, ⟨"67", "65", some 64⟩, ⟨"68", "65", some 64⟩, ⟨"69", "42", some 41⟩, ⟨"70", "71", some 70⟩, ⟨"71", "7", some 6⟩, ⟨"105", "97", some 96⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2022_31_rev

namespace act_2024_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"45A", true⟩, ⟨"45B", true⟩, ⟨"45C", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩]
def doc : CompactAct := ⟨"act_2024_2_rev", 2024, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"43", "80", some 82⟩, ⟨"43", "52", some 54⟩, ⟨"43", "61", some 63⟩, ⟨"43", "54", some 56⟩, ⟨"43", "79", some 81⟩, ⟨"43", "49", some 51⟩, ⟨"45A", "44", some 43⟩, ⟨"45B", "45A", some 45⟩, ⟨"45C", "45A", some 45⟩, ⟨"46", "10", some 9⟩, ⟨"46", "18", some 17⟩, ⟨"46", "36", some 35⟩, ⟨"47", "48", some 50⟩, ⟨"48", "78", some 80⟩, ⟨"48", "49", some 51⟩, ⟨"49", "43", some 42⟩, ⟨"50", "49", some 51⟩, ⟨"50", "57", some 59⟩, ⟨"51", "46", some 48⟩, ⟨"52", "62", some 64⟩, ⟨"53", "46", some 48⟩, ⟨"53", "49", some 51⟩, ⟨"53", "68", some 70⟩, ⟨"53", "69", some 71⟩, ⟨"53", "72", some 74⟩, ⟨"54", "62", some 64⟩, ⟨"54", "49", some 51⟩, ⟨"55", "49", some 51⟩, ⟨"56", "49", some 51⟩, ⟨"56", "55", some 57⟩, ⟨"56", "63", some 65⟩, ⟨"57", "51", some 53⟩, ⟨"58", "57", some 59⟩, ⟨"59", "57", some 59⟩, ⟨"59", "58", some 60⟩, ⟨"59", "51", some 53⟩, ⟨"60", "49", some 51⟩, ⟨"61", "55", some 57⟩, ⟨"61", "62", some 64⟩, ⟨"62", "55", some 57⟩, ⟨"62", "68", some 70⟩, ⟨"62", "69", some 71⟩, ⟨"62", "61", some 63⟩, ⟨"62", "67", some 69⟩, ⟨"63", "62", some 64⟩, ⟨"63", "49", some 51⟩, ⟨"64", "62", some 64⟩, ⟨"64", "68", some 70⟩, ⟨"64", "69", some 71⟩, ⟨"64", "67", some 69⟩, ⟨"64", "65", some 67⟩, ⟨"64", "43", some 42⟩, ⟨"65", "62", some 64⟩, ⟨"65", "67", some 69⟩, ⟨"65", "64", some 66⟩, ⟨"66", "62", some 64⟩, ⟨"66", "67", some 69⟩, ⟨"66", "65", some 67⟩, ⟨"67", "43", some 42⟩, ⟨"67", "62", some 64⟩, ⟨"67", "68", some 70⟩, ⟨"67", "69", some 71⟩, ⟨"67", "65", some 67⟩, ⟨"68", "62", some 64⟩, ⟨"68", "64", some 66⟩, ⟨"68", "66", some 68⟩, ⟨"68", "69", some 71⟩, ⟨"69", "62", some 64⟩, ⟨"69", "68", some 70⟩, ⟨"70", "68", some 70⟩, ⟨"70", "69", some 71⟩, ⟨"71", "62", some 64⟩, ⟨"71", "66", some 68⟩, ⟨"72", "53", some 55⟩, ⟨"72", "68", some 70⟩, ⟨"72", "69", some 71⟩, ⟨"73", "62", some 64⟩, ⟨"73", "68", some 70⟩, ⟨"74", "73", some 75⟩, ⟨"74", "68", some 70⟩, ⟨"74", "69", some 71⟩, ⟨"74", "75", some 77⟩, ⟨"75", "74", some 76⟩, ⟨"75", "68", some 70⟩, ⟨"75", "69", some 71⟩, ⟨"76", "73", some 75⟩, ⟨"77", "76", some 78⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2024_2_rev

end IeLaw.RevisedCorpus.Shard14
