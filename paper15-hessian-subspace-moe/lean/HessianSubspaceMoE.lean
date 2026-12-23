import Init

/-!
# Hessian-weighted expert compression

The algebra uses rectangular matrices and finite sums. Columns of L are
activation samples or a Gram factor. H = L Lᵀ may be singular.
Projection claims require exact metric orthogonality. Residual coding
identities also apply to rounded bases and coefficients.
-/

namespace Subspace

open Lean.Grind Lean.Grind.Semiring

abbrev Mat (m n : Nat) (R : Type) := Fin m → Fin n → R

variable {R : Type} [CommRing R] {E : Type} {m n p r : Nat}

section Sums

def agg (xs : List E) (f : E → R) : R := xs.foldr (fun i s => f i + s) 0
def tot (f : Fin n → R) : R := agg (List.finRange n) f

theorem zero_add (x : R) : 0 + x = x := (add_comm _ _).trans (add_zero _)

theorem swap_add (x y z : R) : x + (y + z) = y + (x + z) := by
  rw [← add_assoc, add_comm x y, add_assoc]

theorem swap_mul (x y z : R) : x * (y * z) = y * (x * z) := by
  rw [← mul_assoc, CommSemiring.mul_comm x y, mul_assoc]

theorem agg_append (xs ys : List E) (f : E → R) :
    agg (xs ++ ys) f = agg xs f + agg ys f := by
  induction xs with
  | nil => exact (zero_add _).symm
  | cons x xs ih =>
    change f x + agg (xs ++ ys) f = (f x + agg xs f) + agg ys f
    rw [ih, add_assoc]

theorem agg_add (xs : List E) (f g : E → R) :
    agg xs (fun i => f i + g i) = agg xs f + agg xs g := by
  induction xs with
  | nil => exact (zero_add 0).symm
  | cons x xs ih =>
    change (f x + g x) + agg xs _ = (f x + agg xs f) + (g x + agg xs g)
    rw [ih, add_assoc, swap_add (g x), add_assoc]

theorem agg_factor (xs : List E) (c : R) (f : E → R) :
    agg xs (fun i => c * f i) = c * agg xs f := by
  induction xs with
  | nil => exact (mul_zero c).symm
  | cons x xs ih =>
    change c * f x + agg xs _ = c * (f x + agg xs f)
    rw [ih, left_distrib]

theorem agg_zero (xs : List E) : agg xs (fun _ => (0 : R)) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact (congrArg (fun a : R => 0 + a) ih).trans (zero_add 0)

theorem tot_add (f g : Fin n → R) : tot (fun i => f i + g i) = tot f + tot g :=
  agg_add _ _ _

theorem tot_left (c : R) (f : Fin n → R) : tot (fun i => c * f i) = c * tot f :=
  agg_factor _ _ _

theorem tot_right (f : Fin n → R) (c : R) : tot (fun i => f i * c) = tot f * c := by
  simp only [CommSemiring.mul_comm _ c, tot_left]

theorem tot_zero : tot (fun _ : Fin n => (0 : R)) = 0 := agg_zero _

theorem tot_swap (f : Mat m n R) :
    tot (fun i => tot (f i)) = tot (fun j => tot (fun i => f i j)) := by
  unfold tot
  generalize List.finRange m = xs
  induction xs with
  | nil => exact (agg_zero _).symm
  | cons i xs ih =>
    change agg _ (f i) + agg xs _ = agg _ (fun j => f i j + agg xs (fun k => f k j))
    rw [ih, agg_add]

end Sums

section Metric

def zeroM : Mat m n R := fun _ _ => 0
def tr (x : Mat m n R) : Mat n m R := fun j i => x i j
def plus (x y : Mat m n R) : Mat m n R := fun i j => x i j + y i j
def diff (x y : Mat m n R) : Mat m n R := fun i j => x i j - y i j
def mul (x : Mat m n R) (y : Mat n p R) : Mat m p R :=
  fun i j => tot (fun k => x i k * y k j)
def trace (x : Mat n n R) : R := tot (fun i => x i i)
def dot (x y : Mat m n R) : R := tot (fun i => tot (fun j => x i j * y i j))
def gram (l : Mat n p R) : Mat n n R := mul l (tr l)
def frobSq (x : Mat m n R) : R := dot x x
def energy (h : Mat n n R) (x : Mat m n R) : R := trace (mul (mul x h) (tr x))
def loss (h : Mat n n R) (w approx : Mat m n R) : R := energy h (diff w approx)

theorem mul_assoc_mat (x : Mat m n R) (y : Mat n p R) (z : Mat p r R) :
    mul (mul x y) z = mul x (mul y z) := by
  funext i j
  unfold mul
  simp only [← tot_right, ← tot_left, mul_assoc]
  exact tot_swap (fun k h => x i h * (y h k * z k j))

theorem mul_add_mat (x y : Mat m n R) (l : Mat n p R) :
    mul (plus x y) l = plus (mul x l) (mul y l) := by
  funext i j
  simp only [mul, plus, right_distrib, tot_add]

theorem dot_comm (x y : Mat m n R) : dot x y = dot y x := by
  unfold dot
  simp only [CommSemiring.mul_comm]

theorem adjoint (x : Mat m n R) (y : Mat n p R) (z : Mat m p R) :
    dot (mul x y) z = dot x (mul z (tr y)) := by
  unfold dot mul tr
  apply congrArg tot
  funext i
  simp only [← tot_right, ← tot_left, mul_assoc]
  rw [tot_swap (fun j k => x i k * (y k j * z i j))]
  simp only [CommSemiring.mul_comm (y _ _) (z _ _)]

theorem dot_gram (l : Mat n p R) (x y : Mat m n R) :
    dot (mul x (gram l)) y = dot (mul x l) (mul y l) := by
  rw [gram, ← mul_assoc_mat, adjoint]
  rfl

theorem trace_gram (l : Mat n p R) (x : Mat m n R) :
    energy (gram l) x = frobSq (mul x l) := dot_gram l x x

theorem output_distortion (l : Mat n p R) (w approx : Mat m n R) :
    loss (gram l) w approx =
      tot (fun i => tot (fun j => (mul (diff w approx) l i j)^2)) := by
  rw [loss, trace_gram]
  simp only [frobSq, dot, pow_two]

theorem reassemble (w s : Mat m n R) : plus (diff w s) s = w := by
  funext i j
  simp only [plus, diff, Ring.sub_eq_add_neg, add_assoc, Ring.neg_add_cancel, add_zero]

theorem diff_move (w s z : Mat m n R) :
    diff w (plus s z) = diff (diff w s) z := by
  funext i j
  apply (show ∀ a b c : R, a + c = b + c → a = b from fun a b c h => by
    have e := congrArg (fun x => x + -c) h
    simpa only [add_assoc, add_comm c (-c), Ring.neg_add_cancel, add_zero] using e)
    _ _ (s i j + z i j)
  simp only [diff, plus, Ring.sub_eq_add_neg, add_assoc, Ring.neg_add_cancel, add_zero]
  rw [add_comm (s i j) (z i j), ← add_assoc (-(z i j)), Ring.neg_add_cancel, zero_add,
      Ring.neg_add_cancel, add_zero]

/-- Q can be nonlinear and may depend jointly on all residual entries. -/
theorem residual_exact (h : Mat n n R) (w s : Mat m n R) (Q : Mat m n R → Mat m n R) :
    loss h w (plus s (Q (diff w s))) = loss h (diff w s) (Q (diff w s)) := by
  unfold loss
  rw [diff_move]

theorem dot_plus (x y z : Mat m n R) : dot (plus x y) z = dot x z + dot y z := by
  simp only [dot, plus, right_distrib, tot_add]

theorem zero_dot (x : Mat m n R) : dot zeroM x = 0 := by
  simp only [dot, zeroM, zero_mul, tot_zero]

theorem norm_split (x y : Mat m n R) (h : dot x y = 0) :
    frobSq (plus x y) = frobSq x + frobSq y := by
  unfold frobSq
  rw [dot_plus, dot_comm x (plus x y), dot_comm y (plus x y), dot_plus, dot_plus,
      dot_comm y x, h, zero_add, add_zero]

/-- The fitted rows lie in span(V). Only residual orthogonality is required. -/
theorem span_orthogonal (l : Mat n p R) (v : Mat n r R) (c : Mat m r R)
    (x : Mat m n R) (h : mul (mul x (gram l)) v = zeroM) :
    dot (mul x l) (mul (mul c (tr v)) l) = 0 := by
  rw [← dot_gram, ← adjoint, h, zero_dot]

theorem pythagoras (l : Mat n p R) (w : Mat m n R) (v : Mat n r R) (c : Mat m r R)
    (h : mul (mul (diff w (mul c (tr v))) (gram l)) v = zeroM) :
    energy (gram l) w = energy (gram l) (mul c (tr v)) + loss (gram l) w (mul c (tr v)) := by
  let s := mul c (tr v)
  have eq := norm_split _ _ (span_orthogonal l v c (diff w s) h)
  rw [← mul_add_mat, reassemble] at eq
  rw [loss, trace_gram, trace_gram, trace_gram, add_comm]
  exact eq

theorem tot_sub (f g : Fin n → R) : tot (fun i => f i - g i) = tot f - tot g := by
  have neg (a : R) : -a = (-1 : R) * a := by rw [Ring.neg_mul, one_mul]
  rw [Ring.sub_eq_add_neg, neg (tot g), ← tot_left, ← tot_add]
  apply congrArg tot
  funext i
  rw [Ring.sub_eq_add_neg, neg (g i)]

theorem diff_mul (x y : Mat m n R) (l : Mat n p R) :
    mul (diff x y) l = diff (mul x l) (mul y l) := by
  funext i j
  have e (a b c : R) : (a-b)*c = a*c - b*c := by
    rw [Ring.sub_eq_add_neg, right_distrib, Ring.neg_mul, Ring.sub_eq_add_neg]
  simp only [mul, diff, e, tot_sub]

/-- Decode in whitened coordinates and map back. The inverse law is explicit. -/
theorem whitened_residual (l : Mat n p R) (back : Mat p n R)
    (inverse : ∀ x : Mat m p R, mul (mul x back) l = x)
    (w : Mat m n R) (s : Mat m p R) (Q : Mat m p R → Mat m p R) :
    loss (gram l) w (mul (plus s (Q (diff (mul w l) s))) back) =
    frobSq (diff (diff (mul w l) s) (Q (diff (mul w l) s))) := by
  rw [loss, trace_gram, diff_mul, inverse, diff_move]

/-- Two diagonal sensitivities multiply the squared entry errors. -/
def twoSided (ho : Fin m → R) (hi : Fin n → R) (e : Mat m n R) : R :=
  tot (fun i => tot (fun j => ho i * (e i j)^2 * hi j))

theorem scale_two_sided (ho : Fin m → R) (hi : Fin n → R) (e : Mat m n R) (a b : R) :
    twoSided (fun i => a * ho i) (fun j => b * hi j) e = (a*b) * twoSided ho hi e := by
  have f (u v x : R) : a*u*x^2*(b*v) = a*b*(u*x^2*v) := by
    simp only [mul_assoc, swap_mul, CommSemiring.mul_comm]
  simp only [twoSided, f, tot_left]

theorem reciprocal_invariance (ho : Fin m → R) (hi : Fin n → R) (e : Mat m n R)
    {a b : R} (hab : a*b = 1) :
    twoSided (fun i => a * ho i) (fun j => b * hi j) e = twoSided ho hi e := by
  rw [scale_two_sided, hab, one_mul]

theorem expert_layer_add (xs ys : List E) (ho : E → Fin m → R) (hi : E → Fin n → R)
    (e : E → Mat m n R) :
    agg (xs ++ ys) (fun a => twoSided (ho a) (hi a) (e a)) =
    agg xs (fun a => twoSided (ho a) (hi a) (e a)) +
    agg ys (fun a => twoSided (ho a) (hi a) (e a)) := agg_append _ _ _

end Metric

section Order

variable [LE R] [LT R] [Std.IsLinearOrder R] [OrderedRing R]

theorem sum_nonneg {x y : R} (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x+y := by
  have h := OrderedAdd.add_le_add hx hy
  rw [add_zero] at h
  exact h

theorem agg_nonneg (xs : List E) (f : E → R) (hf : ∀ i, 0 ≤ f i) : 0 ≤ agg xs f := by
  induction xs with
  | nil => exact Std.le_refl _
  | cons i xs ih => exact sum_nonneg (hf i) ih

theorem tot_nonneg (f : Fin n → R) (hf : ∀ i, 0 ≤ f i) : 0 ≤ tot f :=
  agg_nonneg _ f hf

/-- Scaling both metrics by positive factors preserves the strict ranking. -/
theorem scale_ranking (ho : Fin m → R) (hi : Fin n → R) (x y : Mat m n R)
    {a b : R} (ha : 0 < a) (hb : 0 < b) (h : twoSided ho hi x < twoSided ho hi y) :
    twoSided (fun i => a * ho i) (fun j => b * hi j) x <
    twoSided (fun i => a * ho i) (fun j => b * hi j) y := by
  rw [scale_two_sided, scale_two_sided]
  exact OrderedRing.mul_lt_mul_of_pos_left h (OrderedRing.mul_pos ha hb)

variable [Std.LawfulOrderLT R] [DecidableEq R]

theorem product_nonneg {a b : R} (h : 0 ≤ a) (k : 0 ≤ b) : 0 ≤ a*b := by
  by_cases ha : a = 0
  · rw [ha, zero_mul]
    exact Std.le_refl _
  by_cases hb : b = 0
  · rw [hb, mul_zero]
    exact Std.le_refl _
  exact Std.le_of_lt (OrderedRing.mul_pos
    ((Std.LawfulOrderLT.lt_iff _ _).mpr ⟨h, fun e => ha (Std.le_antisymm e h)⟩)
    ((Std.LawfulOrderLT.lt_iff _ _).mpr ⟨k, fun e => hb (Std.le_antisymm e k)⟩))

theorem scale_order (ho : Fin m → R) (hi : Fin n → R) (x y : Mat m n R)
    {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : twoSided ho hi x ≤ twoSided ho hi y) :
    twoSided (fun i => a * ho i) (fun j => b * hi j) x ≤
    twoSided (fun i => a * ho i) (fun j => b * hi j) y := by
  rw [scale_two_sided, scale_two_sided]
  let X := twoSided ho hi x
  let Y := twoSided ho hi y
  have he : 0 ≤ Y - X := by
    apply (OrderedAdd.add_le_left_iff X).mpr
    rw [zero_add, AddCommGroup.sub_add_cancel]
    exact h
  have hp := product_nonneg (product_nonneg ha hb) he
  have hs := (OrderedAdd.add_le_left_iff (a*b*X)).mp hp
  rw [zero_add, Ring.sub_eq_add_neg, left_distrib, Ring.mul_neg, add_assoc,
      Ring.neg_add_cancel, add_zero] at hs
  exact hs

theorem square_nonneg (a : R) : 0 ≤ a * a := by
  cases (show 0 ≤ a ∨ a ≤ 0 from Std.le_total) with
  | inl h => exact product_nonneg h h
  | inr h =>
    have k := (OrderedAdd.add_le_left_iff (-a)).mp h
    rw [add_comm a, Ring.neg_add_cancel, zero_add] at k
    have e : (-a) * (-a) = a * a := by
      rw [Ring.neg_mul, Ring.mul_neg, AddCommGroup.neg_neg]
    rw [← e]
    exact product_nonneg k k

theorem gram_nonneg (l : Mat n p R) (x : Mat m n R) : 0 ≤ energy (gram l) x := by
  rw [trace_gram]
  exact tot_nonneg _ (fun i => tot_nonneg _ (fun j => square_nonneg _))

theorem two_sided_nonneg (ho : Fin m → R) (hi : Fin n → R) (e : Mat m n R)
    (hout : ∀ i, 0 ≤ ho i) (hin : ∀ j, 0 ≤ hi j) : 0 ≤ twoSided ho hi e := by
  apply tot_nonneg
  intro i
  apply tot_nonneg
  intro j
  rw [pow_two]
  exact product_nonneg (product_nonneg (hout i) (square_nonneg _)) (hin j)

theorem projection_bound (l : Mat n p R) (w : Mat m n R) (v : Mat n r R) (c : Mat m r R)
    (h : mul (mul (diff w (mul c (tr v))) (gram l)) v = zeroM) :
    loss (gram l) w (mul c (tr v)) ≤ energy (gram l) w := by
  rw [pythagoras l w v c h]
  have e := (OrderedAdd.add_le_left_iff (loss (gram l) w (mul c (tr v)))).mp
    (gram_nonneg l (mul c (tr v)))
  rw [zero_add] at e
  exact e

end Order

section Strictness
variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]

theorem projection_strict_iff (l : Mat n p R) (w : Mat m n R) (v : Mat n r R) (c : Mat m r R)
    (h : mul (mul (diff w (mul c (tr v))) (gram l)) v = zeroM) :
    loss (gram l) w (mul c (tr v)) < energy (gram l) w ↔ 0 < energy (gram l) (mul c (tr v)) := by
  rw [pythagoras l w v c h, OrderedAdd.add_lt_left_iff (a := (0 : R)) (loss (gram l) w (mul c (tr v))), zero_add]

end Strictness

section Cluster

variable {B : Type} {k : Nat} [LE R] [LT R] [Std.IsLinearOrder R] [OrderedRing R]

theorem agg_le (xs : List E) (f g : E → R) (h : ∀ e, f e ≤ g e) : agg xs f ≤ agg xs g := by
  induction xs with
  | nil => exact Std.le_refl _
  | cons e xs ih => exact OrderedAdd.add_le_add (h e) ih

/-- A partition is a list of expert lists. Its concatenation is the population.
    The same losses and admissible basis family apply to both fits. -/
def clusterCost (groups : Fin k → List E) (err : E → B → R) (basis : Fin k → B) : R :=
  tot (fun i => agg (groups i) (fun e => err e (basis i)))

def population (groups : Fin k → List E) : List E :=
  ((List.finRange k).map groups).flatten

omit [LE R] [LT R] [Std.IsLinearOrder R] [OrderedRing R] in
theorem replicate_cost (groups : Fin k → List E) (err : E → B → R) (b : B) :
    clusterCost groups err (fun _ => b) = agg (population groups) (fun e => err e b) := by
  unfold clusterCost tot population
  generalize List.finRange k = xs
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    rw [List.map_cons, List.flatten_cons, agg_append, ← ih]
    rfl

theorem clustered_monotone (groups : Fin k → List E) (err : E → B → R)
    (best : Fin k → B)
    (opt : ∀ i b, agg (groups i) (fun e => err e (best i)) ≤ agg (groups i) (fun e => err e b))
    (shared : B) : clusterCost groups err best ≤ agg (population groups) (fun e => err e shared) := by
  rw [← replicate_cost groups err shared]
  exact agg_le _ _ _ (fun i => opt i shared)

variable [Std.LawfulOrderLT R]

theorem agg_lt (xs : List E) (f g : E → R) (h : ∀ e, f e ≤ g e)
    (j : E) (hj : j ∈ xs) (strict : f j < g j) : agg xs f < agg xs g := by
  induction xs with
  | nil => exact False.elim (List.not_mem_nil hj)
  | cons i xs ih =>
    change f i + agg xs f < g i + agg xs g
    cases List.mem_cons.mp hj with
    | inl e =>
      subst i
      exact Std.lt_of_lt_of_le ((OrderedAdd.add_lt_left_iff _).mp strict)
        (OrderedAdd.add_le_add (Std.le_refl _) (agg_le xs f g h))
    | inr hm =>
      apply Std.lt_of_le_of_lt (OrderedAdd.add_le_add (h i) (Std.le_refl (agg xs f)))
      rw [add_comm (g i), add_comm (g i)]
      exact (OrderedAdd.add_lt_left_iff _).mp (ih hm)

/-- A strict local gap suffices. For a global strict gain every shared candidate
    must lose on some cluster, for instance when their optimal sets are disjoint. -/
theorem clustered_strict (groups : Fin k → List E) (err : E → B → R)
    (best : Fin k → B)
    (opt : ∀ i b, agg (groups i) (fun e => err e (best i)) ≤ agg (groups i) (fun e => err e b))
    (shared : B) (j : Fin k)
    (gap : agg (groups j) (fun e => err e (best j)) < agg (groups j) (fun e => err e shared)) :
    clusterCost groups err best < agg (population groups) (fun e => err e shared) := by
  rw [← replicate_cost groups err shared]
  exact agg_lt _ _ _ (fun i => opt i shared) j (List.mem_finRange j) gap

end Cluster

section Logic

/-- Input a contributes bit 2 of the table index, b bit 1 and c bit 0. -/
def lut (imm : BitVec 8) (a b c : Bool) : Bool :=
  imm.getLsbD (4*a.toNat + 2*b.toNat + c.toNat)

def lop3 (imm : BitVec 8) (a b c : BitVec 32) : BitVec 32 :=
  (BitVec.ofBoolListLE (List.ofFn (fun i : Fin 32 =>
    lut imm (a.getLsbD i.val) (b.getLsbD i.val) (c.getLsbD i.val)))).setWidth 32

theorem truth_tables :
    ((0xF0 : BitVec 8) &&& 0xAA ||| (0xCC &&& ~~~0xAA)) = 0xE4 ∧
    ((0xCC : BitVec 8) &&& 0xF0 ||| (0xAA &&& ~~~0xF0)) = 0xCA ∧
    (((0xF0 : BitVec 8) ||| 0xCC) &&& 0xAA) = 0xA8 := by decide +kernel

theorem lop3_bit (imm : BitVec 8) (a b c : BitVec 32) (i : Nat) (hi : i < 32) :
    (lop3 imm a b c).getLsbD i = lut imm (a.getLsbD i) (b.getLsbD i) (c.getLsbD i) := by
  let f := fun j : Fin 32 => lut imm (a.getLsbD j.val) (b.getLsbD j.val) (c.getLsbD j.val)
  have he : i < (List.ofFn f).length := by rw [List.length_ofFn]; exact hi
  change ((BitVec.ofBoolListLE (List.ofFn f)).setWidth 32).getLsbD i = _
  rw [BitVec.getLsbD_setWidth, _root_.decide_eq_true hi, Bool.true_and, BitVec.getLsbD_ofBoolListLE,
      List.getD_eq_getElem?_getD, List.getElem?_eq_getElem he, List.getElem_ofFn he]
  rfl

theorem not_bit (x : BitVec 32) (i : Nat) (hi : i < 32) :
    (~~~x).getLsbD i = !x.getLsbD i := by
  have ones : ∀ j : Fin 32, (BitVec.allOnes 32).getLsbD j.val = true := by decide +kernel
  change (BitVec.allOnes 32 ^^^ x).getLsbD i = _
  have h : (BitVec.allOnes 32).getLsbD i = true := ones ⟨i, hi⟩
  rw [BitVec.getLsbD_xor, h]
  cases x.getLsbD i <;> rfl

theorem lop3_e4 (a b c : BitVec 32) :
    lop3 0xE4 a b c = ((a &&& c) ||| (b &&& ~~~c)) := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  rw [lop3_bit _ _ _ _ i hi]
  simp only [BitVec.getLsbD_or, BitVec.getLsbD_and, not_bit _ i hi]
  cases a.getLsbD i <;> cases b.getLsbD i <;> cases c.getLsbD i <;> rfl

theorem lop3_ca (a b c : BitVec 32) :
    lop3 0xCA a b c = ((b &&& a) ||| (c &&& ~~~a)) := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  rw [lop3_bit _ _ _ _ i hi]
  simp only [BitVec.getLsbD_or, BitVec.getLsbD_and, not_bit _ i hi]
  cases a.getLsbD i <;> cases b.getLsbD i <;> cases c.getLsbD i <;> rfl

theorem lop3_a8 (a b c : BitVec 32) : lop3 0xA8 a b c = ((a ||| b) &&& c) := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  rw [lop3_bit _ _ _ _ i hi, BitVec.getLsbD_and, BitVec.getLsbD_or]
  cases a.getLsbD i <;> cases b.getLsbD i <;> cases c.getLsbD i <;> rfl

theorem extract_mask (a mask : BitVec 32) : lop3 0xE4 a 0#32 mask = a &&& mask := by
  rw [lop3_e4, BitVec.zero_and, BitVec.or_zero]

end Logic

section Storage

/-- The fused gate/up family has 1024 rows and 2048 columns. Down has 2048 by 512. -/
def weights (rows cols : Nat) := 256 * rows * cols
def params := 40 * (weights 1024 2048 + weights 2048 512)
def bitsGiB := 8 * 2^30
def uniform (width : Nat) := params * width + (params / 128) * 16

/-- Shared FP16 bases, INT8 coefficients, FP16 row scales, packed pairs and FP16 group scales. -/
def familyCore (k pairBits rows cols : Nat) : Nat :=
  k * 32 * cols * 16 + 256 * rows * 32 * 8 + 256 * rows * 16 +
    (weights rows cols / 2) * pairBits + (weights rows cols / 128) * 16

def coreBits (k pairBits : Nat) := 40 * (familyCore k pairBits 1024 2048 +
  familyCore k pairBits 2048 512)

/-- Count one assignment per expert and one or more FP16 pair tables per family.
    Both evaluated designs use K = number of centroids = 2^pairBits. -/
def slabBits (pairBits tables : Nat) : Nat :=
  coreBits (2^pairBits) pairBits + 40 * 2 * (256 * pairBits + tables * 2^pairBits * 2 * 16)

theorem shape_exact :
    params = 40 * 256 * 3 * 2048 * 512 ∧ params = 32212254720 ∧
    2048 % 128 = 0 ∧ 512 % 128 = 0 ∧ 128 % 2 = 0 := by decide +kernel

theorem baseline_rates :
    params * 16 = 60 * bitsGiB ∧
    8 * uniform 4 = 33 * params ∧ 32 * uniform 4 = 495 * bitsGiB ∧
    8 * uniform 3 = 25 * params ∧ 32 * uniform 3 = 375 * bitsGiB := by decide +kernel

theorem headline_rates :
    384 * coreBits 8 3 = 731 * params ∧ 512 * coreBits 8 3 = 3655 * bitsGiB ∧
    12 * coreBits 16 4 = 29 * params ∧ 16 * coreBits 16 4 = 145 * bitsGiB := by
  decide +kernel

theorem one_table_rates :
    131072 * slabBits 3 1 = 249515 * params ∧ 524288 * slabBits 3 1 = 3742725 * bitsGiB ∧
    786432 * slabBits 4 1 = 1900547 * params ∧ 1048576 * slabBits 4 1 = 9502735 * bitsGiB ∧
    slabBits 3 1 = 8 * 7665100800 ∧ slabBits 4 1 = 8 * 9730800640 := by decide +kernel

theorem per_cluster_rates :
    1572864 * slabBits 3 8 = 2994187 * params ∧ 2097152 * slabBits 3 8 = 14970935 * bitsGiB ∧
    393216 * slabBits 4 16 = 950281 * params ∧ 524288 * slabBits 4 16 = 4751405 * bitsGiB ∧
    slabBits 3 8 = 8 * 7665118720 ∧ slabBits 4 16 = 8 * 9730877440 := by decide +kernel

/-- The strict targets survive even if every cluster has its own codebook. -/
theorem strict_limits :
    coreBits 8 3 < slabBits 3 1 ∧ slabBits 3 1 < slabBits 3 8 ∧
    slabBits 3 8 < 2 * params ∧ 100 * slabBits 3 8 < 714 * bitsGiB ∧
    84 * slabBits 3 8 < 10 * (16 * params) ∧ 216 * slabBits 3 8 < 100 * uniform 4 ∧
    coreBits 16 4 < slabBits 4 1 ∧ slabBits 4 1 < slabBits 4 16 ∧
    100 * slabBits 4 16 < 907 * bitsGiB := by decide +kernel

end Storage

section Sharpness

/-- Four entries in row order. -/
def block (a b c d : R) : Mat 2 2 R :=
  fun i j => if i.val = 0 then (if j.val = 0 then a else b)
              else (if j.val = 0 then c else d)

theorem tot_two (f : Fin 2 → R) : tot f = f 0 + f 1 := by
  change f 0 + (f 1 + 0) = _
  rw [add_zero]

theorem block_norm (a b c d : R) :
    frobSq (block a b c d) = (a*a+b*b) + (c*c+d*d) := by
  simp only [frobSq, dot, tot_two]
  rfl

theorem diag_error (s a b c d : R) :
    frobSq (diff (block s 0 0 1) (block a b c d)) =
      ((s-a)*(s-a) + b*b) + (c*c + (1-d)*(1-d)) := by
  have h (x : R) : (0-x)*(0-x) = x*x := by
    simp only [Ring.sub_eq_add_neg, zero_add, Ring.neg_mul, Ring.mul_neg, AddCommGroup.neg_neg]
  have e : diff (block s 0 0 1) (block a b c d) = block (s-a) (0-b) (0-c) (1-d) := by
    funext i j
    simp only [diff, block]
    split <;> split <;> rfl
  rw [e, block_norm, h, h]

theorem sq_expand (x y : R) :
    (x-y)*(x-y) + (x*y + x*y) = x*x + y*y := by
  rw [Ring.sub_eq_add_neg, right_distrib, left_distrib, left_distrib,
      Ring.neg_mul, Ring.neg_mul, Ring.mul_neg, Ring.mul_neg, AddCommGroup.neg_neg,
      CommSemiring.mul_comm y x]
  calc
    _ = (x*x + y*y) + ((-(x*y) + x*y) + (-(x*y) + x*y)) := by
      simp only [add_assoc, swap_add, add_comm]
    _ = _ := by rw [Ring.neg_add_cancel, add_zero, add_zero]

/-- A determinant-zero candidate admits a sum-of-squares certificate.
    The target is diag(s,1), t = s-a and a*d = b*c. -/
theorem rank_certificate (t a b c d : R) (det : a*d = b*c) :
    ((t*t + b*b) + (c*c + (1-d)*(1-d))) + (d+d) =
    (1 + ((t-d)*(t-d) + (b-c)*(b-c))) + ((t+a)*d + (t+a)*d) := by
  have h := sq_expand (1 : R) d
  rw [one_mul, one_mul] at h
  calc
    _ = (t*t + b*b) + (c*c + ((1-d)*(1-d) + (d+d))) := by rw [add_assoc, add_assoc (c*c)]
    _ = 1 + ((t*t + d*d) + (b*b + c*c)) := by
      rw [h]
      simp only [add_assoc, add_comm, swap_add]
    _ = _ := by
      rw [← sq_expand t d, ← sq_expand b c, right_distrib t a d, det]
      simp only [add_assoc, add_comm, swap_add]

def rankOne (u v x y : R) := block (u*x) (u*y) (v*x) (v*y)

theorem keep_large (s : R) :
    frobSq (diff (block s 0 0 1) (block s 0 0 0)) = 1 ∧
    frobSq (block s 0 0 0) = s*s ∧ frobSq (block s 0 0 1) = s*s + 1 := by
  rw [diag_error, block_norm, block_norm, AddCommGroup.sub_self]
  simp only [Ring.sub_eq_add_neg, AddCommGroup.neg_zero, mul_zero, add_zero,
    zero_add, one_mul, and_self]

/-- Disjoint cluster bases [1,0] and [0,1] recover the two rows with unit coefficients. -/
theorem separate_rank_one :
    plus (rankOne (1 : R) 0 1 0) (rankOne 0 1 0 1) = block 1 0 0 1 := by
  funext i j
  simp only [rankOne, plus, block]
  split <;> split <;> simp only [one_mul, zero_mul, zero_add, add_zero]

theorem separate_rows :
    frobSq (diff (block (1 : R) 0 0 1) (block 1 0 0 1)) = 0 := by
  rw [diag_error]
  simp only [AddCommGroup.sub_self, zero_mul, add_zero]

/-- H = diag(0,1) masks the arbitrarily large first column completely. -/
theorem singular_gap (s : R) :
    let h := block (0 : R) 0 0 1
    let w := block s 0 0 1
    energy h w = 1 ∧ loss h w (block s 0 0 0) = 1 ∧ loss h w (block 0 0 0 1) = 0 := by
  simp only [loss, energy, trace, mul, tr, diff, tot_two]
  simp only [block, Fin.val_zero, Fin.val_one, Nat.one_ne_zero, ite_true, ite_false,
    AddCommGroup.sub_self, Ring.sub_eq_add_neg, AddCommGroup.neg_zero,
    zero_mul, mul_zero, add_zero, zero_add, mul_one, and_self]

section LowerBound
variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] [DecidableEq R]

omit [Std.LawfulOrderLT R] [DecidableEq R] in
theorem plus_bound (a : R) {x : R} (h : 0 ≤ x) : a ≤ a+x := by
  have t := OrderedAdd.add_le_add (Std.le_refl a) h
  rw [add_zero] at t
  exact t

/-- A sharp bound for every real-like rank-one factorization, not a basis lookup. -/
theorem rank_one_floor (s a b c d : R) (hs : 1 ≤ s) (det : a*d = b*c) :
    1 ≤ frobSq (diff (block s 0 0 1) (block a b c d)) := by
  rw [diag_error]
  cases (show 0 ≤ d ∨ d ≤ 0 from Std.le_total) with
  | inl hd =>
    have h : 0 ≤ s - 1 := by
      apply (OrderedAdd.add_le_left_iff (1 : R)).mpr
      rw [zero_add, AddCommGroup.sub_add_cancel]
      exact hs
    have hsd := (OrderedAdd.add_le_left_iff d).mp (product_nonneg h hd)
    rw [zero_add, Ring.sub_eq_add_neg, right_distrib, Ring.neg_mul, one_mul,
        add_assoc, Ring.neg_add_cancel, add_zero] at hsd
    apply (OrderedAdd.add_le_left_iff (d+d)).mpr
    rw [rank_certificate (s-a) a b c d det, AddCommGroup.sub_add_cancel]
    exact OrderedAdd.add_le_add
      (plus_bound _ (sum_nonneg (square_nonneg _) (square_nonneg _)))
      (OrderedAdd.add_le_add hsd hsd)
  | inr hd =>
    have e := sq_expand (1 : R) d
    rw [one_mul, one_mul] at e
    have t := OrderedAdd.add_le_add hd hd
    rw [add_zero] at t
    have h : 1 ≤ (1-d)*(1-d) := by
      have h' := plus_bound (1 : R) (square_nonneg d)
      rw [← e] at h'
      have k := OrderedAdd.add_le_add (Std.le_refl ((1-d)*(1-d))) t
      rw [add_zero] at k
      exact Std.le_trans h' k
    have w := OrderedAdd.add_le_add
      (sum_nonneg (square_nonneg (s-a)) (square_nonneg b))
      (OrderedAdd.add_le_add (square_nonneg c) h)
    rw [zero_add, zero_add] at w
    exact w

theorem unweighted_optimal (s u v x y : R) (hs : 1 ≤ s) :
    frobSq (diff (block s 0 0 1) (block s 0 0 0)) ≤
    frobSq (diff (block s 0 0 1) (rankOne u v x y)) := by
  rw [(keep_large s).1]
  apply rank_one_floor _ _ _ _ _ hs
  simp only [swap_mul, CommSemiring.mul_comm]

theorem two_clusters_beat_one (u v x y : R) :
    frobSq (diff (block 1 0 0 1) (block (1 : R) 0 0 1)) <
      frobSq (diff (block 1 0 0 1) (rankOne u v x y)) := by
  rw [separate_rows]
  have h := unweighted_optimal (1 : R) u v x y (Std.le_refl _)
  rw [(keep_large (1 : R)).1] at h
  exact Std.lt_of_lt_of_le OrderedRing.zero_lt_one h

end LowerBound
end Sharpness

section Challenges

/-- The same mismatch is unbounded even with both diagonal entries positive.
    The competing fit has loss 10⁶. The Euclidean optimum exceeds any
    specified nonnegative multiple of that loss. -/
theorem unbounded_ratio (b : Int) (hb : 0 ≤ b) :
    let h := block 1 0 0 ((b+1)*1000000)
    let w := block (1000 : Int) 0 0 1
    0 < (b+1)*1000000 ∧
      b * loss h w (block 0 0 0 1) < loss h w (block 1000 0 0 0) := by
  simp only [loss, energy, trace, mul, tr, diff, tot_two]
  simp only [block, Fin.val_zero, Fin.val_one, Nat.one_ne_zero, ite_true, ite_false,
    Int.mul_zero, Int.zero_mul, Int.zero_add, Int.add_zero, Int.mul_one, Int.one_mul,
    Int.sub_self, Int.sub_zero]
  constructor
  · exact Int.mul_pos (Int.lt_add_one_iff.mpr hb) (by decide +kernel)
  · exact Int.mul_lt_mul_of_pos_right (Int.lt_add_one_iff.mpr (Int.le_refl b)) (by decide +kernel)

theorem euclidean_loses :
    loss (block 0 0 0 1) (block (1000 : Int) 0 0 1) (block 1000 0 0 0) ≠
    loss (block 0 0 0 1) (block (1000 : Int) 0 0 1) (block 0 0 0 1) := by decide +kernel

theorem inverse_needed :
    mul (block (3 : Int) 0 0 0) (block 2 0 0 1) 0 0 ≠ block (3 : Int) 0 0 0 0 0 :=
  by decide +kernel

theorem wrong_immediate :
    (0xCA : BitVec 8) ≠ 0xE4 ∧ lut 0xCA false false true ≠ lut 0xE4 false false true ∧
    lop3 0xCA 0 0 7 ≠ lop3 0xE4 0 0 7 := by
  rw [lop3_ca, lop3_e4]
  decide +kernel

/-- Oblique projection of the first row (x,y) onto (x+y,0). -/
def oblique (x : Mat 2 2 Int) := block (x 0 0 + x 0 1) 0 0 0

theorem oblique_idempotent (x : Mat 2 2 Int) : oblique (oblique x) = oblique x := by
  change block (x 0 0 + x 0 1 + 0) 0 0 0 = _
  rw [Int.add_zero]
  rfl

theorem pythagoras_fails :
    let w := block (1 : Int) 1 0 0
    let h := block (1 : Int) 0 0 1
    energy h w ≠ energy h (oblique w) + loss h w (oblique w) := by decide +kernel

theorem negative_sensitivity :
    ¬ (0 ≤ twoSided (fun _ => 1) (fun _ => -1) (block (1 : Int) 0 0 0)) := by decide +kernel

theorem negative_metric_reverses :
    let w := block (1 : Int) 0 0 1
    let h := block (-1 : Int) 0 0 1
    ¬ (loss h w (block 1 0 0 0) ≤ energy h w) := by decide +kernel

theorem no_global_rank_one [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R]
    [OrderedRing R] [DecidableEq R] (u v x y : R) :
    frobSq (diff (block 1 0 0 1) (rankOne u v x y)) ≠ 0 := by
  intro eq
  have h := two_clusters_beat_one u v x y
  rw [separate_rows, eq] at h
  exact Std.not_lt_of_ge (Std.le_refl _) h

theorem scaling_changes_value :
    twoSided (fun _ => 2) (fun _ => 1) (block (1 : Int) 0 0 0) ≠
    twoSided (fun _ => 1) (fun _ => 1) (block (1 : Int) 0 0 0) := by decide +kernel

theorem no_automatic_strictness :
    ¬ (loss (block 0 0 0 1) (block (1 : Int) 0 0 1) (block 1 0 0 0) <
       energy (block 0 0 0 1) (block (1 : Int) 0 0 1)) := by decide +kernel

end Challenges

end Subspace
