import Mathlib

/-- Geodesic cost after removing the common entropy factor and endpoint offset. -/
noncomputable def BTZErasure.intervalCost (μ length : ℝ) : ℝ :=
  Real.log (Real.sinh (μ * length))

/-- The nonrotating one-gap threshold with inverse length parameter μ. -/
noncomputable def BTZErasure.oneGapThreshold (C μ : ℝ) : ℝ :=
  Real.log (2 / (1 + Real.exp (-(2 * μ * C)))) / (2 * μ)

/-- Each pair lists an interval and the complementary interval that follows it. -/
noncomputable def BTZErasure.endpoints : ℝ → List (ℝ × ℝ) → List ℝ
  | _, [] => []
  | start, (interval, following) :: rest =>
      start :: (start + interval) ::
        BTZErasure.endpoints (start + interval + following) rest

/-- Costs of noncrossing matchings of the ordered endpoints of a cut circle. -/
inductive BTZErasure.MatchingCost (μ : ℝ) : List ℝ → ℝ → Prop where
  | empty : BTZErasure.MatchingCost μ [] 0
  | pair {x y insideCost outsideCost : ℝ} {inside outside : List ℝ} :
      BTZErasure.MatchingCost μ inside insideCost →
      BTZErasure.MatchingCost μ outside outsideCost →
      BTZErasure.MatchingCost μ (x :: (inside ++ (y :: outside)))
        (BTZErasure.intervalCost μ (y - x) + insideCost + outsideCost)

/-- Horizon-excluding cost over all cuts in complementary intervals. -/
noncomputable def BTZErasure.annularCost (μ : ℝ) (profile : List (ℝ × ℝ)) : ℝ :=
  sInf { cost : ℝ |
    ∃ left right : List (ℝ × ℝ),
      profile = left ++ right ∧ right ≠ [] ∧
      BTZErasure.MatchingCost μ (BTZErasure.endpoints 0 (right ++ left)) cost }

/-- Starting in each retained interval places the next erased interval after it. -/
def BTZErasure.complement (profile : List (ℝ × ℝ)) : List (ℝ × ℝ) :=
  match profile with
  | [] => []
  | first :: rest =>
      List.zip (profile.map Prod.snd) ((rest ++ [first]).map Prod.fst)

/-- The unrestricted continuum erasure supremum of Equation One Hundred Seventy-Five. -/
noncomputable def BTZErasure.unrestrictedErasure (C μ : ℝ) (m : ℕ) : ℝ :=
  sSup { erased : ℝ |
    ∃ profile : List (ℝ × ℝ),
      1 ≤ profile.length ∧ profile.length ≤ m ∧
      (∀ lengths ∈ profile, 0 < lengths.1 ∧ 0 < lengths.2) ∧
      (profile.map (fun lengths => lengths.1 + lengths.2)).sum = C ∧
      μ * C ≤ BTZErasure.annularCost μ (BTZErasure.complement profile) -
        BTZErasure.annularCost μ profile ∧
      erased = (profile.map Prod.fst).sum }

/-- A sequence of disk-rule splits with a prescribed leaf count and retained length. -/
inductive BTZErasure.RecursiveRetained (μ : ℝ) : ℕ → ℝ → ℝ → Prop where
  | leaf {length : ℝ} :
      0 < length → BTZErasure.RecursiveRetained μ 1 length length
  | split {k n : ℕ} {u x v leftTotal rightTotal : ℝ} :
      0 < u → 0 < x → 0 < v →
      BTZErasure.intervalCost μ (u + x + v) + BTZErasure.intervalCost μ x ≤
        BTZErasure.intervalCost μ u + BTZErasure.intervalCost μ v →
      BTZErasure.RecursiveRetained μ k u leftTotal →
      BTZErasure.RecursiveRetained μ n v rightTotal →
      BTZErasure.RecursiveRetained μ (k + n) (u + x + v) (leftTotal + rightTotal)

/-- The infimum total retained length after disk-rule splits into m leaves. -/
noncomputable def BTZErasure.recursiveRetainedPrice (μ : ℝ) (m : ℕ) (length : ℝ) : ℝ :=
  sInf { retained : ℝ | BTZErasure.RecursiveRetained μ m length retained }

/-- Chakraborty, Kibe, Mukhopadhyay and Pinochet, Conjecture Four dot Eight. -/
def wishpool_target_prop : Prop :=
  ∀ (C μ : ℝ) (m : ℕ), 0 < C → 0 < μ → 1 ≤ m →
    BTZErasure.unrestrictedErasure C μ m =
      C - BTZErasure.recursiveRetainedPrice μ m (C - BTZErasure.oneGapThreshold C μ)
