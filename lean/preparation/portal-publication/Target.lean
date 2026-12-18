import Mathlib

universe u v

/-- Rachael Alvir, arXiv:1508.02432v1, Section 4, Conjecture 12.
The union is irredundant and the gcd is the common gcd of the entire family
together with a. Equality of quotient annihilators is expressed on lifts. -/
def wishpool_target_prop : Prop :=
  ∀ (D : Type u) [CommRing D] [IsDomain D] [UniqueFactorizationMonoid D],
    ∀ (Λ : Type v) (I : Ideal D) (n : Λ → D),
      (∀ z : D, z ∈ I ↔ ∃ α : Λ, n α ∣ z) →
      (∀ α β : Λ, n β ∣ n α → β = α) →
      ∀ a g : D,
        (g ∣ a ∧
          (∀ α : Λ, g ∣ n α) ∧
          (∀ d : D, d ∣ a → (∀ α : Λ, d ∣ n α) → d ∣ g)) →
        ∀ t : D, a * t ∈ I ↔ g * t ∈ I
