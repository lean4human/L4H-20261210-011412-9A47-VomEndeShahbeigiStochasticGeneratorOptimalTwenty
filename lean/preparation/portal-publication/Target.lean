import Mathlib

def StochasticGeneratorSet.V1 : Matrix (Fin 3) (Fin 3) ℝ :=
  !![1, 0, 1; 0, 1, 0; 0, 0, 0]

def StochasticGeneratorSet.V2 : Matrix (Fin 3) (Fin 3) ℝ :=
  !![1, 0, 1; 0, 0, 0; 0, 1, 0]

def StochasticGeneratorSet.V3 : Matrix (Fin 3) (Fin 3) ℝ :=
  !![0, 0, 1; 1, 0, 0; 0, 1, 0]

def StochasticGeneratorSet.swap12 : Matrix (Fin 3) (Fin 3) ℝ :=
  (Equiv.swap (0 : Fin 3) 1).permMatrix ℝ

/-- The generators specified in Eq. (10). -/
noncomputable def StochasticGeneratorSet.gen : Set (Matrix (Fin 3) (Fin 3) ℝ) :=
  {StochasticGeneratorSet.swap12} ∪
    convexHull ℝ {1, StochasticGeneratorSet.V1, StochasticGeneratorSet.V2,
      StochasticGeneratorSet.V3}

/-- Products of exactly the given number of generators. -/
noncomputable def StochasticGeneratorSet.genPow : ℕ → Set (Matrix (Fin 3) (Fin 3) ℝ) :=
  Nat.rec {1} (fun _ s => {A | ∃ g ∈ StochasticGeneratorSet.gen, ∃ w ∈ s, A = g * w})

/-- Every stochastic matrix is covered at twenty factors, and nineteen factors are insufficient. -/
def wishpool_target_prop : Prop :=
  (∀ A ∈ Matrix.colStochastic ℝ (Fin 3), A ∈ StochasticGeneratorSet.genPow 20) ∧
  (∃ A ∈ Matrix.colStochastic ℝ (Fin 3), A ∉ StochasticGeneratorSet.genPow 19)
