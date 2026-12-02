import PolygonDissection.ExteriorFixedLinks

namespace PolygonDissection.ExteriorPortWords.Search.SiteFixed

def ends (m : Model) := m.leaves.flatMap (fun e => [e.start,e.finish])

private theorem site_rows {m n : Model} (perm : (ends m).Perm (ends n)) (bs : List Block)
    (lab : Array Nat) (fit : siteFits m bs lab=true) : siteFits n (bs.map (block n)) lab=true := by
  apply List.all_eq_true.mpr
  intro c hc
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hc
  have h := of_decide_eq_true (List.all_eq_true.mp fit b hb)
  apply decide_eq_true
  change (((ends n).filter (b.bits.testBit ·)).map (fun i => lab[i]!)).eraseDups.length ≤ b.limit
  change (((ends m).filter (b.bits.testBit ·)).map (fun i => lab[i]!)).eraseDups.length ≤ b.limit at h
  rw [clean_length] at h ⊢
  have same := (perm.filter (b.bits.testBit ·)).map (fun i => lab[i]!)
  have sets := List.toFinset_eq_of_perm _ _ same
  rwa [← sets]

private theorem normal_cases {p q : Pick} (h : p.normal=q.normal) : p=q ∨ p=q.swap := by
  unfold Pick.normal at h
  split_ifs at h with hp hq hq
  · exact Or.inl h
  · exact Or.inr h
  · exact Or.inr (by simpa only [Pick.swap_swap] using congrArg Pick.swap h)
  · exact Or.inl (by simpa only [Pick.swap_swap] using congrArg Pick.swap h)

def bounded (m : Model) (p : Pick) := p.first<p.second ∧ p.second<m.leaves.length

structure MapData where
  leaf : Nat → Nat
  flip : Nat → Bool
  back : Pick → Pick

def MapData.move (d : MapData) (p : Pick) : Pick :=
  ⟨d.leaf p.first,d.leaf p.second,p.reverse ^^ d.flip p.first ^^ d.flip p.second⟩

/-- Finite local obligations sufficient for one transport direction. Both
orientations of each destination pick preserve its actual linked sites. -/
structure Valid (m n : Model) (rule : Ban) (d : MapData) : Prop where
  size : m.vertices.size=n.vertices.size
  blocks : blocksOK m n=true
  positions : ((List.range m.leaves.length).map d.leaf).Perm (List.range n.leaves.length)
  endpoints : (ends m).Perm (ends n)
  recover : ∀ p, bounded m p → d.back (d.move p).normal=p
  pairs : ∀ p, bounded m p → ∀ q, q=d.move p ∨ q=(d.move p).swap →
    (links m p).Perm (links n q) ∧
    (orderOK m [] rule p=true → orderOK n [] rule q=true) ∧
    ∀ y, coeff n y q=coeff m y p

theorem transport {m n rule d} (v : Valid m n rule d) (candidate : Candidate m rule) :
    Candidate n rule := by
  classical
  obtain ⟨bs,ps,co,pa,metric,law⟩ := candidate
  have covered := cover v.blocks co (by simp)
  rw [v.size] at covered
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
    rw [h]; exact (ex.map d.leaf).trans v.positions
  obtain ⟨qs,pa',equiv⟩ := pairing_reorder n (bs.map (block n)) rule n.leaves.length (List.range n.leaves.length)
    (ps.map d.move) [] (by simp) List.nodup_range ex' (by
      intro q hq
      obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hq
      have checked (q) (hq : q=d.move p ∨ q=(d.move p).swap) :=
        order_of_links (v.pairs p (bound p hp) q hq).1 (v.pairs p (bound p hp) q hq).2.1 (valid p hp)
      exact ⟨checked _ (Or.inl rfl),checked _ (Or.inr rfl)⟩)
  simp only [List.append_nil] at pa'
  let read (q : Pick) := d.back q.normal
  have pair {q} (hq : q∈qs) : read q∈ps ∧ (q=d.move (read q) ∨ q=(d.move (read q)).swap) := by
    have hm := equiv.mem_iff.mp (List.mem_map_of_mem (f:=Pick.normal) hq)
    obtain ⟨_,hz,hn⟩ := List.mem_map.mp hm
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hz
    have fromQ : read q=p := by change d.back q.normal=p; rw [← hn,v.recover _ (bound _ hp)]
    rw [fromQ]
    exact ⟨hp,normal_cases hn.symm⟩
  have repr : (qs.map read).Perm ps := by
    have h := equiv.map d.back
    simp only [List.map_map] at h
    have eq : ps.map ((d.back ∘ Pick.normal) ∘ d.move)=ps := by
      conv_rhs => rw [←List.map_id ps]
      apply List.map_congr_left
      intro p hp; exact v.recover _ (bound p hp)
    change (qs.map read).Perm (ps.map ((d.back ∘ Pick.normal) ∘ d.move)) at h
    rwa [eq] at h
  refine ⟨_,qs,covered,pa',?_,?_⟩
  · obtain ⟨a,L,lo,hi,pos,rows⟩ := metric
    refine ⟨a,L ∘ read,lo,hi,fun q hq => pos _ (pair hq).1,?_⟩
    intro y
    rw [← rows y]
    have perm := repr.map (fun p => (coeff m y p:ℝ)*L p)
    rw [← perm.sum_eq,List.map_map]
    apply congrArg List.sum
    apply List.map_congr_left
    intro q hq
    rw [(v.pairs _ (bound _ (pair hq).1) q (pair hq).2).2.2 y]; rfl
  · intro lab inv
    apply site_rows v.endpoints bs lab (law lab ?_)
    apply (invariant_iff ..).mpr
    intro p hp e he
    obtain ⟨q,hq,eq⟩ := List.mem_map.mp (repr.mem_iff.mpr hp)
    subst p
    exact (invariant_iff ..).mp inv q hq e ((v.pairs _ (bound _ (pair hq).1) q (pair hq).2).1.mem_iff.mp he)

end PolygonDissection.ExteriorPortWords.Search.SiteFixed
#print axioms PolygonDissection.ExteriorPortWords.Search.SiteFixed.transport
