import Mathlib.Analysis.SpecialFunctions.Log.Base

/-- The edge indexed by i consists of the r consecutive vertices beginning at i. -/
def PelekisCircularEntropy.circular (n r : ℕ) : Fin n → Finset (Fin n) :=
  fun i =>
    letI : NeZero n := ⟨Nat.ne_of_gt (Nat.zero_lt_of_lt i.isLt)⟩
    (Finset.range r).image (fun j => Fin.ofNat n (i.val + j))

/-- The number of vertices chosen by at least one edge. -/
def PelekisCircularEntropy.chosenCount {n : ℕ} (o : Fin n → Fin n) : ℕ :=
  (Finset.univ.image o).card

/-- The base-two entropy in bits, with the zero-probability terms equal to zero. -/
noncomputable def PelekisCircularEntropy.entropy {n : ℕ} (r : ℕ)
    (E : Fin n → Finset (Fin n)) : ℝ :=
  ∑ k ∈ Finset.range (n + 1),
    let p := (((Finset.univ.filter (fun o => ∀ i, o i ∈ E i)).filter
      (fun o => PelekisCircularEntropy.chosenCount o = k)).card : ℝ) / (r : ℝ) ^ n;
    -p * Real.logb 2 p

/-- Pelekis's unnumbered circular maximality conjecture in §4. -/
def wishpool_target_prop : Prop :=
  ∀ r n : ℕ, 3 ≤ r → r < n →
    ∀ E : Fin n → Finset (Fin n), (∀ i, (E i).card = r) →
      PelekisCircularEntropy.entropy r E ≤
        PelekisCircularEntropy.entropy r (PelekisCircularEntropy.circular n r)
