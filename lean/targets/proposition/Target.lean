import Mathlib

open scoped BigOperators

/-- Manattu and Lakshmanan's cubic AR-graph question in §7. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    (∀ v, G.degree v = 3) →
      ∃ f : Sym2 V → ℕ,
        Set.BijOn f G.edgeSet (Set.Icc 1 G.edgeFinset.card) ∧
          ∀ v, Set.InjOn (fun S : Finset (Sym2 V) => ∑ e ∈ S, f e)
            ↑(G.incidenceFinset v).powerset
