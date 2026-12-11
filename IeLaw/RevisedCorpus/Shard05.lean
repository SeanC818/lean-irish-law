import IeLaw.Kernel

/-! # IeLaw.RevisedCorpus.Shard05 (Generated) — 32 consolidated LRC Revised Acts -/

namespace IeLaw.RevisedCorpus.Shard05
open IeLaw

set_option maxRecDepth 50000
set_option maxHeartbeats 4000000

namespace act_1939_13_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"22", true⟩, ⟨"22A", true⟩, ⟨"22B", true⟩, ⟨"22C", true⟩, ⟨"22D", true⟩, ⟨"22E", true⟩, ⟨"22F", true⟩, ⟨"22G", true⟩, ⟨"22H", true⟩, ⟨"22I", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"30A", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", false⟩, ⟨"59", false⟩]
def doc : CompactAct := ⟨"act_1939_13_rev", 1939, 13, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"22A", "22C", some 25⟩, ⟨"22A", "22B", some 24⟩, ⟨"22A", "22", some 22⟩, ⟨"22B", "22", some 22⟩, ⟨"22E", "22", some 22⟩, ⟨"30A", "30A", some 40⟩, ⟨"38", "39", some 49⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1939_13_rev

namespace act_1939_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"37A", true⟩, ⟨"37B", true⟩, ⟨"37C", true⟩, ⟨"37D", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩]
def doc : CompactAct := ⟨"act_1939_24_rev", 1939, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1939_24_rev

namespace act_1952_15_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩]
def doc : CompactAct := ⟨"act_1952_15_rev", 1952, 15, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"53", "2", some 1⟩, ⟨"53", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"2", "4", some 3⟩, ⟨"8", "5", some 4⟩, ⟨"52", "6", some 5⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1952_15_rev

namespace act_1954_18_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", false⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"40A", true⟩, ⟨"40B", true⟩, ⟨"40C", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", false⟩, ⟨"77", false⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"86A", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"91A", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"95A", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", false⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"117A", false⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩, ⟨"134", true⟩, ⟨"135", true⟩, ⟨"136", true⟩, ⟨"137", true⟩, ⟨"138", true⟩, ⟨"139", true⟩, ⟨"140", true⟩, ⟨"141", true⟩, ⟨"142", true⟩, ⟨"142A", false⟩, ⟨"143", true⟩, ⟨"144", true⟩, ⟨"145", true⟩, ⟨"146", true⟩, ⟨"147", true⟩, ⟨"148", true⟩, ⟨"149", true⟩, ⟨"150", true⟩, ⟨"151", true⟩, ⟨"152", true⟩, ⟨"153", true⟩, ⟨"154", true⟩, ⟨"155", true⟩, ⟨"156", true⟩, ⟨"157", true⟩, ⟨"158", true⟩, ⟨"159", true⟩, ⟨"160", true⟩, ⟨"161", true⟩, ⟨"162", true⟩, ⟨"163", true⟩, ⟨"164", true⟩, ⟨"165", true⟩, ⟨"166", true⟩, ⟨"167", true⟩, ⟨"168", true⟩, ⟨"169", true⟩, ⟨"169A", true⟩, ⟨"170", true⟩]
def sc_1 : Array CompactSec := #[⟨"171", true⟩, ⟨"172", true⟩, ⟨"173", true⟩, ⟨"174", true⟩, ⟨"175", true⟩, ⟨"176", true⟩, ⟨"176A", true⟩, ⟨"177", true⟩, ⟨"177A", true⟩, ⟨"177B", true⟩, ⟨"177C", true⟩, ⟨"177D", true⟩, ⟨"178", true⟩, ⟨"178A", true⟩, ⟨"178B", true⟩, ⟨"178C", true⟩, ⟨"178D", true⟩, ⟨"178E", true⟩, ⟨"178F", true⟩, ⟨"178G", true⟩, ⟨"179", true⟩, ⟨"179A", true⟩, ⟨"179B", true⟩, ⟨"179C", true⟩, ⟨"179D", true⟩, ⟨"179E", true⟩, ⟨"179F", true⟩, ⟨"180", false⟩, ⟨"181", true⟩, ⟨"182", true⟩, ⟨"183", true⟩, ⟨"184", true⟩, ⟨"184A", true⟩, ⟨"184B", true⟩, ⟨"184C", true⟩, ⟨"184D", true⟩, ⟨"184E", true⟩, ⟨"184F", true⟩, ⟨"184G", true⟩, ⟨"184H", true⟩, ⟨"184I", true⟩, ⟨"184J", true⟩, ⟨"184K", true⟩, ⟨"184L", true⟩, ⟨"184LA", true⟩, ⟨"184M", true⟩, ⟨"184N", true⟩, ⟨"184O", true⟩, ⟨"184P", true⟩, ⟨"185", true⟩, ⟨"186", true⟩, ⟨"187", true⟩, ⟨"187A", true⟩, ⟨"188", false⟩, ⟨"189", true⟩, ⟨"190", true⟩, ⟨"191", true⟩, ⟨"192", true⟩, ⟨"193", true⟩, ⟨"194", true⟩, ⟨"195", true⟩, ⟨"196", true⟩, ⟨"197", true⟩, ⟨"197A", true⟩, ⟨"198", true⟩, ⟨"199", true⟩, ⟨"200", true⟩, ⟨"201", true⟩, ⟨"202", true⟩, ⟨"203", true⟩, ⟨"203A", true⟩, ⟨"203B", true⟩, ⟨"203C", true⟩, ⟨"203D", true⟩, ⟨"204", true⟩, ⟨"205", true⟩, ⟨"205A", true⟩, ⟨"206", true⟩, ⟨"207", true⟩, ⟨"208", true⟩, ⟨"209", true⟩, ⟨"210", true⟩, ⟨"211", true⟩, ⟨"211A", true⟩, ⟨"212", true⟩, ⟨"212A", true⟩, ⟨"212B", true⟩, ⟨"213", true⟩, ⟨"213A", true⟩, ⟨"214", true⟩, ⟨"215", false⟩, ⟨"216", false⟩, ⟨"217", false⟩, ⟨"218", false⟩, ⟨"219", false⟩, ⟨"220", false⟩, ⟨"221", false⟩, ⟨"222", false⟩, ⟨"223", false⟩, ⟨"224", false⟩, ⟨"225", true⟩, ⟨"226", true⟩, ⟨"227", false⟩, ⟨"228", false⟩, ⟨"229", true⟩, ⟨"230", true⟩, ⟨"231", true⟩, ⟨"232", true⟩, ⟨"233", true⟩, ⟨"234", true⟩, ⟨"235", true⟩, ⟨"236", true⟩, ⟨"237", true⟩, ⟨"238", true⟩, ⟨"239", true⟩, ⟨"240", true⟩, ⟨"240A", true⟩, ⟨"240B", true⟩, ⟨"241", true⟩, ⟨"242", true⟩, ⟨"243", true⟩, ⟨"244", true⟩, ⟨"245", true⟩, ⟨"246", true⟩, ⟨"247", true⟩, ⟨"248", true⟩, ⟨"249", true⟩, ⟨"250", true⟩, ⟨"251", true⟩, ⟨"252", true⟩, ⟨"253", true⟩, ⟨"254", true⟩, ⟨"255", true⟩, ⟨"256", true⟩, ⟨"257", true⟩, ⟨"258", true⟩, ⟨"258A", true⟩, ⟨"259", true⟩, ⟨"260", true⟩, ⟨"261", true⟩, ⟨"262", true⟩, ⟨"263", true⟩, ⟨"264", true⟩, ⟨"265", true⟩, ⟨"266", true⟩, ⟨"267", true⟩, ⟨"268", true⟩, ⟨"269", true⟩, ⟨"270", true⟩, ⟨"271", true⟩, ⟨"272", true⟩, ⟨"273", true⟩, ⟨"274", true⟩, ⟨"275", true⟩, ⟨"276", true⟩, ⟨"277", true⟩, ⟨"278", true⟩, ⟨"279", true⟩, ⟨"280", true⟩, ⟨"281", true⟩, ⟨"282", true⟩, ⟨"283", true⟩, ⟨"284", true⟩, ⟨"285", true⟩, ⟨"286", true⟩, ⟨"287", true⟩, ⟨"288", true⟩, ⟨"289", true⟩, ⟨"290", true⟩, ⟨"291", true⟩, ⟨"292", true⟩, ⟨"293", true⟩, ⟨"294", true⟩, ⟨"295", false⟩, ⟨"296", false⟩, ⟨"297", true⟩, ⟨"298", true⟩, ⟨"299", true⟩, ⟨"300", true⟩, ⟨"301", true⟩]
def sc_2 : Array CompactSec := #[⟨"302", false⟩, ⟨"303", true⟩, ⟨"304", true⟩, ⟨"305", true⟩, ⟨"306", true⟩, ⟨"307", true⟩, ⟨"308", true⟩, ⟨"309", true⟩, ⟨"310", true⟩, ⟨"311", true⟩, ⟨"312", true⟩, ⟨"313", true⟩, ⟨"314", true⟩, ⟨"315", false⟩, ⟨"316", false⟩, ⟨"317", true⟩, ⟨"318", false⟩, ⟨"319", true⟩, ⟨"320", true⟩, ⟨"321", true⟩, ⟨"322", true⟩, ⟨"323", true⟩, ⟨"324", true⟩, ⟨"325", true⟩, ⟨"326", true⟩, ⟨"327", true⟩, ⟨"328", true⟩, ⟨"329", true⟩, ⟨"330", true⟩, ⟨"331", true⟩, ⟨"332", true⟩, ⟨"333", true⟩, ⟨"334", true⟩, ⟨"335", true⟩]
def doc : CompactAct := ⟨"act_1954_18_rev", 1954, 18, 180, #[sc_0, sc_1, sc_2]⟩
def vr_0 : List CompactRef := [⟨"2", "137", some 144⟩, ⟨"2", "5", some 4⟩, ⟨"2", "289", some 347⟩, ⟨"2", "56", some 59⟩, ⟨"2", "90", some 94⟩, ⟨"2", "87", some 91⟩, ⟨"2", "88", some 92⟩, ⟨"2", "82", some 85⟩, ⟨"2", "169", some 177⟩, ⟨"2", "21", some 20⟩, ⟨"2", "184F", some 217⟩, ⟨"2", "240B", some 297⟩, ⟨"2", "59", some 62⟩, ⟨"2", "135", some 142⟩, ⟨"2", "232", some 287⟩, ⟨"2", "6", some 5⟩, ⟨"2", "321", some 379⟩, ⟨"2", "164", some 172⟩, ⟨"2", "184LA", some 224⟩, ⟨"2", "4", some 3⟩, ⟨"2", "118", some 125⟩, ⟨"2", "240", some 295⟩, ⟨"2", "176A", some 186⟩, ⟨"2", "23", some 22⟩, ⟨"2", "53", some 55⟩, ⟨"2", "63", some 66⟩, ⟨"2", "70", some 73⟩, ⟨"2", "55", some 58⟩, ⟨"2", "66", some 69⟩, ⟨"17", "22", some 21⟩, ⟨"19", "53", some 55⟩, ⟨"19", "70", some 73⟩, ⟨"19", "63", some 66⟩, ⟨"20", "70", some 73⟩, ⟨"20", "55", some 58⟩, ⟨"21", "44", some 46⟩, ⟨"21", "62", some 65⟩, ⟨"21", "53", some 55⟩, ⟨"21", "70", some 73⟩, ⟨"21", "55", some 58⟩, ⟨"23", "22", some 21⟩, ⟨"28", "27", some 26⟩, ⟨"44", "21", some 20⟩, ⟨"51", "47", some 49⟩, ⟨"51", "48", some 50⟩, ⟨"51", "50", some 52⟩, ⟨"53A", "53", some 55⟩, ⟨"53A", "64", some 67⟩, ⟨"53A", "75", some 78⟩, ⟨"58", "53", some 55⟩, ⟨"58", "54", some 57⟩, ⟨"58", "55", some 58⟩, ⟨"59", "58", some 61⟩, ⟨"61", "53", some 55⟩, ⟨"62", "55", some 58⟩, ⟨"63", "53", some 55⟩, ⟨"63", "70", some 73⟩, ⟨"64", "53", some 55⟩, ⟨"66", "55", some 58⟩, ⟨"69", "53", some 55⟩, ⟨"70", "53", some 55⟩, ⟨"70", "69", some 72⟩, ⟨"70", "64", some 67⟩, ⟨"70", "65", some 68⟩, ⟨"70", "63", some 66⟩, ⟨"71", "54", some 57⟩, ⟨"72", "70", some 73⟩, ⟨"72", "69", some 72⟩, ⟨"72", "53", some 55⟩, ⟨"72", "55", some 58⟩, ⟨"72", "67", some 70⟩, ⟨"72", "68", some 71⟩, ⟨"72", "297", some 355⟩, ⟨"78", "81", some 84⟩, ⟨"79", "81", some 84⟩, ⟨"80", "70", some 73⟩, ⟨"81", "73", some 76⟩, ⟨"81", "80", some 83⟩, ⟨"81", "74", some 77⟩, ⟨"88", "87", some 91⟩, ⟨"91A", "92", some 97⟩, ⟨"95", "92", some 97⟩, ⟨"95", "93", some 98⟩, ⟨"95", "94", some 99⟩, ⟨"95A", "91A", some 96⟩, ⟨"100", "97", some 103⟩, ⟨"102", "100", some 106⟩, ⟨"103", "88", some 92⟩, ⟨"104", "88", some 92⟩, ⟨"113", "149", some 157⟩, ⟨"113", "159", some 167⟩, ⟨"114", "177C", some 190⟩, ⟨"114", "178G", some 199⟩, ⟨"114", "178E", some 197⟩, ⟨"115", "88", some 92⟩, ⟨"118", "86A", some 90⟩, ⟨"118", "119", some 126⟩, ⟨"118", "5", some 4⟩, ⟨"119", "91A", some 96⟩, ⟨"131", "177C", some 190⟩, ⟨"133", "177C", some 190⟩, ⟨"134", "177C", some 190⟩, ⟨"136", "177C", some 190⟩, ⟨"137", "177C", some 190⟩, ⟨"138", "177C", some 190⟩, ⟨"141", "177C", some 190⟩, ⟨"142", "177C", some 190⟩, ⟨"144", "177C", some 190⟩, ⟨"145", "177C", some 190⟩, ⟨"147", "177C", some 190⟩, ⟨"150", "177C", some 190⟩, ⟨"157", "177C", some 190⟩, ⟨"159", "177C", some 190⟩, ⟨"160", "177C", some 190⟩, ⟨"161", "184", some 211⟩, ⟨"161", "195", some 240⟩, ⟨"161", "177C", some 190⟩, ⟨"162", "161", some 169⟩, ⟨"162", "177C", some 190⟩, ⟨"162", "178C", some 195⟩, ⟨"162", "179C", some 203⟩, ⟨"164", "177C", some 190⟩, ⟨"165", "177C", some 190⟩, ⟨"166", "177C", some 190⟩, ⟨"167", "177C", some 190⟩, ⟨"168", "177C", some 190⟩, ⟨"169", "4", some 3⟩, ⟨"169", "7", some 6⟩, ⟨"169A", "4", some 3⟩, ⟨"169A", "6", some 5⟩, ⟨"172", "171", some 180⟩, ⟨"173", "172", some 181⟩, ⟨"174", "91A", some 96⟩, ⟨"177", "177A", some 188⟩, ⟨"177", "184", some 211⟩, ⟨"177", "196", some 241⟩, ⟨"177A", "177", some 187⟩, ⟨"177B", "177C", some 190⟩, ⟨"177C", "177B", some 189⟩, ⟨"177D", "177", some 187⟩, ⟨"177D", "177C", some 190⟩, ⟨"177D", "192", some 237⟩, ⟨"178", "179", some 200⟩, ⟨"178", "184", some 211⟩, ⟨"178", "196", some 241⟩, ⟨"178A", "178", some 192⟩, ⟨"178B", "178C", some 195⟩, ⟨"178C", "178B", some 194⟩, ⟨"178C", "184", some 211⟩, ⟨"178D", "178", some 192⟩, ⟨"178D", "178C", some 195⟩, ⟨"178D", "192", some 237⟩, ⟨"178E", "177C", some 190⟩, ⟨"178F", "178E", some 197⟩, ⟨"178F", "178G", some 199⟩, ⟨"178F", "196", some 241⟩, ⟨"178G", "178F", some 198⟩, ⟨"178G", "178E", some 197⟩, ⟨"179", "184", some 211⟩, ⟨"179A", "179", some 200⟩, ⟨"179B", "179C", some 203⟩, ⟨"179C", "179B", some 202⟩, ⟨"179C", "184", some 211⟩, ⟨"179D", "179E", some 205⟩, ⟨"179D", "179C", some 203⟩, ⟨"179E", "179D", some 204⟩, ⟨"179E", "178C", some 195⟩, ⟨"179E", "178D", some 196⟩, ⟨"179F", "178E", some 197⟩, ⟨"179F", "179D", some 204⟩, ⟨"182", "91A", some 96⟩, ⟨"184", "177", some 187⟩, ⟨"184", "177C", some 190⟩, ⟨"184", "178C", some 195⟩, ⟨"184", "179C", some 203⟩, ⟨"184", "179D", some 204⟩, ⟨"184B", "184A", some 212⟩, ⟨"184C", "184D", some 215⟩, ⟨"184C", "42", some 44⟩, ⟨"184D", "184C", some 214⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def vr_1 : List CompactRef := [⟨"184H", "184I", some 220⟩, ⟨"184I", "184H", some 219⟩, ⟨"184J", "184K", some 222⟩, ⟨"184J", "42", some 44⟩, ⟨"184K", "184J", some 221⟩, ⟨"184L", "184O", some 227⟩, ⟨"184LA", "184J", some 221⟩, ⟨"184LA", "2", some 1⟩, ⟨"184LA", "240", some 295⟩, ⟨"184O", "184P", some 228⟩, ⟨"184P", "184O", some 227⟩, ⟨"187A", "192", some 237⟩, ⟨"187A", "178E", some 197⟩, ⟨"187A", "177C", some 190⟩, ⟨"189", "212A", some 265⟩, ⟨"190", "212A", some 265⟩, ⟨"192", "4", some 3⟩, ⟨"192", "3", some 2⟩, ⟨"192", "7", some 6⟩, ⟨"192", "178E", some 197⟩, ⟨"192", "177C", some 190⟩, ⟨"192", "169", some 177⟩, ⟨"193", "189", some 234⟩, ⟨"193", "190", some 235⟩, ⟨"194", "4", some 3⟩, ⟨"202", "13", some 12⟩, ⟨"202", "203", some 249⟩, ⟨"203", "13", some 12⟩, ⟨"203D", "202", some 248⟩, ⟨"205", "132", some 139⟩, ⟨"205", "133", some 140⟩, ⟨"206", "212A", some 265⟩, ⟨"207", "208", some 259⟩, ⟨"208", "195", some 240⟩, ⟨"208", "118", some 125⟩, ⟨"208", "119", some 126⟩, ⟨"209", "192", some 237⟩, ⟨"209", "118", some 125⟩, ⟨"209", "208", some 259⟩, ⟨"210", "192", some 237⟩, ⟨"210", "119", some 126⟩, ⟨"210", "208", some 259⟩, ⟨"211", "212A", some 265⟩, ⟨"211A", "196", some 241⟩, ⟨"211A", "208", some 259⟩, ⟨"212A", "211", some 262⟩, ⟨"212B", "161", some 169⟩, ⟨"213", "209", some 260⟩, ⟨"225", "155", some 163⟩, ⟨"229", "212A", some 265⟩, ⟨"233", "135", some 142⟩, ⟨"240", "211A", some 263⟩, ⟨"240", "178G", some 199⟩, ⟨"240", "212A", some 265⟩, ⟨"240", "121", some 128⟩, ⟨"240A", "240B", some 297⟩, ⟨"242", "97", some 103⟩, ⟨"242", "92", some 97⟩, ⟨"248", "52", some 54⟩, ⟨"248", "267", some 325⟩, ⟨"255", "243", some 300⟩, ⟨"259", "97", some 103⟩, ⟨"277", "276", some 334⟩, ⟨"278", "276", some 334⟩, ⟨"284", "279", some 337⟩, ⟨"293", "61", some 64⟩, ⟨"293", "293", some 351⟩, ⟨"297", "67", some 70⟩, ⟨"297", "12", some 11⟩, ⟨"297", "53", some 55⟩, ⟨"297", "63", some 66⟩, ⟨"297", "70", some 73⟩, ⟨"297", "55", some 58⟩, ⟨"297", "66", some 69⟩, ⟨"297", "60", some 63⟩, ⟨"297", "72", some 75⟩, ⟨"301", "232", some 287⟩, ⟨"319", "328", some 386⟩, ⟨"319", "320", some 378⟩, ⟨"322", "114", some 120⟩, ⟨"323", "329", some 387⟩, ⟨"324", "12", some 11⟩, ⟨"324", "45", some 47⟩, ⟨"324", "30", some 29⟩, ⟨"325", "30", some 29⟩, ⟨"328", "330", some 388⟩]
private theorem vr_ok_1 : doc.allRefsValid vr_1 = true := by decide
def validRefs : List CompactRef := vr_0 ++ vr_1
theorem valid_refs_proved : doc.allRefsValid validRefs = true := doc.allRefsValid_append vr_0 (vr_1) vr_ok_0 (vr_ok_1)
def rr_0 : List CompactRef := [⟨"61", "296", some 354⟩, ⟨"70", "296", some 354⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1954_18_rev

namespace act_1961_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"22A", true⟩, ⟨"22B", true⟩, ⟨"23", true⟩, ⟨"23A", true⟩, ⟨"23B", true⟩, ⟨"23C", true⟩, ⟨"23D", true⟩, ⟨"23E", true⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"35A", true⟩, ⟨"36", true⟩, ⟨"37", false⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", false⟩, ⟨"44A", false⟩, ⟨"44B", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", false⟩, ⟨"50", true⟩, ⟨"51", false⟩, ⟨"51A", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"56A", true⟩, ⟨"56B", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"69A", true⟩, ⟨"69B", true⟩, ⟨"69C", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"72A", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"78A", true⟩, ⟨"78B", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"81A", true⟩, ⟨"82", true⟩, ⟨"83", false⟩, ⟨"84", false⟩, ⟨"85", true⟩, ⟨"86", false⟩, ⟨"87", true⟩, ⟨"88", false⟩, ⟨"89", false⟩, ⟨"90", false⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"100A", true⟩, ⟨"101", true⟩, ⟨"101A", false⟩, ⟨"101B", true⟩, ⟨"101C", true⟩, ⟨"101D", true⟩, ⟨"102", true⟩, ⟨"103", false⟩, ⟨"104", false⟩, ⟨"105", false⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"109A", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", false⟩, ⟨"117", false⟩, ⟨"118", true⟩, ⟨"119", false⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", false⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩]
def doc : CompactAct := ⟨"act_1961_24_rev", 1961, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "27", some 33⟩, ⟨"3", "15", some 14⟩, ⟨"3", "63", some 75⟩, ⟨"3", "62", some 74⟩, ⟨"3", "33", some 39⟩, ⟨"3", "34", some 40⟩, ⟨"3", "68", some 80⟩, ⟨"3", "66", some 78⟩, ⟨"3", "26", some 32⟩, ⟨"3", "18", some 17⟩, ⟨"3", "23A", some 25⟩, ⟨"3", "23B", some 26⟩, ⟨"3", "22", some 21⟩, ⟨"3", "23", some 24⟩, ⟨"3", "28", some 34⟩, ⟨"3", "59", some 71⟩, ⟨"3", "58", some 70⟩, ⟨"7", "6", some 5⟩, ⟨"18", "3", some 2⟩, ⟨"22", "42", some 49⟩, ⟨"22", "60", some 72⟩, ⟨"23D", "23E", some 29⟩, ⟨"23D", "23C", some 27⟩, ⟨"23D", "42", some 49⟩, ⟨"23E", "23C", some 27⟩, ⟨"23E", "42", some 49⟩, ⟨"26", "52", some 62⟩, ⟨"26", "106", some 130⟩, ⟨"26", "56", some 66⟩, ⟨"33", "18", some 17⟩, ⟨"35", "42", some 49⟩, ⟨"35", "38", some 45⟩, ⟨"35", "40", some 47⟩, ⟨"35", "26", some 32⟩, ⟨"35", "35", some 41⟩, ⟨"35", "28", some 34⟩, ⟨"38", "102", some 126⟩, ⟨"38", "3", some 2⟩, ⟨"38", "23A", some 25⟩, ⟨"38", "23B", some 26⟩, ⟨"40", "35", some 41⟩, ⟨"40", "38", some 45⟩, ⟨"41", "38", some 45⟩, ⟨"42", "33", some 39⟩, ⟨"42", "34", some 40⟩, ⟨"42", "36", some 43⟩, ⟨"43", "30", some 36⟩, ⟨"43", "29", some 35⟩, ⟨"43", "31", some 37⟩, ⟨"53", "52", some 62⟩, ⟨"55", "11", some 10⟩, ⟨"56A", "78A", some 95⟩, ⟨"56B", "56A", some 67⟩, ⟨"78A", "56A", some 67⟩, ⟨"101B", "35", some 41⟩, ⟨"101B", "97", some 116⟩, ⟨"101D", "13", some 12⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"3", "84", some 103⟩, ⟨"3", "45", some 54⟩, ⟨"3", "44", some 51⟩, ⟨"3", "90", some 109⟩, ⟨"95", "86", some 105⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1961_24_rev

namespace act_1966_21_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", false⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", false⟩, ⟨"38", true⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", true⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", false⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", false⟩, ⟨"60", false⟩, ⟨"61", true⟩, ⟨"62", false⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", false⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", false⟩, ⟨"86", true⟩, ⟨"87", false⟩, ⟨"88", false⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", false⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", false⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", false⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩]
def doc : CompactAct := ⟨"act_1966_21_rev", 1966, 21, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "7", some 6⟩, ⟨"47", "45", some 44⟩, ⟨"66", "86", some 85⟩, ⟨"67", "68", some 67⟩, ⟨"71", "66", some 65⟩, ⟨"71", "69", some 68⟩, ⟨"77", "76", some 75⟩, ⟨"92", "90", some 89⟩, ⟨"93", "101", some 100⟩, ⟨"93", "1", some 0⟩, ⟨"107", "86", some 85⟩, ⟨"121", "6", some 5⟩, ⟨"121", "3", some 2⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"5", "114", some 113⟩, ⟨"90", "25", some 24⟩, ⟨"95", "16", some 15⟩, ⟨"121", "60", some 59⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1966_21_rev

namespace act_1968_25_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"18A", false⟩, ⟨"19", false⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", false⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", false⟩, ⟨"65", true⟩, ⟨"66", true⟩]
def doc : CompactAct := ⟨"act_1968_25_rev", 1968, 25, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"16", "16", some 15⟩, ⟨"27", "37", some 37⟩, ⟨"27", "39", some 39⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"38", "35", some 35⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
def ar_0 : List CompactRef := [⟨"62", "84", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1968_25_rev

namespace act_1976_11_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"5B", true⟩, ⟨"5C", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"8A", true⟩, ⟨"8B", true⟩, ⟨"9", true⟩, ⟨"9A", true⟩, ⟨"9B", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"22", false⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩]
def doc : CompactAct := ⟨"act_1976_11_rev", 1976, 11, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "11", some 17⟩, ⟨"3", "5", some 4⟩, ⟨"5C", "5B", some 6⟩, ⟨"8", "9", some 13⟩, ⟨"8A", "9", some 13⟩, ⟨"9", "8", some 10⟩, ⟨"9A", "10", some 16⟩, ⟨"20", "11", some 17⟩, ⟨"20", "14", some 20⟩, ⟨"21A", "5", some 4⟩, ⟨"23", "5", some 4⟩, ⟨"23", "12", some 18⟩, ⟨"24", "8", some 10⟩, ⟨"27", "21", some 27⟩, ⟨"30", "5", some 4⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"3", "195", none⟩, ⟨"3", "198B", none⟩, ⟨"30", "98", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_1976_11_rev

namespace act_1976_39_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", false⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", false⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"23A", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"53A", true⟩, ⟨"53B", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", false⟩, ⟨"61", false⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", false⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"74A", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩]
def doc : CompactAct := ⟨"act_1976_39_rev", 1976, 39, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "14", some 13⟩, ⟨"2", "47", some 47⟩, ⟨"2", "55", some 57⟩, ⟨"3", "48", some 48⟩, ⟨"8", "1", some 0⟩, ⟨"21", "40", some 40⟩, ⟨"22", "29", some 29⟩, ⟨"22", "24", some 24⟩, ⟨"22", "42", some 42⟩, ⟨"23", "29", some 29⟩, ⟨"23", "42", some 42⟩, ⟨"27", "24", some 24⟩, ⟨"29", "3", some 2⟩, ⟨"29", "75", some 78⟩, ⟨"32", "31", some 31⟩, ⟨"34", "42", some 42⟩, ⟨"35", "42", some 42⟩, ⟨"37", "42", some 42⟩, ⟨"39", "18", some 17⟩, ⟨"44", "72", some 74⟩, ⟨"44", "29", some 29⟩, ⟨"53B", "53A", some 54⟩, ⟨"55", "69", some 71⟩, ⟨"59", "18", some 17⟩, ⟨"69", "72", some 74⟩, ⟨"72", "29", some 29⟩, ⟨"74", "28", some 28⟩, ⟨"74", "69", some 71⟩, ⟨"74A", "74", some 76⟩, ⟨"75", "29", some 29⟩, ⟨"75", "12", some 11⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1976_39_rev

namespace act_1983_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", false⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"29A", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", false⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", false⟩, ⟨"64", false⟩, ⟨"65", false⟩, ⟨"66", false⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", false⟩, ⟨"72", false⟩, ⟨"73", false⟩, ⟨"74", false⟩, ⟨"75", false⟩, ⟨"76", false⟩, ⟨"77", false⟩, ⟨"78", false⟩, ⟨"79", false⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", false⟩, ⟨"83", false⟩, ⟨"84", false⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", false⟩, ⟨"88", false⟩, ⟨"89", false⟩, ⟨"90", false⟩, ⟨"91", false⟩, ⟨"92", false⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", false⟩]
def doc : CompactAct := ⟨"act_1983_24_rev", 1983, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "10", some 9⟩, ⟨"2", "9", some 8⟩, ⟨"4", "37", some 37⟩, ⟨"4", "13", some 12⟩, ⟨"5", "37", some 37⟩, ⟨"10", "29", some 28⟩, ⟨"10", "31", some 31⟩, ⟨"13", "12", some 11⟩, ⟨"27", "2", some 1⟩, ⟨"28", "2", some 1⟩, ⟨"30", "28", some 27⟩, ⟨"39", "50", some 50⟩, ⟨"53", "61", some 61⟩, ⟨"55", "50", some 50⟩, ⟨"55", "41", some 41⟩, ⟨"61", "60", some 60⟩, ⟨"69", "18", some 17⟩, ⟨"81", "50", some 50⟩, ⟨"98", "110", some 110⟩, ⟨"104", "103", some 103⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"15", "14", some 13⟩, ⟨"44", "63", some 63⟩, ⟨"59", "87", some 87⟩, ⟨"70", "72", some 72⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1983_24_rev

namespace act_1984_16_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩]
def doc : CompactAct := ⟨"act_1984_16_rev", 1984, 16, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1984_16_rev

namespace act_1994_5_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"6C", true⟩, ⟨"6D", true⟩, ⟨"6E", true⟩, ⟨"6F", true⟩, ⟨"6G", true⟩, ⟨"6H", true⟩, ⟨"6I", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_1994_5_rev", 1994, 5, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"2", "3", some 2⟩, ⟨"3A", "3", some 2⟩, ⟨"4", "3", some 2⟩, ⟨"5", "3", some 2⟩, ⟨"5A", "3", some 2⟩, ⟨"5A", "4", some 4⟩, ⟨"6", "3", some 2⟩, ⟨"6", "4", some 4⟩, ⟨"6A", "3", some 2⟩, ⟨"6B", "3", some 2⟩, ⟨"6H", "6D", some 11⟩, ⟨"7", "3", some 2⟩, ⟨"7", "6A", some 8⟩, ⟨"7", "6C", some 10⟩, ⟨"8", "7", some 17⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_1994_5_rev

namespace act_2001_25_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", false⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", false⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"71A", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩]
def doc : CompactAct := ⟨"act_2001_25_rev", 2001, 25, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "14", some 15⟩, ⟨"2", "63", some 64⟩, ⟨"2", "71", some 72⟩, ⟨"2", "32", some 33⟩, ⟨"2", "31", some 32⟩, ⟨"2", "50", some 51⟩, ⟨"2", "3", some 3⟩, ⟨"2", "10", some 11⟩, ⟨"2", "62", some 63⟩, ⟨"2", "15", some 16⟩, ⟨"2", "48", some 49⟩, ⟨"8", "9", some 10⟩, ⟨"9", "12", some 13⟩, ⟨"12", "9", some 10⟩, ⟨"12", "10", some 11⟩, ⟨"13", "12", some 13⟩, ⟨"15", "18", some 19⟩, ⟨"16", "18", some 19⟩, ⟨"16", "15", some 16⟩, ⟨"17", "15", some 16⟩, ⟨"17", "33", some 34⟩, ⟨"18", "17", some 18⟩, ⟨"18", "15", some 16⟩, ⟨"21", "17", some 18⟩, ⟨"23", "25", some 26⟩, ⟨"24", "23", some 24⟩, ⟨"24", "14", some 15⟩, ⟨"26", "25", some 26⟩, ⟨"27", "25", some 26⟩, ⟨"27", "26", some 27⟩, ⟨"28", "18", some 19⟩, ⟨"33", "17", some 18⟩, ⟨"42", "51", some 52⟩, ⟨"42", "55", some 56⟩, ⟨"43", "19", some 20⟩, ⟨"48", "17", some 18⟩, ⟨"49", "17", some 18⟩, ⟨"51", "33", some 34⟩, ⟨"52", "51", some 52⟩, ⟨"52", "66", some 67⟩, ⟨"57", "58", some 59⟩, ⟨"58", "17", some 18⟩, ⟨"61", "25", some 26⟩, ⟨"62", "66", some 67⟩, ⟨"64", "63", some 64⟩, ⟨"64", "65", some 66⟩, ⟨"65", "64", some 65⟩, ⟨"69", "25", some 26⟩, ⟨"71A", "13", some 14⟩, ⟨"71A", "27", some 28⟩, ⟨"72", "15", some 16⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"6", "94", none⟩, ⟨"72", "184", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2001_25_rev

namespace act_2005_20_rev
def sc_0 : Array CompactSec := #[⟨"1", false⟩, ⟨"2", false⟩, ⟨"3", false⟩, ⟨"3A", false⟩, ⟨"3B", false⟩, ⟨"4", false⟩, ⟨"5", false⟩, ⟨"6", false⟩, ⟨"7", false⟩, ⟨"8", false⟩, ⟨"9", false⟩, ⟨"10", false⟩, ⟨"11", false⟩, ⟨"12", false⟩, ⟨"13", false⟩, ⟨"13A", false⟩, ⟨"14", false⟩, ⟨"15", false⟩, ⟨"16", false⟩, ⟨"17", false⟩, ⟨"18", false⟩, ⟨"19", false⟩, ⟨"20", false⟩, ⟨"20A", false⟩, ⟨"21", false⟩, ⟨"22", false⟩, ⟨"23", false⟩, ⟨"24", false⟩, ⟨"25", false⟩, ⟨"26", false⟩, ⟨"27", false⟩, ⟨"28", false⟩, ⟨"28A", false⟩, ⟨"29", false⟩, ⟨"30", false⟩, ⟨"31", false⟩, ⟨"32", false⟩, ⟨"33", false⟩, ⟨"33A", false⟩, ⟨"33B", false⟩, ⟨"33C", false⟩, ⟨"33D", false⟩, ⟨"33E", false⟩, ⟨"33F", false⟩, ⟨"33G", false⟩, ⟨"33H", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"41A", false⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", false⟩, ⟨"48", false⟩, ⟨"49", false⟩, ⟨"50", false⟩, ⟨"51", false⟩, ⟨"52", false⟩, ⟨"53", false⟩, ⟨"54", false⟩, ⟨"55", false⟩, ⟨"56", false⟩, ⟨"57", false⟩, ⟨"58", false⟩, ⟨"59", false⟩, ⟨"60", false⟩, ⟨"61", false⟩, ⟨"62", false⟩, ⟨"62A", false⟩, ⟨"62B", false⟩, ⟨"62C", false⟩, ⟨"62D", false⟩, ⟨"62E", false⟩, ⟨"62F", false⟩, ⟨"62G", false⟩, ⟨"62H", false⟩, ⟨"62I", false⟩, ⟨"62J", false⟩, ⟨"62K", false⟩, ⟨"62L", false⟩, ⟨"62M", false⟩, ⟨"62N", false⟩, ⟨"62O", false⟩, ⟨"62P", false⟩, ⟨"62Q", false⟩, ⟨"62R", false⟩, ⟨"62S", false⟩, ⟨"63", false⟩, ⟨"64", false⟩, ⟨"65", false⟩, ⟨"66", false⟩, ⟨"67", false⟩, ⟨"68", false⟩, ⟨"69", false⟩, ⟨"70", false⟩, ⟨"71", false⟩, ⟨"72", false⟩, ⟨"73", false⟩, ⟨"74", false⟩, ⟨"75", false⟩, ⟨"76", false⟩, ⟨"77", false⟩, ⟨"78", false⟩, ⟨"79", false⟩, ⟨"80", false⟩, ⟨"81", false⟩, ⟨"81A", false⟩, ⟨"82", false⟩, ⟨"83", false⟩, ⟨"84", false⟩, ⟨"85", false⟩, ⟨"86", false⟩, ⟨"87", false⟩, ⟨"88", false⟩, ⟨"89", false⟩, ⟨"90", false⟩, ⟨"91", false⟩, ⟨"92", false⟩, ⟨"93", false⟩, ⟨"94", false⟩, ⟨"95", false⟩, ⟨"96", false⟩, ⟨"97", false⟩, ⟨"98", false⟩, ⟨"99", false⟩, ⟨"100", false⟩, ⟨"101", false⟩, ⟨"101A", false⟩, ⟨"102", false⟩, ⟨"102A", false⟩, ⟨"102B", false⟩, ⟨"103", false⟩, ⟨"103A", false⟩, ⟨"104", false⟩, ⟨"105", false⟩, ⟨"106", false⟩, ⟨"107", false⟩, ⟨"108", false⟩, ⟨"109", false⟩, ⟨"110", false⟩, ⟨"111", false⟩, ⟨"112", false⟩, ⟨"113", false⟩, ⟨"114", false⟩, ⟨"115", false⟩, ⟨"116", false⟩, ⟨"117", false⟩, ⟨"117A", false⟩, ⟨"118", false⟩, ⟨"119", false⟩, ⟨"120", false⟩, ⟨"121", false⟩, ⟨"122", false⟩, ⟨"123", false⟩, ⟨"124", false⟩, ⟨"125", false⟩, ⟨"126", false⟩, ⟨"127", false⟩, ⟨"127A", false⟩, ⟨"128", false⟩, ⟨"129", false⟩, ⟨"130", false⟩, ⟨"131", false⟩, ⟨"132", false⟩]
def doc : CompactAct := ⟨"act_2005_20_rev", 2005, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2005_20_rev

namespace act_2006_9_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩]
def doc : CompactAct := ⟨"act_2006_9_rev", 2006, 9, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "7", some 6⟩, ⟨"1", "6", some 5⟩, ⟨"1", "8", some 7⟩, ⟨"1", "9", some 8⟩, ⟨"1", "4", some 3⟩, ⟨"1", "18", some 17⟩, ⟨"5", "7", some 6⟩, ⟨"5", "10", some 9⟩, ⟨"6", "11", some 10⟩, ⟨"6", "15", some 14⟩, ⟨"7", "9", some 8⟩, ⟨"7", "8", some 7⟩, ⟨"7", "10", some 9⟩, ⟨"9", "4", some 3⟩, ⟨"9", "7", some 6⟩, ⟨"10", "7", some 6⟩, ⟨"10", "14", some 13⟩, ⟨"10", "8", some 7⟩, ⟨"11", "3", some 2⟩, ⟨"15", "8", some 7⟩, ⟨"15", "10", some 9⟩, ⟨"15", "11", some 10⟩, ⟨"15", "14", some 13⟩, ⟨"16", "6", some 5⟩, ⟨"16", "15", some 14⟩, ⟨"17", "6", some 5⟩, ⟨"19", "7", some 6⟩, ⟨"19", "5", some 4⟩, ⟨"19", "6", some 5⟩, ⟨"19", "11", some 10⟩, ⟨"19", "14", some 13⟩, ⟨"20", "18", some 17⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2006_9_rev

namespace act_2006_40_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩]
def doc : CompactAct := ⟨"act_2006_40_rev", 2006, 40, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"23", "24", some 23⟩, ⟨"24", "26", some 25⟩, ⟨"27", "24", some 23⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"22", "181B", none⟩, ⟨"22", "182B", none⟩, ⟨"22", "182D", none⟩, ⟨"22", "181A", none⟩, ⟨"22", "181", none⟩, ⟨"22", "182A", none⟩, ⟨"22", "182C", none⟩, ⟨"25", "46", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2006_40_rev

namespace act_2007_22_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩]
def doc : CompactAct := ⟨"act_2007_22_rev", 2007, 22, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_22_rev

namespace act_2007_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩]
def doc : CompactAct := ⟨"act_2007_27_rev", 2007, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "16", some 15⟩, ⟨"7", "6", some 5⟩, ⟨"8", "7", some 6⟩, ⟨"9", "8", some 7⟩, ⟨"9", "7", some 6⟩, ⟨"10", "6", some 5⟩, ⟨"10", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2007_27_rev

namespace act_2009_19_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩]
def doc : CompactAct := ⟨"act_2009_19_rev", 2009, 19, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "2", some 1⟩, ⟨"1", "5", some 4⟩, ⟨"1", "6", some 5⟩, ⟨"1", "7", some 6⟩, ⟨"3", "7", some 6⟩, ⟨"4", "7", some 6⟩, ⟨"5", "4", some 3⟩, ⟨"5", "6", some 5⟩, ⟨"7", "4", some 3⟩, ⟨"7", "5", some 4⟩, ⟨"7", "2", some 1⟩, ⟨"8", "4", some 3⟩, ⟨"8", "5", some 4⟩, ⟨"8", "2", some 1⟩, ⟨"9", "4", some 3⟩, ⟨"9", "7", some 6⟩, ⟨"10", "9", some 8⟩, ⟨"10", "13", some 12⟩, ⟨"10", "7", some 6⟩, ⟨"11", "7", some 6⟩, ⟨"11", "12", some 11⟩, ⟨"12", "5", some 4⟩, ⟨"12", "6", some 5⟩, ⟨"12", "7", some 6⟩, ⟨"12", "11", some 10⟩, ⟨"13", "7", some 6⟩, ⟨"13", "6", some 5⟩, ⟨"14", "7", some 6⟩, ⟨"15", "4", some 3⟩, ⟨"15", "7", some 6⟩, ⟨"15", "8", some 7⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_19_rev

namespace act_2009_27_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", false⟩, ⟨"34", false⟩, ⟨"35", false⟩, ⟨"36", false⟩, ⟨"37", false⟩, ⟨"38", false⟩, ⟨"39", false⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩, ⟨"101", true⟩, ⟨"102", true⟩, ⟨"103", true⟩, ⟨"104", true⟩, ⟨"105", true⟩, ⟨"106", true⟩, ⟨"107", true⟩, ⟨"108", true⟩, ⟨"109", true⟩, ⟨"110", true⟩, ⟨"111", true⟩, ⟨"112", true⟩, ⟨"113", true⟩, ⟨"114", true⟩, ⟨"115", true⟩, ⟨"116", true⟩, ⟨"117", true⟩, ⟨"118", true⟩, ⟨"119", true⟩, ⟨"120", true⟩, ⟨"121", true⟩, ⟨"122", true⟩, ⟨"123", true⟩, ⟨"124", true⟩, ⟨"125", true⟩, ⟨"126", true⟩, ⟨"127", true⟩, ⟨"128", true⟩, ⟨"129", true⟩, ⟨"130", true⟩, ⟨"131", true⟩, ⟨"132", true⟩, ⟨"133", true⟩]
def doc : CompactAct := ⟨"act_2009_27_rev", 2009, 27, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "64", some 63⟩, ⟨"3", "48", some 47⟩, ⟨"3", "11", some 10⟩, ⟨"3", "116", some 115⟩, ⟨"3", "5", some 4⟩, ⟨"3", "18", some 17⟩, ⟨"8", "26", some 25⟩, ⟨"9", "10", some 9⟩, ⟨"12", "11", some 10⟩, ⟨"16", "17", some 16⟩, ⟨"17", "16", some 15⟩, ⟨"21", "72", some 71⟩, ⟨"23", "24", some 23⟩, ⟨"26", "64", some 63⟩, ⟨"30", "31", some 30⟩, ⟨"31", "30", some 29⟩, ⟨"43", "45", some 44⟩, ⟨"45", "44", some 43⟩, ⟨"46", "44", some 43⟩, ⟨"48", "49", some 48⟩, ⟨"49", "80", some 79⟩, ⟨"57", "56", some 55⟩, ⟨"58", "56", some 55⟩, ⟨"62", "63", some 62⟩, ⟨"63", "62", some 61⟩, ⟨"65", "64", some 63⟩, ⟨"66", "83", some 82⟩, ⟨"67", "68", some 67⟩, ⟨"81", "80", some 79⟩, ⟨"86", "57", some 56⟩, ⟨"90", "91", some 90⟩, ⟨"90", "84", some 83⟩, ⟨"97", "98", some 97⟩, ⟨"98", "100", some 99⟩, ⟨"99", "97", some 96⟩, ⟨"99", "98", some 97⟩, ⟨"99", "100", some 99⟩, ⟨"99", "112", some 111⟩, ⟨"100", "97", some 96⟩, ⟨"101", "97", some 96⟩, ⟨"101", "100", some 99⟩, ⟨"106", "107", some 106⟩, ⟨"107", "106", some 105⟩, ⟨"109", "110", some 109⟩, ⟨"113", "112", some 111⟩, ⟨"113", "107", some 106⟩, ⟨"114", "112", some 111⟩, ⟨"114", "113", some 112⟩, ⟨"117", "116", some 115⟩, ⟨"117", "31", some 30⟩, ⟨"117", "74", some 73⟩, ⟨"120", "121", some 120⟩, ⟨"122", "123", some 122⟩, ⟨"123", "124", some 123⟩, ⟨"124", "123", some 122⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"3", "33", some 32⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2009_27_rev

namespace act_2011_3_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"3A", true⟩, ⟨"3B", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"6B", true⟩, ⟨"6C", true⟩, ⟨"6D", true⟩, ⟨"6E", true⟩, ⟨"6F", true⟩, ⟨"7", false⟩, ⟨"7A", true⟩, ⟨"7B", true⟩, ⟨"7C", true⟩, ⟨"7D", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"12A", true⟩, ⟨"12B", true⟩, ⟨"12C", true⟩, ⟨"12D", true⟩, ⟨"12E", true⟩, ⟨"12F", true⟩, ⟨"12G", true⟩, ⟨"12H", true⟩, ⟨"12I", true⟩, ⟨"12J", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_2011_3_rev", 2011, 3, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "12J", some 33⟩, ⟨"1", "6", some 7⟩, ⟨"3", "12D", some 27⟩, ⟨"3", "6", some 7⟩, ⟨"3A", "12D", some 27⟩, ⟨"3B", "12D", some 27⟩, ⟨"3B", "6C", some 10⟩, ⟨"4", "3", some 2⟩, ⟨"5", "3", some 2⟩, ⟨"6A", "3A", some 3⟩, ⟨"6B", "6A", some 8⟩, ⟨"6B", "10", some 21⟩, ⟨"6B", "3A", some 3⟩, ⟨"6D", "6C", some 10⟩, ⟨"6D", "10", some 21⟩, ⟨"6E", "6B", some 9⟩, ⟨"6E", "6F", some 13⟩, ⟨"6E", "1", some 0⟩, ⟨"6F", "6A", some 8⟩, ⟨"6F", "6B", some 9⟩, ⟨"7A", "3A", some 3⟩, ⟨"7B", "7A", some 15⟩, ⟨"7B", "3A", some 3⟩, ⟨"7B", "10", some 21⟩, ⟨"7C", "3A", some 3⟩, ⟨"7C", "7A", some 15⟩, ⟨"7D", "7C", some 17⟩, ⟨"7D", "3A", some 3⟩, ⟨"7D", "7A", some 15⟩, ⟨"7D", "10", some 21⟩, ⟨"8", "6", some 7⟩, ⟨"9", "6", some 7⟩, ⟨"10", "6", some 7⟩, ⟨"12D", "3", some 2⟩, ⟨"12D", "12F", some 29⟩, ⟨"12E", "12F", some 29⟩, ⟨"12F", "6", some 7⟩, ⟨"12F", "6A", some 8⟩, ⟨"12G", "6F", some 13⟩, ⟨"12G", "6A", some 8⟩, ⟨"12G", "7C", some 17⟩, ⟨"12G", "7D", some 18⟩, ⟨"12G", "6B", some 9⟩, ⟨"12I", "6", some 7⟩, ⟨"13A", "3", some 2⟩, ⟨"13A", "6A", some 8⟩, ⟨"13A", "3A", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2011_3_rev

namespace act_2012_20_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩]
def doc : CompactAct := ⟨"act_2012_20_rev", 2012, 20, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"8", "2", some 1⟩, ⟨"8", "4", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2012_20_rev

namespace act_2014_14_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"2A", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"4A", true⟩, ⟨"5", true⟩, ⟨"5A", true⟩, ⟨"6", true⟩, ⟨"6A", true⟩, ⟨"7", true⟩, ⟨"7A", true⟩, ⟨"7B", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"10A", true⟩, ⟨"10B", true⟩, ⟨"10C", true⟩, ⟨"10D", true⟩, ⟨"10E", true⟩, ⟨"10F", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"13A", true⟩, ⟨"14", true⟩, ⟨"14A", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"16A", true⟩, ⟨"16B", true⟩, ⟨"16C", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"21A", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩]
def doc : CompactAct := ⟨"act_2014_14_rev", 2014, 14, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"3", "10A", some 16⟩, ⟨"3", "6", some 8⟩, ⟨"3", "7A", some 11⟩, ⟨"3", "7", some 10⟩, ⟨"3", "5", some 6⟩, ⟨"4A", "6", some 8⟩, ⟨"5", "6", some 8⟩, ⟨"5A", "6", some 8⟩, ⟨"6", "6A", some 9⟩, ⟨"6", "16", some 29⟩, ⟨"6", "21", some 37⟩, ⟨"6", "8", some 13⟩, ⟨"6A", "6", some 8⟩, ⟨"6A", "7", some 10⟩, ⟨"6A", "7B", some 12⟩, ⟨"7", "7A", some 11⟩, ⟨"7", "10B", some 17⟩, ⟨"7A", "16C", some 32⟩, ⟨"7A", "7", some 10⟩, ⟨"7A", "16B", some 31⟩, ⟨"7A", "21A", some 38⟩, ⟨"7A", "21", some 37⟩, ⟨"8", "6", some 8⟩, ⟨"8", "6A", some 9⟩, ⟨"8", "10D", some 19⟩, ⟨"10", "6", some 8⟩, ⟨"10", "6A", some 9⟩, ⟨"10", "7B", some 12⟩, ⟨"10", "7", some 10⟩, ⟨"10B", "7", some 10⟩, ⟨"10B", "16C", some 32⟩, ⟨"10B", "16B", some 31⟩, ⟨"10B", "21A", some 38⟩, ⟨"10B", "21", some 37⟩, ⟨"10C", "8", some 13⟩, ⟨"10C", "7A", some 11⟩, ⟨"10C", "10E", some 20⟩, ⟨"10D", "8", some 13⟩, ⟨"10D", "7A", some 11⟩, ⟨"10D", "10E", some 20⟩, ⟨"10E", "10C", some 18⟩, ⟨"10E", "7A", some 11⟩, ⟨"10E", "10D", some 19⟩, ⟨"12", "3", some 3⟩, ⟨"13", "3", some 3⟩, ⟨"14A", "16", some 29⟩, ⟨"14A", "6", some 8⟩, ⟨"14A", "10F", some 21⟩, ⟨"16", "6A", some 9⟩, ⟨"16", "10C", some 18⟩, ⟨"16A", "10C", some 18⟩, ⟨"16B", "16", some 29⟩, ⟨"16C", "6A", some 9⟩, ⟨"16C", "16", some 29⟩, ⟨"17", "18", some 34⟩, ⟨"17", "7", some 10⟩, ⟨"17", "6", some 8⟩, ⟨"17", "3", some 3⟩, ⟨"17", "10", some 15⟩, ⟨"18", "6", some 8⟩, ⟨"18", "10", some 15⟩, ⟨"21", "10C", some 18⟩, ⟨"21", "10E", some 20⟩, ⟨"21", "8", some 13⟩, ⟨"21A", "10C", some 18⟩, ⟨"22", "8", some 13⟩, ⟨"22", "10C", some 18⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2014_14_rev

namespace act_2015_42_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩]
def doc : CompactAct := ⟨"act_2015_42_rev", 2015, 42, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "25", some 24⟩, ⟨"1", "26", some 25⟩, ⟨"1", "31", some 30⟩, ⟨"80", "76", some 75⟩, ⟨"81", "76", some 75⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2015_42_rev

namespace act_2016_17_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"25A", true⟩, ⟨"26", false⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩]
def doc : CompactAct := ⟨"act_2016_17_rev", 2016, 17, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "52", some 52⟩, ⟨"3", "6", some 5⟩, ⟨"3", "4", some 3⟩, ⟨"3", "34", some 34⟩, ⟨"3", "11", some 10⟩, ⟨"3", "13", some 12⟩, ⟨"4", "5", some 4⟩, ⟨"4", "11", some 10⟩, ⟨"4", "34", some 34⟩, ⟨"5", "4", some 3⟩, ⟨"6", "5", some 4⟩, ⟨"6", "4", some 3⟩, ⟨"6", "7", some 6⟩, ⟨"6", "8", some 7⟩, ⟨"8", "4", some 3⟩, ⟨"8", "9", some 8⟩, ⟨"8", "12", some 11⟩, ⟨"8", "6", some 5⟩, ⟨"9", "8", some 7⟩, ⟨"9", "4", some 3⟩, ⟨"9", "48", some 48⟩, ⟨"9", "12", some 11⟩, ⟨"10", "9", some 8⟩, ⟨"11", "4", some 3⟩, ⟨"11", "7", some 6⟩, ⟨"12", "5", some 4⟩, ⟨"12", "6", some 5⟩, ⟨"12", "7", some 6⟩, ⟨"12", "4", some 3⟩, ⟨"12", "9", some 8⟩, ⟨"15", "34", some 34⟩, ⟨"22", "7", some 6⟩, ⟨"25A", "34", some 34⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"18", "37E", none⟩, ⟨"18", "254", none⟩, ⟨"19", "173", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2016_17_rev

namespace act_2019_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", false⟩, ⟨"40", false⟩, ⟨"41", false⟩, ⟨"42", false⟩, ⟨"43", false⟩, ⟨"44", false⟩, ⟨"45", false⟩, ⟨"46", false⟩, ⟨"47", true⟩, ⟨"48", true⟩]
def doc : CompactAct := ⟨"act_2019_1_rev", 2019, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "8", some 7⟩, ⟨"2", "25", some 24⟩, ⟨"2", "19", some 18⟩, ⟨"2", "18", some 17⟩, ⟨"2", "12", some 11⟩, ⟨"2", "15", some 14⟩, ⟨"2", "7", some 6⟩, ⟨"8", "27", some 26⟩, ⟨"11", "9", some 8⟩, ⟨"13", "34", some 33⟩, ⟨"13", "9", some 8⟩, ⟨"13", "12", some 11⟩, ⟨"13", "10", some 9⟩, ⟨"14", "12", some 11⟩, ⟨"14", "9", some 8⟩, ⟨"18", "21", some 20⟩, ⟨"19", "24", some 23⟩, ⟨"19", "25", some 24⟩, ⟨"23", "24", some 23⟩, ⟨"24", "23", some 22⟩, ⟨"25", "16", some 15⟩, ⟨"25", "24", some 23⟩, ⟨"28", "13", some 12⟩, ⟨"30", "18", some 17⟩, ⟨"33", "31", some 30⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
def rr_0 : List CompactRef := [⟨"3", "41", some 40⟩]
private theorem rr_ok_0 : rr_0.all doc.refTargetsRepealed = true := by decide
theorem repealed_refs_proved : rr_0.all doc.refTargetsRepealed = true := rr_ok_0
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2019_1_rev

namespace act_2019_24_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"19A", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩]
def doc : CompactAct := ⟨"act_2019_24_rev", 2019, 24, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "4", some 3⟩, ⟨"2", "1", some 0⟩, ⟨"3", "6", some 5⟩, ⟨"3", "4", some 3⟩, ⟨"4", "3", some 2⟩, ⟨"6", "3", some 2⟩, ⟨"11", "4", some 3⟩, ⟨"14", "12", some 11⟩, ⟨"17", "9", some 8⟩, ⟨"23", "24", some 24⟩, ⟨"23", "26", some 26⟩, ⟨"28", "27", some 27⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"23", "31A", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2019_24_rev

namespace act_2019_33_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"32A", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"55A", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩, ⟨"63", true⟩, ⟨"64", true⟩, ⟨"65", true⟩, ⟨"66", true⟩, ⟨"67", true⟩, ⟨"68", true⟩, ⟨"69", true⟩, ⟨"70", true⟩, ⟨"71", true⟩, ⟨"72", true⟩, ⟨"73", true⟩, ⟨"74", true⟩, ⟨"75", true⟩, ⟨"76", true⟩, ⟨"77", true⟩, ⟨"78", true⟩, ⟨"79", true⟩, ⟨"80", true⟩, ⟨"81", true⟩, ⟨"82", true⟩, ⟨"83", true⟩, ⟨"84", true⟩, ⟨"85", true⟩, ⟨"86", true⟩, ⟨"87", true⟩, ⟨"88", true⟩, ⟨"89", true⟩, ⟨"89A", true⟩, ⟨"90", true⟩, ⟨"91", true⟩, ⟨"92", true⟩, ⟨"93", true⟩, ⟨"94", true⟩, ⟨"95", true⟩, ⟨"96", true⟩, ⟨"97", true⟩, ⟨"98", true⟩, ⟨"99", true⟩, ⟨"100", true⟩]
def doc : CompactAct := ⟨"act_2019_33_rev", 2019, 33, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"2", "16", some 15⟩, ⟨"2", "50", some 50⟩, ⟨"2", "55", some 55⟩, ⟨"2", "12", some 11⟩, ⟨"2", "6", some 5⟩, ⟨"2", "44", some 44⟩, ⟨"2", "5", some 4⟩, ⟨"2", "43", some 43⟩, ⟨"2", "17", some 16⟩, ⟨"2", "30", some 29⟩, ⟨"2", "24", some 23⟩, ⟨"2", "67", some 68⟩, ⟨"2", "89A", some 91⟩, ⟨"2", "90", some 92⟩, ⟨"2", "18", some 17⟩, ⟨"2", "49", some 49⟩, ⟨"2", "32", some 31⟩, ⟨"2", "91", some 93⟩, ⟨"2", "23", some 22⟩, ⟨"7", "11", some 10⟩, ⟨"7", "16", some 15⟩, ⟨"7", "43", some 43⟩, ⟨"7", "18", some 17⟩, ⟨"7", "23", some 22⟩, ⟨"8", "9", some 8⟩, ⟨"10", "12", some 11⟩, ⟨"11", "7", some 6⟩, ⟨"11", "18", some 17⟩, ⟨"11", "23", some 22⟩, ⟨"11", "43", some 43⟩, ⟨"13", "12", some 11⟩, ⟨"13", "14", some 13⟩, ⟨"14", "13", some 12⟩, ⟨"15", "12", some 11⟩, ⟨"18", "90", some 92⟩, ⟨"18", "7", some 6⟩, ⟨"18", "37", some 37⟩, ⟨"20", "21", some 20⟩, ⟨"20", "19", some 18⟩, ⟨"20", "22", some 21⟩, ⟨"21", "20", some 19⟩, ⟨"22", "18", some 17⟩, ⟨"23", "37", some 37⟩, ⟨"24", "25", some 24⟩, ⟨"24", "44", some 44⟩, ⟨"25", "24", some 23⟩, ⟨"26", "27", some 26⟩, ⟨"27", "26", some 25⟩, ⟨"27", "24", some 23⟩, ⟨"28", "23", some 22⟩, ⟨"33", "32", some 31⟩, ⟨"40", "39", some 39⟩, ⟨"42", "80", some 81⟩, ⟨"44", "45", some 45⟩, ⟨"45", "44", some 44⟩, ⟨"46", "44", some 44⟩, ⟨"46", "47", some 47⟩, ⟨"47", "46", some 46⟩, ⟨"47", "44", some 44⟩, ⟨"48", "43", some 43⟩, ⟨"48", "52", some 52⟩, ⟨"49", "34", some 34⟩, ⟨"50", "52", some 52⟩, ⟨"51", "53", some 53⟩, ⟨"51", "56", some 57⟩, ⟨"52", "59", some 60⟩, ⟨"52", "79", some 80⟩, ⟨"52", "80", some 81⟩, ⟨"53", "50", some 50⟩, ⟨"53", "51", some 51⟩, ⟨"53", "52", some 52⟩, ⟨"53", "56", some 57⟩, ⟨"53", "60", some 61⟩, ⟨"54", "53", some 53⟩, ⟨"54", "56", some 57⟩, ⟨"54", "51", some 51⟩, ⟨"55", "56", some 57⟩, ⟨"55A", "55", some 55⟩, ⟨"56", "53", some 53⟩, ⟨"56", "51", some 51⟩, ⟨"56", "60", some 61⟩, ⟨"57", "53", some 53⟩, ⟨"57", "59", some 60⟩, ⟨"57", "56", some 57⟩, ⟨"58", "53", some 53⟩, ⟨"58", "64", some 65⟩, ⟨"58", "76", some 77⟩, ⟨"59", "57", some 58⟩, ⟨"60", "53", some 53⟩, ⟨"60", "64", some 65⟩, ⟨"60", "63", some 64⟩, ⟨"61", "60", some 61⟩, ⟨"62", "63", some 64⟩, ⟨"63", "60", some 61⟩, ⟨"64", "60", some 61⟩, ⟨"64", "68", some 69⟩, ⟨"65", "66", some 67⟩, ⟨"66", "65", some 66⟩, ⟨"66", "67", some 68⟩, ⟨"67", "66", some 67⟩, ⟨"68", "60", some 61⟩, ⟨"69", "52", some 52⟩, ⟨"71", "76", some 77⟩, ⟨"73", "75", some 76⟩, ⟨"73", "76", some 77⟩, ⟨"74", "59", some 60⟩, ⟨"77", "78", some 79⟩, ⟨"79", "76", some 77⟩, ⟨"79", "68", some 69⟩, ⟨"79", "69", some 70⟩, ⟨"80", "59", some 60⟩, ⟨"80", "76", some 77⟩, ⟨"81", "69", some 70⟩, ⟨"82", "83", some 84⟩, ⟨"86", "68", some 69⟩, ⟨"86", "79", some 80⟩, ⟨"87", "59", some 60⟩, ⟨"87", "71", some 72⟩, ⟨"87", "58", some 59⟩, ⟨"87", "57", some 58⟩, ⟨"87", "79", some 80⟩, ⟨"89A", "99", some 101⟩, ⟨"89A", "7", some 6⟩, ⟨"89A", "18", some 17⟩, ⟨"89A", "11", some 10⟩, ⟨"89A", "90", some 92⟩, ⟨"90", "7", some 6⟩, ⟨"90", "18", some 17⟩, ⟨"91", "7", some 6⟩, ⟨"94", "59", some 60⟩, ⟨"100", "7", some 6⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2019_33_rev

namespace act_2020_1_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩]
def doc : CompactAct := ⟨"act_2020_1_rev", 2020, 1, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2020_1_rev

namespace act_2020_7_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩]
def doc : CompactAct := ⟨"act_2020_7_rev", 2020, 7, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"1", "14", some 13⟩, ⟨"5", "12", some 11⟩, ⟨"7", "4", some 3⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
def ar_0 : List CompactRef := [⟨"3", "37", none⟩, ⟨"4", "40", none⟩, ⟨"5", "67", none⟩]
private theorem ar_ok_0 : ar_0.all doc.refAbsent = true := by decide
theorem absent_refs_proved : ar_0.all doc.refAbsent = true := ar_ok_0
end act_2020_7_rev

namespace act_2020_19_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩]
def doc : CompactAct := ⟨"act_2020_19_rev", 2020, 19, 180, #[sc_0]⟩
def vr_0 : List CompactRef := []
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2020_19_rev

namespace act_2022_19_rev
def sc_0 : Array CompactSec := #[⟨"1", true⟩, ⟨"2", true⟩, ⟨"3", true⟩, ⟨"4", true⟩, ⟨"5", true⟩, ⟨"6", true⟩, ⟨"7", true⟩, ⟨"8", true⟩, ⟨"9", true⟩, ⟨"10", true⟩, ⟨"11", true⟩, ⟨"12", true⟩, ⟨"13", true⟩, ⟨"14", true⟩, ⟨"15", true⟩, ⟨"16", true⟩, ⟨"17", true⟩, ⟨"18", true⟩, ⟨"19", true⟩, ⟨"20", true⟩, ⟨"21", true⟩, ⟨"22", true⟩, ⟨"23", true⟩, ⟨"24", true⟩, ⟨"25", true⟩, ⟨"26", true⟩, ⟨"27", true⟩, ⟨"28", true⟩, ⟨"29", true⟩, ⟨"30", true⟩, ⟨"31", true⟩, ⟨"32", true⟩, ⟨"33", true⟩, ⟨"34", true⟩, ⟨"35", true⟩, ⟨"36", true⟩, ⟨"37", true⟩, ⟨"38", true⟩, ⟨"39", true⟩, ⟨"40", true⟩, ⟨"41", true⟩, ⟨"42", true⟩, ⟨"43", true⟩, ⟨"44", true⟩, ⟨"45", true⟩, ⟨"46", true⟩, ⟨"47", true⟩, ⟨"48", true⟩, ⟨"49", true⟩, ⟨"50", true⟩, ⟨"51", true⟩, ⟨"52", true⟩, ⟨"53", true⟩, ⟨"54", true⟩, ⟨"55", true⟩, ⟨"56", true⟩, ⟨"57", true⟩, ⟨"58", true⟩, ⟨"59", true⟩, ⟨"60", true⟩, ⟨"61", true⟩, ⟨"62", true⟩]
def doc : CompactAct := ⟨"act_2022_19_rev", 2022, 19, 180, #[sc_0]⟩
def vr_0 : List CompactRef := [⟨"4", "12", some 11⟩, ⟨"4", "7", some 6⟩, ⟨"4", "10", some 9⟩, ⟨"6", "7", some 6⟩, ⟨"6", "10", some 9⟩, ⟨"8", "7", some 6⟩, ⟨"8", "13", some 12⟩, ⟨"9", "4", some 3⟩, ⟨"10", "21", some 20⟩, ⟨"10", "6", some 5⟩, ⟨"11", "6", some 5⟩, ⟨"11", "13", some 12⟩, ⟨"14", "6", some 5⟩, ⟨"14", "7", some 6⟩, ⟨"16", "7", some 6⟩, ⟨"18", "17", some 16⟩, ⟨"18", "7", some 6⟩, ⟨"20", "14", some 13⟩, ⟨"21", "7", some 6⟩, ⟨"41", "44", some 43⟩, ⟨"41", "42", some 41⟩, ⟨"42", "43", some 42⟩, ⟨"43", "42", some 41⟩, ⟨"48", "55", some 54⟩, ⟨"50", "36", some 35⟩, ⟨"50", "37", some 36⟩, ⟨"50", "39", some 38⟩, ⟨"50", "40", some 39⟩, ⟨"50", "43", some 42⟩, ⟨"50", "44", some 43⟩, ⟨"50", "56", some 55⟩, ⟨"57", "62", some 61⟩, ⟨"59", "54", some 53⟩]
private theorem vr_ok_0 : doc.allRefsValid vr_0 = true := by decide
def validRefs : List CompactRef := vr_0
theorem valid_refs_proved : doc.allRefsValid validRefs = true := vr_ok_0
theorem repealed_refs_proved : ([] : List CompactRef).all doc.refTargetsRepealed = true := by decide
theorem absent_refs_proved : ([] : List CompactRef).all doc.refAbsent = true := by decide
end act_2022_19_rev

end IeLaw.RevisedCorpus.Shard05
