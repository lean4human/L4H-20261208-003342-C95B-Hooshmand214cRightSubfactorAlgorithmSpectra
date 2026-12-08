-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Arith.Additive.HooshmandProblem214c

private theorem finite_rsfa_number_iff {G : Type*} [Group G] (A : Set G) (n : ℕ) :
    Hooshmand214c.IsRSFANumber A (some n) ↔
      ∃ f : Fin (n + 1) → G, D5.S3.Arith.Additive.HooshmandProblem214b.FiniteRSFA A n f :=
  Iff.rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro includeInfinite
  obtain ⟨G, group, _, infinite, A, _, finiteRuns, infiniteRun, _⟩ :=
    D5.S3.Arith.Additive.HooshmandProblem214c.result includeInfinite
  refine ⟨G, group.toGroup, infinite, A, ?_⟩
  intro N
  cases N with
  | none => exact infiniteRun
  | some n => exact (finite_rsfa_number_iff A n).trans (finiteRuns n)
