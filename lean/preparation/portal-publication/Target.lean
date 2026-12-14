import Mathlib

open scoped BigOperators

universe u v

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (E : Type u) [Fintype E] [Preorder E] [Nonempty E],
    let Vertex := {a : E → ℕ //
      ∀ I : Finset E, (∀ ⦃x y : E⦄, x ≤ y → y ∈ I → x ∈ I) →
        ∑ x ∈ I, a x ≤ I.card}
    let IsFace (S : Finset Vertex) : Prop :=
      ∀ a ∈ S, ∀ b ∈ S, a.val ≤ b.val ∨ b.val ≤ a.val
    let CohenMacaulayOver (R : Type v) [CommRing R] : Prop :=
      ∀ F : Finset Vertex, IsFace F →
        let IsLinkFace (S : Finset Vertex) : Prop :=
          Disjoint F S ∧ IsFace (F ∪ S)
        -- A face with n vertices has simplicial degree n - 1.
        let Simplex (n : ℕ) := {S : Finset Vertex // IsLinkFace S ∧ S.card = n}
        let BelowTop (n : ℕ) : Prop :=
          ∃ S : Finset Vertex, IsLinkFace S ∧ n < S.card
        let boundaryCoefficient (n : ℕ) (chain : Simplex (n + 1) →₀ R)
            (face : Simplex n) : R :=
          chain.sum fun simplex coefficient =>
            ∑ vertex ∈ simplex.val,
              if simplex.val.erase vertex = face.val then
                let earlier := simplex.val.filter fun w => w.val ≤ vertex.val ∧ w ≠ vertex
                (-1 : R) ^ earlier.card * coefficient
              else 0
        let IsBoundary (n : ℕ) (chain : Simplex n →₀ R) : Prop :=
          ∃ preimage : Simplex (n + 1) →₀ R,
            ∀ face : Simplex n, boundaryCoefficient n preimage face = chain face
        (BelowTop 0 → ∀ chain : Simplex 0 →₀ R, IsBoundary 0 chain) ∧
        ∀ n : ℕ, BelowTop (n + 1) →
          ∀ chain : Simplex (n + 1) →₀ R,
            (∀ face : Simplex n, boundaryCoefficient n chain face = 0) →
            IsBoundary (n + 1) chain
    -- Lift the integers to the universe of the coefficient fields.
    CohenMacaulayOver (ULift.{v} ℤ) ∧
      ∀ (K : Type v) [Field K], CohenMacaulayOver K
