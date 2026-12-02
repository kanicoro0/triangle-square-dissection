import PolygonDissection.ExteriorFixedCheck
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open SiteFixed
open private lab_unordered from PolygonDissection.ExteriorFixedLinks

abbrev Sites := Array Nat
def site (v : Sites) (i : Nat) := v[i]!
def labAt (v : Sites) (lab : Array Nat) := v.map (fun i => lab[i]!)
private theorem lab_at (v : Sites) (lab : Array Nat) {i : Nat} (hi : i<v.size) :
    (labAt v lab)[i]! = lab[site v i]! := by
  simp [site,labAt,getElem!_pos,hi]

def coloredLinks (v : Sites) (m : Model) (p : Pick) :=
  (sitePairs m p).map (fun e => unordered (site v e.1,site v e.2))

def linkTest (v : Sites) (m n : Model) (p q : Pick) :=
  (sitePairs m p).all (fun e => decide (e.1<v.size ∧ e.2<v.size)) &&
    decide ((coloredLinks v m p).Perm (links n q))

theorem colors_of_pick {v m n p q} (ok : linkTest v m n p q=true)
    {qs lab} (law : invariant n qs lab=true) (hq : q∈qs) :
    (sitePairs m p).all (fun (a,b) => (labAt v lab)[a]! == (labAt v lab)[b]!)=true := by
  obtain ⟨bounds,perm⟩ := Bool.and_eq_true_iff.mp ok
  apply List.all_eq_true.mpr
  rintro ⟨a,b⟩ h
  obtain ⟨ha,hb⟩ := of_decide_eq_true (List.all_eq_true.mp bounds _ h)
  have mem : unordered (site v a,site v b)∈coloredLinks v m p := List.mem_map_of_mem h
  have eq := (invariant_iff ..).mp law q hq _ ((of_decide_eq_true perm).mem_iff.mp mem)
  simpa only [lab_at _ _ ha,lab_at _ _ hb,lab_unordered] using eq

def touched (m : Model) (b : Block) := (ends m).filter (b.bits.testBit ·)
def coverColors (v : Sites) (m n : Model) (bs cs : List Block) :=
  (ends m).all (fun i => decide (i<v.size)) &&
    cs.all (fun c => bs.any (fun b => decide (b.limit≤c.limit) &&
      decide (((touched m b).map (site v)).Perm (touched n c))))

theorem fits_of_colors {v m n bs cs lab} (ok : coverColors v m n bs cs=true)
    (fit : siteFits m bs (labAt v lab)=true) : siteFits n cs lab=true := by
  obtain ⟨bounds,all⟩ := Bool.and_eq_true_iff.mp ok
  apply List.all_eq_true.mpr
  intro c hc
  obtain ⟨b,hb,test⟩ := List.any_eq_true.mp (List.all_eq_true.mp all c hc)
  obtain ⟨lim,perm⟩ := Bool.and_eq_true_iff.mp test
  have h := of_decide_eq_true (List.all_eq_true.mp fit b hb)
  change (((touched m b).map (fun i => (labAt v lab)[i]!)).eraseDups.length)≤b.limit at h
  apply decide_eq_true
  change (((touched n c).map (fun i => lab[i]!)).eraseDups.length)≤c.limit
  have same := (of_decide_eq_true perm).map (fun i => lab[i]!)
  have read : (touched m b).map (fun i => (labAt v lab)[i]!)=((touched m b).map (site v)).map (fun i => lab[i]!) := by
    rw [List.map_map]
    apply List.map_congr_left
    intro i hi
    exact lab_at _ _ (of_decide_eq_true (List.all_eq_true.mp bounds i (List.mem_filter.mp hi).1))
  rw [read,clean_length] at h
  rw [clean_length,←List.toFinset_eq_of_perm _ _ same]
  exact h.trans (of_decide_eq_true lim)

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.colors_of_pick
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.fits_of_colors
