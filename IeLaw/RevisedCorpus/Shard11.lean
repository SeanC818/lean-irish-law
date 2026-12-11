import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard11 (Generated) — 30 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard11
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1956_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"7", true⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"15B", true⟩, ⟨"15C", true⟩, ⟨"15D", true⟩, ⟨"15E", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"29", true⟩, ⟨"29A", true⟩, ⟨"30", true⟩, ⟨"31", true⟩]
def doc : CompactAct := ⟨"act_1956_26_rev", 1956, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "15", some 18⟩, ⟨"2", "15A", some 19⟩, ⟨"2", "15B", some 20⟩, ⟨"4A", "27", some 36⟩, ⟨"6", "21", some 30⟩, ⟨"6B", "6A", some 7⟩, ⟨"7", "6", some 6⟩, ⟨"7", "27", some 36⟩, ⟨"15", "15B", some 20⟩, ⟨"15A", "15", some 18⟩, ⟨"15C", "15", some 18⟩, ⟨"15C", "15B", some 20⟩, ⟨"15C", "15A", some 19⟩, ⟨"15E", "15", some 18⟩, ⟨"15E", "15A", some 19⟩, ⟨"28A", "28", some 37⟩, ⟨"28A", "6A", some 7⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1956_26_rev

namespace act_1964_7_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"6BA", false⟩, ⟨"6BB", false⟩, ⟨"6C", true⟩, ⟨"6D", true⟩, ⟨"6E", true⟩, ⟨"6F", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"11B", true⟩, ⟨"11C", true⟩, ⟨"11D", true⟩, ⟨"11E", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"12B", false⟩, ⟨"12C", false⟩, ⟨"12D", false⟩, ⟨"12E", false⟩, ⟨"12F", false⟩, ⟨"12G", false⟩, ⟨"12H", false⟩, ⟨"12I", false⟩, ⟨"12J", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"18B", true⟩, ⟨"18C", true⟩, ⟨"18D", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩]
def doc : CompactAct := ⟨"act_1964_7_rev", 1964, 7, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "18A", some 44⟩, ⟨"2", "11", some 21⟩, ⟨"2", "6A", some 8⟩, ⟨"2", "6D", some 13⟩, ⟨"2A", "6C", some 12⟩, ⟨"2A", "6E", some 14⟩, ⟨"8", "2", some 1⟩, ⟨"8", "6B", some 9⟩, ⟨"8", "6D", some 13⟩, ⟨"8A", "8", some 17⟩, ⟨"11A", "11", some 21⟩, ⟨"11B", "11", some 21⟩, ⟨"11D", "6A", some 8⟩, ⟨"15", "4", some 5⟩, ⟨"18D", "18A", some 44⟩, ⟨"20", "6A", some 8⟩, ⟨"21", "6A", some 8⟩, ⟨"22", "6A", some 8⟩, ⟨"24", "11", some 21⟩, ⟨"25", "3", some 3⟩, ⟨"27", "6A", some 8⟩, ⟨"30", "24", some 53⟩, ⟨"31", "32", some 61⟩, ⟨"31", "3", some 3⟩, ⟨"32", "3", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1964_7_rev

namespace act_1980_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"38A", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", false⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", true⟩, ⟨"57", true⟩]
def doc : CompactAct := ⟨"act_1980_16_rev", 1980, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "46", some 46⟩, ⟨"17", "19", some 18⟩, ⟨"39", "40", some 40⟩, ⟨"40", "39", some 39⟩, ⟨"41", "39", some 39⟩, ⟨"41", "40", some 40⟩, ⟨"56", "51", some 51⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"43", "38", some 37⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1980_16_rev

namespace act_1981_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩]
def doc : CompactAct := ⟨"act_1981_10_rev", 1981, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "4", some 3⟩, ⟨"1", "2", some 1⟩, ⟨"3", "7", some 7⟩, ⟨"4", "3", some 2⟩, ⟨"4A", "3", some 2⟩, ⟨"4A", "4", some 3⟩, ⟨"5", "3", some 2⟩, ⟨"5", "7", some 7⟩, ⟨"5", "8", some 8⟩, ⟨"6", "3", some 2⟩, ⟨"6", "5", some 5⟩, ⟨"6", "4", some 3⟩, ⟨"8", "7", some 7⟩, ⟨"9", "3", some 2⟩, ⟨"9", "8", some 8⟩, ⟨"11", "7", some 7⟩, ⟨"11", "8", some 8⟩, ⟨"12", "11", some 11⟩, ⟨"12", "13", some 13⟩, ⟨"13", "3", some 2⟩, ⟨"13", "4", some 3⟩, ⟨"13", "12", some 12⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"13", "10", some 10⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"5", "75", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1981_10_rev

namespace act_1986_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"16B", true⟩, ⟨"16C", true⟩, ⟨"16D", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", false⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩]
def doc : CompactAct := ⟨"act_1986_9_rev", 1986, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "4", some 3⟩, ⟨"2", "3", some 2⟩, ⟨"7", "1", some 0⟩, ⟨"15", "14", some 13⟩, ⟨"16A", "16", some 15⟩, ⟨"16B", "16", some 15⟩, ⟨"16C", "16", some 15⟩, ⟨"16C", "3", some 2⟩, ⟨"16D", "16C", some 18⟩, ⟨"21", "3", some 2⟩, ⟨"22", "21", some 24⟩, ⟨"23", "21", some 24⟩, ⟨"24", "21", some 24⟩, ⟨"24", "14", some 13⟩, ⟨"25", "21", some 24⟩, ⟨"26", "14", some 13⟩, ⟨"27", "21", some 24⟩, ⟨"27", "14", some 13⟩, ⟨"28", "21", some 24⟩, ⟨"30", "21", some 24⟩, ⟨"31", "21", some 24⟩, ⟨"32", "21", some 24⟩, ⟨"33", "24", some 27⟩, ⟨"33", "21", some 24⟩, ⟨"34", "31", some 34⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"41", "40", some 43⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"16C", "77", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1986_9_rev

namespace act_1986_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_1986_11_rev", 1986, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"1", "20", some 20⟩, ⟨"1", "5", some 5⟩, ⟨"1", "3", some 3⟩, ⟨"2", "1", some 0⟩, ⟨"2A", "4", some 4⟩, ⟨"4", "3", some 3⟩, ⟨"5", "4", some 4⟩, ⟨"7", "8", some 8⟩, ⟨"8", "7", some 7⟩, ⟨"8", "2A", some 2⟩, ⟨"10", "8", some 8⟩, ⟨"16", "19", some 19⟩, ⟨"18", "23", some 23⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1986_11_rev

namespace act_1990_3_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"7B", true⟩, ⟨"7C", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", false⟩, ⟨"10B", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"17A", true⟩, ⟨"17B", true⟩, ⟨"17C", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩]
def doc : CompactAct := ⟨"act_1990_3_rev", 1990, 3, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "11", some 15⟩, ⟨"1", "2", some 1⟩, ⟨"1", "8", some 10⟩, ⟨"1", "22", some 29⟩, ⟨"3", "22", some 29⟩, ⟨"3", "4", some 3⟩, ⟨"3", "7", some 6⟩, ⟨"6", "4", some 3⟩, ⟨"6", "7", some 6⟩, ⟨"7", "4", some 3⟩, ⟨"7", "6", some 5⟩, ⟨"7A", "7", some 6⟩, ⟨"8", "4", some 3⟩, ⟨"8", "7", some 6⟩, ⟨"8", "9", some 11⟩, ⟨"8", "11", some 15⟩, ⟨"9", "8", some 10⟩, ⟨"17", "3", some 2⟩, ⟨"17", "13", some 17⟩, ⟨"18", "13", some 17⟩, ⟨"22", "23", some 30⟩, ⟨"22", "8", some 10⟩, ⟨"22", "9", some 11⟩, ⟨"22", "10", some 12⟩, ⟨"23", "22", some 29⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1990_3_rev

namespace act_1994_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"8B", true⟩, ⟨"8C", true⟩, ⟨"8D", true⟩, ⟨"8E", true⟩, ⟨"8F", true⟩, ⟨"8G", true⟩, ⟨"8H", true⟩, ⟨"8I", true⟩, ⟨"8J", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"32A", false⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"56A", false⟩, ⟨"57", true⟩, ⟨"57A", false⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"63A", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩]
def doc : CompactAct := ⟨"act_1994_15_rev", 1994, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "4", some 3⟩, ⟨"3", "43", some 53⟩, ⟨"3", "7", some 6⟩, ⟨"3", "8", some 7⟩, ⟨"3", "9", some 18⟩, ⟨"8F", "12", some 21⟩, ⟨"8F", "13", some 22⟩, ⟨"8F", "8H", some 15⟩, ⟨"8H", "8F", some 13⟩, ⟨"8I", "8F", some 13⟩, ⟨"8I", "8G", some 14⟩, ⟨"8J", "8H", some 15⟩, ⟨"8J", "8F", some 13⟩, ⟨"8J", "8G", some 14⟩, ⟨"8J", "3", some 2⟩, ⟨"10", "7", some 6⟩, ⟨"10", "8F", some 13⟩, ⟨"10", "9", some 18⟩, ⟨"10", "8G", some 14⟩, ⟨"11", "7", some 6⟩, ⟨"11", "8F", some 13⟩, ⟨"12", "9", some 18⟩, ⟨"13", "4", some 3⟩, ⟨"13", "8F", some 13⟩, ⟨"13", "61", some 73⟩, ⟨"17", "8F", some 13⟩, ⟨"17", "8G", some 14⟩, ⟨"17", "5", some 4⟩, ⟨"17", "8B", some 9⟩, ⟨"23", "7", some 6⟩, ⟨"23", "8F", some 13⟩, ⟨"28", "20", some 29⟩, ⟨"28", "7", some 6⟩, ⟨"30", "20", some 29⟩, ⟨"34", "5", some 4⟩, ⟨"38", "39", some 49⟩, ⟨"40", "39", some 49⟩, ⟨"43", "1", some 0⟩, ⟨"64", "8F", some 13⟩, ⟨"64", "63", some 75⟩, ⟨"65", "9", some 18⟩, ⟨"65", "35", some 45⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"3", "15B", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1994_15_rev

namespace act_1999_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", false⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩]
def doc : CompactAct := ⟨"act_1999_15_rev", 1999, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "4", some 3⟩, ⟨"4", "7", some 6⟩, ⟨"5", "4", some 3⟩, ⟨"7", "5", some 4⟩, ⟨"18", "14", some 13⟩, ⟨"24", "23", some 22⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1999_15_rev

namespace act_2001_31_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩]
def doc : CompactAct := ⟨"act_2001_31_rev", 2001, 31, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "25", some 24⟩, ⟨"1", "21", some 20⟩, ⟨"1", "6", some 5⟩, ⟨"4", "2", some 1⟩, ⟨"5", "6", some 5⟩, ⟨"6", "4", some 3⟩, ⟨"10", "15", some 14⟩, ⟨"10", "12", some 11⟩, ⟨"11", "22", some 21⟩, ⟨"14", "2", some 1⟩, ⟨"14", "25", some 24⟩, ⟨"16", "17", some 16⟩, ⟨"20", "5", some 4⟩, ⟨"21", "25", some 24⟩, ⟨"22", "25", some 24⟩, ⟨"23", "25", some 24⟩, ⟨"24", "21", some 20⟩, ⟨"24", "25", some 24⟩, ⟨"24", "27", some 26⟩, ⟨"25", "21", some 20⟩, ⟨"25", "24", some 23⟩, ⟨"28", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2001_31_rev

namespace act_2001_45_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩]
def doc : CompactAct := ⟨"act_2001_45_rev", 2001, 45, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "2", some 1⟩, ⟨"7", "3", some 2⟩, ⟨"9", "11", some 10⟩, ⟨"9", "8", some 7⟩, ⟨"10", "9", some 8⟩, ⟨"11", "9", some 8⟩, ⟨"11", "8", some 7⟩, ⟨"12", "9", some 8⟩, ⟨"12", "11", some 10⟩, ⟨"15", "20", some 19⟩, ⟨"15", "13", some 12⟩, ⟨"16", "9", some 8⟩, ⟨"17", "16", some 15⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2001_45_rev

namespace act_2001_55_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", true⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"39A", true⟩, ⟨"40", true⟩, ⟨"40A", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"42A", true⟩, ⟨"42B", true⟩, ⟨"43", true⟩, ⟨"43A", true⟩, ⟨"43B", true⟩, ⟨"43C", true⟩, ⟨"43D", true⟩, ⟨"43E", true⟩, ⟨"43F", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"46A", false⟩, ⟨"47", true⟩, ⟨"47A", true⟩, ⟨"47B", true⟩, ⟨"47C", true⟩, ⟨"47D", true⟩, ⟨"47DD", true⟩, ⟨"47E", true⟩, ⟨"47F", true⟩, ⟨"47G", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", false⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", false⟩, ⟨"56", true⟩, ⟨"57", false⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"66A", true⟩, ⟨"66B", true⟩, ⟨"66C", true⟩, ⟨"66D", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩]
def doc : CompactAct := ⟨"act_2001_55_rev", 2001, 55, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "36", some 35⟩, ⟨"2", "39A", some 39⟩, ⟨"2", "39", some 38⟩, ⟨"2", "41", some 42⟩, ⟨"2", "47D", some 61⟩, ⟨"2", "40", some 40⟩, ⟨"2", "42B", some 45⟩, ⟨"2", "43", some 46⟩, ⟨"4", "43", some 46⟩, ⟨"37", "43", some 46⟩, ⟨"39", "42B", some 45⟩, ⟨"40", "37", some 36⟩, ⟨"40A", "40", some 40⟩, ⟨"41", "37", some 36⟩, ⟨"41", "39", some 38⟩, ⟨"42A", "37", some 36⟩, ⟨"42B", "37", some 36⟩, ⟨"42B", "47D", some 61⟩, ⟨"42B", "41", some 42⟩, ⟨"42B", "40", some 40⟩, ⟨"43", "37", some 36⟩, ⟨"43", "42", some 43⟩, ⟨"43", "42B", some 45⟩, ⟨"43", "40", some 40⟩, ⟨"43", "41", some 42⟩, ⟨"43", "47D", some 61⟩, ⟨"43", "47", some 57⟩, ⟨"43C", "43B", some 48⟩, ⟨"43E", "43B", some 48⟩, ⟨"43F", "43D", some 50⟩, ⟨"43F", "43E", some 51⟩, ⟨"43F", "43C", some 49⟩, ⟨"47A", "47", some 57⟩, ⟨"47B", "37", some 36⟩, ⟨"47B", "47C", some 60⟩, ⟨"47C", "47B", some 59⟩, ⟨"47D", "41", some 42⟩, ⟨"47DD", "37", some 36⟩, ⟨"47DD", "47B", some 59⟩, ⟨"47DD", "39", some 38⟩, ⟨"47E", "47B", some 59⟩, ⟨"47E", "43", some 46⟩, ⟨"47E", "40", some 40⟩, ⟨"47F", "3", some 2⟩, ⟨"47F", "43", some 46⟩, ⟨"47F", "47", some 57⟩, ⟨"47G", "37", some 36⟩, ⟨"47G", "47A", some 58⟩, ⟨"48", "45", some 54⟩, ⟨"49", "36", some 35⟩, ⟨"66A", "66", some 84⟩, ⟨"66B", "66", some 84⟩, ⟨"66B", "64", some 82⟩, ⟨"66B", "66A", some 85⟩, ⟨"66C", "64", some 82⟩, ⟨"66C", "54", some 72⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "9", some 8⟩, ⟨"2", "8", some 7⟩, ⟨"5", "8", some 7⟩, ⟨"25", "24", some 23⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2001_55_rev

namespace act_2003_30_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"7A", false⟩, ⟨"7B", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩]
def doc : CompactAct := ⟨"act_2003_30_rev", 2003, 30, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "8", some 9⟩, ⟨"2", "13", some 14⟩, ⟨"2", "6", some 5⟩, ⟨"2", "7", some 6⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_30_rev

namespace act_2004_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩]
def doc : CompactAct := ⟨"act_2004_20_rev", 2004, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"1", "3", some 2⟩, ⟨"1", "6", some 5⟩, ⟨"1", "9", some 8⟩, ⟨"1", "7", some 6⟩, ⟨"4", "3", some 2⟩, ⟨"7", "6", some 5⟩, ⟨"8", "3", some 2⟩, ⟨"8", "7", some 6⟩, ⟨"8", "5", some 4⟩, ⟨"9", "7", some 6⟩, ⟨"9", "11", some 10⟩, ⟨"9", "13", some 12⟩, ⟨"9", "12", some 11⟩, ⟨"9", "8", some 7⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"7", "51", none⟩, ⟨"7", "55", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2004_20_rev

namespace act_2006_28_rev
def sc_0 : Array CompactSec := #[⟨"1", false⟩, ⟨"2", true⟩, ⟨"3", true⟩]
def doc : CompactAct := ⟨"act_2006_28_rev", 2006, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_28_rev

namespace act_2006_42_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩]
def doc : CompactAct := ⟨"act_2006_42_rev", 2006, 42, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"9", "8", some 7⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_42_rev

namespace act_2008_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"44A", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", false⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"56A", true⟩, ⟨"56B", true⟩, ⟨"56C", true⟩, ⟨"56D", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩]
def doc : CompactAct := ⟨"act_2008_15_rev", 2008, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "78", some 82⟩, ⟨"2", "9", some 8⟩, ⟨"2", "3", some 2⟩, ⟨"2", "13", some 12⟩, ⟨"2", "44", some 43⟩, ⟨"2", "12", some 11⟩, ⟨"7", "4", some 3⟩, ⟨"7", "44", some 43⟩, ⟨"11", "48", some 48⟩, ⟨"12", "102", some 106⟩, ⟨"15", "14", some 13⟩, ⟨"18", "38", some 37⟩, ⟨"21", "110", some 114⟩, ⟨"32", "29", some 28⟩, ⟨"38", "38", some 37⟩, ⟨"44", "51", some 51⟩, ⟨"45", "44", some 43⟩, ⟨"46", "44", some 43⟩, ⟨"46", "49", some 49⟩, ⟨"47", "52", some 52⟩, ⟨"48", "56", some 56⟩, ⟨"48", "52", some 52⟩, ⟨"49", "48", some 48⟩, ⟨"50", "48", some 48⟩, ⟨"51", "52", some 52⟩, ⟨"52", "48", some 48⟩, ⟨"56A", "52", some 52⟩, ⟨"56B", "56C", some 59⟩, ⟨"56C", "56B", some 58⟩, ⟨"56C", "56A", some 57⟩, ⟨"56C", "56D", some 60⟩, ⟨"56D", "56A", some 57⟩, ⟨"56D", "56C", some 59⟩, ⟨"58", "63", some 67⟩, ⟨"59", "63", some 67⟩, ⟨"60", "63", some 67⟩, ⟨"63", "58", some 62⟩, ⟨"65", "64", some 68⟩, ⟨"68", "67", some 71⟩, ⟨"74", "57", some 61⟩, ⟨"74", "58", some 62⟩, ⟨"74", "60", some 64⟩, ⟨"74", "61", some 65⟩, ⟨"74", "63", some 67⟩, ⟨"77", "38", some 37⟩, ⟨"78", "79", some 83⟩, ⟨"79", "78", some 82⟩, ⟨"108", "102", some 106⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"44", "175", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2008_15_rev

namespace act_2009_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩]
def doc : CompactAct := ⟨"act_2009_10_rev", 2009, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_10_rev

namespace act_2011_36_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩]
def doc : CompactAct := ⟨"act_2011_36_rev", 2011, 36, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "9", some 8⟩, ⟨"1", "3", some 2⟩, ⟨"1", "7", some 6⟩, ⟨"3", "5", some 4⟩, ⟨"5", "4", some 3⟩, ⟨"6", "4", some 3⟩, ⟨"7", "5", some 4⟩, ⟨"9", "4", some 3⟩, ⟨"15", "5", some 4⟩, ⟨"16", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2011_36_rev

namespace act_2014_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"42A", true⟩, ⟨"42B", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"47A", false⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"49A", true⟩, ⟨"49B", true⟩, ⟨"49C", true⟩, ⟨"49D", true⟩, ⟨"49E", true⟩, ⟨"49F", true⟩, ⟨"49G", true⟩, ⟨"49H", true⟩, ⟨"49I", true⟩, ⟨"49J", true⟩, ⟨"49K", true⟩, ⟨"49L", true⟩, ⟨"49M", true⟩, ⟨"49N", true⟩, ⟨"49O", true⟩, ⟨"49P", true⟩, ⟨"49Q", true⟩, ⟨"49R", true⟩, ⟨"49S", true⟩, ⟨"49T", true⟩, ⟨"49U", true⟩, ⟨"49V", true⟩, ⟨"49W", true⟩, ⟨"49X", true⟩, ⟨"49Y", true⟩, ⟨"49Z", true⟩, ⟨"49AA", true⟩, ⟨"49AB", true⟩, ⟨"49AC", true⟩, ⟨"49AD", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩]
def doc : CompactAct := ⟨"act_2014_23_rev", 2014, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "1", some 0⟩, ⟨"6", "30", some 29⟩, ⟨"19", "20", some 19⟩, ⟨"23", "19", some 18⟩, ⟨"25", "29", some 28⟩, ⟨"27", "26", some 25⟩, ⟨"31", "32", some 31⟩, ⟨"31", "34", some 33⟩, ⟨"33", "34", some 33⟩, ⟨"34", "32", some 31⟩, ⟨"35", "33", some 32⟩, ⟨"36", "32", some 31⟩, ⟨"37", "42", some 41⟩, ⟨"37", "47", some 48⟩, ⟨"37", "46", some 47⟩, ⟨"37", "41", some 40⟩, ⟨"40", "39", some 38⟩, ⟨"40", "22", some 21⟩, ⟨"41", "46", some 47⟩, ⟨"49", "49A", some 52⟩, ⟨"49B", "49C", some 54⟩, ⟨"49G", "49H", some 59⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2014_23_rev

namespace act_2014_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"37A", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"46A", true⟩, ⟨"46B", true⟩, ⟨"46C", true⟩, ⟨"46D", true⟩, ⟨"46E", true⟩, ⟨"46F", true⟩, ⟨"46G", true⟩, ⟨"46H", true⟩, ⟨"46I", true⟩, ⟨"46J", true⟩, ⟨"46K", true⟩, ⟨"46L", true⟩, ⟨"46M", true⟩, ⟨"46N", true⟩, ⟨"46O", true⟩, ⟨"46P", true⟩, ⟨"46Q", true⟩, ⟨"46R", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩]
def doc : CompactAct := ⟨"act_2014_29_rev", 2014, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "89", some 108⟩, ⟨"1", "7", some 6⟩, ⟨"2", "46B", some 49⟩, ⟨"2", "35", some 35⟩, ⟨"2", "9", some 8⟩, ⟨"2", "8", some 7⟩, ⟨"2", "38", some 39⟩, ⟨"3", "1", some 0⟩, ⟨"3", "8", some 7⟩, ⟨"6", "7", some 6⟩, ⟨"7", "8", some 7⟩, ⟨"11", "10", some 9⟩, ⟨"12", "16", some 15⟩, ⟨"20", "10", some 9⟩, ⟨"24", "25", some 24⟩, ⟨"24", "25A", some 25⟩, ⟨"25A", "25", some 24⟩, ⟨"27", "10", some 9⟩, ⟨"27", "26", some 26⟩, ⟨"29", "40", some 41⟩, ⟨"29", "12", some 11⟩, ⟨"29", "76", some 95⟩, ⟨"29", "7", some 6⟩, ⟨"29", "44", some 45⟩, ⟨"35", "36", some 36⟩, ⟨"35", "37", some 37⟩, ⟨"35", "83", some 102⟩, ⟨"36", "35", some 35⟩, ⟨"37", "35", some 35⟩, ⟨"37A", "10", some 9⟩, ⟨"40", "28", some 28⟩, ⟨"44", "41", some 42⟩, ⟨"46", "31", some 31⟩, ⟨"46", "32", some 32⟩, ⟨"46A", "46Q", some 64⟩, ⟨"46C", "46B", some 49⟩, ⟨"46D", "46B", some 49⟩, ⟨"46E", "46D", some 51⟩, ⟨"46E", "46B", some 49⟩, ⟨"46F", "46D", some 51⟩, ⟨"46F", "46G", some 54⟩, ⟨"46G", "46D", some 51⟩, ⟨"46G", "46L", some 59⟩, ⟨"46G", "46M", some 60⟩, ⟨"46G", "46F", some 53⟩, ⟨"46G", "46K", some 58⟩, ⟨"46H", "46G", some 54⟩, ⟨"46H", "46L", some 59⟩, ⟨"46H", "46M", some 60⟩, ⟨"46H", "46K", some 58⟩, ⟨"46H", "46I", some 56⟩, ⟨"46I", "46G", some 54⟩, ⟨"46I", "46K", some 58⟩, ⟨"46I", "46H", some 55⟩, ⟨"46J", "46G", some 54⟩, ⟨"46J", "46I", some 56⟩, ⟨"46K", "46G", some 54⟩, ⟨"46L", "46G", some 54⟩, ⟨"46L", "46H", some 55⟩, ⟨"46L", "46J", some 57⟩, ⟨"46L", "46M", some 60⟩, ⟨"46L", "46K", some 58⟩, ⟨"46M", "46G", some 54⟩, ⟨"46M", "46L", some 59⟩, ⟨"46N", "46L", some 59⟩, ⟨"46N", "46M", some 60⟩, ⟨"46O", "46G", some 54⟩, ⟨"46O", "46J", some 57⟩, ⟨"46O", "46E", some 52⟩, ⟨"46O", "46I", some 56⟩, ⟨"46P", "35", some 35⟩, ⟨"46P", "36", some 36⟩, ⟨"46P", "46G", some 54⟩, ⟨"86", "83", some 102⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2014_29_rev

namespace act_2015_25_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩]
def doc : CompactAct := ⟨"act_2015_25_rev", 2015, 25, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"6", "8", some 7⟩, ⟨"8", "9", some 8⟩, ⟨"8", "17", some 16⟩, ⟨"9", "12", some 11⟩, ⟨"9", "10", some 9⟩, ⟨"10", "8", some 7⟩, ⟨"10", "9", some 8⟩, ⟨"11", "10", some 9⟩, ⟨"11", "8", some 7⟩, ⟨"12", "8", some 7⟩, ⟨"12", "15", some 14⟩, ⟨"12", "9", some 8⟩, ⟨"13", "10", some 9⟩, ⟨"13", "8", some 7⟩, ⟨"13", "17", some 16⟩, ⟨"13", "9", some 8⟩, ⟨"14", "8", some 7⟩, ⟨"14", "17", some 16⟩, ⟨"14", "9", some 8⟩, ⟨"15", "17", some 16⟩, ⟨"15", "8", some 7⟩, ⟨"15", "12", some 11⟩, ⟨"15", "9", some 8⟩, ⟨"16", "17", some 16⟩, ⟨"16", "9", some 8⟩, ⟨"17", "8", some 7⟩, ⟨"17", "14", some 13⟩, ⟨"17", "15", some 14⟩, ⟨"17", "16", some 15⟩, ⟨"18", "8", some 7⟩, ⟨"18", "17", some 16⟩, ⟨"20", "22", some 21⟩, ⟨"22", "18", some 17⟩, ⟨"36", "14", some 13⟩, ⟨"37", "12", some 11⟩, ⟨"37", "17", some 16⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_25_rev

namespace act_2015_64_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"31A", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"54A", true⟩, ⟨"55", true⟩, ⟨"55A", true⟩, ⟨"56", true⟩, ⟨"57", false⟩, ⟨"57A", true⟩, ⟨"58", true⟩, ⟨"58A", true⟩, ⟨"58B", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", false⟩, ⟨"62", false⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", false⟩, ⟨"71", true⟩, ⟨"71A", true⟩, ⟨"71B", true⟩, ⟨"71C", true⟩, ⟨"71D", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"73A", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"79A", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", false⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"95A", true⟩, ⟨"79B", true⟩, ⟨"96", true⟩, ⟨"96A", true⟩, ⟨"96B", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", false⟩, ⟨"145", true⟩, ⟨"146", true⟩]
def doc : CompactAct := ⟨"act_2015_64_rev", 2015, 64, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "82", some 95⟩, ⟨"2", "59", some 66⟩, ⟨"2", "3", some 2⟩, ⟨"2", "16", some 17⟩, ⟨"2", "9", some 9⟩, ⟨"2", "38", some 40⟩, ⟨"2", "94", some 107⟩, ⟨"2", "8", some 8⟩, ⟨"2", "17", some 18⟩, ⟨"2", "53", some 55⟩, ⟨"4", "15", some 15⟩, ⟨"4", "46", some 48⟩, ⟨"4", "88", some 101⟩, ⟨"4", "125", some 142⟩, ⟨"8", "2", some 1⟩, ⟨"9", "10", some 10⟩, ⟨"10", "11", some 11⟩, ⟨"11", "15A", some 16⟩, ⟨"13", "2", some 1⟩, ⟨"13", "15A", some 16⟩, ⟨"13", "71C", some 81⟩, ⟨"13", "37", some 39⟩, ⟨"15", "96", some 111⟩, ⟨"16", "17", some 18⟩, ⟨"16", "31", some 32⟩, ⟨"16", "31A", some 33⟩, ⟨"17", "18", some 19⟩, ⟨"17", "31", some 32⟩, ⟨"17", "31A", some 33⟩, ⟨"17", "38", some 40⟩, ⟨"17", "55", some 58⟩, ⟨"17", "2", some 1⟩, ⟨"18", "15A", some 16⟩, ⟨"19", "27", some 28⟩, ⟨"19", "21", some 22⟩, ⟨"19", "23", some 24⟩, ⟨"20", "2", some 1⟩, ⟨"20", "17", some 18⟩, ⟨"20", "15A", some 16⟩, ⟨"20", "71C", some 81⟩, ⟨"20", "37", some 39⟩, ⟨"21", "22", some 23⟩, ⟨"21", "31A", some 33⟩, ⟨"21", "31", some 32⟩, ⟨"21", "17", some 18⟩, ⟨"21", "2", some 1⟩, ⟨"21", "27", some 28⟩, ⟨"22", "21", some 22⟩, ⟨"22", "24", some 25⟩, ⟨"22", "17", some 18⟩, ⟨"22", "18", some 19⟩, ⟨"22", "31A", some 33⟩, ⟨"24", "21", some 22⟩, ⟨"24", "31A", some 33⟩, ⟨"24", "31", some 32⟩, ⟨"24", "17", some 18⟩, ⟨"24", "18", some 19⟩, ⟨"24", "22", some 23⟩, ⟨"25", "31", some 32⟩, ⟨"26", "22", some 23⟩, ⟨"26", "20", some 21⟩, ⟨"26", "21", some 22⟩, ⟨"26", "31", some 32⟩, ⟨"27", "31A", some 33⟩, ⟨"28", "17", some 18⟩, ⟨"28", "31A", some 33⟩, ⟨"28", "31", some 32⟩, ⟨"28", "21", some 22⟩, ⟨"30", "96", some 111⟩, ⟨"31", "25", some 26⟩, ⟨"31", "21", some 22⟩, ⟨"31A", "21", some 22⟩, ⟨"31A", "22", some 23⟩, ⟨"31A", "24", some 25⟩, ⟨"31A", "27", some 28⟩, ⟨"31A", "29", some 30⟩, ⟨"36", "49", some 51⟩, ⟨"36", "2", some 1⟩, ⟨"37", "36", some 38⟩, ⟨"38", "37", some 39⟩, ⟨"38", "36", some 38⟩, ⟨"38", "101", some 118⟩, ⟨"38", "55", some 58⟩, ⟨"38", "41", some 43⟩, ⟨"38", "8", some 8⟩, ⟨"39", "15A", some 16⟩, ⟨"40", "2", some 1⟩, ⟨"40", "15A", some 16⟩, ⟨"40", "71C", some 81⟩, ⟨"40", "37", some 39⟩, ⟨"41", "38", some 40⟩, ⟨"41", "55", some 58⟩, ⟨"42", "38", some 40⟩, ⟨"43", "44", some 46⟩, ⟨"47", "38", some 40⟩, ⟨"47", "96", some 111⟩, ⟨"48", "36", some 38⟩, ⟨"49", "37", some 39⟩, ⟨"49", "36", some 38⟩, ⟨"54", "55", some 58⟩, ⟨"54A", "54", some 56⟩, ⟨"55", "54", some 56⟩, ⟨"55", "38", some 40⟩, ⟨"55", "45", some 47⟩, ⟨"55A", "55", some 58⟩, ⟨"55A", "49", some 51⟩, ⟨"55A", "37", some 39⟩, ⟨"55A", "36", some 38⟩, ⟨"56", "7", some 7⟩, ⟨"56", "55", some 58⟩, ⟨"56", "54", some 56⟩, ⟨"56", "10", some 10⟩, ⟨"56", "17", some 18⟩, ⟨"56", "81", some 94⟩, ⟨"58", "66", some 73⟩, ⟨"58", "59", some 66⟩, ⟨"58", "79", some 91⟩, ⟨"58A", "71A", some 79⟩, ⟨"58A", "59", some 66⟩, ⟨"58B", "80", some 93⟩, ⟨"58B", "145", some 162⟩, ⟨"59", "79", some 91⟩, ⟨"59", "79A", some 92⟩, ⟨"59", "69", some 76⟩, ⟨"59", "71C", some 81⟩, ⟨"60", "71A", some 79⟩, ⟨"60", "71C", some 81⟩, ⟨"60", "75", some 87⟩, ⟨"65", "15A", some 16⟩, ⟨"66", "2", some 1⟩, ⟨"66", "15A", some 16⟩, ⟨"66", "71A", some 79⟩, ⟨"66", "71C", some 81⟩, ⟨"66", "37", some 39⟩, ⟨"67", "69", some 76⟩, ⟨"67", "77", some 89⟩, ⟨"67", "71A", some 79⟩, ⟨"68", "79A", some 92⟩, ⟨"68", "71A", some 79⟩, ⟨"68", "2", some 1⟩, ⟨"68", "58A", some 64⟩, ⟨"69", "68", some 75⟩, ⟨"69", "71", some 78⟩, ⟨"69", "59", some 66⟩, ⟨"69", "65", some 72⟩, ⟨"69", "66", some 73⟩, ⟨"69", "58A", some 64⟩, ⟨"69", "79A", some 92⟩, ⟨"71", "68", some 75⟩, ⟨"71", "79A", some 92⟩, ⟨"71", "79", some 91⟩, ⟨"71", "59", some 66⟩, ⟨"71", "69", some 76⟩, ⟨"71A", "69", some 76⟩, ⟨"71A", "79A", some 92⟩, ⟨"71A", "79", some 91⟩, ⟨"71A", "68", some 75⟩, ⟨"71A", "2", some 1⟩, ⟨"71A", "71C", some 81⟩, ⟨"71B", "71A", some 79⟩, ⟨"71B", "79A", some 92⟩, ⟨"71B", "79", some 91⟩, ⟨"71B", "71C", some 81⟩, ⟨"71C", "71A", some 79⟩, ⟨"71C", "71B", some 80⟩, ⟨"71C", "79A", some 92⟩, ⟨"71D", "71A", some 79⟩, ⟨"71D", "73A", some 85⟩, ⟨"71D", "74", some 86⟩, ⟨"72", "69", some 76⟩, ⟨"72", "71A", some 79⟩, ⟨"72", "71C", some 81⟩, ⟨"72", "79", some 91⟩, ⟨"73", "69", some 76⟩, ⟨"73", "71A", some 79⟩, ⟨"73", "71C", some 81⟩, ⟨"73", "79A", some 92⟩, ⟨"73", "60", some 67⟩, ⟨"73A", "71A", some 79⟩, ⟨"73A", "79A", some 92⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"73A", "79", some 91⟩, ⟨"73A", "69", some 76⟩, ⟨"73A", "71", some 78⟩, ⟨"74", "71A", some 79⟩, ⟨"74", "71C", some 81⟩, ⟨"75", "71A", some 79⟩, ⟨"75", "79A", some 92⟩, ⟨"76", "59", some 66⟩, ⟨"76", "73", some 84⟩, ⟨"76", "73A", some 85⟩, ⟨"76", "96", some 111⟩, ⟨"76", "95", some 108⟩, ⟨"77", "59", some 66⟩, ⟨"77", "60", some 67⟩, ⟨"77", "68", some 75⟩, ⟨"77", "71A", some 79⟩, ⟨"77", "71C", some 81⟩, ⟨"78", "73A", some 85⟩, ⟨"79", "72", some 83⟩, ⟨"79", "71A", some 79⟩, ⟨"79", "71B", some 80⟩, ⟨"79A", "68", some 75⟩, ⟨"79A", "69", some 76⟩, ⟨"79A", "71", some 78⟩, ⟨"79A", "71A", some 79⟩, ⟨"79A", "71B", some 80⟩, ⟨"79A", "71C", some 81⟩, ⟨"79A", "73A", some 85⟩, ⟨"79A", "75", some 87⟩, ⟨"79A", "8", some 8⟩, ⟨"80", "71A", some 79⟩, ⟨"81", "76", some 88⟩, ⟨"82", "84", some 97⟩, ⟨"82", "85", some 98⟩, ⟨"82", "88", some 101⟩, ⟨"87", "2", some 1⟩, ⟨"88", "87", some 100⟩, ⟨"91", "95", some 108⟩, ⟨"95A", "36", some 38⟩, ⟨"96", "15", some 15⟩, ⟨"96", "98", some 115⟩, ⟨"96A", "15", some 15⟩, ⟨"96A", "98", some 115⟩, ⟨"96A", "38", some 40⟩, ⟨"98", "103", some 120⟩, ⟨"99", "95", some 108⟩, ⟨"99", "96", some 111⟩, ⟨"99", "48", some 50⟩, ⟨"100", "36", some 38⟩, ⟨"101", "38", some 40⟩, ⟨"101", "55", some 58⟩, ⟨"103", "95", some 108⟩, ⟨"104", "107", some 124⟩, ⟨"104", "108", some 125⟩, ⟨"104", "105", some 122⟩, ⟨"109", "113", some 130⟩, ⟨"109", "112", some 129⟩, ⟨"119", "59", some 66⟩, ⟨"125", "124", some 141⟩, ⟨"127", "124", some 141⟩, ⟨"130", "125", some 142⟩, ⟨"139", "48", some 50⟩, ⟨"139", "104", some 121⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"136", "57", some 61⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_64_rev

namespace act_2016_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", false⟩, ⟨"40", true⟩, ⟨"41", true⟩]
def doc : CompactAct := ⟨"act_2016_21_rev", 2016, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5", "4", some 3⟩, ⟨"6", "4", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2016_21_rev

namespace act_2019_47_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"26A", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩]
def doc : CompactAct := ⟨"act_2019_47_rev", 2019, 47, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "67", some 68⟩, ⟨"2", "62", some 63⟩, ⟨"2", "61", some 62⟩, ⟨"2", "28", some 29⟩, ⟨"2", "37", some 38⟩, ⟨"2", "11", some 11⟩, ⟨"2", "39", some 40⟩, ⟨"2", "25", some 25⟩, ⟨"2", "7", some 7⟩, ⟨"2", "42", some 43⟩, ⟨"2", "2A", some 2⟩, ⟨"2", "26", some 26⟩, ⟨"2", "8", some 8⟩, ⟨"2", "38", some 39⟩, ⟨"6", "35", some 36⟩, ⟨"9", "37", some 38⟩, ⟨"15", "14", some 14⟩, ⟨"20", "9", some 9⟩, ⟨"22", "20", some 20⟩, ⟨"22", "38", some 39⟩, ⟨"22", "39", some 40⟩, ⟨"22", "40", some 41⟩, ⟨"24", "65", some 66⟩, ⟨"25", "27", some 28⟩, ⟨"26A", "28", some 29⟩, ⟨"26A", "34", some 35⟩, ⟨"26A", "27", some 28⟩, ⟨"27", "25", some 25⟩, ⟨"28", "27", some 28⟩, ⟨"28", "29", some 30⟩, ⟨"29", "28", some 29⟩, ⟨"30", "29", some 30⟩, ⟨"31", "29", some 30⟩, ⟨"34", "27", some 28⟩, ⟨"35", "27", some 28⟩, ⟨"39", "38", some 39⟩, ⟨"40", "39", some 40⟩, ⟨"41", "42", some 43⟩, ⟨"41", "39", some 40⟩, ⟨"44", "45", some 46⟩, ⟨"44", "46", some 47⟩, ⟨"47", "46", some 47⟩, ⟨"51", "52", some 53⟩, ⟨"52", "48", some 49⟩, ⟨"52", "51", some 52⟩, ⟨"53", "57", some 58⟩, ⟨"53", "58", some 59⟩, ⟨"53", "54", some 55⟩, ⟨"57", "38", some 39⟩, ⟨"58", "26A", some 27⟩, ⟨"58", "27", some 28⟩, ⟨"60", "57", some 58⟩, ⟨"60", "27", some 28⟩, ⟨"62", "31", some 32⟩, ⟨"65", "45", some 46⟩, ⟨"66", "25", some 25⟩, ⟨"69", "58", some 59⟩, ⟨"70", "57", some 58⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"56", "508", none⟩, ⟨"56", "510", none⟩, ⟨"56", "516", none⟩, ⟨"56", "533", none⟩, ⟨"56", "534", none⟩, ⟨"56", "539", none⟩, ⟨"56", "540", none⟩, ⟨"56", "541", none⟩, ⟨"56", "553", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2019_47_rev

namespace act_2021_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩]
def doc : CompactAct := ⟨"act_2021_24_rev", 2021, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2021_24_rev

namespace act_2022_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩]
def doc : CompactAct := ⟨"act_2022_29_rev", 2022, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"41", "3", some 2⟩, ⟨"41", "5", some 4⟩, ⟨"41", "7", some 6⟩, ⟨"41", "12", some 11⟩, ⟨"41", "13", some 12⟩, ⟨"41", "17", some 16⟩, ⟨"41", "40", some 39⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"40", "177B", none⟩, ⟨"40", "177C", none⟩, ⟨"40", "177D", none⟩, ⟨"40", "177K", none⟩, ⟨"41", "177B", none⟩, ⟨"41", "177D", none⟩, ⟨"41", "177C", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2022_29_rev

namespace act_2023_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩]
def doc : CompactAct := ⟨"act_2023_20_rev", 2023, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "19", some 18⟩, ⟨"2", "36", some 35⟩, ⟨"2", "38", some 37⟩, ⟨"2", "8", some 7⟩, ⟨"2", "49", some 48⟩, ⟨"2", "13", some 12⟩, ⟨"2", "5", some 4⟩, ⟨"2", "18", some 17⟩, ⟨"2", "51", some 50⟩, ⟨"2", "7", some 6⟩, ⟨"2", "24", some 23⟩, ⟨"6", "19", some 18⟩, ⟨"9", "19", some 18⟩, ⟨"9", "25", some 24⟩, ⟨"9", "18", some 17⟩, ⟨"9", "27", some 26⟩, ⟨"9", "29", some 28⟩, ⟨"9", "34", some 33⟩, ⟨"9", "6", some 5⟩, ⟨"10", "8", some 7⟩, ⟨"15", "14", some 13⟩, ⟨"16", "14", some 13⟩, ⟨"17", "14", some 13⟩, ⟨"17", "16", some 15⟩, ⟨"18", "2", some 1⟩, ⟨"18", "34", some 33⟩, ⟨"18", "19", some 18⟩, ⟨"18", "20", some 19⟩, ⟨"18", "24", some 23⟩, ⟨"19", "18", some 17⟩, ⟨"19", "2", some 1⟩, ⟨"19", "20", some 19⟩, ⟨"20", "19", some 18⟩, ⟨"20", "49", some 48⟩, ⟨"20", "24", some 23⟩, ⟨"20", "2", some 1⟩, ⟨"20", "18", some 17⟩, ⟨"21", "18", some 17⟩, ⟨"21", "19", some 18⟩, ⟨"21", "24", some 23⟩, ⟨"21", "22", some 21⟩, ⟨"21", "52", some 51⟩, ⟨"21", "23", some 22⟩, ⟨"23", "21", some 20⟩, ⟨"24", "21", some 20⟩, ⟨"24", "2", some 1⟩, ⟨"25", "18", some 17⟩, ⟨"26", "25", some 24⟩, ⟨"26", "27", some 26⟩, ⟨"26", "18", some 17⟩, ⟨"27", "26", some 25⟩, ⟨"27", "25", some 24⟩, ⟨"27", "44", some 43⟩, ⟨"27", "18", some 17⟩, ⟨"27", "34", some 33⟩, ⟨"27", "35", some 34⟩, ⟨"27", "29", some 28⟩, ⟨"28", "29", some 28⟩, ⟨"29", "27", some 26⟩, ⟨"29", "44", some 43⟩, ⟨"29", "18", some 17⟩, ⟨"29", "30", some 29⟩, ⟨"29", "25", some 24⟩, ⟨"29", "34", some 33⟩, ⟨"29", "35", some 34⟩, ⟨"29", "21", some 20⟩, ⟨"30", "29", some 28⟩, ⟨"31", "26", some 25⟩, ⟨"31", "27", some 26⟩, ⟨"31", "29", some 28⟩, ⟨"31", "40", some 39⟩, ⟨"32", "31", some 30⟩, ⟨"32", "36", some 35⟩, ⟨"32", "37", some 36⟩, ⟨"32", "38", some 37⟩, ⟨"33", "19", some 18⟩, ⟨"33", "40", some 39⟩, ⟨"33", "25", some 24⟩, ⟨"33", "27", some 26⟩, ⟨"33", "29", some 28⟩, ⟨"33", "31", some 30⟩, ⟨"34", "26", some 25⟩, ⟨"35", "26", some 25⟩, ⟨"36", "39", some 38⟩, ⟨"36", "19", some 18⟩, ⟨"37", "39", some 38⟩, ⟨"37", "19", some 18⟩, ⟨"38", "39", some 38⟩, ⟨"39", "36", some 35⟩, ⟨"39", "38", some 37⟩, ⟨"40", "19", some 18⟩, ⟨"40", "27", some 26⟩, ⟨"40", "29", some 28⟩, ⟨"40", "21", some 20⟩, ⟨"43", "44", some 43⟩, ⟨"43", "39", some 38⟩, ⟨"44", "27", some 26⟩, ⟨"44", "29", some 28⟩, ⟨"44", "43", some 42⟩, ⟨"44", "39", some 38⟩, ⟨"47", "39", some 38⟩, ⟨"47", "11", some 10⟩, ⟨"48", "18", some 17⟩, ⟨"48", "39", some 38⟩, ⟨"48", "5", some 4⟩, ⟨"51", "22", some 21⟩, ⟨"55", "19", some 18⟩, ⟨"55", "36", some 35⟩, ⟨"55", "38", some 37⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2023_20_rev

namespace act_2023_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩]
def sc_1 : Array CompactSec := #[⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", true⟩, ⟨"211", true⟩, ⟨"212", true⟩, ⟨"213", true⟩, ⟨"214", true⟩, ⟨"215", true⟩, ⟨"216", true⟩, ⟨"217", true⟩, ⟨"218", true⟩, ⟨"219", true⟩, ⟨"220", true⟩, ⟨"221", true⟩, ⟨"222", true⟩, ⟨"223", true⟩, ⟨"224", true⟩, ⟨"225", true⟩, ⟨"226", true⟩, ⟨"227", true⟩, ⟨"228", true⟩, ⟨"229", true⟩, ⟨"230", true⟩, ⟨"231", true⟩, ⟨"232", true⟩, ⟨"233", true⟩, ⟨"234", true⟩, ⟨"235", true⟩, ⟨"236", true⟩, ⟨"237", true⟩, ⟨"238", true⟩, ⟨"239", true⟩, ⟨"240", true⟩, ⟨"241", true⟩, ⟨"242", true⟩, ⟨"243", true⟩, ⟨"244", true⟩, ⟨"245", true⟩, ⟨"246", true⟩, ⟨"247", true⟩, ⟨"248", true⟩, ⟨"249", true⟩, ⟨"250", true⟩, ⟨"251", true⟩, ⟨"252", true⟩, ⟨"253", true⟩, ⟨"254", true⟩, ⟨"255", true⟩, ⟨"256", true⟩, ⟨"257", true⟩, ⟨"258", true⟩, ⟨"259", true⟩, ⟨"260", true⟩, ⟨"261", true⟩, ⟨"262", true⟩, ⟨"263", true⟩, ⟨"264", true⟩, ⟨"265", true⟩, ⟨"266", true⟩, ⟨"267", true⟩, ⟨"268", true⟩, ⟨"269", true⟩, ⟨"270", true⟩, ⟨"271", true⟩, ⟨"272", true⟩, ⟨"273", true⟩, ⟨"274", true⟩, ⟨"275", true⟩, ⟨"276", true⟩, ⟨"277", true⟩, ⟨"278", true⟩, ⟨"279", true⟩, ⟨"280", true⟩, ⟨"281", true⟩, ⟨"282", true⟩]
def doc : CompactAct := ⟨"act_2023_26_rev", 2023, 26, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"1", "242", some 241⟩, ⟨"1", "228", some 227⟩, ⟨"1", "243", some 242⟩, ⟨"2", "213", some 212⟩, ⟨"2", "193", some 192⟩, ⟨"2", "4", some 3⟩, ⟨"2", "21", some 20⟩, ⟨"2", "23", some 22⟩, ⟨"2", "221", some 220⟩, ⟨"2", "151", some 150⟩, ⟨"2", "22", some 21⟩, ⟨"2", "74", some 73⟩, ⟨"2", "7", some 6⟩, ⟨"2", "12", some 11⟩, ⟨"2", "14", some 13⟩, ⟨"2", "48", some 47⟩, ⟨"2", "25", some 24⟩, ⟨"2", "20", some 19⟩, ⟨"2", "24", some 23⟩, ⟨"2", "135", some 134⟩, ⟨"2", "223", some 222⟩, ⟨"2", "91", some 90⟩, ⟨"2", "3", some 2⟩, ⟨"2", "5", some 4⟩, ⟨"2", "152", some 151⟩, ⟨"2", "95", some 94⟩, ⟨"2", "133", some 132⟩, ⟨"2", "158", some 157⟩, ⟨"3", "168", some 167⟩, ⟨"4", "96", some 95⟩, ⟨"4", "132", some 131⟩, ⟨"4", "133", some 132⟩, ⟨"5", "40", some 39⟩, ⟨"8", "87", some 86⟩, ⟨"8", "23", some 22⟩, ⟨"8", "19", some 18⟩, ⟨"8", "68", some 67⟩, ⟨"8", "67", some 66⟩, ⟨"8", "15", some 14⟩, ⟨"8", "74", some 73⟩, ⟨"8", "7", some 6⟩, ⟨"8", "226", some 225⟩, ⟨"8", "22", some 21⟩, ⟨"8", "10", some 9⟩, ⟨"9", "19", some 18⟩, ⟨"9", "22", some 21⟩, ⟨"9", "23", some 22⟩, ⟨"12", "2", some 1⟩, ⟨"13", "223", some 222⟩, ⟨"13", "189", some 188⟩, ⟨"16", "14", some 13⟩, ⟨"16", "13", some 12⟩, ⟨"20", "8", some 7⟩, ⟨"20", "135", some 134⟩, ⟨"21", "27", some 26⟩, ⟨"22", "15", some 14⟩, ⟨"22", "22", some 21⟩, ⟨"22", "14", some 13⟩, ⟨"22", "30", some 29⟩, ⟨"23", "15", some 14⟩, ⟨"23", "23", some 22⟩, ⟨"23", "19", some 18⟩, ⟨"23", "14", some 13⟩, ⟨"23", "22", some 21⟩, ⟨"23", "27", some 26⟩, ⟨"24", "30", some 29⟩, ⟨"25", "27", some 26⟩, ⟨"25", "34", some 33⟩, ⟨"25", "149", some 148⟩, ⟨"27", "29", some 28⟩, ⟨"27", "34", some 33⟩, ⟨"27", "28", some 27⟩, ⟨"27", "223", some 222⟩, ⟨"27", "23", some 22⟩, ⟨"27", "22", some 21⟩, ⟨"28", "27", some 26⟩, ⟨"28", "22", some 21⟩, ⟨"28", "151", some 150⟩, ⟨"29", "27", some 26⟩, ⟨"30", "31", some 30⟩, ⟨"31", "30", some 29⟩, ⟨"32", "223", some 222⟩, ⟨"33", "32", some 31⟩, ⟨"36", "34", some 33⟩, ⟨"39", "38", some 37⟩, ⟨"41", "27", some 26⟩, ⟨"41", "40", some 39⟩, ⟨"41", "151", some 150⟩, ⟨"42", "22", some 21⟩, ⟨"42", "23", some 22⟩, ⟨"49", "49", some 48⟩, ⟨"49", "19", some 18⟩, ⟨"49", "22", some 21⟩, ⟨"49", "23", some 22⟩, ⟨"50", "19", some 18⟩, ⟨"50", "22", some 21⟩, ⟨"50", "23", some 22⟩, ⟨"51", "2", some 1⟩, ⟨"52", "53", some 52⟩, ⟨"52", "54", some 53⟩, ⟨"52", "55", some 54⟩, ⟨"52", "56", some 55⟩, ⟨"52", "57", some 56⟩, ⟨"52", "58", some 57⟩, ⟨"52", "59", some 58⟩, ⟨"52", "60", some 59⟩, ⟨"53", "53", some 52⟩, ⟨"53", "19", some 18⟩, ⟨"53", "22", some 21⟩, ⟨"53", "23", some 22⟩, ⟨"54", "54", some 53⟩, ⟨"54", "19", some 18⟩, ⟨"54", "22", some 21⟩, ⟨"54", "23", some 22⟩, ⟨"55", "55", some 54⟩, ⟨"55", "19", some 18⟩, ⟨"55", "22", some 21⟩, ⟨"55", "23", some 22⟩, ⟨"56", "56", some 55⟩, ⟨"56", "19", some 18⟩, ⟨"56", "22", some 21⟩, ⟨"56", "23", some 22⟩, ⟨"57", "57", some 56⟩, ⟨"57", "19", some 18⟩, ⟨"57", "22", some 21⟩, ⟨"57", "23", some 22⟩, ⟨"58", "58", some 57⟩, ⟨"58", "19", some 18⟩, ⟨"58", "22", some 21⟩, ⟨"58", "23", some 22⟩, ⟨"59", "59", some 58⟩, ⟨"59", "19", some 18⟩, ⟨"59", "22", some 21⟩, ⟨"59", "23", some 22⟩, ⟨"60", "60", some 59⟩, ⟨"60", "19", some 18⟩, ⟨"60", "22", some 21⟩, ⟨"60", "23", some 22⟩, ⟨"61", "53", some 52⟩, ⟨"61", "7", some 6⟩, ⟨"61", "54", some 53⟩, ⟨"61", "55", some 54⟩, ⟨"61", "56", some 55⟩, ⟨"61", "57", some 56⟩, ⟨"61", "58", some 57⟩, ⟨"61", "59", some 58⟩, ⟨"61", "60", some 59⟩, ⟨"61", "24", some 23⟩, ⟨"63", "64", some 63⟩, ⟨"63", "65", some 64⟩, ⟨"63", "61", some 60⟩, ⟨"64", "64", some 63⟩, ⟨"64", "53", some 52⟩, ⟨"64", "24", some 23⟩, ⟨"65", "65", some 64⟩, ⟨"65", "53", some 52⟩, ⟨"65", "24", some 23⟩, ⟨"69", "69", some 68⟩, ⟨"70", "70", some 69⟩, ⟨"71", "71", some 70⟩, ⟨"71", "72", some 71⟩, ⟨"72", "71", some 70⟩, ⟨"72", "7", some 6⟩, ⟨"74", "73", some 72⟩, ⟨"74", "51", some 50⟩, ⟨"74", "78", some 77⟩, ⟨"75", "80", some 79⟩, ⟨"75", "30", some 29⟩, ⟨"76", "75", some 74⟩, ⟨"77", "75", some 74⟩, ⟨"77", "151", some 150⟩, ⟨"79", "81", some 80⟩, ⟨"80", "75", some 74⟩, ⟨"82", "81", some 80⟩, ⟨"83", "81", some 80⟩, ⟨"86", "76", some 75⟩, ⟨"86", "81", some 80⟩, ⟨"86", "82", some 81⟩, ⟨"86", "83", some 82⟩, ⟨"86", "85", some 84⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"87", "76", some 75⟩, ⟨"87", "79", some 78⟩, ⟨"87", "82", some 81⟩, ⟨"87", "83", some 82⟩, ⟨"87", "85", some 84⟩, ⟨"88", "87", some 86⟩, ⟨"88", "86", some 85⟩, ⟨"92", "93", some 92⟩, ⟨"95", "107", some 106⟩, ⟨"95", "104", some 103⟩, ⟨"95", "101", some 100⟩, ⟨"96", "4", some 3⟩, ⟨"99", "96", some 95⟩, ⟨"101", "223", some 222⟩, ⟨"101", "190", some 189⟩, ⟨"102", "101", some 100⟩, ⟨"103", "102", some 101⟩, ⟨"105", "106", some 105⟩, ⟨"105", "99", some 98⟩, ⟨"107", "108", some 107⟩, ⟨"108", "98", some 97⟩, ⟨"108", "96", some 95⟩, ⟨"109", "108", some 107⟩, ⟨"109", "96", some 95⟩, ⟨"110", "107", some 106⟩, ⟨"113", "102", some 101⟩, ⟨"113", "108", some 107⟩, ⟨"113", "99", some 98⟩, ⟨"117", "118", some 117⟩, ⟨"120", "121", some 120⟩, ⟨"122", "120", some 119⟩, ⟨"127", "126", some 125⟩, ⟨"129", "126", some 125⟩, ⟨"130", "126", some 125⟩, ⟨"133", "4", some 3⟩, ⟨"133", "112", some 111⟩, ⟨"133", "95", some 94⟩, ⟨"133", "13", some 12⟩, ⟨"133", "99", some 98⟩, ⟨"133", "96", some 95⟩, ⟨"135", "30", some 29⟩, ⟨"137", "2", some 1⟩, ⟨"139", "138", some 137⟩, ⟨"142", "138", some 137⟩, ⟨"144", "141", some 140⟩, ⟨"149", "156", some 155⟩, ⟨"149", "150", some 149⟩, ⟨"149", "82", some 81⟩, ⟨"149", "116", some 115⟩, ⟨"150", "223", some 222⟩, ⟨"150", "7", some 6⟩, ⟨"151", "153", some 152⟩, ⟨"151", "28", some 27⟩, ⟨"151", "136", some 135⟩, ⟨"151", "150", some 149⟩, ⟨"152", "151", some 150⟩, ⟨"152", "28", some 27⟩, ⟨"153", "150", some 149⟩, ⟨"153", "151", some 150⟩, ⟨"155", "150", some 149⟩, ⟨"155", "151", some 150⟩, ⟨"157", "223", some 222⟩, ⟨"157", "155", some 154⟩, ⟨"160", "162", some 161⟩, ⟨"164", "161", some 160⟩, ⟨"175", "8", some 7⟩, ⟨"175", "136", some 135⟩, ⟨"175", "113", some 112⟩, ⟨"175", "27", some 26⟩, ⟨"175", "26", some 25⟩, ⟨"177", "81", some 80⟩, ⟨"178", "175", some 174⟩, ⟨"178", "27", some 26⟩, ⟨"178", "148", some 147⟩, ⟨"178", "13", some 12⟩, ⟨"180", "148", some 147⟩, ⟨"181", "88", some 87⟩, ⟨"181", "86", some 85⟩, ⟨"184", "7", some 6⟩, ⟨"185", "13", some 12⟩, ⟨"186", "27", some 26⟩, ⟨"187", "101", some 100⟩, ⟨"188", "203", some 202⟩, ⟨"193", "195", some 194⟩, ⟨"193", "75", some 74⟩, ⟨"193", "81", some 80⟩, ⟨"193", "99", some 98⟩, ⟨"193", "110", some 109⟩, ⟨"193", "174", some 173⟩, ⟨"193", "194", some 193⟩, ⟨"193", "196", some 195⟩, ⟨"194", "175", some 174⟩, ⟨"195", "154", some 153⟩, ⟨"195", "196", some 195⟩, ⟨"195", "125", some 124⟩, ⟨"203", "25", some 24⟩, ⟨"207", "197", some 196⟩, ⟨"211", "197", some 196⟩, ⟨"213", "214", some 213⟩, ⟨"215", "214", some 213⟩, ⟨"218", "158", some 157⟩, ⟨"219", "77", some 76⟩, ⟨"220", "3", some 2⟩, ⟨"221", "2", some 1⟩, ⟨"223", "101", some 100⟩, ⟨"223", "114", some 113⟩, ⟨"223", "150", some 149⟩, ⟨"223", "149", some 148⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2023_26_rev

namespace act_2025_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩]
def doc : CompactAct := ⟨"act_2025_9_rev", 2025, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2025_9_rev

end IeLaw.RevisedCorpus.Shard11
