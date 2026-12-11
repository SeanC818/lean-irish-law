import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard19 (Generated) — 34 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard19
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1933_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"1AA", true⟩, ⟨"1B", true⟩, ⟨"1C", true⟩, ⟨"1D", true⟩, ⟨"1E", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"3AA", true⟩, ⟨"3B", true⟩, ⟨"3BA", true⟩, ⟨"3C", true⟩, ⟨"3CA", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"13AA", true⟩, ⟨"13B", true⟩, ⟨"13C", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"16B", true⟩, ⟨"17", false⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"19B", true⟩, ⟨"19C", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"21B", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_1933_12_rev", 1933, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "13A", some 25⟩, ⟨"1", "19A", some 38⟩, ⟨"1", "19C", some 40⟩, ⟨"1AA", "1", some 0⟩, ⟨"1E", "1B", some 3⟩, ⟨"1E", "2", some 7⟩, ⟨"1E", "3", some 8⟩, ⟨"1E", "13AA", some 26⟩, ⟨"3A", "3B", some 11⟩, ⟨"3A", "3C", some 13⟩, ⟨"3AA", "1AA", some 2⟩, ⟨"3BA", "1AA", some 2⟩, ⟨"10", "1B", some 3⟩, ⟨"13A", "18A", some 36⟩, ⟨"13A", "21A", some 43⟩, ⟨"13A", "19A", some 38⟩, ⟨"13A", "19C", some 40⟩, ⟨"13AA", "13A", some 25⟩, ⟨"13B", "13A", some 25⟩, ⟨"16A", "3A", some 9⟩, ⟨"16B", "3AA", some 10⟩, ⟨"18A", "2", some 7⟩, ⟨"18A", "3", some 8⟩, ⟨"18A", "10", some 21⟩, ⟨"18A", "13", some 24⟩, ⟨"19A", "19A", some 38⟩, ⟨"19A", "13A", some 25⟩, ⟨"19B", "13A", some 25⟩, ⟨"19B", "19A", some 38⟩, ⟨"21B", "21A", some 43⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"18A", "9", some 20⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1933_12_rev

namespace act_1946_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", false⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"33A", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"41A", true⟩, ⟨"42", true⟩, ⟨"42A", true⟩, ⟨"42B", true⟩, ⟨"42C", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"45A", true⟩, ⟨"45B", true⟩, ⟨"45C", false⟩, ⟨"45D", false⟩, ⟨"45E", false⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"48A", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", false⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", false⟩, ⟨"65", true⟩, ⟨"66", false⟩, ⟨"67", false⟩, ⟨"68", true⟩, ⟨"69", false⟩, ⟨"70", true⟩, ⟨"71", false⟩, ⟨"72", false⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩]
def doc : CompactAct := ⟨"act_1946_26_rev", 1946, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"19", "6", some 5⟩, ⟨"25", "27", some 26⟩, ⟨"27", "33A", some 33⟩, ⟨"28", "27", some 26⟩, ⟨"29", "27", some 26⟩, ⟨"39", "38", some 38⟩, ⟨"40", "38", some 38⟩, ⟨"40", "39", some 39⟩, ⟨"40", "36", some 36⟩, ⟨"42A", "42B", some 45⟩, ⟨"42B", "42A", some 44⟩, ⟨"45B", "45A", some 50⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1946_26_rev

namespace act_1957_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", false⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", false⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"48A", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩]
def doc : CompactAct := ⟨"act_1957_6_rev", 1957, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "10", some 9⟩, ⟨"12", "26", some 26⟩, ⟨"45", "71", some 72⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"45", "111", none⟩, ⟨"45", "111A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1957_6_rev

namespace act_1961_39_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"7B", true⟩, ⟨"7C", true⟩, ⟨"7D", true⟩, ⟨"8", true⟩, ⟨"8A", false⟩, ⟨"8B", false⟩, ⟨"8C", false⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", false⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"20A", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"22A", false⟩, ⟨"22B", false⟩, ⟨"23", false⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"26", true⟩, ⟨"26A", true⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"32A", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"34A", false⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"36A", false⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", false⟩, ⟨"45", true⟩, ⟨"45A", true⟩, ⟨"46", true⟩, ⟨"46A", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", false⟩, ⟨"61", true⟩, ⟨"62", true⟩]
def doc : CompactAct := ⟨"act_1961_39_rev", 1961, 39, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5", "45A", some 60⟩, ⟨"7", "1", some 0⟩, ⟨"7D", "7A", some 7⟩, ⟨"13", "33", some 45⟩, ⟨"17", "45A", some 60⟩, ⟨"26A", "34", some 46⟩, ⟨"29", "45A", some 60⟩, ⟨"30", "15", some 21⟩, ⟨"32", "21", some 28⟩, ⟨"32", "22", some 29⟩, ⟨"33", "51", some 67⟩, ⟨"37", "5", some 4⟩, ⟨"38", "6", some 5⟩, ⟨"46A", "46", some 61⟩, ⟨"47", "26", some 36⟩, ⟨"48", "19", some 25⟩, ⟨"48", "11", some 17⟩, ⟨"55", "10", some 16⟩, ⟨"55", "48", some 64⟩, ⟨"55", "9", some 15⟩, ⟨"58", "57", some 73⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"20", "16", some 22⟩, ⟨"55", "4", some 3⟩, ⟨"58", "4", some 3⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"7", "1A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1961_39_rev

namespace act_1964_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"27B", true⟩, ⟨"27C", true⟩, ⟨"28", true⟩, ⟨"29", true⟩]
def doc : CompactAct := ⟨"act_1964_1_rev", 1964, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"9", "4", some 3⟩, ⟨"25", "28", some 30⟩, ⟨"28", "3", some 2⟩, ⟨"28", "14", some 13⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"26", "112", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1964_1_rev

namespace act_1967_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4B", true⟩, ⟨"4C", true⟩, ⟨"4D", true⟩, ⟨"4E", true⟩, ⟨"4F", true⟩, ⟨"4G", true⟩, ⟨"4H", true⟩, ⟨"4I", true⟩, ⟨"4J", true⟩, ⟨"4K", true⟩, ⟨"4L", true⟩, ⟨"4M", true⟩, ⟨"4N", true⟩, ⟨"4O", true⟩, ⟨"4P", true⟩, ⟨"4Q", true⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", false⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", false⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", false⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", false⟩, ⟨"38", true⟩]
def doc : CompactAct := ⟨"act_1967_12_rev", 1967, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"4", "13", some 29⟩, ⟨"4A", "13", some 29⟩, ⟨"4A", "4B", some 5⟩, ⟨"4C", "4B", some 5⟩, ⟨"4C", "4F", some 9⟩, ⟨"4D", "4B", some 5⟩, ⟨"4E", "4F", some 9⟩, ⟨"4F", "4B", some 5⟩, ⟨"4G", "4F", some 9⟩, ⟨"4G", "4E", some 8⟩, ⟨"4H", "4Q", some 20⟩, ⟨"4J", "4E", some 8⟩, ⟨"4N", "4B", some 5⟩, ⟨"4Q", "4O", some 18⟩, ⟨"13", "4B", some 5⟩, ⟨"23", "22", some 38⟩, ⟨"28", "29", some 45⟩, ⟨"29", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"4C", "7", some 23⟩, ⟨"4G", "16", some 32⟩, ⟨"13", "7", some 23⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"13", "71", none⟩, ⟨"29", "71", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1967_12_rev

namespace act_1967_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"32A", true⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"39A", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", false⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩]
def doc : CompactAct := ⟨"act_1967_21_rev", 1967, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "11", some 10⟩, ⟨"2", "19", some 19⟩, ⟨"2", "29", some 29⟩, ⟨"2", "7", some 6⟩, ⟨"2", "47", some 49⟩, ⟨"2", "39", some 40⟩, ⟨"2", "30", some 30⟩, ⟨"4", "47", some 49⟩, ⟨"4", "20", some 20⟩, ⟨"5", "4", some 3⟩, ⟨"6", "12", some 11⟩, ⟨"6", "18", some 18⟩, ⟨"8", "7", some 6⟩, ⟨"8", "12", some 11⟩, ⟨"9", "7", some 6⟩, ⟨"12A", "12", some 11⟩, ⟨"13", "12", some 11⟩, ⟨"14", "17", some 17⟩, ⟨"16", "7", some 6⟩, ⟨"17", "36", some 37⟩, ⟨"18", "12", some 11⟩, ⟨"18", "13", some 13⟩, ⟨"19", "12", some 11⟩, ⟨"20", "9", some 8⟩, ⟨"20", "15", some 15⟩, ⟨"21", "9", some 8⟩, ⟨"21", "7", some 6⟩, ⟨"21", "20", some 20⟩, ⟨"23", "19", some 19⟩, ⟨"23", "7", some 6⟩, ⟨"23", "32", some 32⟩, ⟨"24", "39", some 40⟩, ⟨"25", "19", some 19⟩, ⟨"29", "19", some 19⟩, ⟨"29", "17", some 17⟩, ⟨"29", "12", some 11⟩, ⟨"30", "12", some 11⟩, ⟨"31", "9", some 8⟩, ⟨"32", "19", some 19⟩, ⟨"32", "29", some 29⟩, ⟨"32A", "7", some 6⟩, ⟨"32A", "19", some 19⟩, ⟨"32A", "41", some 43⟩, ⟨"36", "32", some 32⟩, ⟨"38", "29", some 29⟩, ⟨"38", "32", some 32⟩, ⟨"38", "32A", some 33⟩, ⟨"39", "38", some 39⟩, ⟨"39", "41", some 43⟩, ⟨"41", "39", some 40⟩, ⟨"42", "4", some 3⟩, ⟨"45", "53", some 55⟩, ⟨"46", "4", some 3⟩, ⟨"47", "4", some 3⟩, ⟨"56", "39", some 40⟩, ⟨"56", "40", some 42⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"42", "285", none⟩, ⟨"44", "115", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1967_21_rev

namespace act_1971_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩]
def doc : CompactAct := ⟨"act_1971_20_rev", 1971, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"6", "20", some 19⟩, ⟨"8", "19", some 18⟩, ⟨"19", "20", some 19⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1971_20_rev

namespace act_1975_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩]
def doc : CompactAct := ⟨"act_1975_14_rev", 1975, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"4", "3", some 2⟩, ⟨"5", "3", some 2⟩, ⟨"5", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1975_14_rev

namespace act_1977_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"26A", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", false⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩]
def doc : CompactAct := ⟨"act_1977_1_rev", 1977, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "4", some 3⟩, ⟨"1", "7", some 6⟩, ⟨"1", "25", some 24⟩, ⟨"3", "4", some 3⟩, ⟨"3", "26", some 25⟩, ⟨"4", "15", some 14⟩, ⟨"4", "26", some 25⟩, ⟨"4", "6", some 5⟩, ⟨"5", "4", some 3⟩, ⟨"5", "6", some 5⟩, ⟨"5", "26", some 25⟩, ⟨"6", "4", some 3⟩, ⟨"6", "8", some 7⟩, ⟨"7", "4", some 3⟩, ⟨"7", "26", some 25⟩, ⟨"8", "4", some 3⟩, ⟨"9", "4", some 3⟩, ⟨"9", "16", some 15⟩, ⟨"10", "3", some 2⟩, ⟨"10", "4", some 3⟩, ⟨"11", "3", some 2⟩, ⟨"11", "4", some 3⟩, ⟨"15", "26", some 25⟩, ⟨"16", "15", some 14⟩, ⟨"16", "26", some 25⟩, ⟨"17", "16", some 15⟩, ⟨"17", "26", some 25⟩, ⟨"18", "16", some 15⟩, ⟨"18", "19", some 18⟩, ⟨"18", "26", some 25⟩, ⟨"19", "16", some 15⟩, ⟨"19", "20", some 19⟩, ⟨"20", "16", some 15⟩, ⟨"21", "28", some 28⟩, ⟨"28", "13", some 12⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"10", "171", none⟩, ⟨"11", "171", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1977_1_rev

namespace act_1978_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", false⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩]
def doc : CompactAct := ⟨"act_1978_8_rev", 1978, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1978_8_rev

namespace act_1991_18_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩]
def doc : CompactAct := ⟨"act_1991_18_rev", 1991, 18, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"3", "11", none⟩, ⟨"5", "49", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1991_18_rev

namespace act_1993_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"5B", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_1993_6_rev", 1993, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "6", some 6⟩, ⟨"1", "2", some 1⟩, ⟨"1", "13", some 13⟩, ⟨"4", "2", some 1⟩, ⟨"5A", "5", some 3⟩, ⟨"6", "8", some 8⟩, ⟨"7", "6", some 6⟩, ⟨"7", "9", some 9⟩, ⟨"7", "10", some 10⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"6", "56", none⟩, ⟨"6", "99", none⟩, ⟨"7", "29", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1993_6_rev

namespace act_1994_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"27B", true⟩, ⟨"27C", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"28B", true⟩, ⟨"28C", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"42A", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩]
def doc : CompactAct := ⟨"act_1994_24_rev", 1994, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "8", some 7⟩, ⟨"3", "46", some 53⟩, ⟨"3", "50", some 57⟩, ⟨"3", "5", some 4⟩, ⟨"3", "20", some 20⟩, ⟨"3", "53", some 60⟩, ⟨"5", "24", some 24⟩, ⟨"5", "30", some 36⟩, ⟨"5", "7", some 6⟩, ⟨"6", "38", some 44⟩, ⟨"6", "39", some 45⟩, ⟨"7", "5", some 4⟩, ⟨"9", "8", some 7⟩, ⟨"9", "32", some 38⟩, ⟨"11", "19A", some 19⟩, ⟨"12", "8", some 7⟩, ⟨"13", "42A", some 49⟩, ⟨"14", "7", some 6⟩, ⟨"21", "6", some 5⟩, ⟨"24", "16", some 15⟩, ⟨"24", "7", some 6⟩, ⟨"25", "26", some 26⟩, ⟨"25", "27", some 27⟩, ⟨"27A", "27B", some 29⟩, ⟨"27B", "27A", some 28⟩, ⟨"27C", "27A", some 28⟩, ⟨"27C", "27B", some 29⟩, ⟨"28", "8", some 7⟩, ⟨"28", "27A", some 28⟩, ⟨"28A", "27A", some 28⟩, ⟨"28A", "27B", some 29⟩, ⟨"28B", "27A", some 28⟩, ⟨"28B", "28", some 31⟩, ⟨"28C", "27B", some 29⟩, ⟨"31", "29", some 35⟩, ⟨"31", "30", some 36⟩, ⟨"32", "8", some 7⟩, ⟨"32", "29", some 35⟩, ⟨"32", "30", some 36⟩, ⟨"35", "16", some 15⟩, ⟨"35", "25", some 25⟩, ⟨"38", "6", some 5⟩, ⟨"39", "13", some 12⟩, ⟨"42A", "13", some 12⟩, ⟨"46", "27A", some 28⟩, ⟨"47", "51", some 58⟩, ⟨"48", "53", some 60⟩, ⟨"48", "51", some 58⟩, ⟨"50", "52", some 59⟩, ⟨"51", "52", some 59⟩, ⟨"51", "27A", some 28⟩, ⟨"52", "51", some 58⟩, ⟨"52", "54", some 61⟩, ⟨"53", "51", some 58⟩, ⟨"53", "48", some 55⟩, ⟨"54", "27A", some 28⟩, ⟨"54", "27B", some 29⟩, ⟨"54", "52", some 59⟩, ⟨"54", "53", some 60⟩, ⟨"54", "51", some 58⟩, ⟨"56", "27A", some 28⟩, ⟨"57", "52", some 59⟩, ⟨"57", "51", some 58⟩, ⟨"58", "56", some 63⟩, ⟨"59", "51", some 58⟩, ⟨"59", "57", some 64⟩, ⟨"59", "53", some 60⟩, ⟨"60", "62", some 69⟩, ⟨"61", "62", some 69⟩, ⟨"62", "8", some 7⟩, ⟨"62", "61", some 68⟩, ⟨"63", "61", some 68⟩, ⟨"63", "62", some 69⟩, ⟨"63", "29", some 35⟩, ⟨"64", "65", some 72⟩, ⟨"64", "62", some 69⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"38", "345", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1994_24_rev

namespace act_1995_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"8B", true⟩, ⟨"8C", true⟩, ⟨"8D", true⟩, ⟨"8E", true⟩, ⟨"8F", true⟩, ⟨"8G", true⟩, ⟨"8H", true⟩, ⟨"8I", true⟩, ⟨"8J", true⟩, ⟨"8K", true⟩, ⟨"8L", true⟩, ⟨"8M", true⟩, ⟨"8N", true⟩, ⟨"8O", true⟩, ⟨"8P", true⟩, ⟨"8Q", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"28B", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"56A", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"73A", true⟩, ⟨"73B", true⟩, ⟨"73C", true⟩, ⟨"73D", true⟩, ⟨"73E", true⟩, ⟨"73F", true⟩, ⟨"73G", true⟩, ⟨"73H", true⟩, ⟨"73I", true⟩, ⟨"73J", true⟩, ⟨"73K", true⟩, ⟨"73L", true⟩, ⟨"73M", true⟩, ⟨"73N", true⟩, ⟨"73O", true⟩, ⟨"73P", true⟩, ⟨"73Q", true⟩, ⟨"73R", true⟩, ⟨"73S", true⟩, ⟨"73T", true⟩, ⟨"73U", true⟩, ⟨"73V", true⟩, ⟨"73W", true⟩, ⟨"73X", true⟩, ⟨"74", false⟩, ⟨"75", false⟩, ⟨"76", false⟩, ⟨"77", false⟩, ⟨"78", false⟩, ⟨"79", false⟩, ⟨"80", true⟩, ⟨"81", false⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"94A", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"98A", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", false⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"114A", true⟩, ⟨"114B", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"116A", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩]
def sc_1 : Array CompactSec := #[⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"149A", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"151A", true⟩, ⟨"151B", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩]
def doc : CompactAct := ⟨"act_1995_24_rev", 1995, 24, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"2", "9", some 25⟩, ⟨"2", "50", some 68⟩, ⟨"2", "144", some 192⟩, ⟨"2", "93", some 136⟩, ⟨"4", "8A", some 8⟩, ⟨"8B", "8C", some 10⟩, ⟨"8C", "8B", some 9⟩, ⟨"8G", "8M", some 20⟩, ⟨"8N", "8N", some 21⟩, ⟨"8O", "8N", some 21⟩, ⟨"12", "7", some 6⟩, ⟨"12", "8K", some 18⟩, ⟨"12", "26", some 42⟩, ⟨"12", "28", some 44⟩, ⟨"12", "28A", some 45⟩, ⟨"12", "39", some 57⟩, ⟨"12", "43", some 61⟩, ⟨"12", "61", some 80⟩, ⟨"12", "87", some 130⟩, ⟨"12", "93", some 136⟩, ⟨"12", "116", some 163⟩, ⟨"12", "138", some 186⟩, ⟨"12", "137", some 185⟩, ⟨"12", "144", some 192⟩, ⟨"12", "45", some 63⟩, ⟨"12", "54", some 72⟩, ⟨"12", "94A", some 138⟩, ⟨"12", "118", some 166⟩, ⟨"12", "140", some 188⟩, ⟨"12", "146", some 194⟩, ⟨"12", "149", some 197⟩, ⟨"12", "149A", some 198⟩, ⟨"17", "19", some 35⟩, ⟨"20", "3", some 2⟩, ⟨"28", "21", some 37⟩, ⟨"37", "30", some 48⟩, ⟨"38", "30", some 48⟩, ⟨"39", "37", some 55⟩, ⟨"48", "47", some 65⟩, ⟨"56A", "73A", some 93⟩, ⟨"58", "69", some 88⟩, ⟨"59", "58", some 77⟩, ⟨"60", "58", some 77⟩, ⟨"61", "58", some 77⟩, ⟨"61", "60", some 79⟩, ⟨"63", "52", some 70⟩, ⟨"66", "64", some 83⟩, ⟨"67", "63", some 82⟩, ⟨"68", "63", some 82⟩, ⟨"73A", "73E", some 97⟩, ⟨"73A", "73I", some 101⟩, ⟨"73B", "73A", some 93⟩, ⟨"73B", "73N", some 106⟩, ⟨"73B", "73O", some 107⟩, ⟨"73G", "73D", some 96⟩, ⟨"73G", "73A", some 93⟩, ⟨"73H", "73A", some 93⟩, ⟨"73I", "73J", some 102⟩, ⟨"73I", "73K", some 103⟩, ⟨"73I", "73A", some 93⟩, ⟨"73J", "73I", some 101⟩, ⟨"73J", "73N", some 106⟩, ⟨"73J", "73O", some 107⟩, ⟨"73J", "73A", some 93⟩, ⟨"73L", "73I", some 101⟩, ⟨"73L", "73K", some 103⟩, ⟨"73L", "73M", some 105⟩, ⟨"73L", "73N", some 106⟩, ⟨"73L", "73A", some 93⟩, ⟨"73M", "73L", some 104⟩, ⟨"73M", "73P", some 108⟩, ⟨"73N", "73B", some 94⟩, ⟨"73N", "73I", some 101⟩, ⟨"73N", "73L", some 104⟩, ⟨"73O", "73B", some 94⟩, ⟨"73O", "73I", some 101⟩, ⟨"73O", "73L", some 104⟩, ⟨"73O", "73P", some 108⟩, ⟨"73P", "73M", some 105⟩, ⟨"73P", "73B", some 94⟩, ⟨"73P", "73I", some 101⟩, ⟨"73P", "73L", some 104⟩, ⟨"73Q", "73N", some 106⟩, ⟨"73Q", "73O", some 107⟩, ⟨"73T", "73I", some 101⟩, ⟨"73U", "73T", some 112⟩, ⟨"73V", "73T", some 112⟩, ⟨"73V", "73U", some 113⟩, ⟨"82", "13", some 29⟩, ⟨"84", "91", some 134⟩, ⟨"85", "84", some 127⟩, ⟨"86", "84", some 127⟩, ⟨"87", "84", some 127⟩, ⟨"87", "86", some 129⟩, ⟨"88", "73P", some 108⟩, ⟨"93", "98", some 142⟩, ⟨"93", "98A", some 143⟩, ⟨"105", "8N", some 21⟩, ⟨"108", "97", some 141⟩, ⟨"109", "98", some 142⟩, ⟨"109", "107", some 152⟩, ⟨"113", "19", some 35⟩, ⟨"113", "93", some 136⟩, ⟨"114B", "93", some 136⟩, ⟨"114B", "94", some 137⟩, ⟨"114B", "96", some 140⟩, ⟨"114B", "97", some 141⟩, ⟨"114B", "98", some 142⟩, ⟨"114B", "100", some 145⟩, ⟨"114B", "108", some 153⟩, ⟨"114B", "116", some 163⟩, ⟨"114B", "144", some 192⟩, ⟨"114B", "151A", some 201⟩, ⟨"116A", "116", some 163⟩, ⟨"137", "4", some 3⟩, ⟨"137", "8G", some 14⟩, ⟨"142", "4", some 3⟩, ⟨"142", "8H", some 15⟩, ⟨"143", "142", some 190⟩, ⟨"143", "4", some 3⟩, ⟨"143", "8G", some 14⟩, ⟨"144", "97", some 141⟩, ⟨"151", "144", some 192⟩, ⟨"151A", "93", some 136⟩, ⟨"151A", "116", some 163⟩, ⟨"151B", "151", some 200⟩, ⟨"151B", "151A", some 201⟩, ⟨"155", "153", some 204⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"93", "1094", none⟩, ⟨"116", "1094", none⟩, ⟨"136", "231", none⟩, ⟨"144", "1094", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1995_24_rev

namespace act_1996_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩]
def doc : CompactAct := ⟨"act_1996_27_rev", 1996, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "18", some 17⟩, ⟨"2", "14", some 13⟩, ⟨"2", "7", some 6⟩, ⟨"2", "8", some 7⟩, ⟨"2", "9", some 8⟩, ⟨"2", "19", some 18⟩, ⟨"8", "9", some 8⟩, ⟨"11", "12", some 11⟩, ⟨"13", "14", some 13⟩, ⟨"14", "26", some 25⟩, ⟨"24", "14", some 13⟩, ⟨"25", "12", some 11⟩, ⟨"25", "14", some 13⟩, ⟨"30", "10", some 9⟩, ⟨"33", "11", some 10⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_27_rev

namespace act_1997_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", false⟩, ⟨"6C", false⟩, ⟨"6D", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"9B", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"12", true⟩, ⟨"13", true⟩]
def doc : CompactAct := ⟨"act_1997_16_rev", 1997, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1A", "4", some 5⟩, ⟨"2A", "2", some 2⟩, ⟨"2A", "4", some 5⟩, ⟨"3", "2", some 2⟩, ⟨"4", "2", some 2⟩, ⟨"6A", "6", some 7⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"9", "110", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1997_16_rev

namespace act_1999_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"8B", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"9B", true⟩, ⟨"9BA", true⟩, ⟨"9BB", true⟩, ⟨"9BC", true⟩, ⟨"9BD", true⟩, ⟨"9C", true⟩, ⟨"9D", true⟩, ⟨"9E", true⟩, ⟨"9EA", true⟩, ⟨"9F", true⟩, ⟨"9G", true⟩, ⟨"9H", true⟩, ⟨"9I", true⟩, ⟨"9J", true⟩, ⟨"9JA", true⟩, ⟨"9JB", true⟩, ⟨"9JC", true⟩, ⟨"9JD", true⟩, ⟨"9JE", true⟩, ⟨"9JF", true⟩, ⟨"9JG", true⟩, ⟨"9K", false⟩, ⟨"9L", true⟩, ⟨"9M", true⟩, ⟨"9N", true⟩, ⟨"9O", true⟩, ⟨"9P", true⟩, ⟨"9Q", true⟩, ⟨"9R", true⟩, ⟨"9S", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"13B", true⟩, ⟨"13C", true⟩, ⟨"13D", true⟩, ⟨"13E", true⟩, ⟨"13F", true⟩, ⟨"13G", true⟩, ⟨"13GA", true⟩, ⟨"13H", true⟩, ⟨"13HA", true⟩, ⟨"13I", true⟩, ⟨"13J", true⟩, ⟨"13K", true⟩, ⟨"13KA", true⟩, ⟨"13KB", true⟩, ⟨"13KC", true⟩, ⟨"13L", true⟩, ⟨"13M", true⟩, ⟨"13MA", true⟩, ⟨"13N", true⟩, ⟨"13O", true⟩, ⟨"13OA", true⟩, ⟨"13P", true⟩, ⟨"13Q", true⟩, ⟨"13R", true⟩, ⟨"13S", true⟩, ⟨"13T", true⟩, ⟨"13U", true⟩, ⟨"13V", true⟩, ⟨"13W", true⟩, ⟨"13X", true⟩, ⟨"13Y", true⟩, ⟨"13Z", true⟩, ⟨"13AA", true⟩, ⟨"13AB", true⟩, ⟨"13AC", true⟩, ⟨"13AD", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"14B", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"28A", true⟩, ⟨"28AB", true⟩, ⟨"28AC", true⟩, ⟨"28AD", true⟩, ⟨"28AE", true⟩, ⟨"28AF", true⟩, ⟨"28AG", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"34A", true⟩, ⟨"34B", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"36A", true⟩, ⟨"36B", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"40A", true⟩, ⟨"40B", true⟩, ⟨"40C", true⟩, ⟨"40D", true⟩, ⟨"40E", true⟩, ⟨"40F", true⟩, ⟨"40G", true⟩, ⟨"40H", true⟩, ⟨"40I", true⟩, ⟨"40J", true⟩, ⟨"40K", true⟩, ⟨"40L", true⟩, ⟨"40M", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩]
def doc : CompactAct := ⟨"act_1999_23_rev", 1999, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "16", some 89⟩, ⟨"2", "11", some 45⟩, ⟨"2", "37", some 122⟩, ⟨"2", "33", some 114⟩, ⟨"2", "14", some 85⟩, ⟨"2", "7", some 7⟩, ⟨"2", "8", some 8⟩, ⟨"2", "38", some 123⟩, ⟨"2", "9JG", some 33⟩, ⟨"2", "9JE", some 31⟩, ⟨"2", "13A", some 48⟩, ⟨"2", "8A", some 9⟩, ⟨"2", "2A", some 2⟩, ⟨"3", "1", some 0⟩, ⟨"6", "13A", some 48⟩, ⟨"8B", "8A", some 9⟩, ⟨"9", "14", some 85⟩, ⟨"9", "9", some 11⟩, ⟨"9", "39", some 124⟩, ⟨"9", "40D", some 129⟩, ⟨"9", "9BA", some 14⟩, ⟨"9", "2", some 1⟩, ⟨"9", "9H", some 24⟩, ⟨"9B", "14", some 85⟩, ⟨"9BA", "9", some 11⟩, ⟨"9BA", "14", some 85⟩, ⟨"9BB", "14", some 85⟩, ⟨"9BB", "16", some 89⟩, ⟨"9BC", "8A", some 9⟩, ⟨"9EA", "9E", some 20⟩, ⟨"9EA", "9D", some 19⟩, ⟨"9F", "9G", some 23⟩, ⟨"9G", "9I", some 25⟩, ⟨"9G", "9J", some 26⟩, ⟨"9H", "9", some 11⟩, ⟨"9J", "9", some 11⟩, ⟨"9JA", "9", some 11⟩, ⟨"9JB", "9JA", some 27⟩, ⟨"9JB", "9", some 11⟩, ⟨"9JE", "9JF", some 32⟩, ⟨"9JE", "39", some 124⟩, ⟨"9N", "9", some 11⟩, ⟨"9O", "55", some 153⟩, ⟨"11", "12", some 46⟩, ⟨"12", "11", some 45⟩, ⟨"13", "13", some 47⟩, ⟨"13A", "13D", some 51⟩, ⟨"13A", "13KA", some 61⟩, ⟨"13A", "13V", some 76⟩, ⟨"13A", "13N", some 67⟩, ⟨"13A", "13L", some 64⟩, ⟨"13A", "13I", some 58⟩, ⟨"13A", "13P", some 70⟩, ⟨"13A", "13H", some 56⟩, ⟨"13E", "13M", some 65⟩, ⟨"13GA", "13P", some 70⟩, ⟨"13H", "13L", some 64⟩, ⟨"13H", "13GA", some 55⟩, ⟨"13H", "13I", some 58⟩, ⟨"13H", "9", some 11⟩, ⟨"13I", "13H", some 56⟩, ⟨"13I", "13J", some 59⟩, ⟨"13J", "13H", some 56⟩, ⟨"13J", "13I", some 58⟩, ⟨"13KA", "13KA", some 61⟩, ⟨"13KB", "13HA", some 57⟩, ⟨"13KC", "13HA", some 57⟩, ⟨"13M", "13E", some 52⟩, ⟨"13M", "13P", some 70⟩, ⟨"13M", "13Q", some 71⟩, ⟨"13M", "13L", some 64⟩, ⟨"13M", "13KB", some 62⟩, ⟨"13M", "13KC", some 63⟩, ⟨"13MA", "13P", some 70⟩, ⟨"13MA", "13M", some 65⟩, ⟨"13MA", "13N", some 67⟩, ⟨"13N", "13M", some 65⟩, ⟨"13N", "13P", some 70⟩, ⟨"13N", "13L", some 64⟩, ⟨"13O", "13P", some 70⟩, ⟨"13O", "13OA", some 69⟩, ⟨"13O", "13N", some 67⟩, ⟨"13OA", "13M", some 65⟩, ⟨"13OA", "13KB", some 62⟩, ⟨"13OA", "13KC", some 63⟩, ⟨"13P", "13M", some 65⟩, ⟨"13P", "13KB", some 62⟩, ⟨"13P", "13KC", some 63⟩, ⟨"13P", "13P", some 70⟩, ⟨"13P", "13OA", some 69⟩, ⟨"13P", "13K", some 60⟩, ⟨"13P", "13Q", some 71⟩, ⟨"13Q", "13P", some 70⟩, ⟨"13Q", "13Z", some 80⟩, ⟨"13Q", "13K", some 60⟩, ⟨"13R", "13M", some 65⟩, ⟨"13R", "13N", some 67⟩, ⟨"13S", "13KB", some 62⟩, ⟨"13S", "13KC", some 63⟩, ⟨"13T", "13S", some 73⟩, ⟨"13T", "13GA", some 55⟩, ⟨"13V", "13U", some 75⟩, ⟨"13W", "13T", some 74⟩, ⟨"13Y", "13KB", some 62⟩, ⟨"13Y", "13KC", some 63⟩, ⟨"13Z", "13Y", some 79⟩, ⟨"13Z", "13KB", some 62⟩, ⟨"13Z", "13KC", some 63⟩, ⟨"13Z", "13Q", some 71⟩, ⟨"13Z", "13K", some 60⟩, ⟨"14", "9", some 11⟩, ⟨"14", "19", some 93⟩, ⟨"14", "29", some 110⟩, ⟨"14A", "14", some 85⟩, ⟨"14A", "8A", some 9⟩, ⟨"15", "14", some 85⟩, ⟨"15", "17", some 91⟩, ⟨"16", "17", some 91⟩, ⟨"17", "16", some 89⟩, ⟨"17", "18", some 92⟩, ⟨"17", "19", some 93⟩, ⟨"17", "29", some 110⟩, ⟨"18", "39", some 124⟩, ⟨"19", "39", some 124⟩, ⟨"20", "39", some 124⟩, ⟨"20", "22", some 96⟩, ⟨"21", "20", some 94⟩, ⟨"22", "20", some 94⟩, ⟨"22", "30", some 111⟩, ⟨"24", "23", some 97⟩, ⟨"25", "24", some 98⟩, ⟨"26", "23", some 97⟩, ⟨"26", "24", some 98⟩, ⟨"28A", "2", some 1⟩, ⟨"28A", "28AB", some 104⟩, ⟨"28A", "28AE", some 107⟩, ⟨"28AC", "28AD", some 106⟩, ⟨"28AE", "28AD", some 106⟩, ⟨"29", "39", some 124⟩, ⟨"31", "29", some 110⟩, ⟨"32", "30", some 111⟩, ⟨"34", "37", some 122⟩, ⟨"34", "14", some 85⟩, ⟨"34", "16", some 89⟩, ⟨"34", "28AC", some 105⟩, ⟨"34", "36", some 119⟩, ⟨"34A", "14", some 85⟩, ⟨"36", "35", some 118⟩, ⟨"36A", "36B", some 121⟩, ⟨"36A", "14", some 85⟩, ⟨"36B", "36A", some 120⟩, ⟨"37", "34", some 115⟩, ⟨"40", "14", some 85⟩, ⟨"40A", "14", some 85⟩, ⟨"40A", "10A", some 44⟩, ⟨"40B", "40D", some 129⟩, ⟨"40B", "14", some 85⟩, ⟨"40D", "39", some 124⟩, ⟨"40E", "40D", some 129⟩, ⟨"40E", "40F", some 131⟩, ⟨"40F", "40E", some 130⟩, ⟨"40H", "40G", some 132⟩, ⟨"40H", "40D", some 129⟩, ⟨"40H", "40F", some 131⟩, ⟨"40H", "40E", some 130⟩, ⟨"40I", "40H", some 133⟩, ⟨"40J", "14", some 85⟩, ⟨"40K", "40H", some 133⟩, ⟨"40M", "7", some 7⟩, ⟨"40M", "10A", some 44⟩, ⟨"47", "16", some 89⟩, ⟨"47", "45", some 143⟩, ⟨"48", "37", some 122⟩, ⟨"48", "51", some 149⟩, ⟨"50", "37", some 122⟩, ⟨"55", "14", some 85⟩, ⟨"55", "34A", some 116⟩, ⟨"55", "16", some 89⟩, ⟨"55", "56", some 154⟩, ⟨"55", "57", some 155⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"57", "58", some 156⟩, ⟨"59", "58", some 156⟩, ⟨"60", "59", some 157⟩, ⟨"60", "61", some 159⟩, ⟨"60", "57", some 155⟩, ⟨"60", "65", some 163⟩, ⟨"60", "62", some 160⟩, ⟨"61", "60", some 158⟩, ⟨"61", "62", some 160⟩, ⟨"62", "60", some 158⟩, ⟨"62", "65", some 163⟩, ⟨"63", "62", some 160⟩, ⟨"63", "60", some 158⟩, ⟨"64", "62", some 160⟩, ⟨"64", "63", some 161⟩, ⟨"64", "55", some 153⟩, ⟨"65", "62", some 160⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"3", "27", some 101⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1999_23_rev

namespace act_2000_38_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"19B", true⟩, ⟨"19C", true⟩, ⟨"19D", true⟩, ⟨"19E", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"59A", true⟩, ⟨"59B", true⟩, ⟨"59C", true⟩, ⟨"59D", true⟩, ⟨"59E", true⟩, ⟨"59F", true⟩, ⟨"59G", true⟩, ⟨"59H", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", false⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩]
def doc : CompactAct := ⟨"act_2000_38_rev", 2000, 38, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "5", some 4⟩, ⟨"3", "10", some 9⟩, ⟨"5", "60", some 73⟩, ⟨"10", "12", some 11⟩, ⟨"10", "13", some 12⟩, ⟨"12", "69", some 82⟩, ⟨"13", "12", some 11⟩, ⟨"15", "19", some 19⟩, ⟨"16", "18A", some 18⟩, ⟨"16", "3", some 2⟩, ⟨"18", "16", some 15⟩, ⟨"18A", "16", some 15⟩, ⟨"18A", "18", some 17⟩, ⟨"18A", "19", some 19⟩, ⟨"19A", "19", some 19⟩, ⟨"19B", "19A", some 20⟩, ⟨"19C", "19A", some 20⟩, ⟨"19C", "19", some 19⟩, ⟨"19C", "19B", some 21⟩, ⟨"19D", "19A", some 20⟩, ⟨"19E", "19A", some 20⟩, ⟨"20", "16", some 15⟩, ⟨"21", "18", some 17⟩, ⟨"21", "16", some 15⟩, ⟨"22", "19", some 19⟩, ⟨"22", "69", some 82⟩, ⟨"23", "73", some 86⟩, ⟨"24", "16", some 15⟩, ⟨"25", "15", some 14⟩, ⟨"59", "51", some 56⟩, ⟨"59A", "59B", some 66⟩, ⟨"59A", "59C", some 67⟩, ⟨"59A", "59H", some 72⟩, ⟨"59B", "59C", some 67⟩, ⟨"59C", "59B", some 66⟩, ⟨"59E", "59C", some 67⟩, ⟨"59F", "59C", some 67⟩, ⟨"59F", "59B", some 66⟩, ⟨"59F", "59H", some 72⟩, ⟨"59G", "59B", some 66⟩, ⟨"66", "72", some 85⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2000_38_rev

namespace act_2002_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩]
def doc : CompactAct := ⟨"act_2002_15_rev", 2002, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "31", some 30⟩, ⟨"1", "39", some 38⟩, ⟨"6", "5", some 4⟩, ⟨"6", "4", some 3⟩, ⟨"20", "11", some 10⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"6", "17", some 16⟩, ⟨"6", "14", some 13⟩, ⟨"21", "15", some 14⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"6", "51", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2002_15_rev

namespace act_2002_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"13B", true⟩, ⟨"13C", true⟩, ⟨"13D", true⟩, ⟨"13E", true⟩, ⟨"13EA", true⟩, ⟨"13F", true⟩, ⟨"13G", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"24A", true⟩, ⟨"24B", true⟩, ⟨"24C", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"31A", true⟩, ⟨"31B", true⟩, ⟨"31C", true⟩, ⟨"31D", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"38A", true⟩, ⟨"38B", true⟩, ⟨"38C", true⟩, ⟨"38D", true⟩, ⟨"38E", true⟩, ⟨"38F", true⟩, ⟨"38G", true⟩, ⟨"38H", true⟩, ⟨"39", true⟩, ⟨"39A", true⟩, ⟨"40", true⟩, ⟨"40A", true⟩, ⟨"40B", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"46A", true⟩, ⟨"46B", true⟩, ⟨"46C", true⟩, ⟨"46D", true⟩, ⟨"46E", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"57A", true⟩, ⟨"58", true⟩, ⟨"58A", true⟩, ⟨"58B", true⟩, ⟨"58C", true⟩, ⟨"58D", true⟩, ⟨"58E", true⟩, ⟨"58F", true⟩, ⟨"58G", true⟩, ⟨"58H", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩]
def doc : CompactAct := ⟨"act_2002_20_rev", 2002, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "4", some 3⟩, ⟨"2", "31A", some 44⟩, ⟨"3", "4", some 3⟩, ⟨"10", "13", some 14⟩, ⟨"12", "13", some 14⟩, ⟨"13B", "13A", some 15⟩, ⟨"13C", "13A", some 15⟩, ⟨"13D", "13B", some 16⟩, ⟨"13E", "13C", some 17⟩, ⟨"13EA", "13D", some 18⟩, ⟨"13F", "17", some 26⟩, ⟨"13F", "30", some 42⟩, ⟨"13F", "24", some 33⟩, ⟨"13G", "13F", some 21⟩, ⟨"15", "19", some 28⟩, ⟨"17", "15", some 24⟩, ⟨"24", "24", some 33⟩, ⟨"26", "15", some 24⟩, ⟨"30", "12", some 12⟩, ⟨"30", "32", some 48⟩, ⟨"31", "12", some 12⟩, ⟨"31", "13", some 14⟩, ⟨"32", "33", some 49⟩, ⟨"35", "13", some 14⟩, ⟨"38B", "38A", some 55⟩, ⟨"38C", "38A", some 55⟩, ⟨"38D", "38A", some 55⟩, ⟨"38E", "38A", some 55⟩, ⟨"38F", "38A", some 55⟩, ⟨"38G", "38A", some 55⟩, ⟨"39", "40A", some 66⟩, ⟨"39", "40", some 65⟩, ⟨"39A", "39", some 63⟩, ⟨"40", "39", some 63⟩, ⟨"40A", "40B", some 67⟩, ⟨"40A", "39", some 63⟩, ⟨"40B", "39", some 63⟩, ⟨"43", "53", some 85⟩, ⟨"43", "13C", some 17⟩, ⟨"43", "38", some 54⟩, ⟨"44", "60", some 101⟩, ⟨"46", "45", some 72⟩, ⟨"49", "15", some 24⟩, ⟨"52", "53", some 85⟩, ⟨"53", "56", some 88⟩, ⟨"53", "53", some 85⟩, ⟨"55", "53", some 85⟩, ⟨"56", "53", some 85⟩, ⟨"57A", "57", some 89⟩, ⟨"58A", "58B", some 93⟩, ⟨"58B", "58D", some 95⟩, ⟨"58C", "58D", some 95⟩, ⟨"58H", "58B", some 93⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "9", some 8⟩, ⟨"49", "9", some 8⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"58", "205", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2002_20_rev

namespace act_2003_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩]
def doc : CompactAct := ⟨"act_2003_2_rev", 2003, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "27", some 26⟩, ⟨"2", "12", some 11⟩, ⟨"2", "6", some 5⟩, ⟨"2", "7", some 6⟩, ⟨"2", "10", some 9⟩, ⟨"2", "15", some 14⟩, ⟨"3", "7", some 6⟩, ⟨"3", "9", some 8⟩, ⟨"3", "1", some 0⟩, ⟨"7", "6", some 5⟩, ⟨"7", "10", some 9⟩, ⟨"7", "12", some 11⟩, ⟨"7", "13", some 12⟩, ⟨"8", "9", some 8⟩, ⟨"9", "8", some 7⟩, ⟨"10", "8", some 7⟩, ⟨"11", "10", some 9⟩, ⟨"12", "10", some 9⟩, ⟨"12", "8", some 7⟩, ⟨"12", "6", some 5⟩, ⟨"12", "15", some 14⟩, ⟨"12", "2", some 1⟩, ⟨"12", "7", some 6⟩, ⟨"14", "10", some 9⟩, ⟨"15", "10", some 9⟩, ⟨"16", "15", some 14⟩, ⟨"16", "10", some 9⟩, ⟨"17", "9", some 8⟩, ⟨"17", "10", some 9⟩, ⟨"17", "12", some 11⟩, ⟨"17", "15", some 14⟩, ⟨"18", "19", some 18⟩, ⟨"19", "15", some 14⟩, ⟨"20", "19", some 18⟩, ⟨"20", "10", some 9⟩, ⟨"20", "15", some 14⟩, ⟨"20", "17", some 16⟩, ⟨"21", "25", some 24⟩, ⟨"22", "19", some 18⟩, ⟨"22", "10", some 9⟩, ⟨"22", "15", some 14⟩, ⟨"24", "22", some 21⟩, ⟨"24", "20", some 19⟩, ⟨"25", "22", some 21⟩, ⟨"26", "10", some 9⟩, ⟨"26", "15", some 14⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_2_rev

namespace act_2004_7_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"15", true⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_2004_7_rev", 2004, 7, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"2", "1", some 0⟩, ⟨"3", "10", some 10⟩, ⟨"3A", "2", some 1⟩, ⟨"6", "3", some 2⟩, ⟨"7", "3", some 2⟩, ⟨"8", "10", some 10⟩, ⟨"11", "1", some 0⟩, ⟨"11", "10", some 10⟩, ⟨"12", "10", some 10⟩, ⟨"13A", "3A", some 3⟩, ⟨"14A", "3A", some 3⟩, ⟨"16", "1", some 0⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"1", "158", none⟩, ⟨"3A", "7of", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2004_7_rev

namespace act_2007_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩]
def doc : CompactAct := ⟨"act_2007_6_rev", 2007, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_6_rev

namespace act_2009_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩]
def doc : CompactAct := ⟨"act_2009_28_rev", 2009, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"11", "15", some 14⟩, ⟨"24", "27", some 26⟩, ⟨"43", "12", some 11⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_28_rev

namespace act_2010_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"52A", true⟩, ⟨"52B", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"67A", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"108A", true⟩, ⟨"109", true⟩, ⟨"109A", true⟩, ⟨"110", true⟩, ⟨"110A", false⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"131A", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"141A", true⟩, ⟨"141B", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", false⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩]
def sc_1 : Array CompactSec := #[⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"196A", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩]
def doc : CompactAct := ⟨"act_2010_24_rev", 2010, 24, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"3", "5", some 4⟩, ⟨"5", "26", some 26⟩, ⟨"5", "110", some 115⟩, ⟨"5A", "5", some 4⟩, ⟨"28", "29", some 29⟩, ⟨"29", "28", some 28⟩, ⟨"33", "32", some 32⟩, ⟨"39", "28", some 28⟩, ⟨"43", "48", some 48⟩, ⟨"43", "116", some 122⟩, ⟨"43", "53", some 55⟩, ⟨"43", "47", some 47⟩, ⟨"43", "45", some 45⟩, ⟨"43", "46", some 46⟩, ⟨"43", "59", some 61⟩, ⟨"48", "140", some 147⟩, ⟨"49", "48", some 48⟩, ⟨"49", "109", some 113⟩, ⟨"52A", "53", some 55⟩, ⟨"63", "54", some 56⟩, ⟨"63", "56", some 58⟩, ⟨"63", "57", some 59⟩, ⟨"64", "48", some 48⟩, ⟨"67A", "45", some 45⟩, ⟨"99", "109", some 113⟩, ⟨"106", "107", some 110⟩, ⟨"107", "5", some 4⟩, ⟨"109", "140", some 147⟩, ⟨"109", "110", some 115⟩, ⟨"109", "107", some 110⟩, ⟨"109", "120", some 126⟩, ⟨"109", "117", some 123⟩, ⟨"109", "116", some 122⟩, ⟨"109", "118", some 124⟩, ⟨"111", "110", some 115⟩, ⟨"115", "30", some 30⟩, ⟨"115", "34", some 34⟩, ⟨"119", "30", some 30⟩, ⟨"121", "123", some 129⟩, ⟨"121", "2", some 1⟩, ⟨"121", "29", some 29⟩, ⟨"121", "10", some 10⟩, ⟨"121", "47", some 47⟩, ⟨"121", "13", some 13⟩, ⟨"121", "117", some 123⟩, ⟨"122", "121", some 127⟩, ⟨"122", "141", some 148⟩, ⟨"123", "124", some 130⟩, ⟨"123", "121", some 127⟩, ⟨"124", "121", some 127⟩, ⟨"124", "123", some 129⟩, ⟨"124", "122", some 128⟩, ⟨"125", "121", some 127⟩, ⟨"127", "117", some 123⟩, ⟨"128", "118", some 124⟩, ⟨"128", "129", some 135⟩, ⟨"129", "116", some 122⟩, ⟨"130", "117", some 123⟩, ⟨"131", "118", some 124⟩, ⟨"131", "119", some 125⟩, ⟨"131", "121", some 127⟩, ⟨"131", "129", some 135⟩, ⟨"131", "120", some 126⟩, ⟨"131", "116", some 122⟩, ⟨"131", "128", some 134⟩, ⟨"131A", "116", some 122⟩, ⟨"131A", "117", some 123⟩, ⟨"131A", "131", some 137⟩, ⟨"132", "45", some 45⟩, ⟨"133", "45", some 45⟩, ⟨"134", "50", some 50⟩, ⟨"134", "131", some 137⟩, ⟨"135", "98", some 101⟩, ⟨"137", "116", some 122⟩, ⟨"137", "131", some 137⟩, ⟨"140", "34", some 34⟩, ⟨"142", "45", some 45⟩, ⟨"148", "109", some 113⟩, ⟨"148", "47", some 47⟩, ⟨"171", "172", some 181⟩, ⟨"173", "202", some 212⟩, ⟨"173", "175", some 184⟩, ⟨"173", "194", some 203⟩, ⟨"173", "174", some 183⟩, ⟨"174", "202", some 212⟩, ⟨"174", "175", some 184⟩, ⟨"175", "5", some 4⟩, ⟨"175", "176", some 185⟩, ⟨"176", "175", some 184⟩, ⟨"186", "177", some 186⟩, ⟨"186", "179", some 188⟩, ⟨"186", "180", some 189⟩, ⟨"187", "189", some 198⟩, ⟨"187", "2", some 1⟩, ⟨"187", "29", some 29⟩, ⟨"187", "10", some 10⟩, ⟨"187", "47", some 47⟩, ⟨"187", "13", some 13⟩, ⟨"187", "175", some 184⟩, ⟨"188", "187", some 196⟩, ⟨"189", "190", some 199⟩, ⟨"189", "187", some 196⟩, ⟨"190", "187", some 196⟩, ⟨"190", "189", some 198⟩, ⟨"190", "188", some 197⟩, ⟨"191", "187", some 196⟩, ⟨"193", "173", some 182⟩, ⟨"194", "175", some 184⟩, ⟨"194", "174", some 183⟩, ⟨"194", "173", some 182⟩, ⟨"194", "5", some 4⟩, ⟨"196", "173", some 182⟩, ⟨"196", "194", some 203⟩, ⟨"196", "175", some 184⟩, ⟨"196", "174", some 183⟩, ⟨"201", "175", some 184⟩, ⟨"202", "173", some 182⟩, ⟨"202", "194", some 203⟩, ⟨"206", "173", some 182⟩, ⟨"207", "202", some 212⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "59D", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2010_24_rev

namespace act_2011_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", false⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩]
def doc : CompactAct := ⟨"act_2011_23_rev", 2011, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "17", some 16⟩, ⟨"1", "21", some 20⟩, ⟨"1", "58", some 57⟩, ⟨"1", "60", some 59⟩, ⟨"46", "47", some 46⟩, ⟨"47", "46", some 45⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2011_23_rev

namespace act_2013_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", false⟩, ⟨"17", false⟩, ⟨"17B", true⟩, ⟨"17C", true⟩, ⟨"17D", true⟩, ⟨"17E", true⟩, ⟨"18", false⟩, ⟨"18AA", true⟩, ⟨"18A", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", false⟩, ⟨"32", true⟩]
def doc : CompactAct := ⟨"act_2013_6_rev", 2013, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6A", some 6⟩, ⟨"2", "6B", some 7⟩, ⟨"5", "4", some 3⟩, ⟨"6A", "6B", some 7⟩, ⟨"6B", "6A", some 6⟩, ⟨"7", "9", some 10⟩, ⟨"17C", "17B", some 20⟩, ⟨"17E", "17B", some 20⟩, ⟨"17E", "17C", some 21⟩, ⟨"17E", "17D", some 22⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "17A", none⟩, ⟨"9", "194", none⟩, ⟨"17B", "17A", none⟩, ⟨"17C", "17A", none⟩, ⟨"17D", "17A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2013_6_rev

namespace act_2013_33_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩]
def doc : CompactAct := ⟨"act_2013_33_rev", 2013, 33, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "34", some 33⟩, ⟨"2", "42", some 41⟩, ⟨"2", "7", some 6⟩, ⟨"2", "8", some 7⟩, ⟨"2", "9", some 8⟩, ⟨"2", "10", some 9⟩, ⟨"2", "11", some 10⟩, ⟨"2", "16", some 15⟩, ⟨"2", "14", some 13⟩, ⟨"2", "13", some 12⟩, ⟨"6", "16", some 15⟩, ⟨"7", "7", some 6⟩, ⟨"7", "66", some 65⟩, ⟨"7", "13", some 12⟩, ⟨"8", "8", some 7⟩, ⟨"8", "66", some 65⟩, ⟨"8", "13", some 12⟩, ⟨"9", "9", some 8⟩, ⟨"9", "66", some 65⟩, ⟨"9", "13", some 12⟩, ⟨"9", "2", some 1⟩, ⟨"9", "12", some 11⟩, ⟨"10", "9", some 8⟩, ⟨"10", "10", some 9⟩, ⟨"10", "66", some 65⟩, ⟨"10", "13", some 12⟩, ⟨"11", "11", some 10⟩, ⟨"11", "17", some 16⟩, ⟨"11", "66", some 65⟩, ⟨"11", "13", some 12⟩, ⟨"13", "7", some 6⟩, ⟨"13", "8", some 7⟩, ⟨"13", "9", some 8⟩, ⟨"13", "10", some 9⟩, ⟨"13", "11", some 10⟩, ⟨"13", "66", some 65⟩, ⟨"13", "12", some 11⟩, ⟨"15", "16", some 15⟩, ⟨"16", "16", some 15⟩, ⟨"16", "66", some 65⟩, ⟨"17", "7", some 6⟩, ⟨"17", "8", some 7⟩, ⟨"17", "9", some 8⟩, ⟨"17", "10", some 9⟩, ⟨"17", "11", some 10⟩, ⟨"17", "16", some 15⟩, ⟨"18", "94", some 93⟩, ⟨"19", "19", some 18⟩, ⟨"20", "23", some 22⟩, ⟨"22", "9", some 8⟩, ⟨"32", "30", some 29⟩, ⟨"34", "33", some 32⟩, ⟨"35", "94", some 93⟩, ⟨"35", "38", some 37⟩, ⟨"35", "33", some 32⟩, ⟨"35", "39", some 38⟩, ⟨"36", "35", some 34⟩, ⟨"37", "35", some 34⟩, ⟨"38", "35", some 34⟩, ⟨"39", "35", some 34⟩, ⟨"39", "38", some 37⟩, ⟨"39", "94", some 93⟩, ⟨"40", "95", some 94⟩, ⟨"41", "36", some 35⟩, ⟨"41", "34", some 33⟩, ⟨"41", "37", some 36⟩, ⟨"42", "52", some 51⟩, ⟨"42", "61", some 60⟩, ⟨"42", "44", some 43⟩, ⟨"42", "51", some 50⟩, ⟨"42", "63", some 62⟩, ⟨"43", "13", some 12⟩, ⟨"43", "16", some 15⟩, ⟨"43", "46", some 45⟩, ⟨"44", "51", some 50⟩, ⟨"46", "51", some 50⟩, ⟨"47", "46", some 45⟩, ⟨"47", "48", some 47⟩, ⟨"48", "46", some 45⟩, ⟨"48", "96", some 95⟩, ⟨"48", "16", some 15⟩, ⟨"49", "48", some 47⟩, ⟨"50", "97", some 96⟩, ⟨"50", "51", some 50⟩, ⟨"51", "52", some 51⟩, ⟨"51", "46", some 45⟩, ⟨"51", "48", some 47⟩, ⟨"52", "51", some 50⟩, ⟨"52", "98", some 97⟩, ⟨"54", "53", some 52⟩, ⟨"54", "67", some 66⟩, ⟨"54", "55", some 54⟩, ⟨"55", "96", some 95⟩, ⟨"55", "53", some 52⟩, ⟨"55", "16", some 15⟩, ⟨"56", "60", some 59⟩, ⟨"57", "56", some 55⟩, ⟨"57", "96", some 95⟩, ⟨"58", "56", some 55⟩, ⟨"58", "96", some 95⟩, ⟨"59", "97", some 96⟩, ⟨"59", "60", some 59⟩, ⟨"59", "57", some 56⟩, ⟨"60", "57", some 56⟩, ⟨"60", "61", some 60⟩, ⟨"60", "56", some 55⟩, ⟨"61", "60", some 59⟩, ⟨"61", "98", some 97⟩, ⟨"62", "117", some 116⟩, ⟨"63", "53", some 52⟩, ⟨"64", "45", some 44⟩, ⟨"65", "67", some 66⟩, ⟨"68", "67", some 66⟩, ⟨"69", "67", some 66⟩, ⟨"69", "9", some 8⟩, ⟨"70", "67", some 66⟩, ⟨"70", "94", some 93⟩, ⟨"71", "94", some 93⟩, ⟨"72", "71", some 70⟩, ⟨"73", "67", some 66⟩, ⟨"75", "67", some 66⟩, ⟨"75", "99", some 98⟩, ⟨"76", "83", some 82⟩, ⟨"78", "94", some 93⟩, ⟨"79", "79", some 78⟩, ⟨"83", "89", some 88⟩, ⟨"84", "83", some 82⟩, ⟨"85", "83", some 82⟩, ⟨"85", "94", some 93⟩, ⟨"87", "86", some 85⟩, ⟨"88", "83", some 82⟩, ⟨"90", "83", some 82⟩, ⟨"90", "99", some 98⟩, ⟨"91", "83", some 82⟩, ⟨"94", "101", some 100⟩, ⟨"94", "18", some 17⟩, ⟨"94", "35", some 34⟩, ⟨"94", "70", some 69⟩, ⟨"94", "71", some 70⟩, ⟨"94", "67", some 66⟩, ⟨"96", "48", some 47⟩, ⟨"96", "55", some 54⟩, ⟨"97", "50", some 49⟩, ⟨"98", "51", some 50⟩, ⟨"98", "42", some 41⟩, ⟨"98", "57", some 56⟩, ⟨"99", "67", some 66⟩, ⟨"100", "67", some 66⟩, ⟨"100", "71", some 70⟩, ⟨"100", "86", some 85⟩, ⟨"100", "101", some 100⟩, ⟨"101", "94", some 93⟩, ⟨"101", "100", some 99⟩, ⟨"102", "100", some 99⟩, ⟨"105", "107", some 106⟩, ⟨"109", "105", some 104⟩, ⟨"110", "107", some 106⟩, ⟨"112", "113", some 112⟩, ⟨"115", "113", some 112⟩, ⟨"119", "117", some 116⟩, ⟨"120", "122", some 121⟩, ⟨"122", "5", some 4⟩, ⟨"127", "29", some 28⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2013_33_rev

namespace act_2015_44_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩]
def doc : CompactAct := ⟨"act_2015_44_rev", 2015, 44, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "14", some 13⟩, ⟨"2", "18", some 17⟩, ⟨"2", "4", some 3⟩, ⟨"2", "5", some 4⟩, ⟨"18", "31", some 30⟩, ⟨"19", "31", some 30⟩, ⟨"20", "32", some 31⟩, ⟨"28", "15", some 14⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_44_rev

namespace act_2020_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩]
def doc : CompactAct := ⟨"act_2020_14_rev", 2020, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "6", some 5⟩, ⟨"1", "5", some 4⟩, ⟨"1", "4", some 3⟩, ⟨"1", "2", some 1⟩, ⟨"1", "7", some 6⟩, ⟨"1", "13", some 12⟩, ⟨"3", "5", some 4⟩, ⟨"3", "7", some 6⟩, ⟨"6", "11", some 10⟩, ⟨"6", "12", some 11⟩, ⟨"6", "9", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2020_14_rev

namespace act_2021_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩]
def doc : CompactAct := ⟨"act_2021_9_rev", 2021, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2021_9_rev

namespace act_2021_42_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩]
def doc : CompactAct := ⟨"act_2021_42_rev", 2021, 42, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "28", some 27⟩, ⟨"3", "30", some 29⟩, ⟨"5", "29", some 28⟩, ⟨"5", "6", some 5⟩, ⟨"7", "8", some 7⟩, ⟨"9", "6", some 5⟩, ⟨"10", "6", some 5⟩, ⟨"12", "6", some 5⟩, ⟨"12", "14", some 13⟩, ⟨"13", "14", some 13⟩, ⟨"14", "12", some 11⟩, ⟨"14", "6", some 5⟩, ⟨"14", "13", some 12⟩, ⟨"15", "6", some 5⟩, ⟨"15", "16", some 15⟩, ⟨"16", "6", some 5⟩, ⟨"16", "10", some 9⟩, ⟨"17", "6", some 5⟩, ⟨"17", "7", some 6⟩, ⟨"17", "8", some 7⟩, ⟨"17", "14", some 13⟩, ⟨"17", "12", some 11⟩, ⟨"18", "7", some 6⟩, ⟨"18", "8", some 7⟩, ⟨"18", "12", some 11⟩, ⟨"18", "13", some 12⟩, ⟨"19", "6", some 5⟩, ⟨"20", "6", some 5⟩, ⟨"28", "2", some 1⟩, ⟨"30", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2021_42_rev

namespace act_2022_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", false⟩, ⟨"7B", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", false⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", false⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩]
def doc : CompactAct := ⟨"act_2022_26_rev", 2022, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "8", some 9⟩, ⟨"6", "8", some 9⟩, ⟨"6", "10", some 11⟩, ⟨"6", "7", some 6⟩, ⟨"6", "11", some 12⟩, ⟨"8", "11", some 12⟩, ⟨"11", "12", some 13⟩, ⟨"12", "11", some 12⟩, ⟨"12", "6", some 5⟩, ⟨"12", "8", some 9⟩, ⟨"13", "11", some 12⟩, ⟨"13", "12", some 13⟩, ⟨"14", "13", some 14⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2022_26_rev

end IeLaw.RevisedCorpus.Shard19
