import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard12 (Generated) — 32 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard12
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1934_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩]
def doc : CompactAct := ⟨"act_1934_17_rev", 1934, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"6", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1934_17_rev

namespace act_1973_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩]
def doc : CompactAct := ⟨"act_1973_29_rev", 1973, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1973_29_rev

namespace act_1976_32_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_1976_32_rev", 1976, 32, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"8", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1976_32_rev

namespace act_1984_22_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4B", true⟩, ⟨"4C", true⟩, ⟨"5", true⟩, ⟨"5A", false⟩, ⟨"5B", false⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"8B", true⟩, ⟨"8C", true⟩, ⟨"8D", true⟩, ⟨"8E", true⟩, ⟨"8F", true⟩, ⟨"8G", true⟩, ⟨"8H", true⟩, ⟨"8I", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", false⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩]
def doc : CompactAct := ⟨"act_1984_22_rev", 1984, 22, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "7", some 12⟩, ⟨"4", "10", some 24⟩, ⟨"4", "4C", some 6⟩, ⟨"4", "4A", some 4⟩, ⟨"4", "6", some 10⟩, ⟨"4A", "10", some 24⟩, ⟨"4A", "4", some 3⟩, ⟨"4B", "4", some 3⟩, ⟨"4B", "4A", some 4⟩, ⟨"4C", "7", some 12⟩, ⟨"4C", "4", some 3⟩, ⟨"6A", "6", some 10⟩, ⟨"6A", "4", some 3⟩, ⟨"8", "6", some 10⟩, ⟨"8", "8A", some 14⟩, ⟨"8", "4", some 3⟩, ⟨"8A", "4", some 3⟩, ⟨"8A", "8", some 13⟩, ⟨"8A", "6", some 10⟩, ⟨"8B", "4", some 3⟩, ⟨"8C", "8", some 13⟩, ⟨"8C", "4", some 3⟩, ⟨"8C", "8A", some 14⟩, ⟨"8D", "6", some 10⟩, ⟨"8D", "8", some 13⟩, ⟨"8D", "8A", some 14⟩, ⟨"8G", "8A", some 14⟩, ⟨"8I", "6", some 10⟩, ⟨"9", "4", some 3⟩, ⟨"9", "6", some 10⟩, ⟨"13", "11", some 25⟩, ⟨"17", "13", some 27⟩, ⟨"18", "2", some 1⟩, ⟨"19", "2", some 1⟩, ⟨"19A", "2", some 1⟩, ⟨"20", "13", some 27⟩, ⟨"28", "4", some 3⟩, ⟨"28", "6", some 10⟩, ⟨"30", "7", some 12⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1984_22_rev

namespace act_1985_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", false⟩, ⟨"26", true⟩, ⟨"26A", false⟩, ⟨"26B", false⟩, ⟨"26C", false⟩, ⟨"26D", false⟩, ⟨"26E", false⟩, ⟨"26F", false⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"32A", true⟩, ⟨"33", true⟩, ⟨"33A", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"47A", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"67A", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩]
def doc : CompactAct := ⟨"act_1985_9_rev", 1985, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"32A", "25", some 24⟩, ⟨"32A", "38", some 46⟩, ⟨"38", "32A", some 39⟩, ⟨"39", "38", some 46⟩, ⟨"39", "32A", some 39⟩, ⟨"40", "42", some 50⟩, ⟨"47", "38", some 46⟩, ⟨"47A", "47", some 55⟩, ⟨"47A", "38", some 46⟩, ⟨"47A", "39", some 47⟩, ⟨"51", "35", some 43⟩, ⟨"69", "69", some 79⟩, ⟨"69", "63", some 72⟩, ⟨"70", "25", some 24⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1985_9_rev

namespace act_1987_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"12B", false⟩, ⟨"12C", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"22A", true⟩, ⟨"22B", true⟩, ⟨"22C", true⟩, ⟨"22D", true⟩, ⟨"22E", true⟩, ⟨"22F", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"28B", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩]
def doc : CompactAct := ⟨"act_1987_6_rev", 1987, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"7", "46", some 56⟩, ⟨"7", "40", some 50⟩, ⟨"7", "51", some 61⟩, ⟨"7", "22A", some 25⟩, ⟨"7", "32", some 42⟩, ⟨"7", "39", some 49⟩, ⟨"10", "6", some 5⟩, ⟨"12", "12A", some 12⟩, ⟨"12", "13", some 15⟩, ⟨"22A", "53", some 63⟩, ⟨"22C", "22A", some 25⟩, ⟨"22D", "22E", some 29⟩, ⟨"22E", "53", some 63⟩, ⟨"24", "25", some 33⟩, ⟨"32", "31", some 41⟩, ⟨"32", "35", some 45⟩, ⟨"34", "32", some 42⟩, ⟨"34", "33", some 43⟩, ⟨"35", "33", some 43⟩, ⟨"35", "34", some 44⟩, ⟨"38", "30", some 40⟩, ⟨"38", "33", some 43⟩, ⟨"40", "39", some 49⟩, ⟨"41", "39", some 49⟩, ⟨"45", "44", some 54⟩, ⟨"50", "54", some 64⟩, ⟨"53", "22A", some 25⟩, ⟨"53", "22E", some 29⟩, ⟨"59", "28", some 36⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"7", "12B", some 13⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"12A", "97", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1987_6_rev

namespace act_1988_25_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"2B", true⟩, ⟨"2C", true⟩, ⟨"2D", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"22A", false⟩, ⟨"23", false⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", false⟩, ⟨"34", true⟩, ⟨"35", true⟩]
def doc : CompactAct := ⟨"act_1988_25_rev", 1988, 25, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"2", "5", some 8⟩, ⟨"2B", "2A", some 2⟩, ⟨"5", "4", some 7⟩, ⟨"6", "2", some 1⟩, ⟨"10", "2", some 1⟩, ⟨"10", "26", some 33⟩, ⟨"11", "26", some 33⟩, ⟨"12", "26", some 33⟩, ⟨"12A", "26", some 33⟩, ⟨"32", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"31", "13", some 19⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1988_25_rev

namespace act_1990_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"9B", true⟩, ⟨"9C", false⟩, ⟨"9D", false⟩, ⟨"9E", false⟩, ⟨"9F", false⟩, ⟨"9G", false⟩, ⟨"9H", false⟩, ⟨"9I", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"17", true⟩, ⟨"18", true⟩]
def doc : CompactAct := ⟨"act_1990_12_rev", 1990, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"10", "9", some 9⟩, ⟨"14", "9", some 9⟩, ⟨"15", "12", some 21⟩, ⟨"16", "9", some 9⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1990_12_rev

namespace act_1992_18_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", false⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"18B", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"20A", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩]
def doc : CompactAct := ⟨"act_1992_18_rev", 1992, 18, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "23", some 25⟩, ⟨"10", "6", some 5⟩, ⟨"12", "11", some 10⟩, ⟨"18A", "18", some 17⟩, ⟨"18B", "18A", some 18⟩, ⟨"20", "37", some 39⟩, ⟨"20A", "17", some 16⟩, ⟨"22", "5", some 4⟩, ⟨"33", "29", some 31⟩, ⟨"34", "17", some 16⟩, ⟨"35", "4", some 3⟩, ⟨"36", "23", some 25⟩, ⟨"38", "30", some 32⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"23", "2", some 1⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"6", "69", none⟩, ⟨"33", "62", none⟩, ⟨"33", "64", none⟩, ⟨"33", "65", none⟩, ⟨"33", "67", none⟩, ⟨"33", "68", none⟩, ⟨"33", "69", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1992_18_rev

namespace act_1993_40_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_1993_40_rev", 1993, 40, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "6", some 5⟩, ⟨"2", "13", some 12⟩, ⟨"5", "2", some 1⟩, ⟨"6", "2", some 1⟩, ⟨"6", "3", some 2⟩, ⟨"6", "4", some 3⟩, ⟨"9", "2", some 1⟩, ⟨"9", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1993_40_rev

namespace act_1996_34_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩]
def doc : CompactAct := ⟨"act_1996_34_rev", 1996, 34, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"13", "7", some 6⟩, ⟨"15", "7", some 6⟩, ⟨"15", "17", some 16⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_34_rev

namespace act_1998_33_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩]
def doc : CompactAct := ⟨"act_1998_33_rev", 1998, 33, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"2", "21", some 20⟩, ⟨"2", "19", some 18⟩, ⟨"6", "7", some 6⟩, ⟨"7", "13", some 12⟩, ⟨"7", "10", some 9⟩, ⟨"9", "8", some 7⟩, ⟨"10", "17", some 16⟩, ⟨"10", "6", some 5⟩, ⟨"10", "9", some 8⟩, ⟨"11", "9", some 8⟩, ⟨"12", "11", some 10⟩, ⟨"12", "7", some 6⟩, ⟨"12", "17", some 16⟩, ⟨"12", "8", some 7⟩, ⟨"13", "7", some 6⟩, ⟨"13", "17", some 16⟩, ⟨"14", "7", some 6⟩, ⟨"14", "17", some 16⟩, ⟨"14", "13", some 12⟩, ⟨"14", "12", some 11⟩, ⟨"15", "8", some 7⟩, ⟨"17", "9", some 8⟩, ⟨"18", "7", some 6⟩, ⟨"20", "19", some 18⟩, ⟨"21", "22", some 21⟩, ⟨"22", "21", some 20⟩, ⟨"25", "29", some 28⟩, ⟨"27", "26", some 25⟩, ⟨"27", "21", some 20⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"27", "43", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1998_33_rev

namespace act_1999_18_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩]
def doc : CompactAct := ⟨"act_1999_18_rev", 1999, 18, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "4", some 3⟩, ⟨"1", "2", some 1⟩, ⟨"3", "2", some 1⟩, ⟨"4", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1999_18_rev

namespace act_2000_5_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"10C", true⟩, ⟨"10CA", true⟩, ⟨"10D", true⟩, ⟨"10E", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", false⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩]
def doc : CompactAct := ⟨"act_2000_5_rev", 2000, 5, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "46", some 51⟩, ⟨"2", "10", some 9⟩, ⟨"2", "8", some 7⟩, ⟨"2", "10C", some 12⟩, ⟨"4", "1", some 0⟩, ⟨"8", "9", some 8⟩, ⟨"9", "8", some 7⟩, ⟨"10B", "10C", some 12⟩, ⟨"10C", "10B", some 11⟩, ⟨"10C", "10D", some 14⟩, ⟨"10C", "15", some 20⟩, ⟨"10D", "10C", some 12⟩, ⟨"19", "18", some 23⟩, ⟨"19", "10D", some 14⟩, ⟨"20", "19", some 24⟩, ⟨"20", "8", some 7⟩, ⟨"22", "23", some 28⟩, ⟨"23", "20", some 25⟩, ⟨"23", "8", some 7⟩, ⟨"24", "23", some 28⟩, ⟨"24", "35", some 40⟩, ⟨"25", "24", some 29⟩, ⟨"29", "26", some 31⟩, ⟨"34", "39", some 44⟩, ⟨"34", "24", some 29⟩, ⟨"36", "24", some 29⟩, ⟨"39", "24", some 29⟩, ⟨"39", "34", some 39⟩, ⟨"41", "14", some 19⟩, ⟨"50", "39", some 44⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "33", some 38⟩, ⟨"24", "33", some 38⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2000_5_rev

namespace act_2002_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", false⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", false⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", false⟩, ⟨"22", true⟩, ⟨"23", false⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_2002_12_rev", 2002, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "7", some 7⟩, ⟨"1", "2", some 2⟩, ⟨"3", "5", some 5⟩, ⟨"4", "3", some 3⟩, ⟨"5", "2", some 2⟩, ⟨"5", "3", some 3⟩, ⟨"7", "5", some 5⟩, ⟨"7", "3", some 3⟩, ⟨"7", "4", some 4⟩, ⟨"26", "25", some 25⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "11", some 11⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"8", "36", none⟩, ⟨"16", "85", none⟩, ⟨"22", "35", none⟩, ⟨"25", "36", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2002_12_rev

namespace act_2002_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"7B", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"14B", false⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"15B", true⟩, ⟨"15C", true⟩, ⟨"15D", true⟩, ⟨"15E", true⟩, ⟨"15F", true⟩, ⟨"15G", true⟩, ⟨"15H", true⟩, ⟨"15I", true⟩, ⟨"15J", true⟩, ⟨"15K", true⟩, ⟨"15L", true⟩, ⟨"15M", true⟩, ⟨"15N", true⟩, ⟨"15O", true⟩, ⟨"15P", true⟩, ⟨"15Q", true⟩, ⟨"15R", true⟩, ⟨"15S", true⟩, ⟨"15T", true⟩, ⟨"15U", true⟩, ⟨"15V", true⟩, ⟨"15W", true⟩, ⟨"15X", true⟩, ⟨"15Y", true⟩, ⟨"15Z", true⟩, ⟨"15AA", true⟩, ⟨"15AB", true⟩, ⟨"15AC", true⟩, ⟨"15AD", true⟩, ⟨"15AE", true⟩, ⟨"15AF", true⟩, ⟨"15AG", true⟩, ⟨"15AH", true⟩, ⟨"15AI", true⟩, ⟨"15AJ", true⟩, ⟨"15AK", true⟩, ⟨"15AL", true⟩, ⟨"15AM", true⟩, ⟨"15AN", true⟩, ⟨"15AO", true⟩, ⟨"15AP", true⟩, ⟨"15AQ", true⟩, ⟨"15AR", true⟩, ⟨"15AS", true⟩, ⟨"15AT", true⟩, ⟨"15AU", true⟩, ⟨"15AV", true⟩, ⟨"15AW", true⟩, ⟨"15AX", true⟩, ⟨"15AY", true⟩, ⟨"15AZ", true⟩, ⟨"15AAA", true⟩, ⟨"15AAB", true⟩, ⟨"15AAC", true⟩, ⟨"15AAD", true⟩, ⟨"15AAE", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"18B", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", false⟩, ⟨"24", true⟩, ⟨"25", false⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"28B", true⟩, ⟨"28C", true⟩, ⟨"28D", true⟩, ⟨"28E", true⟩, ⟨"28F", true⟩, ⟨"28G", true⟩, ⟨"28H", true⟩, ⟨"28I", true⟩, ⟨"28J", true⟩, ⟨"28K", true⟩, ⟨"28L", true⟩, ⟨"28M", true⟩, ⟨"28N", true⟩, ⟨"28O", true⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"47A", true⟩, ⟨"47B", true⟩, ⟨"47C", true⟩, ⟨"47D", true⟩, ⟨"47E", true⟩, ⟨"47F", true⟩, ⟨"47G", true⟩, ⟨"47H", true⟩, ⟨"48", true⟩, ⟨"49", false⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"55A", true⟩]
def doc : CompactAct := ⟨"act_2002_14_rev", 2002, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "15AA", some 45⟩, ⟨"3", "15AD", some 48⟩, ⟨"3", "4", some 3⟩, ⟨"3", "28N", some 104⟩, ⟨"3", "47E", some 129⟩, ⟨"3", "22", some 84⟩, ⟨"3", "15V", some 40⟩, ⟨"3", "15H", some 26⟩, ⟨"3", "5", some 4⟩, ⟨"3", "52", some 137⟩, ⟨"3", "15L", some 30⟩, ⟨"3", "15Z", some 44⟩, ⟨"4", "18", some 78⟩, ⟨"4", "11", some 12⟩, ⟨"5", "18", some 78⟩, ⟨"6", "4", some 3⟩, ⟨"7", "5", some 4⟩, ⟨"7A", "6", some 5⟩, ⟨"7B", "4", some 3⟩, ⟨"7B", "15L", some 30⟩, ⟨"7B", "15M", some 31⟩, ⟨"8", "6", some 5⟩, ⟨"8", "7", some 6⟩, ⟨"8", "14", some 15⟩, ⟨"8", "14A", some 16⟩, ⟨"10", "6", some 5⟩, ⟨"11", "6", some 5⟩, ⟨"14", "4", some 3⟩, ⟨"14", "5", some 4⟩, ⟨"14A", "4", some 3⟩, ⟨"14A", "5", some 4⟩, ⟨"15", "4", some 3⟩, ⟨"15C", "15B", some 20⟩, ⟨"15C", "14", some 15⟩, ⟨"15C", "14A", some 16⟩, ⟨"15D", "15F", some 24⟩, ⟨"15E", "4", some 3⟩, ⟨"15H", "15AY", some 69⟩, ⟨"15H", "15J", some 28⟩, ⟨"15I", "15AY", some 69⟩, ⟨"15J", "15H", some 26⟩, ⟨"15J", "15AY", some 69⟩, ⟨"15J", "15X", some 42⟩, ⟨"15K", "6", some 5⟩, ⟨"15K", "8", some 9⟩, ⟨"15K", "15L", some 30⟩, ⟨"15K", "14A", some 16⟩, ⟨"15K", "15X", some 42⟩, ⟨"15K", "15AE", some 49⟩, ⟨"15K", "15Z", some 44⟩, ⟨"15K", "15AA", some 45⟩, ⟨"15L", "15AE", some 49⟩, ⟨"15L", "15Z", some 44⟩, ⟨"15L", "15H", some 26⟩, ⟨"15L", "15X", some 42⟩, ⟨"15L", "15M", some 31⟩, ⟨"15L", "15U", some 39⟩, ⟨"15M", "15L", some 30⟩, ⟨"15M", "15X", some 42⟩, ⟨"15M", "15AE", some 49⟩, ⟨"15M", "15Z", some 44⟩, ⟨"15M", "15N", some 32⟩, ⟨"15N", "15M", some 31⟩, ⟨"15O", "15X", some 42⟩, ⟨"15P", "15Q", some 35⟩, ⟨"15P", "15X", some 42⟩, ⟨"15P", "15AF", some 50⟩, ⟨"15P", "15M", some 31⟩, ⟨"15P", "15K", some 29⟩, ⟨"15P", "15R", some 36⟩, ⟨"15Q", "15G", some 25⟩, ⟨"15Q", "15P", some 34⟩, ⟨"15Q", "15M", some 31⟩, ⟨"15Q", "15X", some 42⟩, ⟨"15R", "15M", some 31⟩, ⟨"15S", "15R", some 36⟩, ⟨"15U", "15M", some 31⟩, ⟨"15U", "15L", some 30⟩, ⟨"15U", "15X", some 42⟩, ⟨"15U", "15W", some 41⟩, ⟨"15V", "15U", some 39⟩, ⟨"15V", "15W", some 41⟩, ⟨"15W", "15M", some 31⟩, ⟨"15W", "15V", some 40⟩, ⟨"15W", "15X", some 42⟩, ⟨"15X", "15AE", some 49⟩, ⟨"15X", "15L", some 30⟩, ⟨"15X", "15AY", some 69⟩, ⟨"15X", "15M", some 31⟩, ⟨"15X", "15Z", some 44⟩, ⟨"15X", "15H", some 26⟩, ⟨"15X", "15AA", some 45⟩, ⟨"15X", "15AD", some 48⟩, ⟨"15X", "15AF", some 50⟩, ⟨"15X", "15Y", some 43⟩, ⟨"15Y", "15X", some 42⟩, ⟨"15Y", "15AY", some 69⟩, ⟨"15Y", "15AZ", some 70⟩, ⟨"15Z", "15X", some 42⟩, ⟨"15Z", "15AY", some 69⟩, ⟨"15AA", "15X", some 42⟩, ⟨"15AA", "15AE", some 49⟩, ⟨"15AA", "15Z", some 44⟩, ⟨"15AA", "15H", some 26⟩, ⟨"15AA", "15AY", some 69⟩, ⟨"15AB", "15AA", some 45⟩, ⟨"15AB", "15AY", some 69⟩, ⟨"15AB", "15X", some 42⟩, ⟨"15AC", "15AE", some 49⟩, ⟨"15AC", "15H", some 26⟩, ⟨"15AC", "15AA", some 45⟩, ⟨"15AD", "15AE", some 49⟩, ⟨"15AD", "15M", some 31⟩, ⟨"15AD", "15X", some 42⟩, ⟨"15AD", "15L", some 30⟩, ⟨"15AD", "15Z", some 44⟩, ⟨"15AD", "15H", some 26⟩, ⟨"15AD", "15AY", some 69⟩, ⟨"15AD", "15AZ", some 70⟩, ⟨"15AE", "15AA", some 45⟩, ⟨"15AE", "15M", some 31⟩, ⟨"15AF", "15X", some 42⟩, ⟨"15AG", "15V", some 40⟩, ⟨"15AG", "15AF", some 50⟩, ⟨"15AH", "8", some 9⟩, ⟨"15AH", "15AM", some 57⟩, ⟨"15AI", "15AK", some 55⟩, ⟨"15AI", "15AJ", some 54⟩, ⟨"15AJ", "15AI", some 53⟩, ⟨"15AJ", "15X", some 42⟩, ⟨"15AJ", "15AK", some 55⟩, ⟨"15AK", "15X", some 42⟩, ⟨"15AK", "15AI", some 53⟩, ⟨"15AK", "15AJ", some 54⟩, ⟨"15AK", "15AN", some 58⟩, ⟨"15AL", "15AM", some 57⟩, ⟨"15AM", "15AI", some 53⟩, ⟨"15AM", "15AK", some 55⟩, ⟨"15AM", "15AY", some 69⟩, ⟨"15AM", "15AZ", some 70⟩, ⟨"15AM", "15AJ", some 54⟩, ⟨"15AO", "15AI", some 53⟩, ⟨"15AP", "15AI", some 53⟩, ⟨"15AR", "15X", some 42⟩, ⟨"15AR", "15AT", some 64⟩, ⟨"15AS", "15X", some 42⟩, ⟨"15AS", "15AT", some 64⟩, ⟨"15AS", "15AZ", some 70⟩, ⟨"15AT", "15AS", some 63⟩, ⟨"15AT", "15AQ", some 61⟩, ⟨"15AT", "15AR", some 62⟩, ⟨"15AU", "15AR", some 62⟩, ⟨"15AU", "15AS", some 63⟩, ⟨"15AV", "15AX", some 68⟩, ⟨"15AV", "15AY", some 69⟩, ⟨"15AV", "15X", some 42⟩, ⟨"15AV", "15AL", some 56⟩, ⟨"15AX", "15L", some 30⟩, ⟨"15AY", "15X", some 42⟩, ⟨"15AY", "15Y", some 43⟩, ⟨"15AY", "15AAA", some 71⟩, ⟨"15AY", "15AZ", some 70⟩, ⟨"15AY", "15AY", some 69⟩, ⟨"15AZ", "15AY", some 69⟩, ⟨"15AZ", "15X", some 42⟩, ⟨"15AZ", "15Z", some 44⟩, ⟨"15AZ", "15AAB", some 72⟩, ⟨"15AAA", "15M", some 31⟩, ⟨"15AAA", "15X", some 42⟩, ⟨"15AAA", "15AY", some 69⟩, ⟨"15AAB", "15X", some 42⟩, ⟨"15AAB", "15AY", some 69⟩, ⟨"15AAB", "15AZ", some 70⟩, ⟨"15AAB", "15AS", some 63⟩, ⟨"15AAB", "15AAA", some 71⟩, ⟨"15AAD", "15AY", some 69⟩, ⟨"15AAD", "15AZ", some 70⟩, ⟨"18", "16", some 76⟩, ⟨"18", "18A", some 79⟩, ⟨"18", "20", some 82⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"18", "19", some 81⟩, ⟨"18A", "18", some 78⟩, ⟨"18A", "19", some 81⟩, ⟨"18A", "20", some 82⟩, ⟨"18A", "18B", some 80⟩, ⟨"18B", "18", some 78⟩, ⟨"19", "18", some 78⟩, ⟨"19", "18A", some 79⟩, ⟨"19", "21", some 83⟩, ⟨"19", "20", some 82⟩, ⟨"19", "22", some 84⟩, ⟨"21", "19", some 81⟩, ⟨"21", "20", some 82⟩, ⟨"22", "19", some 81⟩, ⟨"22", "21", some 83⟩, ⟨"22", "18", some 78⟩, ⟨"22", "20", some 82⟩, ⟨"22", "28A", some 91⟩, ⟨"22", "28B", some 92⟩, ⟨"24", "22", some 84⟩, ⟨"24", "28D", some 94⟩, ⟨"24", "28G", some 97⟩, ⟨"26", "20", some 82⟩, ⟨"26", "21", some 83⟩, ⟨"27", "18", some 78⟩, ⟨"28", "18", some 78⟩, ⟨"28", "28B", some 92⟩, ⟨"28A", "28F", some 96⟩, ⟨"28A", "28E", some 95⟩, ⟨"28A", "28D", some 94⟩, ⟨"28A", "28G", some 97⟩, ⟨"28A", "21", some 83⟩, ⟨"28A", "22", some 84⟩, ⟨"28A", "19", some 81⟩, ⟨"28A", "20", some 82⟩, ⟨"28A", "28B", some 92⟩, ⟨"28B", "18", some 78⟩, ⟨"28B", "21", some 83⟩, ⟨"28B", "22", some 84⟩, ⟨"28B", "19", some 81⟩, ⟨"28B", "20", some 82⟩, ⟨"28B", "28L", some 102⟩, ⟨"28B", "28D", some 94⟩, ⟨"28C", "28D", some 94⟩, ⟨"28C", "28G", some 97⟩, ⟨"28D", "28E", some 95⟩, ⟨"28D", "28L", some 102⟩, ⟨"28D", "21", some 83⟩, ⟨"28D", "22", some 84⟩, ⟨"28D", "28M", some 103⟩, ⟨"28D", "28B", some 92⟩, ⟨"28E", "28D", some 94⟩, ⟨"28E", "28F", some 96⟩, ⟨"28E", "28G", some 97⟩, ⟨"28E", "28L", some 102⟩, ⟨"28E", "21", some 83⟩, ⟨"28E", "22", some 84⟩, ⟨"28E", "28M", some 103⟩, ⟨"28F", "28E", some 95⟩, ⟨"28G", "28E", some 95⟩, ⟨"28G", "28L", some 102⟩, ⟨"28G", "28D", some 94⟩, ⟨"28G", "21", some 83⟩, ⟨"28G", "22", some 84⟩, ⟨"28G", "28F", some 96⟩, ⟨"28G", "28M", some 103⟩, ⟨"28H", "28E", some 95⟩, ⟨"28H", "28G", some 97⟩, ⟨"28I", "28D", some 94⟩, ⟨"28J", "28D", some 94⟩, ⟨"28L", "28A", some 91⟩, ⟨"28L", "28E", some 95⟩, ⟨"28L", "28D", some 94⟩, ⟨"28L", "28G", some 97⟩, ⟨"28L", "28H", some 98⟩, ⟨"28N", "28F", some 96⟩, ⟨"47A", "4", some 3⟩, ⟨"47A", "5", some 4⟩, ⟨"47B", "4", some 3⟩, ⟨"47B", "6", some 5⟩, ⟨"47B", "14", some 15⟩, ⟨"47D", "4", some 3⟩, ⟨"47D", "5", some 4⟩, ⟨"47E", "4", some 3⟩, ⟨"47F", "6", some 5⟩, ⟨"50", "6", some 5⟩, ⟨"52", "2", some 1⟩, ⟨"52", "18", some 78⟩, ⟨"52", "27", some 89⟩, ⟨"55A", "14A", some 16⟩, ⟨"55A", "15H", some 26⟩, ⟨"55A", "15M", some 31⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"3", "29", some 106⟩, ⟨"15Q", "35", some 112⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"55A", "11A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2002_14_rev

namespace act_2003_31_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", false⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩]
def doc : CompactAct := ⟨"act_2003_31_rev", 2003, 31, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "25", some 24⟩, ⟨"9", "15", some 14⟩, ⟨"19", "9", some 8⟩, ⟨"21", "10", some 9⟩, ⟨"23", "15", some 14⟩, ⟨"23", "21", some 20⟩, ⟨"23", "5", some 4⟩, ⟨"23", "11", some 10⟩, ⟨"24", "9", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"9", "22", some 21⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"9", "34A", none⟩, ⟨"21", "1094", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2003_31_rev

namespace act_2004_31_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"17A", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"32A", false⟩, ⟨"32B", false⟩, ⟨"32C", false⟩, ⟨"32D", false⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"34A", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"40A", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩]
def doc : CompactAct := ⟨"act_2004_31_rev", 2004, 31, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "11", some 10⟩, ⟨"2", "15", some 14⟩, ⟨"2", "10", some 9⟩, ⟨"3", "1", some 0⟩, ⟨"4", "8", some 7⟩, ⟨"4", "17", some 16⟩, ⟨"16", "15", some 14⟩, ⟨"26", "14", some 13⟩, ⟨"29", "13", some 12⟩, ⟨"36", "35", some 40⟩, ⟨"37", "35", some 40⟩, ⟨"38", "34", some 38⟩, ⟨"38", "34A", some 39⟩, ⟨"39", "33", some 37⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_31_rev

namespace act_2004_32_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"28", true⟩]
def doc : CompactAct := ⟨"act_2004_32_rev", 2004, 32, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "25", some 24⟩, ⟨"4", "15", some 14⟩, ⟨"4", "5", some 4⟩, ⟨"4", "13", some 12⟩, ⟨"5", "9", some 8⟩, ⟨"7", "9", some 8⟩, ⟨"8", "7", some 6⟩, ⟨"9", "22", some 21⟩, ⟨"9", "27", some 26⟩, ⟨"10", "6", some 5⟩, ⟨"13", "28", some 28⟩, ⟨"13", "22", some 21⟩, ⟨"17", "5", some 4⟩, ⟨"17", "9", some 8⟩, ⟨"19", "12", some 11⟩, ⟨"27", "15", some 14⟩, ⟨"27A", "15", some 14⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"13", "29", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2004_32_rev

namespace act_2005_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4B", true⟩, ⟨"4C", true⟩, ⟨"4D", true⟩, ⟨"4E", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", false⟩, ⟨"62", false⟩, ⟨"63", false⟩, ⟨"64", false⟩, ⟨"65", false⟩, ⟨"66", false⟩, ⟨"67", false⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩]
def doc : CompactAct := ⟨"act_2005_2_rev", 2005, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "32", some 37⟩, ⟨"3", "6", some 11⟩, ⟨"4", "4E", some 9⟩, ⟨"4", "4C", some 7⟩, ⟨"4", "4A", some 5⟩, ⟨"4", "4B", some 6⟩, ⟨"4", "4D", some 8⟩, ⟨"4", "6", some 11⟩, ⟨"4D", "6", some 11⟩, ⟨"4E", "4D", some 8⟩, ⟨"6", "43", some 48⟩, ⟨"7", "6", some 11⟩, ⟨"7", "4", some 4⟩, ⟨"9", "43", some 48⟩, ⟨"10", "43", some 48⟩, ⟨"11", "43", some 48⟩, ⟨"12", "16", some 21⟩, ⟨"12", "14", some 19⟩, ⟨"12", "15", some 20⟩, ⟨"13", "4", some 4⟩, ⟨"13", "6", some 11⟩, ⟨"13", "43", some 48⟩, ⟨"14", "6", some 11⟩, ⟨"15", "6", some 11⟩, ⟨"15", "18", some 23⟩, ⟨"16", "6", some 11⟩, ⟨"18", "14", some 19⟩, ⟨"18", "15", some 20⟩, ⟨"18", "6", some 11⟩, ⟨"19", "6", some 11⟩, ⟨"43", "6", some 11⟩, ⟨"43", "13", some 18⟩, ⟨"43", "9", some 14⟩, ⟨"43", "8", some 13⟩, ⟨"43", "10", some 15⟩, ⟨"43", "11", some 16⟩, ⟨"43", "12", some 17⟩, ⟨"44", "6", some 11⟩, ⟨"44", "43", some 48⟩, ⟨"68", "83", some 88⟩, ⟨"68", "13", some 18⟩, ⟨"68", "14", some 19⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_2_rev

namespace act_2005_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", false⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩]
def doc : CompactAct := ⟨"act_2005_11_rev", 2005, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "52", some 51⟩, ⟨"1", "58", some 57⟩, ⟨"1", "54", some 53⟩, ⟨"1", "56", some 55⟩, ⟨"1", "57", some 56⟩, ⟨"5", "17", some 16⟩, ⟨"5", "15", some 14⟩, ⟨"5", "16", some 15⟩, ⟨"7", "6", some 5⟩, ⟨"8", "6", some 5⟩, ⟨"8", "10", some 9⟩, ⟨"9", "6", some 5⟩, ⟨"13", "23", some 22⟩, ⟨"14", "24", some 23⟩, ⟨"15", "23", some 22⟩, ⟨"15", "24", some 23⟩, ⟨"16", "6", some 5⟩, ⟨"18", "6", some 5⟩, ⟨"24", "23", some 22⟩, ⟨"26", "23", some 22⟩, ⟨"33", "30", some 29⟩, ⟨"36", "35", some 34⟩, ⟨"41", "30", some 29⟩, ⟨"46", "39", some 38⟩, ⟨"46", "35", some 34⟩, ⟨"46", "20", some 19⟩, ⟨"46", "47", some 46⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_11_rev

namespace act_2007_7_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"31A", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"37A", true⟩, ⟨"37B", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"43A", true⟩, ⟨"44", true⟩, ⟨"44A", true⟩, ⟨"44B", false⟩, ⟨"44C", true⟩, ⟨"44D", true⟩, ⟨"44DA", true⟩, ⟨"44E", true⟩, ⟨"44F", true⟩, ⟨"44G", true⟩, ⟨"44GA", true⟩, ⟨"44H", true⟩, ⟨"44I", true⟩, ⟨"44J", true⟩, ⟨"44K", true⟩, ⟨"44L", true⟩, ⟨"44M", true⟩, ⟨"44N", true⟩, ⟨"44O", true⟩, ⟨"44P", true⟩, ⟨"44Q", true⟩, ⟨"44R", true⟩, ⟨"44S", true⟩, ⟨"44T", true⟩, ⟨"44U", true⟩, ⟨"44V", true⟩, ⟨"44W", true⟩, ⟨"44X", false⟩, ⟨"44Y", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"59A", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩]
def doc : CompactAct := ⟨"act_2007_7_rev", 2007, 7, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"2", "46", some 76⟩, ⟨"2", "44A", some 48⟩, ⟨"2", "37B", some 39⟩, ⟨"2", "16", some 15⟩, ⟨"2", "68", some 99⟩, ⟨"2", "69", some 100⟩, ⟨"2", "59", some 89⟩, ⟨"2", "5", some 4⟩, ⟨"6", "4", some 3⟩, ⟨"7", "6", some 5⟩, ⟨"8", "37A", some 38⟩, ⟨"14", "23", some 22⟩, ⟨"16", "14", some 13⟩, ⟨"16", "23", some 22⟩, ⟨"19", "14", some 13⟩, ⟨"21", "23", some 22⟩, ⟨"26", "27", some 26⟩, ⟨"30", "15", some 14⟩, ⟨"32", "35", some 35⟩, ⟨"34", "32", some 32⟩, ⟨"35", "32", some 32⟩, ⟨"36", "37B", some 39⟩, ⟨"36", "26", some 25⟩, ⟨"36", "8", some 7⟩, ⟨"36", "31A", some 31⟩, ⟨"36", "41", some 43⟩, ⟨"36", "37", some 37⟩, ⟨"37", "44", some 47⟩, ⟨"37A", "29", some 28⟩, ⟨"37A", "30", some 29⟩, ⟨"37B", "37A", some 38⟩, ⟨"38", "62", some 93⟩, ⟨"40", "37", some 37⟩, ⟨"41", "37", some 37⟩, ⟨"41", "40", some 42⟩, ⟨"41", "38", some 40⟩, ⟨"42", "44", some 47⟩, ⟨"43A", "59", some 89⟩, ⟨"44", "38", some 40⟩, ⟨"44A", "44C", some 50⟩, ⟨"44A", "44V", some 71⟩, ⟨"44A", "44G", some 55⟩, ⟨"44A", "36", some 36⟩, ⟨"44A", "44N", some 63⟩, ⟨"44A", "44Q", some 66⟩, ⟨"44A", "44E", some 53⟩, ⟨"44C", "38", some 40⟩, ⟨"44C", "44D", some 51⟩, ⟨"44E", "45", some 75⟩, ⟨"44F", "44E", some 53⟩, ⟨"44G", "44J", some 59⟩, ⟨"44I", "44C", some 50⟩, ⟨"44I", "44J", some 59⟩, ⟨"44J", "44I", some 58⟩, ⟨"44J", "44V", some 71⟩, ⟨"44K", "44M", some 62⟩, ⟨"44K", "44G", some 55⟩, ⟨"44K", "44I", some 58⟩, ⟨"44L", "44G", some 55⟩, ⟨"44L", "44K", some 60⟩, ⟨"44N", "44T", some 69⟩, ⟨"44O", "44U", some 70⟩, ⟨"44P", "44N", some 63⟩, ⟨"44Q", "44N", some 63⟩, ⟨"44Q", "44P", some 65⟩, ⟨"44Q", "44T", some 69⟩, ⟨"44R", "44Q", some 66⟩, ⟨"44R", "44T", some 69⟩, ⟨"44T", "44V", some 71⟩, ⟨"44V", "44J", some 59⟩, ⟨"44Y", "35", some 35⟩, ⟨"44Y", "44C", some 50⟩, ⟨"44Y", "44I", some 58⟩, ⟨"46", "47", some 77⟩, ⟨"46", "48", some 78⟩, ⟨"47", "46", some 76⟩, ⟨"47", "48", some 78⟩, ⟨"48", "47", some 77⟩, ⟨"49", "47", some 77⟩, ⟨"49", "48", some 78⟩, ⟨"50", "47", some 77⟩, ⟨"50", "62", some 93⟩, ⟨"59", "61", some 92⟩, ⟨"60", "1", some 0⟩, ⟨"61", "59", some 89⟩, ⟨"62", "38", some 40⟩, ⟨"63", "37", some 37⟩, ⟨"63", "38", some 40⟩, ⟨"63", "44N", some 63⟩, ⟨"64", "44E", some 53⟩, ⟨"64", "44U", some 70⟩, ⟨"64", "59", some 89⟩, ⟨"68", "32", some 32⟩, ⟨"68", "35", some 35⟩, ⟨"70", "44U", some 70⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"44G", "44X", some 73⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"44E", "1095", none⟩, ⟨"44E", "127", none⟩, ⟨"58", "58A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2007_7_rev

namespace act_2011_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", false⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"65A", true⟩, ⟨"66", true⟩, ⟨"66A", true⟩, ⟨"66B", true⟩, ⟨"66C", true⟩, ⟨"66D", true⟩, ⟨"66E", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩]
def doc : CompactAct := ⟨"act_2011_21_rev", 2011, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"6", "37", some 36⟩, ⟨"6", "32", some 31⟩, ⟨"6", "36", some 35⟩, ⟨"6", "16", some 15⟩, ⟨"6", "17", some 16⟩, ⟨"7", "16", some 15⟩, ⟨"7", "20", some 19⟩, ⟨"7", "32", some 31⟩, ⟨"17", "19", some 18⟩, ⟨"17", "18", some 17⟩, ⟨"18", "17", some 16⟩, ⟨"18", "19", some 18⟩, ⟨"18", "23", some 22⟩, ⟨"19", "17", some 16⟩, ⟨"19", "18", some 17⟩, ⟨"20", "17", some 16⟩, ⟨"20", "18", some 17⟩, ⟨"21", "22", some 21⟩, ⟨"22", "24", some 23⟩, ⟨"23", "17", some 16⟩, ⟨"23", "24", some 23⟩, ⟨"24", "22", some 21⟩, ⟨"25", "22", some 21⟩, ⟨"28", "22", some 21⟩, ⟨"31", "36", some 35⟩, ⟨"35", "17", some 16⟩, ⟨"36", "35", some 34⟩, ⟨"37", "16", some 15⟩, ⟨"37", "38", some 37⟩, ⟨"38", "37", some 36⟩, ⟨"38", "39", some 38⟩, ⟨"38", "4", some 3⟩, ⟨"39", "43", some 42⟩, ⟨"39", "36", some 35⟩, ⟨"39", "41", some 40⟩, ⟨"41", "39", some 38⟩, ⟨"47", "55", some 54⟩, ⟨"52", "17", some 16⟩, ⟨"52", "16", some 15⟩, ⟨"52", "44", some 43⟩, ⟨"53", "47", some 46⟩, ⟨"53", "54", some 53⟩, ⟨"54", "53", some 52⟩, ⟨"54", "9", some 8⟩, ⟨"54", "10", some 9⟩, ⟨"61", "4", some 3⟩, ⟨"65A", "66", some 66⟩, ⟨"65A", "66B", some 68⟩, ⟨"65A", "6", some 5⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"52", "30", some 29⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"61", "74", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2011_21_rev

namespace act_2011_25_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩]
def doc : CompactAct := ⟨"act_2011_25_rev", 2011, 25, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2011_25_rev

namespace act_2012_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩]
def doc : CompactAct := ⟨"act_2012_24_rev", 2012, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "10", some 9⟩, ⟨"4", "2", some 1⟩, ⟨"4", "1", some 0⟩, ⟨"4", "5", some 4⟩, ⟨"4", "6", some 5⟩, ⟨"5", "4", some 3⟩, ⟨"5", "6", some 5⟩, ⟨"6", "5", some 4⟩, ⟨"6", "4", some 3⟩, ⟨"7", "2", some 1⟩, ⟨"10", "12", some 11⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2012_24_rev

namespace act_2014_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩]
def doc : CompactAct := ⟨"act_2014_15_rev", 2014, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "20", some 19⟩, ⟨"2", "3", some 2⟩, ⟨"2", "12", some 11⟩, ⟨"2", "13", some 12⟩, ⟨"2", "5", some 4⟩, ⟨"2", "14", some 13⟩, ⟨"2", "6", some 5⟩, ⟨"3", "2", some 1⟩, ⟨"3", "10", some 9⟩, ⟨"3", "11", some 10⟩, ⟨"6", "5", some 4⟩, ⟨"10", "3", some 2⟩, ⟨"10", "12", some 11⟩, ⟨"11", "7", some 6⟩, ⟨"11", "3", some 2⟩, ⟨"12", "2", some 1⟩, ⟨"12", "11", some 10⟩, ⟨"13", "2", some 1⟩, ⟨"14", "2", some 1⟩, ⟨"15", "2", some 1⟩, ⟨"17", "2", some 1⟩, ⟨"26", "12", some 11⟩, ⟨"26", "38", some 37⟩, ⟨"26", "35", some 34⟩, ⟨"26", "9", some 8⟩, ⟨"26", "36", some 35⟩, ⟨"26", "37", some 36⟩, ⟨"26", "39", some 38⟩, ⟨"30", "8", some 7⟩, ⟨"31", "2", some 1⟩, ⟨"32", "26", some 25⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"26", "66", none⟩, ⟨"26", "52", none⟩, ⟨"26", "57", none⟩, ⟨"26", "55", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2014_15_rev

namespace act_2015_4_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩]
def doc : CompactAct := ⟨"act_2015_4_rev", 2015, 4, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"3", "1", some 0⟩, ⟨"6", "7", some 6⟩, ⟨"6", "8", some 7⟩, ⟨"6", "9", some 8⟩, ⟨"6", "10", some 9⟩, ⟨"6", "11", some 10⟩, ⟨"6", "14", some 13⟩, ⟨"14", "9", some 8⟩, ⟨"14", "10", some 9⟩, ⟨"15", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_4_rev

namespace act_2015_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"41A", false⟩, ⟨"42", true⟩, ⟨"42A", false⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", false⟩, ⟨"102", false⟩, ⟨"103", false⟩, ⟨"104", false⟩, ⟨"105", false⟩, ⟨"106", false⟩, ⟨"107", false⟩, ⟨"108", false⟩, ⟨"109", false⟩, ⟨"110", false⟩, ⟨"111", false⟩, ⟨"112", false⟩, ⟨"113", false⟩, ⟨"114", false⟩, ⟨"115", false⟩, ⟨"116", false⟩, ⟨"117", false⟩, ⟨"118", false⟩, ⟨"119", false⟩, ⟨"120", false⟩, ⟨"121", false⟩, ⟨"122", false⟩, ⟨"123", false⟩, ⟨"124", false⟩, ⟨"125", false⟩, ⟨"126", false⟩, ⟨"127", false⟩, ⟨"128", false⟩, ⟨"129", false⟩, ⟨"130", false⟩, ⟨"131", false⟩, ⟨"132", false⟩, ⟨"133", false⟩, ⟨"134", false⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", false⟩, ⟨"178", true⟩]
def sc_1 : Array CompactSec := #[⟨"179", true⟩, ⟨"180", true⟩]
def doc : CompactAct := ⟨"act_2015_9_rev", 2015, 9, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"1", "175", some 176⟩, ⟨"4", "6", some 5⟩, ⟨"4", "26", some 25⟩, ⟨"4", "14", some 13⟩, ⟨"4", "21", some 20⟩, ⟨"4", "16", some 15⟩, ⟨"4", "5", some 4⟩, ⟨"4", "41", some 40⟩, ⟨"4", "33", some 32⟩, ⟨"5", "9", some 8⟩, ⟨"5", "11", some 10⟩, ⟨"6", "7", some 6⟩, ⟨"6", "35", some 34⟩, ⟨"6", "25", some 24⟩, ⟨"7", "6", some 5⟩, ⟨"7", "34", some 33⟩, ⟨"7", "35", some 34⟩, ⟨"7", "36", some 35⟩, ⟨"7", "38", some 37⟩, ⟨"7", "8", some 7⟩, ⟨"9", "13", some 12⟩, ⟨"9", "27", some 26⟩, ⟨"9", "35", some 34⟩, ⟨"11", "5", some 4⟩, ⟨"11", "9", some 8⟩, ⟨"11", "13", some 12⟩, ⟨"11", "27", some 26⟩, ⟨"11", "35", some 34⟩, ⟨"13", "9", some 8⟩, ⟨"13", "11", some 10⟩, ⟨"13", "35", some 34⟩, ⟨"13", "27", some 26⟩, ⟨"13", "10", some 9⟩, ⟨"14", "15", some 14⟩, ⟨"14", "35", some 34⟩, ⟨"14", "25", some 24⟩, ⟨"15", "14", some 13⟩, ⟨"15", "34", some 33⟩, ⟨"15", "35", some 34⟩, ⟨"15", "36", some 35⟩, ⟨"15", "38", some 37⟩, ⟨"15", "18", some 17⟩, ⟨"16", "25", some 24⟩, ⟨"16", "17", some 16⟩, ⟨"16", "35", some 34⟩, ⟨"17", "16", some 15⟩, ⟨"17", "18", some 17⟩, ⟨"17", "34", some 33⟩, ⟨"17", "35", some 34⟩, ⟨"17", "36", some 35⟩, ⟨"17", "38", some 37⟩, ⟨"19", "6", some 5⟩, ⟨"19", "14", some 13⟩, ⟨"20", "21", some 20⟩, ⟨"21", "20", some 19⟩, ⟨"22", "20", some 19⟩, ⟨"22", "21", some 20⟩, ⟨"23", "21", some 20⟩, ⟨"23", "5", some 4⟩, ⟨"23", "20", some 19⟩, ⟨"25", "9", some 8⟩, ⟨"25", "11", some 10⟩, ⟨"25", "5", some 4⟩, ⟨"26", "24", some 23⟩, ⟨"26", "6", some 5⟩, ⟨"26", "14", some 13⟩, ⟨"26", "16", some 15⟩, ⟨"26", "8", some 7⟩, ⟨"26", "18", some 17⟩, ⟨"26", "9", some 8⟩, ⟨"26", "11", some 10⟩, ⟨"27", "26", some 25⟩, ⟨"27", "9", some 8⟩, ⟨"27", "11", some 10⟩, ⟨"28", "6", some 5⟩, ⟨"28", "8", some 7⟩, ⟨"28", "9", some 8⟩, ⟨"28", "10", some 9⟩, ⟨"28", "33", some 32⟩, ⟨"29", "28", some 27⟩, ⟨"30", "28", some 27⟩, ⟨"32", "28", some 27⟩, ⟨"33", "28", some 27⟩, ⟨"38", "36", some 35⟩, ⟨"38", "35", some 34⟩, ⟨"39", "33", some 32⟩, ⟨"40", "21", some 20⟩, ⟨"40", "32", some 31⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_9_rev

namespace act_2018_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩]
def doc : CompactAct := ⟨"act_2018_9_rev", 2018, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"2", "20", some 19⟩, ⟨"12", "5", some 4⟩, ⟨"12", "9", some 8⟩, ⟨"13", "12", some 11⟩, ⟨"14", "5", some 4⟩, ⟨"15", "5", some 4⟩, ⟨"16", "5", some 4⟩, ⟨"17", "6", some 5⟩, ⟨"17", "18", some 17⟩, ⟨"17", "5", some 4⟩, ⟨"20", "5", some 4⟩, ⟨"20", "21", some 20⟩, ⟨"21", "5", some 4⟩, ⟨"22", "20", some 19⟩, ⟨"22", "21", some 20⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"22", "38", none⟩, ⟨"22", "39", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2018_9_rev

namespace act_2023_25_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩]
def doc : CompactAct := ⟨"act_2023_25_rev", 2023, 25, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2023_25_rev

namespace act_2023_35_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"28A", false⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩]
def doc : CompactAct := ⟨"act_2023_35_rev", 2023, 35, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "11", some 10⟩, ⟨"2", "13", some 12⟩, ⟨"2", "23", some 22⟩, ⟨"9", "37", some 37⟩, ⟨"9", "45", some 45⟩, ⟨"11", "39", some 39⟩, ⟨"11", "18", some 17⟩, ⟨"12", "11", some 10⟩, ⟨"12", "39", some 39⟩, ⟨"12", "13", some 12⟩, ⟨"12", "16", some 15⟩, ⟨"13", "12", some 11⟩, ⟨"13", "15", some 14⟩, ⟨"13", "16", some 15⟩, ⟨"13", "14", some 13⟩, ⟨"14", "13", some 12⟩, ⟨"14", "39", some 39⟩, ⟨"15", "11", some 10⟩, ⟨"15", "39", some 39⟩, ⟨"15", "13", some 12⟩, ⟨"15", "16", some 15⟩, ⟨"15", "14", some 13⟩, ⟨"18", "12", some 11⟩, ⟨"18", "15", some 14⟩, ⟨"18", "17", some 16⟩, ⟨"21", "19", some 18⟩, ⟨"23", "13", some 12⟩, ⟨"23", "14", some 13⟩, ⟨"23", "15", some 14⟩, ⟨"23", "39", some 39⟩, ⟨"23", "19", some 18⟩, ⟨"23", "21", some 20⟩, ⟨"24", "11", some 10⟩, ⟨"25", "11", some 10⟩, ⟨"32", "39", some 39⟩, ⟨"32", "14", some 13⟩, ⟨"32", "19", some 18⟩, ⟨"33", "28", some 27⟩, ⟨"35", "11", some 10⟩, ⟨"35", "22", some 21⟩, ⟨"39", "11", some 10⟩, ⟨"39", "27", some 26⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"9", "5A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2023_35_rev

namespace act_2024_35_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩]
def sc_1 : Array CompactSec := #[⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", true⟩, ⟨"211", true⟩, ⟨"212", true⟩, ⟨"213", true⟩, ⟨"214", true⟩, ⟨"215", true⟩, ⟨"216", true⟩, ⟨"217", true⟩, ⟨"218", true⟩, ⟨"219", true⟩, ⟨"220", true⟩, ⟨"221", true⟩, ⟨"222", true⟩, ⟨"223", true⟩, ⟨"224", true⟩, ⟨"225", true⟩, ⟨"226", true⟩, ⟨"227", true⟩, ⟨"228", true⟩, ⟨"229", true⟩, ⟨"230", true⟩, ⟨"231", true⟩, ⟨"232", true⟩, ⟨"233", true⟩, ⟨"234", true⟩, ⟨"235", true⟩, ⟨"236", true⟩, ⟨"237", true⟩, ⟨"238", true⟩, ⟨"239", true⟩, ⟨"240", true⟩, ⟨"241", true⟩, ⟨"242", true⟩, ⟨"243", true⟩, ⟨"244", true⟩, ⟨"245", true⟩, ⟨"246", true⟩, ⟨"247", true⟩, ⟨"248", true⟩, ⟨"249", true⟩, ⟨"250", true⟩, ⟨"251", true⟩, ⟨"252", true⟩, ⟨"253", true⟩, ⟨"254", true⟩, ⟨"255", true⟩, ⟨"256", true⟩, ⟨"257", true⟩, ⟨"258", true⟩, ⟨"259", true⟩, ⟨"260", true⟩, ⟨"261", true⟩, ⟨"262", true⟩, ⟨"263", false⟩, ⟨"264", true⟩, ⟨"265", true⟩, ⟨"266", true⟩, ⟨"267", true⟩, ⟨"268", true⟩, ⟨"269", true⟩, ⟨"270", true⟩, ⟨"271", false⟩]
def doc : CompactAct := ⟨"act_2024_35_rev", 2024, 35, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"1", "227", some 226⟩, ⟨"1", "10", some 9⟩, ⟨"2", "199", some 198⟩, ⟨"2", "216", some 215⟩, ⟨"2", "62", some 61⟩, ⟨"2", "225", some 224⟩, ⟨"2", "224", some 223⟩, ⟨"2", "184", some 183⟩, ⟨"2", "13", some 12⟩, ⟨"2", "89", some 88⟩, ⟨"2", "88", some 87⟩, ⟨"2", "21", some 20⟩, ⟨"2", "20", some 19⟩, ⟨"2", "195", some 194⟩, ⟨"2", "85", some 84⟩, ⟨"2", "86", some 85⟩, ⟨"2", "87", some 86⟩, ⟨"2", "45", some 44⟩, ⟨"2", "193", some 192⟩, ⟨"2", "3", some 2⟩, ⟨"2", "4", some 3⟩, ⟨"2", "5", some 4⟩, ⟨"2", "90", some 89⟩, ⟨"2", "107", some 106⟩, ⟨"2", "135", some 134⟩, ⟨"2", "50", some 49⟩, ⟨"2", "117", some 116⟩, ⟨"2", "81", some 80⟩, ⟨"5", "2", some 1⟩, ⟨"6", "3", some 2⟩, ⟨"14", "16", some 15⟩, ⟨"15", "156", some 155⟩, ⟨"16", "14", some 13⟩, ⟨"17", "14", some 13⟩, ⟨"17", "16", some 15⟩, ⟨"19", "17", some 16⟩, ⟨"22", "15", some 14⟩, ⟨"25", "24", some 23⟩, ⟨"33", "32", some 31⟩, ⟨"37", "38", some 37⟩, ⟨"37", "216", some 215⟩, ⟨"37", "211", some 210⟩, ⟨"37", "18", some 17⟩, ⟨"37", "41", some 40⟩, ⟨"38", "116", some 115⟩, ⟨"39", "40", some 39⟩, ⟨"40", "39", some 38⟩, ⟨"40", "41", some 40⟩, ⟨"40", "220", some 219⟩, ⟨"41", "108", some 107⟩, ⟨"41", "118", some 117⟩, ⟨"41", "119", some 118⟩, ⟨"44", "45", some 44⟩, ⟨"45", "47", some 46⟩, ⟨"45", "167", some 166⟩, ⟨"46", "45", some 44⟩, ⟨"51", "55", some 54⟩, ⟨"53", "171", some 170⟩, ⟨"54", "109", some 108⟩, ⟨"55", "51", some 50⟩, ⟨"60", "26", some 25⟩, ⟨"61", "59", some 58⟩, ⟨"62", "18", some 17⟩, ⟨"64", "65", some 64⟩, ⟨"64", "105", some 104⟩, ⟨"65", "64", some 63⟩, ⟨"67", "68", some 67⟩, ⟨"68", "67", some 66⟩, ⟨"70", "72", some 71⟩, ⟨"70", "89", some 88⟩, ⟨"70", "125", some 124⟩, ⟨"72", "103", some 102⟩, ⟨"73", "109", some 108⟩, ⟨"82", "96", some 95⟩, ⟨"82", "104", some 103⟩, ⟨"85", "3", some 2⟩, ⟨"88", "86", some 85⟩, ⟨"88", "87", some 86⟩, ⟨"89", "124", some 123⟩, ⟨"90", "108", some 107⟩, ⟨"90", "205", some 204⟩, ⟨"90", "81", some 80⟩, ⟨"90", "198", some 197⟩, ⟨"92", "87", some 86⟩, ⟨"93", "87", some 86⟩, ⟨"94", "105", some 104⟩, ⟨"96", "113", some 112⟩, ⟨"96", "119", some 118⟩, ⟨"96", "97", some 96⟩, ⟨"96", "112", some 111⟩, ⟨"96", "98", some 97⟩, ⟨"96", "118", some 117⟩, ⟨"96", "102", some 101⟩, ⟨"97", "96", some 95⟩, ⟨"98", "96", some 95⟩, ⟨"99", "98", some 97⟩, ⟨"100", "96", some 95⟩, ⟨"100", "112", some 111⟩, ⟨"100", "99", some 98⟩, ⟨"100", "98", some 97⟩, ⟨"100", "104", some 103⟩, ⟨"100", "115", some 114⟩, ⟨"101", "96", some 95⟩, ⟨"101", "112", some 111⟩, ⟨"101", "99", some 98⟩, ⟨"101", "98", some 97⟩, ⟨"101", "104", some 103⟩, ⟨"101", "115", some 114⟩, ⟨"102", "96", some 95⟩, ⟨"103", "102", some 101⟩, ⟨"103", "96", some 95⟩, ⟨"103", "104", some 103⟩, ⟨"104", "96", some 95⟩, ⟨"104", "121", some 120⟩, ⟨"104", "102", some 101⟩, ⟨"104", "98", some 97⟩, ⟨"104", "95", some 94⟩, ⟨"104", "132", some 131⟩, ⟨"105", "106", some 105⟩, ⟨"105", "96", some 95⟩, ⟨"105", "104", some 103⟩, ⟨"105", "118", some 117⟩, ⟨"105", "120", some 119⟩, ⟨"109", "220", some 219⟩, ⟨"109", "112", some 111⟩, ⟨"112", "113", some 112⟩, ⟨"112", "38", some 37⟩, ⟨"113", "38", some 37⟩, ⟨"114", "112", some 111⟩, ⟨"114", "96", some 95⟩, ⟨"114", "99", some 98⟩, ⟨"114", "102", some 101⟩, ⟨"114", "103", some 102⟩, ⟨"114", "38", some 37⟩, ⟨"114", "100", some 99⟩, ⟨"114", "101", some 100⟩, ⟨"115", "112", some 111⟩, ⟨"115", "38", some 37⟩, ⟨"115", "104", some 103⟩, ⟨"115", "99", some 98⟩, ⟨"115", "100", some 99⟩, ⟨"115", "101", some 100⟩, ⟨"115", "114", some 113⟩, ⟨"115", "103", some 102⟩, ⟨"115", "108", some 107⟩, ⟨"115", "107", some 106⟩, ⟨"116", "114", some 113⟩, ⟨"116", "38", some 37⟩, ⟨"116", "99", some 98⟩, ⟨"117", "38", some 37⟩, ⟨"118", "119", some 118⟩, ⟨"118", "88", some 87⟩, ⟨"118", "38", some 37⟩, ⟨"119", "88", some 87⟩, ⟨"119", "118", some 117⟩, ⟨"119", "38", some 37⟩, ⟨"120", "118", some 117⟩, ⟨"120", "38", some 37⟩, ⟨"120", "96", some 95⟩, ⟨"120", "105", some 104⟩, ⟨"121", "118", some 117⟩, ⟨"121", "38", some 37⟩, ⟨"121", "104", some 103⟩, ⟨"121", "105", some 104⟩, ⟨"121", "120", some 119⟩, ⟨"121", "108", some 107⟩, ⟨"121", "107", some 106⟩, ⟨"122", "38", some 37⟩, ⟨"123", "18", some 17⟩, ⟨"124", "125", some 124⟩, ⟨"124", "127", some 126⟩, ⟨"124", "128", some 127⟩, ⟨"124", "123", some 122⟩, ⟨"124", "38", some 37⟩, ⟨"125", "124", some 123⟩, ⟨"125", "38", some 37⟩, ⟨"126", "89", some 88⟩, ⟨"126", "125", some 124⟩, ⟨"126", "38", some 37⟩, ⟨"127", "38", some 37⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"127", "126", some 125⟩, ⟨"127", "108", some 107⟩, ⟨"127", "107", some 106⟩, ⟨"127", "222", some 221⟩, ⟨"127", "125", some 124⟩, ⟨"128", "124", some 123⟩, ⟨"128", "38", some 37⟩, ⟨"130", "129", some 128⟩, ⟨"131", "133", some 132⟩, ⟨"131", "102", some 101⟩, ⟨"131", "41", some 40⟩, ⟨"132", "98", some 97⟩, ⟨"132", "116", some 115⟩, ⟨"133", "131", some 130⟩, ⟨"133", "103", some 102⟩, ⟨"134", "131", some 130⟩, ⟨"134", "135", some 134⟩, ⟨"134", "100", some 99⟩, ⟨"134", "101", some 100⟩, ⟨"134", "132", some 131⟩, ⟨"135", "136", some 135⟩, ⟨"135", "171", some 170⟩, ⟨"136", "135", some 134⟩, ⟨"138", "113", some 112⟩, ⟨"139", "131", some 130⟩, ⟨"140", "124", some 123⟩, ⟨"140", "41", some 40⟩, ⟨"141", "144", some 143⟩, ⟨"142", "120", some 119⟩, ⟨"144", "148", some 147⟩, ⟨"144", "149", some 148⟩, ⟨"153", "96", some 95⟩, ⟨"154", "159", some 158⟩, ⟨"160", "162", some 161⟩, ⟨"162", "163", some 162⟩, ⟨"166", "168", some 167⟩, ⟨"177", "114", some 113⟩, ⟨"178", "114", some 113⟩, ⟨"179", "180", some 179⟩, ⟨"180", "190", some 189⟩, ⟨"182", "196", some 195⟩, ⟨"185", "186", some 185⟩, ⟨"186", "185", some 184⟩, ⟨"189", "188", some 187⟩, ⟨"190", "191", some 190⟩, ⟨"191", "190", some 189⟩, ⟨"192", "190", some 189⟩, ⟨"192", "193", some 192⟩, ⟨"193", "192", some 191⟩, ⟨"193", "197", some 196⟩, ⟨"193", "194", some 193⟩, ⟨"194", "193", some 192⟩, ⟨"195", "190", some 189⟩, ⟨"196", "195", some 194⟩, ⟨"196", "197", some 196⟩, ⟨"197", "196", some 195⟩, ⟨"197", "191", some 190⟩, ⟨"198", "201", some 200⟩, ⟨"198", "203", some 202⟩, ⟨"198", "211", some 210⟩, ⟨"199", "197", some 196⟩, ⟨"201", "203", some 202⟩, ⟨"201", "207", some 206⟩, ⟨"201", "208", some 207⟩, ⟨"202", "199", some 198⟩, ⟨"202", "203", some 202⟩, ⟨"202", "210", some 209⟩, ⟨"203", "202", some 201⟩, ⟨"203", "207", some 206⟩, ⟨"203", "208", some 207⟩, ⟨"203", "206", some 205⟩, ⟨"203", "205", some 204⟩, ⟨"204", "203", some 202⟩, ⟨"204", "207", some 206⟩, ⟨"204", "208", some 207⟩, ⟨"205", "207", some 206⟩, ⟨"205", "208", some 207⟩, ⟨"205", "203", some 202⟩, ⟨"206", "205", some 204⟩, ⟨"207", "203", some 202⟩, ⟨"207", "204", some 203⟩, ⟨"207", "208", some 207⟩, ⟨"207", "202", some 201⟩, ⟨"207", "206", some 205⟩, ⟨"207", "201", some 200⟩, ⟨"208", "207", some 206⟩, ⟨"208", "206", some 205⟩, ⟨"208", "201", some 200⟩, ⟨"209", "203", some 202⟩, ⟨"210", "203", some 202⟩, ⟨"211", "202", some 201⟩, ⟨"211", "197", some 196⟩, ⟨"211", "213", some 212⟩, ⟨"213", "210", some 209⟩, ⟨"214", "205", some 204⟩, ⟨"215", "218", some 217⟩, ⟨"215", "20", some 19⟩, ⟨"216", "215", some 214⟩, ⟨"216", "218", some 217⟩, ⟨"218", "216", some 215⟩, ⟨"219", "18", some 17⟩, ⟨"220", "109", some 108⟩, ⟨"221", "222", some 221⟩, ⟨"222", "109", some 108⟩, ⟨"222", "193", some 192⟩, ⟨"222", "124", some 123⟩, ⟨"223", "41", some 40⟩, ⟨"223", "114", some 113⟩, ⟨"223", "193", some 192⟩, ⟨"225", "226", some 225⟩, ⟨"225", "38", some 37⟩, ⟨"225", "41", some 40⟩, ⟨"225", "114", some 113⟩, ⟨"225", "120", some 119⟩, ⟨"225", "223", some 222⟩, ⟨"226", "223", some 222⟩, ⟨"231", "10", some 9⟩, ⟨"232", "268", some 267⟩, ⟨"233", "10", some 9⟩, ⟨"236", "7", some 6⟩, ⟨"244", "8", some 7⟩, ⟨"246", "10", some 9⟩, ⟨"255", "250", some 249⟩, ⟨"256", "10", some 9⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"239", "7B", none⟩, ⟨"244", "8A", none⟩, ⟨"244", "8B", none⟩, ⟨"260", "109D", none⟩, ⟨"260", "109E", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2024_35_rev

end IeLaw.RevisedCorpus.Shard12
