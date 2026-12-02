import PolygonDissection.ExteriorPartitionFacts
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open private nonzero_hit from PolygonDissection.ExteriorWitnessOrder
set_option maxHeartbeats 650000

/-- Conditions on individual admissible blocks. The least-site order is
allowed to change, so canonical covers need never correspond step by step. -/
structure BlockMap (m n : Model) where
  sites : Fin m.vertices.size ≃ Fin n.vertices.size
  send : Block → Block
  legal : ∀ b, blockAt m b.bits=some b → blockAt n (send b).bits=some (send b)
  limit : ∀ b, (send b).limit=b.limit
  membership : ∀ b, blockAt m b.bits=some b → ∀ j,
    hit (send b) j ↔ ∃ i : Fin m.vertices.size, (sites i).val=j ∧ hit b i.val
  parity : ∀ b c, blockAt m b.bits=some b → blockAt m c.bits=some c →
    evenBits m.leaves.length (b.cut &&& c.cut)=true →
    evenBits n.leaves.length ((send b).cut &&& (send c).cut)=true

theorem BlockMap.cover {m n} (A : BlockMap m n) {bs}
    (co : Cover m m.vertices.size (fullMask m.vertices.size) [] bs) :
    ∃ cs, cs.Perm (bs.map A.send) ∧ Cover n n.vertices.size (fullMask n.vertices.size) [] cs := by
  obtain ⟨xs,perm,F,b,mem,rank⟩ := actual_partition co
  let ys := xs.map A.send
  have size : m.vertices.size=n.vertices.size := Fin.equiv_iff_eq.mp ⟨A.sites⟩
  have inrange {a i} (ha : a∈xs) (h : hit a i) : i<m.vertices.size := by
    have atI := (union_hit xs i).mpr ⟨a,ha,h⟩
    simpa only [F.union_eq,fullMask,Nat.testBit_two_pow_sub_one,decide_eq_true_eq] using atI
  have forall_at (i : Fin m.vertices.size) : ∃ a∈xs, hit a i := by
    apply (union_hit xs i).mp
    rw [F.union_eq,fullMask,Nat.testBit_two_pow_sub_one]; exact decide_eq_true i.isLt
  have nonzero (a) (ha : a∈ys) : a.bits≠0 := by
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp ha
    obtain ⟨i,atI⟩ := nonzero_hit (F.nonzero c hc)
    let j : Fin m.vertices.size := ⟨i,inrange hc atI⟩
    have yes := (A.membership c (F.admitted c hc) (A.sites j).val).mpr ⟨j,rfl,atI⟩
    intro h; simp [hit,h] at yes
  have sep : ys.Pairwise (fun a c => ∀ j, hit a j → ¬hit c j) := by
    apply List.pairwise_map.mpr
    apply F.disjoint.imp_of_mem
    intro a c ha hc dis j left right
    obtain ⟨i,eq,atI⟩ := (A.membership a (F.admitted a ha) j).mp left
    obtain ⟨k,eq',atK⟩ := (A.membership c (F.admitted c hc) j).mp right
    obtain rfl : i=k := A.sites.injective (Fin.ext (eq.trans eq'.symm))
    have bit := congrArg (fun x : Nat => x.testBit i.val) dis
    simp only [Nat.testBit_and,Nat.zero_testBit,show a.bits.testBit i=true from atI,
      show c.bits.testBit i=true from atK] at bit
    contradiction
  have nd : ys.Nodup := by
    apply sep.imp_of_mem
    intro a c ha _ dis h; subst c
    obtain ⟨i,yes⟩ := nonzero_hit (nonzero a ha)
    exact dis i yes yes
  have ev : ys.Pairwise (fun a c => evenBits n.leaves.length (a.cut &&& c.cut)=true) := by
    apply List.pairwise_map.mpr
    exact F.even.imp_of_mem (fun {a c} ha hc h => A.parity a c (F.admitted _ ha) (F.admitted _ hc) h)
  have whole : unionMask ys=fullMask n.vertices.size := by
    apply Nat.eq_of_testBit_eq; intro j
    apply Bool.eq_iff_iff.mpr
    rw [union_hit,fullMask,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
    constructor
    · rintro ⟨_,hy,hj⟩
      obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hy
      obtain ⟨i,eq,_⟩ := (A.membership c (F.admitted c hc) j).mp hj
      exact eq ▸ (A.sites i).isLt
    · intro hj
      let i := A.sites.symm ⟨j,hj⟩
      obtain ⟨c,hc,atI⟩ := forall_at i
      exact ⟨A.send c,List.mem_map_of_mem hc,(A.membership c (F.admitted c hc) j).mpr
        ⟨i,congrArg Fin.val (A.sites.apply_symm_apply _),atI⟩⟩
  have symD : Symmetric (fun a c : Block => ∀ j, hit a j → ¬hit c j) :=
    fun {_ _} h j x y => h j y x
  have symE : Symmetric (fun a c : Block => evenBits n.leaves.length (a.cut &&& c.cut)=true) :=
    fun {a b} h => by change evenBits n.leaves.length (b.cut &&& a.cut)=true; rwa [Nat.and_comm]
  obtain ⟨cs,per,cover⟩ := cover_of_disjoint n ys n.vertices.size (by simpa [ys,←size] using F.bound) nd
    nonzero (by rintro _ ha; obtain ⟨a,h,rfl⟩ := List.mem_map.mp ha; exact A.legal a (F.admitted a h))
    (fun _ ha _ hc ne => List.Pairwise.forall symD sep ha hc ne)
    (fun _ ha _ hc ne => List.Pairwise.forall symE ev ha hc ne)
    ⟨A.send b,List.mem_map_of_mem mem,by rwa [A.limit]⟩
  rw [whole] at cover
  exact ⟨cs,per.trans (perm.map A.send).symm,cover⟩
end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.BlockMap.cover
