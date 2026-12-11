import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard07 (Generated) — 32 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard07
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1939_36_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩]
def doc : CompactAct := ⟨"act_1939_36_rev", 1939, 36, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1939_36_rev

namespace act_1956_46_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩]
def doc : CompactAct := ⟨"act_1956_46_rev", 1956, 46, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 2⟩, ⟨"1", "3", some 3⟩, ⟨"2", "5", some 5⟩, ⟨"4", "6", some 7⟩, ⟨"5A", "7", some 8⟩, ⟨"6", "4", some 4⟩, ⟨"7", "4", some 4⟩, ⟨"7", "5", some 5⟩, ⟨"8A", "8", some 9⟩, ⟨"9", "5", some 5⟩, ⟨"9", "8", some 9⟩, ⟨"14", "13", some 15⟩, ⟨"14", "15", some 17⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"8", "10", some 12⟩, ⟨"9", "10", some 12⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1956_46_rev

namespace act_1962_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"10A", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"11B", true⟩, ⟨"11C", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"13B", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"16B", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"18B", true⟩, ⟨"19", false⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"33A", true⟩, ⟨"33B", true⟩, ⟨"33C", true⟩, ⟨"33D", true⟩, ⟨"33E", true⟩, ⟨"33F", false⟩, ⟨"33G", false⟩, ⟨"33H", false⟩, ⟨"33I", false⟩, ⟨"33J", false⟩, ⟨"33K", false⟩, ⟨"33L", false⟩, ⟨"33M", false⟩, ⟨"33N", false⟩, ⟨"33O", false⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"38A", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", false⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"49A", true⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", false⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩]
def doc : CompactAct := ⟨"act_1962_9_rev", 1962, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "4", some 4⟩, ⟨"2", "18A", some 29⟩, ⟨"2", "16A", some 25⟩, ⟨"2A", "16A", some 25⟩, ⟨"6A", "6", some 6⟩, ⟨"6A", "14A", some 22⟩, ⟨"6A", "13", some 18⟩, ⟨"8", "5", some 5⟩, ⟨"10A", "6A", some 7⟩, ⟨"10A", "11", some 13⟩, ⟨"11", "10A", some 12⟩, ⟨"11A", "7", some 8⟩, ⟨"13", "6A", some 7⟩, ⟨"13", "9", some 10⟩, ⟨"13A", "13", some 18⟩, ⟨"13B", "13", some 18⟩, ⟨"14", "11B", some 15⟩, ⟨"15", "6A", some 7⟩, ⟨"27", "22", some 34⟩, ⟨"29", "60", some 90⟩, ⟨"33", "33A", some 46⟩, ⟨"33", "33E", some 50⟩, ⟨"33", "17", some 27⟩, ⟨"33B", "33", some 45⟩, ⟨"33C", "33", some 45⟩, ⟨"33D", "33", some 45⟩, ⟨"33D", "38", some 65⟩, ⟨"33E", "33", some 45⟩, ⟨"33E", "33A", some 46⟩, ⟨"40", "25", some 37⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1962_9_rev

namespace act_1971_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩]
def doc : CompactAct := ⟨"act_1971_6_rev", 1971, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5A", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1971_6_rev

namespace act_1976_4_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", false⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩]
def doc : CompactAct := ⟨"act_1976_4_rev", 1976, 4, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "12", some 12⟩, ⟨"11", "10", some 10⟩, ⟨"14", "9", some 9⟩, ⟨"15", "14", some 14⟩, ⟨"15", "36", some 37⟩, ⟨"16", "14", some 14⟩, ⟨"18", "19", some 20⟩, ⟨"20", "15A", some 16⟩, ⟨"23", "9", some 9⟩, ⟨"32", "31", some 32⟩, ⟨"34", "14", some 14⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1976_4_rev

namespace act_1977_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"15B", true⟩, ⟨"15C", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩]
def doc : CompactAct := ⟨"act_1977_12_rev", 1977, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "16", some 18⟩, ⟨"1", "18", some 20⟩, ⟨"5", "13", some 12⟩, ⟨"11", "6", some 5⟩, ⟨"13", "5", some 4⟩, ⟨"17", "14", some 13⟩, ⟨"21", "24", some 26⟩, ⟨"22", "2", some 1⟩, ⟨"22", "4", some 3⟩, ⟨"25", "15", some 14⟩, ⟨"27", "3", some 2⟩, ⟨"27", "5", some 4⟩, ⟨"28", "27", some 29⟩, ⟨"29", "15", some 14⟩, ⟨"29", "15C", some 17⟩, ⟨"38", "8", some 7⟩, ⟨"38", "11", some 10⟩, ⟨"38", "28", some 30⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"42", "78", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1977_12_rev

namespace act_1977_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩]
def doc : CompactAct := ⟨"act_1977_28_rev", 1977, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1977_28_rev

namespace act_1981_37_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩]
def doc : CompactAct := ⟨"act_1981_37_rev", 1981, 37, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1981_37_rev

namespace act_1983_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_1983_23_rev", 1983, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "6", some 5⟩, ⟨"1", "2", some 1⟩, ⟨"3", "4", some 3⟩, ⟨"3", "2", some 1⟩, ⟨"4", "3", some 2⟩, ⟨"5", "3", some 2⟩, ⟨"7", "9", some 8⟩, ⟨"7", "2", some 1⟩, ⟨"8", "7", some 6⟩, ⟨"9", "7", some 6⟩, ⟨"12", "8", some 7⟩, ⟨"12", "7", some 6⟩, ⟨"13", "9", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1983_23_rev

namespace act_1991_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"23A", true⟩, ⟨"23B", true⟩, ⟨"23C", true⟩, ⟨"23D", true⟩, ⟨"23E", true⟩, ⟨"23F", true⟩, ⟨"23G", true⟩, ⟨"23H", true⟩, ⟨"23I", true⟩, ⟨"23J", true⟩, ⟨"23K", true⟩, ⟨"23L", true⟩, ⟨"23M", true⟩, ⟨"23N", true⟩, ⟨"23NA", true⟩, ⟨"23NB", true⟩, ⟨"23NC", true⟩, ⟨"23ND", true⟩, ⟨"23NE", true⟩, ⟨"23NF", true⟩, ⟨"23NG", true⟩, ⟨"23NH", false⟩, ⟨"23NI", true⟩, ⟨"23NJ", true⟩, ⟨"23NK", true⟩, ⟨"23NL", true⟩, ⟨"23NM", true⟩, ⟨"23NN", true⟩, ⟨"23NO", true⟩, ⟨"23NP", true⟩, ⟨"23O", true⟩, ⟨"23P", true⟩, ⟨"23Q", true⟩, ⟨"23R", true⟩, ⟨"23S", true⟩, ⟨"23T", true⟩, ⟨"23U", true⟩, ⟨"23V", true⟩, ⟨"23W", true⟩, ⟨"23X", true⟩, ⟨"24", true⟩, ⟨"24A", true⟩, ⟨"25", true⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"35A", true⟩, ⟨"35B", true⟩, ⟨"35C", true⟩, ⟨"35D", true⟩, ⟨"35E", true⟩, ⟨"35F", true⟩, ⟨"35G", true⟩, ⟨"35H", true⟩, ⟨"35I", true⟩, ⟨"35J", true⟩, ⟨"35K", true⟩, ⟨"35L", true⟩, ⟨"35M", true⟩, ⟨"35N", true⟩, ⟨"35O", true⟩, ⟨"35P", true⟩, ⟨"35Q", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"43A", true⟩, ⟨"43B", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"45A", true⟩, ⟨"45B", true⟩, ⟨"45C", true⟩, ⟨"45D", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", false⟩, ⟨"58A", true⟩, ⟨"58B", true⟩, ⟨"58C", true⟩, ⟨"58D", true⟩, ⟨"58DA", true⟩, ⟨"58E", true⟩, ⟨"58F", true⟩, ⟨"58G", true⟩, ⟨"58H", true⟩, ⟨"58I", true⟩, ⟨"58J", true⟩, ⟨"58JA", true⟩, ⟨"58JB", true⟩, ⟨"58JC", true⟩, ⟨"58JD", true⟩, ⟨"58JE", true⟩, ⟨"58K", true⟩, ⟨"58L", true⟩, ⟨"58M", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", false⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩]
def doc : CompactAct := ⟨"act_1991_17_rev", 1991, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "45B", some 106⟩, ⟨"2", "45A", some 105⟩, ⟨"2", "5", some 4⟩, ⟨"3", "69", some 151⟩, ⟨"9", "4", some 3⟩, ⟨"12", "13", some 12⟩, ⟨"12", "35", some 75⟩, ⟨"14", "13", some 12⟩, ⟨"17", "18", some 17⟩, ⟨"17", "13", some 12⟩, ⟨"18", "36", some 93⟩, ⟨"18", "19", some 18⟩, ⟨"20", "7", some 6⟩, ⟨"20", "6", some 5⟩, ⟨"23", "18", some 17⟩, ⟨"23A", "23L", some 34⟩, ⟨"23A", "23C", some 25⟩, ⟨"23A", "23H", some 30⟩, ⟨"23B", "8", some 7⟩, ⟨"23B", "23NF", some 42⟩, ⟨"23B", "23D", some 26⟩, ⟨"23B", "23E", some 27⟩, ⟨"23B", "23ND", some 40⟩, ⟨"23C", "23NF", some 42⟩, ⟨"23C", "23D", some 26⟩, ⟨"23C", "23NG", some 43⟩, ⟨"23D", "23E", some 27⟩, ⟨"23D", "23J", some 32⟩, ⟨"23D", "23N", some 36⟩, ⟨"23D", "24", some 63⟩, ⟨"23D", "23NG", some 43⟩, ⟨"23D", "71", some 153⟩, ⟨"23E", "23J", some 32⟩, ⟨"23E", "23N", some 36⟩, ⟨"23E", "23NG", some 43⟩, ⟨"23F", "7", some 6⟩, ⟨"23G", "23L", some 34⟩, ⟨"23H", "23F", some 28⟩, ⟨"23H", "23J", some 32⟩, ⟨"23H", "23NA", some 37⟩, ⟨"23I", "23J", some 32⟩, ⟨"23I", "23NA", some 37⟩, ⟨"23I", "23G", some 29⟩, ⟨"23I", "23ND", some 40⟩, ⟨"23I", "23NF", some 42⟩, ⟨"23I", "23NG", some 43⟩, ⟨"23J", "23ND", some 40⟩, ⟨"23J", "23NA", some 37⟩, ⟨"23J", "23G", some 29⟩, ⟨"23J", "23H", some 30⟩, ⟨"23J", "23NF", some 42⟩, ⟨"23K", "23F", some 28⟩, ⟨"23L", "23F", some 28⟩, ⟨"23L", "23N", some 36⟩, ⟨"23L", "23M", some 35⟩, ⟨"23L", "23NA", some 37⟩, ⟨"23M", "23L", some 34⟩, ⟨"23M", "23G", some 29⟩, ⟨"23M", "35C", some 78⟩, ⟨"23M", "35B", some 77⟩, ⟨"23N", "23J", some 32⟩, ⟨"23N", "23NA", some 37⟩, ⟨"23N", "23G", some 29⟩, ⟨"23N", "23L", some 34⟩, ⟨"23N", "23F", some 28⟩, ⟨"23N", "23M", some 35⟩, ⟨"23N", "23NF", some 42⟩, ⟨"23NA", "23NF", some 42⟩, ⟨"23NA", "23I", some 31⟩, ⟨"23NA", "23G", some 29⟩, ⟨"23NA", "23M", some 35⟩, ⟨"23NA", "23H", some 30⟩, ⟨"23NA", "23F", some 28⟩, ⟨"23NA", "23J", some 32⟩, ⟨"23NB", "23G", some 29⟩, ⟨"23NB", "23NA", some 37⟩, ⟨"23NC", "23J", some 32⟩, ⟨"23ND", "23NF", some 42⟩, ⟨"23ND", "23NA", some 37⟩, ⟨"23NE", "23NA", some 37⟩, ⟨"23NE", "23G", some 29⟩, ⟨"23NF", "23I", some 31⟩, ⟨"23NF", "23J", some 32⟩, ⟨"23NF", "23NA", some 37⟩, ⟨"23NF", "23G", some 29⟩, ⟨"23NG", "23D", some 26⟩, ⟨"23NG", "23E", some 27⟩, ⟨"23NG", "23I", some 31⟩, ⟨"23NG", "23J", some 32⟩, ⟨"23NG", "23NA", some 37⟩, ⟨"23NG", "23G", some 29⟩, ⟨"23NI", "23NF", some 42⟩, ⟨"23NJ", "23J", some 32⟩, ⟨"23NJ", "23N", some 36⟩, ⟨"23NJ", "23M", some 35⟩, ⟨"23NL", "17", some 16⟩, ⟨"23NL", "18", some 17⟩, ⟨"23NL", "13", some 12⟩, ⟨"23NL", "19", some 18⟩, ⟨"23NM", "23NA", some 37⟩, ⟨"23NO", "23NF", some 42⟩, ⟨"23NP", "23H", some 30⟩, ⟨"23NP", "23L", some 34⟩, ⟨"23NP", "23NI", some 45⟩, ⟨"23NP", "23B", some 24⟩, ⟨"23NP", "23NF", some 42⟩, ⟨"23O", "23S", some 57⟩, ⟨"23P", "23Q", some 55⟩, ⟨"23U", "23P", some 54⟩, ⟨"23U", "19", some 18⟩, ⟨"23U", "13", some 12⟩, ⟨"23V", "13", some 12⟩, ⟨"23W", "23P", some 54⟩, ⟨"23W", "23R", some 56⟩, ⟨"23W", "23T", some 58⟩, ⟨"23W", "23V", some 60⟩, ⟨"23W", "23U", some 59⟩, ⟨"25", "30", some 70⟩, ⟨"28", "31", some 71⟩, ⟨"28", "37", some 94⟩, ⟨"29", "35E", some 80⟩, ⟨"33", "7", some 6⟩, ⟨"35A", "35C", some 78⟩, ⟨"35A", "35L", some 87⟩, ⟨"35B", "24", some 63⟩, ⟨"35B", "35C", some 78⟩, ⟨"35C", "35B", some 77⟩, ⟨"35C", "35O", some 90⟩, ⟨"35C", "35Q", some 92⟩, ⟨"35C", "35E", some 80⟩, ⟨"35C", "35H", some 83⟩, ⟨"35D", "35B", some 77⟩, ⟨"35D", "35E", some 80⟩, ⟨"35D", "25", some 65⟩, ⟨"35E", "24", some 63⟩, ⟨"35E", "35B", some 77⟩, ⟨"35H", "35B", some 77⟩, ⟨"35H", "35C", some 78⟩, ⟨"35H", "23J", some 32⟩, ⟨"35H", "23NE", some 41⟩, ⟨"35H", "23N", some 36⟩, ⟨"35H", "17", some 16⟩, ⟨"35H", "18", some 17⟩, ⟨"35H", "19", some 18⟩, ⟨"35H", "22", some 21⟩, ⟨"35H", "43A", some 101⟩, ⟨"35H", "43B", some 102⟩, ⟨"35H", "37", some 94⟩, ⟨"35H", "47", some 110⟩, ⟨"35H", "25", some 65⟩, ⟨"35H", "24", some 63⟩, ⟨"35H", "23NJ", some 46⟩, ⟨"35H", "23L", some 34⟩, ⟨"35H", "23M", some 35⟩, ⟨"35O", "35N", some 89⟩, ⟨"35O", "35P", some 91⟩, ⟨"35P", "35C", some 78⟩, ⟨"35Q", "35C", some 78⟩, ⟨"35Q", "35B", some 77⟩, ⟨"35Q", "35H", some 83⟩, ⟨"36", "39", some 96⟩, ⟨"37", "4", some 3⟩, ⟨"39", "36", some 93⟩, ⟨"40", "36", some 93⟩, ⟨"41", "36", some 93⟩, ⟨"43", "36", some 93⟩, ⟨"43A", "4", some 3⟩, ⟨"43A", "18", some 17⟩, ⟨"43A", "36", some 93⟩, ⟨"43A", "37", some 94⟩, ⟨"43A", "43B", some 102⟩, ⟨"43B", "43A", some 101⟩, ⟨"43B", "4", some 3⟩, ⟨"43B", "22", some 21⟩, ⟨"43B", "44", some 103⟩, ⟨"43B", "43", some 100⟩, ⟨"45", "45A", some 105⟩, ⟨"45", "45D", some 108⟩, ⟨"45A", "45B", some 106⟩, ⟨"45C", "45", some 104⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"45C", "45B", some 106⟩, ⟨"45D", "45B", some 106⟩, ⟨"46", "28", some 68⟩, ⟨"48", "4", some 3⟩, ⟨"48", "36", some 93⟩, ⟨"48", "67", some 149⟩, ⟨"58A", "58I", some 131⟩, ⟨"58A", "58JD", some 136⟩, ⟨"58A", "58JB", some 134⟩, ⟨"58A", "58JA", some 133⟩, ⟨"58A", "58C", some 124⟩, ⟨"58A", "58JC", some 135⟩, ⟨"58B", "58D", some 125⟩, ⟨"58C", "58B", some 123⟩, ⟨"58D", "58J", some 132⟩, ⟨"58D", "58F", some 128⟩, ⟨"58DA", "58D", some 125⟩, ⟨"58F", "58D", some 125⟩, ⟨"58F", "58JC", some 135⟩, ⟨"58JA", "58J", some 132⟩, ⟨"58JB", "58J", some 132⟩, ⟨"58JD", "58JC", some 135⟩, ⟨"58JD", "58JE", some 137⟩, ⟨"58K", "58J", some 132⟩, ⟨"58K", "58D", some 125⟩, ⟨"58L", "58D", some 125⟩, ⟨"58M", "58D", some 125⟩, ⟨"58M", "58M", some 140⟩, ⟨"58M", "58L", some 139⟩, ⟨"59", "61", some 143⟩, ⟨"59", "63", some 145⟩, ⟨"61", "60", some 142⟩, ⟨"61", "62", some 144⟩, ⟨"62", "61", some 143⟩, ⟨"70", "3", some 2⟩, ⟨"78", "18", some 17⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"6", "10", some 9⟩, ⟨"35Q", "26", some 66⟩, ⟨"48", "55", some 118⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"23A", "155", none⟩, ⟨"23A", "144", none⟩, ⟨"23E", "144", none⟩, ⟨"23NG", "144", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1991_17_rev

namespace act_1992_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", false⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩]
def doc : CompactAct := ⟨"act_1992_2_rev", 1992, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "2", some 1⟩, ⟨"2", "8", some 7⟩, ⟨"2", "15", some 15⟩, ⟨"14A", "14", some 13⟩, ⟨"15", "18", some 18⟩, ⟨"16", "18", some 18⟩, ⟨"17", "18", some 18⟩, ⟨"22", "8", some 7⟩, ⟨"22", "12", some 11⟩, ⟨"27", "18", some 18⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"26", "459", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1992_2_rev

namespace act_1993_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"15B", true⟩, ⟨"15C", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"51A", true⟩, ⟨"51AA", true⟩, ⟨"51AB", false⟩, ⟨"51B", true⟩, ⟨"51C", true⟩, ⟨"51D", true⟩, ⟨"51E", true⟩, ⟨"51F", true⟩, ⟨"51G", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"54A", true⟩, ⟨"54B", true⟩, ⟨"55", true⟩, ⟨"55A", false⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"64A", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"66A", true⟩, ⟨"66B", true⟩, ⟨"66C", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", false⟩, ⟨"77A", false⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"82A", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩]
def doc : CompactAct := ⟨"act_1993_14_rev", 1993, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "16", some 19⟩, ⟨"2", "44", some 47⟩, ⟨"2", "47", some 50⟩, ⟨"2", "50", some 53⟩, ⟨"2", "51", some 54⟩, ⟨"2", "43", some 46⟩, ⟨"2", "10", some 9⟩, ⟨"2", "10A", some 10⟩, ⟨"2", "45", some 48⟩, ⟨"5", "4", some 3⟩, ⟨"5", "10", some 9⟩, ⟨"5", "49", some 52⟩, ⟨"5", "47", some 50⟩, ⟨"5", "7", some 6⟩, ⟨"7", "10", some 9⟩, ⟨"8", "3", some 2⟩, ⟨"10", "13", some 13⟩, ⟨"10", "16", some 19⟩, ⟨"12", "73", some 92⟩, ⟨"12", "4", some 3⟩, ⟨"12", "26", some 29⟩, ⟨"13", "2", some 1⟩, ⟨"15B", "19", some 22⟩, ⟨"17", "41", some 44⟩, ⟨"19", "15B", some 17⟩, ⟨"19", "20", some 23⟩, ⟨"19", "76", some 95⟩, ⟨"20", "51", some 54⟩, ⟨"22", "19", some 22⟩, ⟨"22", "13", some 13⟩, ⟨"27", "26", some 29⟩, ⟨"28", "29", some 32⟩, ⟨"28", "34", some 37⟩, ⟨"29", "28", some 31⟩, ⟨"33", "32", some 35⟩, ⟨"36", "31", some 34⟩, ⟨"36", "28", some 31⟩, ⟨"36", "29", some 32⟩, ⟨"37", "32", some 35⟩, ⟨"38", "32", some 35⟩, ⟨"39", "32", some 35⟩, ⟨"40", "32", some 35⟩, ⟨"43", "49", some 52⟩, ⟨"43", "46", some 49⟩, ⟨"44", "49", some 52⟩, ⟨"45", "49", some 52⟩, ⟨"46", "49", some 52⟩, ⟨"46", "47", some 50⟩, ⟨"46", "54", some 66⟩, ⟨"46", "43", some 46⟩, ⟨"46", "44", some 47⟩, ⟨"47", "49", some 52⟩, ⟨"48", "49", some 52⟩, ⟨"49", "47", some 50⟩, ⟨"50", "51", some 54⟩, ⟨"51", "51", some 54⟩, ⟨"51", "50", some 53⟩, ⟨"51", "49", some 52⟩, ⟨"51A", "51", some 54⟩, ⟨"51A", "50", some 53⟩, ⟨"51B", "51", some 54⟩, ⟨"51E", "51C", some 59⟩, ⟨"51F", "51C", some 59⟩, ⟨"51G", "51E", some 61⟩, ⟨"51G", "51F", some 62⟩, ⟨"51G", "51D", some 60⟩, ⟨"52", "49", some 52⟩, ⟨"52", "10", some 9⟩, ⟨"52", "78", some 98⟩, ⟨"54", "49", some 52⟩, ⟨"54", "54A", some 67⟩, ⟨"54", "43", some 46⟩, ⟨"54A", "54", some 66⟩, ⟨"55", "53", some 65⟩, ⟨"56", "57", some 72⟩, ⟨"57", "58", some 73⟩, ⟨"57", "13", some 13⟩, ⟨"58", "57", some 72⟩, ⟨"59", "63", some 78⟩, ⟨"61", "13", some 13⟩, ⟨"61", "64", some 79⟩, ⟨"64", "61", some 76⟩, ⟨"64", "79", some 99⟩, ⟨"65", "58", some 73⟩, ⟨"65", "63", some 78⟩, ⟨"73", "84", some 105⟩, ⟨"75", "74", some 93⟩, ⟨"81", "46", some 49⟩, ⟨"81", "64", some 79⟩, ⟨"81", "43", some 46⟩, ⟨"81", "73", some 92⟩, ⟨"81", "80", some 100⟩, ⟨"82A", "82", some 102⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"52", "55A", some 70⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1993_14_rev

namespace act_1994_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", false⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩]
def doc : CompactAct := ⟨"act_1994_12_rev", 1994, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "24", some 24⟩, ⟨"2", "18", some 18⟩, ⟨"2", "15", some 15⟩, ⟨"2", "25", some 25⟩, ⟨"2", "26", some 26⟩, ⟨"2", "23", some 23⟩, ⟨"2", "42", some 42⟩, ⟨"2", "14", some 14⟩, ⟨"2", "38", some 38⟩, ⟨"2", "28", some 28⟩, ⟨"2", "29", some 29⟩, ⟨"2", "31", some 31⟩, ⟨"2", "13", some 13⟩, ⟨"2", "39", some 39⟩, ⟨"2", "49", some 49⟩, ⟨"3", "23", some 23⟩, ⟨"6", "2", some 1⟩, ⟨"10", "11", some 11⟩, ⟨"10A", "10", some 9⟩, ⟨"10A", "11", some 11⟩, ⟨"10A", "12", some 12⟩, ⟨"11", "10", some 9⟩, ⟨"13", "10", some 9⟩, ⟨"14", "13", some 13⟩, ⟨"15", "37", some 37⟩, ⟨"16", "42", some 42⟩, ⟨"23", "32", some 32⟩, ⟨"26", "32", some 32⟩, ⟨"28", "2", some 1⟩, ⟨"29", "2", some 1⟩, ⟨"30", "2", some 1⟩, ⟨"31", "14", some 14⟩, ⟨"31", "31", some 31⟩, ⟨"32", "2", some 1⟩, ⟨"33", "2", some 1⟩, ⟨"35", "33", some 33⟩, ⟨"36", "26", some 26⟩, ⟨"36", "40", some 40⟩, ⟨"37", "34", some 34⟩, ⟨"38", "34", some 34⟩, ⟨"38", "33", some 33⟩, ⟨"38", "39", some 39⟩, ⟨"39", "28", some 28⟩, ⟨"39", "29", some 29⟩, ⟨"39", "38", some 38⟩, ⟨"39", "6", some 5⟩, ⟨"41", "58", some 58⟩, ⟨"41", "42", some 42⟩, ⟨"41", "44", some 44⟩, ⟨"43", "6", some 5⟩, ⟨"44", "42", some 42⟩, ⟨"44", "45", some 45⟩, ⟨"47", "34", some 34⟩, ⟨"47", "16", some 16⟩, ⟨"53", "47", some 47⟩, ⟨"53", "48", some 48⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "60", none⟩, ⟨"2", "129", none⟩, ⟨"2", "76", none⟩, ⟨"2", "79", none⟩, ⟨"2", "96", none⟩, ⟨"2", "68", none⟩, ⟨"2", "130", none⟩, ⟨"2", "133", none⟩, ⟨"30", "86", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1994_12_rev

namespace act_1994_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"7AB", true⟩, ⟨"7AC", true⟩, ⟨"7B", true⟩, ⟨"7C", true⟩, ⟨"7D", true⟩, ⟨"7E", true⟩, ⟨"7F", true⟩, ⟨"7G", true⟩, ⟨"7H", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"11B", true⟩, ⟨"11C", true⟩, ⟨"11D", true⟩, ⟨"11E", true⟩, ⟨"11F", true⟩, ⟨"11G", true⟩, ⟨"12", false⟩, ⟨"12A", false⟩, ⟨"12B", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"18B", true⟩, ⟨"18C", true⟩, ⟨"18D", true⟩, ⟨"18E", true⟩, ⟨"18F", true⟩, ⟨"18G", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"33A", false⟩, ⟨"33B", true⟩, ⟨"34", true⟩, ⟨"35", true⟩]
def doc : CompactAct := ⟨"act_1994_16_rev", 1994, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1A", "7", some 10⟩, ⟨"2", "18E", some 45⟩, ⟨"2", "20", some 49⟩, ⟨"2", "7", some 10⟩, ⟨"2", "19", some 48⟩, ⟨"2", "1A", some 1⟩, ⟨"2", "14", some 36⟩, ⟨"2", "6A", some 8⟩, ⟨"2", "11A", some 25⟩, ⟨"3", "11E", some 29⟩, ⟨"6A", "11E", some 29⟩, ⟨"6A", "7D", some 16⟩, ⟨"6A", "7AB", some 12⟩, ⟨"6A", "7F", some 18⟩, ⟨"6A", "11D", some 28⟩, ⟨"6A", "11C", some 27⟩, ⟨"7", "7A", some 11⟩, ⟨"7A", "10", some 23⟩, ⟨"7A", "7", some 10⟩, ⟨"7A", "7A", some 11⟩, ⟨"7AB", "7", some 10⟩, ⟨"7AC", "11E", some 29⟩, ⟨"7B", "7A", some 11⟩, ⟨"7C", "11C", some 27⟩, ⟨"7E", "11C", some 27⟩, ⟨"7H", "2", some 2⟩, ⟨"9", "8", some 21⟩, ⟨"10", "2", some 2⟩, ⟨"11A", "11E", some 29⟩, ⟨"11A", "11F", some 30⟩, ⟨"11C", "11F", some 30⟩, ⟨"11D", "7F", some 18⟩, ⟨"11D", "11C", some 27⟩, ⟨"11E", "7AB", some 12⟩, ⟨"11F", "11C", some 27⟩, ⟨"11G", "11C", some 27⟩, ⟨"18A", "18B", some 42⟩, ⟨"18B", "18C", some 43⟩, ⟨"18E", "18F", some 46⟩, ⟨"18E", "23", some 52⟩, ⟨"21", "1A", some 1⟩, ⟨"33", "32", some 61⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1994_16_rev

namespace act_1995_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"20A", true⟩, ⟨"20B", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"22", true⟩, ⟨"22A", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"25B", true⟩, ⟨"25C", false⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"34", true⟩]
def doc : CompactAct := ⟨"act_1995_17_rev", 1995, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "21", some 24⟩, ⟨"6", "22", some 26⟩, ⟨"7", "10", some 9⟩, ⟨"7", "21", some 24⟩, ⟨"10", "18A", some 19⟩, ⟨"10", "2", some 1⟩, ⟨"10", "19", some 20⟩, ⟨"10", "20", some 21⟩, ⟨"10A", "10", some 9⟩, ⟨"13", "10", some 9⟩, ⟨"13", "19", some 20⟩, ⟨"13", "20B", some 23⟩, ⟨"13", "16", some 16⟩, ⟨"13", "2", some 1⟩, ⟨"17", "18", some 18⟩, ⟨"18", "17", some 17⟩, ⟨"18", "10", some 9⟩, ⟨"18", "13", some 13⟩, ⟨"18", "20", some 21⟩, ⟨"19", "20", some 21⟩, ⟨"20B", "19", some 20⟩, ⟨"21A", "21", some 24⟩, ⟨"22A", "25A", some 31⟩, ⟨"23", "24", some 29⟩, ⟨"23", "25", some 30⟩, ⟨"24", "23", some 28⟩, ⟨"24", "22", some 26⟩, ⟨"24", "24", some 29⟩, ⟨"25", "24", some 29⟩, ⟨"25", "22", some 26⟩, ⟨"25A", "22", some 26⟩, ⟨"26", "21", some 24⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1995_17_rev

namespace act_1996_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", true⟩]
def doc : CompactAct := ⟨"act_1996_29_rev", 1996, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"2", "5", some 4⟩, ⟨"4", "2", some 1⟩, ⟨"4", "4", some 3⟩, ⟨"5", "4", some 3⟩, ⟨"5", "2", some 1⟩, ⟨"6", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"6", "7", some 6⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_29_rev

namespace act_2000_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"37A", true⟩, ⟨"38", true⟩, ⟨"38A", true⟩, ⟨"39", false⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩]
def doc : CompactAct := ⟨"act_2000_8_rev", 2000, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"3", "3", some 2⟩, ⟨"3", "6", some 5⟩, ⟨"4", "5", some 4⟩, ⟨"4", "6", some 5⟩, ⟨"5", "7", some 6⟩, ⟨"5", "6", some 5⟩, ⟨"5", "8", some 8⟩, ⟨"5", "41", some 45⟩, ⟨"7", "10", some 10⟩, ⟨"7A", "2", some 1⟩, ⟨"7A", "7", some 6⟩, ⟨"8", "4", some 3⟩, ⟨"8", "10", some 10⟩, ⟨"9", "8", some 8⟩, ⟨"10", "8", some 8⟩, ⟨"11", "7", some 6⟩, ⟨"15", "34", some 36⟩, ⟨"16", "5", some 4⟩, ⟨"16", "8", some 8⟩, ⟨"20", "21", some 21⟩, ⟨"21A", "21", some 21⟩, ⟨"21A", "28", some 30⟩, ⟨"21A", "31", some 33⟩, ⟨"23", "12", some 12⟩, ⟨"23", "21", some 21⟩, ⟨"24", "21", some 21⟩, ⟨"24", "25", some 26⟩, ⟨"25", "21", some 21⟩, ⟨"25", "24", some 25⟩, ⟨"25", "27", some 29⟩, ⟨"25A", "24", some 25⟩, ⟨"26", "25", some 26⟩, ⟨"26", "21", some 21⟩, ⟨"27", "25", some 26⟩, ⟨"27", "23", some 24⟩, ⟨"27", "21", some 21⟩, ⟨"28", "25", some 26⟩, ⟨"30", "29", some 31⟩, ⟨"31", "25", some 26⟩, ⟨"31", "41", some 45⟩, ⟨"35", "33", some 35⟩, ⟨"35", "34", some 36⟩, ⟨"36", "30", some 32⟩, ⟨"36", "35", some 37⟩, ⟨"37", "33", some 35⟩, ⟨"37A", "37", some 39⟩, ⟨"38A", "23", some 24⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"23", "17", some 17⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2000_8_rev

namespace act_2003_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩]
def doc : CompactAct := ⟨"act_2003_15_rev", 2003, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "21", some 20⟩, ⟨"2", "9", some 8⟩, ⟨"2", "4", some 3⟩, ⟨"2", "5", some 4⟩, ⟨"2", "11", some 10⟩, ⟨"4", "2", some 1⟩, ⟨"5", "6", some 5⟩, ⟨"6", "5", some 4⟩, ⟨"8", "5", some 4⟩, ⟨"11", "5", some 4⟩, ⟨"11", "22", some 21⟩, ⟨"15", "5", some 4⟩, ⟨"15", "11", some 10⟩, ⟨"15", "12", some 11⟩, ⟨"19", "8", some 7⟩, ⟨"19", "14", some 13⟩, ⟨"19", "22", some 21⟩, ⟨"21", "12", some 11⟩, ⟨"23", "5", some 4⟩, ⟨"23", "6", some 5⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_15_rev

namespace act_2004_33_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"34A", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"57A", true⟩, ⟨"57B", true⟩, ⟨"57C", true⟩, ⟨"57D", true⟩, ⟨"57E", true⟩, ⟨"57F", true⟩, ⟨"58", true⟩, ⟨"58A", true⟩, ⟨"58B", true⟩, ⟨"58C", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩]
def doc : CompactAct := ⟨"act_2004_33_rev", 2004, 33, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6", some 5⟩, ⟨"2", "36", some 36⟩, ⟨"2", "39", some 39⟩, ⟨"2", "23", some 22⟩, ⟨"2", "11", some 10⟩, ⟨"2", "12", some 11⟩, ⟨"2", "3", some 2⟩, ⟨"2", "33", some 32⟩, ⟨"2", "43", some 43⟩, ⟨"2", "45", some 45⟩, ⟨"2", "25", some 24⟩, ⟨"2", "44", some 44⟩, ⟨"2", "7", some 6⟩, ⟨"5", "7", some 6⟩, ⟨"5", "44", some 44⟩, ⟨"5", "6", some 5⟩, ⟨"6", "7", some 6⟩, ⟨"6", "5", some 4⟩, ⟨"6", "17", some 16⟩, ⟨"7", "6", some 5⟩, ⟨"7", "34", some 33⟩, ⟨"8", "5", some 4⟩, ⟨"13", "23", some 22⟩, ⟨"13", "43", some 43⟩, ⟨"13", "51", some 51⟩, ⟨"13", "52", some 52⟩, ⟨"13", "48", some 48⟩, ⟨"13", "49", some 49⟩, ⟨"13", "19", some 18⟩, ⟨"14", "15", some 14⟩, ⟨"17", "5", some 4⟩, ⟨"20", "48", some 48⟩, ⟨"20", "15", some 14⟩, ⟨"20", "16", some 15⟩, ⟨"20", "17", some 16⟩, ⟨"20", "18", some 17⟩, ⟨"20", "19", some 18⟩, ⟨"20", "23", some 22⟩, ⟨"23", "13", some 12⟩, ⟨"23", "24", some 23⟩, ⟨"23", "16", some 15⟩, ⟨"23", "62", some 71⟩, ⟨"25", "26", some 25⟩, ⟨"26", "25", some 24⟩, ⟨"34", "57", some 57⟩, ⟨"34", "58", some 64⟩, ⟨"34", "43", some 43⟩, ⟨"34", "7", some 6⟩, ⟨"34A", "34", some 33⟩, ⟨"36", "58", some 64⟩, ⟨"37", "58", some 64⟩, ⟨"43", "44", some 44⟩, ⟨"43", "45", some 45⟩, ⟨"49", "13", some 12⟩, ⟨"55", "54", some 54⟩, ⟨"56", "55", some 55⟩, ⟨"56", "13", some 12⟩, ⟨"57", "23", some 22⟩, ⟨"57A", "30", some 29⟩, ⟨"57A", "57B", some 59⟩, ⟨"57C", "57B", some 59⟩, ⟨"57D", "57B", some 59⟩, ⟨"57E", "13", some 12⟩, ⟨"58A", "30", some 29⟩, ⟨"62", "60", some 69⟩, ⟨"62", "23", some 22⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_33_rev

namespace act_2007_19_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"8A", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"24A", true⟩, ⟨"24B", true⟩, ⟨"24C", true⟩, ⟨"24D", true⟩, ⟨"24E", true⟩, ⟨"24F", true⟩, ⟨"24G", true⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"44A", true⟩, ⟨"44B", true⟩, ⟨"44C", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"63A", true⟩, ⟨"63B", true⟩, ⟨"63C", true⟩, ⟨"63D", true⟩, ⟨"63E", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"66A", true⟩, ⟨"66B", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"74A", false⟩, ⟨"75", true⟩, ⟨"76", false⟩, ⟨"77", true⟩, ⟨"77A", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"84A", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"86A", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩]
def doc : CompactAct := ⟨"act_2007_19_rev", 2007, 19, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "4", some 3⟩, ⟨"2", "92", some 113⟩, ⟨"2", "93", some 114⟩, ⟨"2", "99", some 120⟩, ⟨"3", "24B", some 26⟩, ⟨"3", "1", some 0⟩, ⟨"24B", "3", some 2⟩, ⟨"24C", "24B", some 26⟩, ⟨"24D", "24B", some 26⟩, ⟨"24E", "24B", some 26⟩, ⟨"24F", "24B", some 26⟩, ⟨"24F", "79", some 98⟩, ⟨"42", "99", some 120⟩, ⟨"47", "43", some 50⟩, ⟨"49", "48", some 58⟩, ⟨"51", "50", some 60⟩, ⟨"54", "53", some 63⟩, ⟨"56", "55", some 65⟩, ⟨"57", "49", some 59⟩, ⟨"58", "57", some 67⟩, ⟨"62", "61", some 71⟩, ⟨"63", "62", some 72⟩, ⟨"63A", "63D", some 77⟩, ⟨"63C", "63B", some 75⟩, ⟨"63D", "63C", some 76⟩, ⟨"63D", "63B", some 75⟩, ⟨"63E", "79", some 98⟩, ⟨"63E", "63B", some 75⟩, ⟨"65", "71", some 88⟩, ⟨"67", "48", some 58⟩, ⟨"67", "55", some 65⟩, ⟨"67", "65", some 80⟩, ⟨"67", "66B", some 83⟩, ⟨"67", "50", some 60⟩, ⟨"67", "92", some 113⟩, ⟨"67", "62", some 72⟩, ⟨"67", "71", some 88⟩, ⟨"69", "55", some 65⟩, ⟨"69", "49", some 59⟩, ⟨"69", "50", some 60⟩, ⟨"69", "47", some 57⟩, ⟨"69", "74", some 91⟩, ⟨"69", "41", some 48⟩, ⟨"71", "59", some 69⟩, ⟨"71", "60", some 70⟩, ⟨"72", "71", some 88⟩, ⟨"73", "59", some 69⟩, ⟨"73", "60", some 70⟩, ⟨"73", "71", some 88⟩, ⟨"73", "75", some 93⟩, ⟨"73", "74", some 91⟩, ⟨"75", "57", some 67⟩, ⟨"78", "65", some 80⟩, ⟨"79", "65", some 80⟩, ⟨"79", "47", some 57⟩, ⟨"81", "65", some 80⟩, ⟨"81", "74", some 91⟩, ⟨"82", "47", some 57⟩, ⟨"83", "65", some 80⟩, ⟨"83", "80", some 99⟩, ⟨"83", "82", some 101⟩, ⟨"84", "65", some 80⟩, ⟨"84A", "65", some 80⟩, ⟨"85", "47", some 57⟩, ⟨"86", "86A", some 107⟩, ⟨"86", "81", some 100⟩, ⟨"86", "71", some 88⟩, ⟨"86", "73", some 90⟩, ⟨"86", "75", some 93⟩, ⟨"86", "85", some 105⟩, ⟨"86A", "63D", some 77⟩, ⟨"86A", "86", some 106⟩, ⟨"88", "71", some 88⟩, ⟨"88", "74", some 91⟩, ⟨"89", "88", some 109⟩, ⟨"90", "88", some 109⟩, ⟨"92", "4", some 3⟩, ⟨"93", "4", some 3⟩, ⟨"93", "50", some 60⟩, ⟨"93", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"2", "6", some 5⟩, ⟨"67", "39", some 46⟩, ⟨"79", "13", some 13⟩, ⟨"85", "22", some 22⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_19_rev

namespace act_2007_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩]
def doc : CompactAct := ⟨"act_2007_26_rev", 2007, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "21", some 20⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"19", "226", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2007_26_rev

namespace act_2009_5_rev
def sc_0 : Array CompactSec := #[⟨"1", false⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩]
def doc : CompactAct := ⟨"act_2009_5_rev", 2009, 5, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"3", "2", some 1⟩, ⟨"4", "3", some 2⟩, ⟨"4", "5", some 4⟩, ⟨"4", "2", some 1⟩, ⟨"6", "2", some 1⟩, ⟨"7", "2", some 1⟩, ⟨"8", "2", some 1⟩, ⟨"10", "9", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "1", some 0⟩, ⟨"9", "13", some 12⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_5_rev

namespace act_2009_18_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"2B", true⟩, ⟨"2C", true⟩, ⟨"2D", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"22A", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"36A", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"46A", true⟩, ⟨"46B", true⟩, ⟨"46C", true⟩, ⟨"46D", true⟩, ⟨"46E", true⟩, ⟨"46F", true⟩, ⟨"46G", true⟩, ⟨"46H", true⟩, ⟨"46I", true⟩, ⟨"46J", true⟩, ⟨"46K", true⟩, ⟨"46L", true⟩, ⟨"46M", true⟩, ⟨"46N", true⟩, ⟨"46O", true⟩, ⟨"46P", true⟩, ⟨"46Q", true⟩, ⟨"46R", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", false⟩, ⟨"75", false⟩, ⟨"76", false⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"128A", false⟩, ⟨"128B", false⟩, ⟨"128C", false⟩, ⟨"128D", false⟩, ⟨"128E", false⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"139A", true⟩, ⟨"139B", true⟩, ⟨"139C", true⟩, ⟨"139D", true⟩, ⟨"139E", true⟩, ⟨"139F", true⟩, ⟨"139G", true⟩, ⟨"139H", true⟩, ⟨"139I", true⟩, ⟨"139J", true⟩, ⟨"139K", true⟩, ⟨"139L", true⟩]
def sc_1 : Array CompactSec := #[⟨"139M", true⟩, ⟨"139N", true⟩, ⟨"139O", true⟩, ⟨"139P", true⟩, ⟨"139Q", true⟩, ⟨"139R", true⟩, ⟨"139S", true⟩, ⟨"139T", true⟩, ⟨"139U", true⟩, ⟨"139V", true⟩, ⟨"139W", true⟩, ⟨"139X", true⟩, ⟨"139Y", true⟩, ⟨"139Z", true⟩, ⟨"139ZA", true⟩, ⟨"139ZB", true⟩, ⟨"139ZC", true⟩, ⟨"139ZD", true⟩, ⟨"139ZE", true⟩, ⟨"139ZF", true⟩, ⟨"139ZG", true⟩, ⟨"139ZGA", true⟩, ⟨"139ZH", true⟩, ⟨"139ZI", true⟩, ⟨"139ZJ", true⟩, ⟨"139ZJA", true⟩, ⟨"139ZK", true⟩, ⟨"139ZKA", true⟩, ⟨"139ZL", true⟩, ⟨"139ZLA", true⟩, ⟨"139ZLB", true⟩, ⟨"139ZM", true⟩, ⟨"139ZMA", true⟩, ⟨"139ZN", true⟩, ⟨"139ZO", true⟩, ⟨"139ZP", true⟩, ⟨"139ZQ", true⟩, ⟨"139ZR", true⟩, ⟨"139ZS", true⟩, ⟨"139ZSA", true⟩, ⟨"139ZT", true⟩, ⟨"139ZU", true⟩, ⟨"139ZV", true⟩, ⟨"139ZW", true⟩, ⟨"139ZX", true⟩, ⟨"139ZY", true⟩, ⟨"139ZZ", true⟩, ⟨"139ZZA", true⟩, ⟨"139ZZAA", true⟩, ⟨"139ZZB", true⟩, ⟨"139ZZBA", true⟩, ⟨"139ZZBB", true⟩, ⟨"139ZZC", true⟩, ⟨"139ZZCA", true⟩, ⟨"139ZZCB", true⟩, ⟨"139ZZD", true⟩, ⟨"139ZZE", true⟩, ⟨"139ZZF", true⟩, ⟨"139ZZG", true⟩, ⟨"139ZZGA", true⟩, ⟨"139ZZGB", true⟩, ⟨"139ZZH", true⟩, ⟨"139ZZI", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"155A", false⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"159A", true⟩, ⟨"159B", true⟩, ⟨"159C", true⟩, ⟨"159D", true⟩, ⟨"159E", true⟩, ⟨"159F", true⟩, ⟨"159G", true⟩, ⟨"159H", true⟩, ⟨"159I", true⟩, ⟨"159J", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", false⟩, ⟨"175", false⟩, ⟨"176", false⟩, ⟨"177", false⟩, ⟨"178", false⟩, ⟨"179", false⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩]
def doc : CompactAct := ⟨"act_2009_18_rev", 2009, 18, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"2", "63", some 86⟩, ⟨"2", "139ZZH", some 241⟩, ⟨"2", "11", some 14⟩, ⟨"2", "71", some 94⟩, ⟨"2", "139E", some 172⟩, ⟨"2", "89", some 112⟩, ⟨"2", "5", some 8⟩, ⟨"2", "114", some 137⟩, ⟨"2", "118", some 141⟩, ⟨"2", "139A", some 168⟩, ⟨"2", "46N", some 65⟩, ⟨"2", "46O", some 66⟩, ⟨"2", "129", some 157⟩, ⟨"2", "131", some 159⟩, ⟨"2", "139K", some 178⟩, ⟨"2", "153", some 256⟩, ⟨"2", "121", some 144⟩, ⟨"2", "70", some 93⟩, ⟨"2", "140", some 243⟩, ⟨"2C", "2A", some 2⟩, ⟨"2D", "147", some 250⟩, ⟨"2D", "149", some 252⟩, ⟨"8", "17", some 20⟩, ⟨"8", "48", some 71⟩, ⟨"8", "50", some 73⟩, ⟨"8", "139ZE", some 198⟩, ⟨"13", "14", some 17⟩, ⟨"13", "11", some 14⟩, ⟨"14", "11", some 14⟩, ⟨"15", "12", some 15⟩, ⟨"21", "64", some 87⟩, ⟨"21", "139E", some 172⟩, ⟨"21", "22", some 25⟩, ⟨"28", "27", some 31⟩, ⟨"33", "48", some 71⟩, ⟨"33", "201", some 315⟩, ⟨"36", "20", some 23⟩, ⟨"36A", "36", some 40⟩, ⟨"37", "12", some 15⟩, ⟨"37", "20", some 23⟩, ⟨"46A", "2A", some 2⟩, ⟨"46B", "46H", some 59⟩, ⟨"46C", "46B", some 53⟩, ⟨"46C", "46H", some 59⟩, ⟨"46D", "46B", some 53⟩, ⟨"46D", "46C", some 54⟩, ⟨"46F", "46B", some 53⟩, ⟨"46F", "46D", some 55⟩, ⟨"46F", "46E", some 56⟩, ⟨"46G", "46D", some 55⟩, ⟨"46H", "46A", some 52⟩, ⟨"46H", "46B", some 53⟩, ⟨"46N", "46L", some 63⟩, ⟨"46O", "46M", some 64⟩, ⟨"46R", "46O", some 66⟩, ⟨"47", "48", some 71⟩, ⟨"48", "46J", some 61⟩, ⟨"48", "46P", some 67⟩, ⟨"48", "106", some 129⟩, ⟨"48", "127", some 150⟩, ⟨"48", "47", some 70⟩, ⟨"48", "139ZI", some 203⟩, ⟨"51", "50", some 73⟩, ⟨"58", "59", some 82⟩, ⟨"58", "63", some 86⟩, ⟨"58", "3", some 6⟩, ⟨"59", "60", some 83⟩, ⟨"61", "129", some 157⟩, ⟨"62", "181", some 295⟩, ⟨"65", "66", some 89⟩, ⟨"66", "65", some 88⟩, ⟨"67", "65", some 88⟩, ⟨"67", "66", some 89⟩, ⟨"68", "46L", some 63⟩, ⟨"69", "66", some 89⟩, ⟨"70", "139", some 167⟩, ⟨"70", "116", some 139⟩, ⟨"71", "46J", some 61⟩, ⟨"71", "21", some 24⟩, ⟨"71", "2A", some 2⟩, ⟨"72", "77", some 100⟩, ⟨"77", "132", some 160⟩, ⟨"77", "133", some 161⟩, ⟨"77", "59", some 82⟩, ⟨"77", "70", some 93⟩, ⟨"78", "71", some 94⟩, ⟨"81", "83", some 106⟩, ⟨"81", "84", some 107⟩, ⟨"81", "82", some 105⟩, ⟨"84", "93", some 116⟩, ⟨"84", "81", some 104⟩, ⟨"84", "83", some 106⟩, ⟨"87", "114", some 137⟩, ⟨"93", "94", some 117⟩, ⟨"102", "99", some 122⟩, ⟨"102", "101", some 124⟩, ⟨"102", "110", some 133⟩, ⟨"103", "114", some 137⟩, ⟨"103", "118", some 141⟩, ⟨"103", "123", some 146⟩, ⟨"109", "110", some 133⟩, ⟨"110", "114", some 137⟩, ⟨"111", "114", some 137⟩, ⟨"111", "118", some 141⟩, ⟨"114", "118", some 141⟩, ⟨"118", "123", some 146⟩, ⟨"118", "33", some 37⟩, ⟨"120", "114", some 137⟩, ⟨"120", "118", some 141⟩, ⟨"121", "114", some 137⟩, ⟨"121", "118", some 141⟩, ⟨"122", "132", some 160⟩, ⟨"122", "133", some 161⟩, ⟨"122", "114", some 137⟩, ⟨"122", "118", some 141⟩, ⟨"123", "156", some 260⟩, ⟨"123", "33", some 37⟩, ⟨"124", "123", some 146⟩, ⟨"128", "125", some 148⟩, ⟨"128", "127", some 150⟩, ⟨"129", "134", some 162⟩, ⟨"129", "132", some 160⟩, ⟨"129", "133", some 161⟩, ⟨"130", "114", some 137⟩, ⟨"130", "132", some 160⟩, ⟨"131", "114", some 137⟩, ⟨"132", "130", some 158⟩, ⟨"132", "136", some 164⟩, ⟨"132", "71", some 94⟩, ⟨"133", "136", some 164⟩, ⟨"133", "71", some 94⟩, ⟨"137", "136", some 164⟩, ⟨"137", "130", some 158⟩, ⟨"138", "137", some 165⟩, ⟨"138", "135", some 163⟩, ⟨"138", "132", some 160⟩, ⟨"139", "118", some 141⟩, ⟨"139", "60", some 83⟩, ⟨"139", "59", some 82⟩, ⟨"139A", "139B", some 169⟩, ⟨"139B", "139A", some 168⟩, ⟨"139B", "139C", some 170⟩, ⟨"139C", "139B", some 169⟩, ⟨"139C", "19", some 22⟩, ⟨"139E", "139G", some 174⟩, ⟨"139F", "139E", some 172⟩, ⟨"139F", "139J", some 177⟩, ⟨"139G", "139E", some 172⟩, ⟨"139G", "139F", some 173⟩, ⟨"139H", "19", some 22⟩, ⟨"139K", "139L", some 179⟩, ⟨"139L", "19", some 22⟩, ⟨"139L", "139A", some 168⟩, ⟨"139M", "139ZF", some 199⟩, ⟨"139N", "19", some 22⟩, ⟨"139N", "139K", some 178⟩, ⟨"139R", "139V", some 189⟩, ⟨"139S", "139U", some 188⟩, ⟨"139S", "139A", some 168⟩, ⟨"139T", "139ZZD", some 235⟩, ⟨"139T", "139V", some 189⟩, ⟨"139V", "139R", some 185⟩, ⟨"139V", "139S", some 186⟩, ⟨"139W", "139V", some 189⟩, ⟨"139W", "19", some 22⟩, ⟨"139X", "139V", some 189⟩, ⟨"139X", "139L", some 179⟩, ⟨"139Y", "139V", some 189⟩, ⟨"139Z", "139A", some 168⟩, ⟨"139Z", "19", some 22⟩, ⟨"139ZA", "139Z", some 193⟩, ⟨"139ZA", "139ZF", some 199⟩, ⟨"139ZB", "139Z", some 193⟩, ⟨"139ZD", "139Z", some 193⟩, ⟨"139ZE", "139Z", some 193⟩, ⟨"139ZF", "19", some 22⟩, ⟨"139ZG", "139ZH", some 202⟩, ⟨"139ZG", "46J", some 61⟩, ⟨"139ZG", "46P", some 67⟩, ⟨"139ZG", "106", some 129⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"139ZG", "127", some 150⟩, ⟨"139ZG", "159B", some 265⟩, ⟨"139ZG", "159C", some 266⟩, ⟨"139ZG", "139ZK", some 206⟩, ⟨"139ZG", "139ZLB", some 210⟩, ⟨"139ZI", "139ZG", some 200⟩, ⟨"139ZJ", "139ZI", some 203⟩, ⟨"139ZJA", "139ZI", some 203⟩, ⟨"139ZK", "139ZI", some 203⟩, ⟨"139ZK", "139ZG", some 200⟩, ⟨"139ZK", "139ZN", some 213⟩, ⟨"139ZK", "139ZL", some 208⟩, ⟨"139ZK", "139ZS", some 218⟩, ⟨"139ZKA", "139ZK", some 206⟩, ⟨"139ZL", "139ZK", some 206⟩, ⟨"139ZLA", "139ZK", some 206⟩, ⟨"139ZLA", "139ZI", some 203⟩, ⟨"139ZLA", "139ZX", some 224⟩, ⟨"139ZLA", "139ZY", some 225⟩, ⟨"139ZLA", "139ZZA", some 227⟩, ⟨"139ZLB", "139ZS", some 218⟩, ⟨"139ZLB", "139ZI", some 203⟩, ⟨"139ZM", "139ZI", some 203⟩, ⟨"139ZM", "139ZJ", some 204⟩, ⟨"139ZM", "139ZK", some 206⟩, ⟨"139ZMA", "139ZI", some 203⟩, ⟨"139ZMA", "139ZM", some 211⟩, ⟨"139ZMA", "139ZSA", some 219⟩, ⟨"139ZN", "139ZK", some 206⟩, ⟨"139ZN", "139ZKA", some 207⟩, ⟨"139ZO", "139ZN", some 213⟩, ⟨"139ZP", "139ZN", some 213⟩, ⟨"139ZP", "139ZO", some 214⟩, ⟨"139ZP", "139ZK", some 206⟩, ⟨"139ZP", "139ZKA", some 207⟩, ⟨"139ZQ", "139ZI", some 203⟩, ⟨"139ZR", "139ZM", some 211⟩, ⟨"139ZR", "139ZS", some 218⟩, ⟨"139ZS", "139ZM", some 211⟩, ⟨"139ZS", "139ZX", some 224⟩, ⟨"139ZS", "139ZY", some 225⟩, ⟨"139ZS", "139ZR", some 217⟩, ⟨"139ZS", "139ZW", some 223⟩, ⟨"139ZS", "139ZG", some 200⟩, ⟨"139ZSA", "139ZS", some 218⟩, ⟨"139ZSA", "139ZI", some 203⟩, ⟨"139ZT", "139ZS", some 218⟩, ⟨"139ZT", "139ZX", some 224⟩, ⟨"139ZT", "139ZY", some 225⟩, ⟨"139ZT", "139ZW", some 223⟩, ⟨"139ZT", "139ZU", some 221⟩, ⟨"139ZT", "139ZG", some 200⟩, ⟨"139ZU", "139ZS", some 218⟩, ⟨"139ZU", "139ZW", some 223⟩, ⟨"139ZU", "139ZT", some 220⟩, ⟨"139ZV", "139ZS", some 218⟩, ⟨"139ZV", "139ZW", some 223⟩, ⟨"139ZV", "139ZU", some 221⟩, ⟨"139ZW", "139ZG", some 200⟩, ⟨"139ZW", "139ZS", some 218⟩, ⟨"139ZW", "139ZX", some 224⟩, ⟨"139ZW", "139ZY", some 225⟩, ⟨"139ZW", "139ZU", some 221⟩, ⟨"139ZX", "139ZS", some 218⟩, ⟨"139ZX", "139ZT", some 220⟩, ⟨"139ZX", "139ZV", some 222⟩, ⟨"139ZX", "139ZY", some 225⟩, ⟨"139ZY", "139ZS", some 218⟩, ⟨"139ZY", "139ZX", some 224⟩, ⟨"139ZZ", "139ZX", some 224⟩, ⟨"139ZZ", "139ZY", some 225⟩, ⟨"139ZZA", "139ZS", some 218⟩, ⟨"139ZZA", "139ZV", some 222⟩, ⟨"139ZZAA", "139ZLA", some 209⟩, ⟨"139ZZAA", "139ZX", some 224⟩, ⟨"139ZZAA", "139ZY", some 225⟩, ⟨"139ZZB", "139ZS", some 218⟩, ⟨"139ZZB", "139ZX", some 224⟩, ⟨"139ZZBA", "139ZZB", some 229⟩, ⟨"139ZZBA", "139ZX", some 224⟩, ⟨"139ZZBA", "139ZY", some 225⟩, ⟨"139ZZBB", "139ZZB", some 229⟩, ⟨"139ZZBB", "139ZX", some 224⟩, ⟨"139ZZBB", "139ZY", some 225⟩, ⟨"139ZZC", "139A", some 168⟩, ⟨"139ZZC", "139ZZB", some 229⟩, ⟨"139ZZC", "139H", some 175⟩, ⟨"139ZZC", "46J", some 61⟩, ⟨"139ZZCA", "139ZZB", some 229⟩, ⟨"139ZZCB", "139ZZC", some 232⟩, ⟨"139ZZD", "139A", some 168⟩, ⟨"139ZZD", "139ZS", some 218⟩, ⟨"139ZZD", "139ZX", some 224⟩, ⟨"139ZZE", "139ZZD", some 235⟩, ⟨"139ZZE", "139ZS", some 218⟩, ⟨"139ZZE", "139ZX", some 224⟩, ⟨"139ZZE", "139ZZF", some 237⟩, ⟨"139ZZF", "139ZZE", some 236⟩, ⟨"139ZZG", "139ZZE", some 236⟩, ⟨"139ZZG", "139ZZF", some 237⟩, ⟨"140", "145", some 248⟩, ⟨"140", "146", some 249⟩, ⟨"140", "149", some 252⟩, ⟨"140", "143", some 246⟩, ⟨"143", "144", some 247⟩, ⟨"145", "147", some 250⟩, ⟨"148", "142", some 245⟩, ⟨"149", "142", some 245⟩, ⟨"149", "148", some 251⟩, ⟨"151", "147", some 250⟩, ⟨"153", "77", some 100⟩, ⟨"153", "154", some 257⟩, ⟨"154", "72", some 95⟩, ⟨"155", "154", some 257⟩, ⟨"155", "69", some 92⟩, ⟨"157", "156", some 260⟩, ⟨"157", "154", some 257⟩, ⟨"159", "157", some 261⟩, ⟨"159", "154", some 257⟩, ⟨"159B", "159I", some 272⟩, ⟨"159C", "159I", some 272⟩, ⟨"159C", "159B", some 265⟩, ⟨"159E", "159F", some 269⟩, ⟨"159E", "2A", some 2⟩, ⟨"159E", "159B", some 265⟩, ⟨"159E", "159I", some 272⟩, ⟨"159G", "159J", some 273⟩, ⟨"159H", "159F", some 269⟩, ⟨"159H", "159E", some 268⟩, ⟨"159I", "159B", some 265⟩, ⟨"159I", "159E", some 268⟩, ⟨"159J", "159H", some 271⟩, ⟨"160", "162", some 276⟩, ⟨"166", "164", some 278⟩, ⟨"167", "164", some 278⟩, ⟨"173", "162", some 276⟩, ⟨"180", "182", some 296⟩, ⟨"180", "181", some 295⟩, ⟨"186", "193", some 307⟩, ⟨"186", "187", some 301⟩, ⟨"187", "139ZG", some 200⟩, ⟨"188", "196", some 310⟩, ⟨"188", "189", some 303⟩, ⟨"189", "187", some 301⟩, ⟨"189", "188", some 302⟩, ⟨"190", "191", some 305⟩, ⟨"192", "190", some 304⟩, ⟨"192", "191", some 305⟩, ⟨"195", "193", some 307⟩, ⟨"195", "194", some 308⟩, ⟨"196", "188", some 302⟩, ⟨"196", "191", some 305⟩, ⟨"196", "194", some 308⟩, ⟨"200", "187", some 301⟩, ⟨"200", "189", some 303⟩, ⟨"201", "139ZZG", some 238⟩, ⟨"201", "139ZI", some 203⟩, ⟨"202", "187", some 301⟩, ⟨"202", "196", some 310⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"139ZG", "128B", some 153⟩, ⟨"139ZG", "128C", some 154⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_18_rev

namespace act_2011_19_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩]
def doc : CompactAct := ⟨"act_2011_19_rev", 2011, 19, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "49", some 48⟩, ⟨"48", "10", some 9⟩, ⟨"48", "36", some 35⟩, ⟨"48", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"48", "23B", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2011_19_rev

namespace act_2013_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", false⟩, ⟨"23", true⟩]
def doc : CompactAct := ⟨"act_2013_23_rev", 2013, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"23", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2013_23_rev

namespace act_2014_32_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩]
def doc : CompactAct := ⟨"act_2014_32_rev", 2014, 32, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "1", some 0⟩, ⟨"3", "4", some 3⟩, ⟨"4", "3", some 2⟩, ⟨"5", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2014_32_rev

namespace act_2015_33_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩]
def doc : CompactAct := ⟨"act_2015_33_rev", 2015, 33, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "21", some 20⟩, ⟨"3", "28", some 27⟩, ⟨"26", "20", some 19⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"3", "12", some 11⟩, ⟨"3", "6", some 5⟩, ⟨"3", "5", some 4⟩, ⟨"3", "15", some 14⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_33_rev

namespace act_2015_57_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩]
def doc : CompactAct := ⟨"act_2015_57_rev", 2015, 57, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "11", some 10⟩, ⟨"24", "3", some 2⟩, ⟨"24", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_57_rev

namespace act_2015_66_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"2B", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", false⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", false⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"50A", true⟩, ⟨"51", true⟩, ⟨"51A", true⟩, ⟨"51B", true⟩, ⟨"51C", true⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", false⟩, ⟨"59", false⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"72A", true⟩, ⟨"73", true⟩, ⟨"73A", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩]
def doc : CompactAct := ⟨"act_2015_66_rev", 2015, 66, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "6", some 7⟩, ⟨"2", "75", some 82⟩, ⟨"2", "51", some 53⟩, ⟨"2", "61", some 66⟩, ⟨"2", "74", some 81⟩, ⟨"2", "35", some 36⟩, ⟨"2", "13", some 14⟩, ⟨"2", "66", some 71⟩, ⟨"2", "72", some 77⟩, ⟨"2", "72A", some 78⟩, ⟨"2", "47", some 48⟩, ⟨"2", "39", some 40⟩, ⟨"2", "41", some 42⟩, ⟨"2A", "21", some 22⟩, ⟨"2B", "2A", some 2⟩, ⟨"2B", "39", some 40⟩, ⟨"2B", "21", some 22⟩, ⟨"5", "16", some 17⟩, ⟨"13", "21", some 22⟩, ⟨"14", "13", some 14⟩, ⟨"16", "2", some 1⟩, ⟨"17", "16", some 17⟩, ⟨"18", "27", some 28⟩, ⟨"18", "16", some 17⟩, ⟨"18", "38", some 39⟩, ⟨"18", "49", some 50⟩, ⟨"19", "21", some 22⟩, ⟨"19", "27", some 28⟩, ⟨"21", "50A", some 52⟩, ⟨"21", "77", some 84⟩, ⟨"21", "44", some 45⟩, ⟨"21", "40", some 41⟩, ⟨"21", "39", some 40⟩, ⟨"27", "28", some 29⟩, ⟨"28", "41", some 42⟩, ⟨"33", "72", some 77⟩, ⟨"34", "39", some 40⟩, ⟨"35", "34", some 35⟩, ⟨"35", "48", some 49⟩, ⟨"37", "47", some 48⟩, ⟨"38", "35", some 36⟩, ⟨"38", "27", some 28⟩, ⟨"38", "16", some 17⟩, ⟨"39", "34", some 35⟩, ⟨"39", "32", some 33⟩, ⟨"40", "39", some 40⟩, ⟨"41", "39", some 40⟩, ⟨"41", "40", some 41⟩, ⟨"41", "77", some 84⟩, ⟨"42", "41", some 42⟩, ⟨"42", "44", some 45⟩, ⟨"43", "39", some 40⟩, ⟨"43", "41", some 42⟩, ⟨"43", "40", some 41⟩, ⟨"43", "77", some 84⟩, ⟨"43", "42", some 43⟩, ⟨"44", "41", some 42⟩, ⟨"44", "40", some 41⟩, ⟨"45", "27", some 28⟩, ⟨"45", "16", some 17⟩, ⟨"45", "46", some 47⟩, ⟨"45", "47", some 48⟩, ⟨"46", "41", some 42⟩, ⟨"47", "39", some 40⟩, ⟨"47", "46", some 47⟩, ⟨"47", "41", some 42⟩, ⟨"47", "45", some 46⟩, ⟨"48", "39", some 40⟩, ⟨"48", "37", some 38⟩, ⟨"48", "45", some 46⟩, ⟨"48", "41", some 42⟩, ⟨"48", "49", some 50⟩, ⟨"48", "51", some 53⟩, ⟨"49", "39", some 40⟩, ⟨"50", "51", some 53⟩, ⟨"50A", "21", some 22⟩, ⟨"50A", "51A", some 54⟩, ⟨"50A", "18", some 19⟩, ⟨"51", "50", some 51⟩, ⟨"51", "47", some 48⟩, ⟨"51", "49", some 50⟩, ⟨"51", "3", some 4⟩, ⟨"51A", "50A", some 52⟩, ⟨"51A", "21", some 22⟩, ⟨"51B", "51C", some 56⟩, ⟨"51B", "51A", some 54⟩, ⟨"51C", "51A", some 54⟩, ⟨"51C", "21", some 22⟩, ⟨"51C", "18", some 19⟩, ⟨"63", "67", some 72⟩, ⟨"63", "73", some 79⟩, ⟨"63", "65", some 70⟩, ⟨"64", "62", some 67⟩, ⟨"65", "41", some 42⟩, ⟨"65", "63", some 68⟩, ⟨"66", "67", some 72⟩, ⟨"67", "63", some 68⟩, ⟨"70", "39", some 40⟩, ⟨"70", "41", some 42⟩, ⟨"70", "43", some 44⟩, ⟨"70", "6", some 7⟩, ⟨"70", "17", some 18⟩, ⟨"70", "16", some 17⟩, ⟨"70", "19", some 20⟩, ⟨"71", "70", some 75⟩, ⟨"71", "66", some 71⟩, ⟨"71", "61", some 66⟩, ⟨"73", "27", some 28⟩, ⟨"73", "16", some 17⟩, ⟨"73A", "73", some 79⟩, ⟨"76", "39", some 40⟩, ⟨"77", "21", some 22⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "15", some 16⟩, ⟨"2", "54", some 59⟩, ⟨"2A", "15", some 16⟩, ⟨"16", "20", some 21⟩, ⟨"17", "15", some 16⟩, ⟨"19", "15", some 16⟩, ⟨"19", "20", some 21⟩, ⟨"19", "54", some 59⟩, ⟨"21", "15", some 16⟩, ⟨"24", "15", some 16⟩, ⟨"25", "20", some 21⟩, ⟨"25", "15", some 16⟩, ⟨"36", "15", some 16⟩, ⟨"38", "22", some 23⟩, ⟨"47", "20", some 21⟩, ⟨"50A", "15", some 16⟩, ⟨"51C", "15", some 16⟩, ⟨"68", "20", some 21⟩, ⟨"69", "54", some 59⟩, ⟨"69", "56", some 61⟩, ⟨"69", "57", some 62⟩, ⟨"70", "15", some 16⟩, ⟨"70", "22", some 23⟩, ⟨"70", "52", some 57⟩, ⟨"70", "56", some 61⟩, ⟨"70", "57", some 62⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_66_rev

namespace act_2019_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"30A", true⟩]
def doc : CompactAct := ⟨"act_2019_12_rev", 2019, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "10", some 9⟩, ⟨"2", "3", some 2⟩, ⟨"2", "28", some 27⟩, ⟨"6", "9", some 8⟩, ⟨"9", "6", some 5⟩, ⟨"9", "10", some 9⟩, ⟨"9", "26", some 25⟩, ⟨"10", "9", some 8⟩, ⟨"10", "26", some 25⟩, ⟨"22", "23", some 22⟩, ⟨"23", "24", some 23⟩, ⟨"26", "10", some 9⟩, ⟨"26", "9", some 8⟩, ⟨"27", "26", some 25⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"30A", "30", some 29⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"4", "34B", none⟩, ⟨"4", "37R", none⟩, ⟨"26", "34B", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2019_12_rev

namespace act_2019_53_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"16B", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩]
def doc : CompactAct := ⟨"act_2019_53_rev", 2019, 53, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"9", "8", some 7⟩, ⟨"14", "8", some 7⟩, ⟨"15", "20", some 21⟩, ⟨"16", "20", some 21⟩, ⟨"21", "22", some 23⟩, ⟨"22", "21", some 22⟩, ⟨"26", "9", some 8⟩, ⟨"26", "18", some 19⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2019_53_rev

namespace act_2021_48_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩]
def doc : CompactAct := ⟨"act_2021_48_rev", 2021, 48, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2021_48_rev

end IeLaw.RevisedCorpus.Shard07
