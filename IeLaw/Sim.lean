import IeLaw.Constitution.Theorems

/-!
# IeLaw.Sim

Executable constitutional simulator (`#eval`-runnable) demonstrating concrete traces
and referendum checks in Bunreacht na hÉireann.
-/

namespace IeLaw.Sim

open IeLaw.Constitution

def demoReferendumChecks : List (String × Bool) :=
  [ ("2024 Family Ref (32.3% Yes vs 67.7% No) -> Amendment approved?",
      decide (amendmentApproved ⟨487_564, 1_021_546, 3_438_566⟩))
  , ("2024 Care Ref (26.1% Yes vs 73.9% No) -> Amendment approved?",
      decide (amendmentApproved ⟨393_053, 1_114_620, 3_438_566⟩))
  , ("2015 Marriage Equality (62.1% Yes) -> Amendment approved?",
      decide (amendmentApproved ⟨1_201_607, 734_300, 3_221_681⟩))
  , ("Art. 47.2 Low-turnout majority No (100k Yes / 900k No / 3M reg) -> Bill still approved?",
      decide (ordinaryBillApproved ⟨100_000, 900_000, 3_000_000⟩))
  , ("Art. 12.4.1° Candidate aged 34 -> Eligible under Irish text primacy?",
      decide (eligiblePresidentGa 34))
  , ("Art. 12.4.1° Candidate aged 35 -> Eligible under Irish text primacy?",
      decide (eligiblePresidentGa 35))
  , ("Art. 14.3° Commission with Chief Justice absent -> Can act?",
      decide (CommissionPresence.canAct ⟨false, true, true⟩))
  ]

end IeLaw.Sim
