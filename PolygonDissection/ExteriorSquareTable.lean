import PolygonDissection.ExteriorArcPalette
import PolygonDissection.ExteriorWordNaming

namespace PolygonDissection.ExteriorPortWords.ArcPalette
open scoped Classical

def sideRow (w : Word) (k : Nat) : Fin 4 :=
  let rs := w.zipIdx.flatMap fun (s,i) => List.replicate (1+s.interior.length) i
  (rs[k]! : Nat)

def stepRow (w : Word) (k : Nat) : Fin 4 :=
  if (letters w)[hop w k]!.1 then 1 else 0

def sideTest (w : Word) :=
  let n := (letters w).length
  n>0 && n==(sites w).length &&
    (List.range n).all (fun k => (letters w)[k]!.2==port w k &&
      sideRow w (hop w k)==sideRow w k+stepRow w k) &&
    (original w).all fun (i,p,k) => k<n && (letters w)[k]! ==(true,p) && sideRow w k==(i : Fin 4)

theorem square_side_table : squareWords.toList.all sideTest=true := by decide +kernel

/-- Synchronize the physical and table frames with a single cyclic side
shift. The four local corner tests determine all rows, even when an
original square corner has internal ports. -/
theorem rows_align {n : Nat} (pos : 0<n) (actual ref : Fin n → Fin 4) (advance : Fin n → Fin 4)
    (act : ∀ j, actual (cyclicNext j)=actual j+advance j)
    (tab : ∀ j, ref (cyclicNext j)=ref j+advance j) :
    ∃ shift : Fin 4, ∀ j, actual j=shift+ref j := by
  let start : Fin n := ⟨0,pos⟩
  refine ⟨actual start-ref start,?_⟩
  rintro ⟨j,hj⟩
  induction j with
  | zero => exact (sub_add_cancel ..).symm
  | succ j ih =>
    let k : Fin n := ⟨j,by omega⟩
    have he : cyclicNext k=⟨j+1,hj⟩ := Fin.ext (Nat.mod_eq_of_lt hj)
    rw [← he,act,tab,← add_assoc,← ih k.isLt]

/-- Totalize the incoming owner array to the checker interface. Only in-range
indices can be reached by a real arc. At a default zero-port position the
function agrees with its in-range successor. -/
def totalOwner {n : Nat} (pos : 0<n) (own : Fin n → Fin 3) (k : Nat) :=
  if h : k<n then own ⟨k,h⟩ else own ⟨(k+1)%n,Nat.mod_lt _ pos⟩

theorem total_switch {w : Word} (ok : sideTest w=true)
    (own : Fin (letters w).length → Fin 3)
    (localSwitch : ∀ j, own j=own (cyclicNext j) ↔ (letters w)[j.val]!.2=0) :
    let pos : 0<(letters w).length :=
      of_decide_eq_true (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).1).1).1
    ∀ k, totalOwner pos own k=totalOwner pos own (hop w k) ↔ port w k=0 := by
  let pos := of_decide_eq_true (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).1).1).1
  have size := beq_iff_eq.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).1).1).2
  change (letters w).length=(sites w).length at size
  dsimp only
  intro k
  have bound : hop w k<(letters w).length := by unfold hop; rw [← size]; exact Nat.mod_lt _ pos
  by_cases hk : k<(letters w).length
  · have h := localSwitch ⟨k,hk⟩
    have portEq := beq_iff_eq.mp (Bool.and_eq_true_iff.mp (List.all_eq_true.mp
      (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp ok).1).2 k (List.mem_range.mpr hk))).1
    simp only [totalOwner,dif_pos hk,dif_pos bound]
    rw [← portEq]
    simpa only [cyclicNext,hop,← size] using h
  · have out : ¬k<(sites w).length := by rwa [← size]
    have zero : port w k=0 := by
      unfold port
      rw [getElem!_neg (sites w) k out]; rfl
    simp only [totalOwner,dif_neg hk,dif_pos bound,zero,iff_true]
    congr 1; apply Fin.ext; simp only [hop,← size]

end PolygonDissection.ExteriorPortWords.ArcPalette
#print axioms PolygonDissection.ExteriorPortWords.ArcPalette.total_switch
