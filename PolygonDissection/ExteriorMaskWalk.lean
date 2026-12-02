import PolygonDissection.ExteriorWeightMasks
import PolygonDissection.ExteriorFilteredCover

namespace PolygonDissection.ExteriorPortWords.Search.WeightMasks

def matrix {α : Type} (n : Nat) (f : Nat → Nat → α) : Array (Array α) :=
  ((List.range n).map fun i => ((List.range n).map (f i)).toArray).toArray

private theorem cell {α : Type} [Inhabited α] {n : Nat} (f : Nat → Nat → α) {i j : Nat}
    (hi : i<n) (hj : j<n) : ((matrix n f)[i]!)[j]! =f i j := by
  simp [matrix,getElem!_pos,hi,hj]

def permit (m : Model) (bs : List Block) (ban : Ban) (i j : Nat) :=
  (orderOK m bs ban ⟨i,j,false⟩,orderOK m bs ban ⟨i,j,true⟩)

def valid (choices : Bool × Bool) (rev : Bool) := if rev then choices.2 else choices.1

private theorem valid_permit (m bs ban i j z) :
    valid (permit m bs ban i j) z=orderOK m bs ban ⟨i,j,z⟩ := by cases z <;> rfl

def canMeet (edges : Array (Array (Bool × Bool))) (i j : Nat) := Id.run do
  let o := (edges[min i j]!)[max i j]!
  return i != j && (o.1 || o.2)

def siteBad (m : Model) (bs : List Block) (ps : List Pick) :=
  let lab := palette m ps
  invariant m ps lab && !siteFits m bs lab

def walk (m : Model) (bs : List Block) (edges : Array (Array (Bool × Bool)))
    (table : Array (Array (Nat × Nat))) : Nat → List Nat → List Pick → Nat × Nat → Bool
  | _,[],ps,state => (state.1 &&& state.2)!=0 || siteBad m bs ps
  | 0,_::_,_,_ => true
  | k+1,i::todo,ps,state =>
    todo.all fun j =>
      let choices := (edges[i]!)[j]!
      let next := step state (table[i]!)[j]!
      [false,true].all fun z => !(valid choices z) || walk m bs edges table k
        (todo.erase j) (⟨i,j,z⟩::ps) next

private theorem walk_false {m bs ban k todo ps out} {ys : List Weight}
    {table : Array (Array (Nat × Nat))} {edges : Array (Array (Bool × Bool))}
    (weights : ∀ i<m.leaves.length, ∀ j<m.leaves.length, (table[i]!)[j]! =signs m ys i j)
    (edge : ∀ i<m.leaves.length, ∀ j<m.leaves.length, (edges[i]!)[j]! =permit m bs ban i j)
    (path : Pairing m bs ban k todo ps out) (bound : ∀ i∈todo, i<m.leaves.length)
    (state : Nat × Nat) (ok : Supported m ys ps state)
    (result : walk m bs edges table k todo ps state=true) (metric : Metric m out) (sites : SiteLaw m bs out) : False := by
  induction path generalizing state with
  | done =>
    simp only [walk,Bool.or_eq_true,bne_iff_ne] at result
    rcases result with l|s
    · exact refute ok l metric
    · obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp s
      simp [sites _ a] at b
  | @step k i todo j z ps out mem allowed later ih =>
    have hi := bound i (List.mem_cons_self ..)
    have hj := bound j (List.mem_cons_of_mem _ mem)
    have chk := List.all_eq_true.mp (List.all_eq_true.mp result j mem) z (by cases z <;> simp)
    rw [edge _ hi _ hj,valid_permit,allowed] at chk
    apply ih (fun x hx => bound x (List.mem_cons_of_mem _ (List.mem_of_mem_erase hx)))
      (step state (table[i]!)[j]!) _ (by simpa using chk) metric sites
    rw [weights _ hi _ hj]
    exact step_ok ok _

def matchCheck (m : Model) (ys : List Weight) (table : Array (Array (Nat × Nat)))
    (bs : List Block) (ban : Ban) :=
  let n := m.leaves.length
  let edges := matrix n (permit m bs ban)
  let all := List.range n
  !(all.all fun i => all.any (canMeet edges i)) ||
    walk m bs edges table n all [] (initial ys)

theorem match_false {m bs ban ps ys table}
    (weights : ∀ i<m.leaves.length, ∀ j<m.leaves.length, (table[i]!)[j]! =signs m ys i j)
    (path : Pairing m bs ban m.leaves.length (List.range m.leaves.length) [] ps)
    (result : matchCheck m ys table bs ban=true) (metric : Metric m ps) (sites : SiteLaw m bs ps) : False := by
  let n := m.leaves.length
  let edges := matrix n (permit m bs ban)
  have cell' {i j} (hi : i<n) (hj : j<n) : (edges[i]!)[j]! =permit m bs ban i j := cell _ hi hj
  obtain ⟨added,eq,perm,valids⟩ := pairing_picks path
  simp only [List.append_nil] at eq
  subst added
  have possible : (List.range n).all (fun i => (List.range n).any (canMeet edges i))=true := by
    apply List.all_eq_true.mpr
    intro i hi
    obtain ⟨p,hp,h⟩ := List.mem_flatMap.mp (perm.mem_iff.mpr hi)
    have ord := pairing_increasing path List.pairwise_lt_range (by simp) p hp
    have hm (j) (hj : j∈p.ends) := perm.mem_iff.mp (List.mem_flatMap.mpr ⟨p,hp,hj⟩)
    have l := hm p.first (by simp [Pick.ends])
    have r := hm p.second (by simp [Pick.ends])
    have e := valids p hp
    have choices := cell' (List.mem_range.mp l) (List.mem_range.mp r)
    have ok : (permit m bs ban p.first p.second).1 || (permit m bs ban p.first p.second).2 := by
      cases hz : p.reverse <;> simp only [← show orderOK m bs ban ⟨p.first,p.second,p.reverse⟩=orderOK m bs ban p from rfl,hz] at e
      · exact Bool.or_eq_true_iff.mpr (Or.inl e)
      · exact Bool.or_eq_true_iff.mpr (Or.inr e)
    simp only [Pick.ends,List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with rfl|rfl
    · exact List.any_eq_true.mpr ⟨_,r,by simp [canMeet,Id.run,ne_of_lt ord,min_eq_left ord.le,max_eq_right ord.le,choices,ok]⟩
    · exact List.any_eq_true.mpr ⟨_,l,by simp [canMeet,Id.run,Ne.symm (ne_of_lt ord),min_eq_right ord.le,max_eq_left ord.le,choices,ok]⟩
  change (!((List.range n).all (fun i => (List.range n).any (canMeet edges i))) || _) = true at result
  rw [possible] at result
  exact walk_false weights (fun _ hi _ hj => cell' hi hj) path (fun _ hi => List.mem_range.mp hi)
    _ (initial_ok m ys) (by simpa using result) metric sites

theorem matrix_weights (m : Model) (ys : List Weight) (i : Nat) (hi : i<m.leaves.length)
    (j : Nat) (hj : j<m.leaves.length) :
    ((matrix m.leaves.length (signs m ys))[i]!)[j]! =signs m ys i j := cell _ hi hj

end PolygonDissection.ExteriorPortWords.Search.WeightMasks
#print axioms PolygonDissection.ExteriorPortWords.Search.WeightMasks.match_false
