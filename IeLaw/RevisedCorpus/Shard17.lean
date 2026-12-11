import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard17 (Generated) — 34 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard17
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1940_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"7", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩]
def doc : CompactAct := ⟨"act_1940_23_rev", 1940, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"6", "6A", some 6⟩, ⟨"6", "5", some 4⟩, ⟨"6A", "6", some 5⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1940_23_rev

namespace act_1947_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"9B", true⟩, ⟨"9C", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"31A", true⟩, ⟨"31AA", true⟩, ⟨"31AB", true⟩, ⟨"31AC", true⟩, ⟨"31AD", true⟩, ⟨"31AE", true⟩, ⟨"31AF", true⟩, ⟨"31AG", true⟩, ⟨"31AH", true⟩, ⟨"31AI", true⟩, ⟨"31AJ", true⟩, ⟨"31AK", true⟩, ⟨"31AL", true⟩, ⟨"31B", true⟩, ⟨"31C", true⟩, ⟨"31D", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"38A", true⟩, ⟨"38B", false⟩, ⟨"38C", false⟩, ⟨"38D", false⟩, ⟨"38E", false⟩, ⟨"38F", false⟩, ⟨"38G", false⟩, ⟨"38H", false⟩, ⟨"38I", false⟩, ⟨"38J", false⟩, ⟨"38K", false⟩, ⟨"38L", false⟩, ⟨"38M", false⟩, ⟨"38N", false⟩, ⟨"38O", false⟩, ⟨"38P", false⟩, ⟨"38Q", false⟩, ⟨"38R", false⟩, ⟨"38S", false⟩, ⟨"38T", false⟩, ⟨"38U", false⟩, ⟨"38V", false⟩, ⟨"38W", false⟩, ⟨"38X", false⟩, ⟨"38Y", false⟩, ⟨"38Z", false⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", false⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", false⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", false⟩, ⟨"66", true⟩, ⟨"67", false⟩, ⟨"68", false⟩, ⟨"69", false⟩, ⟨"70", false⟩, ⟨"71", false⟩, ⟨"72", false⟩, ⟨"73", false⟩, ⟨"74", false⟩, ⟨"75", false⟩, ⟨"76", false⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", false⟩, ⟨"100", true⟩, ⟨"101", false⟩, ⟨"102", false⟩, ⟨"103", false⟩, ⟨"104", false⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩]
def doc : CompactAct := ⟨"act_1947_28_rev", 1947, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "31AH", some 42⟩, ⟨"2", "31AG", some 41⟩, ⟨"2", "31AD", some 38⟩, ⟨"2", "31A", some 34⟩, ⟨"2", "31AF", some 40⟩, ⟨"2", "29", some 31⟩, ⟨"2", "31AB", some 36⟩, ⟨"31A", "31", some 33⟩, ⟨"31A", "31AB", some 36⟩, ⟨"31A", "95", some 139⟩, ⟨"31A", "31B", some 47⟩, ⟨"31A", "38A", some 57⟩, ⟨"31AA", "31A", some 34⟩, ⟨"31AA", "31C", some 48⟩, ⟨"31AB", "31A", some 34⟩, ⟨"31AC", "31AB", some 36⟩, ⟨"31AE", "31AB", some 36⟩, ⟨"31AE", "31A", some 34⟩, ⟨"31AE", "31AG", some 41⟩, ⟨"31AF", "31AE", some 39⟩, ⟨"31AF", "31AB", some 36⟩, ⟨"31AG", "31AE", some 39⟩, ⟨"31AG", "31AB", some 36⟩, ⟨"31AG", "31AH", some 42⟩, ⟨"31AG", "31AJ", some 44⟩, ⟨"31AH", "31AB", some 36⟩, ⟨"31AL", "31AB", some 36⟩, ⟨"31B", "31A", some 34⟩, ⟨"31D", "31A", some 34⟩, ⟨"38A", "38", some 56⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"31AL", "38K", some 67⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"79", "133", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1947_28_rev

namespace act_1955_5_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", false⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_1955_5_rev", 1955, 5, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1955_5_rev

namespace act_1963_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", false⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", false⟩]
def doc : CompactAct := ⟨"act_1963_1_rev", 1963, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"10", "9", some 8⟩, ⟨"11", "9", some 8⟩, ⟨"12", "9", some 8⟩, ⟨"13", "9", some 8⟩, ⟨"14", "9", some 8⟩, ⟨"16", "9", some 8⟩, ⟨"17", "9", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1963_1_rev

namespace act_1976_30_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"7A", false⟩, ⟨"7B", false⟩, ⟨"7C", false⟩, ⟨"7D", false⟩, ⟨"7E", false⟩, ⟨"7F", false⟩, ⟨"7G", false⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"8B", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"10C", true⟩, ⟨"10D", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"15A", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", false⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"39A", true⟩, ⟨"39B", true⟩, ⟨"40", true⟩, ⟨"40A", true⟩, ⟨"40B", true⟩, ⟨"40C", true⟩, ⟨"40D", true⟩, ⟨"40E", true⟩, ⟨"40F", true⟩, ⟨"40G", true⟩, ⟨"40H", true⟩, ⟨"40I", true⟩, ⟨"40J", true⟩, ⟨"40K", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩]
def doc : CompactAct := ⟨"act_1976_30_rev", 1976, 30, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"2", "40C", some 59⟩, ⟨"2", "39A", some 54⟩, ⟨"2", "40A", some 57⟩, ⟨"2", "40B", some 58⟩, ⟨"2", "8", some 14⟩, ⟨"10A", "10A", some 19⟩, ⟨"10B", "40", some 56⟩, ⟨"15A", "14", some 26⟩, ⟨"15A", "15", some 27⟩, ⟨"16A", "18", some 32⟩, ⟨"29", "2", some 1⟩, ⟨"29", "3", some 2⟩, ⟨"33", "34", some 48⟩, ⟨"33", "27", some 41⟩, ⟨"34", "26", some 40⟩, ⟨"40A", "39A", some 54⟩, ⟨"40A", "40", some 56⟩, ⟨"40A", "40A", some 57⟩, ⟨"40B", "39A", some 54⟩, ⟨"40B", "40A", some 57⟩, ⟨"40D", "39A", some 54⟩, ⟨"40D", "40A", some 57⟩, ⟨"40D", "40B", some 58⟩, ⟨"40E", "39A", some 54⟩, ⟨"40E", "40A", some 57⟩, ⟨"40E", "40B", some 58⟩, ⟨"40F", "40E", some 61⟩, ⟨"40F", "39A", some 54⟩, ⟨"40G", "39A", some 54⟩, ⟨"40G", "40A", some 57⟩, ⟨"40G", "40B", some 58⟩, ⟨"40I", "40B", some 58⟩, ⟨"40I", "40D", some 60⟩, ⟨"40K", "40I", some 65⟩, ⟨"42", "39A", some 54⟩, ⟨"42", "40", some 56⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1976_30_rev

namespace act_1980_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"8A", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"17A", false⟩, ⟨"18", false⟩, ⟨"18A", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", true⟩, ⟨"54", false⟩, ⟨"54A", false⟩, ⟨"55", false⟩, ⟨"55A", true⟩, ⟨"55B", true⟩, ⟨"55C", true⟩, ⟨"55D", true⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", false⟩, ⟨"59", false⟩, ⟨"60", false⟩, ⟨"61", false⟩, ⟨"62", false⟩, ⟨"63", false⟩, ⟨"64", true⟩, ⟨"65", false⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", false⟩, ⟨"69", false⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", false⟩, ⟨"73", false⟩, ⟨"74", true⟩, ⟨"75", false⟩, ⟨"76", true⟩]
def doc : CompactAct := ⟨"act_1980_1_rev", 1980, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"2", "44", some 46⟩, ⟨"2", "7", some 6⟩, ⟨"2", "29", some 31⟩, ⟨"2", "15", some 15⟩, ⟨"2", "10", some 10⟩, ⟨"2", "37", some 39⟩, ⟨"2", "39", some 41⟩, ⟨"2", "58", some 65⟩, ⟨"2", "30", some 32⟩, ⟨"2", "11", some 11⟩, ⟨"6", "33", some 35⟩, ⟨"76", "10", some 10⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"76", "278", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1980_1_rev

namespace act_1980_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩]
def doc : CompactAct := ⟨"act_1980_11_rev", 1980, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"3", "9", some 8⟩, ⟨"8", "3", some 2⟩, ⟨"9", "8", some 7⟩, ⟨"10", "8", some 7⟩, ⟨"10", "2", some 1⟩, ⟨"11", "3", some 2⟩, ⟨"14", "8", some 7⟩, ⟨"17", "9", some 8⟩, ⟨"18", "9", some 8⟩, ⟨"19", "17", some 16⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1980_11_rev

namespace act_1987_30_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", false⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", true⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩]
def doc : CompactAct := ⟨"act_1987_30_rev", 1987, 30, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1987_30_rev

namespace act_1995_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"11A", true⟩, ⟨"11B", true⟩, ⟨"11C", true⟩, ⟨"11D", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩]
def doc : CompactAct := ⟨"act_1995_2_rev", 1995, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6", some 5⟩, ⟨"2", "9", some 9⟩, ⟨"2", "8", some 8⟩, ⟨"2", "10", some 10⟩, ⟨"2", "19", some 23⟩, ⟨"2", "13", some 17⟩, ⟨"2", "11C", some 14⟩, ⟨"2", "18", some 22⟩, ⟨"3", "1", some 0⟩, ⟨"8", "7", some 7⟩, ⟨"10", "9", some 9⟩, ⟨"11", "10", some 10⟩, ⟨"11B", "41", some 45⟩, ⟨"11C", "7", some 7⟩, ⟨"11C", "8", some 8⟩, ⟨"11D", "11C", some 14⟩, ⟨"15", "17", some 21⟩, ⟨"15", "11A", some 12⟩, ⟨"15", "19", some 23⟩, ⟨"16", "11A", some 12⟩, ⟨"17", "11A", some 12⟩, ⟨"19", "18", some 22⟩, ⟨"20", "11D", some 15⟩, ⟨"21", "12", some 16⟩, ⟨"26", "22", some 26⟩, ⟨"26", "20", some 24⟩, ⟨"29", "27", some 31⟩, ⟨"29", "20", some 24⟩, ⟨"30", "20", some 24⟩, ⟨"32", "29", some 33⟩, ⟨"33", "32", some 36⟩, ⟨"41", "7", some 7⟩, ⟨"41", "8", some 8⟩, ⟨"41", "11", some 11⟩, ⟨"42", "9", some 9⟩, ⟨"43", "42", some 46⟩, ⟨"44", "42", some 46⟩, ⟨"44", "43", some 47⟩, ⟨"44", "20", some 24⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1995_2_rev

namespace act_1996_28_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", false⟩, ⟨"37", true⟩, ⟨"38", true⟩]
def doc : CompactAct := ⟨"act_1996_28_rev", 1996, 28, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "6", some 5⟩, ⟨"3", "16", some 15⟩, ⟨"3", "24", some 23⟩, ⟨"3", "20", some 19⟩, ⟨"4", "6", some 5⟩, ⟨"7", "8", some 7⟩, ⟨"8", "6", some 5⟩, ⟨"16", "30", some 29⟩, ⟨"18", "6", some 5⟩, ⟨"19", "30", some 29⟩, ⟨"22", "30", some 29⟩, ⟨"22", "19", some 18⟩, ⟨"28", "30", some 29⟩, ⟨"29", "30", some 29⟩, ⟨"30", "16", some 15⟩, ⟨"33", "32", some 31⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1996_28_rev

namespace act_1996_33_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", false⟩, ⟨"52", true⟩, ⟨"53", true⟩]
def doc : CompactAct := ⟨"act_1996_33_rev", 1996, 33, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "38", some 37⟩, ⟨"2", "5", some 4⟩, ⟨"2", "16", some 15⟩, ⟨"2", "13", some 12⟩, ⟨"2", "12", some 11⟩, ⟨"2", "17", some 16⟩, ⟨"2", "14", some 13⟩, ⟨"6", "5", some 4⟩, ⟨"7", "5", some 4⟩, ⟨"8", "5", some 4⟩, ⟨"13", "22", some 21⟩, ⟨"16", "13", some 12⟩, ⟨"17", "40", some 39⟩, ⟨"17", "13", some 12⟩, ⟨"18", "13", some 12⟩, ⟨"20", "12", some 11⟩, ⟨"21", "13", some 12⟩, ⟨"22", "15", some 14⟩, ⟨"22", "17", some 16⟩, ⟨"22", "20", some 19⟩, ⟨"22", "16", some 15⟩, ⟨"22", "12", some 11⟩, ⟨"22", "19", some 18⟩, ⟨"22", "14", some 13⟩, ⟨"23", "12", some 11⟩, ⟨"23", "13", some 12⟩, ⟨"23", "22", some 21⟩, ⟨"23", "20", some 19⟩, ⟨"24", "11", some 10⟩, ⟨"24", "12", some 11⟩, ⟨"25", "11", some 10⟩, ⟨"25", "7", some 6⟩, ⟨"25", "12", some 11⟩, ⟨"25", "13", some 12⟩, ⟨"25", "22", some 21⟩, ⟨"26", "22", some 21⟩, ⟨"28", "22", some 21⟩, ⟨"28", "9", some 8⟩, ⟨"37", "12", some 11⟩, ⟨"37", "15", some 14⟩, ⟨"37", "16", some 15⟩, ⟨"38", "13", some 12⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "235", none⟩, ⟨"2", "235A", none⟩, ⟨"29", "98", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1996_33_rev

namespace act_1997_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"16B", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", true⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"23A", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", false⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"47A", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", false⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩]
def doc : CompactAct := ⟨"act_1997_24_rev", 1997, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "24", some 27⟩, ⟨"3", "23", some 25⟩, ⟨"3", "9", some 8⟩, ⟨"3", "22", some 24⟩, ⟨"3", "33", some 36⟩, ⟨"4", "9", some 8⟩, ⟨"8", "44", some 47⟩, ⟨"9", "37", some 40⟩, ⟨"10", "7", some 6⟩, ⟨"16", "16A", some 16⟩, ⟨"16A", "16", some 15⟩, ⟨"18", "12", some 11⟩, ⟨"18", "37", some 40⟩, ⟨"18", "34", some 37⟩, ⟨"22", "9", some 8⟩, ⟨"23", "16", some 15⟩, ⟨"23", "9", some 8⟩, ⟨"25", "13", some 12⟩, ⟨"26", "27", some 30⟩, ⟨"28", "9", some 8⟩, ⟨"33", "18", some 19⟩, ⟨"34", "9", some 8⟩, ⟨"34", "41", some 44⟩, ⟨"41", "34", some 37⟩, ⟨"49", "34", some 37⟩, ⟨"49", "36", some 39⟩, ⟨"49", "51", some 55⟩, ⟨"53", "56", some 60⟩, ⟨"53", "54", some 58⟩, ⟨"54", "55", some 59⟩, ⟨"54", "57", some 61⟩, ⟨"55", "54", some 58⟩, ⟨"55", "4", some 3⟩, ⟨"58", "57", some 61⟩, ⟨"58", "54", some 58⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1997_24_rev

namespace act_2003_23_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩]
def doc : CompactAct := ⟨"act_2003_23_rev", 2003, 23, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "7", some 6⟩, ⟨"2", "18", some 17⟩, ⟨"2", "9", some 8⟩, ⟨"2", "4", some 3⟩, ⟨"5", "4", some 3⟩, ⟨"8", "9", some 8⟩, ⟨"9", "12", some 11⟩, ⟨"11", "8", some 7⟩, ⟨"15", "17", some 16⟩, ⟨"16", "15", some 14⟩, ⟨"17", "18", some 17⟩, ⟨"19", "29", some 28⟩, ⟨"20", "29", some 28⟩, ⟨"24", "34", some 33⟩, ⟨"25", "26", some 25⟩, ⟨"26", "35", some 34⟩, ⟨"27", "35", some 34⟩, ⟨"27", "27", some 26⟩, ⟨"28", "34", some 33⟩, ⟨"33", "18", some 17⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2003_23_rev

namespace act_2003_39_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩]
def doc : CompactAct := ⟨"act_2003_39_rev", 2003, 39, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"2", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"3", "69", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2003_39_rev

namespace act_2004_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"9B", true⟩, ⟨"10", true⟩, ⟨"11", true⟩]
def doc : CompactAct := ⟨"act_2004_11_rev", 2004, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2004_11_rev

namespace act_2005_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", false⟩]
def doc : CompactAct := ⟨"act_2005_1_rev", 2005, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_1_rev

namespace act_2005_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"32A", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", false⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", false⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩]
def doc : CompactAct := ⟨"act_2005_14_rev", 2005, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "1", some 0⟩, ⟨"7", "16", some 15⟩, ⟨"7", "9", some 8⟩, ⟨"7", "8", some 7⟩, ⟨"7", "15", some 14⟩, ⟨"7", "11", some 10⟩, ⟨"7", "2", some 1⟩, ⟨"8", "9", some 8⟩, ⟨"10", "9", some 8⟩, ⟨"11", "9", some 8⟩, ⟨"12", "9", some 8⟩, ⟨"13", "9", some 8⟩, ⟨"14", "9", some 8⟩, ⟨"14", "10", some 9⟩, ⟨"14", "21", some 20⟩, ⟨"15", "14", some 13⟩, ⟨"15", "11", some 10⟩, ⟨"15", "9", some 8⟩, ⟨"15", "10", some 9⟩, ⟨"18", "9", some 8⟩, ⟨"18", "15", some 14⟩, ⟨"18", "11", some 10⟩, ⟨"19", "18", some 17⟩, ⟨"21", "11", some 10⟩, ⟨"21", "9", some 8⟩, ⟨"22", "18", some 17⟩, ⟨"22", "19", some 18⟩, ⟨"22", "9", some 8⟩, ⟨"22", "20", some 19⟩, ⟨"25", "29", some 28⟩, ⟨"31", "5", some 4⟩, ⟨"36", "25", some 24⟩, ⟨"36", "26", some 25⟩, ⟨"38", "9", some 8⟩, ⟨"39", "38", some 38⟩, ⟨"40", "1", some 0⟩, ⟨"40", "4", some 3⟩, ⟨"40", "5", some 4⟩, ⟨"40", "6", some 5⟩, ⟨"40", "7", some 6⟩, ⟨"48", "47", some 47⟩, ⟨"50", "48", some 48⟩, ⟨"50", "8", some 7⟩, ⟨"50", "10", some 9⟩, ⟨"55", "40", some 40⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_14_rev

namespace act_2006_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"13B", true⟩, ⟨"13C", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_2006_11_rev", 2006, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "3", some 2⟩, ⟨"1", "10", some 9⟩, ⟨"1", "11", some 10⟩, ⟨"3", "4", some 3⟩, ⟨"4", "13", some 12⟩, ⟨"5", "13", some 12⟩, ⟨"5", "6", some 5⟩, ⟨"6", "5", some 4⟩, ⟨"8", "5", some 4⟩, ⟨"8", "4", some 3⟩, ⟨"8", "9", some 8⟩, ⟨"8", "6", some 5⟩, ⟨"9", "4", some 3⟩, ⟨"9", "13", some 12⟩, ⟨"9", "5", some 4⟩, ⟨"9", "7", some 6⟩, ⟨"10", "11", some 10⟩, ⟨"13", "13A", some 13⟩, ⟨"13", "4", some 3⟩, ⟨"13A", "13", some 12⟩, ⟨"13A", "13B", some 14⟩, ⟨"17", "15", some 17⟩, ⟨"20", "4", some 3⟩, ⟨"20", "5", some 4⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_11_rev

namespace act_2007_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩]
def doc : CompactAct := ⟨"act_2007_10_rev", 2007, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "35", some 34⟩, ⟨"4", "5", some 4⟩, ⟨"4", "6", some 5⟩, ⟨"6", "5", some 4⟩, ⟨"11", "16", some 15⟩, ⟨"12", "13", some 12⟩, ⟨"13", "14", some 13⟩, ⟨"13", "15", some 14⟩, ⟨"14", "13", some 12⟩, ⟨"15", "14", some 13⟩, ⟨"15", "16", some 15⟩, ⟨"15", "13", some 12⟩, ⟨"16", "15", some 14⟩, ⟨"32", "31", some 30⟩, ⟨"40", "39", some 38⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_10_rev

namespace act_2007_30_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", false⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", false⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", false⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"39", true⟩, ⟨"40", false⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", false⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", false⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"53B", true⟩, ⟨"53C", true⟩, ⟨"53D", true⟩, ⟨"53E", true⟩, ⟨"53F", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"70A", true⟩, ⟨"70B", true⟩, ⟨"70C", true⟩, ⟨"70D", true⟩, ⟨"70E", true⟩, ⟨"70F", true⟩, ⟨"70G", true⟩, ⟨"70H", true⟩, ⟨"70I", true⟩, ⟨"70J", true⟩, ⟨"70K", true⟩, ⟨"70L", true⟩, ⟨"70M", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", false⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", false⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", false⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", false⟩, ⟨"106", false⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩]
def doc : CompactAct := ⟨"act_2007_30_rev", 2007, 30, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "107", some 125⟩, ⟨"1", "108", some 126⟩, ⟨"1", "111", some 129⟩, ⟨"1", "114", some 132⟩, ⟨"2", "79", some 97⟩, ⟨"6", "19", some 18⟩, ⟨"8", "19", some 18⟩, ⟨"8", "7", some 6⟩, ⟨"8", "6", some 5⟩, ⟨"8", "12", some 11⟩, ⟨"19", "20", some 19⟩, ⟨"19", "43", some 42⟩, ⟨"22", "70E", some 80⟩, ⟨"32", "31", some 30⟩, ⟨"35", "34", some 33⟩, ⟨"42", "41", some 40⟩, ⟨"42", "92", some 110⟩, ⟨"42", "43", some 42⟩, ⟨"43", "41", some 40⟩, ⟨"43", "19", some 18⟩, ⟨"43", "92", some 110⟩, ⟨"51", "32", some 31⟩, ⟨"51", "19", some 18⟩, ⟨"53B", "53A", some 53⟩, ⟨"53D", "21", some 20⟩, ⟨"53E", "53D", some 56⟩, ⟨"53F", "53D", some 56⟩, ⟨"55", "92", some 110⟩, ⟨"55", "42", some 41⟩, ⟨"55", "34", some 33⟩, ⟨"56", "19", some 18⟩, ⟨"58", "32", some 31⟩, ⟨"58", "19", some 18⟩, ⟨"61", "92", some 110⟩, ⟨"61", "42", some 41⟩, ⟨"61", "34", some 33⟩, ⟨"62", "42", some 41⟩, ⟨"63", "92", some 110⟩, ⟨"63", "65", some 70⟩, ⟨"63", "66", some 71⟩, ⟨"64", "63", some 68⟩, ⟨"64", "67", some 72⟩, ⟨"64", "66", some 71⟩, ⟨"65", "63", some 68⟩, ⟨"65", "69", some 74⟩, ⟨"66", "63", some 68⟩, ⟨"67", "63", some 68⟩, ⟨"67", "66", some 71⟩, ⟨"69", "63", some 68⟩, ⟨"70", "63", some 68⟩, ⟨"70A", "70H", some 83⟩, ⟨"70A", "70B", some 77⟩, ⟨"70A", "70E", some 80⟩, ⟨"70A", "70K", some 86⟩, ⟨"70B", "70H", some 83⟩, ⟨"70C", "70L", some 87⟩, ⟨"70C", "70B", some 77⟩, ⟨"70G", "70H", some 83⟩, ⟨"70H", "70L", some 87⟩, ⟨"70I", "70H", some 83⟩, ⟨"70J", "70H", some 83⟩, ⟨"70K", "70H", some 83⟩, ⟨"70M", "70B", some 77⟩, ⟨"70M", "70I", some 84⟩, ⟨"79", "31", some 30⟩, ⟨"79", "80", some 98⟩, ⟨"80", "79", some 97⟩, ⟨"81", "82", some 100⟩, ⟨"82", "31", some 30⟩, ⟨"86", "88", some 106⟩, ⟨"87", "81", some 99⟩, ⟨"87", "86", some 104⟩, ⟨"90", "63", some 68⟩, ⟨"91", "81", some 99⟩, ⟨"91", "95", some 113⟩, ⟨"91", "63", some 68⟩, ⟨"92", "31", some 30⟩, ⟨"94", "93", some 111⟩, ⟨"95", "43", some 42⟩, ⟨"95", "80", some 98⟩, ⟨"95", "79", some 97⟩, ⟨"103", "66", some 71⟩, ⟨"104", "18", some 17⟩, ⟨"110", "3", some 2⟩, ⟨"110", "4", some 3⟩, ⟨"110", "6", some 5⟩, ⟨"110", "10", some 9⟩, ⟨"110", "12", some 11⟩, ⟨"110", "14", some 13⟩, ⟨"110", "16", some 15⟩, ⟨"110", "19", some 18⟩, ⟨"110", "23", some 22⟩, ⟨"110", "28", some 27⟩, ⟨"110", "21", some 20⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"63", "36", some 35⟩, ⟨"77", "36", some 35⟩, ⟨"110", "27", some 26⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"92", "199", none⟩, ⟨"92", "182", none⟩, ⟨"93", "182", none⟩, ⟨"97", "199", none⟩, ⟨"97", "182", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2007_30_rev

namespace act_2008_7_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"51A", true⟩, ⟨"51B", true⟩, ⟨"51C", true⟩, ⟨"51D", true⟩, ⟨"51E", true⟩, ⟨"51F", true⟩, ⟨"51G", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"57A", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"60A", true⟩, ⟨"60B", true⟩, ⟨"60C", true⟩, ⟨"60D", true⟩, ⟨"60E", true⟩, ⟨"60F", true⟩, ⟨"60G", true⟩, ⟨"60H", true⟩, ⟨"60I", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"75A", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"79A", true⟩, ⟨"79B", true⟩, ⟨"79C", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"94A", true⟩, ⟨"94B", true⟩, ⟨"94C", true⟩, ⟨"94D", true⟩, ⟨"94E", true⟩, ⟨"94F", true⟩, ⟨"94G", true⟩, ⟨"94H", true⟩, ⟨"94I", true⟩, ⟨"94J", true⟩, ⟨"94K", true⟩, ⟨"94L", true⟩, ⟨"94M", true⟩, ⟨"94N", true⟩, ⟨"94O", true⟩, ⟨"94P", true⟩, ⟨"94Q", true⟩, ⟨"94R", true⟩, ⟨"94S", true⟩, ⟨"94T", true⟩, ⟨"94U", true⟩, ⟨"94V", true⟩, ⟨"94W", true⟩, ⟨"94X", true⟩, ⟨"94Y", true⟩, ⟨"94Z", true⟩, ⟨"94AA", true⟩, ⟨"94AB", true⟩, ⟨"94AC", true⟩, ⟨"94AD", true⟩, ⟨"94AE", true⟩, ⟨"94AF", true⟩, ⟨"94AG", true⟩, ⟨"94AH", true⟩, ⟨"94AI", true⟩, ⟨"94AJ", true⟩, ⟨"94AK", true⟩, ⟨"94AL", true⟩, ⟨"94AM", true⟩, ⟨"94AN", true⟩, ⟨"94AO", true⟩, ⟨"94AP", true⟩, ⟨"94AQ", true⟩, ⟨"94AR", true⟩, ⟨"94AS", true⟩, ⟨"94AT", true⟩, ⟨"94AU", true⟩, ⟨"94AV", true⟩, ⟨"94AW", true⟩, ⟨"94AX", true⟩, ⟨"95", true⟩, ⟨"95A", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩]
def sc_1 : Array CompactSec := #[⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩]
def doc : CompactAct := ⟨"act_2008_7_rev", 2008, 7, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"2", "8", some 8⟩, ⟨"2", "4", some 4⟩, ⟨"2", "6", some 6⟩, ⟨"2", "94K", some 126⟩, ⟨"2", "94F", some 121⟩, ⟨"2", "109", some 181⟩, ⟨"2", "82", some 103⟩, ⟨"2A", "94F", some 121⟩, ⟨"9", "100", some 172⟩, ⟨"10", "11", some 11⟩, ⟨"10", "15", some 15⟩, ⟨"10", "22", some 22⟩, ⟨"11", "10", some 10⟩, ⟨"11", "4", some 4⟩, ⟨"12", "13", some 13⟩, ⟨"13", "21", some 21⟩, ⟨"16", "15", some 15⟩, ⟨"17", "16", some 16⟩, ⟨"17", "21", some 21⟩, ⟨"18", "17", some 17⟩, ⟨"20", "17", some 17⟩, ⟨"23", "26", some 26⟩, ⟨"25", "24", some 24⟩, ⟨"27", "2", some 1⟩, ⟨"27", "3", some 3⟩, ⟨"29", "25", some 25⟩, ⟨"29", "27", some 27⟩, ⟨"31", "51", some 51⟩, ⟨"31", "60", some 68⟩, ⟨"31", "35", some 35⟩, ⟨"31", "24", some 24⟩, ⟨"31", "32", some 32⟩, ⟨"33", "32", some 32⟩, ⟨"35", "34", some 34⟩, ⟨"35", "3", some 3⟩, ⟨"35", "47", some 47⟩, ⟨"38", "36", some 36⟩, ⟨"39", "36", some 36⟩, ⟨"40", "36", some 36⟩, ⟨"41", "42", some 42⟩, ⟨"43", "36", some 36⟩, ⟨"44", "51G", some 58⟩, ⟨"44", "45", some 45⟩, ⟨"46", "3", some 3⟩, ⟨"48", "75", some 92⟩, ⟨"51", "51B", some 53⟩, ⟨"51A", "51B", some 53⟩, ⟨"51B", "51", some 51⟩, ⟨"51B", "3", some 3⟩, ⟨"51B", "50", some 50⟩, ⟨"51C", "51", some 51⟩, ⟨"51E", "51A", some 52⟩, ⟨"51F", "51A", some 52⟩, ⟨"51G", "51A", some 52⟩, ⟨"51G", "51B", some 53⟩, ⟨"51G", "51C", some 54⟩, ⟨"51G", "51D", some 55⟩, ⟨"51G", "51F", some 57⟩, ⟨"52", "38", some 38⟩, ⟨"54", "52", some 59⟩, ⟨"56", "53", some 60⟩, ⟨"56", "75", some 92⟩, ⟨"57", "53", some 60⟩, ⟨"60", "59", some 67⟩, ⟨"60D", "60E", some 73⟩, ⟨"60E", "60D", some 72⟩, ⟨"60E", "3", some 3⟩, ⟨"60F", "60D", some 72⟩, ⟨"60F", "3", some 3⟩, ⟨"60G", "60D", some 72⟩, ⟨"60H", "60E", some 73⟩, ⟨"60H", "60F", some 74⟩, ⟨"63", "64", some 81⟩, ⟨"64", "63", some 80⟩, ⟨"65", "5", some 5⟩, ⟨"65", "22", some 22⟩, ⟨"69", "68", some 85⟩, ⟨"72", "70", some 87⟩, ⟨"75", "74", some 91⟩, ⟨"75A", "74", some 91⟩, ⟨"79", "78", some 96⟩, ⟨"79", "79A", some 98⟩, ⟨"79", "3", some 3⟩, ⟨"79", "97", some 169⟩, ⟨"79", "1", some 0⟩, ⟨"79", "79B", some 99⟩, ⟨"79A", "78", some 96⟩, ⟨"79A", "79", some 97⟩, ⟨"79A", "21", some 21⟩, ⟨"79A", "22", some 22⟩, ⟨"79B", "79", some 97⟩, ⟨"79C", "77", some 95⟩, ⟨"79C", "78", some 96⟩, ⟨"81", "80", some 101⟩, ⟨"83", "74", some 91⟩, ⟨"83", "97", some 169⟩, ⟨"84", "56", some 63⟩, ⟨"86", "85", some 106⟩, ⟨"94", "7", some 7⟩, ⟨"94A", "94B", some 117⟩, ⟨"94B", "94E", some 120⟩, ⟨"94D", "94B", some 117⟩, ⟨"94E", "94B", some 117⟩, ⟨"94F", "27", some 27⟩, ⟨"94F", "35", some 35⟩, ⟨"94H", "94AG", some 148⟩, ⟨"94H", "94AQ", some 158⟩, ⟨"94H", "15", some 15⟩, ⟨"94H", "17", some 17⟩, ⟨"94H", "66", some 83⟩, ⟨"94I", "2", some 1⟩, ⟨"94J", "3", some 3⟩, ⟨"94K", "6", some 6⟩, ⟨"94L", "7", some 7⟩, ⟨"94M", "8", some 8⟩, ⟨"94M", "94G", some 122⟩, ⟨"94N", "9", some 9⟩, ⟨"94O", "14", some 14⟩, ⟨"94P", "17", some 17⟩, ⟨"94P", "94H", some 123⟩, ⟨"94Q", "20", some 20⟩, ⟨"94R", "24", some 24⟩, ⟨"94S", "25", some 25⟩, ⟨"94T", "27", some 27⟩, ⟨"94U", "28", some 28⟩, ⟨"94W", "31", some 31⟩, ⟨"94X", "34", some 34⟩, ⟨"94Y", "35", some 35⟩, ⟨"94Z", "42", some 42⟩, ⟨"94AA", "45", some 45⟩, ⟨"94AB", "46", some 46⟩, ⟨"94AC", "47", some 47⟩, ⟨"94AD", "62", some 79⟩, ⟨"94AE", "63", some 80⟩, ⟨"94AF", "64", some 81⟩, ⟨"94AG", "66", some 83⟩, ⟨"94AH", "67", some 84⟩, ⟨"94AI", "70", some 87⟩, ⟨"94AJ", "73", some 90⟩, ⟨"94AK", "74", some 91⟩, ⟨"94AL", "75", some 92⟩, ⟨"94AM", "78", some 96⟩, ⟨"94AN", "79", some 97⟩, ⟨"94AO", "79A", some 98⟩, ⟨"94AP", "79C", some 100⟩, ⟨"94AQ", "82", some 103⟩, ⟨"94AR", "83", some 104⟩, ⟨"94AS", "88", some 109⟩, ⟨"94AT", "97", some 169⟩, ⟨"94AU", "99", some 171⟩, ⟨"94AV", "102", some 174⟩, ⟨"94AW", "103", some 175⟩, ⟨"94AX", "104", some 176⟩, ⟨"102", "62", some 79⟩, ⟨"107", "7", some 7⟩, ⟨"108", "74", some 91⟩, ⟨"108", "63", some 80⟩, ⟨"109", "93", some 114⟩, ⟨"109", "94K", some 126⟩, ⟨"109", "3", some 3⟩, ⟨"111", "1", some 0⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2008_7_rev

namespace act_2008_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩]
def doc : CompactAct := ⟨"act_2008_11_rev", 2008, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"2", "16", none⟩, ⟨"2", "14", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2008_11_rev

namespace act_2010_22_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_2010_22_rev", 2010, 22, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "17", some 16⟩, ⟨"3", "6", some 5⟩, ⟨"5", "6", some 5⟩, ⟨"8", "7", some 6⟩, ⟨"8", "9", some 8⟩, ⟨"9", "8", some 7⟩, ⟨"10", "3", some 2⟩, ⟨"10", "11", some 10⟩, ⟨"13", "12", some 11⟩, ⟨"14", "12", some 11⟩, ⟨"14", "3", some 2⟩, ⟨"14", "13", some 12⟩, ⟨"15", "12", some 11⟩, ⟨"18", "8", some 7⟩, ⟨"19", "12", some 11⟩, ⟨"19", "25", some 24⟩, ⟨"20", "15", some 14⟩, ⟨"25", "26", some 25⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2010_22_rev

namespace act_2011_22_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩]
def doc : CompactAct := ⟨"act_2011_22_rev", 2011, 22, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "2", some 1⟩, ⟨"2", "3", some 2⟩, ⟨"4", "3", some 2⟩, ⟨"16", "15", some 14⟩, ⟨"20", "21", some 20⟩, ⟨"21", "20", some 19⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2011_22_rev

namespace act_2013_10_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩]
def doc : CompactAct := ⟨"act_2013_10_rev", 2013, 10, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2013_10_rev

namespace act_2015_65_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"95A", true⟩, ⟨"95B", true⟩, ⟨"95C", true⟩, ⟨"95D", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"135A", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"154A", true⟩, ⟨"154B", false⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"170", true⟩, ⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩]
def sc_1 : Array CompactSec := #[⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"177", true⟩, ⟨"178", true⟩, ⟨"179", true⟩, ⟨"180", true⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"188", true⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", true⟩, ⟨"211", true⟩, ⟨"212", true⟩, ⟨"213", true⟩, ⟨"214", true⟩, ⟨"215", true⟩, ⟨"216", true⟩, ⟨"217", true⟩, ⟨"218", true⟩, ⟨"219", true⟩, ⟨"220", true⟩, ⟨"221", true⟩]
def doc : CompactAct := ⟨"act_2015_65_rev", 2015, 65, 180, #[sc_0, sc_1]⟩
def vr_0 : List CompactRef := [⟨"2", "8", some 7⟩, ⟨"2", "24", some 23⟩, ⟨"2", "22", some 21⟩, ⟨"2", "16", some 15⟩, ⟨"2", "51", some 50⟩, ⟨"2", "74", some 73⟩, ⟨"2", "7", some 6⟩, ⟨"2", "37", some 36⟩, ⟨"2", "133", some 136⟩, ⟨"2", "9", some 8⟩, ⟨"10", "9", some 8⟩, ⟨"10", "14", some 13⟩, ⟨"11", "82", some 81⟩, ⟨"11", "83", some 82⟩, ⟨"11", "85", some 84⟩, ⟨"12", "9", some 8⟩, ⟨"15", "16", some 15⟩, ⟨"15", "27", some 26⟩, ⟨"16", "13", some 12⟩, ⟨"19", "17", some 16⟩, ⟨"19", "37", some 36⟩, ⟨"22", "13", some 12⟩, ⟨"23", "13", some 12⟩, ⟨"26", "25", some 24⟩, ⟨"29", "28", some 27⟩, ⟨"31", "95", some 94⟩, ⟨"34", "13", some 12⟩, ⟨"38", "39", some 38⟩, ⟨"38", "22", some 21⟩, ⟨"38", "51", some 50⟩, ⟨"39", "38", some 37⟩, ⟨"39", "40", some 39⟩, ⟨"40", "39", some 38⟩, ⟨"40", "38", some 37⟩, ⟨"41", "39", some 38⟩, ⟨"42", "39", some 38⟩, ⟨"43", "38", some 37⟩, ⟨"43", "42", some 41⟩, ⟨"43", "51", some 50⟩, ⟨"44", "43", some 42⟩, ⟨"46", "47", some 46⟩, ⟨"50", "215", some 221⟩, ⟨"51", "52", some 51⟩, ⟨"51", "55", some 54⟩, ⟨"51", "58", some 57⟩, ⟨"52", "51", some 50⟩, ⟨"53", "52", some 51⟩, ⟨"57", "58", some 57⟩, ⟨"58", "57", some 56⟩, ⟨"58", "51", some 50⟩, ⟨"58", "52", some 51⟩, ⟨"60", "57", some 56⟩, ⟨"60", "51", some 50⟩, ⟨"60", "62", some 61⟩, ⟨"61", "57", some 56⟩, ⟨"61", "51", some 50⟩, ⟨"61", "62", some 61⟩, ⟨"62", "60", some 59⟩, ⟨"62", "61", some 60⟩, ⟨"63", "62", some 61⟩, ⟨"64", "57", some 56⟩, ⟨"64", "51", some 50⟩, ⟨"64", "50", some 49⟩, ⟨"65", "60", some 59⟩, ⟨"66", "60", some 59⟩, ⟨"66", "51", some 50⟩, ⟨"68", "51", some 50⟩, ⟨"68", "64", some 63⟩, ⟨"69", "68", some 67⟩, ⟨"70", "71", some 70⟩, ⟨"71", "70", some 69⟩, ⟨"71", "81", some 80⟩, ⟨"72", "71", some 70⟩, ⟨"73", "71", some 70⟩, ⟨"74", "77", some 76⟩, ⟨"77", "79", some 78⟩, ⟨"77", "71", some 70⟩, ⟨"78", "77", some 76⟩, ⟨"80", "81", some 80⟩, ⟨"80", "77", some 76⟩, ⟨"81", "77", some 76⟩, ⟨"81", "82", some 81⟩, ⟨"82", "81", some 80⟩, ⟨"82", "85", some 84⟩, ⟨"83", "81", some 80⟩, ⟨"83", "82", some 81⟩, ⟨"84", "83", some 82⟩, ⟨"84", "85", some 84⟩, ⟨"84", "82", some 81⟩, ⟨"85", "82", some 81⟩, ⟨"85", "83", some 82⟩, ⟨"85", "84", some 83⟩, ⟨"87", "85", some 84⟩, ⟨"88", "84", some 83⟩, ⟨"88", "82", some 81⟩, ⟨"88", "85", some 84⟩, ⟨"89", "88", some 87⟩, ⟨"90", "60", some 59⟩, ⟨"90", "62", some 61⟩, ⟨"90", "71", some 70⟩, ⟨"90", "82", some 81⟩, ⟨"91", "51", some 50⟩, ⟨"91", "184", some 190⟩, ⟨"95", "97", some 100⟩, ⟨"95", "32", some 31⟩, ⟨"95A", "32", some 31⟩, ⟨"95A", "17", some 16⟩, ⟨"95B", "95A", some 95⟩, ⟨"95B", "98", some 101⟩, ⟨"95C", "97", some 100⟩, ⟨"95C", "135", some 138⟩, ⟨"95D", "95A", some 95⟩, ⟨"95D", "95", some 94⟩, ⟨"95D", "95B", some 96⟩, ⟨"96", "98", some 101⟩, ⟨"96", "134", some 137⟩, ⟨"96", "135", some 138⟩, ⟨"97", "95", some 94⟩, ⟨"98", "95", some 94⟩, ⟨"98", "95B", some 96⟩, ⟨"99", "125", some 128⟩, ⟨"107", "85", some 84⟩, ⟨"108", "13", some 12⟩, ⟨"109", "50", some 49⟩, ⟨"110", "108", some 111⟩, ⟨"110", "116", some 119⟩, ⟨"111", "21", some 20⟩, ⟨"113", "21", some 20⟩, ⟨"114", "108", some 111⟩, ⟨"115", "114", some 117⟩, ⟨"116", "100", some 103⟩, ⟨"116", "102", some 105⟩, ⟨"116", "110", some 113⟩, ⟨"116", "13", some 12⟩, ⟨"117", "104", some 107⟩, ⟨"117", "106", some 109⟩, ⟨"119", "13", some 12⟩, ⟨"120", "45", some 44⟩, ⟨"121", "100", some 103⟩, ⟨"121", "102", some 105⟩, ⟨"123", "125", some 128⟩, ⟨"124", "123", some 126⟩, ⟨"125", "130", some 133⟩, ⟨"126", "125", some 128⟩, ⟨"126", "128", some 131⟩, ⟨"126", "129", some 132⟩, ⟨"127", "125", some 128⟩, ⟨"128", "127", some 130⟩, ⟨"128", "125", some 128⟩, ⟨"129", "125", some 128⟩, ⟨"129", "130", some 133⟩, ⟨"130", "125", some 128⟩, ⟨"130", "129", some 132⟩, ⟨"133", "13", some 12⟩, ⟨"134", "96", some 99⟩, ⟨"135", "85", some 84⟩, ⟨"135", "96", some 99⟩, ⟨"135", "133", some 136⟩, ⟨"135", "135A", some 139⟩, ⟨"135", "50", some 49⟩, ⟨"136", "133", some 136⟩, ⟨"138", "154", some 158⟩, ⟨"138", "152", some 156⟩, ⟨"138", "139", some 143⟩, ⟨"138", "140", some 144⟩, ⟨"140", "157", some 163⟩, ⟨"140", "160", some 166⟩, ⟨"140", "161", some 167⟩, ⟨"140", "158", some 164⟩, ⟨"142", "156", some 162⟩, ⟨"145", "144", some 148⟩, ⟨"151", "150", some 154⟩, ⟨"152", "153", some 157⟩, ⟨"152", "154", some 158⟩, ⟨"152", "151", some 155⟩, ⟨"153", "152", some 156⟩, ⟨"153", "154", some 158⟩, ⟨"154", "154A", some 159⟩, ⟨"154", "152", some 156⟩, ⟨"154", "163", some 169⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"154A", "154", some 158⟩, ⟨"154A", "157", some 163⟩, ⟨"155", "151", some 155⟩, ⟨"155", "157", some 163⟩, ⟨"157", "155", some 161⟩, ⟨"157", "150", some 154⟩, ⟨"157", "151", some 155⟩, ⟨"158", "160", some 166⟩, ⟨"158", "157", some 163⟩, ⟨"159", "151", some 155⟩, ⟨"160", "157", some 163⟩, ⟨"160", "163", some 169⟩, ⟨"160", "161", some 167⟩, ⟨"161", "160", some 166⟩, ⟨"164", "139", some 143⟩, ⟨"165", "154", some 158⟩, ⟨"170", "172", some 178⟩, ⟨"170", "171", some 177⟩, ⟨"171", "174", some 180⟩, ⟨"171", "175", some 181⟩, ⟨"171", "176", some 182⟩, ⟨"172", "174", some 180⟩, ⟨"172", "175", some 181⟩, ⟨"174", "171", some 177⟩, ⟨"174", "173", some 179⟩, ⟨"209", "62", some 61⟩, ⟨"209", "37", some 36⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_65_rev

namespace act_2017_26_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩]
def doc : CompactAct := ⟨"act_2017_26_rev", 2017, 26, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "18", some 17⟩, ⟨"2", "15", some 14⟩, ⟨"2", "5", some 4⟩, ⟨"2", "6", some 5⟩, ⟨"2", "3", some 2⟩, ⟨"2", "9", some 8⟩, ⟨"3", "9", some 8⟩, ⟨"7", "8", some 7⟩, ⟨"7", "9", some 8⟩, ⟨"8", "9", some 8⟩, ⟨"21", "26", some 25⟩, ⟨"22", "25", some 24⟩, ⟨"23", "26", some 25⟩, ⟨"24", "26", some 25⟩, ⟨"24", "14", some 13⟩, ⟨"25", "18", some 17⟩, ⟨"32", "28", some 27⟩, ⟨"35", "9", some 8⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2017_26_rev

namespace act_2018_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", false⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", false⟩, ⟨"67", false⟩, ⟨"68", false⟩, ⟨"69", false⟩, ⟨"70", false⟩, ⟨"71", false⟩, ⟨"72", false⟩, ⟨"73", false⟩, ⟨"74", false⟩, ⟨"75", false⟩, ⟨"76", false⟩]
def doc : CompactAct := ⟨"act_2018_16_rev", 2018, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2018_16_rev

namespace act_2019_31_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩]
def doc : CompactAct := ⟨"act_2019_31_rev", 2019, 31, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "6", some 5⟩, ⟨"2", "11", some 10⟩, ⟨"2", "4", some 3⟩, ⟨"2", "31", some 30⟩, ⟨"2", "17", some 16⟩, ⟨"2", "32", some 31⟩, ⟨"2", "26", some 25⟩, ⟨"2", "5", some 4⟩, ⟨"7", "31", some 30⟩, ⟨"11", "12", some 11⟩, ⟨"12", "11", some 10⟩, ⟨"14", "26", some 25⟩, ⟨"15", "14", some 13⟩, ⟨"17", "27", some 26⟩, ⟨"22", "26", some 25⟩, ⟨"22", "38", some 37⟩, ⟨"26", "11", some 10⟩, ⟨"26", "12", some 11⟩, ⟨"26", "15", some 14⟩, ⟨"26", "27", some 26⟩, ⟨"26", "28", some 27⟩, ⟨"28", "27", some 26⟩, ⟨"28", "20", some 19⟩, ⟨"29", "28", some 27⟩, ⟨"30", "32", some 31⟩, ⟨"31", "7", some 6⟩, ⟨"34", "7", some 6⟩, ⟨"37", "27", some 26⟩, ⟨"39", "9", some 8⟩, ⟨"39", "10", some 9⟩, ⟨"39", "32", some 31⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2019_31_rev

namespace act_2020_2_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"28A", true⟩, ⟨"28B", true⟩, ⟨"28C", true⟩, ⟨"28D", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩]
def doc : CompactAct := ⟨"act_2020_2_rev", 2020, 2, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "4", some 3⟩, ⟨"23", "17", some 16⟩, ⟨"28A", "28B", some 29⟩, ⟨"28B", "28", some 27⟩, ⟨"28B", "28A", some 28⟩, ⟨"28C", "28", some 27⟩, ⟨"28C", "28B", some 29⟩, ⟨"28D", "28C", some 30⟩, ⟨"28D", "28B", some 29⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"5", "108", none⟩, ⟨"23", "49", none⟩, ⟨"28", "1078", none⟩, ⟨"28", "1079", none⟩, ⟨"28B", "1078", none⟩, ⟨"28B", "1079", none⟩, ⟨"28C", "1094", none⟩, ⟨"28D", "1094", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2020_2_rev

namespace act_2020_13_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩]
def doc : CompactAct := ⟨"act_2020_13_rev", 2020, 13, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "1", some 0⟩, ⟨"15", "14", some 13⟩, ⟨"16", "14", some 13⟩, ⟨"17", "14", some 13⟩, ⟨"21", "20", some 19⟩, ⟨"23", "26", some 25⟩, ⟨"24", "26", some 25⟩, ⟨"25", "24", some 23⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"14", "4F", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2020_13_rev

namespace act_2020_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩]
def doc : CompactAct := ⟨"act_2020_27_rev", 2020, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "5", some 4⟩, ⟨"11", "10", some 9⟩, ⟨"14", "10", some 9⟩, ⟨"14", "11", some 10⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"9", "37", none⟩, ⟨"10", "67", none⟩, ⟨"10", "40", none⟩, ⟨"11", "40", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2020_27_rev

namespace act_2022_41_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩]
def doc : CompactAct := ⟨"act_2022_41_rev", 2022, 41, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "8", some 7⟩, ⟨"61", "8", some 7⟩, ⟨"62", "8", some 7⟩, ⟨"62", "3", some 2⟩, ⟨"65", "62", some 61⟩, ⟨"66", "8", some 7⟩, ⟨"66", "73", some 72⟩, ⟨"69", "12", some 11⟩, ⟨"70", "14", some 13⟩, ⟨"71", "15", some 14⟩, ⟨"72", "73", some 72⟩, ⟨"72", "47", some 46⟩, ⟨"73", "74", some 73⟩, ⟨"73", "75", some 74⟩, ⟨"73", "76", some 75⟩, ⟨"73", "77", some 76⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"72", "139ZY", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2022_41_rev

namespace act_2022_48_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩]
def doc : CompactAct := ⟨"act_2022_48_rev", 2022, 48, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "3", some 2⟩, ⟨"2", "21", some 20⟩, ⟨"2", "97", some 96⟩, ⟨"2", "98", some 97⟩, ⟨"2", "47", some 46⟩, ⟨"2", "27", some 26⟩, ⟨"2", "16", some 15⟩, ⟨"2", "80", some 79⟩, ⟨"2", "10", some 9⟩, ⟨"2", "18", some 17⟩, ⟨"3", "51", some 50⟩, ⟨"4", "16", some 15⟩, ⟨"9", "8", some 7⟩, ⟨"9", "11", some 10⟩, ⟨"10", "49", some 48⟩, ⟨"10", "50", some 49⟩, ⟨"10", "51", some 50⟩, ⟨"10", "53", some 52⟩, ⟨"10", "54", some 53⟩, ⟨"10", "59", some 58⟩, ⟨"11", "10", some 9⟩, ⟨"12", "10", some 9⟩, ⟨"12", "11", some 10⟩, ⟨"14", "37", some 36⟩, ⟨"14", "23", some 22⟩, ⟨"14", "57", some 56⟩, ⟨"14", "26", some 25⟩, ⟨"14", "30", some 29⟩, ⟨"14", "31", some 30⟩, ⟨"14", "40", some 39⟩, ⟨"14", "34", some 33⟩, ⟨"14", "39", some 38⟩, ⟨"14", "43", some 42⟩, ⟨"14", "32", some 31⟩, ⟨"14", "15", some 14⟩, ⟨"14", "24", some 23⟩, ⟨"15", "17", some 16⟩, ⟨"15", "19", some 18⟩, ⟨"15", "21", some 20⟩, ⟨"15", "29", some 28⟩, ⟨"15", "37", some 36⟩, ⟨"15", "44", some 43⟩, ⟨"16", "11", some 10⟩, ⟨"17", "15", some 14⟩, ⟨"17", "8", some 7⟩, ⟨"18", "10", some 9⟩, ⟨"19", "15", some 14⟩, ⟨"19", "21", some 20⟩, ⟨"19", "24", some 23⟩, ⟨"19", "74", some 73⟩, ⟨"20", "27", some 26⟩, ⟨"20", "110", some 109⟩, ⟨"20", "18", some 17⟩, ⟨"20", "87", some 86⟩, ⟨"20", "60", some 59⟩, ⟨"20", "57", some 56⟩, ⟨"20", "83", some 82⟩, ⟨"20", "84", some 83⟩, ⟨"20", "85", some 84⟩, ⟨"21", "15", some 14⟩, ⟨"21", "22", some 21⟩, ⟨"22", "21", some 20⟩, ⟨"22", "25", some 24⟩, ⟨"23", "21", some 20⟩, ⟨"23", "24", some 23⟩, ⟨"23", "57", some 56⟩, ⟨"24", "21", some 20⟩, ⟨"24", "18", some 17⟩, ⟨"25", "21", some 20⟩, ⟨"25", "27", some 26⟩, ⟨"25", "23", some 22⟩, ⟨"26", "21", some 20⟩, ⟨"26", "23", some 22⟩, ⟨"27", "28", some 27⟩, ⟨"27", "21", some 20⟩, ⟨"27", "25", some 24⟩, ⟨"27", "57", some 56⟩, ⟨"27", "84", some 83⟩, ⟨"28", "21", some 20⟩, ⟨"28", "27", some 26⟩, ⟨"28", "57", some 56⟩, ⟨"28", "25", some 24⟩, ⟨"28", "56", some 55⟩, ⟨"29", "15", some 14⟩, ⟨"30", "29", some 28⟩, ⟨"30", "35", some 34⟩, ⟨"31", "29", some 28⟩, ⟨"31", "32", some 31⟩, ⟨"31", "23", some 22⟩, ⟨"32", "29", some 28⟩, ⟨"32", "24", some 23⟩, ⟨"33", "29", some 28⟩, ⟨"33", "35", some 34⟩, ⟨"34", "26", some 25⟩, ⟨"35", "28", some 27⟩, ⟨"35", "36", some 35⟩, ⟨"35", "29", some 28⟩, ⟨"35", "33", some 32⟩, ⟨"35", "57", some 56⟩, ⟨"35", "84", some 83⟩, ⟨"36", "28", some 27⟩, ⟨"36", "35", some 34⟩, ⟨"36", "21", some 20⟩, ⟨"36", "27", some 26⟩, ⟨"37", "15", some 14⟩, ⟨"38", "37", some 36⟩, ⟨"38", "25", some 24⟩, ⟨"38", "42", some 41⟩, ⟨"39", "37", some 36⟩, ⟨"39", "30", some 29⟩, ⟨"40", "37", some 36⟩, ⟨"40", "41", some 40⟩, ⟨"40", "31", some 30⟩, ⟨"40", "23", some 22⟩, ⟨"41", "37", some 36⟩, ⟨"41", "24", some 23⟩, ⟨"42", "25", some 24⟩, ⟨"42", "37", some 36⟩, ⟨"42", "21", some 20⟩, ⟨"42", "27", some 26⟩, ⟨"42", "44", some 43⟩, ⟨"42", "23", some 22⟩, ⟨"42", "40", some 39⟩, ⟨"42", "33", some 32⟩, ⟨"42", "29", some 28⟩, ⟨"42", "35", some 34⟩, ⟨"43", "37", some 36⟩, ⟨"43", "23", some 22⟩, ⟨"43", "40", some 39⟩, ⟨"44", "28", some 27⟩, ⟨"44", "45", some 44⟩, ⟨"44", "37", some 36⟩, ⟨"44", "25", some 24⟩, ⟨"44", "42", some 41⟩, ⟨"44", "57", some 56⟩, ⟨"44", "84", some 83⟩, ⟨"45", "28", some 27⟩, ⟨"45", "44", some 43⟩, ⟨"45", "21", some 20⟩, ⟨"45", "27", some 26⟩, ⟨"47", "49", some 48⟩, ⟨"47", "21", some 20⟩, ⟨"48", "47", some 46⟩, ⟨"48", "57", some 56⟩, ⟨"49", "57", some 56⟩, ⟨"49", "48", some 47⟩, ⟨"50", "57", some 56⟩, ⟨"50", "47", some 46⟩, ⟨"51", "21", some 20⟩, ⟨"51", "20", some 19⟩, ⟨"52", "21", some 20⟩, ⟨"52", "55", some 54⟩, ⟨"52", "20", some 19⟩, ⟨"53", "101", some 100⟩, ⟨"53", "49", some 48⟩, ⟨"53", "57", some 56⟩, ⟨"53", "55", some 54⟩, ⟨"54", "53", some 52⟩, ⟨"54", "57", some 56⟩, ⟨"54", "55", some 54⟩, ⟨"55", "52", some 51⟩, ⟨"55", "53", some 52⟩, ⟨"55", "54", some 53⟩, ⟨"56", "27", some 26⟩, ⟨"56", "67", some 66⟩, ⟨"56", "81", some 80⟩, ⟨"56", "80", some 79⟩, ⟨"56", "57", some 56⟩, ⟨"57", "52", some 51⟩, ⟨"57", "18", some 17⟩, ⟨"57", "46", some 45⟩, ⟨"57", "47", some 46⟩, ⟨"57", "48", some 47⟩, ⟨"57", "53", some 52⟩, ⟨"57", "54", some 53⟩, ⟨"57", "30", some 29⟩, ⟨"57", "19", some 18⟩, ⟨"57", "27", some 26⟩, ⟨"57", "56", some 55⟩, ⟨"57", "20", some 19⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"58", "15", some 14⟩, ⟨"58", "29", some 28⟩, ⟨"58", "37", some 36⟩, ⟨"60", "78", some 77⟩, ⟨"60", "64", some 63⟩, ⟨"60", "74", some 73⟩, ⟨"60", "66", some 65⟩, ⟨"60", "77", some 76⟩, ⟨"60", "80", some 79⟩, ⟨"60", "81", some 80⟩, ⟨"62", "63", some 62⟩, ⟨"62", "69", some 68⟩, ⟨"62", "73", some 72⟩, ⟨"63", "62", some 61⟩, ⟨"63", "73", some 72⟩, ⟨"63", "6", some 5⟩, ⟨"64", "62", some 61⟩, ⟨"65", "64", some 63⟩, ⟨"65", "66", some 65⟩, ⟨"66", "64", some 63⟩, ⟨"66", "67", some 66⟩, ⟨"67", "66", some 65⟩, ⟨"67", "62", some 61⟩, ⟨"68", "67", some 66⟩, ⟨"68", "66", some 65⟩, ⟨"68", "56", some 55⟩, ⟨"70", "69", some 68⟩, ⟨"70", "72", some 71⟩, ⟨"71", "69", some 68⟩, ⟨"71", "70", some 69⟩, ⟨"72", "69", some 68⟩, ⟨"73", "62", some 61⟩, ⟨"73", "80", some 79⟩, ⟨"73", "63", some 62⟩, ⟨"73", "64", some 63⟩, ⟨"73", "71", some 70⟩, ⟨"74", "61", some 60⟩, ⟨"75", "74", some 73⟩, ⟨"75", "81", some 80⟩, ⟨"75", "77", some 76⟩, ⟨"75", "24", some 23⟩, ⟨"76", "74", some 73⟩, ⟨"76", "75", some 74⟩, ⟨"77", "19", some 18⟩, ⟨"78", "74", some 73⟩, ⟨"78", "61", some 60⟩, ⟨"79", "80", some 79⟩, ⟨"79", "75", some 74⟩, ⟨"79", "74", some 73⟩, ⟨"80", "79", some 78⟩, ⟨"80", "75", some 74⟩, ⟨"80", "73", some 72⟩, ⟨"81", "75", some 74⟩, ⟨"81", "74", some 73⟩, ⟨"82", "74", some 73⟩, ⟨"82", "69", some 68⟩, ⟨"82", "82", some 81⟩, ⟨"82", "70", some 69⟩, ⟨"86", "20", some 19⟩, ⟨"87", "20", some 19⟩, ⟨"87", "3", some 2⟩, ⟨"88", "91", some 90⟩, ⟨"88", "93", some 92⟩, ⟨"88", "97", some 96⟩, ⟨"88", "98", some 97⟩, ⟨"88", "8", some 7⟩, ⟨"88", "99", some 98⟩, ⟨"90", "8", some 7⟩, ⟨"90", "89", some 88⟩, ⟨"92", "89", some 88⟩, ⟨"93", "92", some 91⟩, ⟨"94", "90", some 89⟩, ⟨"94", "92", some 91⟩, ⟨"94", "96", some 95⟩, ⟨"95", "94", some 93⟩, ⟨"95", "90", some 89⟩, ⟨"95", "91", some 90⟩, ⟨"95", "8", some 7⟩, ⟨"95", "93", some 92⟩, ⟨"95", "57", some 56⟩, ⟨"95", "80", some 79⟩, ⟨"95", "103", some 102⟩, ⟨"96", "95", some 94⟩, ⟨"96", "91", some 90⟩, ⟨"96", "8", some 7⟩, ⟨"96", "93", some 92⟩, ⟨"96", "57", some 56⟩, ⟨"96", "80", some 79⟩, ⟨"97", "8", some 7⟩, ⟨"98", "97", some 96⟩, ⟨"98", "35", some 34⟩, ⟨"99", "97", some 96⟩, ⟨"99", "98", some 97⟩, ⟨"99", "100", some 99⟩, ⟨"100", "99", some 98⟩, ⟨"101", "100", some 99⟩, ⟨"102", "80", some 79⟩, ⟨"103", "96", some 95⟩, ⟨"103", "95", some 94⟩, ⟨"104", "8", some 7⟩, ⟨"104", "12", some 11⟩, ⟨"104", "15", some 14⟩, ⟨"104", "16", some 15⟩, ⟨"104", "52", some 51⟩, ⟨"104", "99", some 98⟩, ⟨"104", "46", some 45⟩, ⟨"104", "27", some 26⟩, ⟨"106", "99", some 98⟩, ⟨"107", "95", some 94⟩, ⟨"108", "8", some 7⟩, ⟨"108", "97", some 96⟩, ⟨"108", "99", some 98⟩, ⟨"109", "11", some 10⟩, ⟨"109", "12", some 11⟩, ⟨"109", "15", some 14⟩, ⟨"109", "16", some 15⟩, ⟨"109", "52", some 51⟩, ⟨"109", "98", some 97⟩, ⟨"109", "99", some 98⟩, ⟨"111", "7", some 6⟩, ⟨"111", "15", some 14⟩, ⟨"112", "7", some 6⟩, ⟨"112", "83", some 82⟩, ⟨"113", "11", some 10⟩, ⟨"113", "7", some 6⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2022_48_rev

end IeLaw.RevisedCorpus.Shard17
