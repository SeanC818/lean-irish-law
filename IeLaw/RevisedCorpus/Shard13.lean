import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard13 (Generated) — 32 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard13
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1925_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"2B", true⟩, ⟨"2C", true⟩, ⟨"2D", true⟩, ⟨"2E", true⟩, ⟨"2F", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"3B", true⟩, ⟨"3C", true⟩, ⟨"3D", true⟩, ⟨"3DA", true⟩, ⟨"3E", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4AA", true⟩, ⟨"4B", true⟩, ⟨"4C", true⟩, ⟨"4D", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"10", true⟩, ⟨"10A", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"14A", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"25B", true⟩, ⟨"25C", true⟩, ⟨"25CA", false⟩, ⟨"25D", true⟩, ⟨"26", true⟩, ⟨"26A", true⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"27B", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩]
def doc : CompactAct := ⟨"act_1925_17_rev", 1925, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2B", some 3⟩, ⟨"2", "1", some 0⟩, ⟨"2A", "2D", some 5⟩, ⟨"2D", "2", some 1⟩, ⟨"3", "12", some 31⟩, ⟨"4A", "4B", some 18⟩, ⟨"4A", "2", some 1⟩, ⟨"4B", "4A", some 16⟩, ⟨"4B", "4AA", some 17⟩, ⟨"4C", "2", some 1⟩, ⟨"4D", "5", some 21⟩, ⟨"14A", "3", some 8⟩, ⟨"14A", "26A", some 53⟩, ⟨"15A", "3", some 8⟩, ⟨"21", "4", some 15⟩, ⟨"21", "2D", some 5⟩, ⟨"23", "26A", some 53⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"9A", "1095", none⟩, ⟨"9A", "127", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1925_17_rev

namespace act_1952_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", false⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"34", false⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩]
def doc : CompactAct := ⟨"act_1952_29_rev", 1952, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "18", some 17⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"16", "724", none⟩, ⟨"27", "276", none⟩, ⟨"27", "279", none⟩, ⟨"27", "280", none⟩, ⟨"27", "281", none⟩, ⟨"27", "282", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1952_29_rev

namespace act_1958_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", false⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"18B", true⟩, ⟨"18C", true⟩, ⟨"18D", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", false⟩, ⟨"32", true⟩, ⟨"32A", true⟩, ⟨"32B", true⟩, ⟨"32C", true⟩, ⟨"32D", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", false⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", false⟩]
def doc : CompactAct := ⟨"act_1958_12_rev", 1958, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "29", some 33⟩, ⟨"2", "22", some 26⟩, ⟨"5", "36", some 44⟩, ⟨"19A", "19", some 22⟩, ⟨"50", "51", some 59⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1958_12_rev

namespace act_1971_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", false⟩, ⟨"9B", false⟩, ⟨"9C", false⟩, ⟨"9CA", false⟩, ⟨"9CB", false⟩, ⟨"9D", true⟩, ⟨"9E", true⟩, ⟨"9F", true⟩, ⟨"9FA", true⟩, ⟨"9G", true⟩, ⟨"9GA", true⟩, ⟨"9H", true⟩, ⟨"9I", true⟩, ⟨"9J", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"17A", false⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"23A", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", true⟩, ⟨"31A", true⟩, ⟨"31AA", true⟩, ⟨"31B", true⟩, ⟨"31C", true⟩, ⟨"31D", true⟩, ⟨"31E", true⟩, ⟨"31F", true⟩, ⟨"31FA", true⟩, ⟨"31G", true⟩, ⟨"31H", true⟩, ⟨"31I", true⟩, ⟨"31J", true⟩, ⟨"31K", true⟩, ⟨"31L", true⟩, ⟨"31M", true⟩, ⟨"31N", true⟩, ⟨"31O", true⟩, ⟨"31P", true⟩, ⟨"31Q", true⟩, ⟨"31R", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"33A", true⟩, ⟨"33B", true⟩, ⟨"34", true⟩, ⟨"34A", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", false⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", false⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", false⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩]
def doc : CompactAct := ⟨"act_1971_24_rev", 1971, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "9", some 8⟩, ⟨"9G", "9GA", some 19⟩, ⟨"9GA", "9G", some 18⟩, ⟨"9I", "9GA", some 19⟩, ⟨"13", "7", some 6⟩, ⟨"18", "7", some 6⟩, ⟨"21", "10", some 23⟩, ⟨"28A", "10", some 23⟩, ⟨"28A", "22", some 36⟩, ⟨"31A", "31C", some 51⟩, ⟨"31B", "31R", some 67⟩, ⟨"31G", "31H", some 57⟩, ⟨"31H", "31G", some 56⟩, ⟨"31J", "31H", some 57⟩, ⟨"31R", "9", some 8⟩, ⟨"31R", "31C", some 51⟩, ⟨"33A", "33B", some 71⟩, ⟨"33A", "33", some 69⟩, ⟨"33B", "33A", some 70⟩, ⟨"34", "33", some 69⟩, ⟨"36", "34A", some 73⟩, ⟨"37", "33", some 69⟩, ⟨"38", "33", some 69⟩, ⟨"58", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"10", "9A", some 9⟩, ⟨"26", "9A", some 9⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1971_24_rev

namespace act_1973_4_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩]
def doc : CompactAct := ⟨"act_1973_4_rev", 1973, 4, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1A", "17", some 18⟩, ⟨"12", "4", some 4⟩, ⟨"12", "6", some 6⟩, ⟨"12A", "12", some 12⟩, ⟨"15", "3", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1973_4_rev

namespace act_1979_7_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩]
def doc : CompactAct := ⟨"act_1979_7_rev", 1979, 7, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1979_7_rev

namespace act_1988_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"44A", true⟩, ⟨"44B", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"60A", true⟩, ⟨"60B", true⟩, ⟨"60C", true⟩, ⟨"60D", true⟩, ⟨"61", true⟩, ⟨"61A", true⟩, ⟨"61B", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", false⟩, ⟨"65", true⟩, ⟨"65A", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", false⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"85A", true⟩, ⟨"85B", true⟩, ⟨"85C", true⟩, ⟨"85D", true⟩, ⟨"86", true⟩, ⟨"86A", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"140A", true⟩, ⟨"140B", true⟩, ⟨"140C", true⟩, ⟨"140D", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩]
def doc : CompactAct := ⟨"act_1988_27_rev", 1988, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "44", some 44⟩, ⟨"3", "8", some 7⟩, ⟨"3", "18", some 17⟩, ⟨"3", "93", some 107⟩, ⟨"12", "14", some 13⟩, ⟨"14", "11", some 10⟩, ⟨"15", "11", some 10⟩, ⟨"16", "11", some 10⟩, ⟨"17", "15", some 14⟩, ⟨"17", "105", some 119⟩, ⟨"17", "16", some 15⟩, ⟨"25", "24", some 24⟩, ⟨"38", "39", some 39⟩, ⟨"39", "38", some 38⟩, ⟨"39", "19", some 19⟩, ⟨"58", "57", some 59⟩, ⟨"60", "60B", some 64⟩, ⟨"60", "60C", some 65⟩, ⟨"60B", "44", some 44⟩, ⟨"61", "84", some 93⟩, ⟨"61B", "61", some 67⟩, ⟨"61B", "61A", some 68⟩, ⟨"62", "27", some 27⟩, ⟨"65A", "65", some 73⟩, ⟨"69", "84", some 93⟩, ⟨"81", "4", some 3⟩, ⟨"82", "84", some 93⟩, ⟨"84", "61", some 67⟩, ⟨"85", "85A", some 95⟩, ⟨"85", "61", some 67⟩, ⟨"85A", "85", some 94⟩, ⟨"85A", "85B", some 96⟩, ⟨"85B", "41", some 41⟩, ⟨"85D", "85A", some 95⟩, ⟨"86A", "87", some 101⟩, ⟨"91", "90", some 104⟩, ⟨"92", "90", some 104⟩, ⟨"93", "46", some 48⟩, ⟨"94", "84", some 93⟩, ⟨"99", "90", some 104⟩, ⟨"101", "90", some 104⟩, ⟨"102", "98", some 112⟩, ⟨"105", "91", some 105⟩, ⟨"105", "90", some 104⟩, ⟨"105", "95", some 109⟩, ⟨"108", "90", some 104⟩, ⟨"111", "110", some 124⟩, ⟨"112", "110", some 124⟩, ⟨"118", "46", some 48⟩, ⟨"123", "19", some 19⟩, ⟨"132", "13", some 12⟩, ⟨"140B", "140A", some 155⟩, ⟨"140D", "61", some 67⟩, ⟨"144", "142", some 160⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1988_27_rev

namespace act_1991_31_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_1991_31_rev", 1991, 31, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"2A", "2", some 1⟩, ⟨"6", "2", some 1⟩, ⟨"6", "2A", some 2⟩, ⟨"6", "3", some 3⟩, ⟨"6", "4", some 4⟩, ⟨"7", "2", some 1⟩, ⟨"7", "2A", some 2⟩, ⟨"12", "13", some 13⟩, ⟨"14", "2", some 1⟩, ⟨"14", "15", some 15⟩, ⟨"16", "14", some 14⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"1", "9", some 9⟩, ⟨"6", "5", some 5⟩, ⟨"12", "5", some 5⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"1", "54", none⟩, ⟨"14", "37", none⟩, ⟨"14", "40", none⟩, ⟨"14", "41", none⟩, ⟨"14", "21", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1991_31_rev

namespace act_1992_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", false⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"21B", true⟩, ⟨"21C", true⟩, ⟨"21D", true⟩, ⟨"21E", true⟩, ⟨"21F", true⟩, ⟨"21G", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"23A", true⟩, ⟨"24", true⟩]
def doc : CompactAct := ⟨"act_1992_16_rev", 1992, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"6A", "6", some 7⟩, ⟨"7", "5", some 5⟩, ⟨"7", "13", some 16⟩, ⟨"7", "21C", some 27⟩, ⟨"10", "5", some 5⟩, ⟨"11", "12", some 15⟩, ⟨"11", "5", some 5⟩, ⟨"11A", "12", some 15⟩, ⟨"21", "12", some 15⟩, ⟨"21F", "21C", some 27⟩, ⟨"21F", "21D", some 28⟩, ⟨"23A", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1992_16_rev

namespace act_1997_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"35A", true⟩, ⟨"35B", true⟩, ⟨"35C", true⟩, ⟨"35D", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"57A", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"65A", true⟩, ⟨"65B", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"67A", true⟩, ⟨"67B", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩]
def doc : CompactAct := ⟨"act_1997_23_rev", 1997, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "10", some 9⟩, ⟨"3", "14", some 13⟩, ⟨"3", "22", some 22⟩, ⟨"3", "49", some 53⟩, ⟨"3", "28", some 28⟩, ⟨"3", "21", some 21⟩, ⟨"3", "9", some 8⟩, ⟨"3", "5", some 4⟩, ⟨"7", "8", some 7⟩, ⟨"9", "7", some 6⟩, ⟨"14", "40", some 44⟩, ⟨"14", "70", some 79⟩, ⟨"15", "8", some 7⟩, ⟨"16", "8", some 7⟩, ⟨"16", "71", some 80⟩, ⟨"19", "15", some 14⟩, ⟨"19A", "19", some 18⟩, ⟨"21", "62", some 67⟩, ⟨"23", "24", some 24⟩, ⟨"28", "34", some 34⟩, ⟨"40", "48", some 52⟩, ⟨"40", "7", some 6⟩, ⟨"40", "52", some 56⟩, ⟨"41", "40", some 44⟩, ⟨"41", "63", some 68⟩, ⟨"41", "49", some 53⟩, ⟨"41", "46", some 50⟩, ⟨"41", "47", some 51⟩, ⟨"44", "46", some 50⟩, ⟨"45", "40", some 44⟩, ⟨"45", "46", some 50⟩, ⟨"46", "41", some 45⟩, ⟨"48", "46", some 50⟩, ⟨"49", "63", some 68⟩, ⟨"49", "40", some 44⟩, ⟨"49", "44", some 48⟩, ⟨"49", "45", some 49⟩, ⟨"50", "45", some 49⟩, ⟨"50", "61", some 66⟩, ⟨"50", "46", some 50⟩, ⟨"51", "61", some 66⟩, ⟨"52", "61", some 66⟩, ⟨"56", "45", some 49⟩, ⟨"57", "35", some 35⟩, ⟨"57A", "35", some 35⟩, ⟨"57A", "59", some 64⟩, ⟨"59", "35", some 35⟩, ⟨"62", "21", some 21⟩, ⟨"63", "70", some 79⟩, ⟨"63", "40", some 44⟩, ⟨"65", "6", some 5⟩, ⟨"66", "65", some 70⟩, ⟨"67", "12", some 11⟩, ⟨"67A", "78", some 87⟩, ⟨"67B", "78", some 87⟩, ⟨"70", "19", some 18⟩, ⟨"75", "68", some 77⟩, ⟨"75", "4", some 3⟩, ⟨"75", "5", some 4⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1997_23_rev

namespace act_1997_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"1A", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"3B", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4B", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"24A", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩]
def doc : CompactAct := ⟨"act_1997_26_rev", 1997, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1A", "2A", some 3⟩, ⟨"2A", "2", some 2⟩, ⟨"3A", "3", some 4⟩, ⟨"3B", "3", some 4⟩, ⟨"4A", "4", some 7⟩, ⟨"4B", "4", some 7⟩, ⟨"5A", "5", some 10⟩, ⟨"9A", "9", some 15⟩, ⟨"10A", "10", some 17⟩, ⟨"10B", "10", some 17⟩, ⟨"13A", "13", some 22⟩, ⟨"17", "16", some 26⟩, ⟨"18", "20", some 30⟩, ⟨"19", "20", some 30⟩, ⟨"22", "18", some 28⟩, ⟨"24A", "24", some 34⟩, ⟨"28", "2", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1997_26_rev

namespace act_1998_54_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩]
def doc : CompactAct := ⟨"act_1998_54_rev", 1998, 54, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "15", none⟩, ⟨"2", "74", none⟩, ⟨"2", "19", none⟩, ⟨"3", "75", none⟩, ⟨"3", "14", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1998_54_rev

namespace act_2003_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", false⟩, ⟨"31", true⟩, ⟨"32", true⟩]
def doc : CompactAct := ⟨"act_2003_21_rev", 2003, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "32", some 32⟩, ⟨"2", "7", some 7⟩, ⟨"2", "6", some 6⟩, ⟨"2", "4", some 3⟩, ⟨"2", "3", some 2⟩, ⟨"3", "4", some 3⟩, ⟨"4", "3", some 2⟩, ⟨"5", "13", some 13⟩, ⟨"5", "25", some 25⟩, ⟨"5", "16", some 16⟩, ⟨"7", "3", some 2⟩, ⟨"7", "20", some 20⟩, ⟨"7", "12", some 12⟩, ⟨"7", "14", some 14⟩, ⟨"8", "7", some 7⟩, ⟨"8", "20", some 20⟩, ⟨"8", "10", some 10⟩, ⟨"8", "11", some 11⟩, ⟨"9", "4", some 3⟩, ⟨"10", "12", some 12⟩, ⟨"11", "12", some 12⟩, ⟨"12", "8", some 8⟩, ⟨"13", "10", some 10⟩, ⟨"15", "9", some 9⟩, ⟨"16", "12", some 12⟩, ⟨"16", "13", some 13⟩, ⟨"16", "15", some 15⟩, ⟨"16", "7", some 7⟩, ⟨"16", "10", some 10⟩, ⟨"22", "24", some 24⟩, ⟨"22", "25", some 25⟩, ⟨"22", "23", some 23⟩, ⟨"26", "27", some 27⟩, ⟨"27", "26", some 26⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_21_rev

namespace act_2004_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩]
def doc : CompactAct := ⟨"act_2004_15_rev", 2004, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "34", some 33⟩, ⟨"8", "11", some 10⟩, ⟨"9", "8", some 7⟩, ⟨"11", "8", some 7⟩, ⟨"11", "9", some 8⟩, ⟨"12", "8", some 7⟩, ⟨"12", "13", some 12⟩, ⟨"14", "12", some 11⟩, ⟨"14", "34", some 33⟩, ⟨"15", "16", some 15⟩, ⟨"16", "8", some 7⟩, ⟨"20", "21", some 20⟩, ⟨"20", "22", some 21⟩, ⟨"20", "19", some 18⟩, ⟨"22", "21", some 20⟩, ⟨"27", "24", some 23⟩, ⟨"28", "23", some 22⟩, ⟨"28", "24", some 23⟩, ⟨"29", "25", some 24⟩, ⟨"29", "21", some 20⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"14", "36", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2004_15_rev

namespace act_2004_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", false⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩]
def doc : CompactAct := ⟨"act_2004_23_rev", 2004, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "26", some 25⟩, ⟨"2", "7", some 6⟩, ⟨"8", "16", some 15⟩, ⟨"8", "17", some 16⟩, ⟨"11", "8", some 7⟩, ⟨"11", "12", some 11⟩, ⟨"11", "45", some 44⟩, ⟨"12", "11", some 10⟩, ⟨"13", "8", some 7⟩, ⟨"14", "16", some 15⟩, ⟨"14", "21", some 20⟩, ⟨"16", "8", some 7⟩, ⟨"16", "15", some 14⟩, ⟨"17", "16", some 15⟩, ⟨"17", "14", some 13⟩, ⟨"19", "18", some 17⟩, ⟨"19", "8", some 7⟩, ⟨"19", "45", some 44⟩, ⟨"21", "14", some 13⟩, ⟨"21", "16", some 15⟩, ⟨"21", "22", some 21⟩, ⟨"22", "21", some 20⟩, ⟨"23", "24", some 23⟩, ⟨"24", "23", some 22⟩, ⟨"26", "8", some 7⟩, ⟨"26", "28", some 27⟩, ⟨"27", "28", some 27⟩, ⟨"28", "27", some 26⟩, ⟨"28", "29", some 28⟩, ⟨"29", "28", some 27⟩, ⟨"31", "43", some 42⟩, ⟨"31", "44", some 43⟩, ⟨"32", "5", some 4⟩, ⟨"33", "6", some 5⟩, ⟨"33", "32", some 31⟩, ⟨"34", "35", some 34⟩, ⟨"37", "34", some 33⟩, ⟨"39", "43", some 42⟩, ⟨"39", "45", some 44⟩, ⟨"41", "43", some 42⟩, ⟨"41", "45", some 44⟩, ⟨"42", "8", some 7⟩, ⟨"43", "44", some 43⟩, ⟨"43", "45", some 44⟩, ⟨"43", "8", some 7⟩, ⟨"45", "44", some 43⟩, ⟨"46", "45", some 44⟩, ⟨"46", "32", some 31⟩, ⟨"46", "12", some 11⟩, ⟨"50", "11", some 10⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_23_rev

namespace act_2004_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"3B", true⟩, ⟨"3C", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"19B", true⟩, ⟨"19C", true⟩, ⟨"20", true⟩, ⟨"20A", true⟩, ⟨"20B", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"22A", true⟩, ⟨"22B", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"24A", false⟩, ⟨"24B", false⟩, ⟨"24BA", false⟩, ⟨"24C", false⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"33A", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"35A", true⟩, ⟨"35B", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"39A", false⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"64A", true⟩, ⟨"64B", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"76A", false⟩, ⟨"76B", false⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"114A", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"125A", false⟩, ⟨"126", false⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"135A", false⟩, ⟨"135B", false⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"137A", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"144A", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"147A", true⟩, ⟨"147B", true⟩, ⟨"148", true⟩, ⟨"148A", false⟩, ⟨"148B", false⟩]
def sc_1 : Array CompactSec := #[⟨"148C", false⟩, ⟨"148D", false⟩, ⟨"148E", false⟩, ⟨"148F", false⟩, ⟨"148G", false⟩, ⟨"148H", false⟩, ⟨"148I", false⟩, ⟨"148J", false⟩, ⟨"148K", false⟩, ⟨"148L", false⟩, ⟨"148M", false⟩, ⟨"148N", false⟩, ⟨"148O", false⟩, ⟨"148P", false⟩, ⟨"148Q", false⟩, ⟨"148R", true⟩, ⟨"148S", true⟩, ⟨"148T", true⟩, ⟨"148U", true⟩, ⟨"148V", true⟩, ⟨"148W", true⟩, ⟨"148X", true⟩, ⟨"148Y", true⟩, ⟨"148Z", true⟩, ⟨"148AA", true⟩, ⟨"148AB", true⟩, ⟨"148AC", true⟩, ⟨"148AD", true⟩, ⟨"148AE", true⟩, ⟨"148AF", true⟩, ⟨"148AG", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"164A", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"177A", false⟩, ⟨"177B", false⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"180A", false⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩]
def doc : CompactAct := ⟨"act_2004_27_rev", 2004, 27, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"3", "4", some 6⟩, ⟨"3", "13", some 15⟩, ⟨"3", "5", some 7⟩, ⟨"3", "16", some 18⟩, ⟨"3", "78", some 99⟩, ⟨"3", "135", some 158⟩, ⟨"3A", "3", some 2⟩, ⟨"3A", "16", some 18⟩, ⟨"3B", "3", some 2⟩, ⟨"3B", "34", some 48⟩, ⟨"3B", "50", some 67⟩, ⟨"3B", "139", some 165⟩, ⟨"3C", "25", some 38⟩, ⟨"4", "164", some 226⟩, ⟨"4", "12", some 14⟩, ⟨"4", "160", some 222⟩, ⟨"4", "157", some 219⟩, ⟨"4", "149", some 211⟩, ⟨"4", "29", some 42⟩, ⟨"4", "35B", some 51⟩, ⟨"4", "102", some 123⟩, ⟨"4", "17", some 19⟩, ⟨"4", "25", some 38⟩, ⟨"8", "2", some 1⟩, ⟨"9", "148S", some 196⟩, ⟨"12", "187", some 253⟩, ⟨"12", "3", some 2⟩, ⟨"12", "19", some 21⟩, ⟨"12", "16", some 18⟩, ⟨"13", "12", some 14⟩, ⟨"15", "77", some 98⟩, ⟨"16", "34", some 48⟩, ⟨"17", "16", some 18⟩, ⟨"18", "12", some 14⟩, ⟨"18", "16", some 18⟩, ⟨"19", "3", some 2⟩, ⟨"19", "34", some 48⟩, ⟨"19", "62", some 79⟩, ⟨"19", "12", some 14⟩, ⟨"19", "22", some 29⟩, ⟨"19A", "3", some 2⟩, ⟨"19A", "20A", some 26⟩, ⟨"19B", "3", some 2⟩, ⟨"19B", "5", some 7⟩, ⟨"19C", "5", some 7⟩, ⟨"19C", "3", some 2⟩, ⟨"20", "19", some 21⟩, ⟨"20A", "3", some 2⟩, ⟨"20B", "2", some 1⟩, ⟨"20B", "20", some 25⟩, ⟨"21", "20", some 25⟩, ⟨"22", "19", some 21⟩, ⟨"22A", "20A", some 26⟩, ⟨"22B", "19", some 21⟩, ⟨"25", "3", some 2⟩, ⟨"29", "28", some 41⟩, ⟨"30", "28", some 41⟩, ⟨"31", "28", some 41⟩, ⟨"31", "30", some 43⟩, ⟨"33", "34", some 48⟩, ⟨"33A", "33", some 46⟩, ⟨"33A", "34", some 48⟩, ⟨"33A", "57", some 74⟩, ⟨"34", "16", some 18⟩, ⟨"34", "67", some 86⟩, ⟨"34", "35", some 49⟩, ⟨"34", "35B", some 51⟩, ⟨"35", "34", some 48⟩, ⟨"35", "16", some 18⟩, ⟨"35", "17", some 19⟩, ⟨"35", "35B", some 51⟩, ⟨"35", "35A", some 50⟩, ⟨"35", "62", some 79⟩, ⟨"35A", "34", some 48⟩, ⟨"35B", "29", some 42⟩, ⟨"35B", "34", some 48⟩, ⟨"38", "28", some 41⟩, ⟨"39", "3", some 2⟩, ⟨"48", "28", some 41⟩, ⟨"49", "28", some 41⟩, ⟨"50", "3B", some 4⟩, ⟨"53", "50", some 67⟩, ⟨"54", "26", some 39⟩, ⟨"55", "13", some 15⟩, ⟨"55", "34", some 48⟩, ⟨"56", "34", some 48⟩, ⟨"56", "35", some 49⟩, ⟨"56", "118", some 140⟩, ⟨"58", "26", some 39⟩, ⟨"58", "25", some 38⟩, ⟨"58", "3", some 2⟩, ⟨"59", "60", some 77⟩, ⟨"60", "65", some 84⟩, ⟨"62", "34", some 48⟩, ⟨"62", "80", some 101⟩, ⟨"62", "76", some 95⟩, ⟨"62", "135", some 158⟩, ⟨"62", "81", some 102⟩, ⟨"63", "62", some 79⟩, ⟨"63", "65", some 84⟩, ⟨"64", "62", some 79⟩, ⟨"64A", "67", some 86⟩, ⟨"64B", "61", some 78⟩, ⟨"65", "62", some 79⟩, ⟨"65", "3", some 2⟩, ⟨"65", "66", some 85⟩, ⟨"66", "67", some 86⟩, ⟨"66", "121", some 143⟩, ⟨"66", "3", some 2⟩, ⟨"66", "69", some 88⟩, ⟨"67", "17", some 19⟩, ⟨"67", "69", some 88⟩, ⟨"68", "69", some 88⟩, ⟨"70", "62", some 79⟩, ⟨"71", "70", some 89⟩, ⟨"72", "70", some 89⟩, ⟨"73", "62", some 79⟩, ⟨"75", "56", some 73⟩, ⟨"75", "23", some 32⟩, ⟨"75", "76", some 95⟩, ⟨"75", "77", some 98⟩, ⟨"76", "50", some 67⟩, ⟨"77", "15", some 17⟩, ⟨"77", "16", some 18⟩, ⟨"77", "75", some 94⟩, ⟨"78", "19B", some 23⟩, ⟨"78", "19", some 21⟩, ⟨"78", "19A", some 22⟩, ⟨"78", "3", some 2⟩, ⟨"78", "14", some 16⟩, ⟨"78", "19C", some 24⟩, ⟨"78", "35", some 49⟩, ⟨"79", "76", some 95⟩, ⟨"80", "67", some 86⟩, ⟨"82", "5", some 7⟩, ⟨"85", "84", some 105⟩, ⟨"88", "100", some 121⟩, ⟨"88", "97", some 118⟩, ⟨"93", "92", some 113⟩, ⟨"93", "95", some 116⟩, ⟨"93", "164", some 226⟩, ⟨"93", "97", some 118⟩, ⟨"93", "94", some 115⟩, ⟨"94", "93", some 114⟩, ⟨"94", "97", some 118⟩, ⟨"94", "164", some 226⟩, ⟨"95", "93", some 114⟩, ⟨"95", "96", some 117⟩, ⟨"96", "95", some 116⟩, ⟨"97", "93", some 114⟩, ⟨"97", "98", some 119⟩, ⟨"97", "85", some 106⟩, ⟨"97", "76", some 95⟩, ⟨"97", "67", some 86⟩, ⟨"97", "16", some 18⟩, ⟨"97", "12", some 14⟩, ⟨"97", "77", some 98⟩, ⟨"97", "109", some 130⟩, ⟨"98", "97", some 118⟩, ⟨"98", "123", some 145⟩, ⟨"99", "97", some 118⟩, ⟨"99", "121", some 143⟩, ⟨"99", "100", some 121⟩, ⟨"100", "97", some 118⟩, ⟨"100", "99", some 120⟩, ⟨"101", "164", some 226⟩, ⟨"101", "93", some 114⟩, ⟨"101", "94", some 115⟩, ⟨"101", "109", some 130⟩, ⟨"102", "103", some 124⟩, ⟨"104", "94", some 115⟩, ⟨"104", "96", some 117⟩, ⟨"104", "100", some 121⟩, ⟨"104", "108", some 129⟩, ⟨"105", "76", some 95⟩, ⟨"105", "16", some 18⟩, ⟨"105", "12", some 14⟩, ⟨"105", "77", some 98⟩, ⟨"106", "109", some 130⟩, ⟨"108", "85", some 106⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"109", "93", some 114⟩, ⟨"109", "94", some 115⟩, ⟨"109", "95", some 116⟩, ⟨"109", "99", some 120⟩, ⟨"109", "97", some 118⟩, ⟨"109", "108", some 129⟩, ⟨"109", "124", some 146⟩, ⟨"112", "113", some 134⟩, ⟨"115", "19", some 21⟩, ⟨"115", "184", some 250⟩, ⟨"115", "34", some 48⟩, ⟨"115", "16", some 18⟩, ⟨"115", "5", some 7⟩, ⟨"117", "189", some 255⟩, ⟨"120", "95", some 116⟩, ⟨"120", "19", some 21⟩, ⟨"121", "96", some 117⟩, ⟨"121", "99", some 120⟩, ⟨"121", "108", some 129⟩, ⟨"121", "82", some 103⟩, ⟨"121", "95", some 116⟩, ⟨"121", "161", some 223⟩, ⟨"121", "100", some 121⟩, ⟨"123", "96", some 117⟩, ⟨"123", "95", some 116⟩, ⟨"123", "97", some 118⟩, ⟨"123", "100", some 121⟩, ⟨"123", "85", some 106⟩, ⟨"123", "124", some 146⟩, ⟨"123", "125", some 147⟩, ⟨"123", "106", some 127⟩, ⟨"124", "125", some 147⟩, ⟨"125", "124", some 146⟩, ⟨"127", "136", some 161⟩, ⟨"127", "167", some 230⟩, ⟨"128", "127", some 150⟩, ⟨"131", "128", some 151⟩, ⟨"131", "151", some 213⟩, ⟨"133", "134", some 157⟩, ⟨"134", "3", some 2⟩, ⟨"134", "137", some 162⟩, ⟨"134", "137A", some 163⟩, ⟨"134", "176", some 239⟩, ⟨"134", "134", some 157⟩, ⟨"135", "134", some 157⟩, ⟨"135", "19", some 21⟩, ⟨"135", "20", some 25⟩, ⟨"135", "22", some 29⟩, ⟨"135", "3", some 2⟩, ⟨"135", "147A", some 175⟩, ⟨"136", "134", some 157⟩, ⟨"136", "135", some 158⟩, ⟨"137", "137A", some 163⟩, ⟨"137", "134", some 157⟩, ⟨"137", "138", some 164⟩, ⟨"137", "3", some 2⟩, ⟨"137A", "134", some 157⟩, ⟨"137A", "3", some 2⟩, ⟨"137A", "138", some 164⟩, ⟨"138", "134", some 157⟩, ⟨"138", "137", some 162⟩, ⟨"138", "137A", some 163⟩, ⟨"141", "151", some 213⟩, ⟨"143", "134", some 157⟩, ⟨"144", "134", some 157⟩, ⟨"144", "137", some 162⟩, ⟨"144A", "139", some 165⟩, ⟨"145", "134", some 157⟩, ⟨"147A", "148X", some 201⟩, ⟨"148R", "164A", some 227⟩, ⟨"148R", "148T", some 197⟩, ⟨"148R", "148Y", some 202⟩, ⟨"148R", "148X", some 201⟩, ⟨"148R", "148U", some 198⟩, ⟨"148R", "148S", some 196⟩, ⟨"148T", "148X", some 201⟩, ⟨"148U", "148T", some 197⟩, ⟨"148V", "148U", some 198⟩, ⟨"148V", "148S", some 196⟩, ⟨"148V", "148W", some 200⟩, ⟨"148W", "148V", some 199⟩, ⟨"148W", "148U", some 198⟩, ⟨"148X", "148S", some 196⟩, ⟨"148X", "148U", some 198⟩, ⟨"148X", "148Z", some 203⟩, ⟨"148X", "148W", some 200⟩, ⟨"148X", "148AD", some 207⟩, ⟨"148Y", "148X", some 201⟩, ⟨"148Y", "148V", some 199⟩, ⟨"148Y", "148Z", some 203⟩, ⟨"148Z", "148AA", some 204⟩, ⟨"148Z", "148X", some 201⟩, ⟨"148Z", "148AB", some 205⟩, ⟨"148AA", "148X", some 201⟩, ⟨"148AA", "148AD", some 207⟩, ⟨"148AB", "148AA", some 204⟩, ⟨"148AB", "148X", some 201⟩, ⟨"148AC", "148AA", some 204⟩, ⟨"148AC", "148AB", some 205⟩, ⟨"148AD", "148X", some 201⟩, ⟨"148AD", "148AA", some 204⟩, ⟨"148AD", "148W", some 200⟩, ⟨"148AE", "148AA", some 204⟩, ⟨"148AF", "148U", some 198⟩, ⟨"148AG", "148AA", some 204⟩, ⟨"148AG", "12", some 14⟩, ⟨"148AG", "148W", some 200⟩, ⟨"148AG", "148S", some 196⟩, ⟨"151", "114A", some 136⟩, ⟨"152", "151", some 213⟩, ⟨"157", "155", some 217⟩, ⟨"158", "157", some 219⟩, ⟨"159", "157", some 219⟩, ⟨"163", "162", some 224⟩, ⟨"165", "164", some 226⟩, ⟨"166", "180", some 245⟩, ⟨"168", "164A", some 227⟩, ⟨"168", "166", some 229⟩, ⟨"168", "167", some 230⟩, ⟨"170", "166", some 229⟩, ⟨"171", "170", some 233⟩, ⟨"172", "166", some 229⟩, ⟨"172", "128", some 151⟩, ⟨"176", "121", some 143⟩, ⟨"176", "134", some 157⟩, ⟨"176", "131", some 154⟩, ⟨"177", "174", some 237⟩, ⟨"177", "178", some 243⟩, ⟨"181", "151", some 213⟩, ⟨"182", "115", some 137⟩, ⟨"186", "66", some 85⟩, ⟨"186", "69", some 88⟩, ⟨"187", "12", some 14⟩, ⟨"190", "189", some 255⟩, ⟨"192", "191", some 257⟩, ⟨"194", "37", some 53⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"4", "41", some 58⟩, ⟨"20B", "24C", some 37⟩, ⟨"35A", "40", some 57⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_27_rev

namespace act_2005_4_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩]
def doc : CompactAct := ⟨"act_2005_4_rev", 2005, 4, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_4_rev

namespace act_2005_22_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"54A", true⟩, ⟨"54B", true⟩, ⟨"54C", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"59A", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"95A", true⟩, ⟨"96", true⟩, ⟨"96A", true⟩, ⟨"96B", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"117A", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"126A", true⟩, ⟨"127", false⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩]
def doc : CompactAct := ⟨"act_2005_22_rev", 2005, 22, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "98", some 104⟩, ⟨"2", "61", some 64⟩, ⟨"2", "124", some 131⟩, ⟨"2", "35", some 34⟩, ⟨"2", "11", some 10⟩, ⟨"2", "62", some 65⟩, ⟨"2", "3", some 2⟩, ⟨"2", "71", some 74⟩, ⟨"2", "5", some 4⟩, ⟨"2", "36", some 35⟩, ⟨"2", "44", some 43⟩, ⟨"2", "96B", some 102⟩, ⟨"2", "53", some 52⟩, ⟨"2", "70", some 73⟩, ⟨"2", "76", some 79⟩, ⟨"2", "34", some 33⟩, ⟨"2", "93", some 96⟩, ⟨"2", "69", some 72⟩, ⟨"2", "23", some 22⟩, ⟨"2", "105", some 111⟩, ⟨"2", "134", some 142⟩, ⟨"4", "33", some 32⟩, ⟨"4", "65", some 68⟩, ⟨"5", "9", some 8⟩, ⟨"13", "43", some 42⟩, ⟨"13", "31", some 30⟩, ⟨"16", "18", some 17⟩, ⟨"17", "16", some 15⟩, ⟨"17", "18", some 17⟩, ⟨"18", "16", some 15⟩, ⟨"18", "17", some 16⟩, ⟨"19", "18", some 17⟩, ⟨"25", "25", some 24⟩, ⟨"26", "27", some 26⟩, ⟨"26", "30", some 29⟩, ⟨"32", "30", some 29⟩, ⟨"34", "43", some 42⟩, ⟨"34", "44", some 43⟩, ⟨"34", "45", some 44⟩, ⟨"34", "46", some 45⟩, ⟨"34", "52", some 51⟩, ⟨"36", "34", some 33⟩, ⟨"37", "33", some 32⟩, ⟨"37", "80", some 83⟩, ⟨"39", "46", some 45⟩, ⟨"42", "52", some 51⟩, ⟨"42", "33", some 32⟩, ⟨"42", "65", some 68⟩, ⟨"43", "13", some 12⟩, ⟨"43", "52", some 51⟩, ⟨"43", "33", some 32⟩, ⟨"44", "52", some 51⟩, ⟨"44", "33", some 32⟩, ⟨"44", "40", some 39⟩, ⟨"45", "52", some 51⟩, ⟨"45", "33", some 32⟩, ⟨"46", "34", some 33⟩, ⟨"47", "52", some 51⟩, ⟨"47", "33", some 32⟩, ⟨"47", "34", some 33⟩, ⟨"47", "46", some 45⟩, ⟨"48", "34", some 33⟩, ⟨"49", "33", some 32⟩, ⟨"50", "52", some 51⟩, ⟨"50", "33", some 32⟩, ⟨"54A", "54B", some 55⟩, ⟨"54B", "54A", some 54⟩, ⟨"54C", "54A", some 54⟩, ⟨"55", "59", some 61⟩, ⟨"55", "54", some 53⟩, ⟨"57", "54A", some 54⟩, ⟨"58", "54", some 53⟩, ⟨"58", "56", some 58⟩, ⟨"59", "54", some 53⟩, ⟨"59", "54A", some 54⟩, ⟨"60", "54", some 53⟩, ⟨"61", "64", some 67⟩, ⟨"62", "16", some 15⟩, ⟨"63", "13", some 12⟩, ⟨"63", "46", some 45⟩, ⟨"65", "63", some 66⟩, ⟨"66", "63", some 66⟩, ⟨"66", "65", some 68⟩, ⟨"67", "65", some 68⟩, ⟨"67", "63", some 66⟩, ⟨"68", "63", some 66⟩, ⟨"68", "64", some 67⟩, ⟨"68", "65", some 68⟩, ⟨"69", "71", some 74⟩, ⟨"69", "70", some 73⟩, ⟨"69", "76", some 79⟩, ⟨"71", "18", some 17⟩, ⟨"72", "70", some 73⟩, ⟨"72", "71", some 74⟩, ⟨"73", "71", some 74⟩, ⟨"73", "76", some 79⟩, ⟨"73", "78", some 81⟩, ⟨"73", "79", some 82⟩, ⟨"74", "4", some 3⟩, ⟨"76", "70", some 73⟩, ⟨"77", "76", some 79⟩, ⟨"78", "77", some 80⟩, ⟨"78", "71", some 74⟩, ⟨"79", "78", some 81⟩, ⟨"79", "76", some 79⟩, ⟨"80", "79", some 82⟩, ⟨"80", "76", some 79⟩, ⟨"81", "79", some 82⟩, ⟨"81", "80", some 83⟩, ⟨"82", "79", some 82⟩, ⟨"82", "80", some 83⟩, ⟨"83", "80", some 83⟩, ⟨"85", "80", some 83⟩, ⟨"85", "76", some 79⟩, ⟨"86", "81", some 84⟩, ⟨"86", "82", some 85⟩, ⟨"87", "71", some 74⟩, ⟨"88", "76", some 79⟩, ⟨"88", "77", some 80⟩, ⟨"88", "78", some 81⟩, ⟨"88", "79", some 82⟩, ⟨"89", "30", some 29⟩, ⟨"89", "86", some 89⟩, ⟨"90", "96", some 100⟩, ⟨"90", "91", some 94⟩, ⟨"91", "92", some 95⟩, ⟨"92", "91", some 94⟩, ⟨"92", "53", some 52⟩, ⟨"93", "96", some 100⟩, ⟨"93", "95A", some 99⟩, ⟨"93", "96B", some 102⟩, ⟨"93", "96A", some 101⟩, ⟨"93", "52", some 51⟩, ⟨"95", "52", some 51⟩, ⟨"95", "33", some 32⟩, ⟨"95", "65", some 68⟩, ⟨"95A", "52", some 51⟩, ⟨"95A", "33", some 32⟩, ⟨"95A", "43", some 42⟩, ⟨"96", "52", some 51⟩, ⟨"96", "33", some 32⟩, ⟨"96", "95", some 98⟩, ⟨"96A", "52", some 51⟩, ⟨"96A", "33", some 32⟩, ⟨"96A", "95", some 98⟩, ⟨"96B", "52", some 51⟩, ⟨"96B", "33", some 32⟩, ⟨"99", "102", some 108⟩, ⟨"101", "100", some 106⟩, ⟨"102", "98", some 104⟩, ⟨"102", "71", some 74⟩, ⟨"102", "33", some 32⟩, ⟨"105", "109", some 115⟩, ⟨"105", "107", some 113⟩, ⟨"105", "120", some 127⟩, ⟨"106", "108", some 114⟩, ⟨"109", "113", some 119⟩, ⟨"110", "33", some 32⟩, ⟨"110", "111", some 117⟩, ⟨"111", "108", some 114⟩, ⟨"111", "117", some 123⟩, ⟨"113", "114", some 120⟩, ⟨"114", "117", some 123⟩, ⟨"114", "33", some 32⟩, ⟨"116", "108", some 114⟩, ⟨"117", "108", some 114⟩, ⟨"118", "113", some 119⟩, ⟨"123", "106", some 112⟩, ⟨"125", "117", some 123⟩, ⟨"126", "125", some 132⟩, ⟨"126", "126A", some 134⟩, ⟨"126", "105", some 111⟩, ⟨"126A", "125", some 132⟩, ⟨"126A", "126", some 133⟩, ⟨"128", "126", some 133⟩, ⟨"130", "76", some 79⟩, ⟨"131", "128", some 136⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_22_rev

namespace act_2006_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩]
def doc : CompactAct := ⟨"act_2006_12_rev", 2006, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "48", some 47⟩, ⟨"32", "3", some 2⟩, ⟨"32", "54", some 53⟩, ⟨"32", "35", some 34⟩, ⟨"32", "33", some 32⟩, ⟨"48", "74", some 73⟩, ⟨"74", "48", some 47⟩, ⟨"74", "72", some 71⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"3", "9", some 8⟩, ⟨"6", "21", some 20⟩, ⟨"26", "22", some 21⟩, ⟨"45", "9", some 8⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"73", "105", none⟩, ⟨"74", "126", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2006_12_rev

namespace act_2006_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩]
def doc : CompactAct := ⟨"act_2006_15_rev", 2006, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_15_rev

namespace act_2006_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩]
def doc : CompactAct := ⟨"act_2006_21_rev", 2006, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6", some 5⟩, ⟨"6", "7", some 6⟩, ⟨"7", "18", some 17⟩, ⟨"8", "7", some 6⟩, ⟨"13", "7", some 6⟩, ⟨"17", "14", some 13⟩, ⟨"17", "15", some 14⟩, ⟨"17", "16", some 15⟩, ⟨"20", "7", some 6⟩, ⟨"20", "15", some 14⟩, ⟨"20", "1", some 0⟩, ⟨"23", "23", some 22⟩, ⟨"26", "42", some 41⟩, ⟨"34", "7", some 6⟩, ⟨"35", "7", some 6⟩, ⟨"42", "37", some 36⟩, ⟨"42", "26", some 25⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_21_rev

namespace act_2006_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩]
def doc : CompactAct := ⟨"act_2006_29_rev", 2006, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "14", some 13⟩, ⟨"3", "4", some 3⟩, ⟨"5", "9", some 8⟩, ⟨"12", "10", some 9⟩, ⟨"13", "10", some 9⟩, ⟨"14", "9", some 8⟩, ⟨"14", "15", some 14⟩, ⟨"15", "9", some 8⟩, ⟨"16", "15", some 14⟩, ⟨"17", "9", some 8⟩, ⟨"17", "13", some 12⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_29_rev

namespace act_2007_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩]
def doc : CompactAct := ⟨"act_2007_9_rev", 2007, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_9_rev

namespace act_2007_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"12A", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"41A", false⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"51A", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"65A", true⟩, ⟨"65B", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"69A", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"73A", true⟩, ⟨"73B", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"77A", true⟩, ⟨"77B", true⟩, ⟨"78", true⟩, ⟨"78A", true⟩, ⟨"78B", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", false⟩, ⟨"101", true⟩, ⟨"101A", true⟩, ⟨"101B", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩]
def doc : CompactAct := ⟨"act_2007_23_rev", 2007, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6", some 5⟩, ⟨"2", "13", some 13⟩, ⟨"2", "101A", some 113⟩, ⟨"2", "41", some 41⟩, ⟨"8", "41", some 41⟩, ⟨"8", "9", some 8⟩, ⟨"8", "29", some 29⟩, ⟨"8", "39", some 39⟩, ⟨"8", "2", some 1⟩, ⟨"9", "8", some 7⟩, ⟨"10", "8", some 7⟩, ⟨"11", "8", some 7⟩, ⟨"12", "8", some 7⟩, ⟨"13", "16", some 16⟩, ⟨"15", "34", some 34⟩, ⟨"16", "13", some 13⟩, ⟨"17", "14", some 14⟩, ⟨"19", "20", some 20⟩, ⟨"20", "17", some 17⟩, ⟨"23", "22", some 22⟩, ⟨"25", "24", some 24⟩, ⟨"33", "31", some 31⟩, ⟨"33", "29", some 29⟩, ⟨"34", "8", some 7⟩, ⟨"34", "29", some 29⟩, ⟨"38", "29", some 29⟩, ⟨"39", "38", some 38⟩, ⟨"40", "26", some 26⟩, ⟨"41", "65A", some 68⟩, ⟨"41", "101B", some 114⟩, ⟨"41", "8", some 7⟩, ⟨"42", "24", some 24⟩, ⟨"43", "26", some 26⟩, ⟨"44", "30", some 30⟩, ⟨"44", "33", some 33⟩, ⟨"44", "41", some 41⟩, ⟨"44", "37", some 37⟩, ⟨"48", "50", some 51⟩, ⟨"49", "41", some 41⟩, ⟨"50", "48", some 49⟩, ⟨"50", "8", some 7⟩, ⟨"50", "101", some 112⟩, ⟨"51", "50", some 51⟩, ⟨"51A", "51", some 52⟩, ⟨"53", "50", some 51⟩, ⟨"53", "51", some 52⟩, ⟨"53", "51A", some 53⟩, ⟨"54", "53", some 55⟩, ⟨"55", "50", some 51⟩, ⟨"55", "51", some 52⟩, ⟨"55", "51A", some 53⟩, ⟨"55", "57", some 59⟩, ⟨"56", "52", some 54⟩, ⟨"57", "50", some 51⟩, ⟨"57", "62", some 64⟩, ⟨"58", "50", some 51⟩, ⟨"58", "51", some 52⟩, ⟨"60", "59", some 61⟩, ⟨"60", "61", some 63⟩, ⟨"61", "59", some 61⟩, ⟨"62", "57", some 59⟩, ⟨"64", "51", some 52⟩, ⟨"64", "59", some 61⟩, ⟨"65A", "65", some 67⟩, ⟨"65A", "101B", some 114⟩, ⟨"65A", "2", some 1⟩, ⟨"65B", "65", some 67⟩, ⟨"69", "46", some 47⟩, ⟨"69A", "54", some 56⟩, ⟨"69A", "7", some 6⟩, ⟨"69A", "55", some 57⟩, ⟨"69A", "57", some 59⟩, ⟨"70", "8", some 7⟩, ⟨"72", "41", some 41⟩, ⟨"73", "8", some 7⟩, ⟨"73", "41", some 41⟩, ⟨"73A", "73B", some 80⟩, ⟨"73B", "73A", some 79⟩, ⟨"74", "73", some 78⟩, ⟨"74", "75", some 82⟩, ⟨"75", "73", some 78⟩, ⟨"75", "8", some 7⟩, ⟨"75", "41", some 41⟩, ⟨"76", "73B", some 80⟩, ⟨"76", "75", some 82⟩, ⟨"77", "73", some 78⟩, ⟨"77A", "8", some 7⟩, ⟨"77A", "9", some 8⟩, ⟨"77A", "78", some 87⟩, ⟨"77B", "73A", some 79⟩, ⟨"78", "72", some 77⟩, ⟨"78", "41", some 41⟩, ⟨"78", "43", some 44⟩, ⟨"78A", "2", some 1⟩, ⟨"78A", "65", some 67⟩, ⟨"78A", "101B", some 114⟩, ⟨"78B", "78A", some 88⟩, ⟨"79", "69", some 73⟩, ⟨"79", "46", some 47⟩, ⟨"79", "56", some 58⟩, ⟨"80", "77", some 84⟩, ⟨"80", "80", some 91⟩, ⟨"81", "28", some 28⟩, ⟨"82", "81", some 92⟩, ⟨"82", "28", some 28⟩, ⟨"84", "70", some 75⟩, ⟨"84", "72", some 77⟩, ⟨"88", "90", some 101⟩, ⟨"92", "91", some 102⟩, ⟨"94", "86", some 97⟩, ⟨"96", "35", some 35⟩, ⟨"96", "87", some 98⟩, ⟨"97", "87", some 98⟩, ⟨"97", "37", some 37⟩, ⟨"98", "8", some 7⟩, ⟨"98", "3", some 2⟩, ⟨"99", "98", some 109⟩, ⟨"101", "98", some 109⟩, ⟨"101A", "98", some 109⟩, ⟨"101B", "98", some 109⟩, ⟨"101B", "65A", some 68⟩, ⟨"102", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "41A", some 42⟩, ⟨"41", "41A", some 42⟩, ⟨"72", "41A", some 42⟩, ⟨"73", "41A", some 42⟩, ⟨"75", "41A", some 42⟩, ⟨"77A", "41A", some 42⟩, ⟨"78", "41A", some 42⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_23_rev

namespace act_2009_36_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_2009_36_rev", 2009, 36, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5", "6", some 5⟩, ⟨"5", "11", some 10⟩, ⟨"5", "19", some 18⟩, ⟨"6", "7", some 6⟩, ⟨"7", "6", some 5⟩, ⟨"8", "6", some 5⟩, ⟨"9", "6", some 5⟩, ⟨"10", "6", some 5⟩, ⟨"10", "8", some 7⟩, ⟨"11", "9", some 8⟩, ⟨"11", "6", some 5⟩, ⟨"12", "6", some 5⟩, ⟨"12", "10", some 9⟩, ⟨"13", "14", some 13⟩, ⟨"13", "17", some 16⟩, ⟨"13", "19", some 18⟩, ⟨"14", "16", some 15⟩, ⟨"15", "17", some 16⟩, ⟨"15", "14", some 13⟩, ⟨"16", "14", some 13⟩, ⟨"18", "14", some 13⟩, ⟨"18", "21", some 20⟩, ⟨"19", "14", some 13⟩, ⟨"22", "21", some 20⟩, ⟨"23", "14", some 13⟩, ⟨"23", "15", some 14⟩, ⟨"23", "17", some 16⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_36_rev

namespace act_2010_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"80A", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩]
def doc : CompactAct := ⟨"act_2010_10_rev", 2010, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "66", some 65⟩, ⟨"2", "6", some 5⟩, ⟨"2", "60", some 59⟩, ⟨"2", "62", some 61⟩, ⟨"2", "73", some 72⟩, ⟨"7", "41", some 40⟩, ⟨"12", "13", some 12⟩, ⟨"12", "23", some 22⟩, ⟨"12", "19", some 18⟩, ⟨"13", "19", some 18⟩, ⟨"13", "49", some 48⟩, ⟨"14", "13", some 12⟩, ⟨"14", "19", some 18⟩, ⟨"14", "12", some 11⟩, ⟨"15", "12", some 11⟩, ⟨"18", "16", some 15⟩, ⟨"19", "13", some 12⟩, ⟨"19", "14", some 13⟩, ⟨"21", "22", some 21⟩, ⟨"22", "18", some 17⟩, ⟨"22", "23", some 22⟩, ⟨"25", "24", some 23⟩, ⟨"26", "16", some 15⟩, ⟨"26", "24", some 23⟩, ⟨"26", "25", some 24⟩, ⟨"27", "25", some 24⟩, ⟨"28", "46", some 45⟩, ⟨"32", "49", some 48⟩, ⟨"33", "49", some 48⟩, ⟨"42", "41", some 40⟩, ⟨"47", "46", some 45⟩, ⟨"55", "46", some 45⟩, ⟨"55", "48", some 47⟩, ⟨"56", "48", some 47⟩, ⟨"56", "47", some 46⟩, ⟨"57", "9", some 8⟩, ⟨"57", "4", some 3⟩, ⟨"59", "65", some 64⟩, ⟨"59", "20", some 19⟩, ⟨"61", "60", some 59⟩, ⟨"64", "63", some 62⟩, ⟨"65", "60", some 59⟩, ⟨"66", "65", some 64⟩, ⟨"66", "60", some 59⟩, ⟨"66", "61", some 60⟩, ⟨"66", "67", some 66⟩, ⟨"67", "60", some 59⟩, ⟨"67", "62", some 61⟩, ⟨"67", "63", some 62⟩, ⟨"68", "63", some 62⟩, ⟨"69", "57", some 56⟩, ⟨"70", "69", some 68⟩, ⟨"73", "81", some 81⟩, ⟨"74", "7", some 6⟩, ⟨"76", "57", some 56⟩, ⟨"77", "75", some 74⟩, ⟨"78", "57", some 56⟩, ⟨"78", "69", some 68⟩, ⟨"80", "57", some 56⟩, ⟨"81", "60", some 59⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_10_rev

namespace act_2011_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩]
def doc : CompactAct := ⟨"act_2011_29_rev", 2011, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "12", some 11⟩, ⟨"2", "17", some 16⟩, ⟨"10", "9", some 8⟩, ⟨"12", "13", some 12⟩, ⟨"13", "12", some 11⟩, ⟨"14", "12", some 11⟩, ⟨"15", "12", some 11⟩, ⟨"15", "14", some 13⟩, ⟨"15", "20", some 19⟩, ⟨"15", "21", some 20⟩, ⟨"16", "12", some 11⟩, ⟨"18", "12", some 11⟩, ⟨"18", "19", some 18⟩, ⟨"19", "12", some 11⟩, ⟨"19", "18", some 17⟩, ⟨"20", "21", some 20⟩, ⟨"20", "26", some 25⟩, ⟨"20", "11", some 10⟩, ⟨"25", "19", some 18⟩, ⟨"25", "18", some 17⟩, ⟨"26", "10", some 9⟩, ⟨"26", "8", some 7⟩, ⟨"27", "10", some 9⟩, ⟨"29", "12", some 11⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2011_29_rev

namespace act_2012_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", false⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩]
def doc : CompactAct := ⟨"act_2012_16_rev", 2012, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "9", some 8⟩, ⟨"2", "17", some 16⟩, ⟨"2", "24", some 24⟩, ⟨"2", "5", some 4⟩, ⟨"2", "33", some 33⟩, ⟨"2", "4", some 3⟩, ⟨"2", "21", some 21⟩, ⟨"2", "25", some 25⟩, ⟨"2", "38", some 38⟩, ⟨"2", "39", some 39⟩, ⟨"5", "4", some 3⟩, ⟨"5", "2", some 1⟩, ⟨"6", "7", some 6⟩, ⟨"9", "28", some 28⟩, ⟨"9", "25", some 25⟩, ⟨"10", "15", some 14⟩, ⟨"10", "9", some 8⟩, ⟨"11", "9", some 8⟩, ⟨"11", "14", some 13⟩, ⟨"11", "15", some 14⟩, ⟨"11", "12", some 11⟩, ⟨"12", "18", some 17⟩, ⟨"13", "9", some 8⟩, ⟨"13", "14", some 13⟩, ⟨"13", "15", some 14⟩, ⟨"13", "11", some 10⟩, ⟨"15", "10", some 9⟩, ⟨"15", "16", some 15⟩, ⟨"15", "11", some 10⟩, ⟨"15", "9", some 8⟩, ⟨"15", "18", some 17⟩, ⟨"15", "19", some 18⟩, ⟨"17", "4", some 3⟩, ⟨"17", "12", some 11⟩, ⟨"17", "18", some 17⟩, ⟨"17", "19", some 18⟩, ⟨"18", "12", some 11⟩, ⟨"19A", "9", some 8⟩, ⟨"19A", "14", some 13⟩, ⟨"19A", "15", some 14⟩, ⟨"19A", "17", some 16⟩, ⟨"22", "18", some 17⟩, ⟨"22", "19", some 18⟩, ⟨"25", "26", some 26⟩, ⟨"28", "4", some 3⟩, ⟨"29", "9", some 8⟩, ⟨"31", "26", some 26⟩, ⟨"31", "30", some 30⟩, ⟨"33", "32", some 32⟩, ⟨"34", "32", some 32⟩, ⟨"35", "34", some 34⟩, ⟨"35", "25", some 25⟩, ⟨"36", "34", some 34⟩, ⟨"39", "32", some 32⟩, ⟨"39", "25", some 25⟩, ⟨"41", "4", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"11", "127", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2012_16_rev

namespace act_2012_37_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩]
def doc : CompactAct := ⟨"act_2012_37_rev", 2012, 37, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "52", some 51⟩, ⟨"5", "35", some 34⟩, ⟨"5", "30", some 29⟩, ⟨"5", "33", some 32⟩, ⟨"5", "25", some 24⟩, ⟨"5", "14", some 13⟩, ⟨"5", "13", some 12⟩, ⟨"5", "11", some 10⟩, ⟨"5", "8", some 7⟩, ⟨"5", "28", some 27⟩, ⟨"5", "6", some 5⟩, ⟨"5", "18", some 17⟩, ⟨"5", "19", some 18⟩, ⟨"5", "20", some 19⟩, ⟨"5", "26", some 25⟩, ⟨"5", "9", some 8⟩, ⟨"5", "10", some 9⟩, ⟨"7", "15", some 14⟩, ⟨"7", "6", some 5⟩, ⟨"9", "10", some 9⟩, ⟨"9", "20", some 19⟩, ⟨"9", "13", some 12⟩, ⟨"10", "48", some 47⟩, ⟨"13", "20", some 19⟩, ⟨"14", "20", some 19⟩, ⟨"14", "26", some 25⟩, ⟨"14", "1", some 0⟩, ⟨"14", "27", some 26⟩, ⟨"16", "19", some 18⟩, ⟨"16", "20", some 19⟩, ⟨"16", "21", some 20⟩, ⟨"16", "22", some 21⟩, ⟨"16", "23", some 22⟩, ⟨"16", "24", some 23⟩, ⟨"16", "25", some 24⟩, ⟨"16", "26", some 25⟩, ⟨"16", "6", some 5⟩, ⟨"17", "46", some 45⟩, ⟨"18", "19", some 18⟩, ⟨"19", "20", some 19⟩, ⟨"19", "52", some 51⟩, ⟨"19", "40", some 39⟩, ⟨"20", "52", some 51⟩, ⟨"20", "40", some 39⟩, ⟨"21", "52", some 51⟩, ⟨"21", "40", some 39⟩, ⟨"22", "52", some 51⟩, ⟨"22", "40", some 39⟩, ⟨"23", "52", some 51⟩, ⟨"23", "40", some 39⟩, ⟨"24", "52", some 51⟩, ⟨"24", "40", some 39⟩, ⟨"25", "52", some 51⟩, ⟨"25", "40", some 39⟩, ⟨"26", "52", some 51⟩, ⟨"26", "28", some 27⟩, ⟨"26", "13", some 12⟩, ⟨"26", "40", some 39⟩, ⟨"28", "20", some 19⟩, ⟨"28", "27", some 26⟩, ⟨"28", "26", some 25⟩, ⟨"28", "40", some 39⟩, ⟨"28", "29", some 28⟩, ⟨"28", "14", some 13⟩, ⟨"33", "29", some 28⟩, ⟨"41", "20", some 19⟩, ⟨"41", "19", some 18⟩, ⟨"41", "30", some 29⟩, ⟨"41", "33", some 32⟩, ⟨"42", "41", some 40⟩, ⟨"43", "40", some 39⟩, ⟨"44", "20", some 19⟩, ⟨"44", "18", some 17⟩, ⟨"47", "40", some 39⟩, ⟨"48", "10", some 9⟩, ⟨"51", "52", some 51⟩, ⟨"52", "3", some 2⟩, ⟨"52", "4", some 3⟩, ⟨"53", "17", some 16⟩, ⟨"54", "33", some 32⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2012_37_rev

namespace act_2013_18_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩]
def doc : CompactAct := ⟨"act_2013_18_rev", 2013, 18, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5", "2", some 1⟩, ⟨"7", "8", some 7⟩, ⟨"7", "2", some 1⟩, ⟨"8", "7", some 6⟩, ⟨"9", "2", some 1⟩, ⟨"9", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2013_18_rev

namespace act_2016_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", false⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩]
def doc : CompactAct := ⟨"act_2016_2_rev", 2016, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"16", "10", some 9⟩, ⟨"16", "1", some 0⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2016_2_rev

namespace act_2018_42_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩]
def doc : CompactAct := ⟨"act_2018_42_rev", 2018, 42, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "1", some 0⟩, ⟨"4", "1", some 0⟩, ⟨"4", "7", some 6⟩, ⟨"4", "2", some 1⟩, ⟨"4", "6", some 5⟩, ⟨"4", "3", some 2⟩, ⟨"11", "8", some 7⟩, ⟨"12", "8", some 7⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2018_42_rev

end IeLaw.RevisedCorpus.Shard13
