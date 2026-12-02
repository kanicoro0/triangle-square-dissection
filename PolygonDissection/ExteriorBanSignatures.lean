import PolygonDissection.ExteriorRenamedCheck

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open SiteFixed

private def tag : Ban → Leaf → Nat
  | .half, a => if a.group=0 then a.row+1 else 0
  | .anchor, a => if a.group<2 then a.group+1 else 0
  | .cut m, a => (m.testBit a.group).toNat

private def allow : Ban → Nat → Nat → Bool → Bool
  | .half,x,y,z => !(x != 0 && x==y && z)
  | .anchor,x,y,z => !(x != 0 && x==y && !z)
  | .cut _,x,y,_ => x==y

private theorem bare (m : Model) (b : Ban) (p : Pick) :
    orderOK m [] b p=allow b (tag b m.leaves[p.first]!) (tag b m.leaves[p.second]!) p.reverse := by
  unfold orderOK
  generalize m.leaves[p.first]! = a
  generalize m.leaves[p.second]! = t
  cases b with
  | half =>
    by_cases x : a.group=0 <;> by_cases y : t.group=0 <;>
      by_cases r : a.row=t.row <;> cases p.reverse <;> simp [Id.run,allow,tag,x,y,r]
  | anchor =>
    by_cases same : a.group=t.group <;>
      by_cases x : a.group<2 <;> by_cases y : t.group<2 <;> cases p.reverse <;>
      simp_all [Id.run,allow,tag] <;> split_ifs <;> simp_all <;> omega
  | cut k =>
    cases x : k.testBit a.group <;> cases y : k.testBit t.group <;>
      simp [Id.run,allow,tag,x,y]

private abbrev Sig := Nat × Nat × Bool

private def sig (m n : Model) (d : Data) (b c : Ban) (i : Nat) : Sig :=
  (tag b m.leaves[i]!,tag c n.leaves[d.leaves.data.leaf i]!,d.leaves.data.flip i)

private def compatible (b c : Ban) (a t : Sig) (z : Bool) :=
  let rev := z ^^ a.2.2 ^^ t.2.2
  !allow b a.1 t.1 z || (allow c a.2.1 t.2.1 rev && allow c t.2.1 a.2.1 rev)

def banSignatures (m n : Model) (d : Data) :=
  (bansFor m).zipIdx.all fun (b,i) =>
    let c := d.bans[i]!
    let rows := ((List.range m.leaves.length).map (sig m n d b c)).dedup
    (bansFor n).contains c && rows.all (fun a => rows.all (fun t => [false,true].all (compatible b c a t)))

theorem banRows_of_signatures {m n d} (ok : banSignatures m n d=true) : banRows m n d=true := by
  apply List.all_eq_true.mpr
  rintro ⟨b,i⟩ hi
  obtain ⟨valid,all⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp ok _ hi)
  refine Bool.and_eq_true_iff.mpr ⟨valid,List.all_eq_true.mpr ?_⟩
  intro j hj
  apply List.all_eq_true.mpr
  intro k hk
  apply List.all_eq_true.mpr
  intro z hz
  have member (a) (ha : a<m.leaves.length) :=
    List.mem_dedup.mpr (List.mem_map_of_mem (f:=sig m n d b d.bans[i]!) (List.mem_range.mpr ha))
  have h := List.all_eq_true.mp (List.all_eq_true.mp
    (List.all_eq_true.mp all _ (member k (lt_trans (List.mem_range.mp hk) (List.mem_range.mp hj))))
    _ (member j (List.mem_range.mp hj))) z hz
  simpa only [bare,Pick.swap,MapData.move,sig,compatible] using h

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.banRows_of_signatures
