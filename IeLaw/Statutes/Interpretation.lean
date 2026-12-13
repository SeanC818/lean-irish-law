/-!
# Statutory time and age of majority
-/

namespace IeLaw.Statutes.Interpretation

/-- A day falls within a period expressed to begin on or be reckoned from
    `firstDay` and to end on or be reckoned to `lastDay`. Both days are included
    under Interpretation Act 2005, s. 18(h), where the default in s. 4(1) applies.
    https://www.irishstatutebook.ie/eli/2005/act/23/section/18/enacted/en/html
    https://www.irishstatutebook.ie/eli/2005/act/23/section/4/enacted/en/html -/
def InPeriod (firstDay lastDay day : Nat) : Prop :=
  firstDay ≤ day ∧ day ≤ lastDay

/-- An inclusive period with equal endpoints lasts one day. -/
theorem same_day_period (firstDay day : Nat) :
    InPeriod firstDay firstDay day ↔ day = firstDay := by
  unfold InPeriod
  omega

/-- An inclusive period of `daysAfterFirst + 1` days runs through
    `firstDay + daysAfterFirst`. -/
theorem inclusive_period_length (firstDay daysAfterFirst day : Nat) :
    InPeriod firstDay (firstDay + daysAfterFirst) day ↔
      firstDay ≤ day ∧ day < firstDay + (daysAfterFirst + 1) := by
  unfold InPeriod
  omega

/-- Where Rules of the Superior Courts, Order 122, rule 3 applies, an office
    closure that prevents the act on the original final day allows the act on
    the next day on which the office opens. The supplied calendar identifies
    open days, and `closurePreventsAct` supplies the rule's causation condition.
    https://www.courts.ie/court-rules/full-court-rule?url=Order-122-Superior-Time -/
def TimelyOnNextOpenDay (isOpen : Nat → Prop) (closurePreventsAct : Prop)
    (lastDay actDay : Nat) : Prop :=
  (¬ isOpen lastDay) ∧ closurePreventsAct ∧ lastDay < actDay ∧ isOpen actDay ∧
    ∀ day, lastDay < day → day < actDay → ¬ isOpen day

/-- Only one later day can qualify for the closed-office extension. -/
theorem next_open_day_unique (isOpen : Nat → Prop) (closurePreventsAct : Prop)
    (lastDay day₁ day₂ : Nat)
    (h₁ : TimelyOnNextOpenDay isOpen closurePreventsAct lastDay day₁)
    (h₂ : TimelyOnNextOpenDay isOpen closurePreventsAct lastDay day₂) :
    day₁ = day₂ := by
  obtain ⟨_, _, after₁, open₁, closedBefore₁⟩ := h₁
  obtain ⟨_, _, after₂, open₂, closedBefore₂⟩ := h₂
  rcases Nat.lt_trichotomy day₁ day₂ with h | h | h
  · exact False.elim (closedBefore₂ day₁ after₁ h open₁)
  · exact h
  · exact False.elim (closedBefore₁ day₂ after₂ h open₂)

/-- The Age of Majority Act 1985, ss. 2(1)(b) and 4, provides for full age at
    eighteen or upon an earlier marriage. Age is attained at the start of the
    relevant birth anniversary where s. 4 applies. Pass whether the person has
    ever entered a legally valid marriage as of the relevant date. Domestic Violence
    Act 2018, s. 45, removed the former exemption from the minimum marriage age
    under the Family Law Act 1995 and saved specified existing and pending exemptions.
    https://www.irishstatutebook.ie/eli/1985/act/2/section/2/enacted/en/html
    https://www.irishstatutebook.ie/eli/1985/act/2/section/4/enacted/en/html
    https://www.irishstatutebook.ie/eli/1995/act/26/section/31/enacted/en/html
    https://www.irishstatutebook.ie/eli/2018/act/6/section/45/enacted/en/html -/
def HasAttainedMajority (ageYears : Nat) (hasEnteredValidMarriage : Prop) : Prop :=
  18 ≤ ageYears ∨ hasEnteredValidMarriage

/-- Below eighteen, a valid marriage is the condition for attaining full age
    under this rule. -/
theorem majority_below_eighteen_iff_married (ageYears : Nat) (hasEnteredValidMarriage : Prop)
    (h : ageYears < 18) :
    HasAttainedMajority ageYears hasEnteredValidMarriage ↔ hasEnteredValidMarriage := by
  simp [HasAttainedMajority, Nat.not_le.mpr h]

end IeLaw.Statutes.Interpretation
