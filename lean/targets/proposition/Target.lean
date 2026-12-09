import Mathlib

open scoped BigOperators ComplexOrder

abbrev ChannelDistinguishabilityChoiMatrix (d : ℕ) :=
  Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ

/-- An action given by the entrywise squared moduli of a unitary matrix. -/
def channelDistinguishabilityUnistochastic {d : ℕ}
    (T : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  ∃ U : Matrix (Fin d) (Fin d) ℂ, U ∈ Matrix.unitaryGroup (Fin d) ℂ ∧
    ∀ k l, T k l = ‖U k l‖ ^ 2

/-- The unnormalized Choi matrix of a channel with classical action T. -/
def channelDistinguishabilityHasAction {d : ℕ}
    (T : Matrix (Fin d) (Fin d) ℝ) (J : ChannelDistinguishabilityChoiMatrix d) : Prop :=
  J.PosSemidef ∧
    (∀ l l' : Fin d, (∑ k : Fin d, J (k, l) (k, l')) = (if l = l' then 1 else 0)) ∧
    ∀ k l, J (k, l) (k, l) = (T k l : ℂ)

/-- A common pure input gives pairwise orthogonal output supports for the family. -/
def channelDistinguishabilityAdmits {d : ℕ}
    (T : Matrix (Fin d) (Fin d) ℝ) (n : ℕ) : Prop :=
  ∃ (B : Matrix (Fin d) (Fin d) ℂ) (J : Fin n → ChannelDistinguishabilityChoiMatrix d),
    let L : ChannelDistinguishabilityChoiMatrix d :=
      Matrix.of fun x y => if x.1 = y.1 then B x.2 y.2 else 0
    let output : Fin n → ChannelDistinguishabilityChoiMatrix d :=
      fun s => L * J s * L.conjTranspose
    (∑ r : Fin d, ∑ l : Fin d, ‖B r l‖ ^ 2) = (1 : ℝ) ∧
    (∀ s, channelDistinguishabilityHasAction T (J s)) ∧
    ∀ s t : Fin n, s ≠ t → output s * output t = 0

/-- Every integer in the proposed range occurs as an exact maximum. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d → ∀ n : ℕ, d ≤ n → n ≤ d ^ 2 →
    ∃ T : Matrix (Fin d) (Fin d) ℝ,
      channelDistinguishabilityUnistochastic T ∧
      channelDistinguishabilityAdmits T n ∧
      ¬ channelDistinguishabilityAdmits T (n + 1)
