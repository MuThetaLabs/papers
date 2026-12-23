import Init

/-!
# Coarse shards for Gated DeltaNet

A matrix acts on its right. Products follow token order.
The transition uses α (I - β k kᵀ), including the decay on the projection.
A shard holds a transition and an innovation for one head of one layer.
All sums are finite. Matrix laws are proved from scalar ring laws below.
-/

namespace CoarseShard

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

structure Shard (d : Nat) (R : Type) where
  M : Mat d R
  B : Mat d R

variable {d : Nat} {R : Type} [CommRing R]

section Matrices

theorem zero_add (x : R) : 0 + x = x := (add_comm 0 x).trans (add_zero x)

def total (js : List (Fin d)) (f : Vec d R) : R :=
  js.foldr (fun j a => f j + a) 0

theorem total_zero (js : List (Fin d)) : total js (fun _ => (0 : R)) = 0 := by
  induction js with
  | nil => rfl
  | cons j js ih => exact (congrArg (fun a : R => 0 + a) ih).trans (zero_add 0)

theorem total_add (js : List (Fin d)) (f g : Vec d R) :
    total js (fun i => f i + g i) = total js f + total js g := by
  induction js with
  | nil => exact (zero_add 0).symm
  | cons j js ih =>
    change (f j + g j) + total js _ = (f j + total js f) + (g j + total js g)
    rw [ih, add_assoc, ← add_assoc (g j), add_comm (g j) (total js f),
        add_assoc (total js f), add_assoc]

theorem total_left (js : List (Fin d)) (c : R) (f : Vec d R) :
    total js (fun i => c * f i) = c * total js f := by
  induction js with
  | nil => exact (mul_zero c).symm
  | cons j js ih =>
    change c * f j + total js _ = c * (f j + total js f)
    rw [ih, left_distrib]

theorem total_right (js : List (Fin d)) (f : Vec d R) (c : R) :
    total js (fun i => f i * c) = total js f * c := by
  induction js with
  | nil => exact (zero_mul c).symm
  | cons j js ih =>
    change f j * c + total js _ = (f j + total js f) * c
    rw [ih, right_distrib]

theorem total_swap (is js : List (Fin d)) (f : Mat d R) :
    total is (fun i => total js (f i)) = total js (fun j => total is (fun i => f i j)) := by
  induction is with
  | nil => exact (total_zero js).symm
  | cons i is ih =>
    change total js (f i) + total is _ =
      total js (fun j => f i j + total is (fun k => f k j))
    rw [ih, total_add]

theorem total_absent (is : List (Fin d)) (i : Fin d) (h : i ∉ is) (f : Vec d R) :
    total is (fun k => if k = i then f k else 0) = 0 := by
  induction is with
  | nil => rfl
  | cons k is ih =>
    have hn : k ≠ i := fun e => h (List.mem_cons.mpr (.inl e.symm))
    change (if k = i then f k else 0) + total is _ = _
    rw [ite_eq_right hn, zero_add]
    exact ih (fun hm => h (List.mem_cons_of_mem k hm))

theorem total_pick (is : List (Fin d)) (nd : is.Nodup) (i : Fin d) (f : Vec d R)
    (h : i ∈ is) : total is (fun k => if k = i then f k else 0) = f i := by
  induction is with
  | nil => exact False.elim (List.not_mem_nil h)
  | cons k is ih =>
    obtain ⟨hn, ht⟩ := List.nodup_cons.mp nd
    change (if k = i then f k else 0) + total is _ = _
    by_cases e : k = i
    · subst k
      rw [ite_eq_left rfl, total_absent is i hn f, add_zero]
    · rw [ite_eq_right e, zero_add]
      exact ih ht ((List.mem_cons.mp h).resolve_left (Ne.symm e))

def eye : Mat d R := fun i j => if i = j then 1 else 0
def zeroM : Mat d R := fun _ _ => 0
def plus (x y : Mat d R) : Mat d R := fun i j => x i j + y i j
def mv (x : Mat d R) (z : Vec d R) : Vec d R :=
  fun i => total (List.finRange d) (fun k => x i k * z k)
def mm (x y : Mat d R) : Mat d R := fun i j => mv x (fun k => y k j) i

theorem eye_left (x : Mat d R) : mm eye x = x := by
  funext i j
  unfold mm mv eye
  have e (k : Fin d) : (if i = k then (1 : R) else 0) * x k j =
      if k = i then x k j else 0 := by
    by_cases h : i = k
    · subst k
      simp only [ite_true, one_mul]
    · simp only [h, Ne.symm h, ite_false, zero_mul]
  simp only [e]
  exact total_pick _ (List.nodup_finRange d) i (fun k => x k j) (List.mem_finRange i)

theorem eye_right (x : Mat d R) : mm x eye = x := by
  funext i j
  unfold mm mv eye
  have e (k : Fin d) : x i k * (if k = j then (1 : R) else 0) =
      if k = j then x i k else 0 := by
    split <;> simp only [mul_one, mul_zero]
  simp only [e]
  exact total_pick _ (List.nodup_finRange d) j (x i) (List.mem_finRange j)

theorem zero_left (x : Mat d R) : mm zeroM x = zeroM := by
  funext i j
  simp only [mm, mv, zeroM, zero_mul, total_zero]

theorem zero_right (x : Mat d R) : mm x zeroM = zeroM := by
  funext i j
  simp only [mm, mv, zeroM, mul_zero, total_zero]

theorem add_left (x : Mat d R) : plus zeroM x = x := by
  funext i j
  exact zero_add _

theorem add_right (x : Mat d R) : plus x zeroM = x := by
  funext i j
  exact add_zero _

theorem mv_plus (x y : Mat d R) (z : Vec d R) :
    mv (plus x y) z = fun i => mv x z i + mv y z i := by
  funext i
  simp only [mv, plus, right_distrib, total_add]

theorem mv_mm (x y : Mat d R) (z : Vec d R) : mv (mm x y) z = mv x (mv y z) := by
  funext i
  unfold mm mv
  simp only [← total_right, ← total_left, mul_assoc]
  exact total_swap _ _ (fun j k => x i k * (y k j * z j))

theorem mm_assoc (x y z : Mat d R) : mm (mm x y) z = mm x (mm y z) := by
  funext i j
  exact congrFun (mv_mm x y (fun k => z k j)) i

theorem mm_distrib (x y z : Mat d R) : mm (plus x y) z = plus (mm x z) (mm y z) := by
  funext i j
  exact congrFun (mv_plus x y (fun k => z k j)) i

end Matrices

section Affine

def unitShard : Shard d R := ⟨eye, zeroM⟩

/-- Apply x first, then y. -/
def compose (x y : Shard d R) : Shard d R :=
  ⟨mm x.M y.M, plus (mm x.B y.M) y.B⟩

def act (s : Mat d R) (a : Shard d R) : Mat d R := plus (mm s a.M) a.B

theorem compose_left_id (x : Shard d R) : compose unitShard x = x := by
  simp only [compose, unitShard, eye_left, zero_left, add_left]

theorem compose_right_id (x : Shard d R) : compose x unitShard = x := by
  simp only [compose, unitShard, eye_right, add_right]

theorem plus_assoc (x y z : Mat d R) : plus (plus x y) z = plus x (plus y z) := by
  funext i j
  exact add_assoc _ _ _

theorem compose_assoc (x y z : Shard d R) :
    compose (compose x y) z = compose x (compose y z) := by
  simp only [compose, mm_assoc, mm_distrib, plus_assoc]

theorem act_compose (s : Mat d R) (x y : Shard d R) :
    act s (compose x y) = act (act s x) y := by
  simp only [act, compose, mm_assoc, mm_distrib, plus_assoc]

/-- Dense reference with the decay inside the prediction error. -/
def step (s : Mat d R) (x : Step d R) : Mat d R := fun i j =>
  x.alpha * s i j + x.beta * (x.v i - x.alpha * mv s x.k i) * x.k j

def token (x : Step d R) : Shard d R :=
  ⟨fun i j => x.alpha * (eye i j - x.beta * x.k i * x.k j),
   fun i j => x.beta * x.v i * x.k j⟩

theorem swap_mul (a b c : R) : a * (b * c) = b * (a * c) := by
  rw [← mul_assoc, CommSemiring.mul_comm a b, mul_assoc]

theorem factor_entry (s a e b x y : R) :
    s * (a * (e - b * x * y)) = a * (s * e) + (-(b * a) * (s * x)) * y := by
  simp only [Ring.sub_eq_add_neg, left_distrib, Ring.mul_neg,
    swap_mul, CommSemiring.mul_comm]

theorem step_affine (s : Mat d R) (x : Step d R) : step s x = act s (token x) := by
  funext i j
  change _ = total (List.finRange d) (fun k =>
    s i k * (x.alpha * (eye k j - x.beta * x.k k * x.k j))) + x.beta * x.v i * x.k j
  simp only [factor_entry, total_add, total_right, total_left]
  change _ = (x.alpha * mm s eye i j + (-(x.beta * x.alpha) * mv s x.k i) * x.k j) +
    x.beta * x.v i * x.k j
  rw [eye_right, add_assoc, add_comm ((-(x.beta * x.alpha) * mv s x.k i) * x.k j)]
  simp only [step, Ring.sub_eq_add_neg, left_distrib, right_distrib,
    Ring.mul_neg, Ring.neg_mul, mul_assoc]

theorem reset_absorbs (a : Shard d R) (b : Mat d R) :
    compose a ⟨zeroM, b⟩ = ⟨zeroM, b⟩ := by
  simp only [compose, zero_right, add_left]

theorem zero_decay (x : Step d R) (h : x.alpha = 0) :
    token x = ⟨zeroM, fun i j => x.beta * x.v i * x.k j⟩ := by
  simp only [token, h, zero_mul]
  rfl

end Affine

section Scan

def serial (s : Mat d R) (xs : List (Step d R)) : Mat d R := xs.foldl step s

def summary : List (Step d R) → Shard d R
  | [] => unitShard
  | x :: xs => compose (token x) (summary xs)

theorem serial_append (s : Mat d R) (xs ys : List (Step d R)) :
    serial s (xs ++ ys) = serial (serial s xs) ys := List.foldl_append

theorem summary_append (xs ys : List (Step d R)) :
    summary (xs ++ ys) = compose (summary xs) (summary ys) := by
  induction xs with
  | nil => exact (compose_left_id _).symm
  | cons x xs ih => rw [List.cons_append, summary, ih, summary, compose_assoc]

theorem serial_exact (s : Mat d R) (xs : List (Step d R)) :
    act s (summary xs) = serial s xs := by
  induction xs generalizing s with
  | nil => simp only [summary, act, unitShard, eye_right, add_right, serial, List.foldl_nil]
  | cons x xs ih =>
    rw [summary, act_compose, ← step_affine, ih]
    rfl

/-- Reduce matrices computed independently from contiguous token lists. -/
def reduce (ops : List (Shard d R)) : Shard d R := ops.foldr compose unitShard

theorem shards_exact (parts : List (List (Step d R))) :
    reduce (parts.map summary) = summary parts.flatten := by
  induction parts with
  | nil => rfl
  | cons xs rest ih =>
    change compose (summary xs) (reduce (rest.map summary)) = _
    rw [ih, List.flatten_cons, summary_append]

def boundary (s : Mat d R) (parts : List (List (Step d R))) (p : Nat) : Mat d R :=
  act s (reduce ((parts.map summary).take p))

/-- The exclusive prefix at every boundary, including both endpoints. -/
theorem boundary_exact (s : Mat d R) (parts : List (List (Step d R))) (p : Nat) :
    boundary s parts p = serial s (parts.take p).flatten := by
  rw [boundary, ← List.map_take, shards_exact, serial_exact]

theorem final_exact (s : Mat d R) (parts : List (List (Step d R))) :
    boundary s parts parts.length = serial s parts.flatten := by
  rw [boundary_exact, List.take_length]

/-- The leaves may have any lengths. The tree may have any parenthesization. -/
inductive Plan (d : Nat) (R : Type) where
  | leaf (xs : List (Step d R))
  | fork (l r : Plan d R)

def pieces : Plan d R → List (List (Step d R))
  | .leaf xs => [xs]
  | .fork l r => pieces l ++ pieces r

def up : Plan d R → Shard d R
  | .leaf xs => summary xs
  | .fork l r => compose (up l) (up r)

/-- Each child can start independently once the incoming state and left summary are available. -/
def down (s : Mat d R) : Plan d R → List (Mat d R)
  | .leaf _ => [s]
  | .fork l r => down s l ++ down (act s (up l)) r

def entries (s : Mat d R) : List (List (Step d R)) → List (Mat d R)
  | [] => []
  | xs :: rest => s :: entries (serial s xs) rest

theorem up_exact (t : Plan d R) : up t = summary (pieces t).flatten := by
  induction t with
  | leaf xs => simp only [up, pieces, List.flatten_cons, List.flatten_nil, List.append_nil]
  | fork l r hl hr => rw [up, pieces, hl, hr, List.flatten_append, summary_append]

theorem entries_append (s : Mat d R) (a b : List (List (Step d R))) :
    entries s (a ++ b) = entries s a ++ entries (serial s a.flatten) b := by
  induction a generalizing s with
  | nil => rfl
  | cons xs rest ih =>
    rw [List.cons_append, entries, entries, List.cons_append, List.flatten_cons, serial_append, ih]

theorem down_exact (s : Mat d R) (t : Plan d R) : down s t = entries s (pieces t) := by
  induction t generalizing s with
  | leaf xs => rfl
  | fork l r hl hr => rw [down, pieces, entries_append, hl, hr, up_exact, serial_exact]

/-- A reset erases the prefix but its innovation still drives the suffix. -/
theorem hard_reset (s : Mat d R) (before after : List (Step d R)) (x : Step d R)
    (h : x.alpha = 0) :
    serial s (before ++ x :: after) = serial (token x).B after := by
  rw [← serial_exact, summary_append, summary, ← compose_assoc, zero_decay x h,
      reset_absorbs, act_compose, serial_exact]
  simp only [act, zero_right, add_left]

/-- Editing any suffix preserves the entire cached prefix and every earlier entry state. -/
theorem edited_suffix (s : Mat d R) (kept old fresh : List (List (Step d R)))
    (k : Nat) (h : k ≤ kept.length) :
    (((kept ++ old).map summary).take k = ((kept ++ fresh).map summary).take k) ∧
    boundary s (kept ++ old) k = boundary s (kept ++ fresh) k := by
  have e : ((kept ++ old).map summary).take k = ((kept ++ fresh).map summary).take k := by
    rw [← List.map_take, ← List.map_take, List.take_append_of_le_length h,
        List.take_append_of_le_length h]
  exact ⟨e, congrArg (fun a => act s (reduce a)) e⟩

theorem resume_from_cache (s : Mat d R) (kept old fresh : List (List (Step d R))) :
    act (boundary s (kept ++ old) kept.length) (reduce (fresh.map summary)) =
      serial s (kept ++ fresh).flatten := by
  rw [boundary_exact, List.take_left, shards_exact, serial_exact, List.flatten_append, serial_append]

/-- Given a valid boundary array, resume by reading exactly one indexed entry.
    No earlier token or operator appears in the recomputation expression. -/
theorem indexed_resume (s : Mat d R) (kept old fresh : List (List (Step d R)))
    (cache : Array (Mat d R)) (atCut : kept.length < cache.size)
    (valid : ∀ i (hi : i < cache.size), cache[i] = boundary s (kept ++ old) i) :
    act cache[kept.length] (reduce (fresh.map summary)) =
      serial s (kept ++ fresh).flatten := by
  rw [valid kept.length atCut]
  exact resume_from_cache s kept old fresh

end Scan

section Outputs

/-- First pass. Cache the zero-state output and the transported query at this token. -/
def prepare (a : Shard d R) (q : Vec d R) : Vec d R × Vec d R :=
  (mv a.B q, mv a.M q)

def correct (s : Mat d R) (p : Vec d R × Vec d R) : Vec d R :=
  fun i => p.1 i + mv s p.2 i

theorem output_decomposition (s : Mat d R) (a : Shard d R) (q : Vec d R) :
    mv (act s a) q = fun i => mv (act zeroM a) q i + mv s (mv a.M q) i := by
  funext i
  simp only [act, zero_left, add_left, mv_plus, mv_mm]
  exact add_comm _ _

/-- A cache entry is independent of the actual incoming state. -/
theorem correction_exact (s : Mat d R) (a : Shard d R) (q : Vec d R) :
    correct s (prepare a q) = mv (act s a) q := by
  rw [output_decomposition]
  simp only [act, zero_left, add_left]
  rfl

def localPass (a : Shard d R) : List (Step d R) → List (Vec d R × Vec d R)
  | [] => []
  | x :: xs =>
    let next := compose a (token x)
    prepare next x.q :: localPass next xs

def outputs (s : Mat d R) : List (Step d R) → List (Vec d R)
  | [] => []
  | x :: xs => mv (step s x) x.q :: outputs (step s x) xs

theorem output_list_exact (s : Mat d R) (a : Shard d R) (xs : List (Step d R)) :
    (localPass a xs).map (correct s) = outputs (act s a) xs := by
  induction xs generalizing a with
  | nil => rfl
  | cons x xs ih =>
    simp only [localPass, List.map_cons, correction_exact, ih, act_compose, step_affine, outputs]

/-- The two passes reproduce every output, even when the first shard enters with nonzero state. -/
theorem two_pass_exact (s : Mat d R) (parts : List (List (Step d R))) (p : Nat)
    (xs : List (Step d R)) :
    (localPass unitShard xs).map (correct (boundary s parts p)) =
      outputs (serial s (parts.take p).flatten) xs := by
  rw [output_list_exact, boundary_exact]
  simp only [act, unitShard, eye_right, add_right]

theorem outputs_append (s : Mat d R) (xs ys : List (Step d R)) :
    outputs s (xs ++ ys) = outputs s xs ++ outputs (serial s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih =>
    rw [List.cons_append, outputs, outputs, List.cons_append, ih]
    rfl

/-- Pair independently prepared caches with all exclusive entry states in order. -/
def finish (states : List (Mat d R)) (parts : List (List (Step d R))) : List (Vec d R) :=
  (List.zipWith (fun s cache => cache.map (correct s))
    states (parts.map (localPass unitShard))).flatten

theorem finish_entries (s : Mat d R) (parts : List (List (Step d R))) :
    finish (entries s parts) parts = outputs s parts.flatten := by
  induction parts generalizing s with
  | nil => rfl
  | cons xs rest ih =>
    change (localPass unitShard xs).map (correct s) ++
      finish (entries (serial s xs) rest) rest = _
    rw [ih, List.flatten_cons, outputs_append, output_list_exact]
    simp only [act, unitShard, eye_right, add_right]

/-- Any ordered binary scan gives the dense final state and the complete output list. -/
theorem parallel_prefill (s : Mat d R) (t : Plan d R) :
    act s (up t) = serial s (pieces t).flatten ∧
    finish (down s t) (pieces t) = outputs s (pieces t).flatten := by
  rw [up_exact, serial_exact, down_exact, finish_entries]
  exact ⟨rfl, rfl⟩

end Outputs

section Storage

/-- Two FP16 matrices per head. The count excludes outputs, queries and working space. -/
def payload (heads dim : Nat) : Nat := 2 * heads * dim^2 * 2
def storage (parts layers : Nat) : Nat := parts * layers * payload 32 128
def MiB : Nat := 2^20
def GiB : Nat := 2^30
def chunks : Nat := 262144 / 64

theorem one_summary (h n : Nat) : payload h n = h * n^2 * 4 := by
  unfold payload
  rw [Nat.mul_assoc 2 h, Nat.mul_comm 2 (h * n^2), Nat.mul_assoc]

theorem transfer_bytes :
    payload 1 128 = 65536 ∧ payload 32 128 = 2 * MiB ∧
    storage 1 30 = 60 * MiB ∧ storage 1 30 = 30 * 32 * 128^2 * 4 := by
  decide +kernel

theorem coarse_storage :
    storage 2 1 = 4 * MiB ∧ storage 4 1 = 8 * MiB ∧ storage 8 1 = 16 * MiB ∧
    storage 2 30 = 120 * MiB ∧ storage 4 30 = 240 * MiB ∧ storage 8 30 = 480 * MiB := by
  decide +kernel

theorem dense_storage :
    chunks = 4096 ∧ chunks * 64 = 262144 ∧
    storage chunks 1 = 8 * GiB ∧ storage chunks 30 = 240 * GiB := by
  decide +kernel

theorem exact_reductions :
    storage chunks 30 = 512 * storage 8 30 ∧
    storage chunks 30 = 1024 * storage 4 30 ∧
    storage chunks 30 = 2048 * storage 2 30 := by
  decide +kernel

/-- Cross-multiplied seconds for one payload, with no latency or packet overhead. -/
theorem transfer_time :
    storage 1 30 * 1000000000 = 2621440 * (24 * 10^9) ∧
    storage 1 30 * 4096 = 10 * (24 * GiB) := by
  decide +kernel

end Storage

section Counterexamples

/-- A one-dimensional affine operator, using the same matrix implementation. -/
def scalar (m b : Int) : Shard 1 Int := ⟨fun _ _ => m, fun _ _ => b⟩

def intercept (a : Shard 1 Int) : Int := a.B 0 0

theorem order_matters :
    intercept (compose (scalar 1 3) (scalar 2 5)) ≠
    intercept (compose (scalar 2 5) (scalar 1 3)) := by decide +kernel

theorem noncommutative :
    compose (scalar 1 3) (scalar 2 5) ≠ compose (scalar 2 5) (scalar 1 3) :=
  fun h => order_matters (congrArg intercept h)

theorem missing_projection :
    intercept (compose (scalar 1 3) (scalar 2 5)) ≠ 3 + 5 := by decide +kernel

theorem missing_correction :
    mv (act (fun _ _ => 2) (scalar 3 5)) (fun _ => 4) 0 ≠
    mv (act zeroM (scalar 3 5)) (fun _ => 4) 0 := by decide +kernel

/-- With α = 0 and β = k = 1, the erroneous αI - βkkᵀ still passes old state. -/
theorem unscaled_projection :
    act (fun _ _ => 2) (scalar (0 - 1 * 1 * 1) 3) 0 0 ≠
    act (fun _ _ => 2) (scalar (0 * (1 - 1 * 1 * 1)) 3) 0 0 := by decide +kernel

def relu (x : Int) : Int := if x < 0 then 0 else x

theorem relu_midpoint : relu (-1) + relu 1 ≠ 2 * relu 0 := by decide +kernel

/-- Even two identity layers separated by ReLU have no global affine summary. -/
theorem cross_layer_failure (m b : Int) : ¬ (∀ x : Int, relu x = x * m + b) := by
  intro h
  apply relu_midpoint
  rw [h, h, h, Int.neg_mul, Int.one_mul, Int.zero_mul, Int.zero_add]
  omega

/-- Nonnegative integer multiples of 2⁻²⁴ through 2.
    Below 1 these multiples are representable. In [1,2] spacing is two units.
    For an odd input, select the neighbor whose significand is even. -/
def rne (n : Nat) : Nat :=
  if n < 2^24 then n else 2 * (n / 2 + n % 2 * ((n / 2) % 2))

def add32 (x y : Nat) : Nat := rne (x + y)

theorem tie_even_witness :
    add32 (2^24) 1 = 2^24 ∧ add32 (2^24 + 2) 1 = 2^24 + 4 ∧
    add32 1 1 = 2 ∧ add32 (add32 (2^24) 1) 1 = 2^24 ∧
    add32 (2^24) (add32 1 1) = 2^24 + 2 := by decide +kernel

theorem binary32_nonassoc :
    add32 (add32 (2^24) 1) 1 ≠ add32 (2^24) (add32 1 1) := by decide +kernel

end Counterexamples

end CoarseShard
