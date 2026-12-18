import Mathlib
import Target

open Polynomial

universe u v

def Alvir.MinimalGenerator {D : Type*} [CommRing D] [NormalizationMonoid D]
    (I : Ideal D) :=
  {p : D // p ∈ I ∧ normalize p = p ∧ ∀ q ∈ I, q ∣ p → p ∣ q}

theorem Alvir.minimal_cover {D : Type*} [CommRing D] [IsDomain D]
    [UniqueFactorizationMonoid D] [NormalizationMonoid D] (I : Ideal D) (z : D) :
    z ∈ I ↔ ∃ p : Alvir.MinimalGenerator I, p.val ∣ z := by
  constructor
  · intro h
    let S : Set D := {q | q ∈ I ∧ q ∣ z}
    obtain ⟨q, ⟨hq, hqz⟩, hmin⟩ :=
      (wellFounded_dvdNotUnit (α := D)).has_min S ⟨z, h, dvd_rfl⟩
    refine ⟨⟨normalize q, ?_, normalize_idem _, ?_⟩, normalize_dvd_iff.mpr hqz⟩
    · obtain ⟨c, hc⟩ := (dvd_normalize_iff.mpr (dvd_rfl : q ∣ q))
      exact hc ▸ I.mul_mem_right c hq
    · intro p hp hd
      have hpq := dvd_normalize_iff.mp hd
      apply normalize_dvd_iff.mpr
      by_contra hn
      exact hmin p ⟨hp, hpq.trans hqz⟩ (dvdNotUnit_of_dvd_of_not_dvd hpq hn)
  · rintro ⟨p,c,rfl⟩
    exact I.mul_mem_right c p.property.1

theorem Alvir.minimal_irredundant {D : Type*} [CommRing D] [IsDomain D]
    [NormalizationMonoid D] {I : Ideal D} (p q : Alvir.MinimalGenerator I)
    (h : q.val ∣ p.val) : q = p := by
  apply Subtype.ext
  exact q.property.2.1 ▸ p.property.2.1 ▸
    normalize_eq_normalize h (p.property.2.2 q.val q.property.1 h)

noncomputable def Alvir.dualIdeal : Ideal ℤ[X] := Ideal.span ({C 2, X^2} : Set ℤ[X])

theorem Alvir.two_mem_dualIdeal : (C 2 : ℤ[X]) ∈ Alvir.dualIdeal :=
  Ideal.subset_span (by simp)

theorem Alvir.square_mem_dualIdeal : ((X : ℤ[X])^2) ∈ Alvir.dualIdeal :=
  Ideal.subset_span (by simp)

theorem Alvir.X_not_mem_dualIdeal : (X : ℤ[X]) ∉ Alvir.dualIdeal := by
  intro h
  obtain ⟨a,b,hab⟩ := Ideal.mem_span_pair.mp h
  have h₁ := congrArg (fun p : ℤ[X] => p.coeff 1) hab
  have hb : (b * (X : ℤ[X])^2).coeff 1 = 0 := by
    rw [pow_two, ← mul_assoc]
    simp
  simp [hb] at h₁
  omega

theorem Alvir.unit_of_dvd_X_two {d : ℤ[X]} (hdx : d ∣ X) (hd2 : d ∣ C 2) :
    IsUnit d := by
  rcases Polynomial.irreducible_X.dvd_iff.mp hdx with h | h
  · exact h
  · have hx2 : (X : ℤ[X]) ∣ C 2 := h.dvd.trans hd2
    simp [Polynomial.X_dvd_iff] at hx2

theorem Alvir.disproof : ¬ wishpool_target_prop.{u,v} := by
  intro h
  let P := ULift.{u} ℤ[X]
  let E : P ≃+* ℤ[X] := ULift.ringEquiv
  letI : IsDomain P := E.toMulEquiv.isDomain ℤ[X]
  letI : UniqueFactorizationMonoid P := E.symm.toMulEquiv.uniqueFactorizationMonoid inferInstance
  let I := Ideal.comap E.toRingHom Alvir.dualIdeal
  let Index := ULift.{v} (Alvir.MinimalGenerator Alvir.dualIdeal)
  let n : Index → P := fun p => E.symm p.down.val
  have hcover (z : P) : z ∈ I ↔ ∃ p, n p ∣ z := by
    change E z ∈ Alvir.dualIdeal ↔ _
    rw [Alvir.minimal_cover]
    constructor
    · rintro ⟨p,hp⟩
      exact ⟨ULift.up p, by simpa [n] using map_dvd E.symm hp⟩
    · rintro ⟨p,hp⟩
      exact ⟨p.down, by simpa [n] using map_dvd E hp⟩
  have hirred (p q : Index) (hq : n q ∣ n p) : q = p := by
    apply ULift.ext
    exact Alvir.minimal_irredundant p.down q.down (by simpa [n] using map_dvd E hq)
  let X₀ : P := E.symm X
  have hgcd : (1 : P) ∣ X₀ ∧ (∀ p, (1 : P) ∣ n p) ∧
      (∀ d, d ∣ X₀ → (∀ p, d ∣ n p) → d ∣ (1 : P)) := by
    refine ⟨one_dvd _, fun _ => one_dvd _, ?_⟩
    intro d hdX hdn
    obtain ⟨p,hp⟩ := (Alvir.minimal_cover _ _).mp Alvir.two_mem_dualIdeal
    have hdX' : E d ∣ X := by simpa [X₀] using map_dvd E hdX
    have hdp : E d ∣ p.val := by simpa [n] using map_dvd E (hdn (ULift.up p))
    have hd1 : E d ∣ (1 : ℤ[X]) := (Alvir.unit_of_dvd_X_two hdX' (hdp.trans hp)).dvd
    simpa using map_dvd E.symm hd1
  have hann := h P Index I n hcover hirred X₀ 1 hgcd X₀
  have hin : X₀ * X₀ ∈ I := by
    change E (X₀ * X₀) ∈ Alvir.dualIdeal
    simpa [X₀, pow_two] using Alvir.square_mem_dualIdeal
  have hout := hann.mp hin
  change E (1 * X₀) ∈ Alvir.dualIdeal at hout
  exact Alvir.X_not_mem_dualIdeal (by simpa [X₀] using hout)

theorem wishpool_disproof : ¬ wishpool_target_prop := Alvir.disproof
