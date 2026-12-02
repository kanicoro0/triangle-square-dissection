import PolygonDissection.ExteriorJoinedDegrees
import PolygonDissection.ExteriorSpliceNames

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafActualVD LeafRealPieces LeafActualPairing LeafGeometricPairing LeafPairTransport ExteriorZeroLeaves
open scoped Classical
noncomputable section
set_option maxHeartbeats 1000000

private theorem separated_ends {a b c : Plane} (fwd : Forward a b c) (ne : a≠b) : a≠c := by
  intro eq
  have h := (fwd.middle ne).1
  rw [←eq,segment_same] at h
  exact ne (Set.mem_singleton_iff.mp h).symm

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "L" => LeafPairTransport.Leaf (I T S)

structure ActualFour (kind : JoinCut) where
  z : Fin 4 → V
  disk : ∀ i, (z i).val.1=(z 1).val.1
  ne : (z 0).val.2≠(z 1).val.2
  first : Forward (z 0).val.2 (z 1).val.2 (z 2).val.2
  second : Forward (z 1).val.2 (z 2).val.2 (z 3).val.2
  arms : Fin 4 → L
  read : ∀ j, (vertex T S ((arms j).val,false),vertex T S ((arms j).val,true))=(z (kind.ends j).1,z (kind.ends j).2)

theorem Assembly.splice_four {m X real kind} (A : Assembly f t s m X real) (lo : 2 ≤ m.groups)
    (j k : Fin m.vertices.size) (a : ActualFour f t s kind)
    (leftStop : A.placed.name j=a.z 1) (rightStop : A.placed.name k=a.z 2) :
    let stops := [j.val,k.val]
    ∃ (l r : Option Nat) (n : Model), (∀ i, l=some i → endpoint m stops i=true) ∧
      (∀ i, r=some i → endpoint m stops i=true) ∧ addRun m stops l r kind.mask=some n ∧
      Nonempty (Assembly f t s n _ (Sum.elim real a.arms)) := by
  let c (v : ↥V) := v.val.2
  have n12 := (a.first.middle a.ne).2
  have n02 := separated_ends a.first a.ne
  have n23 := (a.second.middle n12).2
  have n13 := separated_ends a.second n12
  have n03 := (four_lengths a.first a.second a.ne).1
  obtain ⟨gx,gz⟩ := joined_degrees T S f (fun _ => rfl) kind a.z (fun r => (a.arms r).val) a.read a.first a.second
  have skip (p : Fin m.vertices.size) (h : p.val∈[j.val,k.val]) : A.placed.name p≠a.z 0 ∧ A.placed.name p≠a.z 3 := by
    rcases List.mem_cons.mp h with atJ|atK
    · obtain rfl : p=j := Fin.ext atJ
      rw [leftStop]
      exact ⟨fun h => a.ne (congrArg c h.symm),fun h => n13 (congrArg c h)⟩
    · obtain rfl : p=k := Fin.ext (List.mem_singleton.mp atK)
      rw [rightStop]
      exact ⟨fun h => n02 (congrArg c h.symm),fun h => n23 (congrArg c h)⟩
  have disk : (realSite f t s (A.placed.name j)).disk=(a.z 1).val.1 := congrArg (fun w : ↥V => w.val.1) leftStop
  obtain ⟨l,r,allowL,allowR,apart,placed,keep,⟨i₀,v₀,h₀⟩,i₃,v₃,h₃⟩ := A.placed.ends_for_stops j [k.val]
    (a.z 0) (a.z 3) (fun h => n03 (congrArg c h)) ((a.disk 0).trans disk.symm) ((a.disk 3).trans disk.symm) gx gz skip
  obtain ⟨i₁,v₁,h₁⟩ := keep j
  obtain ⟨i₂,v₂,h₂⟩ := keep k
  let left := addEndpoint m.vertices m.vertices[j.val]!.disk l
  let right := addEndpoint left.1 m.vertices[j.val]!.disk r
  let nums : Fin 4 → Nat := ![left.2,j.val,k.val,right.2]
  let es := fourEdges kind m.groups (nums 0) (nums 1) (nums 2) (nums 3)
  let n : Model := ⟨right.1,m.leaves++es,m.groups+1⟩
  have names (i : Fin 4) : ∃ b : Fin n.vertices.size, b.val=nums i ∧ placed.name b=a.z i := by
    fin_cases i
    · exact ⟨i₀,v₀,h₀⟩
    · exact ⟨i₁,v₁,h₁.trans leftStop⟩
    · exact ⟨i₂,v₂,h₂.trans rightStop⟩
    · exact ⟨i₃,v₃,h₃⟩
  have pieces (p : Nat → V) (h : ∀ i : Fin n.vertices.size, p i=placed.name i) :
      Nonempty (LeafList f t s p n.vertices.size es (Fin 4) a.arms) ∧
      InnerFacts m.groups (fun k => (p k).val) es := by
    have bounds (i) : nums i<n.vertices.size := by obtain ⟨b,id,_⟩ := names i; exact id ▸ b.isLt
    have pin (i) : p (nums i)=a.z i := by obtain ⟨b,id,hs⟩ := names i; exact (congrArg p id.symm).trans ((h b).trans hs)
    have loc (i) : (p (nums i)).val=((a.z 1).val.1,(a.z i).val.2) :=
      (congrArg Subtype.val (pin i)).trans (Prod.ext (a.disk i) rfl)
    exact ⟨⟨LeafList.four f t s p n.vertices.size m.groups kind nums a.z a.arms bounds pin a.read⟩,
      joined_rows kind (loc 0) (loc 1) (loc 2) (loc 3) a.first a.second a.ne⟩
  obtain ⟨B,_⟩ := A.extend f t s (n:=n) placed keep es rfl rfl lo a.arms pieces
  exact ⟨l,r,n,allowL,allowR,joined_add m _ _ l r kind apart,⟨B⟩⟩
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.Assembly.splice_four
