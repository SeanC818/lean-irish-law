import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard09 (Generated) — 31 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard09
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1935_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩]
def doc : CompactAct := ⟨"act_1935_23_rev", 1935, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1935_23_rev

namespace act_1957_5_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", false⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩]
def doc : CompactAct := ⟨"act_1957_5_rev", 1957, 5, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"8", "7", some 6⟩, ⟨"13", "6", some 5⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"15", "24", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1957_5_rev

namespace act_1961_41_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"49A", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"51A", true⟩, ⟨"51B", true⟩, ⟨"51C", true⟩, ⟨"51D", true⟩, ⟨"51E", true⟩, ⟨"51F", true⟩, ⟨"51G", true⟩, ⟨"51H", true⟩, ⟨"51I", true⟩, ⟨"51J", true⟩, ⟨"51K", true⟩, ⟨"51L", true⟩, ⟨"51M", true⟩, ⟨"51N", true⟩, ⟨"51O", true⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩]
def doc : CompactAct := ⟨"act_1961_41_rev", 1961, 41, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5", "4", some 3⟩, ⟨"15", "34", some 33⟩, ⟨"17", "35", some 34⟩, ⟨"18", "14", some 13⟩, ⟨"18", "38", some 37⟩, ⟨"18", "46", some 45⟩, ⟨"19", "34", some 33⟩, ⟨"19", "38", some 37⟩, ⟨"24", "23", some 22⟩, ⟨"25", "23", some 22⟩, ⟨"27", "22", some 21⟩, ⟨"29", "22", some 21⟩, ⟨"29", "35", some 34⟩, ⟨"30", "9", some 8⟩, ⟨"34", "31", some 30⟩, ⟨"35", "34", some 33⟩, ⟨"35", "21", some 20⟩, ⟨"36", "34", some 33⟩, ⟨"36", "62", some 77⟩, ⟨"37", "34", some 33⟩, ⟨"38", "34", some 33⟩, ⟨"40", "34", some 33⟩, ⟨"41", "34", some 33⟩, ⟨"42", "34", some 33⟩, ⟨"43", "34", some 33⟩, ⟨"44", "34", some 33⟩, ⟨"45", "35", some 34⟩, ⟨"49", "48", some 47⟩, ⟨"49", "47", some 46⟩, ⟨"51F", "51D", some 55⟩, ⟨"51F", "51E", some 56⟩, ⟨"51H", "51L", some 63⟩, ⟨"51H", "51I", some 60⟩, ⟨"51I", "51J", some 61⟩, ⟨"51N", "51I", some 60⟩, ⟨"51O", "51I", some 60⟩, ⟨"56", "34", some 33⟩, ⟨"56", "46", some 45⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1961_41_rev

namespace act_1964_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩]
def doc : CompactAct := ⟨"act_1964_17_rev", 1964, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1964_17_rev

namespace act_1965_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4B", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"67A", true⟩, ⟨"67B", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"69A", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"72A", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", false⟩, ⟨"96", true⟩, ⟨"97", false⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", false⟩, ⟨"111", true⟩, ⟨"111A", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"113A", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩]
def doc : CompactAct := ⟨"act_1965_27_rev", 1965, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "6", some 7⟩, ⟨"3", "14", some 15⟩, ⟨"3", "111", some 117⟩, ⟨"3", "111A", some 118⟩, ⟨"3", "4", some 3⟩, ⟨"3", "30", some 32⟩, ⟨"4A", "4B", some 5⟩, ⟨"4A", "75", some 81⟩, ⟨"4A", "60", some 62⟩, ⟨"4B", "4A", some 4⟩, ⟨"4B", "71", some 76⟩, ⟨"4B", "117", some 125⟩, ⟨"4B", "111", some 117⟩, ⟨"4B", "111A", some 118⟩, ⟨"4B", "115", some 123⟩, ⟨"4B", "4B", some 5⟩, ⟨"6", "56", some 58⟩, ⟨"9", "118", some 126⟩, ⟨"27A", "3", some 2⟩, ⟨"50", "20", some 21⟩, ⟨"50", "60", some 62⟩, ⟨"52", "53", some 55⟩, ⟨"52", "20", some 21⟩, ⟨"55", "56", some 58⟩, ⟨"56", "57", some 59⟩, ⟨"56", "55", some 57⟩, ⟨"58", "57", some 59⟩, ⟨"58", "56", some 58⟩, ⟨"60", "57", some 59⟩, ⟨"67", "67B", some 71⟩, ⟨"67A", "67B", some 71⟩, ⟨"68", "4B", some 5⟩, ⟨"69A", "4B", some 5⟩, ⟨"71", "70", some 75⟩, ⟨"103", "102", some 108⟩, ⟨"104", "102", some 108⟩, ⟨"106", "82", some 88⟩, ⟨"111A", "117", some 125⟩, ⟨"112", "111", some 117⟩, ⟨"112", "111A", some 118⟩, ⟨"115", "114", some 122⟩, ⟨"118", "117", some 125⟩, ⟨"120", "117", some 125⟩, ⟨"121", "117", some 125⟩, ⟨"121", "120", some 128⟩, ⟨"123", "10", some 11⟩, ⟨"130", "65", some 67⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1965_27_rev

namespace act_1967_5_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", false⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩]
def doc : CompactAct := ⟨"act_1967_5_rev", 1967, 5, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"20", "7", some 6⟩, ⟨"20", "5", some 4⟩, ⟨"29", "27", some 26⟩, ⟨"35", "27", some 26⟩, ⟨"39", "27", some 26⟩, ⟨"44", "27", some 26⟩, ⟨"45", "26", some 25⟩, ⟨"45", "27", some 26⟩, ⟨"45", "31", some 30⟩, ⟨"45", "35", some 34⟩, ⟨"49", "22", some 21⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "11", some 10⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1967_5_rev

namespace act_1967_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"24A", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"42A", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", false⟩, ⟨"50", true⟩]
def doc : CompactAct := ⟨"act_1967_8_rev", 1967, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1967_8_rev

namespace act_1986_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩]
def doc : CompactAct := ⟨"act_1986_16_rev", 1986, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"15", "16", some 15⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1986_16_rev

namespace act_1986_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩]
def doc : CompactAct := ⟨"act_1986_24_rev", 1986, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1986_24_rev

namespace act_1993_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩]
def doc : CompactAct := ⟨"act_1993_20_rev", 1993, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"13", "4", some 3⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1993_20_rev

namespace act_1994_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩]
def doc : CompactAct := ⟨"act_1994_9_rev", 1994, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "27", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1994_9_rev

namespace act_1995_32_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"11B", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"24A", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"36A", true⟩, ⟨"36B", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩]
def doc : CompactAct := ⟨"act_1995_32_rev", 1995, 32, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "28", some 32⟩, ⟨"1", "10", some 9⟩, ⟨"1", "29", some 33⟩, ⟨"1", "2", some 1⟩, ⟨"1", "19", some 22⟩, ⟨"1", "30", some 34⟩, ⟨"1", "25", some 29⟩, ⟨"1", "27", some 31⟩, ⟨"1", "11", some 12⟩, ⟨"10B", "10A", some 10⟩, ⟨"10B", "5", some 4⟩, ⟨"11", "10", some 9⟩, ⟨"11", "23", some 26⟩, ⟨"11", "5", some 4⟩, ⟨"19", "37", some 43⟩, ⟨"20", "29", some 33⟩, ⟨"22", "21", some 24⟩, ⟨"22", "11", some 12⟩, ⟨"23", "11", some 12⟩, ⟨"23", "21", some 24⟩, ⟨"23", "12", some 15⟩, ⟨"25", "26", some 30⟩, ⟨"25", "11", some 12⟩, ⟨"26", "37", some 43⟩, ⟨"26", "29", some 33⟩, ⟨"26", "28", some 32⟩, ⟨"26", "3", some 2⟩, ⟨"27", "11", some 12⟩, ⟨"27", "28", some 32⟩, ⟨"28", "37", some 43⟩, ⟨"28", "29", some 33⟩, ⟨"29", "37", some 43⟩, ⟨"30", "27", some 31⟩, ⟨"31", "11", some 12⟩, ⟨"33", "11", some 12⟩, ⟨"33", "34", some 38⟩, ⟨"33", "29", some 33⟩, ⟨"35", "33", some 37⟩, ⟨"35", "34", some 38⟩, ⟨"35", "29", some 33⟩, ⟨"36B", "36A", some 41⟩, ⟨"36B", "29", some 33⟩, ⟨"37", "33", some 37⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1995_32_rev

namespace act_1996_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_1996_1_rev", 1996, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"1", "3", some 2⟩, ⟨"1", "4", some 3⟩, ⟨"1", "5", some 4⟩, ⟨"2", "6", some 5⟩, ⟨"2", "7", some 6⟩, ⟨"2", "13", some 13⟩, ⟨"3", "6", some 5⟩, ⟨"3", "7", some 6⟩, ⟨"3", "9", some 9⟩, ⟨"3", "22", some 22⟩, ⟨"3", "13", some 13⟩, ⟨"4", "7", some 6⟩, ⟨"4", "9", some 9⟩, ⟨"4", "3", some 2⟩, ⟨"5", "6", some 5⟩, ⟨"6", "2", some 1⟩, ⟨"7", "6", some 5⟩, ⟨"8", "9", some 9⟩, ⟨"9", "11", some 11⟩, ⟨"11", "6", some 5⟩, ⟨"13", "6", some 5⟩, ⟨"15", "7", some 6⟩, ⟨"16", "9", some 9⟩, ⟨"18", "17", some 17⟩, ⟨"18", "20", some 20⟩, ⟨"23", "3", some 2⟩, ⟨"23", "5", some 4⟩, ⟨"25", "6", some 5⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"8A", "34", none⟩, ⟨"16", "32", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1996_1_rev

namespace act_1996_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"10C", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"14B", true⟩, ⟨"14C", true⟩, ⟨"14D", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"27B", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"31A", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"34A", true⟩, ⟨"34B", true⟩, ⟨"34C", true⟩, ⟨"34D", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"37A", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"39A", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"42A", true⟩, ⟨"42B", true⟩, ⟨"42C", false⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"44A", false⟩, ⟨"44B", false⟩, ⟨"44C", false⟩, ⟨"44D", false⟩, ⟨"44E", false⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"46A", false⟩, ⟨"46B", false⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"48A", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"54", true⟩, ⟨"53B", true⟩, ⟨"53C", true⟩, ⟨"53D", true⟩, ⟨"53E", true⟩, ⟨"53F", true⟩, ⟨"53G", true⟩, ⟨"53H", true⟩, ⟨"53I", true⟩, ⟨"53J", true⟩, ⟨"53K", true⟩, ⟨"53L", true⟩, ⟨"53M", true⟩, ⟨"55", true⟩, ⟨"55A", true⟩, ⟨"56", true⟩, ⟨"56A", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", false⟩, ⟨"63", true⟩, ⟨"64", false⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", false⟩, ⟨"73", true⟩, ⟨"73A", true⟩, ⟨"74", false⟩, ⟨"75", true⟩, ⟨"75A", true⟩, ⟨"76", true⟩, ⟨"76A", true⟩, ⟨"77", true⟩]
def doc : CompactAct := ⟨"act_1996_10_rev", 1996, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5", "14A", some 18⟩, ⟨"5", "10A", some 10⟩, ⟨"5", "14C", some 20⟩, ⟨"5", "40", some 57⟩, ⟨"5", "3", some 2⟩, ⟨"5", "34", some 45⟩, ⟨"5", "37", some 52⟩, ⟨"7", "7", some 6⟩, ⟨"7", "1", some 0⟩, ⟨"7", "8", some 7⟩, ⟨"10", "34", some 45⟩, ⟨"10B", "34", some 45⟩, ⟨"11", "69", some 112⟩, ⟨"11A", "32", some 43⟩, ⟨"12", "11", some 13⟩, ⟨"13", "11", some 13⟩, ⟨"14A", "14C", some 20⟩, ⟨"14B", "14C", some 20⟩, ⟨"14C", "14A", some 18⟩, ⟨"14D", "14", some 17⟩, ⟨"14D", "14C", some 20⟩, ⟨"15", "41", some 58⟩, ⟨"15", "39", some 55⟩, ⟨"21A", "32", some 43⟩, ⟨"22", "24", some 32⟩, ⟨"22", "26", some 34⟩, ⟨"22", "21A", some 29⟩, ⟨"22", "32", some 43⟩, ⟨"22", "37A", some 53⟩, ⟨"22", "23", some 31⟩, ⟨"22", "3", some 2⟩, ⟨"23", "22", some 30⟩, ⟨"23", "24", some 32⟩, ⟨"24", "22", some 30⟩, ⟨"26", "23", some 31⟩, ⟨"27B", "21A", some 29⟩, ⟨"27B", "22", some 30⟩, ⟨"28", "7", some 6⟩, ⟨"29", "21A", some 29⟩, ⟨"29", "7", some 6⟩, ⟨"32", "21A", some 29⟩, ⟨"32", "39", some 55⟩, ⟨"33", "35", some 50⟩, ⟨"33", "75", some 119⟩, ⟨"33", "29", some 39⟩, ⟨"34", "22", some 30⟩, ⟨"34", "19", some 26⟩, ⟨"34", "33", some 44⟩, ⟨"34", "34D", some 49⟩, ⟨"34", "34A", some 46⟩, ⟨"34", "18", some 25⟩, ⟨"34", "35", some 50⟩, ⟨"34", "21A", some 29⟩, ⟨"34", "27", some 35⟩, ⟨"34", "32", some 43⟩, ⟨"34A", "34", some 45⟩, ⟨"34A", "34D", some 49⟩, ⟨"34A", "19", some 26⟩, ⟨"34B", "34", some 45⟩, ⟨"34B", "50", some 78⟩, ⟨"34B", "34D", some 49⟩, ⟨"34C", "34", some 45⟩, ⟨"34C", "41", some 58⟩, ⟨"34C", "32", some 43⟩, ⟨"34D", "32", some 43⟩, ⟨"34D", "55", some 96⟩, ⟨"34D", "34A", some 46⟩, ⟨"34D", "57", some 100⟩, ⟨"35", "34", some 45⟩, ⟨"37", "38", some 54⟩, ⟨"37", "46", some 71⟩, ⟨"38", "29", some 39⟩, ⟨"38", "32", some 43⟩, ⟨"38", "3", some 2⟩, ⟨"39", "34", some 45⟩, ⟨"39A", "39", some 55⟩, ⟨"40", "45", some 70⟩, ⟨"40", "40", some 57⟩, ⟨"40", "42", some 59⟩, ⟨"40", "53", some 81⟩, ⟨"40", "32", some 43⟩, ⟨"40", "47", some 74⟩, ⟨"40", "57", some 100⟩, ⟨"41", "40", some 57⟩, ⟨"41", "15", some 22⟩, ⟨"41", "53", some 81⟩, ⟨"41", "46", some 71⟩, ⟨"41", "34", some 45⟩, ⟨"41", "39", some 55⟩, ⟨"42", "40", some 57⟩, ⟨"42", "46", some 71⟩, ⟨"42", "45", some 70⟩, ⟨"42", "50", some 78⟩, ⟨"42", "42", some 59⟩, ⟨"42A", "42", some 59⟩, ⟨"43", "42", some 59⟩, ⟨"43", "40", some 57⟩, ⟨"43", "45", some 70⟩, ⟨"44", "42", some 59⟩, ⟨"45", "42", some 59⟩, ⟨"46", "40", some 57⟩, ⟨"46", "48", some 75⟩, ⟨"47", "50", some 78⟩, ⟨"47", "40", some 57⟩, ⟨"47", "53", some 81⟩, ⟨"48", "50", some 78⟩, ⟨"48A", "40", some 57⟩, ⟨"48A", "46", some 71⟩, ⟨"50", "34", some 45⟩, ⟨"50", "34A", some 46⟩, ⟨"50", "34B", some 47⟩, ⟨"50", "40", some 57⟩, ⟨"50", "46", some 71⟩, ⟨"50", "47", some 74⟩, ⟨"50", "48", some 75⟩, ⟨"50", "42", some 59⟩, ⟨"51", "39", some 55⟩, ⟨"53A", "53", some 81⟩, ⟨"54", "34", some 45⟩, ⟨"54", "29", some 39⟩, ⟨"54", "40", some 57⟩, ⟨"53B", "39", some 55⟩, ⟨"53C", "53D", some 86⟩, ⟨"53E", "53D", some 86⟩, ⟨"53F", "53D", some 86⟩, ⟨"53F", "53E", some 87⟩, ⟨"53G", "53J", some 92⟩, ⟨"53L", "53K", some 93⟩, ⟨"55A", "55", some 96⟩, ⟨"57", "34", some 45⟩, ⟨"58", "34", some 45⟩, ⟨"61", "36", some 51⟩, ⟨"68", "39", some 55⟩, ⟨"68", "34", some 45⟩, ⟨"71", "38", some 54⟩, ⟨"71", "32", some 43⟩, ⟨"73A", "11", some 13⟩, ⟨"75", "35", some 50⟩, ⟨"76", "49", some 77⟩, ⟨"76A", "40", some 57⟩, ⟨"77", "34", some 45⟩, ⟨"77", "39", some 55⟩, ⟨"77", "40", some 57⟩, ⟨"77", "46", some 71⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"5", "74", some 118⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"14", "83", none⟩, ⟨"39A", "82", none⟩, ⟨"54", "177T", none⟩, ⟨"75", "140", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1996_10_rev

namespace act_2000_41_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩]
def doc : CompactAct := ⟨"act_2000_41_rev", 2000, 41, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"1", "3", some 2⟩, ⟨"4", "5", some 4⟩, ⟨"8", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"4", "985A", none⟩, ⟨"5", "285", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2000_41_rev

namespace act_2001_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"15", true⟩]
def doc : CompactAct := ⟨"act_2001_17_rev", 2001, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2001_17_rev

namespace act_2001_37_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"22A", true⟩, ⟨"22B", true⟩, ⟨"22C", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"26A", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", false⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", false⟩, ⟨"35A", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", false⟩, ⟨"49A", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", false⟩, ⟨"59", false⟩, ⟨"60", false⟩, ⟨"61", false⟩, ⟨"62", false⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"66A", true⟩, ⟨"66B", true⟩, ⟨"66C", true⟩, ⟨"66D", true⟩, ⟨"66E", true⟩, ⟨"66F", true⟩, ⟨"66G", true⟩, ⟨"66H", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", false⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", false⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", false⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", false⟩, ⟨"90", false⟩, ⟨"91", false⟩, ⟨"92", false⟩, ⟨"93", false⟩, ⟨"94", false⟩, ⟨"95", false⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", false⟩, ⟨"101", false⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"103A", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"126A", true⟩, ⟨"126B", true⟩, ⟨"126C", true⟩, ⟨"126D", true⟩, ⟨"126E", true⟩, ⟨"126F", true⟩, ⟨"126G", true⟩, ⟨"126H", true⟩, ⟨"126I", true⟩, ⟨"126J", true⟩, ⟨"126K", true⟩, ⟨"126L", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"128A", true⟩, ⟨"128B", true⟩, ⟨"128C", true⟩, ⟨"128D", true⟩, ⟨"128E", true⟩, ⟨"128F", true⟩, ⟨"129", false⟩, ⟨"129A", true⟩, ⟨"129B", true⟩, ⟨"129C", true⟩, ⟨"129D", true⟩, ⟨"129E", true⟩, ⟨"129F", true⟩, ⟨"129G", true⟩, ⟨"129H", true⟩, ⟨"129I", true⟩, ⟨"129J", true⟩, ⟨"129K", true⟩, ⟨"129L", true⟩, ⟨"129M", true⟩, ⟨"129N", true⟩, ⟨"129O", true⟩, ⟨"129P", true⟩]
def sc_1 : Array CompactSec := #[⟨"129Q", true⟩, ⟨"129R", true⟩, ⟨"129S", true⟩, ⟨"129T", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"131A", true⟩, ⟨"131B", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"134A", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"149A", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", false⟩, ⟨"186", false⟩, ⟨"187", false⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", false⟩, ⟨"196", false⟩, ⟨"197", false⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", true⟩, ⟨"211", true⟩, ⟨"211A", true⟩, ⟨"211B", true⟩, ⟨"211C", true⟩, ⟨"211D", true⟩, ⟨"211E", true⟩, ⟨"211F", true⟩, ⟨"212", true⟩, ⟨"213", true⟩, ⟨"214", true⟩, ⟨"215", true⟩, ⟨"216", true⟩, ⟨"217", true⟩, ⟨"218", true⟩, ⟨"219", true⟩, ⟨"220", true⟩, ⟨"221", true⟩, ⟨"222", true⟩, ⟨"223", true⟩, ⟨"224", true⟩, ⟨"225", true⟩, ⟨"226", true⟩, ⟨"227", true⟩, ⟨"228", true⟩, ⟨"229", true⟩, ⟨"230", false⟩, ⟨"231", true⟩, ⟨"232", true⟩, ⟨"233", true⟩, ⟨"234", true⟩, ⟨"235", true⟩, ⟨"236", true⟩, ⟨"237", true⟩, ⟨"237A", true⟩, ⟨"238", true⟩, ⟨"239", true⟩, ⟨"240", true⟩, ⟨"241", true⟩, ⟨"242", true⟩, ⟨"243", true⟩, ⟨"244", true⟩, ⟨"245", true⟩, ⟨"246", true⟩, ⟨"247", true⟩]
def doc : CompactAct := ⟨"act_2001_37_rev", 2001, 37, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"1", "243", some 308⟩, ⟨"1", "247", some 312⟩, ⟨"2", "10", some 9⟩, ⟨"2", "221", some 285⟩, ⟨"2", "19", some 19⟩, ⟨"2", "31", some 36⟩, ⟨"2", "144", some 201⟩, ⟨"2", "11", some 10⟩, ⟨"2", "134", some 190⟩, ⟨"2", "133", some 189⟩, ⟨"2", "116", some 132⟩, ⟨"2", "9", some 8⟩, ⟨"2", "149", some 206⟩, ⟨"2", "52", some 59⟩, ⟨"2", "103", some 118⟩, ⟨"2", "23", some 27⟩, ⟨"2", "97", some 112⟩, ⟨"2", "46", some 52⟩, ⟨"2", "22A", some 24⟩, ⟨"2", "22B", some 25⟩, ⟨"2", "17", some 17⟩, ⟨"2", "24", some 28⟩, ⟨"2", "48", some 54⟩, ⟨"2", "21", some 22⟩, ⟨"4", "199", some 257⟩, ⟨"4", "7", some 6⟩, ⟨"4", "72", some 87⟩, ⟨"7", "161", some 219⟩, ⟨"10", "227", some 291⟩, ⟨"11", "10", some 9⟩, ⟨"11", "73", some 88⟩, ⟨"12", "14", some 14⟩, ⟨"12", "19", some 19⟩, ⟨"13", "161", some 219⟩, ⟨"13", "182", some 240⟩, ⟨"13A", "13", some 12⟩, ⟨"19", "16", some 16⟩, ⟨"19", "18", some 18⟩, ⟨"19", "27", some 32⟩, ⟨"19A", "19", some 19⟩, ⟨"21", "22", some 23⟩, ⟨"22A", "23", some 27⟩, ⟨"22B", "131A", some 186⟩, ⟨"23", "22A", some 24⟩, ⟨"23", "10", some 9⟩, ⟨"26A", "26", some 30⟩, ⟨"28", "23", some 27⟩, ⟨"31", "32", some 37⟩, ⟨"31", "34", some 39⟩, ⟨"32", "31", some 36⟩, ⟨"32", "23", some 27⟩, ⟨"32", "22A", some 24⟩, ⟨"36", "37", some 43⟩, ⟨"36", "33", some 38⟩, ⟨"36", "34", some 39⟩, ⟨"36", "26", some 30⟩, ⟨"38", "37", some 43⟩, ⟨"48", "54", some 61⟩, ⟨"48", "49A", some 56⟩, ⟨"49A", "51", some 58⟩, ⟨"49A", "45", some 51⟩, ⟨"51", "17", some 17⟩, ⟨"51", "50", some 57⟩, ⟨"54", "52", some 59⟩, ⟨"54", "45", some 51⟩, ⟨"63", "64", some 71⟩, ⟨"63", "65", some 72⟩, ⟨"63", "66", some 73⟩, ⟨"66", "66B", some 75⟩, ⟨"66", "67", some 82⟩, ⟨"66", "128B", some 158⟩, ⟨"66A", "66B", some 75⟩, ⟨"66B", "66C", some 76⟩, ⟨"66C", "66H", some 81⟩, ⟨"66C", "128B", some 158⟩, ⟨"66C", "66F", some 79⟩, ⟨"66D", "66C", some 76⟩, ⟨"66E", "128B", some 158⟩, ⟨"66E", "66C", some 76⟩, ⟨"66F", "128B", some 158⟩, ⟨"66F", "66C", some 76⟩, ⟨"66H", "66C", some 76⟩, ⟨"66H", "66E", some 78⟩, ⟨"66H", "128B", some 158⟩, ⟨"67", "66", some 73⟩, ⟨"71", "69", some 84⟩, ⟨"72", "2", some 1⟩, ⟨"73", "72", some 87⟩, ⟨"82", "3", some 2⟩, ⟨"82", "4", some 3⟩, ⟨"82", "83", some 98⟩, ⟨"87", "85", some 100⟩, ⟨"88", "85", some 100⟩, ⟨"97", "107", some 123⟩, ⟨"97", "109", some 125⟩, ⟨"97", "129K", some 174⟩, ⟨"97", "99", some 114⟩, ⟨"98", "106", some 122⟩, ⟨"102", "133", some 189⟩, ⟨"102", "103", some 118⟩, ⟨"103", "102", some 117⟩, ⟨"103A", "103", some 118⟩, ⟨"108", "104", some 120⟩, ⟨"108", "107", some 123⟩, ⟨"109", "110", some 126⟩, ⟨"110", "109", some 125⟩, ⟨"111", "107", some 123⟩, ⟨"112", "140", some 197⟩, ⟨"112", "120", some 136⟩, ⟨"114", "122", some 138⟩, ⟨"114", "120", some 136⟩, ⟨"114", "115", some 131⟩, ⟨"114", "116", some 132⟩, ⟨"116", "117", some 133⟩, ⟨"116", "126", some 142⟩, ⟨"116", "119", some 135⟩, ⟨"118", "107", some 123⟩, ⟨"120", "117", some 133⟩, ⟨"121", "124", some 140⟩, ⟨"121", "120", some 136⟩, ⟨"126A", "126L", some 154⟩, ⟨"126A", "126C", some 145⟩, ⟨"126A", "126D", some 146⟩, ⟨"126C", "126D", some 146⟩, ⟨"126C", "126K", some 153⟩, ⟨"126D", "126A", some 143⟩, ⟨"126F", "126E", some 147⟩, ⟨"126G", "126C", some 145⟩, ⟨"126H", "126I", some 151⟩, ⟨"126I", "126H", some 150⟩, ⟨"126J", "126I", some 151⟩, ⟨"126L", "126J", some 152⟩, ⟨"126L", "126C", some 145⟩, ⟨"127", "64", some 71⟩, ⟨"127", "128", some 156⟩, ⟨"128A", "128D", some 160⟩, ⟨"128A", "49A", some 56⟩, ⟨"128A", "66", some 73⟩, ⟨"128A", "66B", some 75⟩, ⟨"128A", "128", some 156⟩, ⟨"128B", "66C", some 76⟩, ⟨"128B", "66", some 73⟩, ⟨"128B", "49A", some 56⟩, ⟨"128B", "140", some 197⟩, ⟨"128C", "128A", some 157⟩, ⟨"128C", "128E", some 161⟩, ⟨"128D", "154", some 212⟩, ⟨"128E", "49A", some 56⟩, ⟨"128E", "66", some 73⟩, ⟨"128E", "128C", some 159⟩, ⟨"128E", "128", some 156⟩, ⟨"128E", "128B", some 158⟩, ⟨"128E", "128F", some 162⟩, ⟨"128F", "126A", some 143⟩, ⟨"128F", "126L", some 154⟩, ⟨"128F", "128B", some 158⟩, ⟨"128F", "66", some 73⟩, ⟨"128F", "128F", some 162⟩, ⟨"128F", "49A", some 56⟩, ⟨"129A", "129L", some 175⟩, ⟨"129A", "129M", some 176⟩, ⟨"129A", "129I", some 172⟩, ⟨"129A", "129N", some 177⟩, ⟨"129A", "129K", some 174⟩, ⟨"129A", "129C", some 166⟩, ⟨"129A", "129B", some 165⟩, ⟨"129A", "129G", some 170⟩, ⟨"129B", "129S", some 182⟩, ⟨"129B", "129D", some 167⟩, ⟨"129B", "129E", some 168⟩, ⟨"129C", "129B", some 165⟩, ⟨"129C", "129H", some 171⟩, ⟨"129E", "129D", some 167⟩, ⟨"129F", "129E", some 168⟩, ⟨"129G", "129F", some 169⟩, ⟨"129I", "129B", some 165⟩, ⟨"129J", "129L", some 175⟩, ⟨"129K", "129B", some 165⟩, ⟨"129M", "129J", some 173⟩, ⟨"129N", "129M", some 176⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"129P", "129N", some 177⟩, ⟨"129T", "129S", some 182⟩, ⟨"129T", "129B", some 165⟩, ⟨"131", "131A", some 186⟩, ⟨"131", "131B", some 187⟩, ⟨"131", "145", some 202⟩, ⟨"131A", "22A", some 24⟩, ⟨"131A", "51", some 58⟩, ⟨"132", "153", some 211⟩, ⟨"132", "136", some 193⟩, ⟨"133", "134", some 190⟩, ⟨"133", "138", some 195⟩, ⟨"134A", "126C", some 145⟩, ⟨"134A", "103", some 118⟩, ⟨"136", "105", some 121⟩, ⟨"140", "34", some 39⟩, ⟨"142", "143", some 200⟩, ⟨"142", "141", some 198⟩, ⟨"144", "145", some 202⟩, ⟨"145", "146", some 203⟩, ⟨"145", "147", some 204⟩, ⟨"145", "6", some 5⟩, ⟨"147", "145", some 202⟩, ⟨"149", "132", some 188⟩, ⟨"151", "154", some 212⟩, ⟨"152", "154", some 212⟩, ⟨"154", "148", some 205⟩, ⟨"154", "151", some 209⟩, ⟨"155", "156", some 214⟩, ⟨"157", "142", some 199⟩, ⟨"159", "149", some 206⟩, ⟨"162", "6", some 5⟩, ⟨"165", "10", some 9⟩, ⟨"165", "26", some 30⟩, ⟨"166", "167", some 225⟩, ⟨"166", "175", some 233⟩, ⟨"166", "173", some 231⟩, ⟨"166", "169", some 227⟩, ⟨"166", "174", some 232⟩, ⟨"166", "171", some 229⟩, ⟨"167", "169", some 227⟩, ⟨"167", "171", some 229⟩, ⟨"169", "174", some 232⟩, ⟨"170", "169", some 227⟩, ⟨"171", "167", some 225⟩, ⟨"171", "175", some 233⟩, ⟨"171", "13", some 12⟩, ⟨"171", "166", some 224⟩, ⟨"172", "167", some 225⟩, ⟨"172", "171", some 229⟩, ⟨"174", "171", some 229⟩, ⟨"174", "167", some 225⟩, ⟨"174", "169", some 227⟩, ⟨"174", "181", some 239⟩, ⟨"175", "167", some 225⟩, ⟨"176", "175", some 233⟩, ⟨"176", "167", some 225⟩, ⟨"178", "154", some 212⟩, ⟨"180", "167", some 225⟩, ⟨"181", "171", some 229⟩, ⟨"181", "177", some 235⟩, ⟨"182", "181", some 239⟩, ⟨"182", "171", some 229⟩, ⟨"184", "11", some 10⟩, ⟨"184", "213", some 277⟩, ⟨"189", "192", some 250⟩, ⟨"189", "191", some 249⟩, ⟨"190", "192", some 250⟩, ⟨"192", "189", some 247⟩, ⟨"192", "190", some 248⟩, ⟨"194", "189", some 247⟩, ⟨"194", "190", some 248⟩, ⟨"194", "192", some 250⟩, ⟨"194", "191", some 249⟩, ⟨"199", "205", some 263⟩, ⟨"199", "206", some 264⟩, ⟨"199", "4", some 3⟩, ⟨"200", "206", some 264⟩, ⟨"200", "201", some 259⟩, ⟨"201", "200", some 258⟩, ⟨"202", "201", some 259⟩, ⟨"204", "205", some 263⟩, ⟨"208", "206", some 264⟩, ⟨"209", "88", some 103⟩, ⟨"210", "3", some 2⟩, ⟨"211A", "211B", some 271⟩, ⟨"211B", "211E", some 274⟩, ⟨"211C", "211B", some 271⟩, ⟨"211D", "211B", some 271⟩, ⟨"211E", "211B", some 271⟩, ⟨"211E", "211C", some 272⟩, ⟨"211F", "211E", some 274⟩, ⟨"212", "216", some 280⟩, ⟨"213", "212", some 276⟩, ⟨"214", "213", some 277⟩, ⟨"214", "153", some 211⟩, ⟨"214", "212", some 276⟩, ⟨"215", "218", some 282⟩, ⟨"215", "217", some 281⟩, ⟨"215", "216", some 280⟩, ⟨"216", "220", some 284⟩, ⟨"217", "26", some 30⟩, ⟨"217", "17", some 17⟩, ⟨"219", "22", some 23⟩, ⟨"226", "225", some 289⟩, ⟨"227", "10", some 9⟩, ⟨"227", "2", some 1⟩, ⟨"229", "149", some 206⟩, ⟨"237A", "4", some 3⟩, ⟨"237A", "63", some 70⟩, ⟨"241", "239", some 304⟩, ⟨"241", "240", some 305⟩, ⟨"241", "9", some 8⟩, ⟨"247", "12", some 11⟩, ⟨"247", "106", some 122⟩, ⟨"247", "156", some 214⟩, ⟨"247", "175", some 233⟩, ⟨"247", "179", some 237⟩, ⟨"247", "211", some 269⟩, ⟨"247", "214", some 278⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"162", "70", some 85⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"215", "10A", none⟩, ⟨"216", "10A", none⟩, ⟨"247", "249", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2001_37_rev

namespace act_2003_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩]
def doc : CompactAct := ⟨"act_2003_10_rev", 2003, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"2", "37", some 36⟩, ⟨"2", "6", some 5⟩, ⟨"3", "5", some 4⟩, ⟨"8", "25", some 24⟩, ⟨"11", "23", some 22⟩, ⟨"11", "8", some 7⟩, ⟨"12", "38", some 37⟩, ⟨"14", "16", some 15⟩, ⟨"16", "14", some 13⟩, ⟨"19", "23", some 22⟩, ⟨"22", "23", some 22⟩, ⟨"23", "11", some 10⟩, ⟨"24", "8", some 7⟩, ⟨"25", "8", some 7⟩, ⟨"25", "24", some 23⟩, ⟨"25", "26", some 25⟩, ⟨"26", "8", some 7⟩, ⟨"31", "18", some 17⟩, ⟨"33", "32", some 31⟩, ⟨"36", "35", some 34⟩, ⟨"42", "38", some 37⟩, ⟨"42", "39", some 38⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_10_rev

namespace act_2004_29_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_2004_29_rev", 2004, 29, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "2", some 1⟩, ⟨"3", "7", some 6⟩, ⟨"4", "2", some 1⟩, ⟨"5", "4", some 3⟩, ⟨"6", "2", some 1⟩, ⟨"7", "3", some 2⟩, ⟨"8", "2", some 1⟩, ⟨"8", "7", some 6⟩, ⟨"9", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_29_rev

namespace act_2004_30_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩]
def doc : CompactAct := ⟨"act_2004_30_rev", 2004, 30, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "36", some 35⟩, ⟨"1", "19", some 18⟩, ⟨"1", "3", some 2⟩, ⟨"1", "26", some 25⟩, ⟨"1", "8", some 7⟩, ⟨"3", "5", some 4⟩, ⟨"3", "4", some 3⟩, ⟨"3", "9", some 8⟩, ⟨"3", "11", some 10⟩, ⟨"3", "8", some 7⟩, ⟨"5", "4", some 3⟩, ⟨"5", "3", some 2⟩, ⟨"6", "5", some 4⟩, ⟨"6", "3", some 2⟩, ⟨"7", "6", some 5⟩, ⟨"8", "4", some 3⟩, ⟨"9", "3", some 2⟩, ⟨"9", "13", some 12⟩, ⟨"10", "8", some 7⟩, ⟨"11", "3", some 2⟩, ⟨"11", "8", some 7⟩, ⟨"12", "8", some 7⟩, ⟨"20", "13", some 12⟩, ⟨"22", "23", some 22⟩, ⟨"27", "41", some 40⟩, ⟨"28", "21", some 20⟩, ⟨"32", "34", some 33⟩, ⟨"36", "13", some 12⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_30_rev

namespace act_2007_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩]
def doc : CompactAct := ⟨"act_2007_8_rev", 2007, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "37", some 36⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"27", "220", none⟩, ⟨"29", "242", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2007_8_rev

namespace act_2008_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", false⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩]
def doc : CompactAct := ⟨"act_2008_17_rev", 2008, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "8", some 7⟩, ⟨"8", "10", some 9⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2008_17_rev

namespace act_2009_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"14B", true⟩, ⟨"14C", true⟩, ⟨"14D", true⟩, ⟨"14E", true⟩, ⟨"14F", true⟩, ⟨"14G", true⟩, ⟨"14H", true⟩, ⟨"14I", true⟩, ⟨"14J", true⟩, ⟨"14K", true⟩, ⟨"14L", true⟩, ⟨"14M", true⟩, ⟨"14N", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"24A", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"27A", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"45A", true⟩, ⟨"45AA", true⟩, ⟨"45B", true⟩, ⟨"45C", true⟩, ⟨"45D", true⟩, ⟨"46", true⟩, ⟨"46A", true⟩, ⟨"47", true⟩, ⟨"47A", true⟩, ⟨"48", true⟩, ⟨"49", true⟩]
def doc : CompactAct := ⟨"act_2009_15_rev", 2009, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "15", some 28⟩, ⟨"3", "9", some 8⟩, ⟨"3", "17", some 30⟩, ⟨"3", "7", some 6⟩, ⟨"3", "14B", some 15⟩, ⟨"3", "33", some 49⟩, ⟨"3", "4", some 3⟩, ⟨"3", "20", some 33⟩, ⟨"3", "40", some 56⟩, ⟨"3", "10", some 9⟩, ⟨"3", "2", some 1⟩, ⟨"3", "14A", some 14⟩, ⟨"3", "19", some 32⟩, ⟨"3", "14I", some 22⟩, ⟨"3", "14C", some 16⟩, ⟨"3", "14G", some 20⟩, ⟨"3", "5", some 4⟩, ⟨"3", "6", some 5⟩, ⟨"3", "44", some 60⟩, ⟨"5", "35", some 51⟩, ⟨"5", "7", some 6⟩, ⟨"5", "12", some 11⟩, ⟨"6", "7", some 6⟩, ⟨"7", "6", some 5⟩, ⟨"7", "47", some 69⟩, ⟨"8", "7", some 6⟩, ⟨"9", "6", some 5⟩, ⟨"10", "21", some 34⟩, ⟨"11", "5", some 4⟩, ⟨"11", "14", some 13⟩, ⟨"11", "6", some 5⟩, ⟨"11", "7", some 6⟩, ⟨"12", "6", some 5⟩, ⟨"13", "6", some 5⟩, ⟨"14A", "7", some 6⟩, ⟨"14A", "14J", some 23⟩, ⟨"14A", "13", some 12⟩, ⟨"14A", "21", some 34⟩, ⟨"14B", "14C", some 16⟩, ⟨"14B", "14D", some 17⟩, ⟨"14B", "36", some 52⟩, ⟨"14B", "14J", some 23⟩, ⟨"14C", "14A", some 14⟩, ⟨"14C", "14G", some 20⟩, ⟨"14C", "14H", some 21⟩, ⟨"14C", "14K", some 24⟩, ⟨"14C", "14L", some 25⟩, ⟨"14C", "14I", some 22⟩, ⟨"14C", "21", some 34⟩, ⟨"14C", "13", some 12⟩, ⟨"14C", "3", some 2⟩, ⟨"14D", "14C", some 16⟩, ⟨"14D", "14", some 13⟩, ⟨"14E", "14F", some 19⟩, ⟨"14E", "21", some 34⟩, ⟨"14E", "14I", some 22⟩, ⟨"14E", "14C", some 16⟩, ⟨"14E", "14A", some 14⟩, ⟨"14E", "14G", some 20⟩, ⟨"14E", "14H", some 21⟩, ⟨"14E", "14K", some 24⟩, ⟨"14E", "14L", some 25⟩, ⟨"14F", "14A", some 14⟩, ⟨"14F", "14C", some 16⟩, ⟨"14F", "14I", some 22⟩, ⟨"14F", "21", some 34⟩, ⟨"14G", "14A", some 14⟩, ⟨"14G", "14I", some 22⟩, ⟨"14G", "14J", some 23⟩, ⟨"14G", "14B", some 15⟩, ⟨"14G", "14C", some 16⟩, ⟨"14G", "21", some 34⟩, ⟨"14H", "14A", some 14⟩, ⟨"14H", "14I", some 22⟩, ⟨"14H", "14J", some 23⟩, ⟨"14H", "14B", some 15⟩, ⟨"14H", "14C", some 16⟩, ⟨"14H", "21", some 34⟩, ⟨"14I", "14C", some 16⟩, ⟨"14I", "14E", some 18⟩, ⟨"14I", "14J", some 23⟩, ⟨"14I", "14", some 13⟩, ⟨"14I", "14A", some 14⟩, ⟨"14I", "14F", some 19⟩, ⟨"14I", "14G", some 20⟩, ⟨"14I", "14H", some 21⟩, ⟨"14I", "14K", some 24⟩, ⟨"14I", "14L", some 25⟩, ⟨"14J", "14I", some 22⟩, ⟨"14J", "14D", some 17⟩, ⟨"14J", "14B", some 15⟩, ⟨"14J", "32", some 48⟩, ⟨"14J", "36", some 52⟩, ⟨"14K", "14A", some 14⟩, ⟨"14K", "7", some 6⟩, ⟨"14K", "14C", some 16⟩, ⟨"14K", "14I", some 22⟩, ⟨"14K", "21", some 34⟩, ⟨"14L", "14A", some 14⟩, ⟨"14L", "7", some 6⟩, ⟨"14L", "14C", some 16⟩, ⟨"14L", "14I", some 22⟩, ⟨"14L", "21", some 34⟩, ⟨"14M", "14A", some 14⟩, ⟨"14M", "7", some 6⟩, ⟨"14M", "14C", some 16⟩, ⟨"14N", "14A", some 14⟩, ⟨"14N", "14F", some 19⟩, ⟨"14N", "14C", some 16⟩, ⟨"14N", "14E", some 18⟩, ⟨"14N", "14I", some 22⟩, ⟨"16", "18", some 31⟩, ⟨"16", "42", some 58⟩, ⟨"16", "15", some 28⟩, ⟨"16", "30", some 46⟩, ⟨"16", "36", some 52⟩, ⟨"17", "16", some 29⟩, ⟨"17", "36", some 52⟩, ⟨"19", "17", some 30⟩, ⟨"19", "20", some 33⟩, ⟨"20", "19", some 32⟩, ⟨"21", "17", some 30⟩, ⟨"21", "14A", some 14⟩, ⟨"21", "14B", some 15⟩, ⟨"21", "16", some 29⟩, ⟨"21", "36", some 52⟩, ⟨"21", "22", some 36⟩, ⟨"21", "46A", some 68⟩, ⟨"21A", "21", some 34⟩, ⟨"24A", "14C", some 16⟩, ⟨"24A", "14I", some 22⟩, ⟨"24A", "14A", some 14⟩, ⟨"25", "20", some 33⟩, ⟨"26", "19", some 32⟩, ⟨"26", "36", some 52⟩, ⟨"26", "20", some 33⟩, ⟨"27A", "14B", some 15⟩, ⟨"27A", "14A", some 14⟩, ⟨"27A", "14C", some 16⟩, ⟨"27A", "36", some 52⟩, ⟨"27A", "14F", some 19⟩, ⟨"27A", "14G", some 20⟩, ⟨"27A", "14H", some 21⟩, ⟨"27A", "14K", some 24⟩, ⟨"27A", "14L", some 25⟩, ⟨"28", "17", some 30⟩, ⟨"28", "36", some 52⟩, ⟨"29", "14B", some 15⟩, ⟨"29", "17", some 30⟩, ⟨"30", "7", some 6⟩, ⟨"30", "10", some 9⟩, ⟨"32", "7", some 6⟩, ⟨"33", "36", some 52⟩, ⟨"33", "3", some 2⟩, ⟨"36", "14A", some 14⟩, ⟨"36", "14B", some 15⟩, ⟨"36", "14C", some 16⟩, ⟨"36", "14E", some 18⟩, ⟨"36", "14F", some 19⟩, ⟨"36", "14G", some 20⟩, ⟨"36", "14H", some 21⟩, ⟨"36", "14K", some 24⟩, ⟨"36", "14M", some 26⟩, ⟨"36", "33", some 49⟩, ⟨"36", "26", some 41⟩, ⟨"39", "11", some 10⟩, ⟨"42", "30", some 46⟩, ⟨"45", "14A", some 14⟩, ⟨"45", "14F", some 19⟩, ⟨"45", "32", some 48⟩, ⟨"45A", "14E", some 18⟩, ⟨"45A", "14I", some 22⟩, ⟨"45A", "14J", some 23⟩, ⟨"45A", "45", some 61⟩, ⟨"45AA", "45", some 61⟩, ⟨"45AA", "10", some 9⟩, ⟨"45AA", "24", some 38⟩, ⟨"45C", "45AA", some 63⟩, ⟨"45D", "45C", some 65⟩, ⟨"46A", "47", some 69⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"47", "7", some 6⟩, ⟨"47", "8", some 7⟩, ⟨"47", "9", some 8⟩, ⟨"47", "24", some 38⟩, ⟨"47", "30", some 46⟩, ⟨"47", "32", some 48⟩, ⟨"47", "21", some 34⟩, ⟨"49", "7", some 6⟩, ⟨"49", "14A", some 14⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"3", "1095", none⟩, ⟨"3", "127", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2009_15_rev

namespace act_2012_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"29A", true⟩, ⟨"29B", true⟩, ⟨"29C", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"43A", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"55A", true⟩, ⟨"55B", true⟩, ⟨"55C", true⟩, ⟨"55D", true⟩, ⟨"55E", true⟩, ⟨"55F", true⟩, ⟨"55G", true⟩, ⟨"55H", true⟩, ⟨"55I", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"65A", true⟩, ⟨"66", true⟩, ⟨"66A", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩]
def doc : CompactAct := ⟨"act_2012_28_rev", 2012, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "6", some 5⟩, ⟨"2", "68", some 83⟩, ⟨"2", "69", some 84⟩, ⟨"2", "55F", some 65⟩, ⟨"2", "8", some 7⟩, ⟨"2", "55B", some 61⟩, ⟨"2", "15", some 15⟩, ⟨"2", "16", some 16⟩, ⟨"2", "60", some 73⟩, ⟨"2", "79", some 94⟩, ⟨"2", "71", some 86⟩, ⟨"2", "7", some 6⟩, ⟨"2", "43", some 46⟩, ⟨"2", "3", some 2⟩, ⟨"2", "61", some 74⟩, ⟨"2", "51", some 55⟩, ⟨"2", "55A", some 60⟩, ⟨"2", "78", some 93⟩, ⟨"2", "45", some 49⟩, ⟨"2", "48", some 52⟩, ⟨"2", "53", some 57⟩, ⟨"2", "28", some 28⟩, ⟨"2", "27", some 27⟩, ⟨"5", "83", some 98⟩, ⟨"13", "14", some 13⟩, ⟨"13", "2", some 1⟩, ⟨"14", "13", some 12⟩, ⟨"19", "18", some 18⟩, ⟨"22", "21", some 21⟩, ⟨"26", "25", some 25⟩, ⟨"27", "28", some 28⟩, ⟨"27", "32", some 35⟩, ⟨"27", "55F", some 65⟩, ⟨"28", "33", some 36⟩, ⟨"28", "61", some 74⟩, ⟨"28", "27", some 27⟩, ⟨"29", "28", some 28⟩, ⟨"29A", "65", some 78⟩, ⟨"29A", "29C", some 32⟩, ⟨"29A", "2", some 1⟩, ⟨"29A", "29B", some 31⟩, ⟨"29B", "80", some 95⟩, ⟨"29B", "29C", some 32⟩, ⟨"29B", "65", some 78⟩, ⟨"29C", "29B", some 31⟩, ⟨"29C", "29A", some 30⟩, ⟨"29C", "28", some 28⟩, ⟨"29C", "45", some 49⟩, ⟨"29C", "53", some 57⟩, ⟨"29C", "61", some 74⟩, ⟨"30", "28", some 28⟩, ⟨"30", "80", some 95⟩, ⟨"30", "44", some 48⟩, ⟨"30", "46", some 50⟩, ⟨"30", "52", some 56⟩, ⟨"30", "61", some 74⟩, ⟨"30", "34", some 37⟩, ⟨"30", "31", some 34⟩, ⟨"31", "30", some 33⟩, ⟨"32", "28", some 28⟩, ⟨"32", "39", some 42⟩, ⟨"32", "27", some 27⟩, ⟨"33", "28", some 28⟩, ⟨"34", "28", some 28⟩, ⟨"34", "27", some 27⟩, ⟨"34", "80", some 95⟩, ⟨"35", "34", some 37⟩, ⟨"35", "28", some 28⟩, ⟨"36", "35", some 38⟩, ⟨"36", "28", some 28⟩, ⟨"36", "53", some 57⟩, ⟨"36", "45", some 49⟩, ⟨"36", "61", some 74⟩, ⟨"37", "2", some 1⟩, ⟨"37", "28", some 28⟩, ⟨"37", "27", some 27⟩, ⟨"37", "32", some 35⟩, ⟨"37", "80", some 95⟩, ⟨"38", "37", some 40⟩, ⟨"38", "28", some 28⟩, ⟨"39", "38", some 41⟩, ⟨"39", "28", some 28⟩, ⟨"39", "61", some 74⟩, ⟨"40", "32", some 35⟩, ⟨"40", "27", some 27⟩, ⟨"40", "80", some 95⟩, ⟨"41", "40", some 43⟩, ⟨"41", "32", some 35⟩, ⟨"43", "7", some 6⟩, ⟨"43", "6", some 5⟩, ⟨"43", "55E", some 64⟩, ⟨"44", "80", some 95⟩, ⟨"44", "28", some 28⟩, ⟨"44", "56", some 69⟩, ⟨"44", "53", some 57⟩, ⟨"44", "48", some 52⟩, ⟨"45", "44", some 48⟩, ⟨"45", "49", some 53⟩, ⟨"45", "65", some 78⟩, ⟨"46", "80", some 95⟩, ⟨"47", "46", some 50⟩, ⟨"47", "44", some 48⟩, ⟨"47", "45", some 49⟩, ⟨"48", "44", some 48⟩, ⟨"49", "53", some 57⟩, ⟨"50", "53", some 57⟩, ⟨"50", "56", some 69⟩, ⟨"50", "49", some 53⟩, ⟨"50", "45", some 49⟩, ⟨"50", "80", some 95⟩, ⟨"51", "45", some 49⟩, ⟨"51", "49", some 53⟩, ⟨"51", "80", some 95⟩, ⟨"52", "28", some 28⟩, ⟨"52", "56", some 69⟩, ⟨"52", "80", some 95⟩, ⟨"53", "52", some 56⟩, ⟨"53", "49", some 53⟩, ⟨"53", "65", some 78⟩, ⟨"53", "55", some 59⟩, ⟨"54", "53", some 57⟩, ⟨"54", "80", some 95⟩, ⟨"55", "54", some 58⟩, ⟨"55", "52", some 56⟩, ⟨"55", "53", some 57⟩, ⟨"55", "45", some 49⟩, ⟨"55A", "55C", some 62⟩, ⟨"55A", "55D", some 63⟩, ⟨"55B", "55C", some 62⟩, ⟨"55B", "55D", some 63⟩, ⟨"55B", "55B", some 61⟩, ⟨"55C", "55D", some 63⟩, ⟨"55C", "55B", some 61⟩, ⟨"55C", "55E", some 64⟩, ⟨"55C", "80", some 95⟩, ⟨"55D", "55B", some 61⟩, ⟨"55D", "55E", some 64⟩, ⟨"55D", "80", some 95⟩, ⟨"55D", "55D", some 63⟩, ⟨"55D", "55I", some 68⟩, ⟨"55E", "55C", some 62⟩, ⟨"55E", "55D", some 63⟩, ⟨"55F", "56", some 69⟩, ⟨"55G", "55F", some 65⟩, ⟨"55G", "80", some 95⟩, ⟨"55G", "55H", some 67⟩, ⟨"55H", "55F", some 65⟩, ⟨"55H", "55E", some 64⟩, ⟨"55H", "55G", some 66⟩, ⟨"55I", "55H", some 67⟩, ⟨"56", "80", some 95⟩, ⟨"57", "56", some 69⟩, ⟨"57", "80", some 95⟩, ⟨"58", "57", some 70⟩, ⟨"59", "58", some 71⟩, ⟨"59", "56", some 69⟩, ⟨"59", "53", some 57⟩, ⟨"59", "45", some 49⟩, ⟨"59", "61", some 74⟩, ⟨"60", "53", some 57⟩, ⟨"60", "61", some 74⟩, ⟨"61", "80", some 95⟩, ⟨"61", "28", some 28⟩, ⟨"61", "56", some 69⟩, ⟨"61", "65", some 78⟩, ⟨"63", "61", some 74⟩, ⟨"63", "80", some 95⟩, ⟨"63", "29B", some 31⟩, ⟨"64", "65", some 78⟩, ⟨"64", "66", some 80⟩, ⟨"65", "66A", some 81⟩, ⟨"65A", "65", some 78⟩, ⟨"66", "66A", some 81⟩, ⟨"66A", "65", some 78⟩, ⟨"66A", "66", some 80⟩, ⟨"67", "56", some 69⟩, ⟨"67", "65", some 78⟩, ⟨"69", "70", some 85⟩, ⟨"69", "80", some 95⟩, ⟨"71", "85", some 100⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"75", "73", some 88⟩, ⟨"78", "65", some 78⟩, ⟨"80", "29B", some 31⟩, ⟨"80", "30", some 33⟩, ⟨"80", "34", some 37⟩, ⟨"80", "37", some 40⟩, ⟨"80", "40", some 43⟩, ⟨"80", "44", some 48⟩, ⟨"80", "46", some 50⟩, ⟨"80", "50", some 54⟩, ⟨"80", "52", some 56⟩, ⟨"80", "54", some 58⟩, ⟨"80", "55C", some 62⟩, ⟨"80", "55D", some 63⟩, ⟨"80", "55G", some 66⟩, ⟨"80", "56", some 69⟩, ⟨"80", "57", some 70⟩, ⟨"80", "61", some 74⟩, ⟨"80", "63", some 76⟩, ⟨"80", "69", some 84⟩, ⟨"82", "53", some 57⟩, ⟨"82", "56", some 69⟩, ⟨"83", "67", some 82⟩, ⟨"84", "28", some 28⟩, ⟨"84", "30", some 33⟩, ⟨"84", "70", some 85⟩, ⟨"84", "69", some 84⟩, ⟨"84", "34", some 37⟩, ⟨"84", "45", some 49⟩, ⟨"84", "15", some 15⟩, ⟨"84", "25", some 25⟩, ⟨"84", "44", some 48⟩, ⟨"84", "14", some 13⟩, ⟨"84", "23", some 23⟩, ⟨"84", "46", some 50⟩, ⟨"84", "50", some 54⟩, ⟨"84", "49", some 53⟩, ⟨"84", "53", some 57⟩, ⟨"84", "19", some 19⟩, ⟨"84", "29", some 29⟩, ⟨"84", "52", some 56⟩, ⟨"84", "56", some 69⟩, ⟨"84", "8", some 7⟩, ⟨"84", "54", some 58⟩, ⟨"84", "20", some 20⟩, ⟨"84", "82", some 97⟩, ⟨"85", "6", some 5⟩, ⟨"85", "17", some 17⟩, ⟨"85", "20", some 20⟩, ⟨"85", "27", some 27⟩, ⟨"85", "30", some 33⟩, ⟨"85", "71", some 86⟩, ⟨"85", "69", some 84⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2012_28_rev

namespace act_2012_51_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩]
def doc : CompactAct := ⟨"act_2012_51_rev", 2012, 51, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "15", some 14⟩, ⟨"1", "12", some 11⟩, ⟨"1", "2", some 1⟩, ⟨"1", "3", some 2⟩, ⟨"1", "16", some 15⟩, ⟨"8", "4", some 3⟩, ⟨"8", "5", some 4⟩, ⟨"18", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2012_51_rev

namespace act_2012_52_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"10C", true⟩, ⟨"10D", true⟩, ⟨"10E", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩, ⟨"15", false⟩, ⟨"15A", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"39A", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"41A", true⟩, ⟨"41B", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", false⟩, ⟨"62", false⟩, ⟨"63", false⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", false⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"78A", true⟩, ⟨"79", true⟩, ⟨"80", false⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"127A", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"133A", true⟩, ⟨"133B", true⟩, ⟨"133C", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", false⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", false⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"147A", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩]
def doc : CompactAct := ⟨"act_2012_52_rev", 2012, 52, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "16", some 25⟩, ⟨"2", "20", some 29⟩, ⟨"2", "2A", some 2⟩, ⟨"2", "33", some 42⟩, ⟨"2", "52", some 64⟩, ⟨"2", "13", some 20⟩, ⟨"3A", "4", some 5⟩, ⟨"3A", "41A", some 52⟩, ⟨"3A", "16", some 25⟩, ⟨"4", "16", some 25⟩, ⟨"5", "16", some 25⟩, ⟨"7", "7A", some 9⟩, ⟨"7", "16", some 25⟩, ⟨"7A", "16", some 25⟩, ⟨"8", "125", some 138⟩, ⟨"9", "6", some 7⟩, ⟨"10A", "16", some 25⟩, ⟨"10B", "16", some 25⟩, ⟨"10B", "125", some 138⟩, ⟨"10C", "16", some 25⟩, ⟨"10D", "16", some 25⟩, ⟨"10E", "16", some 25⟩, ⟨"14", "35", some 44⟩, ⟨"14", "47", some 59⟩, ⟨"14", "8", some 10⟩, ⟨"15A", "16", some 25⟩, ⟨"15A", "125", some 138⟩, ⟨"18", "17", some 26⟩, ⟨"19", "20", some 29⟩, ⟨"19", "17", some 26⟩, ⟨"20", "17", some 26⟩, ⟨"21", "20", some 29⟩, ⟨"24", "23", some 32⟩, ⟨"29", "28", some 37⟩, ⟨"30", "28", some 37⟩, ⟨"31", "28", some 37⟩, ⟨"34", "33", some 42⟩, ⟨"34", "3", some 3⟩, ⟨"35", "33", some 42⟩, ⟨"35", "55", some 67⟩, ⟨"35", "8", some 10⟩, ⟨"35", "14", some 22⟩, ⟨"35", "131", some 145⟩, ⟨"35", "4", some 5⟩, ⟨"39A", "39", some 48⟩, ⟨"41A", "16", some 25⟩, ⟨"41B", "41A", some 52⟩, ⟨"42", "43", some 55⟩, ⟨"43", "42", some 54⟩, ⟨"47", "49", some 61⟩, ⟨"47", "44", some 56⟩, ⟨"49", "55", some 67⟩, ⟨"50", "55", some 67⟩, ⟨"50", "41", some 51⟩, ⟨"50", "49", some 61⟩, ⟨"50", "53", some 65⟩, ⟨"50", "120", some 133⟩, ⟨"51", "34", some 43⟩, ⟨"55", "58", some 70⟩, ⟨"58", "26", some 35⟩, ⟨"59", "33", some 42⟩, ⟨"60", "33", some 42⟩, ⟨"60", "34", some 43⟩, ⟨"64", "65", some 77⟩, ⟨"65", "66", some 78⟩, ⟨"65", "71", some 83⟩, ⟨"65", "70", some 82⟩, ⟨"67", "66", some 78⟩, ⟨"67", "65", some 77⟩, ⟨"69", "66", some 78⟩, ⟨"69", "49", some 61⟩, ⟨"69", "68", some 80⟩, ⟨"69", "65", some 77⟩, ⟨"69", "149", some 167⟩, ⟨"70", "65", some 77⟩, ⟨"72", "65", some 77⟩, ⟨"72", "74", some 86⟩, ⟨"74", "72", some 84⟩, ⟨"74", "65", some 77⟩, ⟨"75", "76", some 88⟩, ⟨"75", "74", some 86⟩, ⟨"75", "72", some 84⟩, ⟨"75", "120", some 133⟩, ⟨"75", "65", some 77⟩, ⟨"76", "65", some 77⟩, ⟨"77", "120", some 133⟩, ⟨"77", "26", some 35⟩, ⟨"77", "65", some 77⟩, ⟨"77", "74", some 86⟩, ⟨"78A", "65", some 77⟩, ⟨"79", "65", some 77⟩, ⟨"79", "74", some 86⟩, ⟨"81", "65", some 77⟩, ⟨"84", "85", some 98⟩, ⟨"84", "91", some 104⟩, ⟨"85", "66", some 78⟩, ⟨"86", "84", some 97⟩, ⟨"87", "85", some 98⟩, ⟨"87", "84", some 97⟩, ⟨"90", "84", some 97⟩, ⟨"90", "69", some 81⟩, ⟨"90", "66", some 78⟩, ⟨"90", "85", some 98⟩, ⟨"90", "68", some 80⟩, ⟨"90", "88", some 101⟩, ⟨"91", "70", some 82⟩, ⟨"92", "84", some 97⟩, ⟨"95", "84", some 97⟩, ⟨"96", "84", some 97⟩, ⟨"97", "120", some 133⟩, ⟨"97", "26", some 35⟩, ⟨"97", "84", some 97⟩, ⟨"98", "84", some 97⟩, ⟨"99", "84", some 97⟩, ⟨"101", "102", some 115⟩, ⟨"102", "103", some 116⟩, ⟨"102", "109", some 122⟩, ⟨"103", "66", some 78⟩, ⟨"104", "102", some 115⟩, ⟨"105", "103", some 116⟩, ⟨"105", "102", some 115⟩, ⟨"108", "102", some 115⟩, ⟨"108", "69", some 81⟩, ⟨"108", "66", some 78⟩, ⟨"108", "103", some 116⟩, ⟨"108", "68", some 80⟩, ⟨"108", "106", some 119⟩, ⟨"109", "70", some 82⟩, ⟨"109", "101", some 114⟩, ⟨"110", "102", some 115⟩, ⟨"110", "111", some 124⟩, ⟨"113", "102", some 115⟩, ⟨"114", "120", some 133⟩, ⟨"114", "26", some 35⟩, ⟨"114", "102", some 115⟩, ⟨"116", "102", some 115⟩, ⟨"119", "49", some 61⟩, ⟨"119", "72", some 84⟩, ⟨"119", "74", some 86⟩, ⟨"119", "93", some 106⟩, ⟨"119", "111", some 124⟩, ⟨"120", "65", some 77⟩, ⟨"121", "120", some 133⟩, ⟨"122", "120", some 133⟩, ⟨"123", "149", some 167⟩, ⟨"124", "123", some 136⟩, ⟨"126", "139", some 156⟩, ⟨"127", "126", some 139⟩, ⟨"128", "126", some 139⟩, ⟨"130", "125", some 138⟩, ⟨"131", "139", some 156⟩, ⟨"131", "132", some 146⟩, ⟨"131", "133", some 147⟩, ⟨"133", "132", some 146⟩, ⟨"133A", "139", some 156⟩, ⟨"134", "139", some 156⟩, ⟨"134", "132", some 146⟩, ⟨"134", "133", some 147⟩, ⟨"142", "141", some 158⟩, ⟨"142", "59", some 71⟩, ⟨"145", "78A", some 91⟩, ⟨"145", "79", some 92⟩, ⟨"150", "120", some 133⟩, ⟨"151", "27", some 36⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"38", "1084", none⟩, ⟨"43", "819", none⟩, ⟨"46", "902", none⟩, ⟨"81", "903", none⟩, ⟨"99", "903", none⟩, ⟨"116", "903", none⟩, ⟨"148", "1059", none⟩, ⟨"148", "1062", none⟩, ⟨"148", "1063", none⟩, ⟨"148", "1065", none⟩, ⟨"148", "1066", none⟩, ⟨"148", "1067", none⟩, ⟨"148", "1068", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2012_52_rev

namespace act_2013_19_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩]
def doc : CompactAct := ⟨"act_2013_19_rev", 2013, 19, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"19", "22", some 21⟩, ⟨"19", "24", some 23⟩, ⟨"20", "21", some 20⟩, ⟨"21", "20", some 19⟩, ⟨"22", "21", some 20⟩, ⟨"22", "20", some 19⟩, ⟨"22", "24", some 23⟩, ⟨"24", "25", some 24⟩, ⟨"26", "25", some 24⟩, ⟨"29", "25", some 24⟩, ⟨"29", "26", some 25⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2013_19_rev

namespace act_2017_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩]
def doc : CompactAct := ⟨"act_2017_28_rev", 2017, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "30", some 29⟩, ⟨"2", "15", some 14⟩, ⟨"2", "7", some 6⟩, ⟨"2", "17", some 16⟩, ⟨"2", "3", some 2⟩, ⟨"4", "8", some 7⟩, ⟨"8", "2", some 1⟩, ⟨"8", "11", some 10⟩, ⟨"8", "23", some 22⟩, ⟨"10", "9", some 8⟩, ⟨"11", "8", some 7⟩, ⟨"14", "17", some 16⟩, ⟨"16", "15", some 14⟩, ⟨"17", "15", some 14⟩, ⟨"19", "15", some 14⟩, ⟨"19", "21", some 20⟩, ⟨"20", "18", some 17⟩, ⟨"22", "23", some 22⟩, ⟨"23", "22", some 21⟩, ⟨"23", "8", some 7⟩, ⟨"23", "11", some 10⟩, ⟨"24", "23", some 22⟩, ⟨"25", "22", some 21⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"8", "2A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2017_28_rev

namespace act_2019_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩]
def doc : CompactAct := ⟨"act_2019_14_rev", 2019, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "38", some 37⟩, ⟨"37", "12", some 11⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"37", "48", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2019_14_rev

namespace act_2022_33_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩]
def doc : CompactAct := ⟨"act_2022_33_rev", 2022, 33, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "31", some 30⟩, ⟨"1", "6", some 5⟩, ⟨"2", "7", some 6⟩, ⟨"2", "13", some 12⟩, ⟨"2", "12", some 11⟩, ⟨"2", "15", some 14⟩, ⟨"2", "8", some 7⟩, ⟨"5", "6", some 5⟩, ⟨"5", "10", some 9⟩, ⟨"6", "5", some 4⟩, ⟨"7", "5", some 4⟩, ⟨"7", "8", some 7⟩, ⟨"7", "9", some 8⟩, ⟨"8", "9", some 8⟩, ⟨"8", "7", some 6⟩, ⟨"9", "8", some 7⟩, ⟨"9", "14", some 13⟩, ⟨"9", "18", some 17⟩, ⟨"10", "7", some 6⟩, ⟨"10", "8", some 7⟩, ⟨"10", "16", some 15⟩, ⟨"10", "9", some 8⟩, ⟨"13", "8", some 7⟩, ⟨"13", "16", some 15⟩, ⟨"14", "13", some 12⟩, ⟨"14", "16", some 15⟩, ⟨"15", "16", some 15⟩, ⟨"16", "10", some 9⟩, ⟨"16", "13", some 12⟩, ⟨"16", "14", some 13⟩, ⟨"17", "16", some 15⟩, ⟨"17", "15", some 14⟩, ⟨"17", "10", some 9⟩, ⟨"17", "13", some 12⟩, ⟨"17", "14", some 13⟩, ⟨"18", "17", some 16⟩, ⟨"19", "14", some 13⟩, ⟨"19", "18", some 17⟩, ⟨"19", "20", some 19⟩, ⟨"20", "19", some 18⟩, ⟨"23", "8", some 7⟩, ⟨"23", "7", some 6⟩, ⟨"24", "23", some 22⟩, ⟨"24", "19", some 18⟩, ⟨"25", "19", some 18⟩, ⟨"26", "19", some 18⟩, ⟨"27", "19", some 18⟩, ⟨"28", "19", some 18⟩, ⟨"34", "19", some 18⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2022_33_rev

namespace act_2022_47_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"20", true⟩, ⟨"21", true⟩]
def doc : CompactAct := ⟨"act_2022_47_rev", 2022, 47, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"8", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2022_47_rev

end IeLaw.RevisedCorpus.Shard09
