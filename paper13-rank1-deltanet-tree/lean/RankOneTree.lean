import Init

/-!
# Exact rank-one state logs on finite Gated DeltaNet trees

Each stored node has a strictly earlier parent or the common initial matrix.
Paths and convolution windows run from newest to oldest. The dense model
defines the reference. The log model uses only the initial matrix, scalar
decays, vectors, and inner products until the winning path is committed.

For a chronological path 1,...,L, the coefficient of entry i is the product
of the decays at i+1,...,L. A zero factor erases older contributions but
never erases its own update. Multiplication is exact in a commutative ring.
The storage results count bytes and do not assert floating-point parity.
-/

namespace DeltaTree

/-- An implicit root supplies the initial state. All stored nodes are updates.
    Its children have no stored parent. Equal parents allow arbitrary fan-out. -/
structure Tree (n : Nat) where
  parent : Fin n → Option (Fin n)
  earlier : ∀ i j, parent i = some j → j.val < i.val

variable {n d : Nat}

/-- Newest first. The tail is exactly the path of the stored parent. -/
def ancestors (t : Tree n) (i : Fin n) : List (Fin n) :=
  i :: (match _h : t.parent i with
    | none => []
    | some j => ancestors t j)
termination_by i.val
decreasing_by exact t.earlier i j _h

def prior (t : Tree n) (i : Fin n) : List (Fin n) :=
  match t.parent i with
  | none => []
  | some j => ancestors t j

theorem ancestor_link (t : Tree n) (i : Fin n) :
    ancestors t i = i :: prior t i := by
  rw [ancestors]
  unfold prior
  cases t.parent i <;> rfl

open Lean.Grind
open Lean.Grind.Semiring

abbrev Vec (d : Nat) (R : Type) := Fin d → R
abbrev Mat (d : Nat) (R : Type) := Fin d → Vec d R

structure Step (d : Nat) (R : Type) where
  alpha : R
  beta : R
  k : Vec d R
  v : Vec d R
  q : Vec d R

/-- The persistent payload of one update. No matrix or inverse prefix. -/
structure Entry (d : Nat) (R : Type) where
  alpha : R
  u : Vec d R
  k : Vec d R

section Algebra
variable {R : Type} [CommRing R]

def dotOn (x y : Vec d R) : List (Fin d) → R
  | [] => 0
  | j :: js => x j * y j + dotOn x y js

def dot (x y : Vec d R) : R := dotOn x y (List.finRange d)
def mv (s : Mat d R) (z : Vec d R) : Vec d R := fun i => dot (s i) z

theorem dot_affine (a b : R) (x y z : Vec d R) :
    dot (fun j => a * x j + b * y j) z = a * dot x z + b * dot y z := by
  unfold dot
  generalize List.finRange d = js
  induction js with
  | nil => simp only [dotOn, mul_zero, add_zero]
  | cons j js ih =>
    simp only [dotOn, ih, right_distrib, mul_assoc, left_distrib]
    rw [add_assoc, ← add_assoc (b * (y j * z j)) (a * dotOn x z js),
        add_comm (b * (y j * z j)) (a * dotOn x z js), add_assoc, ← add_assoc]

def updateVector (x : Step d R) (sk : Vec d R) : Vec d R :=
  fun i => x.beta * (x.v i - x.alpha * sk i)

def updateMatrix (s : Mat d R) (e : Entry d R) : Mat d R :=
  fun i j => e.alpha * s i j + e.u i * e.k j

/-- Reference implementation. Each node consumes its parent's dense state. -/
def dense (root : Mat d R) : List (Step d R) → Mat d R
  | [] => root
  | x :: xs =>
    let s := dense root xs
    updateMatrix s ⟨x.alpha, updateVector x (mv s x.k), x.k⟩

/-- In reverse path order, g is the product of all chronologically later
    decays. Add the current term with g, then include its decay for older terms. -/
def weighted (f : Entry d R → R) (g : R) : List (Entry d R) → R
  | [] => 0
  | e :: es => weighted f (g * e.alpha) es + g * f e

theorem weighted_scale (f : Entry d R → R) (a b : R) (es : List (Entry d R)) :
    weighted f (a * b) es = a * weighted f b es := by
  induction es generalizing b with
  | nil => simp only [weighted, mul_zero]
  | cons e es ih =>
    simp only [weighted, mul_assoc, ih, left_distrib]

def expansion (base : R) (f : Entry d R → R) (es : List (Entry d R)) : R :=
  (es.map Entry.alpha).prod * base + weighted f 1 es

theorem expansion_cons (base : R) (f : Entry d R → R) (e : Entry d R)
    (es : List (Entry d R)) :
    expansion base f (e :: es) = e.alpha * expansion base f es + f e := by
  have h := weighted_scale f e.alpha 1 es
  rw [mul_one] at h
  unfold expansion
  rw [List.map_cons, List.prod_cons, weighted, one_mul, one_mul, h,
      mul_assoc, ← add_assoc, left_distrib]

def assemble (root : Mat d R) (es : List (Entry d R)) : Mat d R :=
  fun i j => expansion (root i j) (fun e => e.u i * e.k j) es

/-- Only the initial matrix-vector product and the ancestor key dots occur. -/
def gram (root : Mat d R) (es : List (Entry d R)) (z : Vec d R) : Vec d R :=
  fun i => expansion (dot (root i) z) (fun e => e.u i * dot e.k z) es

theorem assemble_cons (root : Mat d R) (e : Entry d R) (es : List (Entry d R)) :
    assemble root (e :: es) = updateMatrix (assemble root es) e := by
  funext i j
  exact expansion_cons (root i j) (fun a => a.u i * a.k j) e es

theorem gram_action (root : Mat d R) (es : List (Entry d R)) (z : Vec d R) :
    gram root es z = mv (assemble root es) z := by
  induction es with
  | nil =>
    have h : assemble root [] = root := by
      funext i j
      simp only [assemble, expansion, List.map_nil, List.prod_nil, one_mul, weighted, add_zero]
    rw [h]
    funext i
    simp only [gram, mv, expansion, List.map_nil, List.prod_nil, one_mul, weighted, add_zero]
  | cons e es ih =>
    rw [assemble_cons]
    funext i
    change expansion _ _ (e :: es) =
      dot (fun j => e.alpha * assemble root es i j + e.u i * e.k j) z
    rw [expansion_cons, dot_affine]
    exact congrArg (fun r => e.alpha * r + e.u i * dot e.k z) (congrFun ih i)

def encode (root : Mat d R) (x : Step d R) (es : List (Entry d R)) : Entry d R :=
  ⟨x.alpha, updateVector x (gram root es x.k), x.k⟩

/-- A reference list of payloads on a single path. Each cons adds one record. -/
def build (root : Mat d R) : List (Step d R) → List (Entry d R)
  | [] => []
  | x :: xs =>
    let es := build root xs
    encode root x es :: es

/-- Entrywise, assemble is the full decay product times the root plus the
    outer products, each multiplied only by its strictly later decays. -/
theorem state_rank1_decomposition (root : Mat d R) (p : List (Step d R)) :
    dense root p = assemble root (build root p) := by
  induction p with
  | nil =>
    funext i j
    simp only [dense, build, assemble, expansion, List.map_nil, List.prod_nil,
      one_mul, weighted, add_zero]
  | cons x xs ih =>
    simp only [dense, build, assemble_cons, encode, gram_action, ih]

/-- A table indexed by node, independent of the leaf that will win. -/
def record (t : Tree n) (root : Mat d R) (xs : Fin n → Step d R) (i : Fin n) : Entry d R :=
  encode root (xs i) (build root ((prior t i).map xs))

/-- All occurrences of a shared ancestor use exactly the same table entry. -/
theorem shared_ancestor_log (t : Tree n) (root : Mat d R) (xs : Fin n → Step d R)
    (i : Fin n) :
    (ancestors t i).map (record t root xs) = build root ((ancestors t i).map xs) := by
  induction i using ancestors.induct t with
  | case1 i ih =>
    rw [ancestor_link, List.map_cons, List.map_cons, build]
    apply congrArg (List.cons (record t root xs i))
    unfold prior
    cases h : t.parent i with
    | none => rfl
    | some j => exact ih j h

/-- The recurrence can read earlier rows of the table in topological order.
    Neither encoding nor scoring requires the parent's dense matrix. -/
theorem output_equivalence_and_u_recursion (t : Tree n) (root : Mat d R)
    (xs : Fin n → Step d R) (i : Fin n) :
    let e := record t root xs i
    let es := (prior t i).map (record t root xs)
    let x := xs i
    e.u = updateVector x (gram root es x.k) ∧
    e.u = updateVector x (mv (dense root ((prior t i).map xs)) x.k) ∧
    gram root (e :: es) x.q = mv (dense root ((ancestors t i).map xs)) x.q := by
  have h := shared_ancestor_log t root xs i
  rw [ancestor_link, List.map_cons, List.map_cons, build] at h
  have hp := (List.cons.inj h).2
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · rw [hp]; rfl
  · unfold record encode
    rw [state_rank1_decomposition, gram_action]
  · rw [gram_action, state_rank1_decomposition, ← shared_ancestor_log,
        ancestor_link, List.map_cons]

/-- After a reset, every later state and every later query are independent
    of the root and all steps before the reset. No inverses are required. -/
theorem zero_alpha_reset_division_free (s r : Mat d R) (x : Step d R) (hx : x.alpha = 0)
    (newer older other : List (Step d R)) (z : Vec d R) :
    assemble s (build s (newer ++ x :: older)) =
      assemble r (build r (newer ++ x :: other)) ∧
    gram s (build s (newer ++ x :: older)) z =
      gram r (build r (newer ++ x :: other)) z := by
  have h : dense s (newer ++ x :: older) = dense r (newer ++ x :: other) := by
    induction newer with
    | nil =>
      funext i j
      simp only [List.nil_append, dense, updateMatrix, updateVector, hx, zero_mul]
    | cons a as ih => simp only [List.cons_append, dense, ih]
  rw [gram_action, gram_action, ← state_rank1_decomposition, ← state_rank1_decomposition, h]
  exact ⟨rfl, rfl⟩

/-- A logical write trace, one output cell per row/column pair. -/
def writes (s : Mat d R) : List (Fin d × Fin d × R) :=
  (List.finRange d).flatMap fun i =>
    (List.finRange d).map fun j => (i, j, s i j)

/-- An arbitrary table is sufficient if correct on the selected branch.
    The trace costs exactly one dense matrix regardless of discarded nodes. -/
theorem winning_branch_commit_equivalence (t : Tree n) (root : Mat d R)
    (w : Fin n) (xs : Fin n → Step d R) (table : Fin n → Entry d R)
    (agree : ∀ i ∈ ancestors t w, table i = record t root xs i) :
    let result := assemble root ((ancestors t w).map table)
    result = dense root ((ancestors t w).map xs) ∧ (writes result).length = d ^ 2 := by
  dsimp only
  constructor
  · rw [List.map_congr_left agree, shared_ancestor_log, state_rank1_decomposition]
  · simp only [writes, List.length_flatMap, List.length_map, List.length_finRange,
      List.map_const', List.sum_replicate_nat, Nat.pow_two]

end Algebra

section Convolution
variable {A : Type}

/-- Reference: clone the parent's bounded history, prepend the new token,
    and truncate. The prefix history is newest first and may include padding. -/
def cloneWindow (t : Tree n) (token : Fin n → A) (seed : List A) (w : Nat)
    (i : Fin n) : List A :=
  (token i :: (match _h : t.parent i with
    | none => seed
    | some j => cloneWindow t token seed w j)).take w
termination_by i.val
decreasing_by exact t.earlier i j _h

/-- Read at most w tokens, walking up the tree without a per-node history. -/
def walk (t : Tree n) (token : Fin n → A) (seed : List A) :
    Nat → Option (Fin n) → List A
  | 0, _ => []
  | w + 1, none => seed.take (w + 1)
  | w + 1, some i => token i :: walk t token seed w (t.parent i)

theorem walk_truncate (t : Tree n) (token : Fin n → A) (seed : List A)
    (w : Nat) (i : Option (Fin n)) :
    (walk t token seed (w + 1) i).take w = walk t token seed w i := by
  induction w generalizing i with
  | zero => simp only [List.take_zero, walk]
  | succ w ih =>
    cases i with
    | none => simp only [walk, List.take_take, Nat.min_eq_left (Nat.le_succ _)]
    | some j => rw [walk, List.take_succ_cons, ih, walk]

/-- Width four reads the current input and at most three predecessors.
    Equal windows imply equal outputs for every deterministic convolution. -/
theorem short_conv_ancestor_pointer_equivalence (t : Tree n) (token : Fin n → A)
    (seed : List A) (w : Nat) (i : Fin n) :
    walk t token seed w (some i) = cloneWindow t token seed w i := by
  induction i using ancestors.induct t with
  | case1 i ih =>
    rw [cloneWindow]
    cases w with
    | zero => simp only [List.take_zero, walk]
    | succ w =>
      rw [walk, List.take_succ_cons]
      cases h : t.parent i with
      | none => cases w <;> rfl
      | some j =>
        exact congrArg (List.cons (token i))
          ((walk_truncate t token seed w (some j)).symm.trans
            (congrArg (List.take w) (ih j h)))

/-- One 32-bit word per parent when the number of stored nodes fits.
    Reserve zero for the implicit root and use one-based indices otherwise. -/
def parentCode : Option (Fin n) → Nat
  | none => 0
  | some i => i.val + 1

theorem parent_word_bound (fits : n < 2 ^ 32) (p q : Option (Fin n)) :
    parentCode p < 2 ^ 32 ∧ (parentCode p = parentCode q ↔ p = q) := by
  constructor
  · cases p with
    | none => exact Nat.lt_of_le_of_lt (Nat.zero_le n) fits
    | some i => exact Nat.lt_of_le_of_lt i.isLt fits
  · constructor
    · cases p <;> cases q <;> simp only [parentCode, Nat.succ.injEq,
        Nat.zero_ne_add_one, Nat.add_one_ne_zero, Option.some.injEq,
        reduceCtorEq, Fin.val_inj, imp_self]
    · exact congrArg parentCode

end Convolution

/- Payload bytes only. The mixed format stores two half-width vectors.
   It does not preserve exact arithmetic in general. The u-only format
   assumes that keys and decays are independently available. -/
def cloneBytes (d : Nat) := 4 * d ^ 2
def logBytes (d : Nat) := 8 * d + 4
def mixedBytes (d : Nat) := 4 * d + 4
def uBytes (d : Nat) := 4 * d
def MiB : Nat := 1048576
def payload (perHead nodes : Nat) := nodes * (30 * 32 * perHead)

/-- Exact ratio identities by cross multiplication, meaningful also at d = 0.
    For d > 0 the respective ratios are d, d²/(2d+1), and d²/(d+1). -/
theorem exact_memory_reduction_bounds (d : Nat) :
    cloneBytes d = d * uBytes d ∧
    cloneBytes d * (2 * d + 1) = d ^ 2 * logBytes d ∧
    cloneBytes d * (d + 1) = d ^ 2 * mixedBytes d := by
  unfold cloneBytes uBytes logBytes mixedBytes
  refine ⟨?_, ?_, ?_⟩
  · rw [Nat.pow_two, Nat.mul_left_comm 4 d d]
  · rw [Nat.mul_comm 4 (d ^ 2), Nat.mul_assoc (d ^ 2) 4,
        Nat.mul_add 4, Nat.mul_one, ← Nat.mul_assoc 4 2]
  · rw [Nat.mul_comm 4 (d ^ 2), Nat.mul_assoc (d ^ 2) 4,
        Nat.mul_add 4, Nat.mul_one]

theorem head128_exact :
    cloneBytes 128 = 65536 ∧ logBytes 128 = 1028 ∧
    uBytes 128 = 512 ∧ mixedBytes 128 = 516 ∧
    4 * cloneBytes 128 > 255 * logBytes 128 ∧
    cloneBytes 128 = 128 * uBytes 128 ∧
    cloneBytes 128 > 127 * mixedBytes 128 ∧
    payload (cloneBytes 128) 1 = 60 * MiB := by decide +kernel

/-- The largest node counts whose payloads alone fit in 24 GiB. -/
theorem capacity_24GiB (nodes : Nat) :
    (payload (cloneBytes 128) nodes ≤ 24576 * MiB ↔ nodes ≤ 409) ∧
    (payload (logBytes 128) nodes ≤ 24576 * MiB ↔ nodes ≤ 26112) ∧
    (payload (mixedBytes 128) nodes ≤ 24576 * MiB ↔ nodes ≤ 52022) := by
  unfold payload
  refine ⟨?_, ?_, ?_⟩ <;> (rw [← Nat.le_div_iff_mul_le (by decide)]; rfl)

theorem payload_512 :
    payload (cloneBytes 128) 512 = 30720 * MiB ∧
    payload (cloneBytes 128) 512 > 24576 * MiB ∧
    8 * payload (logBytes 128) 512 = 3855 * MiB ∧
    payload (logBytes 128) 512 < 483 * MiB ∧
    8 * payload (mixedBytes 128) 512 = 1935 * MiB ∧
    payload (mixedBytes 128) 512 < 242 * MiB := by decide +kernel

namespace Examples

def origin : Mat 1 Int := fun _ _ => 0

def pulse (a b v : Int) : Step 1 Int :=
  ⟨a, b, fun _ => 1, fun _ => v, fun _ => 1⟩

/-- With root zero, omitting all ancestor key products predicts 5 instead of 3. -/
theorem reject_missing_gram :
    let x := pulse 1 1 5
    let es := build origin [pulse 1 1 2]
    let bad := updateVector x (mv origin x.k)
    (encode origin x es).u 0 = 3 ∧ bad 0 = 5 ∧
      (encode origin x es).u 0 ≠ bad 0 := by decide +kernel

/-- A pure decay step still rescales the older rank-one contribution. -/
theorem reject_missing_decay :
    let a := pulse 1 1 2
    let b := pulse 3 0 0
    let older := encode origin a []
    let newer := encode origin b [older]
    let bad := older.u 0 * older.k 0 + newer.u 0 * newer.k 0
    assemble origin [newer, older] 0 0 = 6 ∧ bad = 2 ∧
      assemble origin [newer, older] 0 0 ≠ bad := by decide +kernel

/-- Integer division returns zero on a zero divisor. The correct multiplier
    for the reset's own contribution is 3. -/
theorem reject_prefix_division :
    let reset : Entry 1 Int := ⟨0, fun _ => 2, fun _ => 1⟩
    let later : Entry 1 Int := ⟨3, fun _ => 0, fun _ => 1⟩
    let ratio := (later.alpha * reset.alpha) / reset.alpha
    let s : Mat 1 Int := fun _ _ => 7
    ratio = 0 ∧ assemble s [later, reset] 0 0 = 6 ∧
      assemble s [later, reset] 0 0 ≠ ratio * reset.u 0 * reset.k 0 := by decide +kernel

/-- No convention for dividing zero by zero can work. The two prefix
    products lose all information about the multiplier after a reset. -/
theorem reject_any_prefix_recovery {R : Type} [CommRing R] (a b : R)
    (different : a ≠ b) (recover : R → R → R) :
    ¬ (recover (a * 0) 0 = a ∧ recover (b * 0) 0 = b) := by
  rw [mul_zero, mul_zero]
  intro both
  exact different (both.1.symm.trans both.2)

def fork : Tree 3 :=
  ⟨fun i => if i.val = 0 then none else some 0, by decide +kernel⟩

def chain : Tree 3 :=
  ⟨fun i => if i.val = 0 then none else if i.val = 1 then some 0 else some 1,
    by decide +kernel⟩

def branchInput (i : Fin 3) : Step 1 Int :=
  if i.val = 0 then pulse 1 1 2 else if i.val = 1 then pulse 1 1 9 else pulse 1 0 0

/-- The preceding slot is a sibling. Reading it corrupts both state and taps. -/
theorem reject_wrong_parent :
    let score := fun (t : Tree 3) =>
      gram origin ((ancestors t 2).map (record t origin branchInput)) (branchInput 2).q 0
    score fork = 2 ∧ score chain = 9 ∧ score fork ≠ score chain ∧
      walk fork Fin.val [7, 8, 9] 4 (some 2) ≠
      walk chain Fin.val [7, 8, 9] 4 (some 2) := by decide +kernel

end Examples

#print axioms ancestor_link
#print axioms dot_affine
#print axioms weighted_scale
#print axioms expansion_cons
#print axioms assemble_cons
#print axioms gram_action
#print axioms state_rank1_decomposition
#print axioms shared_ancestor_log
#print axioms output_equivalence_and_u_recursion
#print axioms zero_alpha_reset_division_free
#print axioms winning_branch_commit_equivalence
#print axioms walk_truncate
#print axioms short_conv_ancestor_pointer_equivalence
#print axioms parent_word_bound
#print axioms exact_memory_reduction_bounds
#print axioms head128_exact
#print axioms capacity_24GiB
#print axioms payload_512
#print axioms Examples.reject_missing_gram
#print axioms Examples.reject_missing_decay
#print axioms Examples.reject_prefix_division
#print axioms Examples.reject_any_prefix_recovery
#print axioms Examples.reject_wrong_parent

end DeltaTree
