import Mathlib.Algebra.Group.Pointwise.Set.Basic
import Mathlib.Basic.Finite.Defs

open scoped Pointwise

/-- Each choice after the first avoids the earlier right translates of `A⁻¹ * A`. -/
def Hooshmand214c.Greedy {G : Type*} [Group G] {ι : Type*} [LT ι]
    (A : Set G) (f : ι → G) : Prop :=
  ∀ ⦃i j : ι⦄, i < j → f j ∉ (A⁻¹ * A) * {f i}

def Hooshmand214c.Covers {G : Type*} [Group G] {ι : Type*} (A : Set G) (f : ι → G) : Prop :=
  ∀ x : G, ∃ i : ι, x ∈ (A⁻¹ * A) * {f i}

/-- `some N` is the least covering index, and `none` represents `ℵ₀`. -/
def Hooshmand214c.IsRSFANumber {G : Type*} [Group G] (A : Set G) : Option ℕ → Prop
  | some N =>
      ∃ f : Fin (N + 1) → G, Hooshmand214c.Greedy A f ∧ Hooshmand214c.Covers A f ∧
        ∀ n : Fin (N + 1), n.val < N →
          ∃ x : G, ∀ i ≤ n, x ∉ (A⁻¹ * A) * {f i}
  | none =>
      ∃ f : ℕ → G, Hooshmand214c.Greedy A f ∧
        ∀ n : ℕ, ∃ x : G, ∀ i ≤ n, x ∉ (A⁻¹ * A) * {f i}

/-- Realize each of the two spectra in Hooshmand's Problem 2.14(c). -/
def wishpool_target_prop : Prop :=
  ∀ includeInfinite : Bool, ∃ (G : Type) (_ : Group G) (_ : Infinite G) (A : Set G),
    ∀ N : Option ℕ, Hooshmand214c.IsRSFANumber A N ↔
      match N with
      | some n => 0 < n
      | none => includeInfinite = true
