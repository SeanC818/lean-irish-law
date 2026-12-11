import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard10 (Generated) — 31 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard10
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1933_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", false⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", true⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", false⟩, ⟨"59", false⟩, ⟨"60", false⟩, ⟨"61", false⟩, ⟨"62", false⟩, ⟨"63", false⟩, ⟨"64", false⟩, ⟨"65", true⟩, ⟨"66", false⟩, ⟨"67", false⟩, ⟨"68", false⟩, ⟨"69", false⟩, ⟨"70", false⟩, ⟨"71", false⟩, ⟨"72", false⟩, ⟨"73", false⟩, ⟨"74", false⟩]
def doc : CompactAct := ⟨"act_1933_8_rev", 1933, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1933_8_rev

namespace act_1955_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩]
def doc : CompactAct := ⟨"act_1955_21_rev", 1955, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "9", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1955_21_rev

namespace act_1966_3_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", true⟩]
def doc : CompactAct := ⟨"act_1966_3_rev", 1966, 3, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "37", none⟩, ⟨"2", "45", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1966_3_rev

namespace act_1971_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", false⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"20A", true⟩, ⟨"20B", true⟩, ⟨"20C", true⟩, ⟨"20D", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩]
def doc : CompactAct := ⟨"act_1971_28_rev", 1971, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "20A", some 23⟩, ⟨"5", "20C", some 25⟩, ⟨"7", "6", some 6⟩, ⟨"14", "16", some 17⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1971_28_rev

namespace act_1975_3_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩]
def doc : CompactAct := ⟨"act_1975_3_rev", 1975, 3, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"4", "5", some 4⟩, ⟨"14", "4", some 3⟩, ⟨"14", "5", some 4⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"14", "51", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1975_3_rev

namespace act_1983_31_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩]
def doc : CompactAct := ⟨"act_1983_31_rev", 1983, 31, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"3", "31", none⟩, ⟨"3", "33", none⟩, ⟨"3", "34", none⟩, ⟨"3", "35", none⟩, ⟨"3", "36", none⟩, ⟨"3", "37", none⟩, ⟨"3", "37A", none⟩, ⟨"3", "37B", none⟩, ⟨"3", "37C", none⟩, ⟨"3", "39", none⟩, ⟨"3", "41", none⟩, ⟨"3", "43", none⟩, ⟨"3", "44", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1983_31_rev

namespace act_1989_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", true⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩]
def doc : CompactAct := ⟨"act_1989_6_rev", 1989, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1989_6_rev

namespace act_1991_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"36A", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩]
def doc : CompactAct := ⟨"act_1991_6_rev", 1991, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"37", "8", some 7⟩, ⟨"37", "22", some 21⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1991_6_rev

namespace act_1991_25_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4B", true⟩, ⟨"4C", true⟩, ⟨"4D", true⟩, ⟨"4E", true⟩, ⟨"4F", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_1991_25_rev", 1991, 25, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "4F", some 9⟩, ⟨"1", "5", some 10⟩, ⟨"4", "2", some 1⟩, ⟨"4A", "4F", some 9⟩, ⟨"4C", "5", some 10⟩, ⟨"4C", "4B", some 5⟩, ⟨"6", "4C", some 6⟩, ⟨"7", "6", some 11⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1991_25_rev

namespace act_1992_7_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"3B", true⟩, ⟨"3C", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"20A", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"23A", false⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"58A", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"81A", true⟩, ⟨"81B", true⟩, ⟨"82", true⟩, ⟨"82A", true⟩, ⟨"82B", false⟩, ⟨"82C", true⟩, ⟨"82D", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"86A", true⟩, ⟨"86B", true⟩, ⟨"87", true⟩, ⟨"87A", true⟩, ⟨"87B", false⟩, ⟨"88A", true⟩, ⟨"88B", true⟩, ⟨"88C", false⟩, ⟨"88D", false⟩, ⟨"88E", false⟩, ⟨"88F", false⟩, ⟨"88G", false⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"90A", true⟩, ⟨"90B", false⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"96A", false⟩, ⟨"97", true⟩, ⟨"97A", true⟩, ⟨"97B", true⟩, ⟨"98", true⟩, ⟨"98A", true⟩, ⟨"99", true⟩, ⟨"99A", true⟩, ⟨"99B", true⟩, ⟨"99C", true⟩, ⟨"99D", true⟩, ⟨"99E", true⟩, ⟨"99F", true⟩, ⟨"99G", true⟩, ⟨"99H", true⟩, ⟨"99I", true⟩, ⟨"99J", true⟩, ⟨"99K", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩]
def doc : CompactAct := ⟨"act_1992_7_rev", 1992, 7, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "18", some 20⟩, ⟨"2", "43", some 47⟩, ⟨"2", "93", some 116⟩, ⟨"3", "19", some 21⟩, ⟨"3", "5", some 7⟩, ⟨"3", "90", some 111⟩, ⟨"3", "3A", some 3⟩, ⟨"3", "83", some 94⟩, ⟨"3", "4", some 6⟩, ⟨"3", "82", some 89⟩, ⟨"3B", "82", some 89⟩, ⟨"6", "99", some 126⟩, ⟨"7", "2", some 1⟩, ⟨"7", "3B", some 4⟩, ⟨"7", "21", some 24⟩, ⟨"15", "44", some 48⟩, ⟨"20", "44", some 48⟩, ⟨"21", "24", some 28⟩, ⟨"24", "21", some 24⟩, ⟨"28", "110", some 148⟩, ⟨"28", "39", some 43⟩, ⟨"31", "30", some 34⟩, ⟨"34", "29", some 33⟩, ⟨"34", "30", some 34⟩, ⟨"38", "44", some 48⟩, ⟨"38", "45", some 49⟩, ⟨"39", "44", some 48⟩, ⟨"39", "45", some 49⟩, ⟨"39", "110", some 148⟩, ⟨"40", "44", some 48⟩, ⟨"40", "45", some 49⟩, ⟨"41", "25", some 29⟩, ⟨"45", "25", some 29⟩, ⟨"52", "53", some 57⟩, ⟨"58", "58A", some 63⟩, ⟨"59", "60", some 65⟩, ⟨"61", "59", some 64⟩, ⟨"61", "60", some 65⟩, ⟨"67", "39", some 43⟩, ⟨"69", "39", some 43⟩, ⟨"75", "103", some 141⟩, ⟨"77", "76", some 81⟩, ⟨"82", "92", some 115⟩, ⟨"82A", "90", some 111⟩, ⟨"82A", "83", some 94⟩, ⟨"83", "99A", some 127⟩, ⟨"83", "89", some 110⟩, ⟨"83", "90", some 111⟩, ⟨"83", "82", some 89⟩, ⟨"83", "87", some 100⟩, ⟨"83", "83", some 94⟩, ⟨"83", "106", some 144⟩, ⟨"83", "86", some 97⟩, ⟨"83", "86A", some 98⟩, ⟨"83", "86B", some 99⟩, ⟨"84", "99H", some 134⟩, ⟨"85", "90", some 111⟩, ⟨"86", "83", some 94⟩, ⟨"86", "86A", some 98⟩, ⟨"86", "99", some 126⟩, ⟨"86", "99E", some 131⟩, ⟨"86A", "83", some 94⟩, ⟨"86A", "86", some 97⟩, ⟨"86A", "5", some 7⟩, ⟨"86A", "90", some 111⟩, ⟨"86A", "89", some 110⟩, ⟨"86B", "89", some 110⟩, ⟨"86B", "90", some 111⟩, ⟨"86B", "86A", some 98⟩, ⟨"87", "85", some 96⟩, ⟨"87", "83", some 94⟩, ⟨"87", "90", some 111⟩, ⟨"87", "89", some 110⟩, ⟨"87", "87", some 100⟩, ⟨"87", "99A", some 127⟩, ⟨"88B", "83", some 94⟩, ⟨"88B", "89", some 110⟩, ⟨"89", "87", some 100⟩, ⟨"89", "86B", some 99⟩, ⟨"89", "83", some 94⟩, ⟨"89", "85", some 96⟩, ⟨"90", "99I", some 135⟩, ⟨"90", "86A", some 98⟩, ⟨"90", "83", some 94⟩, ⟨"90", "106", some 144⟩, ⟨"90A", "90", some 111⟩, ⟨"93", "94", some 117⟩, ⟨"94", "99A", some 127⟩, ⟨"94", "83", some 94⟩, ⟨"95", "99A", some 127⟩, ⟨"97", "84", some 95⟩, ⟨"97", "90", some 111⟩, ⟨"97A", "86", some 97⟩, ⟨"97B", "86", some 97⟩, ⟨"97B", "97", some 121⟩, ⟨"98", "90", some 111⟩, ⟨"98A", "90", some 111⟩, ⟨"99A", "83", some 94⟩, ⟨"99A", "90", some 111⟩, ⟨"99A", "82", some 89⟩, ⟨"99A", "87", some 100⟩, ⟨"99A", "94", some 117⟩, ⟨"99A", "95", some 118⟩, ⟨"99A", "66", some 71⟩, ⟨"99A", "78", some 83⟩, ⟨"99A", "106", some 144⟩, ⟨"99A", "111", some 149⟩, ⟨"99A", "96", some 119⟩, ⟨"99F", "34", some 38⟩, ⟨"99I", "83", some 94⟩, ⟨"99I", "90", some 111⟩, ⟨"99J", "83", some 94⟩, ⟨"99J", "90", some 111⟩, ⟨"99K", "83", some 94⟩, ⟨"107", "106", some 144⟩, ⟨"108", "106", some 144⟩, ⟨"111", "13", some 15⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"87", "175", none⟩, ⟨"87", "181", none⟩, ⟨"89", "172", none⟩, ⟨"99F", "177A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1992_7_rev

namespace act_1994_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩]
def doc : CompactAct := ⟨"act_1994_28_rev", 1994, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "4", some 3⟩, ⟨"3", "13", some 12⟩, ⟨"3", "6", some 5⟩, ⟨"4", "13", some 12⟩, ⟨"8", "21", some 20⟩, ⟨"14", "5", some 4⟩, ⟨"16", "21", some 20⟩, ⟨"21", "8", some 7⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1994_28_rev

namespace act_1994_34_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"14B", true⟩, ⟨"14C", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"15B", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"16B", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"30A", true⟩, ⟨"31", false⟩, ⟨"32", true⟩, ⟨"33", false⟩, ⟨"33A", true⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩]
def doc : CompactAct := ⟨"act_1994_34_rev", 1994, 34, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "14", some 15⟩, ⟨"2", "27", some 36⟩, ⟨"2", "26", some 35⟩, ⟨"2", "8", some 7⟩, ⟨"3", "1", some 0⟩, ⟨"7", "8", some 7⟩, ⟨"8", "14B", some 17⟩, ⟨"8", "14C", some 18⟩, ⟨"8", "13", some 13⟩, ⟨"8A", "8", some 7⟩, ⟨"11", "9", some 9⟩, ⟨"12", "10", some 10⟩, ⟨"13", "9", some 9⟩, ⟨"13", "10", some 10⟩, ⟨"13", "11", some 11⟩, ⟨"13", "14B", some 17⟩, ⟨"13", "14C", some 18⟩, ⟨"13A", "10", some 10⟩, ⟨"13A", "13", some 13⟩, ⟨"13A", "14B", some 17⟩, ⟨"14", "14B", some 17⟩, ⟨"14", "12", some 12⟩, ⟨"14", "9", some 9⟩, ⟨"14", "8", some 7⟩, ⟨"14A", "14B", some 17⟩, ⟨"14A", "14C", some 18⟩, ⟨"14A", "14", some 15⟩, ⟨"14B", "14C", some 18⟩, ⟨"14B", "14", some 15⟩, ⟨"14B", "9", some 9⟩, ⟨"14B", "28", some 37⟩, ⟨"14C", "14B", some 17⟩, ⟨"14C", "8", some 7⟩, ⟨"14C", "13", some 13⟩, ⟨"16", "16B", some 24⟩, ⟨"16A", "16B", some 24⟩, ⟨"16A", "16", some 22⟩, ⟨"16B", "16", some 22⟩, ⟨"16B", "28", some 37⟩, ⟨"19", "20", some 28⟩, ⟨"19", "18", some 26⟩, ⟨"20", "18", some 26⟩, ⟨"21", "15", some 19⟩, ⟨"21", "16", some 22⟩, ⟨"21", "18", some 26⟩, ⟨"21", "14B", some 17⟩, ⟨"22", "16", some 22⟩, ⟨"22", "18", some 26⟩, ⟨"22", "24", some 33⟩, ⟨"22", "15A", some 20⟩, ⟨"22", "15B", some 21⟩, ⟨"22", "27", some 36⟩, ⟨"23", "15A", some 20⟩, ⟨"23", "15B", some 21⟩, ⟨"24", "9", some 9⟩, ⟨"24", "28", some 37⟩, ⟨"24", "11", some 11⟩, ⟨"24", "15A", some 20⟩, ⟨"24", "15B", some 21⟩, ⟨"27", "26", some 35⟩, ⟨"28", "26", some 35⟩, ⟨"28", "27", some 36⟩, ⟨"28", "14B", some 17⟩, ⟨"28", "16B", some 24⟩, ⟨"29", "28", some 37⟩, ⟨"33A", "22", some 31⟩, ⟨"38", "2", some 1⟩, ⟨"40", "28", some 37⟩, ⟨"40", "30", some 39⟩, ⟨"41", "6", some 5⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"14C", "13B", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1994_34_rev

namespace act_1995_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩]
def doc : CompactAct := ⟨"act_1995_10_rev", 1995, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "8", some 8⟩, ⟨"3", "5", some 4⟩, ⟨"3", "5A", some 5⟩, ⟨"4", "5", some 4⟩, ⟨"4", "5A", some 5⟩, ⟨"5", "8", some 8⟩, ⟨"5", "3", some 2⟩, ⟨"5", "4", some 3⟩, ⟨"5A", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1995_10_rev

namespace act_2000_39_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"8B", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩]
def doc : CompactAct := ⟨"act_2000_39_rev", 2000, 39, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "1", some 0⟩, ⟨"4", "1", some 0⟩, ⟨"6", "9", some 10⟩, ⟨"8", "9", some 10⟩, ⟨"10", "8", some 7⟩, ⟨"18", "19", some 21⟩, ⟨"21", "22", some 24⟩, ⟨"22", "20", some 22⟩, ⟨"22", "23", some 25⟩, ⟨"23", "20", some 22⟩, ⟨"24", "20", some 22⟩, ⟨"24", "23", some 25⟩, ⟨"25", "20", some 22⟩, ⟨"25", "23", some 25⟩, ⟨"25", "22", some 24⟩, ⟨"31", "30", some 33⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"7", "12", some 14⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"8B", "3A", none⟩, ⟨"24", "70", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2000_39_rev

namespace act_2001_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"15B", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"32A", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", false⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"76A", true⟩, ⟨"76B", true⟩, ⟨"76C", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"88A", true⟩, ⟨"88B", false⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", false⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", false⟩, ⟨"151", true⟩, ⟨"152", false⟩, ⟨"153", false⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"156A", false⟩, ⟨"156B", false⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"159A", true⟩, ⟨"159B", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"163A", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩]
def sc_1 : Array CompactSec := #[⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"174A", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"186A", true⟩, ⟨"187", false⟩, ⟨"188", false⟩, ⟨"189", false⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"201A", false⟩, ⟨"201B", false⟩, ⟨"201C", false⟩, ⟨"201D", false⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", true⟩, ⟨"211", true⟩, ⟨"212", true⟩, ⟨"213", true⟩, ⟨"214", true⟩, ⟨"215", true⟩, ⟨"216", true⟩, ⟨"217", true⟩, ⟨"218", true⟩, ⟨"218A", true⟩, ⟨"219", true⟩, ⟨"220", true⟩, ⟨"221", true⟩, ⟨"222", true⟩, ⟨"223", true⟩, ⟨"224", true⟩, ⟨"225", false⟩, ⟨"226", false⟩, ⟨"226A", false⟩, ⟨"227", false⟩, ⟨"228", false⟩, ⟨"229", false⟩, ⟨"230", false⟩, ⟨"231", false⟩, ⟨"232", false⟩, ⟨"233", false⟩, ⟨"234", false⟩, ⟨"235", false⟩, ⟨"236", false⟩, ⟨"237", false⟩, ⟨"238", false⟩, ⟨"239", false⟩, ⟨"240", false⟩, ⟨"241", false⟩, ⟨"242", false⟩, ⟨"243", false⟩, ⟨"244", false⟩, ⟨"245", true⟩, ⟨"246", true⟩, ⟨"247", true⟩, ⟨"248", true⟩, ⟨"249", true⟩, ⟨"250", true⟩, ⟨"251", true⟩, ⟨"252", true⟩, ⟨"253", true⟩, ⟨"254", true⟩, ⟨"255", true⟩, ⟨"256", true⟩, ⟨"257", true⟩, ⟨"257A", true⟩, ⟨"257B", true⟩, ⟨"257C", true⟩, ⟨"257D", true⟩, ⟨"257E", true⟩, ⟨"257F", true⟩, ⟨"257G", true⟩, ⟨"257H", true⟩, ⟨"258", true⟩, ⟨"259", true⟩, ⟨"260", true⟩, ⟨"261", true⟩, ⟨"262", true⟩, ⟨"263", true⟩, ⟨"264", true⟩, ⟨"265", true⟩, ⟨"266", true⟩, ⟨"267", true⟩, ⟨"268", true⟩, ⟨"269", true⟩, ⟨"270", true⟩, ⟨"271", true⟩]
def doc : CompactAct := ⟨"act_2001_24_rev", 2001, 24, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"1", "267", some 295⟩, ⟨"2", "77", some 82⟩, ⟨"3", "39", some 41⟩, ⟨"3", "80", some 85⟩, ⟨"3", "257A", some 278⟩, ⟨"3", "142", some 149⟩, ⟨"3", "159", some 168⟩, ⟨"3", "115", some 122⟩, ⟨"3", "88", some 93⟩, ⟨"3", "88A", some 94⟩, ⟨"7", "77", some 82⟩, ⟨"8", "7", some 6⟩, ⟨"10", "15", some 14⟩, ⟨"13", "77", some 82⟩, ⟨"14", "51", some 53⟩, ⟨"15", "9", some 8⟩, ⟨"15A", "7", some 6⟩, ⟨"15A", "8", some 7⟩, ⟨"15B", "7", some 6⟩, ⟨"15B", "8", some 7⟩, ⟨"17", "29", some 30⟩, ⟨"17", "31", some 32⟩, ⟨"17", "25", some 26⟩, ⟨"17", "18", some 19⟩, ⟨"18", "19", some 20⟩, ⟨"27", "47", some 49⟩, ⟨"28", "42", some 44⟩, ⟨"34", "39", some 41⟩, ⟨"37", "47", some 49⟩, ⟨"60", "61", some 63⟩, ⟨"62", "91", some 98⟩, ⟨"64", "91", some 98⟩, ⟨"68", "251", some 271⟩, ⟨"68", "31", some 32⟩, ⟨"69", "64", some 66⟩, ⟨"76", "75", some 77⟩, ⟨"76A", "76B", some 80⟩, ⟨"76A", "76C", some 81⟩, ⟨"76A", "77", some 82⟩, ⟨"76A", "78", some 83⟩, ⟨"76B", "88", some 93⟩, ⟨"80", "39", some 41⟩, ⟨"82", "78", some 83⟩, ⟨"88", "164", some 176⟩, ⟨"88A", "88", some 93⟩, ⟨"88A", "180", some 193⟩, ⟨"89", "5", some 4⟩, ⟨"91", "257D", some 281⟩, ⟨"93", "257D", some 281⟩, ⟨"95", "118", some 125⟩, ⟨"95", "151", some 158⟩, ⟨"95", "126", some 133⟩, ⟨"95", "111", some 118⟩, ⟨"95", "99", some 106⟩, ⟨"99", "144", some 151⟩, ⟨"106", "98", some 105⟩, ⟨"106", "99", some 106⟩, ⟨"109", "108", some 115⟩, ⟨"111", "114", some 121⟩, ⟨"112", "114", some 121⟩, ⟨"112", "113", some 120⟩, ⟨"115", "118", some 125⟩, ⟨"115", "124", some 131⟩, ⟨"115", "125", some 132⟩, ⟨"115", "126", some 133⟩, ⟨"115", "129", some 136⟩, ⟨"115", "131", some 138⟩, ⟨"115", "133", some 140⟩, ⟨"115", "137", some 144⟩, ⟨"118", "117", some 124⟩, ⟨"124", "117", some 124⟩, ⟨"125", "117", some 124⟩, ⟨"126", "117", some 124⟩, ⟨"127", "126", some 133⟩, ⟨"129", "117", some 124⟩, ⟨"130", "129", some 136⟩, ⟨"131", "117", some 124⟩, ⟨"132", "130", some 137⟩, ⟨"132", "131", some 138⟩, ⟨"133", "117", some 124⟩, ⟨"134", "133", some 140⟩, ⟨"135", "133", some 140⟩, ⟨"136", "133", some 140⟩, ⟨"137", "133", some 140⟩, ⟨"141", "131", some 138⟩, ⟨"141", "129", some 136⟩, ⟨"144", "145", some 152⟩, ⟨"144", "117", some 124⟩, ⟨"151", "2", some 1⟩, ⟨"151", "117", some 124⟩, ⟨"151", "130", some 137⟩, ⟨"155", "180", some 193⟩, ⟨"157", "163A", some 175⟩, ⟨"157", "202", some 220⟩, ⟨"157", "185", some 198⟩, ⟨"157", "164", some 176⟩, ⟨"157", "155", some 162⟩, ⟨"157", "88", some 93⟩, ⟨"157", "180", some 193⟩, ⟨"157", "201", some 215⟩, ⟨"157", "186A", some 200⟩, ⟨"157", "207", some 225⟩, ⟨"159B", "159", some 168⟩, ⟨"159B", "159A", some 169⟩, ⟨"162", "161", some 172⟩, ⟨"163", "88A", some 94⟩, ⟨"163A", "88", some 93⟩, ⟨"163A", "181", some 194⟩, ⟨"164", "159", some 168⟩, ⟨"179", "204", some 222⟩, ⟨"179", "205", some 223⟩, ⟨"182", "159", some 168⟩, ⟨"186", "185", some 198⟩, ⟨"186A", "161", some 172⟩, ⟨"186A", "186", some 199⟩, ⟨"191", "190", some 204⟩, ⟨"192", "161", some 172⟩, ⟨"194", "207", some 225⟩, ⟨"203", "202", some 220⟩, ⟨"206", "205", some 223⟩, ⟨"207", "179", some 192⟩, ⟨"212", "206", some 224⟩, ⟨"214", "215", some 233⟩, ⟨"214", "202", some 220⟩, ⟨"214", "204", some 222⟩, ⟨"215", "155", some 162⟩, ⟨"217", "215", some 233⟩, ⟨"221", "161", some 172⟩, ⟨"222", "159", some 168⟩, ⟨"222", "164", some 176⟩, ⟨"223", "159", some 168⟩, ⟨"223", "164", some 176⟩, ⟨"249", "11", some 10⟩, ⟨"252", "93", some 100⟩, ⟨"252", "51", some 53⟩, ⟨"254", "68", some 70⟩, ⟨"257", "22", some 23⟩, ⟨"257A", "257D", some 281⟩, ⟨"257A", "257B", some 279⟩, ⟨"257A", "257C", some 280⟩, ⟨"257A", "18", some 19⟩, ⟨"257D", "257C", some 280⟩, ⟨"257E", "257D", some 281⟩, ⟨"257F", "257B", some 279⟩, ⟨"257G", "257H", some 285⟩, ⟨"263", "56", some 58⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"3", "88B", some 95⟩, ⟨"157", "201D", some 219⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"75", "4B", none⟩, ⟨"151", "2A", none⟩, ⟨"255", "4G", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2001_24_rev

namespace act_2003_32_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4B", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"9B", true⟩, ⟨"9C", true⟩, ⟨"9D", true⟩, ⟨"9E", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"18A", true⟩, ⟨"18B", true⟩, ⟨"18C", true⟩, ⟨"18D", true⟩, ⟨"18E", true⟩, ⟨"18F", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"19AA", true⟩, ⟨"19B", true⟩, ⟨"19C", true⟩, ⟨"19D", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"31A", true⟩, ⟨"31B", true⟩, ⟨"31C", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩]
def doc : CompactAct := ⟨"act_2003_32_rev", 2003, 32, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "18A", some 26⟩, ⟨"2", "20", some 38⟩, ⟨"2", "4A", some 4⟩, ⟨"2", "18C", some 28⟩, ⟨"2", "4", some 3⟩, ⟨"9C", "9D", some 14⟩, ⟨"9E", "9", some 10⟩, ⟨"9E", "19A", some 33⟩, ⟨"18C", "19A", some 33⟩, ⟨"18C", "18D", some 29⟩, ⟨"18D", "18C", some 28⟩, ⟨"18E", "18D", some 29⟩, ⟨"19AA", "19A", some 33⟩, ⟨"19B", "19A", some 33⟩, ⟨"19C", "19A", some 33⟩, ⟨"19D", "19A", some 33⟩, ⟨"27", "26", some 44⟩, ⟨"27", "21", some 39⟩, ⟨"30", "26", some 44⟩, ⟨"31", "32", some 53⟩, ⟨"31C", "32", some 53⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "14", some 21⟩, ⟨"19A", "14", some 21⟩, ⟨"19AA", "14", some 21⟩, ⟨"19AA", "18", some 25⟩, ⟨"19C", "14", some 21⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_32_rev

namespace act_2005_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩]
def doc : CompactAct := ⟨"act_2005_21_rev", 2005, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "8", some 7⟩, ⟨"2", "20", some 19⟩, ⟨"2", "5", some 4⟩, ⟨"2", "4", some 3⟩, ⟨"2", "3", some 2⟩, ⟨"2", "12", some 11⟩, ⟨"6", "5", some 4⟩, ⟨"9", "12", some 11⟩, ⟨"10", "9", some 8⟩, ⟨"15", "16", some 15⟩, ⟨"17", "23", some 22⟩, ⟨"17", "19", some 18⟩, ⟨"18", "17", some 16⟩, ⟨"19", "20", some 19⟩, ⟨"19", "21", some 20⟩, ⟨"23", "14", some 13⟩, ⟨"24", "14", some 13⟩, ⟨"28", "36", some 35⟩, ⟨"29", "30", some 29⟩, ⟨"30", "37", some 36⟩, ⟨"31", "37", some 36⟩, ⟨"32", "36", some 35⟩, ⟨"35", "34", some 33⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_21_rev

namespace act_2005_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"36A", true⟩, ⟨"36B", false⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"40A", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"42A", true⟩, ⟨"42B", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"44A", true⟩, ⟨"45", true⟩, ⟨"45A", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", false⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"78A", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"81A", true⟩, ⟨"81B", true⟩, ⟨"81C", true⟩, ⟨"81D", true⟩, ⟨"81E", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"91A", true⟩, ⟨"91B", true⟩, ⟨"91C", true⟩, ⟨"91D", true⟩, ⟨"91E", true⟩, ⟨"91F", true⟩, ⟨"91G", true⟩, ⟨"91H", true⟩, ⟨"91I", true⟩, ⟨"91J", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩]
def doc : CompactAct := ⟨"act_2005_27_rev", 2005, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "31", some 32⟩, ⟨"3", "6", some 5⟩, ⟨"3", "4", some 3⟩, ⟨"3", "26", some 25⟩, ⟨"3", "18", some 17⟩, ⟨"3", "38", some 41⟩, ⟨"3", "91", some 106⟩, ⟨"3", "95", some 120⟩, ⟨"3", "36", some 37⟩, ⟨"3", "22", some 21⟩, ⟨"4", "26", some 25⟩, ⟨"4", "28A", some 29⟩, ⟨"4", "9", some 8⟩, ⟨"8", "91", some 106⟩, ⟨"9", "4", some 3⟩, ⟨"9", "28", some 28⟩, ⟨"10", "51", some 59⟩, ⟨"16", "15", some 14⟩, ⟨"17", "12", some 11⟩, ⟨"18", "39", some 42⟩, ⟨"18", "48", some 56⟩, ⟨"22", "95", some 120⟩, ⟨"23", "42B", some 48⟩, ⟨"24", "11", some 10⟩, ⟨"26", "4", some 3⟩, ⟨"27", "41", some 45⟩, ⟨"27", "49", some 57⟩, ⟨"27", "11", some 10⟩, ⟨"27A", "36", some 37⟩, ⟨"27A", "38", some 41⟩, ⟨"27A", "31", some 32⟩, ⟨"27A", "95", some 120⟩, ⟨"28", "90", some 105⟩, ⟨"28A", "90", some 105⟩, ⟨"28A", "4", some 3⟩, ⟨"28A", "3", some 2⟩, ⟨"28A", "26", some 25⟩, ⟨"28A", "28", some 28⟩, ⟨"31", "32", some 33⟩, ⟨"31", "28", some 28⟩, ⟨"31", "38", some 41⟩, ⟨"31", "91", some 106⟩, ⟨"31", "81C", some 94⟩, ⟨"31", "22", some 21⟩, ⟨"32", "95", some 120⟩, ⟨"33", "22", some 21⟩, ⟨"33", "31", some 32⟩, ⟨"35", "25", some 24⟩, ⟨"36", "38", some 41⟩, ⟨"36", "79", some 89⟩, ⟨"38", "37", some 40⟩, ⟨"38", "40A", some 44⟩, ⟨"38", "38", some 41⟩, ⟨"38", "3", some 2⟩, ⟨"38", "95", some 120⟩, ⟨"38", "31", some 32⟩, ⟨"38", "90", some 105⟩, ⟨"38", "36", some 37⟩, ⟨"40A", "52", some 60⟩, ⟨"42", "27A", some 27⟩, ⟨"42", "43", some 49⟩, ⟨"42", "44", some 50⟩, ⟨"42", "42B", some 48⟩, ⟨"42A", "27A", some 27⟩, ⟨"42B", "27A", some 27⟩, ⟨"42B", "38", some 41⟩, ⟨"42B", "42A", some 47⟩, ⟨"44", "42B", some 48⟩, ⟨"44A", "18", some 17⟩, ⟨"44A", "52", some 60⟩, ⟨"45A", "37", some 40⟩, ⟨"47", "46", some 54⟩, ⟨"48", "18", some 17⟩, ⟨"48", "49", some 57⟩, ⟨"50", "52", some 60⟩, ⟨"50", "66", some 75⟩, ⟨"50", "51", some 59⟩, ⟨"52", "61", some 70⟩, ⟨"53", "52", some 60⟩, ⟨"53", "66", some 75⟩, ⟨"53", "60", some 69⟩, ⟨"53", "59", some 68⟩, ⟨"54", "56", some 65⟩, ⟨"56", "55", some 64⟩, ⟨"57", "56", some 65⟩, ⟨"58", "56", some 65⟩, ⟨"59", "22", some 21⟩, ⟨"66", "53", some 61⟩, ⟨"66", "52", some 60⟩, ⟨"67", "66", some 75⟩, ⟨"68", "66", some 75⟩, ⟨"68", "69", some 78⟩, ⟨"70", "69", some 78⟩, ⟨"71", "69", some 78⟩, ⟨"73", "75", some 84⟩, ⟨"74", "75", some 84⟩, ⟨"75", "73", some 82⟩, ⟨"75", "74", some 83⟩, ⟨"76", "63", some 72⟩, ⟨"77", "76", some 85⟩, ⟨"77", "69", some 78⟩, ⟨"78", "61", some 70⟩, ⟨"78", "63", some 72⟩, ⟨"79", "4", some 3⟩, ⟨"79", "95", some 120⟩, ⟨"80", "79", some 89⟩, ⟨"81C", "81B", some 93⟩, ⟨"82", "83", some 98⟩, ⟨"88", "21", some 20⟩, ⟨"90", "95", some 120⟩, ⟨"91", "37", some 40⟩, ⟨"91", "95", some 120⟩, ⟨"91A", "79", some 89⟩, ⟨"91A", "91", some 106⟩, ⟨"91H", "21", some 20⟩, ⟨"95", "4", some 3⟩, ⟨"96", "24", some 23⟩, ⟨"98", "98", some 123⟩, ⟨"98", "95", some 120⟩, ⟨"100", "37", some 40⟩, ⟨"100", "18", some 17⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"28", "36B", some 39⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_27_rev

namespace act_2007_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"26A", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", false⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩]
def doc : CompactAct := ⟨"act_2007_29_rev", 2007, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"26A", "26", some 25⟩, ⟨"50", "52", some 52⟩, ⟨"51", "50", some 50⟩, ⟨"51", "4", some 3⟩, ⟨"52", "4", some 3⟩, ⟨"52", "50", some 50⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_29_rev

namespace act_2008_4_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩]
def doc : CompactAct := ⟨"act_2008_4_rev", 2008, 4, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "15", some 14⟩, ⟨"2", "27", some 26⟩, ⟨"2", "19", some 18⟩, ⟨"2", "4", some 3⟩, ⟨"6", "7", some 6⟩, ⟨"6", "14", some 13⟩, ⟨"10", "11", some 10⟩, ⟨"11", "10", some 9⟩, ⟨"12", "14", some 13⟩, ⟨"12", "6", some 5⟩, ⟨"14", "6", some 5⟩, ⟨"15", "6", some 5⟩, ⟨"16", "6", some 5⟩, ⟨"17", "6", some 5⟩, ⟨"18", "12", some 11⟩, ⟨"18", "14", some 13⟩, ⟨"18", "27", some 26⟩, ⟨"19", "12", some 11⟩, ⟨"19", "18", some 17⟩, ⟨"19", "6", some 5⟩, ⟨"20", "18", some 17⟩, ⟨"20", "21", some 20⟩, ⟨"20", "27", some 26⟩, ⟨"21", "20", some 19⟩, ⟨"22", "20", some 19⟩, ⟨"24", "20", some 19⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2008_4_rev

namespace act_2010_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"17A", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"23A", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", false⟩, ⟨"45", true⟩, ⟨"45A", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"49A", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"52A", true⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"53B", true⟩, ⟨"53C", true⟩, ⟨"53D", true⟩, ⟨"53E", true⟩, ⟨"53F", true⟩, ⟨"53G", true⟩, ⟨"53H", true⟩, ⟨"53I", true⟩, ⟨"54", true⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", false⟩, ⟨"59", false⟩, ⟨"60", false⟩, ⟨"61", false⟩, ⟨"62", false⟩, ⟨"63", false⟩, ⟨"64", false⟩, ⟨"65", false⟩, ⟨"66", false⟩]
def doc : CompactAct := ⟨"act_2010_23_rev", 2010, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"18", "32", some 34⟩, ⟨"18", "20", some 20⟩, ⟨"18", "22", some 22⟩, ⟨"18", "26", some 28⟩, ⟨"21", "50", some 54⟩, ⟨"22", "20", some 20⟩, ⟨"23", "23A", some 24⟩, ⟨"23", "25", some 26⟩, ⟨"25A", "25", some 26⟩, ⟨"26", "25", some 26⟩, ⟨"26", "43", some 45⟩, ⟨"26", "28", some 30⟩, ⟨"28", "29", some 31⟩, ⟨"29", "26", some 28⟩, ⟨"29", "28", some 30⟩, ⟨"29", "45", some 47⟩, ⟨"31", "29", some 31⟩, ⟨"31", "43", some 45⟩, ⟨"31", "45", some 47⟩, ⟨"34", "53", some 58⟩, ⟨"41", "25A", some 27⟩, ⟨"41", "43", some 45⟩, ⟨"42", "43", some 45⟩, ⟨"43", "41", some 43⟩, ⟨"43", "26", some 28⟩, ⟨"43", "46", some 49⟩, ⟨"43", "45", some 47⟩, ⟨"45", "46", some 49⟩, ⟨"45", "43", some 45⟩, ⟨"45A", "45", some 47⟩, ⟨"46", "43", some 45⟩, ⟨"52", "25", some 26⟩, ⟨"52", "29", some 31⟩, ⟨"52A", "43", some 45⟩, ⟨"53A", "53C", some 61⟩, ⟨"53C", "53E", some 63⟩, ⟨"53C", "53F", some 64⟩, ⟨"53D", "53B", some 60⟩, ⟨"53D", "53C", some 61⟩, ⟨"53D", "53G", some 65⟩, ⟨"53E", "53C", some 61⟩, ⟨"53F", "53C", some 61⟩, ⟨"53G", "53C", some 61⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_23_rev

namespace act_2010_38_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_2010_38_rev", 2010, 38, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 2⟩, ⟨"1", "2A", some 3⟩, ⟨"1", "1A", some 1⟩, ⟨"2", "1", some 0⟩, ⟨"2A", "1", some 0⟩, ⟨"3", "2", some 2⟩, ⟨"3", "1", some 0⟩, ⟨"3", "2A", some 3⟩, ⟨"4", "2", some 2⟩, ⟨"5", "2", some 2⟩, ⟨"5", "4", some 5⟩, ⟨"6", "2", some 2⟩, ⟨"11", "2", some 2⟩, ⟨"12", "2", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_38_rev

namespace act_2011_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"17", true⟩, ⟨"17A", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩]
def doc : CompactAct := ⟨"act_2011_10_rev", 2011, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6", some 5⟩, ⟨"2", "7", some 6⟩, ⟨"7", "6", some 5⟩, ⟨"9", "21", some 22⟩, ⟨"16", "5", some 4⟩, ⟨"16", "10", some 9⟩, ⟨"16", "6", some 5⟩, ⟨"16", "2", some 1⟩, ⟨"17", "8", some 7⟩, ⟨"17A", "17", some 17⟩, ⟨"20", "9", some 8⟩, ⟨"22", "9", some 8⟩, ⟨"22", "16", some 15⟩, ⟨"23", "8", some 7⟩, ⟨"23", "9", some 8⟩, ⟨"23", "16", some 15⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2011_10_rev

namespace act_2012_31_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩]
def doc : CompactAct := ⟨"act_2012_31_rev", 2012, 31, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "4", some 3⟩, ⟨"2", "11", some 11⟩, ⟨"4", "5", some 4⟩, ⟨"4", "6", some 5⟩, ⟨"4", "9", some 9⟩, ⟨"6", "7", some 6⟩, ⟨"6", "19", some 19⟩, ⟨"7", "10", some 10⟩, ⟨"7", "8A", some 8⟩, ⟨"7", "8", some 7⟩, ⟨"8", "8A", some 8⟩, ⟨"8A", "8", some 7⟩, ⟨"8A", "7", some 6⟩, ⟨"12", "3", some 2⟩, ⟨"19", "7", some 6⟩, ⟨"19", "8", some 7⟩, ⟨"19", "8A", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"16", "194", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2012_31_rev

namespace act_2013_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩]
def doc : CompactAct := ⟨"act_2013_14_rev", 2013, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "30", some 29⟩, ⟨"2", "7", some 6⟩, ⟨"2", "13", some 12⟩, ⟨"2", "18", some 17⟩, ⟨"2", "17", some 16⟩, ⟨"2", "4", some 3⟩, ⟨"2", "24", some 23⟩, ⟨"2", "28", some 27⟩, ⟨"4", "5", some 4⟩, ⟨"5", "6", some 5⟩, ⟨"5", "2", some 1⟩, ⟨"6", "5", some 4⟩, ⟨"16", "26", some 25⟩, ⟨"18", "19", some 18⟩, ⟨"18", "21", some 20⟩, ⟨"18", "20", some 19⟩, ⟨"18", "17", some 16⟩, ⟨"19", "18", some 17⟩, ⟨"21", "17", some 16⟩, ⟨"21", "22", some 21⟩, ⟨"22", "21", some 20⟩, ⟨"24", "25", some 24⟩, ⟨"24", "21", some 20⟩, ⟨"26", "9", some 8⟩, ⟨"27", "6", some 5⟩, ⟨"29", "5", some 4⟩, ⟨"29", "18", some 17⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"20", "59", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2013_14_rev

namespace act_2013_40_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩]
def doc : CompactAct := ⟨"act_2013_40_rev", 2013, 40, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"2", "71", some 70⟩, ⟨"2", "72", some 71⟩, ⟨"2", "6", some 5⟩, ⟨"2", "56", some 55⟩, ⟨"9", "8", some 7⟩, ⟨"11", "10", some 9⟩, ⟨"13", "42", some 41⟩, ⟨"13", "46", some 45⟩, ⟨"13", "50", some 49⟩, ⟨"13", "70", some 69⟩, ⟨"16", "14", some 13⟩, ⟨"17", "14", some 13⟩, ⟨"20", "19", some 18⟩, ⟨"21", "49", some 48⟩, ⟨"21", "37", some 36⟩, ⟨"21", "45", some 44⟩, ⟨"21", "14", some 13⟩, ⟨"24", "21", some 20⟩, ⟨"25", "27", some 26⟩, ⟨"28", "22", some 21⟩, ⟨"29", "42", some 41⟩, ⟨"29", "46", some 45⟩, ⟨"30", "29", some 28⟩, ⟨"31", "21", some 20⟩, ⟨"31", "29", some 28⟩, ⟨"31", "30", some 29⟩, ⟨"32", "30", some 29⟩, ⟨"37", "36", some 35⟩, ⟨"37", "55", some 54⟩, ⟨"40", "55", some 54⟩, ⟨"44", "41", some 40⟩, ⟨"45", "44", some 43⟩, ⟨"46", "44", some 43⟩, ⟨"46", "42", some 41⟩, ⟨"46", "47", some 46⟩, ⟨"48", "41", some 40⟩, ⟨"48", "44", some 43⟩, ⟨"50", "8", some 7⟩, ⟨"54", "73", some 72⟩, ⟨"56", "47", some 46⟩, ⟨"59", "47", some 46⟩, ⟨"59", "56", some 55⟩, ⟨"60", "56", some 55⟩, ⟨"60", "61", some 60⟩, ⟨"60", "64", some 63⟩, ⟨"61", "68", some 67⟩, ⟨"63", "55", some 54⟩, ⟨"64", "68", some 67⟩, ⟨"65", "61", some 60⟩, ⟨"65", "62", some 61⟩, ⟨"65", "63", some 62⟩, ⟨"66", "46", some 45⟩, ⟨"66", "42", some 41⟩, ⟨"66", "56", some 55⟩, ⟨"66", "64", some 63⟩, ⟨"67", "56", some 55⟩, ⟨"67", "64", some 63⟩, ⟨"67", "68", some 67⟩, ⟨"68", "66", some 65⟩, ⟨"68", "64", some 63⟩, ⟨"69", "56", some 55⟩, ⟨"70", "64", some 63⟩, ⟨"80", "13", some 12⟩, ⟨"85", "82", some 81⟩, ⟨"86", "82", some 81⟩, ⟨"87", "82", some 81⟩, ⟨"88", "82", some 81⟩, ⟨"89", "83", some 82⟩, ⟨"90", "82", some 81⟩, ⟨"91", "82", some 81⟩, ⟨"95", "8", some 7⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2013_40_rev

namespace act_2014_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", false⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩]
def doc : CompactAct := ⟨"act_2014_26_rev", 2014, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"38", "4", some 3⟩, ⟨"38", "7", some 6⟩, ⟨"38", "8", some 7⟩, ⟨"38", "10", some 9⟩, ⟨"38", "35", some 34⟩, ⟨"39", "17", some 16⟩, ⟨"39", "14", some 13⟩, ⟨"39", "10", some 9⟩, ⟨"39", "38", some 37⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2014_26_rev

namespace act_2015_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"8B", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"34A", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"77A", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"85A", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"91A", true⟩, ⟨"91B", true⟩, ⟨"91C", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩]
def sc_1 : Array CompactSec := #[⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩]
def doc : CompactAct := ⟨"act_2015_2_rev", 2015, 2, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"2", "186", some 194⟩, ⟨"2", "87", some 92⟩, ⟨"2", "6", some 6⟩, ⟨"2", "14", some 16⟩, ⟨"2", "49", some 52⟩, ⟨"2", "12", some 14⟩, ⟨"2", "19", some 21⟩, ⟨"5", "6", some 6⟩, ⟨"6", "5", some 5⟩, ⟨"8", "19", some 21⟩, ⟨"9", "15", some 17⟩, ⟨"10", "6", some 6⟩, ⟨"10", "11", some 13⟩, ⟨"11", "65", some 68⟩, ⟨"11", "66", some 69⟩, ⟨"12", "10", some 12⟩, ⟨"12", "13", some 15⟩, ⟨"13", "29", some 31⟩, ⟨"14", "10", some 12⟩, ⟨"14", "11", some 13⟩, ⟨"16", "10", some 12⟩, ⟨"19", "18", some 20⟩, ⟨"19", "27", some 29⟩, ⟨"19", "21", some 23⟩, ⟨"19", "23", some 25⟩, ⟨"19", "29", some 31⟩, ⟨"20", "18", some 20⟩, ⟨"21", "27", some 29⟩, ⟨"23", "22", some 24⟩, ⟨"23", "27", some 29⟩, ⟨"24", "22", some 24⟩, ⟨"30", "14", some 16⟩, ⟨"32", "33", some 35⟩, ⟨"36", "35", some 38⟩, ⟨"38", "27", some 29⟩, ⟨"39", "27", some 29⟩, ⟨"41", "27", some 29⟩, ⟨"46", "27", some 29⟩, ⟨"46", "47", some 50⟩, ⟨"51", "50", some 53⟩, ⟨"52", "49", some 52⟩, ⟨"57", "11", some 13⟩, ⟨"61", "60", some 63⟩, ⟨"66", "65", some 68⟩, ⟨"67", "65", some 68⟩, ⟨"68", "65", some 68⟩, ⟨"72", "70", some 73⟩, ⟨"74", "73", some 76⟩, ⟨"76", "75", some 78⟩, ⟨"77", "75", some 78⟩, ⟨"77A", "77", some 80⟩, ⟨"78", "79", some 83⟩, ⟨"79", "78", some 82⟩, ⟨"82", "81", some 85⟩, ⟨"83", "77", some 80⟩, ⟨"83", "88", some 93⟩, ⟨"83", "75", some 78⟩, ⟨"84", "85", some 89⟩, ⟨"84", "79", some 83⟩, ⟨"85A", "85", some 89⟩, ⟨"87", "149", some 157⟩, ⟨"87", "150", some 158⟩, ⟨"87", "23", some 25⟩, ⟨"91A", "88", some 93⟩, ⟨"91A", "132", some 140⟩, ⟨"91B", "91C", some 99⟩, ⟨"91C", "91B", some 98⟩, ⟨"91C", "132", some 140⟩, ⟨"91C", "88", some 93⟩, ⟨"92", "93", some 101⟩, ⟨"94", "93", some 101⟩, ⟨"95", "93", some 101⟩, ⟨"96", "93", some 101⟩, ⟨"98", "93", some 101⟩, ⟨"98", "97", some 105⟩, ⟨"99", "92", some 100⟩, ⟨"108", "173", some 181⟩, ⟨"110", "109", some 117⟩, ⟨"112", "111", some 119⟩, ⟨"113", "109", some 117⟩, ⟨"113", "111", some 119⟩, ⟨"121", "120", some 128⟩, ⟨"122", "176", some 184⟩, ⟨"125", "89", some 94⟩, ⟨"125", "123", some 131⟩, ⟨"134", "129", some 137⟩, ⟨"135", "138", some 146⟩, ⟨"137", "136", some 144⟩, ⟨"137", "129", some 137⟩, ⟨"140", "141", some 149⟩, ⟨"141", "140", some 148⟩, ⟨"142", "140", some 148⟩, ⟨"143", "141", some 149⟩, ⟨"144", "142", some 150⟩, ⟨"145", "146", some 154⟩, ⟨"145", "147", some 155⟩, ⟨"146", "11", some 13⟩, ⟨"146", "147", some 155⟩, ⟨"148", "147", some 155⟩, ⟨"148", "146", some 154⟩, ⟨"148", "166", some 174⟩, ⟨"149", "150", some 158⟩, ⟨"149", "151", some 159⟩, ⟨"149", "147", some 155⟩, ⟨"150", "149", some 157⟩, ⟨"151", "150", some 158⟩, ⟨"154", "173", some 181⟩, ⟨"155", "156", some 164⟩, ⟨"155", "161", some 169⟩, ⟨"156", "155", some 163⟩, ⟨"156", "13", some 15⟩, ⟨"156", "18", some 20⟩, ⟨"157", "156", some 164⟩, ⟨"157", "158", some 166⟩, ⟨"158", "157", some 165⟩, ⟨"159", "156", some 164⟩, ⟨"159", "13", some 15⟩, ⟨"159", "18", some 20⟩, ⟨"160", "157", some 165⟩, ⟨"160", "158", some 166⟩, ⟨"162", "161", some 169⟩, ⟨"163", "160", some 168⟩, ⟨"163", "162", some 170⟩, ⟨"164", "163", some 171⟩, ⟨"164", "167", some 175⟩, ⟨"165", "163", some 171⟩, ⟨"165", "156", some 164⟩, ⟨"167", "65", some 68⟩, ⟨"168", "169", some 177⟩, ⟨"168", "172", some 180⟩, ⟨"169", "168", some 176⟩, ⟨"170", "168", some 176⟩, ⟨"170", "65", some 68⟩, ⟨"172", "168", some 176⟩, ⟨"182", "14", some 16⟩, ⟨"182", "86", some 91⟩, ⟨"182", "27", some 29⟩, ⟨"182", "147", some 155⟩, ⟨"182", "173", some 181⟩, ⟨"182", "183", some 191⟩, ⟨"182", "189", some 197⟩, ⟨"183", "19", some 21⟩, ⟨"188", "19", some 21⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"86", "818", none⟩, ⟨"86", "819", none⟩, ⟨"86", "849", none⟩, ⟨"86", "828", none⟩, ⟨"86", "823", none⟩, ⟨"86", "894", none⟩, ⟨"87", "837", none⟩, ⟨"87", "839", none⟩, ⟨"87", "840", none⟩, ⟨"87", "841", none⟩, ⟨"87", "842", none⟩, ⟨"87", "286", none⟩, ⟨"87", "727", none⟩, ⟨"87", "733", none⟩, ⟨"87", "844", none⟩, ⟨"87", "846", none⟩, ⟨"87", "851", none⟩, ⟨"87", "863", none⟩, ⟨"87", "864", none⟩, ⟨"153", "431", none⟩, ⟨"153", "439", none⟩, ⟨"153", "220", none⟩, ⟨"153", "447", none⟩, ⟨"154", "559", none⟩, ⟨"154", "220", none⟩, ⟨"154", "567", none⟩, ⟨"154", "286", none⟩, ⟨"154", "609", none⟩, ⟨"154", "212", none⟩, ⟨"154", "595", none⟩, ⟨"154", "596", none⟩, ⟨"154", "627", none⟩, ⟨"154", "636", none⟩, ⟨"154", "656", none⟩, ⟨"154", "673", none⟩, ⟨"173", "755", none⟩, ⟨"173", "220", none⟩, ⟨"173", "759", none⟩, ⟨"173", "763", none⟩, ⟨"173", "785", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
def ar_1 : List CompactRef := [⟨"173", "286", none⟩, ⟨"180", "876", none⟩]
private theorem ar_ok_1 : ar_1.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true ∧ ar_1.all doc.refAbsent = true := ⟨ar_ok_0, ar_ok_1⟩
end act_2015_2_rev

namespace act_2015_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩]
def doc : CompactAct := ⟨"act_2015_16_rev", 2015, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "40", some 39⟩, ⟨"2", "10", some 9⟩, ⟨"2", "41", some 40⟩, ⟨"2", "12", some 11⟩, ⟨"2", "3", some 2⟩, ⟨"2", "9", some 8⟩, ⟨"2", "26", some 25⟩, ⟨"2", "38", some 37⟩, ⟨"7", "41", some 40⟩, ⟨"11", "20", some 19⟩, ⟨"30", "27", some 26⟩, ⟨"30", "44", some 43⟩, ⟨"39", "41", some 40⟩, ⟨"41", "39", some 38⟩, ⟨"41", "42", some 41⟩, ⟨"41", "5", some 4⟩, ⟨"41", "8", some 7⟩, ⟨"42", "41", some 40⟩, ⟨"43", "41", some 40⟩, ⟨"44", "41", some 40⟩, ⟨"45", "44", some 43⟩, ⟨"47", "41", some 40⟩, ⟨"47", "44", some 43⟩, ⟨"48", "41", some 40⟩, ⟨"48", "44", some 43⟩, ⟨"51", "43", some 42⟩, ⟨"53", "8", some 7⟩, ⟨"53", "44", some 43⟩, ⟨"53", "41", some 40⟩, ⟨"53A", "8", some 7⟩, ⟨"53A", "52", some 51⟩, ⟨"54", "55", some 55⟩, ⟨"56", "17", some 16⟩, ⟨"61", "57", some 57⟩, ⟨"61", "58", some 58⟩, ⟨"63", "64", some 64⟩, ⟨"65", "17", some 16⟩, ⟨"70", "66", some 66⟩, ⟨"70", "67", some 67⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"27", "4F", none⟩, ⟨"49", "285", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2015_16_rev

namespace act_2019_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩]
def doc : CompactAct := ⟨"act_2019_20_rev", 2019, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "1", some 0⟩, ⟨"6", "1", some 0⟩, ⟨"9", "2", some 1⟩, ⟨"10", "11", some 10⟩, ⟨"11", "10", some 9⟩, ⟨"12", "11", some 10⟩, ⟨"13", "15", some 14⟩, ⟨"13", "11", some 10⟩, ⟨"15", "13", some 12⟩, ⟨"17", "20", some 19⟩, ⟨"23", "20", some 19⟩, ⟨"23", "19", some 18⟩, ⟨"23", "24", some 23⟩, ⟨"23", "21", some 20⟩, ⟨"24", "23", some 22⟩, ⟨"24", "20", some 19⟩, ⟨"24", "19", some 18⟩, ⟨"24", "24", some 23⟩, ⟨"24", "21", some 20⟩, ⟨"25", "24", some 23⟩, ⟨"25", "30", some 29⟩, ⟨"26", "23", some 22⟩, ⟨"26", "20", some 19⟩, ⟨"27", "24", some 23⟩, ⟨"28", "24", some 23⟩, ⟨"28", "30", some 29⟩, ⟨"29", "23", some 22⟩, ⟨"29", "24", some 23⟩, ⟨"29", "30", some 29⟩, ⟨"29", "22", some 21⟩, ⟨"29", "28", some 27⟩, ⟨"30", "25", some 24⟩, ⟨"30", "24", some 23⟩, ⟨"30", "28", some 27⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2019_20_rev

namespace act_2022_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩]
def doc : CompactAct := ⟨"act_2022_14_rev", 2022, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "51", some 50⟩, ⟨"2", "19", some 18⟩, ⟨"2", "42", some 41⟩, ⟨"2", "32", some 31⟩, ⟨"2", "39", some 38⟩, ⟨"2", "61", some 60⟩, ⟨"2", "43", some 42⟩, ⟨"4", "1", some 0⟩, ⟨"6", "8", some 7⟩, ⟨"7", "6", some 5⟩, ⟨"7", "38", some 37⟩, ⟨"7", "19", some 18⟩, ⟨"7", "8", some 7⟩, ⟨"8", "6", some 5⟩, ⟨"8", "38", some 37⟩, ⟨"8", "18", some 17⟩, ⟨"9", "38", some 37⟩, ⟨"9", "19", some 18⟩, ⟨"9", "10", some 9⟩, ⟨"10", "9", some 8⟩, ⟨"10", "38", some 37⟩, ⟨"10", "18", some 17⟩, ⟨"12", "18", some 17⟩, ⟨"14", "18", some 17⟩, ⟨"15", "18", some 17⟩, ⟨"15", "16", some 15⟩, ⟨"16", "67", some 66⟩, ⟨"16", "19", some 18⟩, ⟨"17", "8", some 7⟩, ⟨"17", "7", some 6⟩, ⟨"17", "38", some 37⟩, ⟨"18", "8", some 7⟩, ⟨"19", "7", some 6⟩, ⟨"19", "17", some 16⟩, ⟨"19", "18", some 17⟩, ⟨"19", "9", some 8⟩, ⟨"19", "38", some 37⟩, ⟨"24", "67", some 66⟩, ⟨"24", "25", some 24⟩, ⟨"25", "21", some 20⟩, ⟨"31", "28", some 27⟩, ⟨"31", "27", some 26⟩, ⟨"32", "33", some 32⟩, ⟨"32", "36", some 35⟩, ⟨"34", "32", some 31⟩, ⟨"34", "33", some 32⟩, ⟨"34", "37", some 36⟩, ⟨"35", "32", some 31⟩, ⟨"36", "32", some 31⟩, ⟨"37", "32", some 31⟩, ⟨"38", "42", some 41⟩, ⟨"38", "39", some 38⟩, ⟨"39", "38", some 37⟩, ⟨"39", "40", some 39⟩, ⟨"40", "39", some 38⟩, ⟨"40", "38", some 37⟩, ⟨"41", "38", some 37⟩, ⟨"41", "39", some 38⟩, ⟨"42", "38", some 37⟩, ⟨"43", "2", some 1⟩, ⟨"44", "47", some 46⟩, ⟨"44", "48", some 47⟩, ⟨"44", "49", some 48⟩, ⟨"47", "48", some 47⟩, ⟨"48", "45", some 44⟩, ⟨"48", "47", some 46⟩, ⟨"50", "45", some 44⟩, ⟨"60", "68", some 67⟩, ⟨"62", "61", some 60⟩, ⟨"63", "38", some 37⟩, ⟨"66", "67", some 66⟩, ⟨"69", "38", some 37⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"25", "33A", none⟩, ⟨"31", "33A", none⟩, ⟨"32", "33A", none⟩, ⟨"34", "33A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2022_14_rev

end IeLaw.RevisedCorpus.Shard10
