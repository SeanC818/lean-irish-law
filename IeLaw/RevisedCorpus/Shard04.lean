import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard04 (Generated) — 31 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard04
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1976_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩]
def doc : CompactAct := ⟨"act_1976_15_rev", 1976, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1976_15_rev

namespace act_1984_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", false⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"4B", true⟩, ⟨"4C", true⟩, ⟨"4D", true⟩, ⟨"4E", true⟩, ⟨"4F", false⟩, ⟨"4G", true⟩, ⟨"4H", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩]
def doc : CompactAct := ⟨"act_1984_21_rev", 1984, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "4A", some 4⟩, ⟨"1", "4B", some 5⟩, ⟨"1", "8A", some 16⟩, ⟨"1", "4E", some 8⟩, ⟨"4", "4E", some 8⟩, ⟨"4", "4A", some 4⟩, ⟨"4B", "4A", some 4⟩, ⟨"4B", "1", some 0⟩, ⟨"4C", "4B", some 5⟩, ⟨"4C", "4A", some 4⟩, ⟨"4C", "4D", some 7⟩, ⟨"4D", "4C", some 6⟩, ⟨"4D", "6", some 13⟩, ⟨"4E", "4D", some 7⟩, ⟨"4E", "4C", some 6⟩, ⟨"4E", "4B", some 5⟩, ⟨"4G", "4A", some 4⟩, ⟨"4H", "4E", some 8⟩, ⟨"6", "4E", some 8⟩, ⟨"6", "4D", some 7⟩, ⟨"6", "4", some 3⟩, ⟨"6", "8", some 15⟩, ⟨"6", "10", some 19⟩, ⟨"6", "11", some 20⟩, ⟨"6", "4A", some 4⟩, ⟨"9", "6", some 13⟩, ⟨"9", "7", some 14⟩, ⟨"9", "1", some 0⟩, ⟨"9", "4D", some 7⟩, ⟨"9A", "9", some 17⟩, ⟨"10", "4", some 3⟩, ⟨"10", "6", some 13⟩, ⟨"10", "11", some 20⟩, ⟨"11", "4", some 3⟩, ⟨"11", "3", some 2⟩, ⟨"11", "13", some 22⟩, ⟨"11", "4B", some 5⟩, ⟨"11", "4A", some 4⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"4", "4F", some 9⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"6", "21", none⟩, ⟨"6", "24", none⟩, ⟨"6", "25", none⟩, ⟨"6", "31", none⟩, ⟨"6", "26", none⟩, ⟨"6", "45A", none⟩, ⟨"6", "45B", none⟩, ⟨"10", "285", none⟩, ⟨"11", "20", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1984_21_rev

namespace act_1990_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩]
def doc : CompactAct := ⟨"act_1990_14_rev", 1990, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "25", some 24⟩, ⟨"2", "3", some 2⟩, ⟨"2", "23", some 22⟩, ⟨"2", "8", some 7⟩, ⟨"2", "22", some 21⟩, ⟨"2", "15", some 14⟩, ⟨"2", "18", some 17⟩, ⟨"2", "21", some 20⟩, ⟨"4", "23", some 22⟩, ⟨"8", "22", some 21⟩, ⟨"8", "11", some 10⟩, ⟨"11", "12", some 11⟩, ⟨"11", "30", some 29⟩, ⟨"12", "11", some 10⟩, ⟨"16", "15", some 14⟩, ⟨"17", "15", some 14⟩, ⟨"17", "16", some 15⟩, ⟨"23", "22", some 21⟩, ⟨"26", "23", some 22⟩, ⟨"26", "24", some 23⟩, ⟨"28", "6", some 5⟩, ⟨"28", "11", some 10⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1990_14_rev

namespace act_1991_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"13B", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"29", true⟩, ⟨"29A", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"39A", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩]
def doc : CompactAct := ⟨"act_1991_27_rev", 1991, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "10", some 9⟩, ⟨"3", "20", some 21⟩, ⟨"3", "26", some 27⟩, ⟨"11", "10", some 9⟩, ⟨"13", "10", some 9⟩, ⟨"15", "14", some 15⟩, ⟨"15", "10", some 9⟩, ⟨"17", "14", some 15⟩, ⟨"17", "20", some 21⟩, ⟨"22", "17", some 18⟩, ⟨"29A", "29", some 31⟩, ⟨"29A", "10", some 9⟩, ⟨"38", "26", some 27⟩, ⟨"39", "22", some 23⟩, ⟨"39", "39A", some 43⟩, ⟨"39A", "22", some 23⟩, ⟨"40", "39", some 42⟩, ⟨"40", "22", some 23⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1991_27_rev

namespace act_1996_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩]
def doc : CompactAct := ⟨"act_1996_16_rev", 1996, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"3", "9", some 8⟩, ⟨"5", "9", some 8⟩, ⟨"7", "6", some 5⟩, ⟨"8", "6", some 5⟩, ⟨"10", "9", some 8⟩, ⟨"11", "9", some 8⟩, ⟨"11", "6", some 5⟩, ⟨"18", "13", some 12⟩, ⟨"19", "18", some 17⟩, ⟨"24", "19", some 18⟩, ⟨"28", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"1", "22", some 21⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_16_rev

namespace act_1997_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", false⟩, ⟨"109", false⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"13", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"129A", true⟩, ⟨"129B", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"147A", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", false⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", true⟩, ⟨"211", true⟩, ⟨"212", true⟩, ⟨"213", true⟩, ⟨"214", false⟩, ⟨"215", true⟩, ⟨"216", true⟩, ⟨"217", true⟩, ⟨"218", true⟩, ⟨"219", true⟩, ⟨"220", true⟩, ⟨"221", true⟩, ⟨"222", true⟩, ⟨"223", true⟩, ⟨"224", true⟩, ⟨"225", true⟩, ⟨"226", true⟩, ⟨"227", true⟩, ⟨"228", true⟩, ⟨"229", true⟩, ⟨"230", true⟩, ⟨"231", true⟩, ⟨"232", true⟩, ⟨"233", true⟩, ⟨"234", true⟩, ⟨"235", true⟩, ⟨"236", true⟩, ⟨"237", true⟩, ⟨"238", true⟩, ⟨"239", true⟩, ⟨"240", true⟩, ⟨"241", true⟩, ⟨"242", true⟩, ⟨"243", true⟩, ⟨"244", true⟩, ⟨"245", true⟩, ⟨"246", true⟩, ⟨"247", true⟩, ⟨"248", true⟩]
def sc_1 : Array CompactSec := #[⟨"249", true⟩, ⟨"250", true⟩]
def doc : CompactAct := ⟨"act_1997_2_rev", 1997, 2, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"2", "15A", some 18⟩, ⟨"2", "7", some 6⟩, ⟨"2", "10", some 9⟩, ⟨"2", "16", some 19⟩, ⟨"2", "1", some 0⟩, ⟨"10A", "10", some 9⟩, ⟨"12", "13", some 14⟩, ⟨"13", "12", some 13⟩, ⟨"13A", "13", some 14⟩, ⟨"16", "17", some 20⟩, ⟨"17", "16", some 19⟩, ⟨"19", "21", some 24⟩, ⟨"21", "11", some 11⟩, ⟨"101", "10", some 9⟩, ⟨"102", "12", some 13⟩, ⟨"102", "13", some 14⟩, ⟨"105", "12", some 13⟩, ⟨"105", "13", some 14⟩, ⟨"13", "13", some 14⟩, ⟨"119", "13", some 14⟩, ⟨"121", "10", some 9⟩, ⟨"123", "10", some 9⟩, ⟨"127", "19", some 22⟩, ⟨"147A", "14", some 16⟩, ⟨"148", "10", some 9⟩, ⟨"149", "10", some 9⟩, ⟨"160", "14", some 16⟩, ⟨"162", "9", some 8⟩, ⟨"169", "10", some 9⟩, ⟨"172", "8", some 7⟩, ⟨"179", "10", some 9⟩, ⟨"188", "13A", some 15⟩, ⟨"193", "20", some 23⟩, ⟨"219", "10", some 9⟩, ⟨"224", "20", some 23⟩, ⟨"230", "21", some 24⟩, ⟨"231", "21", some 24⟩, ⟨"234", "18", some 21⟩, ⟨"239", "21", some 24⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"15", "28", none⟩, ⟨"156", "94", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1997_2_rev

namespace act_1997_12_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"23A", true⟩, ⟨"23B", true⟩, ⟨"23C", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩]
def doc : CompactAct := ⟨"act_1997_12_rev", 1997, 12, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "23A", some 23⟩, ⟨"2", "23B", some 24⟩, ⟨"5", "3", some 2⟩, ⟨"9", "6", some 5⟩, ⟨"10", "11", some 10⟩, ⟨"12", "10", some 9⟩, ⟨"13", "10", some 9⟩, ⟨"16", "6", some 5⟩, ⟨"19", "20", some 19⟩, ⟨"23A", "23B", some 24⟩, ⟨"23B", "23A", some 23⟩, ⟨"23B", "23B", some 24⟩, ⟨"23C", "23A", some 23⟩, ⟨"23C", "23B", some 24⟩, ⟨"25", "3", some 2⟩, ⟨"26", "3", some 2⟩, ⟨"28", "22", some 21⟩, ⟨"29", "11", some 10⟩, ⟨"29", "10", some 9⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"35", "40", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1997_12_rev

namespace act_2000_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"16B", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"24A", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"31A", false⟩, ⟨"31B", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"34A", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"42A", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"53B", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"57A", true⟩, ⟨"57B", true⟩, ⟨"57C", true⟩, ⟨"58", true⟩, ⟨"58A", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"68A", true⟩, ⟨"69", false⟩, ⟨"69A", true⟩, ⟨"70", true⟩, ⟨"70A", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"78A", true⟩, ⟨"78B", false⟩, ⟨"78C", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"82A", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", false⟩, ⟨"103A", true⟩, ⟨"103AA", true⟩, ⟨"104", true⟩, ⟨"104A", true⟩, ⟨"104B", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩]
def sc_1 : Array CompactSec := #[⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", true⟩, ⟨"211", true⟩, ⟨"211A", true⟩, ⟨"212", true⟩, ⟨"213", true⟩, ⟨"214", true⟩, ⟨"215", true⟩, ⟨"216", true⟩, ⟨"217", true⟩, ⟨"218", true⟩, ⟨"219", true⟩, ⟨"220", true⟩, ⟨"221", true⟩, ⟨"222", true⟩, ⟨"223", true⟩, ⟨"224", true⟩, ⟨"225", true⟩, ⟨"225A", true⟩, ⟨"225AA", true⟩, ⟨"225B", true⟩, ⟨"225C", true⟩, ⟨"225D", true⟩, ⟨"226", true⟩, ⟨"227", true⟩, ⟨"228", true⟩, ⟨"229", true⟩, ⟨"230", true⟩, ⟨"231", true⟩, ⟨"232", true⟩, ⟨"233", true⟩, ⟨"234", true⟩, ⟨"235", true⟩, ⟨"235A", true⟩, ⟨"236", true⟩, ⟨"236A", true⟩, ⟨"237", true⟩, ⟨"238", true⟩, ⟨"239", true⟩, ⟨"240", true⟩, ⟨"241", true⟩, ⟨"242", true⟩, ⟨"243", true⟩, ⟨"244", true⟩, ⟨"245", true⟩, ⟨"246", true⟩, ⟨"247", true⟩, ⟨"248", true⟩, ⟨"249", true⟩, ⟨"250", true⟩, ⟨"251", false⟩, ⟨"252", true⟩, ⟨"253", true⟩, ⟨"254", true⟩, ⟨"255", true⟩, ⟨"256", true⟩, ⟨"257", true⟩, ⟨"258", true⟩, ⟨"259", true⟩, ⟨"260", true⟩, ⟨"261", true⟩, ⟨"262", true⟩, ⟨"263", true⟩, ⟨"264", true⟩, ⟨"265", true⟩, ⟨"266", true⟩, ⟨"267", true⟩, ⟨"268", true⟩, ⟨"269", true⟩, ⟨"270", true⟩, ⟨"271", true⟩, ⟨"272", true⟩, ⟨"273", true⟩, ⟨"274", true⟩, ⟨"275", true⟩, ⟨"276", true⟩, ⟨"277", true⟩, ⟨"278", true⟩, ⟨"279", true⟩, ⟨"280", true⟩, ⟨"281", true⟩, ⟨"282", true⟩, ⟨"283", true⟩, ⟨"284", true⟩, ⟨"285", true⟩, ⟨"286", true⟩, ⟨"287", true⟩, ⟨"288", true⟩, ⟨"289", true⟩, ⟨"290", true⟩, ⟨"291", true⟩, ⟨"292", true⟩, ⟨"293", true⟩, ⟨"294", true⟩, ⟨"295", true⟩, ⟨"296", true⟩, ⟨"297", true⟩, ⟨"298", true⟩, ⟨"299", true⟩, ⟨"299A", true⟩, ⟨"299B", true⟩, ⟨"299C", true⟩, ⟨"299D", true⟩, ⟨"299E", true⟩, ⟨"300", true⟩, ⟨"301", true⟩, ⟨"302", true⟩, ⟨"303", true⟩, ⟨"304", true⟩, ⟨"305", true⟩, ⟨"306", true⟩, ⟨"307", true⟩, ⟨"308", true⟩, ⟨"309", true⟩, ⟨"310", true⟩, ⟨"311", true⟩, ⟨"312", true⟩, ⟨"313", true⟩, ⟨"314", true⟩, ⟨"315", true⟩, ⟨"316", true⟩, ⟨"317", true⟩, ⟨"318", true⟩, ⟨"319", true⟩, ⟨"320", true⟩, ⟨"321", true⟩]
def sc_2 : Array CompactSec := #[⟨"322", true⟩, ⟨"323", true⟩, ⟨"324", true⟩, ⟨"325", true⟩, ⟨"326", true⟩, ⟨"327", true⟩, ⟨"328", true⟩, ⟨"329", true⟩, ⟨"330", true⟩, ⟨"330A", true⟩, ⟨"331", true⟩, ⟨"332", true⟩, ⟨"333", true⟩, ⟨"334", true⟩, ⟨"335", true⟩, ⟨"336", true⟩, ⟨"337", true⟩, ⟨"338", true⟩, ⟨"339", true⟩, ⟨"340", true⟩, ⟨"341", true⟩, ⟨"342", true⟩, ⟨"343", true⟩, ⟨"344", true⟩, ⟨"345", true⟩, ⟨"346", true⟩, ⟨"347", true⟩, ⟨"348", true⟩, ⟨"349", true⟩, ⟨"350", true⟩, ⟨"351", true⟩, ⟨"352", true⟩, ⟨"353", true⟩, ⟨"354", true⟩, ⟨"355", true⟩, ⟨"356", true⟩, ⟨"357", true⟩, ⟨"358", true⟩, ⟨"359", true⟩, ⟨"360", true⟩, ⟨"361", true⟩, ⟨"362", true⟩, ⟨"363", true⟩, ⟨"364", true⟩, ⟨"364A", true⟩, ⟨"365", true⟩, ⟨"366", true⟩, ⟨"367", true⟩, ⟨"368", true⟩, ⟨"369", true⟩, ⟨"370", true⟩, ⟨"371", true⟩, ⟨"372", true⟩, ⟨"373", true⟩, ⟨"374", true⟩, ⟨"375", true⟩, ⟨"376", true⟩, ⟨"377", true⟩]
def doc : CompactAct := ⟨"act_2000_28_rev", 2000, 28, 180, #[sc_0, sc_1, sc_2]⟩
def vr_0 : List CompactRef := [⟨"2", "21", some 24⟩, ⟨"2", "55", some 65⟩, ⟨"2", "133", some 158⟩, ⟨"2", "38", some 45⟩, ⟨"2", "51", some 59⟩, ⟨"2", "22", some 25⟩, ⟨"6", "37", some 44⟩, ⟨"6", "204", some 229⟩, ⟨"7", "1", some 0⟩, ⟨"8", "1", some 0⟩, ⟨"24", "32", some 38⟩, ⟨"24A", "24", some 27⟩, ⟨"32", "24", some 27⟩, ⟨"32", "25", some 29⟩, ⟨"34A", "34", some 40⟩, ⟨"38", "37", some 44⟩, ⟨"38", "149", some 174⟩, ⟨"43", "37", some 44⟩, ⟨"50", "63", some 77⟩, ⟨"53A", "374", some 414⟩, ⟨"53A", "52", some 60⟩, ⟨"53B", "53A", some 62⟩, ⟨"56", "173", some 198⟩, ⟨"57C", "57", some 67⟩, ⟨"57C", "173", some 198⟩, ⟨"60", "59", some 73⟩, ⟨"63", "61", some 75⟩, ⟨"69A", "50", some 58⟩, ⟨"70", "61", some 75⟩, ⟨"74", "73", some 90⟩, ⟨"103A", "104", some 127⟩, ⟨"104", "104A", some 128⟩, ⟨"104A", "104", some 127⟩, ⟨"104A", "173", some 198⟩, ⟨"104A", "104B", some 129⟩, ⟨"107", "108", some 133⟩, ⟨"108", "52", some 60⟩, ⟨"108", "23", some 26⟩, ⟨"110", "51", some 59⟩, ⟨"111", "23", some 26⟩, ⟨"112", "109", some 134⟩, ⟨"114", "52", some 60⟩, ⟨"115", "114", some 139⟩, ⟨"117", "114", some 139⟩, ⟨"117", "116", some 141⟩, ⟨"119", "114", some 139⟩, ⟨"119", "116", some 141⟩, ⟨"124", "120", some 145⟩, ⟨"125", "124", some 149⟩, ⟨"125", "126", some 151⟩, ⟨"126", "125", some 150⟩, ⟨"127", "139", some 164⟩, ⟨"130", "131", some 156⟩, ⟨"131", "144", some 169⟩, ⟨"131", "145", some 170⟩, ⟨"132", "133", some 158⟩, ⟨"133", "132", some 157⟩, ⟨"133", "131", some 156⟩, ⟨"133", "145", some 170⟩, ⟨"134", "12", some 13⟩, ⟨"136", "131", some 156⟩, ⟨"136", "132", some 157⟩, ⟨"136", "133", some 158⟩, ⟨"137", "107", some 132⟩, ⟨"137", "109", some 134⟩, ⟨"139", "23", some 26⟩, ⟨"139", "196", some 221⟩, ⟨"139", "191", some 216⟩, ⟨"139", "193", some 218⟩, ⟨"142", "144", some 169⟩, ⟨"143", "140", some 165⟩, ⟨"144", "131", some 156⟩, ⟨"144", "142", some 167⟩, ⟨"145", "131", some 156⟩, ⟨"145", "132", some 157⟩, ⟨"145", "264", some 297⟩, ⟨"148", "147", some 172⟩, ⟨"150", "37", some 44⟩, ⟨"153", "151", some 176⟩, ⟨"155", "154", some 179⟩, ⟨"156", "151", some 176⟩, ⟨"156", "173", some 198⟩, ⟨"156", "154", some 179⟩, ⟨"157", "37", some 44⟩, ⟨"160", "158", some 183⟩, ⟨"161", "158", some 183⟩, ⟨"161", "159", some 184⟩, ⟨"161", "160", some 185⟩, ⟨"169", "168", some 193⟩, ⟨"170", "168", some 193⟩, ⟨"170", "169", some 194⟩, ⟨"171", "168", some 193⟩, ⟨"172", "171", some 196⟩, ⟨"172", "158", some 183⟩, ⟨"172", "173", some 198⟩, ⟨"173", "56", some 66⟩, ⟨"173", "151", some 176⟩, ⟨"175", "38", some 45⟩, ⟨"175", "179", some 204⟩, ⟨"176", "175", some 200⟩, ⟨"178", "175", some 200⟩, ⟨"179", "175", some 200⟩, ⟨"181", "38", some 45⟩, ⟨"182", "183", some 208⟩, ⟨"182", "184", some 209⟩, ⟨"182", "186", some 211⟩, ⟨"182", "191", some 216⟩, ⟨"183", "188", some 213⟩, ⟨"183", "23", some 26⟩, ⟨"183", "24", some 27⟩, ⟨"183", "88", some 109⟩, ⟨"183", "2", some 1⟩, ⟨"183", "33", some 39⟩, ⟨"187", "190", some 215⟩, ⟨"188", "183", some 208⟩, ⟨"189", "188", some 213⟩, ⟨"190", "189", some 214⟩, ⟨"190", "183", some 208⟩, ⟨"191", "182", some 207⟩, ⟨"193", "182", some 207⟩, ⟨"196", "182", some 207⟩, ⟨"197", "182", some 207⟩, ⟨"200", "37", some 44⟩, ⟨"205", "208", some 233⟩, ⟨"209", "203", some 228⟩, ⟨"212", "203", some 228⟩, ⟨"213", "203", some 228⟩, ⟨"225A", "374", some 414⟩, ⟨"225A", "52", some 60⟩, ⟨"225AA", "225A", some 252⟩, ⟨"228", "227", some 258⟩, ⟨"230", "229", some 260⟩, ⟨"235A", "50", some 58⟩, ⟨"236", "229", some 260⟩, ⟨"236A", "70A", some 87⟩, ⟨"240", "239", some 272⟩, ⟨"245", "92", some 113⟩, ⟨"252", "104", some 127⟩, ⟨"253", "105", some 130⟩, ⟨"254", "363", some 402⟩, ⟨"254", "204", some 229⟩, ⟨"254", "70A", some 87⟩, ⟨"255", "263", some 296⟩, ⟨"255", "264", some 297⟩, ⟨"256", "257", some 290⟩, ⟨"257", "256", some 289⟩, ⟨"257", "255", some 288⟩, ⟨"257", "264", some 297⟩, ⟨"260", "263", some 296⟩, ⟨"261", "258", some 291⟩, ⟨"263", "255", some 288⟩, ⟨"263", "260", some 293⟩, ⟨"264", "255", some 288⟩, ⟨"264", "256", some 289⟩, ⟨"264", "145", some 170⟩, ⟨"266", "204", some 229⟩, ⟨"269", "267", some 300⟩, ⟨"271", "270", some 303⟩, ⟨"272", "267", some 300⟩, ⟨"272", "270", some 303⟩, ⟨"276", "274", some 307⟩, ⟨"277", "274", some 307⟩, ⟨"277", "275", some 308⟩, ⟨"277", "276", some 309⟩, ⟨"280", "265", some 298⟩, ⟨"280", "284", some 317⟩, ⟨"281", "280", some 313⟩, ⟨"283", "280", some 313⟩, ⟨"284", "280", some 313⟩, ⟨"286", "265", some 298⟩, ⟨"287", "289", some 322⟩, ⟨"297", "293", some 326⟩, ⟨"298", "297", some 330⟩, ⟨"298", "299", some 332⟩, ⟨"299", "298", some 331⟩, ⟨"299B", "299A", some 333⟩, ⟨"299C", "299A", some 333⟩, ⟨"299E", "299A", some 333⟩, ⟨"305", "255", some 288⟩, ⟨"307", "255", some 288⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"307", "256", some 289⟩, ⟨"307", "257", some 290⟩, ⟨"309", "310", some 348⟩, ⟨"310", "222", some 248⟩, ⟨"311", "312", some 350⟩, ⟨"313", "311", some 349⟩, ⟨"318", "316", some 354⟩, ⟨"319", "309", some 347⟩, ⟨"319", "311", some 349⟩, ⟨"320", "324", some 362⟩, ⟨"322", "196", some 221⟩, ⟨"326", "322", some 360⟩, ⟨"327", "324", some 362⟩, ⟨"334", "333", some 372⟩, ⟨"339", "322", some 360⟩, ⟨"344", "342", some 381⟩, ⟨"346", "345", some 384⟩, ⟨"347", "342", some 381⟩, ⟨"347", "345", some 384⟩, ⟨"351", "349", some 388⟩, ⟨"352", "349", some 388⟩, ⟨"352", "350", some 389⟩, ⟨"352", "351", some 390⟩, ⟨"355", "340", some 379⟩, ⟨"356", "355", some 394⟩, ⟨"358", "355", some 394⟩, ⟨"359", "355", some 394⟩, ⟨"361", "340", some 379⟩, ⟨"363", "366", some 406⟩, ⟨"364", "367", some 407⟩, ⟨"366", "363", some 402⟩, ⟨"373", "370", some 410⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"31B", "31A", some 36⟩, ⟨"78A", "78B", some 97⟩, ⟨"78C", "78B", some 97⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2000_28_rev

namespace act_2003_4_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩]
def doc : CompactAct := ⟨"act_2003_4_rev", 2003, 4, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "24", some 23⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_4_rev

namespace act_2004_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩]
def doc : CompactAct := ⟨"act_2004_10_rev", 2004, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "7", some 6⟩, ⟨"7A", "13", some 13⟩, ⟨"7A", "2", some 1⟩, ⟨"7A", "7", some 6⟩, ⟨"13", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_10_rev

namespace act_2004_36_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩]
def doc : CompactAct := ⟨"act_2004_36_rev", 2004, 36, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "6", some 5⟩, ⟨"1", "15", some 14⟩, ⟨"1", "2", some 1⟩, ⟨"4", "6", some 5⟩, ⟨"5", "6", some 5⟩, ⟨"7", "4", some 3⟩, ⟨"8", "10", some 9⟩, ⟨"15", "9", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_36_rev

namespace act_2004_42_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10AA", true⟩, ⟨"10B", true⟩, ⟨"10C", true⟩, ⟨"10D", true⟩, ⟨"10E", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"16A", false⟩, ⟨"16B", false⟩, ⟨"16C", false⟩, ⟨"16D", false⟩, ⟨"16E", false⟩, ⟨"16F", true⟩, ⟨"16G", false⟩, ⟨"16H", false⟩, ⟨"16I", false⟩, ⟨"16J", false⟩, ⟨"16K", false⟩, ⟨"16L", false⟩, ⟨"16M", false⟩, ⟨"16N", true⟩, ⟨"16O", true⟩, ⟨"16P", true⟩, ⟨"16Q", true⟩, ⟨"16R", true⟩, ⟨"16S", true⟩, ⟨"16T", true⟩, ⟨"16U", true⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"21A", true⟩, ⟨"21B", true⟩, ⟨"21C", true⟩, ⟨"21D", true⟩, ⟨"21E", true⟩, ⟨"21F", true⟩, ⟨"21G", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"30A", true⟩, ⟨"30B", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"33A", true⟩, ⟨"33B", true⟩, ⟨"34", false⟩, ⟨"34A", true⟩, ⟨"34B", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"40A", true⟩, ⟨"40B", true⟩, ⟨"40C", true⟩, ⟨"40D", true⟩, ⟨"40E", true⟩, ⟨"40F", true⟩, ⟨"40G", true⟩, ⟨"40H", true⟩, ⟨"40HA", true⟩, ⟨"40I", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"55A", true⟩, ⟨"55B", true⟩, ⟨"55C", true⟩, ⟨"55D", true⟩, ⟨"55E", true⟩, ⟨"55F", true⟩, ⟨"55G", true⟩, ⟨"55H", true⟩, ⟨"55I", true⟩, ⟨"55J", true⟩, ⟨"55K", true⟩, ⟨"55L", true⟩, ⟨"55M", true⟩, ⟨"55N", false⟩, ⟨"55O", false⟩, ⟨"55P", false⟩, ⟨"55Q", true⟩, ⟨"55R", true⟩, ⟨"55S", true⟩, ⟨"55T", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", false⟩, ⟨"69", false⟩, ⟨"70", false⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩]
def doc : CompactAct := ⟨"act_2004_42_rev", 2004, 42, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "37", some 76⟩, ⟨"2", "16N", some 35⟩, ⟨"2", "21A", some 48⟩, ⟨"2", "4", some 3⟩, ⟨"2", "6", some 5⟩, ⟨"2", "38", some 77⟩, ⟨"3", "73", some 142⟩, ⟨"7", "59", some 128⟩, ⟨"9", "8", some 7⟩, ⟨"10", "10AA", some 11⟩, ⟨"10", "31", some 66⟩, ⟨"10A", "31", some 66⟩, ⟨"10A", "32", some 67⟩, ⟨"10AA", "10", some 9⟩, ⟨"10AA", "10C", some 13⟩, ⟨"10B", "10", some 9⟩, ⟨"10B", "10A", some 10⟩, ⟨"10C", "10AA", some 11⟩, ⟨"10C", "31", some 66⟩, ⟨"10D", "31", some 66⟩, ⟨"10D", "32", some 67⟩, ⟨"10E", "10C", some 13⟩, ⟨"10E", "10D", some 14⟩, ⟨"16R", "25", some 58⟩, ⟨"16S", "16P", some 37⟩, ⟨"16U", "16S", some 40⟩, ⟨"21A", "3", some 2⟩, ⟨"21C", "40G", some 86⟩, ⟨"22", "21A", some 48⟩, ⟨"25", "40H", some 87⟩, ⟨"25", "24", some 57⟩, ⟨"26", "40H", some 87⟩, ⟨"26", "24", some 57⟩, ⟨"27", "40H", some 87⟩, ⟨"28", "31", some 66⟩, ⟨"28", "33B", some 70⟩, ⟨"28", "29", some 62⟩, ⟨"28", "32", some 67⟩, ⟨"28", "33A", some 69⟩, ⟨"28", "30A", some 64⟩, ⟨"28", "30B", some 65⟩, ⟨"30", "29", some 62⟩, ⟨"30A", "30A", some 64⟩, ⟨"30A", "33", some 68⟩, ⟨"30B", "30B", some 65⟩, ⟨"30B", "33", some 68⟩, ⟨"31", "30A", some 64⟩, ⟨"31", "30B", some 65⟩, ⟨"31", "38", some 77⟩, ⟨"31", "10", some 9⟩, ⟨"31", "10C", some 13⟩, ⟨"31", "10A", some 10⟩, ⟨"31", "28", some 61⟩, ⟨"33", "30A", some 64⟩, ⟨"33", "30B", some 65⟩, ⟨"33", "28", some 61⟩, ⟨"33B", "31", some 66⟩, ⟨"34A", "30A", some 64⟩, ⟨"34A", "30B", some 65⟩, ⟨"34A", "33B", some 70⟩, ⟨"35", "55H", some 112⟩, ⟨"35", "10C", some 13⟩, ⟨"35", "10", some 9⟩, ⟨"36", "38", some 77⟩, ⟨"37", "8", some 7⟩, ⟨"37", "38", some 77⟩, ⟨"37", "55", some 104⟩, ⟨"38", "10", some 9⟩, ⟨"38", "10C", some 13⟩, ⟨"39", "10", some 9⟩, ⟨"39", "10C", some 13⟩, ⟨"40D", "40B", some 81⟩, ⟨"40E", "40B", some 81⟩, ⟨"40H", "40I", some 89⟩, ⟨"40HA", "40H", some 87⟩, ⟨"40HA", "40I", some 89⟩, ⟨"40I", "34A", some 72⟩, ⟨"43", "42", some 91⟩, ⟨"43", "38", some 77⟩, ⟨"44", "43", some 92⟩, ⟨"45", "38", some 77⟩, ⟨"45", "39", some 78⟩, ⟨"45", "49", some 98⟩, ⟨"45", "46", some 95⟩, ⟨"48", "24", some 57⟩, ⟨"49", "53", some 102⟩, ⟨"50", "46", some 95⟩, ⟨"50", "47", some 96⟩, ⟨"50", "48", some 97⟩, ⟨"51", "38", some 77⟩, ⟨"51", "49", some 98⟩, ⟨"52", "38", some 77⟩, ⟨"52", "49", some 98⟩, ⟨"52", "53", some 102⟩, ⟨"53", "51", some 100⟩, ⟨"53", "49", some 98⟩, ⟨"54", "38", some 77⟩, ⟨"54", "39", some 78⟩, ⟨"55", "49", some 98⟩, ⟨"55A", "55H", some 112⟩, ⟨"55I", "38", some 77⟩, ⟨"55I", "55H", some 112⟩, ⟨"55K", "55H", some 112⟩, ⟨"57", "41", some 90⟩, ⟨"57", "67", some 136⟩, ⟨"60", "23", some 56⟩, ⟨"61", "62", some 131⟩, ⟨"67", "8", some 7⟩, ⟨"71", "36", some 75⟩, ⟨"71", "58", some 127⟩, ⟨"72", "58", some 127⟩, ⟨"72", "37", some 76⟩, ⟨"76", "16P", some 37⟩, ⟨"76", "21C", some 50⟩, ⟨"76", "21D", some 51⟩, ⟨"77", "21D", some 51⟩, ⟨"78", "3", some 2⟩, ⟨"79", "26", some 59⟩, ⟨"80", "3", some 2⟩, ⟨"80", "78", some 147⟩, ⟨"83", "3", some 2⟩, ⟨"83", "22", some 55⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "16A", some 22⟩, ⟨"7", "70", some 139⟩, ⟨"67", "15", some 20⟩, ⟨"71", "70", some 139⟩, ⟨"72", "70", some 139⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_42_rev

namespace act_2005_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩]
def doc : CompactAct := ⟨"act_2005_17_rev", 2005, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "34", some 33⟩, ⟨"22", "23", some 22⟩, ⟨"22", "26", some 25⟩, ⟨"22", "27", some 26⟩, ⟨"28", "27", some 26⟩, ⟨"28", "4", some 3⟩, ⟨"28", "5", some 4⟩, ⟨"28", "6", some 5⟩, ⟨"32", "27", some 26⟩, ⟨"33", "29", some 28⟩, ⟨"35", "23", some 22⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_17_rev

namespace act_2006_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"15B", true⟩, ⟨"15C", true⟩, ⟨"15D", true⟩, ⟨"15E", true⟩, ⟨"15F", true⟩, ⟨"15G", true⟩, ⟨"15H", true⟩, ⟨"15I", true⟩, ⟨"15J", true⟩, ⟨"15K", true⟩, ⟨"15L", true⟩, ⟨"15M", true⟩, ⟨"15N", true⟩, ⟨"15O", true⟩, ⟨"15P", true⟩, ⟨"15Q", true⟩, ⟨"15R", true⟩, ⟨"15S", true⟩, ⟨"15T", true⟩, ⟨"15U", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"17A", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"26A", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", false⟩, ⟨"82", false⟩, ⟨"83", false⟩, ⟨"84", false⟩, ⟨"85", false⟩, ⟨"86", false⟩, ⟨"87", false⟩, ⟨"88", false⟩, ⟨"89", false⟩, ⟨"90", false⟩, ⟨"91", false⟩, ⟨"92", false⟩, ⟨"93", false⟩, ⟨"94", false⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩]
def doc : CompactAct := ⟨"act_2006_8_rev", 2006, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "101", some 123⟩, ⟨"1", "100", some 122⟩, ⟨"1", "102", some 124⟩, ⟨"1", "103", some 125⟩, ⟨"1", "104", some 126⟩, ⟨"2", "76", some 98⟩, ⟨"2", "74", some 96⟩, ⟨"6", "39", some 61⟩, ⟨"6", "16", some 36⟩, ⟨"6", "28", some 50⟩, ⟨"10", "9", some 8⟩, ⟨"10", "3", some 2⟩, ⟨"13", "12", some 11⟩, ⟨"13", "97", some 119⟩, ⟨"15A", "15M", some 27⟩, ⟨"15A", "15C", some 17⟩, ⟨"15A", "15G", some 21⟩, ⟨"15A", "15U", some 35⟩, ⟨"15A", "15B", some 16⟩, ⟨"15A", "97", some 119⟩, ⟨"15B", "15J", some 24⟩, ⟨"15B", "15I", some 23⟩, ⟨"15B", "15L", some 26⟩, ⟨"15G", "15H", some 22⟩, ⟨"15I", "15H", some 22⟩, ⟨"15I", "15U", some 35⟩, ⟨"15I", "15N", some 28⟩, ⟨"15K", "15J", some 24⟩, ⟨"15L", "15J", some 24⟩, ⟨"15L", "15K", some 25⟩, ⟨"15M", "15N", some 28⟩, ⟨"15N", "15I", some 23⟩, ⟨"15O", "15I", some 23⟩, ⟨"15O", "15J", some 24⟩, ⟨"15O", "15K", some 25⟩, ⟨"15O", "15L", some 26⟩, ⟨"15Q", "15H", some 22⟩, ⟨"15Q", "15N", some 28⟩, ⟨"15R", "15K", some 25⟩, ⟨"15S", "15H", some 22⟩, ⟨"15S", "15N", some 28⟩, ⟨"16", "51", some 73⟩, ⟨"17A", "17", some 37⟩, ⟨"17A", "18", some 39⟩, ⟨"18", "20", some 41⟩, ⟨"19", "18", some 39⟩, ⟨"19", "26", some 47⟩, ⟨"19", "21", some 42⟩, ⟨"20", "18", some 39⟩, ⟨"20", "26", some 47⟩, ⟨"21", "26", some 47⟩, ⟨"21", "20", some 41⟩, ⟨"22", "26", some 47⟩, ⟨"23", "18", some 39⟩, ⟨"23", "26", some 47⟩, ⟨"23", "28", some 50⟩, ⟨"24", "18", some 39⟩, ⟨"24", "17", some 37⟩, ⟨"28", "11", some 10⟩, ⟨"28", "13", some 12⟩, ⟨"28", "8", some 7⟩, ⟨"28", "12", some 11⟩, ⟨"28", "4", some 3⟩, ⟨"28", "25", some 46⟩, ⟨"28", "27", some 49⟩, ⟨"29", "28", some 50⟩, ⟨"30", "28", some 50⟩, ⟨"43", "48", some 70⟩, ⟨"45", "44", some 66⟩, ⟨"45", "52", some 74⟩, ⟨"46", "43", some 65⟩, ⟨"50", "61", some 83⟩, ⟨"54", "51", some 73⟩, ⟨"54", "53", some 75⟩, ⟨"54", "61", some 83⟩, ⟨"58", "58", some 80⟩, ⟨"60", "52", some 74⟩, ⟨"65", "62", some 84⟩, ⟨"67", "65", some 87⟩, ⟨"74", "76", some 98⟩, ⟨"75", "76", some 98⟩, ⟨"77", "76", some 98⟩, ⟨"78", "76", some 98⟩, ⟨"80", "97", some 119⟩, ⟨"97", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"15", "86", some 108⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"15N", "151", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2006_8_rev

namespace act_2008_13_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩]
def doc : CompactAct := ⟨"act_2008_13_rev", 2008, 13, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"2", "15", some 14⟩, ⟨"2", "9", some 8⟩, ⟨"2", "14", some 13⟩, ⟨"2", "27", some 26⟩, ⟨"2", "11", some 10⟩, ⟨"2", "8", some 7⟩, ⟨"2", "5", some 4⟩, ⟨"2", "16", some 15⟩, ⟨"2", "18", some 17⟩, ⟨"11", "8", some 7⟩, ⟨"12", "29", some 28⟩, ⟨"14", "15", some 14⟩, ⟨"15", "14", some 13⟩, ⟨"15", "12", some 11⟩, ⟨"24", "16", some 15⟩, ⟨"24", "17", some 16⟩, ⟨"26", "25", some 24⟩, ⟨"26", "26", some 25⟩, ⟨"28", "18", some 17⟩, ⟨"29", "12", some 11⟩, ⟨"29", "3", some 2⟩, ⟨"29", "28", some 27⟩, ⟨"29", "14", some 13⟩, ⟨"29", "27", some 26⟩, ⟨"30", "29", some 28⟩, ⟨"33", "29", some 28⟩, ⟨"33", "18", some 17⟩, ⟨"34", "15", some 14⟩, ⟨"36", "1", some 0⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2008_13_rev

namespace act_2009_6_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"42A", false⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"44A", false⟩, ⟨"45", true⟩, ⟨"45A", false⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"54A", false⟩, ⟨"54B", false⟩, ⟨"54C", false⟩, ⟨"54D", false⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"66A", false⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"68A", false⟩, ⟨"68B", false⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"88A", false⟩, ⟨"88B", false⟩, ⟨"88C", false⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"90A", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", false⟩]
def doc : CompactAct := ⟨"act_2009_6_rev", 2009, 6, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "11", some 10⟩, ⟨"2", "13", some 12⟩, ⟨"2", "3", some 2⟩, ⟨"2", "19", some 18⟩, ⟨"2", "81", some 90⟩, ⟨"2", "12", some 11⟩, ⟨"2", "39", some 38⟩, ⟨"2", "40", some 39⟩, ⟨"2", "75", some 84⟩, ⟨"4", "1", some 0⟩, ⟨"15", "39", some 38⟩, ⟨"23", "22", some 21⟩, ⟨"26", "25", some 24⟩, ⟨"36", "35", some 34⟩, ⟨"37", "35", some 34⟩, ⟨"37", "36", some 35⟩, ⟨"39", "40", some 39⟩, ⟨"39", "43", some 43⟩, ⟨"39", "45", some 46⟩, ⟨"39", "55", some 61⟩, ⟨"40", "39", some 38⟩, ⟨"40", "44", some 44⟩, ⟨"41", "39", some 38⟩, ⟨"43", "42", some 41⟩, ⟨"43", "47", some 49⟩, ⟨"43", "50", some 52⟩, ⟨"43", "53", some 55⟩, ⟨"43", "55", some 61⟩, ⟨"43", "39", some 38⟩, ⟨"44", "40", some 39⟩, ⟨"44", "42", some 41⟩, ⟨"44", "47", some 49⟩, ⟨"44", "50", some 52⟩, ⟨"44", "53", some 55⟩, ⟨"44", "55", some 61⟩, ⟨"44", "39", some 38⟩, ⟨"45", "39", some 38⟩, ⟨"45", "43", some 43⟩, ⟨"45", "44", some 44⟩, ⟨"47", "48", some 50⟩, ⟨"49", "39", some 38⟩, ⟨"51", "50", some 52⟩, ⟨"51", "48", some 50⟩, ⟨"52", "48", some 50⟩, ⟨"52", "50", some 52⟩, ⟨"54", "52", some 54⟩, ⟨"55", "74", some 83⟩, ⟨"56", "55", some 61⟩, ⟨"57", "55", some 61⟩, ⟨"60", "59", some 65⟩, ⟨"62", "61", some 67⟩, ⟨"66", "64", some 70⟩, ⟨"69", "68", some 75⟩, ⟨"70", "68", some 75⟩, ⟨"70", "69", some 78⟩, ⟨"71", "64", some 70⟩, ⟨"73", "47", some 49⟩, ⟨"73", "51", some 53⟩, ⟨"81", "22", some 21⟩, ⟨"86", "82", some 91⟩, ⟨"86", "83", some 92⟩, ⟨"87", "31", some 30⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "68A", some 76⟩, ⟨"2", "54A", some 57⟩, ⟨"2", "44A", some 45⟩, ⟨"2", "42A", some 42⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_6_rev

namespace act_2009_22_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"29A", false⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", false⟩, ⟨"79", false⟩, ⟨"80", false⟩, ⟨"81", false⟩, ⟨"82", false⟩, ⟨"83", false⟩, ⟨"84", false⟩, ⟨"85", false⟩, ⟨"86", false⟩, ⟨"87", false⟩, ⟨"88", false⟩, ⟨"89", false⟩, ⟨"90", false⟩, ⟨"91", false⟩, ⟨"92", false⟩, ⟨"93", false⟩, ⟨"94", false⟩, ⟨"95", false⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩]
def doc : CompactAct := ⟨"act_2009_22_rev", 2009, 22, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "100", some 100⟩, ⟨"1", "7", some 6⟩, ⟨"2", "22", some 21⟩, ⟨"2", "25", some 24⟩, ⟨"2", "37", some 37⟩, ⟨"2", "38", some 38⟩, ⟨"2", "18", some 17⟩, ⟨"2", "10", some 9⟩, ⟨"2", "14", some 13⟩, ⟨"2", "24", some 23⟩, ⟨"2", "31", some 31⟩, ⟨"2", "20", some 19⟩, ⟨"2", "19", some 18⟩, ⟨"3", "50", some 50⟩, ⟨"6", "12", some 11⟩, ⟨"10", "31", some 31⟩, ⟨"12", "10", some 9⟩, ⟨"13", "48", some 48⟩, ⟨"13", "47", some 47⟩, ⟨"13", "98", some 98⟩, ⟨"13", "99", some 99⟩, ⟨"15", "21", some 20⟩, ⟨"15", "35", some 35⟩, ⟨"16", "15", some 14⟩, ⟨"17", "15", some 14⟩, ⟨"17", "16", some 15⟩, ⟨"20", "19", some 18⟩, ⟨"21", "20", some 19⟩, ⟨"21", "16", some 15⟩, ⟨"22", "20", some 19⟩, ⟨"22", "19", some 18⟩, ⟨"23", "20", some 19⟩, ⟨"23", "24", some 23⟩, ⟨"23", "25", some 24⟩, ⟨"24", "22", some 21⟩, ⟨"25", "22", some 21⟩, ⟨"25", "16", some 15⟩, ⟨"25", "24", some 23⟩, ⟨"25", "67", some 67⟩, ⟨"25", "31", some 31⟩, ⟨"28", "22", some 21⟩, ⟨"28", "29", some 28⟩, ⟨"28", "31", some 31⟩, ⟨"28", "11", some 10⟩, ⟨"29", "28", some 27⟩, ⟨"30", "31", some 31⟩, ⟨"31", "5", some 4⟩, ⟨"32", "20", some 19⟩, ⟨"34", "33", some 33⟩, ⟨"36", "39", some 39⟩, ⟨"36", "38", some 38⟩, ⟨"37", "10", some 9⟩, ⟨"38", "37", some 37⟩, ⟨"38", "41", some 41⟩, ⟨"39", "38", some 38⟩, ⟨"39", "41", some 41⟩, ⟨"40", "37", some 37⟩, ⟨"43", "46", some 46⟩, ⟨"43", "20", some 19⟩, ⟨"43", "22", some 21⟩, ⟨"43", "45", some 45⟩, ⟨"43", "49", some 49⟩, ⟨"44", "50", some 50⟩, ⟨"45", "49", some 49⟩, ⟨"45", "48", some 48⟩, ⟨"46", "49", some 49⟩, ⟨"46", "47", some 47⟩, ⟨"46", "48", some 48⟩, ⟨"47", "46", some 46⟩, ⟨"47", "45", some 45⟩, ⟨"47", "49", some 49⟩, ⟨"48", "47", some 47⟩, ⟨"48", "46", some 46⟩, ⟨"48", "13", some 12⟩, ⟨"48", "49", some 49⟩, ⟨"50", "64", some 64⟩, ⟨"50", "67", some 67⟩, ⟨"50", "70", some 70⟩, ⟨"50", "59", some 59⟩, ⟨"50", "65", some 65⟩, ⟨"50", "76", some 76⟩, ⟨"50", "60", some 60⟩, ⟨"50", "74", some 74⟩, ⟨"50", "55", some 55⟩, ⟨"50", "63", some 63⟩, ⟨"50", "56", some 56⟩, ⟨"50", "57", some 57⟩, ⟨"50", "69", some 69⟩, ⟨"50", "77", some 77⟩, ⟨"50", "53", some 53⟩, ⟨"50", "68", some 68⟩, ⟨"51", "59", some 59⟩, ⟨"51", "77", some 77⟩, ⟨"52", "53", some 53⟩, ⟨"52", "68", some 68⟩, ⟨"53", "51", some 51⟩, ⟨"53", "52", some 52⟩, ⟨"53", "53", some 53⟩, ⟨"54", "53", some 53⟩, ⟨"55", "51", some 51⟩, ⟨"55", "53", some 53⟩, ⟨"56", "55", some 55⟩, ⟨"56", "64", some 64⟩, ⟨"56", "57", some 57⟩, ⟨"57", "63", some 63⟩, ⟨"59", "57", some 57⟩, ⟨"59", "55", some 55⟩, ⟨"59", "61", some 61⟩, ⟨"60", "59", some 59⟩, ⟨"60", "69", some 69⟩, ⟨"60", "55", some 55⟩, ⟨"60", "61", some 61⟩, ⟨"61", "55", some 55⟩, ⟨"61", "59", some 59⟩, ⟨"63", "59", some 59⟩, ⟨"64", "60", some 60⟩, ⟨"64", "77", some 77⟩, ⟨"64", "56", some 56⟩, ⟨"64", "76", some 76⟩, ⟨"64", "33", some 33⟩, ⟨"64", "55", some 55⟩, ⟨"64", "65", some 65⟩, ⟨"67", "63", some 63⟩, ⟨"68", "63", some 63⟩, ⟨"68", "67", some 67⟩, ⟨"69", "67", some 67⟩, ⟨"70", "68", some 68⟩, ⟨"70", "63", some 63⟩, ⟨"70", "71", some 71⟩, ⟨"71", "70", some 70⟩, ⟨"74", "77", some 77⟩, ⟨"74", "75", some 75⟩, ⟨"74", "76", some 76⟩, ⟨"75", "74", some 74⟩, ⟨"75", "64", some 64⟩, ⟨"75", "77", some 77⟩, ⟨"76", "75", some 75⟩, ⟨"76", "74", some 74⟩, ⟨"76", "77", some 77⟩, ⟨"77", "67", some 67⟩, ⟨"77", "70", some 70⟩, ⟨"77", "74", some 74⟩, ⟨"77", "75", some 75⟩, ⟨"96", "7", some 6⟩, ⟨"97", "98", some 98⟩, ⟨"97", "20", some 19⟩, ⟨"98", "49", some 49⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_22_rev

namespace act_2010_4_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩]
def doc : CompactAct := ⟨"act_2010_4_rev", 2010, 4, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_4_rev

namespace act_2010_8_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩]
def doc : CompactAct := ⟨"act_2010_8_rev", 2010, 8, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_8_rev

namespace act_2010_19_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", true⟩, ⟨"9", true⟩]
def doc : CompactAct := ⟨"act_2010_19_rev", 2010, 19, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_19_rev

namespace act_2010_30_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", true⟩, ⟨"38", false⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", false⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", false⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"57A", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", false⟩, ⟨"61", false⟩, ⟨"62", true⟩, ⟨"63", false⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", false⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"79A", true⟩, ⟨"80", true⟩, ⟨"80A", true⟩, ⟨"81", true⟩]
def doc : CompactAct := ⟨"act_2010_30_rev", 2010, 30, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"57A", "57", some 56⟩, ⟨"79A", "79", some 79⟩, ⟨"80A", "54", some 53⟩, ⟨"80A", "80", some 81⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_30_rev

namespace act_2012_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_2012_11_rev", 2012, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"5", "2", some 1⟩, ⟨"8", "2", some 1⟩, ⟨"10", "9", some 8⟩, ⟨"11", "9", some 8⟩, ⟨"11", "10", some 9⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2012_11_rev

namespace act_2013_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", false⟩]
def doc : CompactAct := ⟨"act_2013_11_rev", 2013, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "47", some 46⟩, ⟨"2", "45", some 44⟩, ⟨"2", "14", some 13⟩, ⟨"2", "55", some 54⟩, ⟨"2", "9", some 8⟩, ⟨"2", "8", some 7⟩, ⟨"2", "13", some 12⟩, ⟨"2", "31", some 30⟩, ⟨"2", "10", some 9⟩, ⟨"2", "12", some 11⟩, ⟨"2", "27", some 26⟩, ⟨"3", "1", some 0⟩, ⟨"3", "8", some 7⟩, ⟨"3", "43", some 42⟩, ⟨"9", "54", some 53⟩, ⟨"10", "20", some 19⟩, ⟨"10", "22", some 21⟩, ⟨"10", "24", some 23⟩, ⟨"10", "27", some 26⟩, ⟨"10", "47", some 46⟩, ⟨"10", "52", some 51⟩, ⟨"12", "9", some 8⟩, ⟨"12", "14", some 13⟩, ⟨"12", "17", some 16⟩, ⟨"12", "24", some 23⟩, ⟨"12", "27", some 26⟩, ⟨"12", "28", some 27⟩, ⟨"12", "29", some 28⟩, ⟨"12", "38", some 37⟩, ⟨"12", "44", some 43⟩, ⟨"12", "47", some 46⟩, ⟨"12", "49", some 48⟩, ⟨"12", "51", some 50⟩, ⟨"12", "11", some 10⟩, ⟨"14", "31", some 30⟩, ⟨"22", "53", some 52⟩, ⟨"25", "54", some 53⟩, ⟨"26", "25", some 24⟩, ⟨"27", "10", some 9⟩, ⟨"28", "29", some 28⟩, ⟨"29", "28", some 27⟩, ⟨"30", "9", some 8⟩, ⟨"31", "30", some 29⟩, ⟨"32", "34", some 33⟩, ⟨"33", "34", some 33⟩, ⟨"33", "30", some 29⟩, ⟨"34", "35", some 34⟩, ⟨"34", "38", some 37⟩, ⟨"37", "30", some 29⟩, ⟨"41", "40", some 39⟩, ⟨"42", "41", some 40⟩, ⟨"43", "41", some 40⟩, ⟨"43", "51", some 50⟩, ⟨"43", "31", some 30⟩, ⟨"44", "45", some 44⟩, ⟨"44", "30", some 29⟩, ⟨"44", "4", some 3⟩, ⟨"44", "54", some 53⟩, ⟨"47", "46", some 45⟩, ⟨"59", "58", some 57⟩, ⟨"59", "19", some 18⟩, ⟨"61", "57", some 56⟩, ⟨"63", "51", some 50⟩, ⟨"63", "28", some 27⟩, ⟨"69", "4", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"34", "127", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2013_11_rev

namespace act_2014_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", false⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩]
def doc : CompactAct := ⟨"act_2014_1_rev", 2014, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "5", some 4⟩, ⟨"1", "28", some 27⟩, ⟨"1", "54", some 53⟩, ⟨"1", "48", some 47⟩, ⟨"3", "8", some 7⟩, ⟨"3", "54", some 53⟩, ⟨"3", "17", some 16⟩, ⟨"3", "23", some 22⟩, ⟨"3", "2", some 1⟩, ⟨"3", "5", some 4⟩, ⟨"3", "10", some 9⟩, ⟨"3", "12", some 11⟩, ⟨"3", "19", some 18⟩, ⟨"3", "24", some 23⟩, ⟨"4", "1", some 0⟩, ⟨"9", "3", some 2⟩, ⟨"10", "9", some 8⟩, ⟨"11", "3", some 2⟩, ⟨"11", "9", some 8⟩, ⟨"13", "17", some 16⟩, ⟨"13", "27", some 26⟩, ⟨"16", "9", some 8⟩, ⟨"18", "17", some 16⟩, ⟨"18", "9", some 8⟩, ⟨"22", "51", some 50⟩, ⟨"22", "54", some 53⟩, ⟨"22", "4", some 3⟩, ⟨"23", "24", some 23⟩, ⟨"25", "3", some 2⟩, ⟨"25", "4", some 3⟩, ⟨"25", "5", some 4⟩, ⟨"25", "12", some 11⟩, ⟨"25", "14", some 13⟩, ⟨"26", "13", some 12⟩, ⟨"27", "9", some 8⟩, ⟨"27", "13", some 12⟩, ⟨"27", "24", some 23⟩, ⟨"28", "10", some 9⟩, ⟨"28", "12", some 11⟩, ⟨"28", "14", some 13⟩, ⟨"28", "21", some 20⟩, ⟨"28", "15", some 14⟩, ⟨"28", "20", some 19⟩, ⟨"28", "17", some 16⟩, ⟨"28", "24", some 23⟩, ⟨"33", "17", some 16⟩, ⟨"33", "29", some 28⟩, ⟨"64", "67", some 66⟩, ⟨"65", "66", some 65⟩, ⟨"66", "65", some 64⟩, ⟨"67", "66", some 65⟩, ⟨"67", "68", some 67⟩, ⟨"70", "67", some 66⟩, ⟨"71", "65", some 64⟩, ⟨"71", "66", some 65⟩, ⟨"73", "6", some 5⟩, ⟨"73", "15", some 14⟩, ⟨"73", "10", some 9⟩, ⟨"75", "74", some 73⟩, ⟨"76", "77", some 76⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"1", "189", none⟩, ⟨"3", "144", none⟩, ⟨"22", "127", none⟩, ⟨"22", "130", none⟩, ⟨"22", "142", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2014_1_rev

namespace act_2014_13_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩]
def doc : CompactAct := ⟨"act_2014_13_rev", 2014, 13, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "16", some 15⟩, ⟨"7", "6", some 5⟩, ⟨"10", "9", some 8⟩, ⟨"15", "18", some 17⟩, ⟨"15", "19", some 18⟩, ⟨"19", "29", some 28⟩, ⟨"21", "32", some 31⟩, ⟨"22", "32", some 31⟩, ⟨"23", "21", some 20⟩, ⟨"23", "22", some 21⟩, ⟨"26", "25", some 24⟩, ⟨"39", "38", some 37⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2014_13_rev

namespace act_2014_44_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", false⟩, ⟨"3B", true⟩, ⟨"3C", true⟩, ⟨"4", false⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_2014_44_rev", 2014, 44, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3B", "3", some 2⟩, ⟨"3C", "3", some 2⟩, ⟨"5", "5A", some 8⟩, ⟨"5A", "5", some 7⟩, ⟨"8A", "8", some 11⟩, ⟨"14", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"3B", "4", some 6⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2014_44_rev

namespace act_2015_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩]
def doc : CompactAct := ⟨"act_2015_15_rev", 2015, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "22", some 21⟩, ⟨"2", "40", some 39⟩, ⟨"2", "6", some 5⟩, ⟨"2", "26", some 25⟩, ⟨"2", "7", some 6⟩, ⟨"2", "15", some 14⟩, ⟨"2", "24", some 23⟩, ⟨"4", "6", some 5⟩, ⟨"5", "45", some 44⟩, ⟨"8", "9", some 8⟩, ⟨"8", "11", some 10⟩, ⟨"8", "12", some 11⟩, ⟨"11", "8", some 7⟩, ⟨"18", "8", some 7⟩, ⟨"18", "14", some 13⟩, ⟨"24", "38", some 37⟩, ⟨"25", "38", some 37⟩, ⟨"35", "32", some 31⟩, ⟨"36", "6", some 5⟩, ⟨"37", "6", some 5⟩, ⟨"39", "38", some 37⟩, ⟨"40", "42", some 41⟩, ⟨"42", "41", some 40⟩, ⟨"43", "42", some 41⟩, ⟨"45", "5", some 4⟩, ⟨"45", "42", some 41⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_15_rev

namespace act_2018_5_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩]
def doc : CompactAct := ⟨"act_2018_5_rev", 2018, 5, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "10", some 9⟩, ⟨"1", "3", some 2⟩, ⟨"3", "6", some 5⟩, ⟨"5", "3", some 2⟩, ⟨"6", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"1", "60", none⟩, ⟨"1", "131", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2018_5_rev

namespace act_2019_37_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩]
def doc : CompactAct := ⟨"act_2019_37_rev", 2019, 37, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2019_37_rev

namespace act_2021_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩]
def doc : CompactAct := ⟨"act_2021_11_rev", 2021, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2021_11_rev

namespace act_2022_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"17A", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"22A", true⟩, ⟨"23", true⟩, ⟨"23A", false⟩, ⟨"23B", false⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩]
def doc : CompactAct := ⟨"act_2022_28_rev", 2022, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "10", some 9⟩, ⟨"2", "38", some 43⟩, ⟨"2", "37", some 42⟩, ⟨"2", "16", some 16⟩, ⟨"2", "12", some 11⟩, ⟨"2", "20", some 22⟩, ⟨"2", "41", some 46⟩, ⟨"2", "5", some 4⟩, ⟨"2", "17A", some 18⟩, ⟨"2", "21", some 23⟩, ⟨"2", "8", some 7⟩, ⟨"2", "9", some 8⟩, ⟨"2", "25", some 30⟩, ⟨"7", "10", some 9⟩, ⟨"7", "18", some 19⟩, ⟨"7", "17A", some 18⟩, ⟨"7", "17", some 17⟩, ⟨"8", "16", some 16⟩, ⟨"10", "16", some 16⟩, ⟨"10", "22", some 24⟩, ⟨"10", "18", some 19⟩, ⟨"10", "12", some 11⟩, ⟨"10", "9", some 8⟩, ⟨"11", "10", some 9⟩, ⟨"12", "10", some 9⟩, ⟨"12", "11", some 10⟩, ⟨"13", "9", some 8⟩, ⟨"13", "8", some 7⟩, ⟨"13", "43", some 48⟩, ⟨"13", "31", some 36⟩, ⟨"13", "16", some 16⟩, ⟨"13", "10", some 9⟩, ⟨"14", "13", some 12⟩, ⟨"15", "13", some 12⟩, ⟨"15", "16", some 16⟩, ⟨"15A", "15", some 14⟩, ⟨"15A", "16", some 16⟩, ⟨"16", "15", some 14⟩, ⟨"16", "43", some 48⟩, ⟨"16", "10", some 9⟩, ⟨"16", "11", some 10⟩, ⟨"16", "18", some 19⟩, ⟨"16", "13", some 12⟩, ⟨"16", "12", some 11⟩, ⟨"16", "17", some 17⟩, ⟨"17", "16", some 16⟩, ⟨"17", "22", some 24⟩, ⟨"17", "18", some 19⟩, ⟨"17", "19", some 21⟩, ⟨"17A", "11", some 10⟩, ⟨"17A", "16", some 16⟩, ⟨"17A", "18", some 19⟩, ⟨"17A", "18A", some 20⟩, ⟨"17A", "10", some 9⟩, ⟨"17A", "17", some 17⟩, ⟨"18", "10", some 9⟩, ⟨"18", "20", some 22⟩, ⟨"18", "16", some 16⟩, ⟨"18", "19", some 21⟩, ⟨"18", "17", some 17⟩, ⟨"18A", "10", some 9⟩, ⟨"18A", "17A", some 18⟩, ⟨"18A", "18", some 19⟩, ⟨"18A", "20", some 22⟩, ⟨"18A", "19", some 21⟩, ⟨"18A", "17", some 17⟩, ⟨"19", "18", some 19⟩, ⟨"19", "16", some 16⟩, ⟨"19", "39", some 44⟩, ⟨"19", "18A", some 20⟩, ⟨"19", "12", some 11⟩, ⟨"21", "18", some 19⟩, ⟨"21", "20", some 22⟩, ⟨"21", "25", some 30⟩, ⟨"22", "16", some 16⟩, ⟨"22", "10", some 9⟩, ⟨"22", "13", some 12⟩, ⟨"22", "22A", some 25⟩, ⟨"22", "11", some 10⟩, ⟨"22", "9", some 8⟩, ⟨"22A", "10", some 9⟩, ⟨"22A", "16", some 16⟩, ⟨"22A", "18", some 19⟩, ⟨"22A", "17", some 17⟩, ⟨"22A", "19", some 21⟩, ⟨"22A", "20", some 22⟩, ⟨"22A", "21", some 23⟩, ⟨"22A", "28", some 33⟩, ⟨"23", "16", some 16⟩, ⟨"23", "19", some 21⟩, ⟨"23", "12", some 11⟩, ⟨"23", "10", some 9⟩, ⟨"23", "11", some 10⟩, ⟨"23", "18", some 19⟩, ⟨"23", "43", some 48⟩, ⟨"23", "17A", some 18⟩, ⟨"24", "13", some 12⟩, ⟨"24", "19", some 21⟩, ⟨"24", "9", some 8⟩, ⟨"25", "9", some 8⟩, ⟨"26", "16", some 16⟩, ⟨"26", "18", some 19⟩, ⟨"27", "18", some 19⟩, ⟨"27", "17", some 17⟩, ⟨"27", "13", some 12⟩, ⟨"27", "52", some 57⟩, ⟨"28", "22A", some 25⟩, ⟨"29", "18", some 19⟩, ⟨"29", "13", some 12⟩, ⟨"30", "31", some 36⟩, ⟨"30", "18", some 19⟩, ⟨"30", "18A", some 20⟩, ⟨"30", "22", some 24⟩, ⟨"30", "32", some 37⟩, ⟨"31", "18", some 19⟩, ⟨"31", "18A", some 20⟩, ⟨"31", "22", some 24⟩, ⟨"31", "9", some 8⟩, ⟨"31", "34", some 39⟩, ⟨"31", "32", some 37⟩, ⟨"32", "31", some 36⟩, ⟨"33", "32", some 37⟩, ⟨"33", "31", some 36⟩, ⟨"34", "18", some 19⟩, ⟨"34", "18A", some 20⟩, ⟨"34", "22", some 24⟩, ⟨"34", "31", some 36⟩, ⟨"34", "32", some 37⟩, ⟨"34", "35", some 40⟩, ⟨"34", "33", some 38⟩, ⟨"36", "10", some 9⟩, ⟨"36", "11", some 10⟩, ⟨"39", "13", some 12⟩, ⟨"39", "18", some 19⟩, ⟨"39", "18A", some 20⟩, ⟨"39", "22A", some 25⟩, ⟨"39", "40", some 45⟩, ⟨"40", "39", some 44⟩, ⟨"41", "2", some 1⟩, ⟨"43", "27", some 32⟩, ⟨"43", "32", some 37⟩, ⟨"43", "13", some 12⟩, ⟨"45", "12", some 11⟩, ⟨"47", "13", some 12⟩, ⟨"47", "16", some 16⟩, ⟨"48", "44", some 49⟩, ⟨"50", "18", some 19⟩, ⟨"50", "19", some 21⟩, ⟨"50", "28", some 33⟩, ⟨"52", "43", some 48⟩, ⟨"52", "13", some 12⟩, ⟨"53", "13", some 12⟩, ⟨"53", "52", some 57⟩, ⟨"54", "56", some 61⟩, ⟨"56", "55", some 60⟩, ⟨"56", "13", some 12⟩, ⟨"56", "16", some 16⟩, ⟨"57", "55", some 60⟩, ⟨"57", "16", some 16⟩, ⟨"57", "10", some 9⟩, ⟨"57", "11", some 10⟩, ⟨"57", "18", some 19⟩, ⟨"57", "22", some 24⟩, ⟨"57", "21", some 23⟩, ⟨"57", "25", some 30⟩, ⟨"57", "58", some 63⟩, ⟨"57", "28", some 33⟩, ⟨"58", "56", some 61⟩, ⟨"58", "57", some 62⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"7", "23A", some 27⟩, ⟨"19", "23A", some 27⟩, ⟨"19", "23B", some 28⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2022_28_rev

end IeLaw.RevisedCorpus.Shard04
