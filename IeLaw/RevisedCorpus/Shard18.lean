import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard18 (Generated) — 32 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard18
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1924_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩]
def doc : CompactAct := ⟨"act_1924_16_rev", 1924, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1924_16_rev

namespace act_1938_38_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"8B", true⟩, ⟨"8C", true⟩, ⟨"8D", true⟩, ⟨"9", false⟩, ⟨"9A", false⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"10C", true⟩, ⟨"10D", true⟩, ⟨"10E", true⟩, ⟨"10F", true⟩, ⟨"10G", true⟩, ⟨"10H", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"13AA", true⟩, ⟨"13AB", true⟩, ⟨"13B", true⟩, ⟨"13C", true⟩, ⟨"13D", true⟩, ⟨"13E", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"20A", true⟩, ⟨"20B", true⟩, ⟨"20C", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"29A", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"34", true⟩]
def doc : CompactAct := ⟨"act_1938_38_rev", 1938, 38, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"10A", "10", some 15⟩, ⟨"10A", "10D", some 19⟩, ⟨"10A", "10E", some 20⟩, ⟨"10B", "10", some 15⟩, ⟨"10B", "10G", some 22⟩, ⟨"10C", "10B", some 17⟩, ⟨"10D", "10B", some 17⟩, ⟨"10D", "10", some 15⟩, ⟨"10E", "10", some 15⟩, ⟨"10E", "10C", some 18⟩, ⟨"10G", "10D", some 19⟩, ⟨"10H", "10G", some 22⟩, ⟨"10H", "10B", some 17⟩, ⟨"10H", "10D", some 19⟩, ⟨"13AA", "13A", some 28⟩, ⟨"13AB", "13A", some 28⟩, ⟨"13AB", "14", some 35⟩, ⟨"13B", "13A", some 28⟩, ⟨"13C", "14", some 35⟩, ⟨"13E", "13A", some 28⟩, ⟨"13E", "13B", some 31⟩, ⟨"20", "13E", some 34⟩, ⟨"20A", "20", some 41⟩, ⟨"20B", "20", some 41⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1938_38_rev

namespace act_1971_13_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩]
def doc : CompactAct := ⟨"act_1971_13_rev", 1971, 13, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1971_13_rev

namespace act_1979_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", true⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩]
def doc : CompactAct := ⟨"act_1979_27_rev", 1979, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"22", "2", some 1⟩, ⟨"22", "4", some 3⟩, ⟨"22", "5", some 4⟩, ⟨"22", "6", some 5⟩, ⟨"22", "7", some 6⟩, ⟨"22", "11", some 10⟩, ⟨"23", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"22", "10", some 9⟩, ⟨"22", "12", some 11⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"18", "96", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1979_27_rev

namespace act_1980_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"11", true⟩, ⟨"12", true⟩]
def doc : CompactAct := ⟨"act_1980_26_rev", 1980, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "1A", some 1⟩, ⟨"1", "4", some 4⟩, ⟨"4", "4A", some 5⟩, ⟨"4", "6", some 7⟩, ⟨"6", "4", some 4⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1980_26_rev

namespace act_1987_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", false⟩, ⟨"49", true⟩, ⟨"50", true⟩]
def doc : CompactAct := ⟨"act_1987_26_rev", 1987, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"32", "8", some 7⟩, ⟨"32", "3", some 2⟩, ⟨"32", "27", some 26⟩, ⟨"38", "40", some 39⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"27", "60", none⟩, ⟨"32", "58", none⟩, ⟨"32", "61", none⟩, ⟨"32", "110", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1987_26_rev

namespace act_1990_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"7B", true⟩, ⟨"7C", true⟩, ⟨"7D", true⟩, ⟨"7E", true⟩, ⟨"7F", true⟩, ⟨"7G", true⟩, ⟨"7H", true⟩, ⟨"7I", true⟩, ⟨"7J", true⟩, ⟨"7K", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩]
def doc : CompactAct := ⟨"act_1990_23_rev", 1990, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"7", "7C", some 9⟩, ⟨"7", "7A", some 7⟩, ⟨"7", "2", some 1⟩, ⟨"7", "7B", some 8⟩, ⟨"7", "7H", some 14⟩, ⟨"7A", "7C", some 9⟩, ⟨"7B", "7A", some 7⟩, ⟨"7C", "7K", some 17⟩, ⟨"7C", "7B", some 8⟩, ⟨"7D", "7B", some 8⟩, ⟨"7D", "7C", some 9⟩, ⟨"7E", "7A", some 7⟩, ⟨"7H", "7B", some 8⟩, ⟨"7H", "7C", some 9⟩, ⟨"7H", "7D", some 10⟩, ⟨"7I", "7D", some 10⟩, ⟨"7J", "7B", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"1", "6", some 5⟩, ⟨"8", "4", some 3⟩, ⟨"11", "3", some 2⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"7K", "1095", none⟩, ⟨"15", "54", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1990_23_rev

namespace act_1996_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_1996_14_rev", 1996, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5", "5A", some 5⟩, ⟨"5A", "5", some 4⟩, ⟨"6", "6", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"10", "13", some 13⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_14_rev

namespace act_1996_31_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"14B", true⟩, ⟨"14C", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", false⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_1996_31_rev", 1996, 31, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "8", some 7⟩, ⟨"1", "2", some 1⟩, ⟨"5", "4", some 3⟩, ⟨"7", "8", some 7⟩, ⟨"8", "7", some 6⟩, ⟨"8", "5", some 4⟩, ⟨"10", "9", some 8⟩, ⟨"14A", "14", some 13⟩, ⟨"14B", "14A", some 14⟩, ⟨"16", "12", some 11⟩, ⟨"17", "13", some 12⟩, ⟨"18", "9", some 8⟩, ⟨"20", "5", some 4⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_31_rev

namespace act_1997_13_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩]
def doc : CompactAct := ⟨"act_1997_13_rev", 1997, 13, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "33", some 32⟩, ⟨"2", "7", some 6⟩, ⟨"2", "46", some 45⟩, ⟨"2", "6", some 5⟩, ⟨"2", "3", some 2⟩, ⟨"2", "26", some 25⟩, ⟨"2", "29", some 28⟩, ⟨"2", "14", some 13⟩, ⟨"4", "25", some 24⟩, ⟨"6", "7", some 6⟩, ⟨"7", "12", some 11⟩, ⟨"7", "41", some 40⟩, ⟨"7", "7", some 6⟩, ⟨"8", "7", some 6⟩, ⟨"8", "47", some 46⟩, ⟨"8", "11", some 10⟩, ⟨"9", "7", some 6⟩, ⟨"9", "8", some 7⟩, ⟨"10", "7", some 6⟩, ⟨"11", "7", some 6⟩, ⟨"11", "20", some 19⟩, ⟨"11", "8", some 7⟩, ⟨"11", "47", some 46⟩, ⟨"12", "7", some 6⟩, ⟨"12", "46", some 45⟩, ⟨"13", "7", some 6⟩, ⟨"13", "19", some 18⟩, ⟨"13", "8", some 7⟩, ⟨"14", "7", some 6⟩, ⟨"14", "29", some 28⟩, ⟨"14", "11", some 10⟩, ⟨"14", "12", some 11⟩, ⟨"14", "13", some 12⟩, ⟨"14", "17", some 16⟩, ⟨"14", "47", some 46⟩, ⟨"14", "4", some 3⟩, ⟨"14", "8", some 7⟩, ⟨"15", "16", some 15⟩, ⟨"15", "18", some 17⟩, ⟨"15", "7", some 6⟩, ⟨"15", "17", some 16⟩, ⟨"15", "3", some 2⟩, ⟨"15", "36", some 35⟩, ⟨"15", "32", some 31⟩, ⟨"16", "3", some 2⟩, ⟨"19", "7", some 6⟩, ⟨"20", "7", some 6⟩, ⟨"20", "16", some 15⟩, ⟨"21", "7", some 6⟩, ⟨"22", "7", some 6⟩, ⟨"23", "7", some 6⟩, ⟨"24", "7", some 6⟩, ⟨"25", "7", some 6⟩, ⟨"25", "23", some 22⟩, ⟨"25", "14", some 13⟩, ⟨"25", "42", some 41⟩, ⟨"25", "8", some 7⟩, ⟨"26", "7", some 6⟩, ⟨"26", "29", some 28⟩, ⟨"27", "7", some 6⟩, ⟨"27", "29", some 28⟩, ⟨"28", "7", some 6⟩, ⟨"28", "8", some 7⟩, ⟨"28", "29", some 28⟩, ⟨"29", "7", some 6⟩, ⟨"29", "26", some 25⟩, ⟨"29", "28", some 27⟩, ⟨"29", "27", some 26⟩, ⟨"29", "34", some 33⟩, ⟨"29", "8", some 7⟩, ⟨"30", "7", some 6⟩, ⟨"31", "7", some 6⟩, ⟨"32", "7", some 6⟩, ⟨"34", "14", some 13⟩, ⟨"34", "47", some 46⟩, ⟨"34", "9", some 8⟩, ⟨"34", "7", some 6⟩, ⟨"34", "46", some 45⟩, ⟨"34", "11", some 10⟩, ⟨"34", "29", some 28⟩, ⟨"34", "4", some 3⟩, ⟨"34", "40", some 39⟩, ⟨"34", "44", some 43⟩, ⟨"34", "17", some 16⟩, ⟨"35", "7", some 6⟩, ⟨"35", "34", some 33⟩, ⟨"35", "8", some 7⟩, ⟨"36", "40", some 39⟩, ⟨"37", "34", some 33⟩, ⟨"37", "36", some 35⟩, ⟨"37", "25", some 24⟩, ⟨"39", "34", some 33⟩, ⟨"40", "25", some 24⟩, ⟨"41", "8", some 7⟩, ⟨"41", "17", some 16⟩, ⟨"41", "7", some 6⟩, ⟨"41", "4", some 3⟩, ⟨"41", "14", some 13⟩, ⟨"41", "18", some 17⟩, ⟨"42", "34", some 33⟩, ⟨"42", "25", some 24⟩, ⟨"42", "14", some 13⟩, ⟨"42", "4", some 3⟩, ⟨"43", "34", some 33⟩, ⟨"43", "36", some 35⟩, ⟨"44", "29", some 28⟩, ⟨"44", "34", some 33⟩, ⟨"45", "8", some 7⟩, ⟨"45", "7", some 6⟩, ⟨"45", "16", some 15⟩, ⟨"46", "34", some 33⟩, ⟨"46", "36", some 35⟩, ⟨"47", "7", some 6⟩, ⟨"47", "14", some 13⟩, ⟨"47", "8", some 7⟩, ⟨"47", "42", some 41⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1997_13_rev

namespace act_1998_34_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"7B", true⟩, ⟨"7C", true⟩, ⟨"7D", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", false⟩, ⟨"51", true⟩, ⟨"52", true⟩]
def doc : CompactAct := ⟨"act_1998_34_rev", 1998, 34, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "35", some 38⟩, ⟨"1", "49", some 52⟩, ⟨"2", "6", some 5⟩, ⟨"2", "13", some 16⟩, ⟨"2", "3", some 2⟩, ⟨"7A", "7B", some 8⟩, ⟨"7A", "8", some 11⟩, ⟨"7C", "7A", some 7⟩, ⟨"7C", "7B", some 8⟩, ⟨"7D", "35", some 38⟩, ⟨"15", "14", some 17⟩, ⟨"16", "14", some 17⟩, ⟨"23", "14", some 17⟩, ⟨"41", "46", some 49⟩, ⟨"42", "16", some 19⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"7D", "36", some 39⟩, ⟨"7D", "37", some 40⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1998_34_rev

namespace act_2001_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"31A", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"33A", true⟩, ⟨"33B", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", false⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"43A", true⟩, ⟨"43B", true⟩, ⟨"43C", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"46A", true⟩, ⟨"46B", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩]
def doc : CompactAct := ⟨"act_2001_8_rev", 2001, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "24", some 23⟩, ⟨"2", "42", some 44⟩, ⟨"2", "5", some 4⟩, ⟨"2", "11", some 10⟩, ⟨"2", "3", some 2⟩, ⟨"2", "12", some 11⟩, ⟨"2", "43", some 45⟩, ⟨"2", "29", some 28⟩, ⟨"2", "23", some 22⟩, ⟨"2", "31", some 30⟩, ⟨"4", "1", some 0⟩, ⟨"8", "10", some 9⟩, ⟨"10", "8", some 7⟩, ⟨"11", "12", some 11⟩, ⟨"12", "11", some 10⟩, ⟨"16", "8", some 7⟩, ⟨"23", "31", some 30⟩, ⟨"23", "29", some 28⟩, ⟨"23", "33", some 33⟩, ⟨"23", "34", some 36⟩, ⟨"23", "35", some 37⟩, ⟨"23", "36", some 38⟩, ⟨"23", "38", some 40⟩, ⟨"23", "46", some 51⟩, ⟨"24", "26", some 25⟩, ⟨"24", "43", some 45⟩, ⟨"25", "8", some 7⟩, ⟨"26", "24", some 23⟩, ⟨"27", "8", some 7⟩, ⟨"28", "8", some 7⟩, ⟨"29", "31", some 30⟩, ⟨"29", "33", some 33⟩, ⟨"29", "44", some 49⟩, ⟨"29", "10", some 9⟩, ⟨"29", "23", some 22⟩, ⟨"30", "33", some 33⟩, ⟨"30", "44", some 49⟩, ⟨"30", "47", some 54⟩, ⟨"31", "30", some 29⟩, ⟨"31", "34", some 36⟩, ⟨"31", "36", some 38⟩, ⟨"31A", "31", some 30⟩, ⟨"32", "31", some 30⟩, ⟨"33", "39", some 41⟩, ⟨"33", "47", some 54⟩, ⟨"33", "16", some 15⟩, ⟨"33", "31", some 30⟩, ⟨"33A", "33", some 33⟩, ⟨"33B", "33", some 33⟩, ⟨"34", "33", some 33⟩, ⟨"34", "23", some 22⟩, ⟨"34", "42", some 44⟩, ⟨"34", "31", some 30⟩, ⟨"35", "42", some 44⟩, ⟨"35", "31", some 30⟩, ⟨"36", "31", some 30⟩, ⟨"42", "7", some 6⟩, ⟨"42", "43", some 45⟩, ⟨"43", "42", some 44⟩, ⟨"43", "43", some 45⟩, ⟨"43", "43A", some 46⟩, ⟨"43A", "43", some 45⟩, ⟨"43A", "42", some 44⟩, ⟨"43B", "43", some 45⟩, ⟨"44", "43", some 45⟩, ⟨"44", "31", some 30⟩, ⟨"45", "44", some 49⟩, ⟨"46", "44", some 49⟩, ⟨"46", "23", some 22⟩, ⟨"46A", "44", some 49⟩, ⟨"46B", "46A", some 52⟩, ⟨"46B", "43", some 45⟩, ⟨"46B", "44", some 49⟩, ⟨"60", "43B", some 47⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2001_8_rev

namespace act_2001_13_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"26A", true⟩, ⟨"26B", true⟩, ⟨"26C", true⟩, ⟨"26D", true⟩, ⟨"26E", true⟩, ⟨"26F", true⟩, ⟨"26G", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"29A", true⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"56A", true⟩, ⟨"56B", true⟩, ⟨"56C", true⟩, ⟨"56D", true⟩, ⟨"56E", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"67A", true⟩, ⟨"67B", true⟩, ⟨"68", false⟩, ⟨"69", false⟩, ⟨"70", true⟩, ⟨"71", true⟩]
def doc : CompactAct := ⟨"act_2001_13_rev", 2001, 13, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "55", some 62⟩, ⟨"3", "9", some 8⟩, ⟨"3", "21", some 20⟩, ⟨"3", "53", some 60⟩, ⟨"3", "26B", some 27⟩, ⟨"3", "8", some 7⟩, ⟨"3", "28", some 34⟩, ⟨"3", "12", some 11⟩, ⟨"3", "24", some 23⟩, ⟨"3", "19", some 18⟩, ⟨"3", "15", some 14⟩, ⟨"4", "34", some 41⟩, ⟨"4", "39", some 46⟩, ⟨"5", "34", some 41⟩, ⟨"7", "2", some 1⟩, ⟨"12", "8", some 7⟩, ⟨"12", "39", some 46⟩, ⟨"13", "19", some 18⟩, ⟨"16", "15", some 14⟩, ⟨"17", "53", some 60⟩, ⟨"19", "26B", some 27⟩, ⟨"19", "53", some 60⟩, ⟨"21", "23", some 22⟩, ⟨"21", "26", some 25⟩, ⟨"24", "23", some 22⟩, ⟨"24", "19", some 18⟩, ⟨"25", "19", some 18⟩, ⟨"25", "23", some 22⟩, ⟨"26", "19", some 18⟩, ⟨"26", "23", some 22⟩, ⟨"26", "24", some 23⟩, ⟨"26B", "19", some 18⟩, ⟨"26C", "19", some 18⟩, ⟨"26C", "26B", some 27⟩, ⟨"26C", "23", some 22⟩, ⟨"26D", "19", some 18⟩, ⟨"26E", "26C", some 28⟩, ⟨"26E", "19", some 18⟩, ⟨"26E", "26B", some 27⟩, ⟨"26E", "26", some 25⟩, ⟨"26F", "26B", some 27⟩, ⟨"27", "28", some 34⟩, ⟨"28", "27", some 33⟩, ⟨"28", "19", some 18⟩, ⟨"28", "53", some 60⟩, ⟨"29", "28", some 34⟩, ⟨"29A", "28", some 34⟩, ⟨"29A", "49", some 56⟩, ⟨"29A", "29", some 35⟩, ⟨"34", "28", some 34⟩, ⟨"34", "45", some 52⟩, ⟨"34", "23", some 22⟩, ⟨"35", "34", some 41⟩, ⟨"35", "19", some 18⟩, ⟨"35", "28", some 34⟩, ⟨"35", "49", some 56⟩, ⟨"36", "34", some 41⟩, ⟨"37", "34", some 41⟩, ⟨"37", "19", some 18⟩, ⟨"37", "28", some 34⟩, ⟨"37", "49", some 56⟩, ⟨"39", "37", some 44⟩, ⟨"43", "44", some 51⟩, ⟨"43", "15", some 14⟩, ⟨"43", "53", some 60⟩, ⟨"44", "28", some 34⟩, ⟨"44", "19", some 18⟩, ⟨"46", "19", some 18⟩, ⟨"46", "22", some 21⟩, ⟨"48", "49", some 56⟩, ⟨"48", "50", some 57⟩, ⟨"49", "28", some 34⟩, ⟨"49", "48", some 55⟩, ⟨"49", "20", some 19⟩, ⟨"50", "48", some 55⟩, ⟨"50", "19", some 18⟩, ⟨"53", "55", some 62⟩, ⟨"54", "53", some 60⟩, ⟨"54", "39", some 46⟩, ⟨"54", "37", some 44⟩, ⟨"55", "53", some 60⟩, ⟨"56", "28", some 34⟩, ⟨"56", "38", some 45⟩, ⟨"56", "53", some 60⟩, ⟨"56", "55", some 62⟩, ⟨"56B", "56A", some 64⟩, ⟨"56C", "56A", some 64⟩, ⟨"56D", "56A", some 64⟩, ⟨"57", "28", some 34⟩, ⟨"57", "34", some 41⟩, ⟨"57", "35", some 42⟩, ⟨"57", "67", some 79⟩, ⟨"58", "53", some 60⟩, ⟨"58", "55", some 62⟩, ⟨"60", "23", some 22⟩, ⟨"60", "67", some 79⟩, ⟨"62", "19", some 18⟩, ⟨"62", "28", some 34⟩, ⟨"65", "26G", some 32⟩, ⟨"67", "57", some 69⟩, ⟨"67A", "67B", some 81⟩, ⟨"70", "66", some 78⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"57", "30", some 37⟩, ⟨"57", "31", some 38⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2001_13_rev

namespace act_2003_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩]
def doc : CompactAct := ⟨"act_2003_12_rev", 2003, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_12_rev

namespace act_2003_46_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"18B", true⟩, ⟨"18C", true⟩, ⟨"18D", true⟩, ⟨"18E", true⟩, ⟨"18F", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"49A", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"51A", true⟩, ⟨"51B", true⟩, ⟨"51C", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"54A", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"73A", true⟩, ⟨"74", true⟩, ⟨"74A", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"80A", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩]
def doc : CompactAct := ⟨"act_2003_46_rev", 2003, 46, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3A", "3", some 2⟩, ⟨"4", "53", some 63⟩, ⟨"4", "3", some 2⟩, ⟨"4", "15", some 15⟩, ⟨"4", "34", some 40⟩, ⟨"5", "2", some 1⟩, ⟨"6", "48", some 54⟩, ⟨"6", "46", some 52⟩, ⟨"7", "46", some 52⟩, ⟨"11", "46", some 52⟩, ⟨"11", "50", some 57⟩, ⟨"11", "18", some 18⟩, ⟨"11", "17", some 17⟩, ⟨"12", "14", some 14⟩, ⟨"12", "46", some 52⟩, ⟨"12", "49", some 55⟩, ⟨"13", "11", some 11⟩, ⟨"13", "22", some 28⟩, ⟨"14", "13", some 13⟩, ⟨"15", "14", some 14⟩, ⟨"16", "14", some 14⟩, ⟨"17", "14", some 14⟩, ⟨"17", "13", some 13⟩, ⟨"17", "79", some 92⟩, ⟨"17", "20", some 26⟩, ⟨"17", "22", some 28⟩, ⟨"17", "15", some 15⟩, ⟨"18", "46", some 52⟩, ⟨"18", "11", some 11⟩, ⟨"18A", "11", some 11⟩, ⟨"18A", "30", some 36⟩, ⟨"18A", "31", some 37⟩, ⟨"18A", "18C", some 21⟩, ⟨"18A", "18B", some 20⟩, ⟨"18B", "18D", some 22⟩, ⟨"18B", "18F", some 24⟩, ⟨"18B", "18C", some 21⟩, ⟨"18B", "14", some 14⟩, ⟨"18B", "20", some 26⟩, ⟨"18C", "18B", some 20⟩, ⟨"18C", "14", some 14⟩, ⟨"18C", "20", some 26⟩, ⟨"18C", "47", some 53⟩, ⟨"18C", "17", some 17⟩, ⟨"18E", "18C", some 21⟩, ⟨"18E", "18F", some 24⟩, ⟨"18F", "18C", some 21⟩, ⟨"18F", "18B", some 20⟩, ⟨"18F", "18E", some 23⟩, ⟨"18F", "20", some 26⟩, ⟨"19", "14", some 14⟩, ⟨"20", "80", some 93⟩, ⟨"20", "30", some 36⟩, ⟨"20", "3", some 2⟩, ⟨"21", "3", some 2⟩, ⟨"22", "24", some 30⟩, ⟨"22", "11", some 11⟩, ⟨"22", "20", some 26⟩, ⟨"22", "14", some 14⟩, ⟨"22", "34", some 40⟩, ⟨"23", "11", some 11⟩, ⟨"24", "23", some 29⟩, ⟨"25", "23", some 29⟩, ⟨"25", "24", some 30⟩, ⟨"27", "26", some 32⟩, ⟨"28", "11", some 11⟩, ⟨"28", "47", some 53⟩, ⟨"30", "46", some 52⟩, ⟨"31", "30", some 36⟩, ⟨"32", "31", some 37⟩, ⟨"32", "30", some 36⟩, ⟨"32", "14", some 14⟩, ⟨"33", "32", some 38⟩, ⟨"33", "35", some 41⟩, ⟨"33", "34", some 40⟩, ⟨"33", "30", some 36⟩, ⟨"34", "32", some 38⟩, ⟨"34", "20", some 26⟩, ⟨"35", "3", some 2⟩, ⟨"35", "33", some 39⟩, ⟨"36", "35", some 41⟩, ⟨"37", "30", some 36⟩, ⟨"37", "31", some 37⟩, ⟨"38", "18C", some 21⟩, ⟨"38", "44", some 50⟩, ⟨"38", "22", some 28⟩, ⟨"42", "34", some 40⟩, ⟨"42", "15", some 15⟩, ⟨"44", "45", some 51⟩, ⟨"44", "30", some 36⟩, ⟨"45", "30", some 36⟩, ⟨"45", "44", some 50⟩, ⟨"46", "11", some 11⟩, ⟨"46", "20", some 26⟩, ⟨"46", "3", some 2⟩, ⟨"46", "18", some 18⟩, ⟨"47", "46", some 52⟩, ⟨"47", "11", some 11⟩, ⟨"48", "46", some 52⟩, ⟨"48", "20", some 26⟩, ⟨"48", "6", some 6⟩, ⟨"49", "14", some 14⟩, ⟨"49", "13", some 13⟩, ⟨"49A", "49", some 55⟩, ⟨"49A", "11", some 11⟩, ⟨"49A", "24", some 30⟩, ⟨"50", "14", some 14⟩, ⟨"50", "11", some 11⟩, ⟨"50", "46", some 52⟩, ⟨"51A", "30", some 36⟩, ⟨"51A", "31", some 37⟩, ⟨"51A", "14", some 14⟩, ⟨"51A", "15", some 15⟩, ⟨"51A", "34", some 40⟩, ⟨"51B", "35", some 41⟩, ⟨"51C", "51", some 58⟩, ⟨"54", "11", some 11⟩, ⟨"54A", "54", some 64⟩, ⟨"62", "61", some 72⟩, ⟨"66", "65", some 76⟩, ⟨"68", "67", some 78⟩, ⟨"69", "18D", some 22⟩, ⟨"69", "80", some 93⟩, ⟨"71", "80", some 93⟩, ⟨"72", "71", some 82⟩, ⟨"73", "80", some 93⟩, ⟨"73", "3", some 2⟩, ⟨"73", "28", some 34⟩, ⟨"73A", "73", some 84⟩, ⟨"76", "74", some 86⟩, ⟨"80A", "11", some 11⟩, ⟨"80A", "20", some 26⟩, ⟨"80A", "23", some 29⟩, ⟨"82", "27", some 33⟩, ⟨"83", "73", some 84⟩, ⟨"86", "11", some 11⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_46_rev

namespace act_2004_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩]
def doc : CompactAct := ⟨"act_2004_12_rev", 2004, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "40", some 40⟩, ⟨"2", "6", some 5⟩, ⟨"2", "10", some 9⟩, ⟨"2", "42", some 42⟩, ⟨"2", "30", some 30⟩, ⟨"2", "29", some 29⟩, ⟨"2", "14", some 13⟩, ⟨"2", "33", some 33⟩, ⟨"4", "1", some 0⟩, ⟨"11", "10", some 9⟩, ⟨"13", "39", some 39⟩, ⟨"22", "21", some 20⟩, ⟨"25", "16", some 15⟩, ⟨"26", "27", some 26⟩, ⟨"26", "21", some 20⟩, ⟨"27A", "21", some 20⟩, ⟨"27A", "28", some 28⟩, ⟨"35", "29", some 29⟩, ⟨"39", "27", some 26⟩, ⟨"39", "15", some 14⟩, ⟨"42", "2", some 1⟩, ⟨"44", "27", some 26⟩, ⟨"44", "36", some 36⟩, ⟨"45", "27", some 26⟩, ⟨"50", "41", some 41⟩, ⟨"51", "39", some 39⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"24", "1095", none⟩, ⟨"24", "127", none⟩, ⟨"24", "1094", none⟩, ⟨"25", "370", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2004_12_rev

namespace act_2006_33_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", false⟩, ⟨"20", true⟩]
def doc : CompactAct := ⟨"act_2006_33_rev", 2006, 33, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "2", some 1⟩, ⟨"6", "2", some 1⟩, ⟨"6", "3", some 2⟩, ⟨"6", "5", some 4⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_33_rev

namespace act_2007_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"17A", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"31A", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"45A", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩]
def doc : CompactAct := ⟨"act_2007_21_rev", 2007, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "13", some 12⟩, ⟨"2", "24", some 24⟩, ⟨"2", "36", some 37⟩, ⟨"2", "50", some 52⟩, ⟨"2", "23", some 23⟩, ⟨"2", "19", some 19⟩, ⟨"2", "62", some 64⟩, ⟨"2", "21", some 21⟩, ⟨"14", "15", some 14⟩, ⟨"15", "14", some 13⟩, ⟨"15", "16", some 15⟩, ⟨"21", "14", some 13⟩, ⟨"21", "22", some 22⟩, ⟨"22", "21", some 21⟩, ⟨"27", "15", some 14⟩, ⟨"27", "16", some 15⟩, ⟨"27", "26", some 26⟩, ⟨"28", "29", some 29⟩, ⟨"29", "30", some 30⟩, ⟨"35", "29", some 29⟩, ⟨"37", "29", some 29⟩, ⟨"38", "29", some 29⟩, ⟨"41", "30", some 30⟩, ⟨"41", "40", some 41⟩, ⟨"42", "43", some 44⟩, ⟨"43", "44", some 45⟩, ⟨"49", "43", some 44⟩, ⟨"51", "43", some 44⟩, ⟨"52", "43", some 44⟩, ⟨"55", "44", some 45⟩, ⟨"55", "54", some 56⟩, ⟨"57", "25", some 25⟩, ⟨"58", "26", some 26⟩, ⟨"61", "20", some 20⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_21_rev

namespace act_2009_41_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"2B", false⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"6C", true⟩, ⟨"7", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩]
def doc : CompactAct := ⟨"act_2009_41_rev", 2009, 41, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "1", some 0⟩, ⟨"2", "2", some 1⟩, ⟨"2A", "6", some 7⟩, ⟨"2A", "2", some 1⟩, ⟨"2A", "1", some 0⟩, ⟨"3", "2", some 1⟩, ⟨"4", "6", some 7⟩, ⟨"4", "2", some 1⟩, ⟨"5", "2", some 1⟩, ⟨"5", "4", some 5⟩, ⟨"6", "2", some 1⟩, ⟨"6A", "2", some 1⟩, ⟨"6A", "2A", some 2⟩, ⟨"6B", "6A", some 8⟩, ⟨"6C", "2A", some 2⟩, ⟨"9", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_41_rev

namespace act_2010_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"30A", true⟩, ⟨"30B", true⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"33A", true⟩, ⟨"34", false⟩, ⟨"34A", true⟩, ⟨"35", true⟩, ⟨"36", false⟩, ⟨"36A", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"38A", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"40A", true⟩, ⟨"40B", true⟩, ⟨"40C", true⟩, ⟨"40CA", true⟩, ⟨"40D", true⟩, ⟨"40DA", true⟩, ⟨"40E", true⟩, ⟨"40F", true⟩, ⟨"40G", true⟩, ⟨"40H", true⟩, ⟨"40I", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", false⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"57A", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"63A", true⟩, ⟨"63B", true⟩, ⟨"63C", true⟩, ⟨"63D", true⟩, ⟨"63E", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", false⟩, ⟨"101A", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"106A", false⟩, ⟨"106B", false⟩, ⟨"106C", false⟩, ⟨"106D", false⟩, ⟨"106E", false⟩, ⟨"106F", false⟩, ⟨"106G", false⟩, ⟨"106H", false⟩, ⟨"106I", false⟩, ⟨"106J", false⟩, ⟨"106K", false⟩, ⟨"106L", false⟩, ⟨"106M", false⟩, ⟨"106N", false⟩, ⟨"106O", false⟩, ⟨"106P", false⟩, ⟨"106Q", false⟩, ⟨"106R", false⟩, ⟨"106S", false⟩, ⟨"106T", false⟩, ⟨"106U", false⟩, ⟨"106V", false⟩, ⟨"106W", false⟩, ⟨"106X", false⟩, ⟨"106Y", false⟩, ⟨"106Z", true⟩, ⟨"106ZA", true⟩, ⟨"106ZB", true⟩, ⟨"106ZC", true⟩, ⟨"106ZD", true⟩, ⟨"107", false⟩, ⟨"107A", true⟩, ⟨"108", true⟩, ⟨"108A", true⟩, ⟨"108B", true⟩, ⟨"108C", true⟩, ⟨"108D", true⟩, ⟨"108E", true⟩, ⟨"108F", true⟩, ⟨"108G", true⟩, ⟨"108H", true⟩, ⟨"108I", true⟩, ⟨"109", true⟩, ⟨"109A", true⟩, ⟨"109B", true⟩, ⟨"109C", true⟩, ⟨"109D", true⟩, ⟨"109E", true⟩, ⟨"109F", true⟩, ⟨"109G", true⟩]
def sc_1 : Array CompactSec := #[⟨"109H", true⟩, ⟨"109I", true⟩, ⟨"109J", true⟩, ⟨"109K", true⟩, ⟨"109L", true⟩, ⟨"109M", true⟩, ⟨"109N", true⟩, ⟨"109O", true⟩, ⟨"109P", true⟩, ⟨"109Q", true⟩, ⟨"109R", true⟩, ⟨"109S", true⟩, ⟨"109T", true⟩, ⟨"109U", true⟩, ⟨"109V", true⟩, ⟨"109W", true⟩, ⟨"109X", true⟩, ⟨"109Y", true⟩, ⟨"109Z", true⟩, ⟨"109ZA", true⟩, ⟨"109ZB", true⟩, ⟨"109ZC", true⟩, ⟨"109ZD", true⟩, ⟨"109ZE", true⟩, ⟨"109ZF", true⟩, ⟨"109ZG", true⟩, ⟨"109ZH", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"114A", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩]
def doc : CompactAct := ⟨"act_2010_6_rev", 2010, 6, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"1", "4", some 3⟩, ⟨"3", "106ZC", some 158⟩, ⟨"7", "42", some 58⟩, ⟨"8", "7", some 6⟩, ⟨"9", "7", some 6⟩, ⟨"10", "7", some 6⟩, ⟨"11", "7", some 6⟩, ⟨"11", "8", some 7⟩, ⟨"11", "10", some 9⟩, ⟨"12", "8", some 7⟩, ⟨"13", "8", some 7⟩, ⟨"14", "8", some 7⟩, ⟨"15", "8", some 7⟩, ⟨"18", "17", some 16⟩, ⟨"18", "19", some 18⟩, ⟨"20", "17", some 16⟩, ⟨"21", "17", some 16⟩, ⟨"22", "17", some 16⟩, ⟨"23", "7", some 6⟩, ⟨"24", "30A", some 30⟩, ⟨"24", "25", some 24⟩, ⟨"24", "40A", some 46⟩, ⟨"24", "30B", some 31⟩, ⟨"24", "54", some 70⟩, ⟨"24", "62", some 79⟩, ⟨"25", "24", some 23⟩, ⟨"30", "26", some 25⟩, ⟨"30A", "54", some 70⟩, ⟨"30B", "33", some 34⟩, ⟨"30B", "35", some 38⟩, ⟨"30B", "30A", some 30⟩, ⟨"30B", "34A", some 37⟩, ⟨"33", "30B", some 31⟩, ⟨"33", "26", some 25⟩, ⟨"33", "35", some 38⟩, ⟨"33A", "33", some 34⟩, ⟨"33A", "35", some 38⟩, ⟨"33A", "37", some 41⟩, ⟨"34A", "33", some 34⟩, ⟨"34A", "30A", some 30⟩, ⟨"34A", "30B", some 31⟩, ⟨"35", "33", some 34⟩, ⟨"36A", "54", some 70⟩, ⟨"37", "35", some 38⟩, ⟨"37", "39", some 44⟩, ⟨"38A", "30B", some 31⟩, ⟨"39", "30B", some 31⟩, ⟨"40", "33", some 34⟩, ⟨"40E", "40C", some 48⟩, ⟨"40G", "40A", some 46⟩, ⟨"40H", "40DA", some 51⟩, ⟨"40H", "40E", some 52⟩, ⟨"40H", "40F", some 53⟩, ⟨"40H", "40G", some 54⟩, ⟨"40I", "40CA", some 49⟩, ⟨"40I", "40DA", some 51⟩, ⟨"40I", "40E", some 52⟩, ⟨"40I", "40F", some 53⟩, ⟨"40I", "40G", some 54⟩, ⟨"42", "33", some 34⟩, ⟨"42", "17", some 16⟩, ⟨"42", "46", some 62⟩, ⟨"44", "42", some 58⟩, ⟨"50", "49", some 65⟩, ⟨"50", "17", some 16⟩, ⟨"51", "49", some 65⟩, ⟨"51", "54", some 70⟩, ⟨"52", "49", some 65⟩, ⟨"53", "49", some 65⟩, ⟨"55", "38", some 42⟩, ⟨"55", "33", some 34⟩, ⟨"55", "72", some 94⟩, ⟨"55", "103", some 126⟩, ⟨"57", "49", some 65⟩, ⟨"57", "42", some 58⟩, ⟨"57A", "57", some 73⟩, ⟨"60", "61", some 78⟩, ⟨"61", "60", some 77⟩, ⟨"63A", "25", some 24⟩, ⟨"63D", "63B", some 82⟩, ⟨"68", "67", some 89⟩, ⟨"68", "77", some 99⟩, ⟨"68", "78", some 100⟩, ⟨"69", "67", some 89⟩, ⟨"70", "67", some 89⟩, ⟨"76", "78", some 100⟩, ⟨"78", "75", some 97⟩, ⟨"79", "78", some 100⟩, ⟨"80", "77", some 99⟩, ⟨"80", "78", some 100⟩, ⟨"80", "79", some 101⟩, ⟨"84", "88", some 110⟩, ⟨"84", "94", some 116⟩, ⟨"84", "104", some 127⟩, ⟨"84", "106", some 129⟩, ⟨"86", "111", some 208⟩, ⟨"88", "89", some 111⟩, ⟨"88", "92", some 114⟩, ⟨"89", "88", some 110⟩, ⟨"89", "94", some 116⟩, ⟨"89", "95", some 117⟩, ⟨"89", "98", some 120⟩, ⟨"89", "106", some 129⟩, ⟨"91", "100", some 122⟩, ⟨"91", "92", some 114⟩, ⟨"92", "89", some 111⟩, ⟨"92", "100", some 122⟩, ⟨"93", "100", some 122⟩, ⟨"98", "97", some 119⟩, ⟨"98", "100", some 122⟩, ⟨"99", "96", some 118⟩, ⟨"99", "98", some 120⟩, ⟨"100", "89", some 111⟩, ⟨"100", "92", some 114⟩, ⟨"100", "90", some 112⟩, ⟨"100", "93", some 115⟩, ⟨"100", "97", some 119⟩, ⟨"100", "98", some 120⟩, ⟨"103", "72", some 94⟩, ⟨"103", "78", some 100⟩, ⟨"103", "79", some 101⟩, ⟨"103", "80", some 102⟩, ⟨"104", "105", some 128⟩, ⟨"106", "55", some 71⟩, ⟨"106ZA", "106Z", some 155⟩, ⟨"106ZD", "106ZA", some 156⟩, ⟨"108", "109", some 172⟩, ⟨"108A", "24", some 23⟩, ⟨"108A", "25", some 24⟩, ⟨"108B", "108D", some 166⟩, ⟨"108B", "108G", some 169⟩, ⟨"108C", "108D", some 166⟩, ⟨"108C", "108G", some 169⟩, ⟨"108D", "108B", some 164⟩, ⟨"108D", "108C", some 165⟩, ⟨"108E", "108B", some 164⟩, ⟨"108G", "108C", some 165⟩, ⟨"108I", "108B", some 164⟩, ⟨"109B", "109C", some 175⟩, ⟨"109C", "109B", some 174⟩, ⟨"109D", "109E", some 177⟩, ⟨"109G", "109R", some 190⟩, ⟨"109G", "109I", some 181⟩, ⟨"109G", "109U", some 193⟩, ⟨"109G", "109O", some 187⟩, ⟨"109G", "109N", some 186⟩, ⟨"109G", "109ZA", some 199⟩, ⟨"109G", "109P", some 188⟩, ⟨"109G", "72", some 94⟩, ⟨"109G", "109H", some 180⟩, ⟨"109G", "67", some 89⟩, ⟨"109G", "95", some 117⟩, ⟨"109H", "72", some 94⟩, ⟨"109H", "78", some 100⟩, ⟨"109H", "79", some 101⟩, ⟨"109H", "80", some 102⟩, ⟨"109K", "109U", some 193⟩, ⟨"109M", "109O", some 187⟩, ⟨"109O", "109M", some 185⟩, ⟨"109P", "109Q", some 189⟩, ⟨"109R", "109Q", some 189⟩, ⟨"109T", "109R", some 190⟩, ⟨"109T", "109K", some 183⟩, ⟨"109T", "109V", some 194⟩, ⟨"109U", "109T", some 192⟩, ⟨"109U", "109ZB", some 200⟩, ⟨"109U", "109ZC", some 201⟩, ⟨"109U", "109Z", some 198⟩, ⟨"109U", "109ZA", some 199⟩, ⟨"109U", "109Y", some 197⟩, ⟨"109V", "109T", some 192⟩, ⟨"109V", "109M", some 185⟩, ⟨"109V", "109ZH", some 206⟩, ⟨"109W", "109ZB", some 200⟩, ⟨"109W", "109ZC", some 201⟩, ⟨"109X", "109U", some 193⟩, ⟨"109X", "109ZB", some 200⟩, ⟨"109X", "109ZC", some 201⟩, ⟨"109Y", "109ZB", some 200⟩, ⟨"109Y", "109ZC", some 201⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"109Y", "109W", some 195⟩, ⟨"109Z", "109M", some 185⟩, ⟨"109ZA", "71", some 93⟩, ⟨"109ZA", "109ZB", some 200⟩, ⟨"109ZA", "109ZC", some 201⟩, ⟨"109ZB", "109U", some 193⟩, ⟨"109ZB", "109X", some 196⟩, ⟨"109ZB", "109ZC", some 201⟩, ⟨"109ZB", "109T", some 192⟩, ⟨"109ZC", "109ZB", some 200⟩, ⟨"109ZC", "109Z", some 198⟩, ⟨"109ZC", "109ZA", some 199⟩, ⟨"109ZD", "109U", some 193⟩, ⟨"109ZE", "109U", some 193⟩, ⟨"109ZG", "109Y", some 197⟩, ⟨"109ZH", "109K", some 183⟩, ⟨"110", "100", some 122⟩, ⟨"114A", "30B", some 31⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"35", "36", some 39⟩, ⟨"55", "32", some 33⟩, ⟨"84", "101", some 123⟩, ⟨"100", "101", some 123⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"114A", "33AQ", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2010_6_rev

namespace act_2010_7_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩]
def doc : CompactAct := ⟨"act_2010_7_rev", 2010, 7, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"3", "2", some 1⟩, ⟨"4", "2", some 1⟩, ⟨"4", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_7_rev

namespace act_2010_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", false⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"58A", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"63A", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"91A", true⟩, ⟨"91B", true⟩, ⟨"91C", true⟩, ⟨"91D", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"152A", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩]
def sc_1 : Array CompactSec := #[⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩]
def doc : CompactAct := ⟨"act_2010_21_rev", 2010, 21, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"3", "84", some 86⟩, ⟨"3", "36", some 36⟩, ⟨"3", "33", some 33⟩, ⟨"3", "34", some 34⟩, ⟨"3", "94", some 100⟩, ⟨"3", "73", some 75⟩, ⟨"3", "81", some 83⟩, ⟨"3", "103", some 109⟩, ⟨"3", "40", some 40⟩, ⟨"3", "6", some 5⟩, ⟨"3", "44", some 44⟩, ⟨"3", "126", some 132⟩, ⟨"3", "91A", some 94⟩, ⟨"3", "90", some 92⟩, ⟨"3", "37", some 37⟩, ⟨"5", "4", some 3⟩, ⟨"5", "37", some 37⟩, ⟨"5", "39", some 39⟩, ⟨"17", "16", some 15⟩, ⟨"17", "18", some 17⟩, ⟨"18", "17", some 16⟩, ⟨"20", "37", some 37⟩, ⟨"20", "40", some 40⟩, ⟨"21", "20", some 20⟩, ⟨"27", "31", some 31⟩, ⟨"29", "27", some 27⟩, ⟨"29", "28", some 28⟩, ⟨"31", "26", some 26⟩, ⟨"32", "20", some 20⟩, ⟨"32", "26", some 26⟩, ⟨"33", "90", some 92⟩, ⟨"33", "81", some 83⟩, ⟨"34", "90", some 92⟩, ⟨"35", "37", some 37⟩, ⟨"36", "39", some 39⟩, ⟨"37", "81", some 83⟩, ⟨"37", "39", some 39⟩, ⟨"38", "37", some 37⟩, ⟨"39", "37", some 37⟩, ⟨"39", "40", some 40⟩, ⟨"40", "81", some 83⟩, ⟨"40", "37", some 37⟩, ⟨"40", "39", some 39⟩, ⟨"40", "33", some 33⟩, ⟨"40", "21", some 21⟩, ⟨"43", "53", some 53⟩, ⟨"52", "53", some 53⟩, ⟨"53", "54", some 54⟩, ⟨"53", "43", some 43⟩, ⟨"53", "23", some 23⟩, ⟨"53", "44", some 44⟩, ⟨"54", "53", some 53⟩, ⟨"55", "54", some 54⟩, ⟨"56", "54", some 54⟩, ⟨"57", "3", some 2⟩, ⟨"57", "81", some 83⟩, ⟨"57", "90", some 92⟩, ⟨"57", "58", some 58⟩, ⟨"58", "58A", some 59⟩, ⟨"58", "57", some 57⟩, ⟨"58A", "58", some 58⟩, ⟨"58A", "57", some 57⟩, ⟨"60", "58A", some 59⟩, ⟨"61", "58A", some 59⟩, ⟨"63", "40", some 40⟩, ⟨"63A", "63", some 64⟩, ⟨"63A", "41", some 41⟩, ⟨"65", "64", some 66⟩, ⟨"67", "37", some 37⟩, ⟨"67", "39", some 39⟩, ⟨"68", "31", some 31⟩, ⟨"68", "54", some 54⟩, ⟨"69", "31", some 31⟩, ⟨"69", "54", some 54⟩, ⟨"76", "64", some 66⟩, ⟨"77", "37", some 37⟩, ⟨"77", "39", some 39⟩, ⟨"78", "31", some 31⟩, ⟨"78", "54", some 54⟩, ⟨"79", "31", some 31⟩, ⟨"79", "54", some 54⟩, ⟨"84", "7", some 6⟩, ⟨"86", "85", some 87⟩, ⟨"88", "86", some 88⟩, ⟨"90", "81", some 83⟩, ⟨"90", "7", some 6⟩, ⟨"90", "57", some 57⟩, ⟨"90", "92", some 98⟩, ⟨"90", "152", some 158⟩, ⟨"91A", "152A", some 159⟩, ⟨"91D", "91A", some 94⟩, ⟨"91D", "90", some 92⟩, ⟨"92", "90", some 92⟩, ⟨"96", "66", some 68⟩, ⟨"96", "91A", some 94⟩, ⟨"106", "105", some 111⟩, ⟨"110", "108", some 114⟩, ⟨"110", "107", some 113⟩, ⟨"111", "96", some 102⟩, ⟨"111", "107", some 113⟩, ⟨"113", "124", some 130⟩, ⟨"114", "113", some 119⟩, ⟨"114", "124", some 130⟩, ⟨"117", "108", some 114⟩, ⟨"117", "110", some 116⟩, ⟨"123", "137", some 143⟩, ⟨"125", "4", some 3⟩, ⟨"125", "5", some 4⟩, ⟨"126", "127", some 133⟩, ⟨"127", "4", some 3⟩, ⟨"127", "5", some 4⟩, ⟨"128", "130", some 136⟩, ⟨"128", "151", some 157⟩, ⟨"128", "127", some 133⟩, ⟨"128", "129", some 135⟩, ⟨"129", "128", some 134⟩, ⟨"130", "151", some 157⟩, ⟨"135", "132", some 138⟩, ⟨"147", "13", some 12⟩, ⟨"147", "14", some 13⟩, ⟨"147", "15", some 14⟩, ⟨"147", "44", some 44⟩, ⟨"147", "125", some 131⟩, ⟨"147", "145", some 151⟩, ⟨"147", "146", some 152⟩, ⟨"147", "82", some 84⟩, ⟨"147", "133", some 139⟩, ⟨"147", "46", some 46⟩, ⟨"147", "90", some 92⟩, ⟨"147", "144", some 150⟩, ⟨"148", "147", some 153⟩, ⟨"151", "150", some 156⟩, ⟨"151", "127", some 133⟩, ⟨"152", "150", some 156⟩, ⟨"152A", "150", some 156⟩, ⟨"153", "150", some 156⟩, ⟨"154", "150", some 156⟩, ⟨"154", "70", some 72⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_21_rev

namespace act_2010_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩]
def doc : CompactAct := ⟨"act_2010_27_rev", 2010, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"7", "8", some 7⟩, ⟨"7", "18", some 17⟩, ⟨"7", "10", some 9⟩, ⟨"9", "13", some 12⟩, ⟨"10", "8", some 7⟩, ⟨"10", "9", some 8⟩, ⟨"12", "8", some 7⟩, ⟨"13", "10", some 9⟩, ⟨"13", "8", some 7⟩, ⟨"16", "15", some 14⟩, ⟨"16", "10", some 9⟩, ⟨"17", "15", some 14⟩, ⟨"17", "10", some 9⟩, ⟨"18", "15", some 14⟩, ⟨"22", "10", some 9⟩, ⟨"23", "24", some 23⟩, ⟨"24", "23", some 22⟩, ⟨"24", "10", some 9⟩, ⟨"25", "23", some 22⟩, ⟨"26", "23", some 22⟩, ⟨"30", "23", some 22⟩, ⟨"35", "34", some 33⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_27_rev

namespace act_2011_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩]
def doc : CompactAct := ⟨"act_2011_2_rev", 2011, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "2", some 1⟩, ⟨"1", "14", some 13⟩, ⟨"2", "1", some 0⟩, ⟨"2", "14", some 13⟩, ⟨"5", "4", some 3⟩, ⟨"5", "3", some 2⟩, ⟨"10", "1", some 0⟩, ⟨"10", "24", some 23⟩, ⟨"11", "3", some 2⟩, ⟨"12", "3", some 2⟩, ⟨"12", "24", some 23⟩, ⟨"14", "2", some 1⟩, ⟨"15", "14", some 13⟩, ⟨"15", "24", some 23⟩, ⟨"19", "24", some 23⟩, ⟨"20", "2", some 1⟩, ⟨"20", "19", some 18⟩, ⟨"21", "18", some 17⟩, ⟨"21", "19", some 18⟩, ⟨"22", "18", some 17⟩, ⟨"22", "19", some 18⟩, ⟨"23", "3", some 2⟩, ⟨"24", "25", some 24⟩, ⟨"25", "24", some 23⟩, ⟨"26", "24", some 23⟩, ⟨"27", "24", some 23⟩, ⟨"27", "28", some 27⟩, ⟨"28", "27", some 26⟩, ⟨"28", "24", some 23⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2011_2_rev

namespace act_2011_41_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"51A", true⟩, ⟨"52", true⟩, ⟨"52A", true⟩, ⟨"52B", true⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"56A", true⟩, ⟨"57", true⟩, ⟨"57A", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"63A", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"68A", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"103A", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"106A", true⟩, ⟨"107", true⟩, ⟨"108", true⟩]
def doc : CompactAct := ⟨"act_2011_41_rev", 2011, 41, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "4", some 3⟩, ⟨"2", "55", some 58⟩, ⟨"2", "38", some 37⟩, ⟨"2", "56", some 59⟩, ⟨"2", "6", some 5⟩, ⟨"2", "46", some 45⟩, ⟨"2", "28", some 27⟩, ⟨"2", "52", some 52⟩, ⟨"2", "24", some 23⟩, ⟨"2", "61", some 66⟩, ⟨"2", "56A", some 60⟩, ⟨"2", "89", some 96⟩, ⟨"2", "47", some 46⟩, ⟨"2", "51", some 50⟩, ⟨"2", "73", some 80⟩, ⟨"2", "79", some 86⟩, ⟨"2", "81", some 88⟩, ⟨"2", "13", some 12⟩, ⟨"6", "4", some 3⟩, ⟨"6", "22", some 21⟩, ⟨"6", "79", some 86⟩, ⟨"6", "2", some 1⟩, ⟨"6", "76", some 83⟩, ⟨"13", "41", some 40⟩, ⟨"13", "4", some 3⟩, ⟨"16", "17", some 16⟩, ⟨"18", "22", some 21⟩, ⟨"20", "11", some 10⟩, ⟨"22", "6", some 5⟩, ⟨"23", "22", some 21⟩, ⟨"24", "57A", some 62⟩, ⟨"24", "63", some 68⟩, ⟨"24", "13", some 12⟩, ⟨"27", "28", some 27⟩, ⟨"28", "4", some 3⟩, ⟨"29", "4", some 3⟩, ⟨"33", "32", some 31⟩, ⟨"38", "46", some 45⟩, ⟨"38", "85", some 92⟩, ⟨"41", "39", some 38⟩, ⟨"42", "43", some 42⟩, ⟨"43", "42", some 41⟩, ⟨"44", "39", some 38⟩, ⟨"44", "52B", some 54⟩, ⟨"45", "41", some 40⟩, ⟨"50", "52", some 52⟩, ⟨"52", "48", some 47⟩, ⟨"52B", "38", some 37⟩, ⟨"53A", "48", some 47⟩, ⟨"55", "57A", some 62⟩, ⟨"55", "69", some 76⟩, ⟨"55", "58", some 63⟩, ⟨"55", "4", some 3⟩, ⟨"56A", "55", some 58⟩, ⟨"56A", "2", some 1⟩, ⟨"56A", "64", some 70⟩, ⟨"57", "13", some 12⟩, ⟨"57", "64", some 70⟩, ⟨"57A", "61", some 66⟩, ⟨"59", "60", some 65⟩, ⟨"59", "15", some 14⟩, ⟨"59", "61", some 66⟩, ⟨"60", "14", some 13⟩, ⟨"61", "57A", some 62⟩, ⟨"61", "59", some 64⟩, ⟨"61", "55", some 58⟩, ⟨"62", "61", some 66⟩, ⟨"63", "61", some 66⟩, ⟨"63", "62", some 67⟩, ⟨"67", "55", some 58⟩, ⟨"67", "65", some 71⟩, ⟨"68", "65", some 71⟩, ⟨"68", "69", some 76⟩, ⟨"69", "70", some 77⟩, ⟨"69", "67", some 73⟩, ⟨"69", "65", some 71⟩, ⟨"69", "55", some 58⟩, ⟨"70", "69", some 76⟩, ⟨"70", "55", some 58⟩, ⟨"71", "69", some 76⟩, ⟨"71", "73", some 80⟩, ⟨"72", "69", some 76⟩, ⟨"72", "73", some 80⟩, ⟨"72", "74", some 81⟩, ⟨"73", "69", some 76⟩, ⟨"74", "73", some 80⟩, ⟨"74", "69", some 76⟩, ⟨"75", "73", some 80⟩, ⟨"75", "74", some 81⟩, ⟨"76", "73", some 80⟩, ⟨"76", "43", some 42⟩, ⟨"77", "39", some 38⟩, ⟨"77", "78", some 85⟩, ⟨"78", "77", some 84⟩, ⟨"79", "81", some 88⟩, ⟨"80", "81", some 88⟩, ⟨"80", "76", some 83⟩, ⟨"80", "79", some 86⟩, ⟨"81", "79", some 86⟩, ⟨"81", "80", some 87⟩, ⟨"82", "67", some 73⟩, ⟨"83", "82", some 89⟩, ⟨"83", "73", some 80⟩, ⟨"84", "7", some 6⟩, ⟨"85", "86", some 93⟩, ⟨"85", "4", some 3⟩, ⟨"86", "85", some 92⟩, ⟨"87", "88", some 95⟩, ⟨"88", "87", some 94⟩, ⟨"91", "15", some 14⟩, ⟨"102", "68", some 74⟩, ⟨"105", "38", some 37⟩, ⟨"108", "108", some 117⟩, ⟨"108", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2011_41_rev

namespace act_2012_3_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩]
def doc : CompactAct := ⟨"act_2012_3_rev", 2012, 3, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2012_3_rev

namespace act_2012_30_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩]
def doc : CompactAct := ⟨"act_2012_30_rev", 2012, 30, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2012_30_rev

namespace act_2013_46_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩]
def doc : CompactAct := ⟨"act_2013_46_rev", 2013, 46, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"11", "7", some 6⟩, ⟨"11", "8", some 7⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2013_46_rev

namespace act_2014_3_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_2014_3_rev", 2014, 3, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2014_3_rev

namespace act_2019_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩]
def doc : CompactAct := ⟨"act_2019_27_rev", 2019, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"2", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2019_27_rev

namespace act_2020_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩]
def sc_1 : Array CompactSec := #[⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩]
def doc : CompactAct := ⟨"act_2020_16_rev", 2020, 16, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2020_16_rev

namespace act_2024_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩]
def doc : CompactAct := ⟨"act_2024_20_rev", 2024, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "69", some 68⟩, ⟨"2", "8", some 7⟩, ⟨"2", "57", some 56⟩, ⟨"2", "47", some 46⟩, ⟨"2", "59", some 58⟩, ⟨"2", "50", some 49⟩, ⟨"2", "53", some 52⟩, ⟨"2", "68", some 67⟩, ⟨"2", "49", some 48⟩, ⟨"2", "55", some 54⟩, ⟨"2", "32", some 31⟩, ⟨"2", "60", some 59⟩, ⟨"6", "10", some 9⟩, ⟨"6", "25", some 24⟩, ⟨"6", "18", some 17⟩, ⟨"6", "7", some 6⟩, ⟨"10", "37", some 36⟩, ⟨"10", "38", some 37⟩, ⟨"12", "11", some 10⟩, ⟨"13", "21", some 20⟩, ⟨"16", "15", some 14⟩, ⟨"18", "32", some 31⟩, ⟨"18", "68", some 67⟩, ⟨"19", "68", some 67⟩, ⟨"22", "16", some 15⟩, ⟨"22", "23", some 22⟩, ⟨"23", "31", some 30⟩, ⟨"37", "9", some 8⟩, ⟨"43", "50", some 49⟩, ⟨"43", "53", some 52⟩, ⟨"43", "61", some 60⟩, ⟨"43", "80", some 79⟩, ⟨"44", "45", some 44⟩, ⟨"44", "10", some 9⟩, ⟨"44", "18", some 17⟩, ⟨"44", "19", some 18⟩, ⟨"44", "68", some 67⟩, ⟨"44", "32", some 31⟩, ⟨"44", "105", some 104⟩, ⟨"44", "35", some 34⟩, ⟨"45", "44", some 43⟩, ⟨"47", "51", some 50⟩, ⟨"47", "54", some 53⟩, ⟨"47", "61", some 60⟩, ⟨"49", "50", some 49⟩, ⟨"51", "52", some 51⟩, ⟨"52", "51", some 50⟩, ⟨"53", "114", some 113⟩, ⟨"54", "50", some 49⟩, ⟨"54", "55", some 54⟩, ⟨"56", "50", some 49⟩, ⟨"56", "53", some 52⟩, ⟨"57", "62", some 61⟩, ⟨"58", "61", some 60⟩, ⟨"58", "60", some 59⟩, ⟨"63", "54", some 53⟩, ⟨"65", "58", some 57⟩, ⟨"65", "56", some 55⟩, ⟨"67", "69", some 68⟩, ⟨"67", "68", some 67⟩, ⟨"71", "70", some 69⟩, ⟨"72", "35", some 34⟩, ⟨"72", "70", some 69⟩, ⟨"73", "70", some 69⟩, ⟨"73", "71", some 70⟩, ⟨"74", "75", some 74⟩, ⟨"76", "63", some 62⟩, ⟨"76", "72", some 71⟩, ⟨"76", "35", some 34⟩, ⟨"78", "82", some 81⟩, ⟨"78", "86", some 85⟩, ⟨"82", "35", some 34⟩, ⟨"83", "82", some 81⟩, ⟨"83", "80", some 79⟩, ⟨"84", "82", some 81⟩, ⟨"85", "114", some 113⟩, ⟨"86", "85", some 84⟩, ⟨"86", "114", some 113⟩, ⟨"86", "116", some 115⟩, ⟨"86", "35", some 34⟩, ⟨"86", "72", some 71⟩, ⟨"87", "86", some 85⟩, ⟨"87", "80", some 79⟩, ⟨"89", "94", some 93⟩, ⟨"89", "83", some 82⟩, ⟨"89", "84", some 83⟩, ⟨"89", "100", some 99⟩, ⟨"89", "90", some 89⟩, ⟨"90", "82", some 81⟩, ⟨"90", "86", some 85⟩, ⟨"91", "90", some 89⟩, ⟨"92", "91", some 90⟩, ⟨"92", "83", some 82⟩, ⟨"92", "84", some 83⟩, ⟨"93", "91", some 90⟩, ⟨"93", "92", some 91⟩, ⟨"93", "35", some 34⟩, ⟨"94", "93", some 92⟩, ⟨"94", "91", some 90⟩, ⟨"94", "92", some 91⟩, ⟨"94", "90", some 89⟩, ⟨"94", "97", some 96⟩, ⟨"96", "93", some 92⟩, ⟨"97", "93", some 92⟩, ⟨"97", "35", some 34⟩, ⟨"97", "80", some 79⟩, ⟨"98", "93", some 92⟩, ⟨"98", "97", some 96⟩, ⟨"99", "92", some 91⟩, ⟨"99", "93", some 92⟩, ⟨"99", "94", some 93⟩, ⟨"99", "97", some 96⟩, ⟨"101", "103", some 102⟩, ⟨"101", "91", some 90⟩, ⟨"104", "102", some 101⟩, ⟨"104", "50", some 49⟩, ⟨"104", "58", some 57⟩, ⟨"111", "112", some 111⟩, ⟨"113", "115", some 114⟩, ⟨"113", "116", some 115⟩, ⟨"113", "114", some 113⟩, ⟨"114", "50", some 49⟩, ⟨"114", "51", some 50⟩, ⟨"114", "53", some 52⟩, ⟨"114", "55", some 54⟩, ⟨"114", "85", some 84⟩, ⟨"114", "118", some 117⟩, ⟨"114", "116", some 115⟩, ⟨"115", "116", some 115⟩, ⟨"116", "114", some 113⟩, ⟨"116", "118", some 117⟩, ⟨"116", "117", some 116⟩, ⟨"117", "116", some 115⟩, ⟨"118", "114", some 113⟩, ⟨"120", "121", some 120⟩, ⟨"120", "123", some 122⟩, ⟨"120", "124", some 123⟩, ⟨"120", "53", some 52⟩, ⟨"120", "54", some 53⟩, ⟨"120", "62", some 61⟩, ⟨"124", "50", some 49⟩, ⟨"129", "127", some 126⟩, ⟨"131", "59", some 58⟩, ⟨"131", "138", some 137⟩, ⟨"132", "24", some 23⟩, ⟨"132", "122", some 121⟩, ⟨"137", "136", some 135⟩, ⟨"139", "138", some 137⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2024_20_rev

end IeLaw.RevisedCorpus.Shard18
