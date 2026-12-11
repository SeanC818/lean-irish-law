import IeLaw.Kernel

/-!
# IeLaw.Constitution.Bilingual

Models Article 8 (official languages) and Article 25.5.4° (primacy of the Irish text
in case of conflict in Bunreacht na hÉireann), plus explicit `DivergenceObligation`
records so bilingual discrepancies are surfaced rather than silently erased.
-/

namespace IeLaw.Constitution

structure BilingualArticle where
  id        : String
  enText    : String
  gaText    : String
  enSha256  : String
  gaSha256  : String
  deriving Repr

/-- Article 25.5.4° conflict resolution rule: where Irish and English readings differ,
    the Irish text prevails. -/
def resolveByArt25_5_4 {α : Type} (gaReading _enReading : α) : α :=
  gaReading

structure DivergenceObligation where
  article     : String
  summary     : String
  enExcerpt   : String
  gaExcerpt   : String
  deriving Repr

/-!
## Concrete Divergence Case Study: Article 12.4.1° (Presidential Age)

- English text: *"Every citizen who has reached his thirty-fifth year of age is eligible
  for election to the office of President."* (Literally, one enters one's 35th year upon
  turning **34**.)
- Irish text: *"Is intofa chun oifig an Uachtaráin gach saoránach ag a bhfuil cúig bliana
  tríochad slán."* (Literally, **35 completed years** → `age ≥ 35`.)

Under Article 25.5.4°, the Irish text prevails. Below we prove both readings differ at age 34
and that Article 25.5.4° settles eligibility at `age ≥ 35`.
-/

def art12_4_1_divergence : DivergenceObligation :=
  { article   := "12.4.1°"
    summary   := "English 'reached his thirty-fifth year' admits age 34; Irish 'cúig bliana tríochad slán' requires 35 completed years."
    enExcerpt := "has reached his thirty-fifth year of age"
    gaExcerpt := "ag a bhfuil cúig bliana tríochad slán" }

def eligiblePresidentEnLiteral (completedYears : Nat) : Prop :=
  completedYears ≥ 34

instance : DecidablePred eligiblePresidentEnLiteral := fun n =>
  inferInstanceAs (Decidable (n ≥ 34))

def eligiblePresidentGa (completedYears : Nat) : Prop :=
  completedYears ≥ 35

instance : DecidablePred eligiblePresidentGa := fun n =>
  inferInstanceAs (Decidable (n ≥ 35))

def eligiblePresident (completedYears : Nat) : Prop :=
  resolveByArt25_5_4 (eligiblePresidentGa completedYears) (eligiblePresidentEnLiteral completedYears)

theorem art12_4_1_english_literal_admits_34 : eligiblePresidentEnLiteral 34 := by
  decide

theorem art12_4_1_irish_excludes_34 : ¬ eligiblePresidentGa 34 := by
  decide

theorem art12_4_1_texts_diverge_at_34 :
    eligiblePresidentEnLiteral 34 ∧ ¬ eligiblePresidentGa 34 :=
  ⟨art12_4_1_english_literal_admits_34, art12_4_1_irish_excludes_34⟩

theorem art12_4_1_primacy_requires_35 (age : Nat) :
    eligiblePresident age ↔ age ≥ 35 := by
  rfl

theorem art12_4_1_primacy_excludes_34 : ¬ eligiblePresident 34 := by
  unfold eligiblePresident resolveByArt25_5_4 eligiblePresidentGa
  omega

end IeLaw.Constitution
