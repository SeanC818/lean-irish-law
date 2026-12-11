import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard02 (Generated) — 30 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard02
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1927_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", false⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", false⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", true⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", false⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", false⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", false⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", false⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", false⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩]
def doc : CompactAct := ⟨"act_1927_27_rev", 1927, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"82", "4", some 3⟩, ⟨"83", "4", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1927_27_rev

namespace act_1945_3_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4B", true⟩, ⟨"4C", true⟩, ⟨"4D", true⟩, ⟨"4E", true⟩, ⟨"4F", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"7B", true⟩, ⟨"7C", true⟩, ⟨"7D", true⟩, ⟨"7E", true⟩, ⟨"7F", true⟩, ⟨"7G", true⟩, ⟨"7H", true⟩, ⟨"7I", true⟩, ⟨"7J", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", false⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩]
def doc : CompactAct := ⟨"act_1945_3_rev", 1945, 3, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3A", "7B", some 16⟩, ⟨"3A", "4C", some 7⟩, ⟨"3A", "4A", some 5⟩, ⟨"3A", "4E", some 9⟩, ⟨"4A", "7B", some 16⟩, ⟨"4A", "7E", some 19⟩, ⟨"4C", "7E", some 19⟩, ⟨"4C", "4B", some 6⟩, ⟨"4D", "4C", some 7⟩, ⟨"4E", "4F", some 10⟩, ⟨"4F", "4E", some 9⟩, ⟨"5A", "5", some 11⟩, ⟨"7", "5", some 11⟩, ⟨"7", "6", some 13⟩, ⟨"7A", "7", some 14⟩, ⟨"7A", "4B", some 6⟩, ⟨"7A", "4A", some 5⟩, ⟨"7A", "7C", some 17⟩, ⟨"7A", "7D", some 18⟩, ⟨"7A", "7B", some 16⟩, ⟨"7A", "7E", some 19⟩, ⟨"7B", "5", some 11⟩, ⟨"7C", "7B", some 16⟩, ⟨"7C", "5", some 11⟩, ⟨"7D", "7C", some 17⟩, ⟨"7E", "7B", some 16⟩, ⟨"7F", "7E", some 19⟩, ⟨"7F", "7C", some 17⟩, ⟨"7F", "7D", some 18⟩, ⟨"7G", "7E", some 19⟩, ⟨"7H", "7E", some 19⟩, ⟨"7I", "7E", some 19⟩, ⟨"7I", "7H", some 22⟩, ⟨"7J", "7E", some 19⟩, ⟨"7J", "4B", some 6⟩, ⟨"7J", "4A", some 5⟩, ⟨"7J", "7C", some 17⟩, ⟨"7J", "7D", some 18⟩, ⟨"7J", "7B", some 16⟩, ⟨"9", "12A", some 30⟩, ⟨"12A", "4B", some 6⟩, ⟨"12A", "9", some 26⟩, ⟨"12A", "12", some 29⟩, ⟨"12A", "7", some 14⟩, ⟨"12A", "4A", some 5⟩, ⟨"12A", "7D", some 18⟩, ⟨"12A", "7C", some 17⟩, ⟨"12A", "7B", some 16⟩, ⟨"12A", "7E", some 19⟩, ⟨"27", "20", some 39⟩, ⟨"36", "44", some 63⟩, ⟨"36", "45", some 64⟩, ⟨"55", "7", some 14⟩, ⟨"58", "14", some 33⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1945_3_rev

namespace act_1953_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", false⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", true⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", false⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", false⟩, ⟨"72", true⟩]
def doc : CompactAct := ⟨"act_1953_26_rev", 1953, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"68", "206", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1953_26_rev

namespace act_1977_7_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"11B", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩]
def doc : CompactAct := ⟨"act_1977_7_rev", 1977, 7, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "3", some 2⟩, ⟨"4", "6", some 5⟩, ⟨"4", "7", some 6⟩, ⟨"7", "6", some 5⟩, ⟨"8", "6", some 5⟩, ⟨"10", "9", some 8⟩, ⟨"11", "9", some 8⟩, ⟨"11", "10", some 9⟩, ⟨"11A", "9", some 8⟩, ⟨"11B", "11A", some 12⟩, ⟨"13", "12", some 14⟩, ⟨"14", "12", some 14⟩, ⟨"22", "11", some 11⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1977_7_rev

namespace act_1993_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"18B", true⟩, ⟨"18C", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩]
def doc : CompactAct := ⟨"act_1993_8_rev", 1993, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"10", "16", some 15⟩, ⟨"11", "5", some 4⟩, ⟨"11", "8", some 7⟩, ⟨"11", "9", some 8⟩, ⟨"12", "8", some 7⟩, ⟨"12", "9", some 8⟩, ⟨"13", "3", some 2⟩, ⟨"13", "10", some 9⟩, ⟨"15", "2", some 1⟩, ⟨"16", "20", some 22⟩, ⟨"16", "5", some 4⟩, ⟨"16", "3", some 2⟩, ⟨"19", "11", some 10⟩, ⟨"24", "5", some 4⟩, ⟨"24", "9", some 8⟩, ⟨"24", "20", some 22⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1993_8_rev

namespace act_1996_38_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩]
def doc : CompactAct := ⟨"act_1996_38_rev", 1996, 38, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"6", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_38_rev

namespace act_2000_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", false⟩, ⟨"7B", false⟩, ⟨"7C", false⟩, ⟨"7D", false⟩, ⟨"7E", false⟩, ⟨"7F", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"24A", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩]
def doc : CompactAct := ⟨"act_2000_1_rev", 2000, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6", some 5⟩, ⟨"2", "3", some 2⟩, ⟨"7", "8", some 13⟩, ⟨"9", "11", some 16⟩, ⟨"10", "9", some 14⟩, ⟨"11", "12", some 17⟩, ⟨"14", "29", some 37⟩, ⟨"16", "17", some 22⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "7A", some 7⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2000_1_rev

namespace act_2000_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩]
def doc : CompactAct := ⟨"act_2000_20_rev", 2000, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"8", "4", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"1", "2B", none⟩, ⟨"2", "29", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2000_20_rev

namespace act_2001_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"1B", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"12", true⟩, ⟨"13", true⟩]
def doc : CompactAct := ⟨"act_2001_11_rev", 2001, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "1A", some 1⟩, ⟨"1", "1B", some 2⟩, ⟨"2", "5", some 7⟩, ⟨"2", "6", some 8⟩, ⟨"2A", "2", some 3⟩, ⟨"3", "2", some 3⟩, ⟨"5", "2", some 3⟩, ⟨"6", "5", some 7⟩, ⟨"7", "6", some 8⟩, ⟨"7A", "2", some 3⟩, ⟨"7A", "6", some 8⟩, ⟨"8", "6", some 8⟩, ⟨"10", "6", some 8⟩, ⟨"11", "6", some 8⟩, ⟨"12", "6", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2001_11_rev

namespace act_2001_50_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", false⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"38A", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", false⟩, ⟨"42", true⟩, ⟨"42A", true⟩, ⟨"42B", true⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", false⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"54A", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩]
def doc : CompactAct := ⟨"act_2001_50_rev", 2001, 50, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "4", some 3⟩, ⟨"3", "65", some 68⟩, ⟨"4", "5", some 4⟩, ⟨"15", "6", some 5⟩, ⟨"15", "17", some 16⟩, ⟨"16", "31", some 30⟩, ⟨"24", "30", some 29⟩, ⟨"24", "31", some 30⟩, ⟨"32", "34", some 33⟩, ⟨"38", "33", some 32⟩, ⟨"38A", "33", some 32⟩, ⟨"39", "58", some 61⟩, ⟨"42B", "42", some 42⟩, ⟨"45", "42", some 42⟩, ⟨"46", "45", some 47⟩, ⟨"49", "48", some 50⟩, ⟨"50", "48", some 50⟩, ⟨"50", "25", some 24⟩, ⟨"50", "26", some 25⟩, ⟨"50", "29", some 28⟩, ⟨"52", "6", some 5⟩, ⟨"52", "11", some 10⟩, ⟨"54A", "12", some 11⟩, ⟨"55", "17", some 16⟩, ⟨"65", "2", some 1⟩, ⟨"65", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"15", "112", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2001_50_rev

namespace act_2002_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"33A", true⟩, ⟨"34", false⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", false⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", false⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩]
def doc : CompactAct := ⟨"act_2002_6_rev", 2002, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "8", some 8⟩, ⟨"2", "48", some 49⟩, ⟨"2", "51", some 52⟩, ⟨"2", "47", some 48⟩, ⟨"3", "1", some 0⟩, ⟨"5", "47", some 48⟩, ⟨"5", "33", some 33⟩, ⟨"33", "35", some 36⟩, ⟨"35", "44", some 45⟩, ⟨"35", "33A", some 34⟩, ⟨"44", "43", some 44⟩, ⟨"51", "50", some 51⟩, ⟨"56", "43", some 44⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "28", some 28⟩, ⟨"2", "9", some 9⟩, ⟨"2", "37", some 38⟩, ⟨"5", "20", some 20⟩, ⟨"5", "37", some 38⟩, ⟨"5", "13", some 13⟩, ⟨"43", "37", some 38⟩, ⟨"56", "22", some 22⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2002_6_rev

namespace act_2005_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", false⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"17A", true⟩, ⟨"17B", true⟩, ⟨"17C", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"30A", true⟩, ⟨"30B", true⟩, ⟨"30C", true⟩, ⟨"30D", true⟩, ⟨"30E", true⟩, ⟨"30F", true⟩, ⟨"30G", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"34A", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", false⟩, ⟨"38A", true⟩, ⟨"38B", true⟩, ⟨"38BA", true⟩, ⟨"38C", true⟩, ⟨"38D", true⟩, ⟨"38E", true⟩, ⟨"38F", true⟩, ⟨"38G", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"40A", false⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"46A", true⟩, ⟨"46B", true⟩, ⟨"46C", true⟩, ⟨"46D", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"61A", true⟩, ⟨"61B", true⟩, ⟨"61C", true⟩, ⟨"61D", true⟩, ⟨"61E", true⟩, ⟨"61F", true⟩, ⟨"61G", true⟩, ⟨"61H", true⟩, ⟨"61I", true⟩, ⟨"61J", true⟩, ⟨"62", true⟩, ⟨"62A", true⟩, ⟨"62B", true⟩, ⟨"62C", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"65A", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"68A", true⟩, ⟨"68B", true⟩, ⟨"68C", true⟩, ⟨"68D", true⟩, ⟨"68E", true⟩, ⟨"68F", true⟩, ⟨"68G", true⟩, ⟨"68H", true⟩, ⟨"68I", true⟩, ⟨"68J", true⟩, ⟨"68K", true⟩, ⟨"68KA", true⟩, ⟨"68KB", true⟩, ⟨"68KC", true⟩, ⟨"68KD", true⟩, ⟨"68KE", true⟩, ⟨"68KF", true⟩, ⟨"68KG", true⟩, ⟨"68KH", true⟩, ⟨"68KI", true⟩, ⟨"68KJ", true⟩, ⟨"68L", true⟩, ⟨"68M", true⟩, ⟨"68N", true⟩, ⟨"68O", true⟩, ⟨"68P", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"77A", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", false⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"108A", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩]
def sc_1 : Array CompactSec := #[⟨"113A", true⟩, ⟨"113B", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"123A", true⟩, ⟨"124", false⟩, ⟨"124A", true⟩, ⟨"124B", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"141A", true⟩, ⟨"141B", true⟩, ⟨"141C", true⟩, ⟨"142", true⟩, ⟨"142A", true⟩, ⟨"142B", false⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"148A", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", false⟩, ⟨"155", false⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"161A", true⟩, ⟨"161B", true⟩, ⟨"161C", true⟩, ⟨"161D", true⟩, ⟨"161E", true⟩, ⟨"161F", false⟩, ⟨"161G", false⟩, ⟨"161H", false⟩, ⟨"161I", false⟩, ⟨"161J", false⟩, ⟨"161K", false⟩, ⟨"161L", false⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", false⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"167A", false⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"172A", false⟩, ⟨"173", true⟩, ⟨"173A", true⟩, ⟨"173B", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"178A", true⟩, ⟨"178B", true⟩, ⟨"178C", true⟩, ⟨"178D", true⟩, ⟨"178E", true⟩, ⟨"178F", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", false⟩, ⟨"184", false⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"186A", true⟩, ⟨"186B", true⟩, ⟨"186C", true⟩, ⟨"186D", true⟩, ⟨"186E", true⟩, ⟨"186F", true⟩, ⟨"186G", true⟩, ⟨"186H", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", false⟩, ⟨"195", true⟩, ⟨"195A", true⟩, ⟨"195B", true⟩, ⟨"195C", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"198A", true⟩, ⟨"198B", true⟩, ⟨"198C", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", false⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", false⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", true⟩, ⟨"211", true⟩, ⟨"212", true⟩, ⟨"213", true⟩, ⟨"214", true⟩, ⟨"215", true⟩, ⟨"216", true⟩, ⟨"217", true⟩, ⟨"218", true⟩, ⟨"219", true⟩, ⟨"220", true⟩, ⟨"220A", true⟩, ⟨"221", true⟩, ⟨"221A", true⟩, ⟨"221B", true⟩, ⟨"222", true⟩, ⟨"223", true⟩, ⟨"223A", false⟩, ⟨"223B", false⟩, ⟨"224", true⟩, ⟨"225", true⟩, ⟨"226", true⟩, ⟨"227", true⟩, ⟨"228", true⟩, ⟨"229", true⟩, ⟨"230", true⟩, ⟨"230A", false⟩, ⟨"231", true⟩, ⟨"232", true⟩, ⟨"233", true⟩, ⟨"234", true⟩, ⟨"235", true⟩, ⟨"236", true⟩, ⟨"237", true⟩, ⟨"238", true⟩, ⟨"238A", true⟩, ⟨"238B", true⟩]
def sc_2 : Array CompactSec := #[⟨"238C", true⟩, ⟨"238D", true⟩, ⟨"238E", true⟩, ⟨"238F", false⟩, ⟨"239", true⟩, ⟨"239A", true⟩, ⟨"240", true⟩, ⟨"241", true⟩, ⟨"242", true⟩, ⟨"243", true⟩, ⟨"244", true⟩, ⟨"244A", true⟩, ⟨"245", true⟩, ⟨"246", true⟩, ⟨"247", true⟩, ⟨"247A", true⟩, ⟨"247B", true⟩, ⟨"247C", true⟩, ⟨"247D", true⟩, ⟨"248", true⟩, ⟨"249", true⟩, ⟨"250", true⟩, ⟨"250A", true⟩, ⟨"250B", true⟩, ⟨"250C", true⟩, ⟨"251", true⟩, ⟨"252", true⟩, ⟨"253", true⟩, ⟨"254", true⟩, ⟨"255", true⟩, ⟨"256", true⟩, ⟨"257", true⟩, ⟨"258", true⟩, ⟨"259", true⟩, ⟨"260", true⟩, ⟨"261", true⟩, ⟨"261A", true⟩, ⟨"262", true⟩, ⟨"262A", true⟩, ⟨"263", true⟩, ⟨"263A", true⟩, ⟨"263B", true⟩, ⟨"264", true⟩, ⟨"265", true⟩, ⟨"266", true⟩, ⟨"267", true⟩, ⟨"268", true⟩, ⟨"269", true⟩, ⟨"270", true⟩, ⟨"271", true⟩, ⟨"272", true⟩, ⟨"273", true⟩, ⟨"274", true⟩, ⟨"274A", true⟩, ⟨"275", true⟩, ⟨"276", true⟩, ⟨"277", true⟩, ⟨"278", true⟩, ⟨"279", true⟩, ⟨"280", true⟩, ⟨"281", true⟩, ⟨"282", true⟩, ⟨"283", true⟩, ⟨"284", true⟩, ⟨"285", true⟩, ⟨"286", true⟩, ⟨"287", true⟩, ⟨"288", true⟩, ⟨"289", true⟩, ⟨"289A", true⟩, ⟨"290", true⟩, ⟨"290A", true⟩, ⟨"290B", true⟩, ⟨"291", true⟩, ⟨"292", true⟩, ⟨"293", true⟩, ⟨"294", true⟩, ⟨"295", true⟩, ⟨"296", true⟩, ⟨"296A", false⟩, ⟨"297", true⟩, ⟨"298", true⟩, ⟨"298A", true⟩, ⟨"299", true⟩, ⟨"300", true⟩, ⟨"300A", true⟩, ⟨"301", true⟩, ⟨"302", true⟩, ⟨"303", true⟩, ⟨"304", true⟩, ⟨"305", true⟩, ⟨"306", true⟩, ⟨"307", true⟩, ⟨"308", true⟩, ⟨"309", true⟩, ⟨"310", true⟩, ⟨"311", true⟩, ⟨"312", false⟩, ⟨"313", true⟩, ⟨"314", true⟩, ⟨"315", true⟩, ⟨"316", true⟩, ⟨"317", true⟩, ⟨"318", true⟩, ⟨"319", true⟩, ⟨"320", true⟩, ⟨"321", true⟩, ⟨"322", false⟩, ⟨"323", true⟩, ⟨"324", true⟩, ⟨"325", true⟩, ⟨"326", true⟩, ⟨"327", true⟩, ⟨"327A", true⟩, ⟨"328", true⟩, ⟨"329", true⟩, ⟨"330", true⟩, ⟨"331", true⟩, ⟨"332", true⟩, ⟨"333", true⟩, ⟨"333A", true⟩, ⟨"334", true⟩, ⟨"335", true⟩, ⟨"336", true⟩, ⟨"337", true⟩, ⟨"338", true⟩, ⟨"339", true⟩, ⟨"340", true⟩, ⟨"341", true⟩, ⟨"342", true⟩, ⟨"342A", true⟩, ⟨"343", true⟩, ⟨"343A", true⟩, ⟨"343B", true⟩, ⟨"343C", true⟩, ⟨"343D", true⟩, ⟨"343E", true⟩, ⟨"343F", true⟩, ⟨"343FA", true⟩, ⟨"343G", true⟩, ⟨"343H", true⟩, ⟨"343I", true⟩, ⟨"343J", true⟩, ⟨"343K", true⟩, ⟨"343L", true⟩, ⟨"343M", true⟩, ⟨"343N", true⟩, ⟨"343O", true⟩, ⟨"343P", true⟩, ⟨"343PA", true⟩, ⟨"343PB", true⟩, ⟨"343Q", true⟩, ⟨"343R", true⟩, ⟨"343S", true⟩, ⟨"343T", true⟩, ⟨"343U", true⟩, ⟨"343V", true⟩, ⟨"343W", true⟩, ⟨"343X", true⟩, ⟨"344", false⟩, ⟨"345", false⟩, ⟨"346", false⟩, ⟨"347", false⟩, ⟨"348", false⟩, ⟨"349", false⟩, ⟨"350", false⟩, ⟨"351", false⟩, ⟨"352", false⟩, ⟨"353", false⟩, ⟨"354", false⟩, ⟨"355", false⟩, ⟨"356", false⟩, ⟨"357", false⟩, ⟨"358", false⟩, ⟨"359", true⟩, ⟨"359A", true⟩, ⟨"359B", true⟩, ⟨"360", true⟩, ⟨"361", true⟩, ⟨"362", true⟩]
def sc_3 : Array CompactSec := #[⟨"363", true⟩, ⟨"364", true⟩]
def doc : CompactAct := ⟨"act_2005_26_rev", 2005, 26, 180, #[sc_0, sc_1, sc_2, sc_3]⟩
def vr_0 : List CompactRef := [⟨"2", "108", some 173⟩, ⟨"2", "304", some 449⟩, ⟨"2", "248", some 379⟩, ⟨"2", "8", some 7⟩, ⟨"2", "3", some 2⟩, ⟨"2", "68L", some 128⟩, ⟨"2", "33", some 43⟩, ⟨"2", "40", some 59⟩, ⟨"2", "62", some 96⟩, ⟨"2", "148A", some 225⟩, ⟨"2", "141", some 212⟩, ⟨"2", "299", some 443⟩, ⟨"2", "12", some 12⟩, ⟨"2", "6", some 5⟩, ⟨"2", "246", some 373⟩, ⟨"2", "71", some 135⟩, ⟨"2", "108A", some 174⟩, ⟨"2", "70", some 134⟩, ⟨"2", "289A", some 429⟩, ⟨"2", "123A", some 192⟩, ⟨"2", "13", some 13⟩, ⟨"2", "20", some 23⟩, ⟨"2", "9", some 9⟩, ⟨"2", "250", some 381⟩, ⟨"2", "25", some 28⟩, ⟨"2", "24", some 27⟩, ⟨"2", "186A", some 286⟩, ⟨"2", "68", some 106⟩, ⟨"2", "142", some 216⟩, ⟨"2", "65", some 102⟩, ⟨"2", "68E", some 111⟩, ⟨"2", "134", some 205⟩, ⟨"2", "43", some 63⟩, ⟨"2", "56", some 80⟩, ⟨"2", "66", some 104⟩, ⟨"2", "76", some 140⟩, ⟨"2", "148", some 224⟩, ⟨"2", "68G", some 113⟩, ⟨"2", "39", some 58⟩, ⟨"2", "139", some 210⟩, ⟨"3", "220", some 333⟩, ⟨"3", "2", some 1⟩, ⟨"4", "13", some 13⟩, ⟨"4", "12", some 12⟩, ⟨"5", "289A", some 429⟩, ⟨"6", "8", some 7⟩, ⟨"7", "6", some 5⟩, ⟨"7", "39", some 58⟩, ⟨"7", "178", some 271⟩, ⟨"7", "202", some 315⟩, ⟨"9", "11", some 11⟩, ⟨"13", "14", some 14⟩, ⟨"13", "13", some 13⟩, ⟨"13", "39", some 58⟩, ⟨"14", "71", some 135⟩, ⟨"17", "13", some 13⟩, ⟨"17", "272", some 410⟩, ⟨"17A", "17B", some 19⟩, ⟨"17C", "17A", some 18⟩, ⟨"17C", "17B", some 19⟩, ⟨"18", "285", some 424⟩, ⟨"21", "38BA", some 52⟩, ⟨"21", "22", some 25⟩, ⟨"21", "26", some 29⟩, ⟨"21", "64", some 101⟩, ⟨"21", "39", some 58⟩, ⟨"22", "13", some 13⟩, ⟨"22", "21", some 24⟩, ⟨"23", "21", some 24⟩, ⟨"24", "25", some 28⟩, ⟨"25", "24", some 27⟩, ⟨"26", "38BA", some 52⟩, ⟨"26", "24", some 27⟩, ⟨"26", "25", some 28⟩, ⟨"29", "38BA", some 52⟩, ⟨"29", "30", some 33⟩, ⟨"30C", "30B", some 35⟩, ⟨"30F", "38BA", some 52⟩, ⟨"30F", "30E", some 38⟩, ⟨"33", "108", some 173⟩, ⟨"34A", "13", some 13⟩, ⟨"35", "25", some 28⟩, ⟨"35", "24", some 27⟩, ⟨"35", "26", some 29⟩, ⟨"35", "109", some 175⟩, ⟨"35", "115", some 183⟩, ⟨"35", "108", some 173⟩, ⟨"35", "20", some 23⟩, ⟨"38A", "300", some 444⟩, ⟨"38A", "7", some 6⟩, ⟨"38B", "34", some 44⟩, ⟨"38B", "32", some 42⟩, ⟨"38BA", "21", some 24⟩, ⟨"38BA", "26", some 29⟩, ⟨"38BA", "29", some 32⟩, ⟨"38BA", "30F", some 39⟩, ⟨"38C", "202", some 315⟩, ⟨"38C", "38E", some 55⟩, ⟨"38D", "38C", some 53⟩, ⟨"38D", "13", some 13⟩, ⟨"38E", "38C", some 53⟩, ⟨"38E", "13", some 13⟩, ⟨"38F", "261", some 395⟩, ⟨"38F", "38C", some 53⟩, ⟨"38G", "13", some 13⟩, ⟨"39", "138", some 209⟩, ⟨"40", "41", some 61⟩, ⟨"40", "47", some 71⟩, ⟨"41", "40", some 59⟩, ⟨"41", "142", some 216⟩, ⟨"44", "41", some 61⟩, ⟨"44", "46", some 66⟩, ⟨"45", "44", some 64⟩, ⟨"45", "41", some 61⟩, ⟨"46A", "46C", some 69⟩, ⟨"46A", "46B", some 68⟩, ⟨"46B", "46A", some 67⟩, ⟨"46B", "46C", some 69⟩, ⟨"46C", "46A", some 67⟩, ⟨"46D", "46C", some 69⟩, ⟨"47", "48", some 72⟩, ⟨"47", "52", some 76⟩, ⟨"52", "51", some 75⟩, ⟨"52", "53", some 77⟩, ⟨"54", "47", some 71⟩, ⟨"58", "59", some 83⟩, ⟨"61A", "51", some 75⟩, ⟨"61A", "61B", some 87⟩, ⟨"61B", "61A", some 86⟩, ⟨"61B", "61C", some 88⟩, ⟨"61B", "58", some 82⟩, ⟨"61G", "61H", some 93⟩, ⟨"61G", "61F", some 91⟩, ⟨"61G", "7", some 6⟩, ⟨"62", "64", some 101⟩, ⟨"62", "68KC", some 120⟩, ⟨"62A", "65", some 102⟩, ⟨"62A", "65A", some 103⟩, ⟨"62B", "62A", some 97⟩, ⟨"62B", "65", some 102⟩, ⟨"62B", "65A", some 103⟩, ⟨"62C", "62A", some 97⟩, ⟨"64", "62", some 96⟩, ⟨"65", "62A", some 97⟩, ⟨"65", "62B", some 98⟩, ⟨"65A", "64", some 101⟩, ⟨"65A", "62A", some 97⟩, ⟨"65A", "62B", some 98⟩, ⟨"66", "65A", some 103⟩, ⟨"67", "64", some 101⟩, ⟨"67", "141", some 212⟩, ⟨"67", "68", some 106⟩, ⟨"68A", "148", some 224⟩, ⟨"68C", "68D", some 110⟩, ⟨"68C", "68K", some 117⟩, ⟨"68E", "68I", some 115⟩, ⟨"68E", "68J", some 116⟩, ⟨"68F", "68D", some 110⟩, ⟨"68F", "68I", some 115⟩, ⟨"68F", "68J", some 116⟩, ⟨"68G", "68F", some 112⟩, ⟨"68H", "141", some 212⟩, ⟨"68H", "68I", some 115⟩, ⟨"68H", "68E", some 111⟩, ⟨"68I", "68E", some 111⟩, ⟨"68I", "68F", some 112⟩, ⟨"68J", "68I", some 115⟩, ⟨"68J", "68E", some 111⟩, ⟨"68J", "68F", some 112⟩, ⟨"68K", "148", some 224⟩, ⟨"68KA", "68KB", some 119⟩, ⟨"68KA", "68KC", some 120⟩, ⟨"68KB", "68KD", some 121⟩, ⟨"68KB", "68KC", some 120⟩, ⟨"68KC", "68KB", some 119⟩, ⟨"68KE", "68KG", some 124⟩, ⟨"68KE", "68KH", some 125⟩, ⟨"68KF", "141", some 212⟩, ⟨"68KF", "68KD", some 121⟩, ⟨"68KF", "68KI", some 126⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"68KG", "68KE", some 122⟩, ⟨"68KH", "68KG", some 124⟩, ⟨"68KH", "68KE", some 122⟩, ⟨"68KJ", "148", some 224⟩, ⟨"68L", "68P", some 132⟩, ⟨"68L", "38C", some 53⟩, ⟨"68L", "68M", some 129⟩, ⟨"68L", "202", some 315⟩, ⟨"68M", "68L", some 128⟩, ⟨"68P", "68L", some 128⟩, ⟨"69", "75", some 139⟩, ⟨"69", "93", some 158⟩, ⟨"69", "90", some 155⟩, ⟨"69", "77", some 141⟩, ⟨"73", "87", some 152⟩, ⟨"77A", "77", some 141⟩, ⟨"81", "123", some 191⟩, ⟨"83", "133", some 204⟩, ⟨"86", "138", some 209⟩, ⟨"88", "86", some 151⟩, ⟨"89", "86", some 151⟩, ⟨"91", "77", some 141⟩, ⟨"95", "87", some 152⟩, ⟨"96", "86", some 151⟩, ⟨"97", "87", some 152⟩, ⟨"100", "101", some 166⟩, ⟨"108", "109", some 175⟩, ⟨"108", "219", some 332⟩, ⟨"108", "100", some 165⟩, ⟨"108", "186F", some 291⟩, ⟨"108", "179", some 278⟩, ⟨"108", "12", some 12⟩, ⟨"108", "20", some 23⟩, ⟨"108", "108A", some 174⟩, ⟨"108", "287", some 426⟩, ⟨"108A", "219", some 332⟩, ⟨"108A", "100", some 165⟩, ⟨"108A", "186C", some 288⟩, ⟨"108A", "224", some 342⟩, ⟨"109", "108", some 173⟩, ⟨"109", "112", some 178⟩, ⟨"109", "12", some 12⟩, ⟨"109", "109", some 175⟩, ⟨"110", "109", some 175⟩, ⟨"110", "21", some 24⟩, ⟨"113A", "111", some 177⟩, ⟨"113A", "287", some 426⟩, ⟨"113A", "108", some 173⟩, ⟨"114", "115", some 183⟩, ⟨"114", "12", some 12⟩, ⟨"114", "20", some 23⟩, ⟨"114", "287", some 426⟩, ⟨"115", "114", some 182⟩, ⟨"115", "117", some 185⟩, ⟨"118", "119", some 187⟩, ⟨"123", "125", some 196⟩, ⟨"123", "81", some 146⟩, ⟨"123A", "81", some 146⟩, ⟨"124A", "125", some 196⟩, ⟨"124A", "112", some 178⟩, ⟨"124B", "124A", some 194⟩, ⟨"125", "123", some 191⟩, ⟨"125", "127", some 198⟩, ⟨"125", "12", some 12⟩, ⟨"128", "125", some 196⟩, ⟨"128", "21", some 24⟩, ⟨"130", "131", some 202⟩, ⟨"134", "133", some 204⟩, ⟨"134", "135", some 206⟩, ⟨"134", "134", some 205⟩, ⟨"134", "3", some 2⟩, ⟨"135", "25", some 28⟩, ⟨"137", "81", some 146⟩, ⟨"137", "287", some 426⟩, ⟨"137", "123", some 191⟩, ⟨"140", "141", some 212⟩, ⟨"141", "2", some 1⟩, ⟨"141", "297", some 440⟩, ⟨"141", "67", some 105⟩, ⟨"141", "68KF", some 123⟩, ⟨"141", "64", some 101⟩, ⟨"141A", "142", some 216⟩, ⟨"141A", "142A", some 217⟩, ⟨"141B", "141A", some 213⟩, ⟨"141B", "142", some 216⟩, ⟨"141B", "142A", some 217⟩, ⟨"141C", "141A", some 213⟩, ⟨"142", "141", some 212⟩, ⟨"142", "172", some 262⟩, ⟨"142", "162", some 251⟩, ⟨"142", "179", some 278⟩, ⟨"142", "141A", some 213⟩, ⟨"142", "141B", some 214⟩, ⟨"142", "142A", some 217⟩, ⟨"142A", "142", some 216⟩, ⟨"142A", "11", some 11⟩, ⟨"142A", "141A", some 213⟩, ⟨"142A", "141B", some 214⟩, ⟨"142A", "144", some 220⟩, ⟨"142A", "198", some 308⟩, ⟨"145", "144", some 220⟩, ⟨"146", "141", some 212⟩, ⟨"146", "142", some 216⟩, ⟨"148A", "172", some 262⟩, ⟨"149", "141", some 212⟩, ⟨"149", "172", some 262⟩, ⟨"149", "179", some 278⟩, ⟨"149", "3", some 2⟩, ⟨"149", "2", some 1⟩, ⟨"149", "297", some 440⟩, ⟨"150", "144", some 220⟩, ⟨"150", "149", some 226⟩, ⟨"151", "149", some 226⟩, ⟨"151", "150", some 227⟩, ⟨"153", "156", some 233⟩, ⟨"156", "159", some 236⟩, ⟨"157", "159", some 236⟩, ⟨"157", "156", some 233⟩, ⟨"158", "159", some 236⟩, ⟨"159", "178", some 271⟩, ⟨"159", "164", some 253⟩, ⟨"159", "174", some 267⟩, ⟨"159", "211", some 324⟩, ⟨"160", "112", some 178⟩, ⟨"161A", "161B", some 240⟩, ⟨"161C", "161B", some 240⟩, ⟨"161E", "112", some 178⟩, ⟨"162", "123", some 191⟩, ⟨"167", "247", some 374⟩, ⟨"168", "127", some 198⟩, ⟨"172", "177", some 270⟩, ⟨"172", "186A", some 286⟩, ⟨"173", "173A", some 265⟩, ⟨"173", "178A", some 272⟩, ⟨"173A", "178C", some 274⟩, ⟨"173B", "178C", some 274⟩, ⟨"175", "173", some 264⟩, ⟨"178", "178A", some 272⟩, ⟨"178", "19", some 22⟩, ⟨"178", "249", some 380⟩, ⟨"178A", "178", some 271⟩, ⟨"178C", "186A", some 286⟩, ⟨"178D", "173", some 264⟩, ⟨"178D", "178B", some 273⟩, ⟨"178D", "178C", some 274⟩, ⟨"178E", "178B", some 273⟩, ⟨"178E", "178C", some 274⟩, ⟨"182", "186A", some 286⟩, ⟨"185", "186A", some 286⟩, ⟨"186", "181", some 280⟩, ⟨"186A", "181", some 280⟩, ⟨"186A", "197", some 307⟩, ⟨"186B", "186C", some 288⟩, ⟨"186B", "186D", some 289⟩, ⟨"186C", "219", some 332⟩, ⟨"186D", "219", some 332⟩, ⟨"186F", "186E", some 290⟩, ⟨"187", "244", some 370⟩, ⟨"187", "2", some 1⟩, ⟨"188", "148", some 224⟩, ⟨"190", "148", some 224⟩, ⟨"195", "141", some 212⟩, ⟨"195A", "197", some 307⟩, ⟨"195B", "195A", some 303⟩, ⟨"195B", "197", some 307⟩, ⟨"195C", "195A", some 303⟩, ⟨"196", "341", some 488⟩, ⟨"196", "198", some 308⟩, ⟨"196", "197", some 307⟩, ⟨"197", "198", some 308⟩, ⟨"197", "11", some 11⟩, ⟨"197", "195A", some 303⟩, ⟨"197", "195B", some 304⟩, ⟨"198", "196", some 306⟩, ⟨"198", "142A", some 217⟩, ⟨"198", "197", some 307⟩, ⟨"198", "198A", some 309⟩, ⟨"198", "191", some 298⟩, ⟨"198", "8", some 7⟩, ⟨"198A", "198", some 308⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def vr_2 : List CompactRef := [⟨"198B", "198", some 308⟩, ⟨"198C", "198", some 308⟩, ⟨"202", "190", some 297⟩, ⟨"210", "2", some 1⟩, ⟨"210", "297", some 440⟩, ⟨"211", "210", some 323⟩, ⟨"214", "2", some 1⟩, ⟨"214", "297", some 440⟩, ⟨"216", "214", some 327⟩, ⟨"216", "215", some 328⟩, ⟨"218", "148", some 224⟩, ⟨"219", "31", some 41⟩, ⟨"220", "219", some 332⟩, ⟨"221", "219", some 332⟩, ⟨"221", "221A", some 336⟩, ⟨"221A", "221", some 335⟩, ⟨"221A", "43", some 63⟩, ⟨"221B", "221", some 335⟩, ⟨"224", "186A", some 286⟩, ⟨"227", "2", some 1⟩, ⟨"227", "228", some 346⟩, ⟨"227", "232", some 351⟩, ⟨"227", "59", some 83⟩, ⟨"227", "13", some 13⟩, ⟨"227", "14", some 14⟩, ⟨"229", "228", some 346⟩, ⟨"232", "228", some 346⟩, ⟨"232", "229", some 347⟩, ⟨"234", "62", some 96⟩, ⟨"234", "141", some 212⟩, ⟨"234", "66", some 104⟩, ⟨"238A", "148A", some 225⟩, ⟨"238B", "172", some 262⟩, ⟨"238B", "178B", some 273⟩, ⟨"238B", "148A", some 225⟩, ⟨"238B", "39", some 58⟩, ⟨"238B", "75", some 139⟩, ⟨"238B", "84", some 149⟩, ⟨"238B", "139", some 210⟩, ⟨"238B", "168", some 258⟩, ⟨"238B", "198", some 308⟩, ⟨"238B", "200", some 313⟩, ⟨"238B", "141", some 212⟩, ⟨"238C", "238B", some 359⟩, ⟨"238D", "238B", some 359⟩, ⟨"238D", "39", some 58⟩, ⟨"238D", "139", some 210⟩, ⟨"238E", "238A", some 358⟩, ⟨"239", "81", some 146⟩, ⟨"239", "77", some 141⟩, ⟨"239A", "81", some 146⟩, ⟨"239A", "77", some 141⟩, ⟨"240", "39", some 58⟩, ⟨"240", "86", some 151⟩, ⟨"240", "139", some 210⟩, ⟨"241", "75", some 139⟩, ⟨"241", "77", some 141⟩, ⟨"241", "81", some 146⟩, ⟨"241", "220", some 333⟩, ⟨"242", "264", some 402⟩, ⟨"242", "244", some 370⟩, ⟨"243", "241", some 367⟩, ⟨"244", "43", some 63⟩, ⟨"244", "127", some 198⟩, ⟨"246", "3", some 2⟩, ⟨"247", "39", some 58⟩, ⟨"247", "139", some 210⟩, ⟨"247", "186A", some 286⟩, ⟨"247", "83", some 148⟩, ⟨"247", "77", some 141⟩, ⟨"247", "76", some 140⟩, ⟨"247", "78", some 143⟩, ⟨"247A", "39", some 58⟩, ⟨"247A", "139", some 210⟩, ⟨"247B", "39", some 58⟩, ⟨"247B", "75", some 139⟩, ⟨"247B", "77", some 141⟩, ⟨"247B", "139", some 210⟩, ⟨"247B", "198", some 308⟩, ⟨"247B", "200", some 313⟩, ⟨"247D", "139", some 210⟩, ⟨"247D", "201", some 314⟩, ⟨"248", "81", some 146⟩, ⟨"248", "99", some 164⟩, ⟨"248", "179", some 278⟩, ⟨"248", "230", some 348⟩, ⟨"248", "238C", some 360⟩, ⟨"249", "114", some 182⟩, ⟨"250", "262", some 397⟩, ⟨"250", "198", some 308⟩, ⟨"250", "198C", some 311⟩, ⟨"250", "121", some 189⟩, ⟨"250", "13", some 13⟩, ⟨"250", "287", some 426⟩, ⟨"250", "17", some 17⟩, ⟨"250A", "250B", some 383⟩, ⟨"250B", "250A", some 382⟩, ⟨"250C", "262A", some 398⟩, ⟨"250C", "250A", some 382⟩, ⟨"251", "257", some 391⟩, ⟨"252", "13", some 13⟩, ⟨"252", "257", some 391⟩, ⟨"258", "17", some 17⟩, ⟨"258", "253", some 387⟩, ⟨"258", "254", some 388⟩, ⟨"259", "17", some 17⟩, ⟨"261", "287", some 426⟩, ⟨"262", "264", some 402⟩, ⟨"262", "244", some 370⟩, ⟨"262", "260", some 394⟩, ⟨"262A", "262", some 397⟩, ⟨"263A", "263", some 399⟩, ⟨"263A", "244", some 370⟩, ⟨"263B", "262", some 397⟩, ⟨"263B", "263", some 399⟩, ⟨"264", "263", some 399⟩, ⟨"265", "2", some 1⟩, ⟨"266", "6", some 5⟩, ⟨"269", "23", some 26⟩, ⟨"270", "266", some 404⟩, ⟨"271", "266", some 404⟩, ⟨"272", "17", some 17⟩, ⟨"274A", "62", some 96⟩, ⟨"274A", "251", some 385⟩, ⟨"290", "290B", some 432⟩, ⟨"290", "23", some 26⟩, ⟨"290A", "290B", some 432⟩, ⟨"290A", "23", some 26⟩, ⟨"290B", "290A", some 431⟩, ⟨"290B", "290", some 430⟩, ⟨"300", "311", some 456⟩, ⟨"300", "198", some 308⟩, ⟨"300", "248", some 379⟩, ⟨"300", "113A", some 180⟩, ⟨"300A", "300", some 444⟩, ⟨"300A", "301", some 446⟩, ⟨"300A", "40", some 59⟩, ⟨"300A", "74", some 138⟩, ⟨"300A", "118", some 186⟩, ⟨"300A", "46A", some 67⟩, ⟨"300A", "51", some 75⟩, ⟨"300A", "72", some 136⟩, ⟨"300A", "75", some 139⟩, ⟨"300A", "77", some 141⟩, ⟨"300A", "78", some 143⟩, ⟨"300A", "80", some 145⟩, ⟨"300A", "85", some 150⟩, ⟨"300A", "87", some 152⟩, ⟨"300A", "69", some 133⟩, ⟨"300A", "90", some 155⟩, ⟨"300A", "161A", some 239⟩, ⟨"300A", "210", some 323⟩, ⟨"301", "240", some 366⟩, ⟨"301", "303", some 448⟩, ⟨"301", "311", some 456⟩, ⟨"306", "320", some 465⟩, ⟨"311", "196", some 306⟩, ⟨"311", "300", some 444⟩, ⟨"311", "343R", some 512⟩, ⟨"315", "309", some 454⟩, ⟨"316", "309", some 454⟩, ⟨"317", "240", some 366⟩, ⟨"323", "200", some 313⟩, ⟨"324", "311", some 456⟩, ⟨"326", "311", some 456⟩, ⟨"331", "68", some 106⟩, ⟨"331", "147", some 223⟩, ⟨"331", "68KI", some 126⟩, ⟨"332", "68", some 106⟩, ⟨"332", "68KI", some 126⟩, ⟨"332", "147", some 223⟩, ⟨"333A", "112", some 178⟩, ⟨"333A", "157", some 234⟩, ⟨"335", "302", some 447⟩, ⟨"335", "301", some 446⟩, ⟨"336", "302", some 447⟩, ⟨"339", "341", some 488⟩, ⟨"340", "336", some 483⟩, ⟨"341", "17", some 17⟩, ⟨"341", "23", some 26⟩]
private theorem vr_ok_2 : doc.allRefsValid vr_2 = true := by decide
def vr_3 : List CompactRef := [⟨"341", "30G", some 40⟩, ⟨"341", "336", some 483⟩, ⟨"341", "272", some 410⟩, ⟨"341", "13", some 13⟩, ⟨"341", "21", some 24⟩, ⟨"341", "335", some 482⟩, ⟨"341", "196", some 306⟩, ⟨"341", "34A", some 45⟩, ⟨"341", "34", some 44⟩, ⟨"342", "342A", some 490⟩, ⟨"342", "39", some 58⟩, ⟨"342", "139", some 210⟩, ⟨"342A", "342", some 489⟩, ⟨"342A", "302", some 447⟩, ⟨"342A", "319", some 464⟩, ⟨"342A", "325", some 470⟩, ⟨"343A", "250A", some 382⟩, ⟨"343A", "343H", some 500⟩, ⟨"343A", "343I", some 501⟩, ⟨"343A", "343B", some 493⟩, ⟨"343B", "335", some 482⟩, ⟨"343B", "343D", some 495⟩, ⟨"343C", "343D", some 495⟩, ⟨"343D", "5", some 4⟩, ⟨"343E", "343C", some 494⟩, ⟨"343E", "196", some 306⟩, ⟨"343F", "343H", some 500⟩, ⟨"343F", "343C", some 494⟩, ⟨"343F", "196", some 306⟩, ⟨"343FA", "343H", some 500⟩, ⟨"343FA", "343C", some 494⟩, ⟨"343FA", "196", some 306⟩, ⟨"343G", "343H", some 500⟩, ⟨"343H", "343F", some 497⟩, ⟨"343H", "343FA", some 498⟩, ⟨"343J", "343H", some 500⟩, ⟨"343K", "343H", some 500⟩, ⟨"343L", "343M", some 505⟩, ⟨"343L", "343O", some 507⟩, ⟨"343L", "343N", some 506⟩, ⟨"343L", "343P", some 508⟩, ⟨"343L", "343PA", some 509⟩, ⟨"343O", "74", some 138⟩, ⟨"343O", "77", some 141⟩, ⟨"343PA", "343P", some 508⟩, ⟨"343PA", "343Q", some 511⟩, ⟨"343PB", "343P", some 508⟩, ⟨"343PB", "343PA", some 509⟩, ⟨"343PB", "343U", some 515⟩, ⟨"343Q", "300", some 444⟩, ⟨"343Q", "311", some 456⟩, ⟨"343Q", "301", some 446⟩, ⟨"343Q", "317", some 462⟩, ⟨"343S", "343R", some 512⟩, ⟨"343T", "343R", some 512⟩, ⟨"343U", "343R", some 512⟩, ⟨"343V", "311", some 456⟩, ⟨"343V", "13", some 13⟩, ⟨"343V", "300", some 444⟩, ⟨"343V", "343R", some 512⟩, ⟨"343X", "343Q", some 511⟩, ⟨"359A", "234", some 353⟩, ⟨"359B", "359A", some 535⟩]
private theorem vr_ok_3 : doc.allRefsValid vr_3 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1 ++ vr_2 ++ vr_3
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1 ++ vr_2 ++ vr_3) vr_ok_0 (doc.allRefsValid_append vr_1 (vr_2 ++ vr_3) vr_ok_1 (doc.allRefsValid_append vr_2 (vr_3) vr_ok_2 (vr_ok_3)))
def rr_0 : List CompactRef := [⟨"64", "38", some 49⟩, ⟨"124B", "124", some 193⟩, ⟨"142", "142B", some 218⟩, ⟨"142A", "142B", some 218⟩, ⟨"298A", "142B", some 218⟩, ⟨"359A", "142B", some 218⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"17", "1086A", none⟩, ⟨"23", "1086A", none⟩, ⟨"30G", "1086A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2005_26_rev

namespace act_2006_5_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", false⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩]
def doc : CompactAct := ⟨"act_2006_5_rev", 2006, 5, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_5_rev

namespace act_2007_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩]
def doc : CompactAct := ⟨"act_2007_12_rev", 2007, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"3", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_12_rev

namespace act_2008_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩]
def doc : CompactAct := ⟨"act_2008_8_rev", 2008, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4A", "2", some 1⟩, ⟨"5", "4", some 3⟩, ⟨"7", "2", some 1⟩, ⟨"7", "3", some 2⟩, ⟨"8", "7", some 7⟩, ⟨"10", "2", some 1⟩, ⟨"10", "3", some 2⟩, ⟨"11", "2", some 1⟩, ⟨"11", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2008_8_rev

namespace act_2008_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩]
def doc : CompactAct := ⟨"act_2008_14_rev", 2008, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2008_14_rev

namespace act_2009_7_rev
def sc_0 : Array CompactSec := #[⟨"1", false⟩, ⟨"2", false⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩]
def doc : CompactAct := ⟨"act_2009_7_rev", 2009, 7, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"13", "3", some 2⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_7_rev

namespace act_2009_37_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", false⟩, ⟨"46", true⟩]
def doc : CompactAct := ⟨"act_2009_37_rev", 2009, 37, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "30", some 29⟩, ⟨"2", "31", some 30⟩, ⟨"6", "20", some 19⟩, ⟨"7", "23", some 22⟩, ⟨"8", "23", some 22⟩, ⟨"9", "12", some 11⟩, ⟨"10", "23", some 22⟩, ⟨"11", "13", some 12⟩, ⟨"11", "12", some 11⟩, ⟨"12", "8", some 7⟩, ⟨"13", "10", some 9⟩, ⟨"16", "12", some 11⟩, ⟨"16", "19", some 18⟩, ⟨"17", "16", some 15⟩, ⟨"18", "10", some 9⟩, ⟨"18", "17", some 16⟩, ⟨"20", "9", some 8⟩, ⟨"20", "16", some 15⟩, ⟨"22", "19", some 18⟩, ⟨"23", "10", some 9⟩, ⟨"23", "14", some 13⟩, ⟨"27", "28", some 27⟩, ⟨"27", "16", some 15⟩, ⟨"37", "31", some 30⟩, ⟨"40", "39", some 38⟩, ⟨"41", "40", some 39⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_37_rev

namespace act_2010_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩]
def doc : CompactAct := ⟨"act_2010_14_rev", 2010, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "93", some 92⟩, ⟨"2", "14", some 13⟩, ⟨"2", "84", some 83⟩, ⟨"2", "82", some 81⟩, ⟨"8", "16", some 15⟩, ⟨"8", "17", some 16⟩, ⟨"8", "28", some 27⟩, ⟨"16", "19", some 18⟩, ⟨"16", "18", some 17⟩, ⟨"19", "21", some 20⟩, ⟨"20", "19", some 18⟩, ⟨"20", "21", some 20⟩, ⟨"21", "20", some 19⟩, ⟨"24", "20", some 19⟩, ⟨"24", "19", some 18⟩, ⟨"24", "66", some 65⟩, ⟨"24", "23", some 22⟩, ⟨"25", "28", some 27⟩, ⟨"25", "27", some 26⟩, ⟨"28", "4", some 3⟩, ⟨"28", "30", some 29⟩, ⟨"28", "29", some 28⟩, ⟨"29", "28", some 27⟩, ⟨"29", "30", some 29⟩, ⟨"30", "29", some 28⟩, ⟨"33", "29", some 28⟩, ⟨"33", "28", some 27⟩, ⟨"33", "66", some 65⟩, ⟨"33", "32", some 31⟩, ⟨"34", "37", some 36⟩, ⟨"37", "39", some 38⟩, ⟨"38", "37", some 36⟩, ⟨"38", "39", some 38⟩, ⟨"39", "38", some 37⟩, ⟨"41", "38", some 37⟩, ⟨"41", "37", some 36⟩, ⟨"41", "66", some 65⟩, ⟨"41", "40", some 39⟩, ⟨"42", "45", some 44⟩, ⟨"42", "44", some 43⟩, ⟨"43", "10", some 9⟩, ⟨"43", "22", some 21⟩, ⟨"45", "47", some 46⟩, ⟨"45", "49", some 48⟩, ⟨"46", "45", some 44⟩, ⟨"46", "47", some 46⟩, ⟨"47", "46", some 45⟩, ⟨"49", "46", some 45⟩, ⟨"49", "45", some 44⟩, ⟨"49", "66", some 65⟩, ⟨"49", "48", some 47⟩, ⟨"50", "53", some 52⟩, ⟨"50", "52", some 51⟩, ⟨"51", "52", some 51⟩, ⟨"54", "53", some 52⟩, ⟨"56", "54", some 53⟩, ⟨"56", "53", some 52⟩, ⟨"56", "66", some 65⟩, ⟨"57", "60", some 59⟩, ⟨"57", "59", some 58⟩, ⟨"63", "60", some 59⟩, ⟨"63", "66", some 65⟩, ⟨"65", "19", some 18⟩, ⟨"66", "65", some 64⟩, ⟨"67", "71", some 70⟩, ⟨"67", "69", some 68⟩, ⟨"67", "68", some 67⟩, ⟨"67", "2", some 1⟩, ⟨"67", "4", some 3⟩, ⟨"67", "44", some 43⟩, ⟨"68", "71", some 70⟩, ⟨"70", "68", some 67⟩, ⟨"74", "38", some 37⟩, ⟨"76", "75", some 74⟩, ⟨"77", "76", some 75⟩, ⟨"88", "14", some 13⟩, ⟨"88", "87", some 86⟩, ⟨"89", "83", some 82⟩, ⟨"89", "87", some 86⟩, ⟨"90", "13", some 12⟩, ⟨"90", "19", some 18⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"19", "272", none⟩, ⟨"28", "272", none⟩, ⟨"37", "272", none⟩, ⟨"45", "272", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2010_14_rev

namespace act_2012_47_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩]
def doc : CompactAct := ⟨"act_2012_47_rev", 2012, 47, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "18", some 18⟩, ⟨"2", "17", some 17⟩, ⟨"2", "21", some 21⟩, ⟨"2", "20", some 20⟩, ⟨"2", "19", some 19⟩, ⟨"2", "24", some 24⟩, ⟨"2", "6", some 5⟩, ⟨"2", "9", some 8⟩, ⟨"2", "8", some 7⟩, ⟨"2", "10", some 9⟩, ⟨"2", "11", some 10⟩, ⟨"2", "14", some 13⟩, ⟨"9", "14", some 13⟩, ⟨"9", "14A", some 14⟩, ⟨"11", "13", some 12⟩, ⟨"12", "20", some 20⟩, ⟨"13", "8", some 7⟩, ⟨"13", "14A", some 14⟩, ⟨"14", "15", some 15⟩, ⟨"14", "14A", some 14⟩, ⟨"14", "18", some 18⟩, ⟨"14A", "4", some 3⟩, ⟨"15", "14", some 13⟩, ⟨"15", "19", some 19⟩, ⟨"15", "18", some 18⟩, ⟨"16", "13", some 12⟩, ⟨"18", "15", some 15⟩, ⟨"18", "17", some 17⟩, ⟨"19", "9", some 8⟩, ⟨"20", "12", some 11⟩, ⟨"20", "13", some 12⟩, ⟨"21", "12", some 11⟩, ⟨"21", "13", some 12⟩, ⟨"27", "8", some 7⟩, ⟨"27", "24", some 24⟩, ⟨"31", "13", some 12⟩, ⟨"31", "18", some 18⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2012_47_rev

namespace act_2013_25_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩]
def doc : CompactAct := ⟨"act_2013_25_rev", 2013, 25, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6", some 5⟩, ⟨"2", "23", some 22⟩, ⟨"2", "37", some 36⟩, ⟨"2", "9", some 8⟩, ⟨"7", "9", some 8⟩, ⟨"7", "21", some 20⟩, ⟨"9", "19", some 18⟩, ⟨"10", "23", some 22⟩, ⟨"10", "12", some 11⟩, ⟨"12", "10", some 9⟩, ⟨"26", "25", some 24⟩, ⟨"28", "27", some 26⟩, ⟨"29", "28", some 27⟩, ⟨"37", "25", some 24⟩, ⟨"42", "38", some 37⟩, ⟨"42", "39", some 38⟩, ⟨"43", "32", some 31⟩, ⟨"45", "47", some 46⟩, ⟨"46", "28", some 27⟩, ⟨"48", "47", some 46⟩, ⟨"49", "47", some 46⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2013_25_rev

namespace act_2013_45_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩]
def doc : CompactAct := ⟨"act_2013_45_rev", 2013, 45, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "5", some 4⟩, ⟨"2", "7", some 6⟩, ⟨"2", "6", some 5⟩, ⟨"2", "11", some 10⟩, ⟨"2", "14", some 13⟩, ⟨"3", "1", some 0⟩, ⟨"8", "7", some 6⟩, ⟨"8", "5", some 4⟩, ⟨"10", "9", some 8⟩, ⟨"12", "2", some 1⟩, ⟨"14", "16", some 15⟩, ⟨"15", "16", some 15⟩, ⟨"17", "14", some 13⟩, ⟨"26", "15", some 14⟩, ⟨"28", "27", some 26⟩, ⟨"31", "32", some 31⟩, ⟨"33", "29", some 28⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2013_45_rev

namespace act_2015_13_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩]
def doc : CompactAct := ⟨"act_2015_13_rev", 2015, 13, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "35", some 34⟩, ⟨"1", "36", some 35⟩, ⟨"2", "23", some 22⟩, ⟨"2", "21", some 20⟩, ⟨"2", "13", some 12⟩, ⟨"2", "10", some 9⟩, ⟨"2", "12", some 11⟩, ⟨"2", "32", some 31⟩, ⟨"2", "11", some 10⟩, ⟨"2", "5", some 4⟩, ⟨"2", "34", some 33⟩, ⟨"2", "35", some 34⟩, ⟨"2", "36", some 35⟩, ⟨"3", "5", some 4⟩, ⟨"4", "15", some 14⟩, ⟨"5", "2", some 1⟩, ⟨"9", "15", some 14⟩, ⟨"10", "15", some 14⟩, ⟨"19", "20", some 19⟩, ⟨"19", "22", some 21⟩, ⟨"20", "19", some 18⟩, ⟨"22", "20", some 19⟩, ⟨"23", "24", some 23⟩, ⟨"26", "20", some 19⟩, ⟨"31", "10", some 9⟩, ⟨"33", "35", some 34⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "101B", none⟩, ⟨"10", "101B", none⟩, ⟨"13", "101B", none⟩, ⟨"17", "101B", none⟩, ⟨"26", "101B", none⟩, ⟨"33", "101B", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2015_13_rev

namespace act_2015_46_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"6C", true⟩, ⟨"6D", true⟩, ⟨"7", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"14A", true⟩, ⟨"14B", true⟩, ⟨"15", true⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_2015_46_rev", 2015, 46, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "8", some 12⟩, ⟨"1", "12", some 16⟩, ⟨"1", "4", some 4⟩, ⟨"1", "5", some 5⟩, ⟨"1", "6", some 6⟩, ⟨"1", "6A", some 7⟩, ⟨"1", "3", some 3⟩, ⟨"1", "13", some 17⟩, ⟨"3", "6C", some 9⟩, ⟨"3", "4", some 4⟩, ⟨"3", "5", some 5⟩, ⟨"4", "6C", some 9⟩, ⟨"4", "5", some 5⟩, ⟨"4", "6", some 6⟩, ⟨"5", "2", some 1⟩, ⟨"5", "4", some 4⟩, ⟨"6", "5", some 5⟩, ⟨"6", "4", some 4⟩, ⟨"6A", "6B", some 8⟩, ⟨"6A", "3", some 3⟩, ⟨"6B", "6A", some 7⟩, ⟨"6C", "6B", some 8⟩, ⟨"6C", "6D", some 10⟩, ⟨"6C", "4", some 4⟩, ⟨"6D", "2", some 1⟩, ⟨"10", "9", some 13⟩, ⟨"11", "2", some 1⟩, ⟨"11", "6A", some 7⟩, ⟨"12", "4", some 4⟩, ⟨"12", "2", some 1⟩, ⟨"12", "11", some 15⟩, ⟨"13", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_46_rev

namespace act_2016_4_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩]
def doc : CompactAct := ⟨"act_2016_4_rev", 2016, 4, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "8", some 7⟩, ⟨"4", "5", some 4⟩, ⟨"5", "4", some 3⟩, ⟨"8", "6", some 5⟩, ⟨"10", "6", some 5⟩, ⟨"11", "6", some 5⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2016_4_rev

namespace act_2017_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩]
def doc : CompactAct := ⟨"act_2017_29_rev", 2017, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "5", some 4⟩, ⟨"2", "34", some 33⟩, ⟨"2", "25", some 24⟩, ⟨"4", "1", some 0⟩, ⟨"5", "3", some 2⟩, ⟨"5", "4", some 3⟩, ⟨"5", "7", some 6⟩, ⟨"5", "24", some 23⟩, ⟨"33", "24", some 23⟩, ⟨"40", "37", some 36⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "43", some 42⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"5", "3A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2017_29_rev

namespace act_2018_3_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"44A", true⟩, ⟨"44B", true⟩, ⟨"44C", true⟩, ⟨"44D", true⟩, ⟨"44E", true⟩, ⟨"44F", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", false⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", false⟩, ⟨"83", false⟩, ⟨"84", false⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", false⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩]
def doc : CompactAct := ⟨"act_2018_3_rev", 2018, 3, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "16", some 16⟩, ⟨"2", "38", some 39⟩, ⟨"2", "44A", some 46⟩, ⟨"2", "29", some 30⟩, ⟨"2", "13", some 13⟩, ⟨"2", "56", some 63⟩, ⟨"2", "18", some 18⟩, ⟨"2", "36", some 37⟩, ⟨"3", "36", some 37⟩, ⟨"7", "29", some 30⟩, ⟨"7", "38", some 39⟩, ⟨"7", "40", some 41⟩, ⟨"7", "44A", some 46⟩, ⟨"7", "44C", some 48⟩, ⟨"7", "36", some 37⟩, ⟨"7", "43", some 44⟩, ⟨"7", "44F", some 51⟩, ⟨"7", "12", some 11⟩, ⟨"7", "28", some 29⟩, ⟨"8", "36", some 37⟩, ⟨"11", "18", some 18⟩, ⟨"12A", "55", some 62⟩, ⟨"12A", "90", some 97⟩, ⟨"12A", "12", some 11⟩, ⟨"15", "13", some 13⟩, ⟨"16", "9", some 8⟩, ⟨"17", "9", some 8⟩, ⟨"28", "36", some 37⟩, ⟨"28", "29", some 30⟩, ⟨"29", "36", some 37⟩, ⟨"30", "29", some 30⟩, ⟨"30", "36", some 37⟩, ⟨"30", "34", some 35⟩, ⟨"31", "29", some 30⟩, ⟨"32", "29", some 30⟩, ⟨"32", "34", some 35⟩, ⟨"32", "36", some 37⟩, ⟨"33", "32", some 33⟩, ⟨"34", "33", some 34⟩, ⟨"34", "29", some 30⟩, ⟨"34", "36", some 37⟩, ⟨"34", "35", some 36⟩, ⟨"34", "46", some 53⟩, ⟨"35", "32", some 33⟩, ⟨"35", "34", some 35⟩, ⟨"35", "36", some 37⟩, ⟨"35", "46", some 53⟩, ⟨"36", "34", some 35⟩, ⟨"36", "35", some 36⟩, ⟨"37", "36", some 37⟩, ⟨"38", "36", some 37⟩, ⟨"38", "43", some 44⟩, ⟨"39", "38", some 39⟩, ⟨"39", "43", some 44⟩, ⟨"39", "41", some 42⟩, ⟨"40", "38", some 39⟩, ⟨"40", "41", some 42⟩, ⟨"40", "43", some 44⟩, ⟨"41", "43", some 44⟩, ⟨"42", "40", some 41⟩, ⟨"42", "41", some 42⟩, ⟨"42", "43", some 44⟩, ⟨"42", "46", some 53⟩, ⟨"43", "42", some 43⟩, ⟨"44", "43", some 44⟩, ⟨"44A", "44F", some 51⟩, ⟨"44B", "44A", some 46⟩, ⟨"44B", "44F", some 51⟩, ⟨"44B", "44D", some 49⟩, ⟨"44C", "44A", some 46⟩, ⟨"44C", "44D", some 49⟩, ⟨"44C", "44F", some 51⟩, ⟨"44D", "44A", some 46⟩, ⟨"44D", "44F", some 51⟩, ⟨"44E", "44C", some 48⟩, ⟨"44E", "44D", some 49⟩, ⟨"44E", "44F", some 51⟩, ⟨"44E", "46", some 53⟩, ⟨"44F", "44E", some 50⟩, ⟨"44F", "44A", some 46⟩, ⟨"45", "34", some 35⟩, ⟨"45", "35", some 36⟩, ⟨"45", "42", some 43⟩, ⟨"45", "44E", some 50⟩, ⟨"47", "36", some 37⟩, ⟨"47", "43", some 44⟩, ⟨"47", "44F", some 51⟩, ⟨"47", "44", some 45⟩, ⟨"51", "48", some 55⟩, ⟨"52", "22", some 22⟩, ⟨"54", "53", some 60⟩, ⟨"55", "36", some 37⟩, ⟨"55", "12", some 11⟩, ⟨"56", "36", some 37⟩, ⟨"56", "13", some 13⟩, ⟨"57", "56", some 63⟩, ⟨"57", "36", some 37⟩, ⟨"57", "43", some 44⟩, ⟨"59", "36", some 37⟩, ⟨"59", "44F", some 51⟩, ⟨"60", "36", some 37⟩, ⟨"60", "43", some 44⟩, ⟨"60", "44F", some 51⟩, ⟨"61", "36", some 37⟩, ⟨"61", "43", some 44⟩, ⟨"61", "44F", some 51⟩, ⟨"62", "36", some 37⟩, ⟨"62", "6", some 5⟩, ⟨"62", "44F", some 51⟩, ⟨"63", "36", some 37⟩, ⟨"63", "17", some 17⟩, ⟨"64", "36", some 37⟩, ⟨"64", "6", some 5⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2018_3_rev

namespace act_2018_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩]
def doc : CompactAct := ⟨"act_2018_6_rev", 2018, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"2", "6", some 5⟩, ⟨"2", "7", some 6⟩, ⟨"2", "9", some 8⟩, ⟨"2", "8", some 7⟩, ⟨"2", "10", some 9⟩, ⟨"5", "29", some 28⟩, ⟨"6", "11", some 10⟩, ⟨"6", "12", some 11⟩, ⟨"6", "21", some 20⟩, ⟨"7", "11", some 10⟩, ⟨"7", "15", some 14⟩, ⟨"7", "12", some 11⟩, ⟨"7", "32", some 31⟩, ⟨"7", "21", some 20⟩, ⟨"8", "15", some 14⟩, ⟨"8", "12", some 11⟩, ⟨"8", "7", some 6⟩, ⟨"8", "32", some 31⟩, ⟨"8", "11", some 10⟩, ⟨"9", "11", some 10⟩, ⟨"9", "15", some 14⟩, ⟨"9", "12", some 11⟩, ⟨"9", "32", some 31⟩, ⟨"10", "11", some 10⟩, ⟨"11", "6", some 5⟩, ⟨"12", "11", some 10⟩, ⟨"16", "11", some 10⟩, ⟨"19", "11", some 10⟩, ⟨"21", "11", some 10⟩, ⟨"23", "26", some 25⟩, ⟨"23", "15", some 14⟩, ⟨"23", "32", some 31⟩, ⟨"24", "22", some 21⟩, ⟨"34", "33", some 32⟩, ⟨"35", "33", some 32⟩, ⟨"36", "33", some 32⟩, ⟨"37", "36", some 35⟩, ⟨"40", "2", some 1⟩, ⟨"40", "39", some 38⟩, ⟨"41", "6", some 5⟩, ⟨"41", "7", some 6⟩, ⟨"41", "8", some 7⟩, ⟨"41", "10", some 9⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2018_6_rev

namespace act_2018_32_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩]
def doc : CompactAct := ⟨"act_2018_32_rev", 2018, 32, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2018_32_rev

namespace act_2024_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩]
def doc : CompactAct := ⟨"act_2024_28_rev", 2024, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "1", some 0⟩, ⟨"18", "2", some 1⟩, ⟨"18", "22", some 21⟩, ⟨"18", "29", some 28⟩, ⟨"19", "18", some 17⟩, ⟨"20", "33", some 32⟩, ⟨"20", "34", some 33⟩, ⟨"20", "21", some 20⟩, ⟨"20", "27", some 26⟩, ⟨"20", "31", some 30⟩, ⟨"20", "22", some 21⟩, ⟨"20", "23", some 22⟩, ⟨"22", "23", some 22⟩, ⟨"22", "21", some 20⟩, ⟨"23", "29", some 28⟩, ⟨"23", "28", some 27⟩, ⟨"23", "33", some 32⟩, ⟨"24", "29", some 28⟩, ⟨"26", "27", some 26⟩, ⟨"27", "25", some 24⟩, ⟨"27", "23", some 22⟩, ⟨"28", "27", some 26⟩, ⟨"28", "25", some 24⟩, ⟨"28", "30", some 29⟩, ⟨"28", "29", some 28⟩, ⟨"29", "28", some 27⟩, ⟨"29", "27", some 26⟩, ⟨"29", "25", some 24⟩, ⟨"29", "30", some 29⟩, ⟨"30", "28", some 27⟩, ⟨"30", "27", some 26⟩, ⟨"30", "29", some 28⟩, ⟨"31", "28", some 27⟩, ⟨"31", "29", some 28⟩, ⟨"31", "33", some 32⟩, ⟨"33", "29", some 28⟩, ⟨"33", "30", some 29⟩, ⟨"33", "27", some 26⟩, ⟨"33", "25", some 24⟩, ⟨"34", "33", some 32⟩, ⟨"35", "27", some 26⟩, ⟨"35", "28", some 27⟩, ⟨"35", "29", some 28⟩, ⟨"35", "33", some 32⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"18", "3A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2024_28_rev

end IeLaw.RevisedCorpus.Shard02
