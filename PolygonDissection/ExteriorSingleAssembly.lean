import PolygonDissection.ExteriorSingleRows
import PolygonDissection.ExteriorSpliceNames

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafSingleFlatLine
open LeafActualVD LeafRealPieces LeafRawDemand LeafActualPairing LeafGeometricPairing LeafPairTransport
open ExteriorZeroLeaves ExteriorChordWinding
open scoped Classical
noncomputable section
set_option maxHeartbeats 700000
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "L" => LeafPairTransport.Leaf (I T S)

/-- Insert an actual three-edge star. The two end options depend on
the current name embedding, so a later star may reuse an earlier endpoint. -/
theorem Assembly.single {m X real} (A : Assembly f t s m X real)
    (glo : 2 ≤ m.groups) (stop : Fin m.vertices.size)
    (x z : V) (arms : Fin 3 → L)
    (readArms : ∀ j, (vertex T S ((arms j).val,false),vertex T S ((arms j).val,true))=
      ![(x,z),(A.placed.name stop,x),(z,A.placed.name stop)] j)
    (dx : x.val.1=(A.placed.name stop).val.1) (dz : z.val.1=(A.placed.name stop).val.1)
    (degX : 2 ≤ (realSite f t s x).degree) (degZ : 2 ≤ (realSite f t s z).degree)
    (ne : x.val.2≠(A.placed.name stop).val.2)
    (fw : Forward x.val.2 (A.placed.name stop).val.2 z.val.2) :
    ∃ (l r : Option Nat) (n : Model),
      (∀ i, l=some i → endpoint m [stop.val] i=true) ∧
      (∀ i, r=some i → endpoint m [stop.val] i=true) ∧
      addRun m [stop.val] l r 0=some n ∧ n.groups=m.groups+1 ∧
      ∃ B : Assembly f t s n _ (Sum.elim real arms),
        ∀ i : Fin m.vertices.size, ∃ j, j.val=i.val ∧ B.placed.name j=A.placed.name i := by
  let y := A.placed.name stop
  have nxz : x≠z := by
    intro eq
    have h := fw.middle ne
    rw [←eq,segment_same] at h
    exact ne (Set.mem_singleton_iff.mp h.1).symm
  have yz : y.val.2≠z.val.2 := (fw.middle ne).2
  have skip (j : Fin m.vertices.size) (h : j.val∈[stop.val]) : A.placed.name j≠x ∧ A.placed.name j≠z := by
    obtain rfl : j=stop := Fin.ext (List.mem_singleton.mp h)
    exact ⟨fun eq => ne (congrArg (fun v : ↥V => v.val.2) eq.symm),
      fun eq => yz (congrArg (fun v : ↥V => v.val.2) eq)⟩
  obtain ⟨l,r,allowL,allowR,apart,placed,keep,⟨ix,ixv,ixp⟩,iz,izv,izp⟩ :=
    A.placed.ends_for_stops stop [] x z nxz dx dz degX degZ skip
  let left := addEndpoint m.vertices m.vertices[stop.val]!.disk l
  let right := addEndpoint left.1 m.vertices[stop.val]!.disk r
  let es := threeEdges m.groups left.2 stop.val right.2
  let n : Model := ⟨right.1,m.leaves++es,m.groups+1⟩
  have valid : addRun m [stop.val] l r 0=some n := single_add m stop.val l r apart
  obtain ⟨iy,iyv,iyp⟩ := keep stop
  have pieces (p : Nat → V) (read : ∀ i : Fin n.vertices.size, p i=placed.name i) :
      Nonempty (LeafList f t s p n.vertices.size es (Fin 3) arms) ∧
      InnerFacts m.groups (fun k => (p k).val) es := by
    have readAt (j : Fin n.vertices.size) (k : Nat) (h : j.val=k) (w : V) (hw : placed.name j=w) : p k=w :=
      (congrArg p h.symm).trans ((read j).trans hw)
    have px := readAt ix left.2 ixv x ixp
    have py := readAt iy stop.val iyv y iyp
    have pz := readAt iz right.2 izv z izp
    refine ⟨⟨⟨Equiv.refl _,?_,?_⟩⟩,single_rows
      (p:=fun k => (p k).val) (g:=m.groups) (a:=left.2) (b:=stop.val) (c:=right.2)
      (u:=x.val.2) (v:=y.val.2) (w:=z.val.2) (side:=y.val.1)
      ((congrArg Subtype.val px).trans (Prod.ext dx rfl)) (congrArg Subtype.val py)
      ((congrArg Subtype.val pz).trans (Prod.ext dz rfl)) fw ne⟩
    · have bx : left.2<n.vertices.size := ixv ▸ ix.isLt
      have by' : stop.val<n.vertices.size := iyv ▸ iy.isLt
      have bz : right.2<n.vertices.size := izv ▸ iz.isLt
      intro j b
      change Fin 3 at j
      fin_cases j <;> cases b <;> first | exact bx | exact by' | exact bz
    · intro j b
      change Fin 3 at j
      have ends := readArms j
      fin_cases j <;> cases b
      · exact px.trans (congrArg Prod.fst ends).symm
      · exact pz.trans (congrArg Prod.snd ends).symm
      · exact py.trans (congrArg Prod.fst ends).symm
      · exact px.trans (congrArg Prod.snd ends).symm
      · exact pz.trans (congrArg Prod.fst ends).symm
      · exact py.trans (congrArg Prod.snd ends).symm
  refine ⟨l,r,n,allowL,allowR,valid,rfl,?_⟩
  -- Keep the exact new embedding available to read later stop names.
  obtain ⟨B,hB⟩ := A.extend f t s (n:=n) placed keep es rfl rfl glo arms pieces
  exact ⟨B,fun i => by simpa only [hB] using keep i⟩
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.Assembly.single
