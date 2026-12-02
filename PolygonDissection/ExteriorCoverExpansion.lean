import PolygonDissection.ExteriorPartitionPullback
import PolygonDissection.ExteriorPartitionFacts
import PolygonDissection.ExteriorAdmittedBlock

namespace PolygonDissection.ExteriorPortWords.Search
open Renamed SiteFixed
open private bit select_bits from PolygonDissection.ExteriorPartitionPullback
open private nonzero_hit from PolygonDissection.ExteriorWitnessOrder

/-- A section on sites and a retraction on blocks. The two models may
have different numbers of vertices. Only admitted source blocks are tested. -/
structure CoverExpansion (m n : Model) extends PartitionPull m n where
  owner : Sites
  sourceSize : data.sites.size=m.vertices.size
  targetSize : owner.size=n.vertices.size
  fuel : m.vertices.size≤n.vertices.size
  width : m.leaves.length=n.leaves.length
  ownerBound : ∀ i<n.vertices.size, site owner i<m.vertices.size
  sectionAt : ∀ i<m.vertices.size, site data.sites i<n.vertices.size ∧ site owner (site data.sites i)=i
  admitted : ∀ b, blockAt m b.bits=some b →
    blockAt n (PartitionPull.block n owner b).bits=some (PartitionPull.block n owner b) ∧
    (PartitionPull.block n owner b).cut=b.cut

namespace CoverExpansion

private theorem hits {m n} (d : CoverExpansion m n) (b : Block) (j : Nat) :
    hit (PartitionPull.block n d.owner b) j ↔ j<n.vertices.size ∧ hit b (site d.owner j) := by
  simp only [hit,PartitionPull.block,select_bits,List.mem_range,d.targetSize]

private theorem back {m n} (d : CoverExpansion m n) {b : Block} (adm : blockAt m b.bits=some b) :
    PartitionPull.block m d.data.sites (PartitionPull.block n d.owner b)=b := by
  have rb := read_block adm
  have eq : (PartitionPull.block m d.data.sites (PartitionPull.block n d.owner b)).bits=b.bits := by
    apply Nat.eq_of_testBit_eq; intro i
    apply Bool.eq_iff_iff.mpr
    have start : (PartitionPull.block m d.data.sites (PartitionPull.block n d.owner b)).bits.testBit i=true ↔
        i∈List.range d.data.sites.size ∧ (PartitionPull.block n d.owner b).bits.testBit (site d.data.sites i)=true :=
      select_bits .. 
    rw [start]
    rw [List.mem_range,d.sourceSize]
    change (i<m.vertices.size ∧ hit (PartitionPull.block n d.owner b) (site d.data.sites i)) ↔ _
    rw [hits]
    constructor
    · rintro ⟨hi,_,yes⟩
      rwa [(d.sectionAt _ hi).2] at yes
    · intro yes
      have hi := rb.2.1 i yes
      exact ⟨hi,(d.sectionAt _ hi).1,(d.sectionAt _ hi).2.symm ▸ yes⟩
  have cut := rb.2.2.2.2.2
  cases b with
  | mk bits limit mask =>
    change _=bits at eq
    exact congrArg₂ (fun x z => Block.mk x limit z) eq ((congrArg (edgeCut m) eq).trans cut.symm)

theorem cover {m n} (d : CoverExpansion m n) {bs}
    (co : Cover m m.vertices.size (fullMask m.vertices.size) [] bs) :
    ∃ cs, Cover n n.vertices.size (fullMask n.vertices.size) [] cs ∧
      fixedRows m n d.data.sites d.used bs cs=true := by
  obtain ⟨xs,perm,F,b,hb,rank⟩ := actual_partition co
  let f := PartitionPull.block n d.owner
  let ys := xs.map f
  have active {a} (ha : a∈xs) : ∃ i, hit (f a) i := by
    obtain ⟨i,hi⟩ := nonzero_hit (F.nonzero a ha)
    have bound := (read_block (F.admitted a ha)).2.1 i hi
    exact ⟨_,(d.hits ..).mpr ⟨(d.sectionAt _ bound).1,(d.sectionAt _ bound).2.symm ▸ hi⟩⟩
  have sep : ys.Pairwise (fun a c => ∀ i, hit a i → ¬hit c i) := by
    apply List.pairwise_map.mpr
    apply F.disjoint.imp
    intro a c dis i ha hc
    have h := congrArg (fun v : Nat => v.testBit (site d.owner i)) dis
    have va : a.bits.testBit (site d.owner i)=true := ((d.hits ..).mp ha).2
    have vc : c.bits.testBit (site d.owner i)=true := ((d.hits ..).mp hc).2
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
    simpa only [f,(d.admitted a (F.admitted a ha)).2,(d.admitted c (F.admitted c hc)).2,←d.width] using yes
  have whole : unionMask ys=fullMask n.vertices.size := by
    apply Nat.eq_of_testBit_eq; intro i; apply Bool.eq_iff_iff.mpr
    rw [union_hit,fullMask,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
    constructor
    · rintro ⟨_,hy,hi⟩
      obtain ⟨c,_,rfl⟩ := List.mem_map.mp hy
      exact ((d.hits ..).mp hi).1
    · intro hi
      have total : (unionMask xs).testBit (site d.owner i)=true := by
        rw [F.union_eq,fullMask,Nat.testBit_two_pow_sub_one]
        exact decide_eq_true (d.ownerBound _ hi)
      obtain ⟨a,ha,h⟩ := (union_hit ..).mp total
      exact ⟨_,List.mem_map_of_mem ha,(d.hits ..).mpr ⟨hi,h⟩⟩
  have symD : Symmetric (fun a c : Block => ∀ i, hit a i → ¬hit c i) := fun {_ _} h i x y => h i y x
  have symE : Symmetric (fun a c : Block => evenBits n.leaves.length (a.cut &&& c.cut)=true) :=
    fun {a c} h => by change evenBits n.leaves.length (c.cut &&& a.cut)=true; rwa [Nat.and_comm]
  obtain ⟨cs,p,valid⟩ := cover_of_disjoint n ys n.vertices.size
    (by simpa [ys] using F.bound.trans d.fuel) nd (fun _ => nz)
    (by rintro _ hy; obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hy; exact (d.admitted _ (F.admitted _ ha)).1)
    (fun _ ha _ hc ne => List.Pairwise.forall symD sep ha hc ne)
    (fun _ ha _ hc ne => List.Pairwise.forall symE even ha hc ne)
    ⟨f b,List.mem_map_of_mem hb,rank⟩
  refine ⟨cs,whole ▸ valid,d.toPartitionPull.rows ?_⟩
  have eq : ys.map (PartitionPull.block m d.data.sites)=xs := by
    rw [show ys=xs.map f from rfl,List.map_map]
    exact (List.map_congr_left (g:=id) (fun a ha => d.back (F.admitted a ha))).trans (List.map_id xs)
  exact (p.map _).trans (eq ▸ perm.symm)

theorem excludes {m n} (d : CoverExpansion m n) (target : ∀ b∈bansFor n, ¬Candidate n b)
    {b} (hb : b∈bansFor m) : ¬Candidate m b := by
  rintro ⟨bs,ps,co,pa,len,sites⟩
  obtain ⟨cs,valid,rows⟩ := d.cover co
  apply fixed_all d.geom d.rules (fixedTest_of_rows d.geom d.endsOK rows) _ b hb ps pa len sites
  exact fun c hc qs pairs metric law => target c hc ⟨cs,qs,valid,pairs,metric,law⟩

end CoverExpansion
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverExpansion.excludes
