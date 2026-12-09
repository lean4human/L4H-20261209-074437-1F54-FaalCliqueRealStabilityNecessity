import Mathlib.Combinatorics.SimpleGraph.CycleGraph
import Mathlib.Analysis.Complex.Basic

open scoped BigOperators Classical

/-- The bivariate clique sum, including the term from the empty clique. -/
noncomputable def faalCliqueEvaluation {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (B : Finset V) (x y : ℂ) : ℂ :=
  ∑ K ∈ (Finset.univ : Finset V).powerset.filter (fun (K : Finset V) => G.IsClique (K : Set V)),
    x ^ K.card * y ^ (K ∩ B).card

/-- The evaluation is nonzero somewhere and on the product of the upper half-planes. -/
def faalRealStable (f : ℂ → ℂ → ℂ) : Prop :=
  (∃ x y, f x y ≠ 0) ∧ ∀ x y, 0 < x.im → 0 < y.im → f x y ≠ 0

/-- Vertex connectivity with the usual requirement of more than `r` vertices. -/
def faalRConnected {V : Type} [Fintype V] (G : SimpleGraph V) (r : ℕ) : Prop :=
  r < Fintype.card V ∧ ∀ S : Finset V, S.card < r →
    (G.induce {v | v ∉ S}).Connected

/-- Every cycle of length at least four has an edge between nonconsecutive vertices. -/
def faalChordal {V : Type} (G : SimpleGraph V) : Prop :=
  ∀ v (p : G.Walk v v), p.IsCycle → 4 ≤ p.length →
    ∃ i j : Fin p.length, i.val + 1 < j.val ∧
      ¬ (i.val = 0 ∧ j.val + 1 = p.length) ∧ G.Adj (p.getVert i) (p.getVert j)

/-- Faal, arXiv:2602.24151v1, §7 Open Problem 1, first sentence.
At least one of the two proposed necessities holds universally. -/
def wishpool_target_prop : Prop :=
  (∀ (r : ℕ) (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) (B : Finset V),
    1 ≤ r → G.CliqueFree (r + 3) → faalRealStable (faalCliqueEvaluation G B) →
      faalRConnected G r → faalChordal G) ∨
  (∀ (r : ℕ) (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) (B : Finset V),
    1 ≤ r → G.CliqueFree (r + 3) → faalRealStable (faalCliqueEvaluation G B) →
      faalChordal G → faalRConnected G r)
