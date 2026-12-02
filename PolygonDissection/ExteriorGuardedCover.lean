import PolygonDissection.ExteriorCoverExpansion
import Mathlib.Data.Fintype.Card
namespace PolygonDissection.ExteriorPortWords.Search
open Renamed SiteFixed
open private select_bits from PolygonDissection.ExteriorPartitionPullback
open private nonzero_hit from PolygonDissection.ExteriorWitnessOrder

private theorem length_le_sites (ys : List Block) (n : Nat)
    (dis : ys.Pairwise (fun a c => ∀ i, hit a i → ¬hit c i))
    (active : ∀ a∈ys, ∃ i<n, hit a i) : ys.length≤n := by
  classical
  have h (j : Fin ys.length) : ∃ p : Fin n, hit (ys.get j) p := by
    obtain ⟨p,hp,yes⟩ := active _ (List.get_mem ys j)
    exact ⟨⟨p,hp⟩,yes⟩
  let f (j : Fin ys.length) := (h j).choose
  have yes (j : Fin ys.length) : hit (ys.get j) (f j) := (h j).choose_spec
  have inj : Function.Injective f := by
    intro i j eq
    rcases lt_trichotomy i j with lt|rfl|gt
    · exact False.elim ((List.Sorted.rel_get_of_lt dis lt) _ (yes i) (eq.symm ▸ yes j))
    · rfl
    · exact False.elim ((List.Sorted.rel_get_of_lt dis gt) _ (yes j) (eq ▸ yes i))
  simpa using Fintype.card_le_of_injective f inj

/-- A possibly noninjective map may collapse sites if every block of
the particular input cover is saturated on its fibers. -/
theorem PartitionPull.cover_of_guard {m n} (d : PartitionPull m n) (owner : Sites)
    (size : owner.size=n.vertices.size) (ownerBound : ∀ i<n.vertices.size, site owner i<m.vertices.size)
    (width : m.leaves.length=n.leaves.length) {guard : Block → Prop}
    (back : ∀ b, blockAt m b.bits=some b → guard b →
      PartitionPull.block m d.data.sites (PartitionPull.block n owner b)=b)
    (rows : ∀ b, blockAt m b.bits=some b → guard b →
      blockAt n (PartitionPull.block n owner b).bits=some (PartitionPull.block n owner b) ∧
      (PartitionPull.block n owner b).cut=b.cut)
    {bs} (co : Cover m m.vertices.size (fullMask m.vertices.size) [] bs)
    (same : ∀ b∈bs, guard b) :
    ∃ cs, Cover n n.vertices.size (fullMask n.vertices.size) [] cs ∧
      fixedRows m n d.data.sites d.used bs cs=true := by
  have hits (b : Block) (j : Nat) : hit (PartitionPull.block n owner b) j ↔
      j<n.vertices.size ∧ hit b (site owner j) := by
    simp only [hit,PartitionPull.block,select_bits,List.mem_range,size]
  obtain ⟨xs,perm,F,b,hb,rank⟩ := actual_partition co
  have sat (b) (hb : b∈xs) := same b (perm.mem_iff.mpr hb)
  let f := PartitionPull.block n owner
  let ys := xs.map f
  have active {a} (ha : a∈xs) : ∃ i, hit (f a) i := by
    obtain ⟨i,hi⟩ := nonzero_hit (F.nonzero a ha)
    have eq := back a (F.admitted a ha) (sat a ha)
    have v : (PartitionPull.block m d.data.sites (f a)).bits.testBit i=true := eq.symm ▸ hi
    exact ⟨_,((select_bits ..).mp v).2⟩
  have sep : ys.Pairwise (fun a c => ∀ i, hit a i → ¬hit c i) := by
    apply List.pairwise_map.mpr
    apply F.disjoint.imp
    intro a c dis i ha hc
    have h := congrArg (fun v : Nat => v.testBit (site owner i)) dis
    have va : a.bits.testBit (site owner i)=true := ((hits ..).mp ha).2
    have vc : c.bits.testBit (site owner i)=true := ((hits ..).mp hc).2
    simp [Nat.testBit_and,va,vc] at h
  have nz {a} (ha : a∈ys) : a.bits≠0 := by
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp ha
    obtain ⟨i,yes⟩ := active hc
    intro no; simp [hit,no] at yes
  have nd : ys.Nodup := sep.imp_of_mem (fun {a c} ha _ dis eq => by
    subst c
    obtain ⟨i,hi⟩ := nonzero_hit (nz ha)
    exact dis i hi hi)
  have even : ys.Pairwise (fun a c => evenBits n.leaves.length (a.cut &&& c.cut)=true) := by
    apply List.pairwise_map.mpr
    apply F.even.imp_of_mem
    intro a c ha hc yes
    simpa only [f,(rows a (F.admitted a ha) (sat a ha)).2,(rows c (F.admitted c hc) (sat c hc)).2,←width] using yes
  have whole : unionMask ys=fullMask n.vertices.size := by
    apply Nat.eq_of_testBit_eq; intro i; apply Bool.eq_iff_iff.mpr
    rw [union_hit,fullMask,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
    constructor
    · rintro ⟨_,hy,hi⟩
      obtain ⟨c,_,rfl⟩ := List.mem_map.mp hy
      exact ((hits ..).mp hi).1
    · intro hi
      have total : (unionMask xs).testBit (site owner i)=true := by
        rw [F.union_eq,fullMask,Nat.testBit_two_pow_sub_one]
        exact decide_eq_true (ownerBound _ hi)
      obtain ⟨a,ha,h⟩ := (union_hit ..).mp total
      exact ⟨_,List.mem_map_of_mem ha,(hits ..).mpr ⟨hi,h⟩⟩
  have symD : Symmetric (fun a c : Block => ∀ i, hit a i → ¬hit c i) := fun {_ _} h i x y => h i y x
  have symE : Symmetric (fun a c : Block => evenBits n.leaves.length (a.cut &&& c.cut)=true) :=
    fun {a c} h => by change evenBits n.leaves.length (c.cut &&& a.cut)=true; rwa [Nat.and_comm]
  obtain ⟨cs,p,valid⟩ := cover_of_disjoint n ys n.vertices.size
    (length_le_sites ys n.vertices.size sep (by
      intro z hz
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hz
      obtain ⟨i,hi⟩ := active ha
      exact ⟨i,((hits ..).mp hi).1,hi⟩)) nd (fun _ => nz)
    (by rintro _ hy; obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hy; exact (rows _ (F.admitted _ ha) (sat _ ha)).1)
    (fun _ ha _ hc ne => List.Pairwise.forall symD sep ha hc ne)
    (fun _ ha _ hc ne => List.Pairwise.forall symE even ha hc ne)
    ⟨f b,List.mem_map_of_mem hb,rank⟩
  refine ⟨cs,whole ▸ valid,d.rows ?_⟩
  have eq : ys.map (PartitionPull.block m d.data.sites)=xs := by
    rw [show ys=xs.map f from rfl,List.map_map]
    exact (List.map_congr_left (g:=id) (fun a ha => back a (F.admitted a ha) (sat a ha))).trans (List.map_id xs)
  exact (p.map _).trans (eq ▸ perm.symm)


theorem saturated_of_shared {m : Model} {bs} (co : Cover m m.vertices.size (fullMask m.vertices.size) [] bs)
    {b : Block} (hb : b∈bs) {i j} (hi : hit b i) (hj : hit b j) :
    ∀ c∈bs, c.bits.testBit i=c.bits.testBit j := by
  obtain ⟨xs,p,F,_⟩ := actual_partition co
  intro c hc
  by_cases eq : c=b
  · subst c; exact hi.trans hj.symm
  have dis := List.Pairwise.forall (R:=fun a c : Block => a.bits &&& c.bits=0)
    (fun {_ _} h => (Nat.and_comm ..).trans h) F.disjoint (p.mem_iff.mp hc) (p.mem_iff.mp hb) eq
  have no (k) (yes : hit b k) : c.bits.testBit k=false := by
    change b.bits.testBit k=true at yes
    have h := congrArg (fun x : Nat => x.testBit k) dis
    simpa only [Nat.testBit_and,yes,Bool.and_true,Nat.zero_testBit] using h
  exact (no i hi).trans (no j hj).symm

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.PartitionPull.cover_of_guard
#print axioms PolygonDissection.ExteriorPortWords.Search.saturated_of_shared
