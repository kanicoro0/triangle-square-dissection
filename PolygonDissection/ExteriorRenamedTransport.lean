import PolygonDissection.ExteriorRenamedRows
import PolygonDissection.ExteriorRenamedSites
import PolygonDissection.ExteriorCoverReplay
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open SiteFixed
open private normal_cases from PolygonDissection.ExteriorFixedTransport

/-- Reorder an image of a complete original matching. The return map on
normalized picks identifies precisely which positive length is reused. -/
theorem reindex {m n : Model} {b b' : Ban} {bs cs ps} (d : MapData)
    (pa : Pairing m bs b m.leaves.length (List.range m.leaves.length) [] ps)
    (positions : ((List.range m.leaves.length).map d.leaf).Perm (List.range n.leaves.length))
    (back : ∀ p, bounded m p → d.back (d.move p).normal=p)
    (legal : ∀ p, bounded m p → orderOK m bs b p=true → ∀ q, q=d.move p ∨ q=(d.move p).swap →
      orderOK n cs b' q=true) :
    ∃ qs, Pairing n cs b' n.leaves.length (List.range n.leaves.length) [] qs ∧
      (qs.map (fun q => d.back q.normal)).Perm ps ∧
      ∀ q∈qs, let p := d.back q.normal
        bounded m p ∧ (q=d.move p ∨ q=(d.move p).swap) := by
  obtain ⟨added,he,ex,valid⟩ := pairing_picks pa
  simp only [List.append_nil] at he
  subst added
  have bound (p) (hp : p∈ps) : bounded m p :=
    ⟨pairing_increasing pa List.pairwise_lt_range (by simp) p hp,
      List.mem_range.mp (ex.mem_iff.mp (List.mem_flatMap.mpr ⟨p,hp,by simp [Pick.ends]⟩))⟩
  have ex' : ((ps.map d.move).flatMap Pick.ends).Perm (List.range n.leaves.length) := by
    have h : (ps.map d.move).flatMap Pick.ends=(ps.flatMap Pick.ends).map d.leaf := by
      clear * - ps d
      induction ps with
      | nil => rfl
      | cons a l ih => simp [Pick.ends,MapData.move,List.flatMap_cons] at ih ⊢; exact ih
    rw [h]; exact (ex.map d.leaf).trans positions
  obtain ⟨qs,pa',equiv⟩ := pairing_reorder n cs b' n.leaves.length (List.range n.leaves.length)
    (ps.map d.move) [] (by simp) List.nodup_range ex' (by
      intro q hq
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hq
      have f := legal p (bound p hp) (valid p hp)
      exact ⟨f _ (Or.inl rfl),f _ (Or.inr rfl)⟩)
  refine ⟨qs,by simpa using pa',?_,?_⟩
  · have h := equiv.map d.back
    simp only [List.map_map] at h
    have eq : ps.map ((d.back ∘ Pick.normal) ∘ d.move)=ps := by
      conv_rhs => rw [←List.map_id ps]
      apply List.map_congr_left
      intro p hp; exact back _ (bound p hp)
    change (qs.map (fun q => d.back q.normal)).Perm (ps.map ((d.back ∘ Pick.normal) ∘ d.move)) at h
    rwa [eq] at h
  · intro q hq
    have hm := equiv.mem_iff.mp (List.mem_map_of_mem (f:=Pick.normal) hq)
    obtain ⟨_,hz,hn⟩ := List.mem_map.mp hm
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hz
    have old : d.back q.normal=p := by rw [←hn,back _ (bound _ hp)]
    dsimp only; rw [old]
    exact ⟨bound p hp,normal_cases hn.symm⟩

theorem transport {m n : Model} {rule target : Ban} (d : MapData) (v : Sites) (r : Rows)
    (positions : ((List.range m.leaves.length).map d.leaf).Perm (List.range n.leaves.length))
    (back : ∀ p, bounded m p → d.back (d.move p).normal=p)
    (tri : span r [0,1,2]=true) (sq : span r [3,4,5,6]=true)
    (pairs : ∀ p, bounded m p → ∀ q, q=d.move p ∨ q=(d.move p).swap →
      linkTest v m n p q=true ∧ ∀ y, coeff n y q=coeff m (pull r y) p)
    (covers : ∀ bs, Cover m m.vertices.size (fullMask m.vertices.size) [] bs →
      ∃ cs, Cover n n.vertices.size (fullMask n.vertices.size) [] cs ∧
        coverColors v m n bs cs=true ∧
        ∀ p, bounded m p → orderOK m bs rule p=true → ∀ q, q=d.move p ∨ q=(d.move p).swap → orderOK n cs target q=true)
    (source : Candidate m rule) : Candidate n target := by
  obtain ⟨bs,ps,co,pa,metric,law⟩ := source
  obtain ⟨cs,cover,colors,legal⟩ := covers bs co
  obtain ⟨qs,pa',perm,pair⟩ := reindex d pa positions back legal
  let old (q : Pick) := d.back q.normal
  have mem {q} (hq : q∈qs) : old q∈ps := perm.mem_iff.mp (List.mem_map_of_mem hq)
  refine ⟨cs,qs,cover,pa',?_,?_⟩
  · obtain ⟨a,L,lo,hi,pos,rows⟩ := metric
    refine ⟨a,L ∘ old,lo,hi,fun q hq => pos _ (mem hq),?_⟩
    intro y
    have demand := demand_pull tri sq y
    rw [←demand.1,←demand.2,←rows (pull r y)]
    have same := perm.map (fun p => (coeff m (pull r y) p:ℝ)*L p)
    rw [← same.sum_eq,List.map_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro q hq
    rw [(pairs _ (pair q hq).1 q (pair q hq).2).2 y]; rfl
  · intro lab inv
    apply fits_of_colors colors (law (labAt v lab) ?_)
    apply List.all_eq_true.mpr
    intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp (perm.mem_iff.mpr hp)
    exact colors_of_pick (pairs _ (pair q hq).1 q (pair q hq).2).1 inv hq

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.transport
