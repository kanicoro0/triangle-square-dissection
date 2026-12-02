import PolygonDissection.ExteriorPositiveCases
import PolygonDissection.ExteriorSingleProfile
import PolygonDissection.ExteriorAcrossDiagram
import PolygonDissection.ExteriorSameSquare
import PolygonDissection.ExteriorDiagramChords

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafSingleFlatLine LeafRigidOrientation ExteriorBlockPhase ExteriorChordWinding
noncomputable section
set_option maxRecDepth 14000
set_option maxHeartbeats 900000

/-- The orientation order is chosen before either disk is indexed.
Every leaf, row, and point below refers to precisely these placements. -/
theorem positive_diagram {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (mirror : Bool) (order : (∀ i, decide (orientation (f i)≠1)=mirror) ∨ Mixed f mirror) :
    ∃ n, 0<n ∧ n≤2 ∧ DiagramAt f t s n := by
  rcases positive_cases f t s hp ct cs dt ds mirror order with h|⟨a,b⟩|⟨a,b⟩
  · exact ⟨1,by decide,by decide,one_pass_diagram f t s hp ct cs dt ds h⟩
  · exact ⟨2,by decide,by decide,across_diagram f t s hp ct cs dt ds a b⟩
  · exact ⟨2,by decide,by decide,square_two_diagram f t s hp ct cs dt ds a b⟩

/-- For the geometric implication only the finite anchor ban is needed. -/
theorem real_supply_of_anchor (reject : ∀ n i k m, 0<n → n≤2 → lookup n i k=some m →
    distinctChords m=true → ¬Candidate m .anchor) : RealSupply := by
  intro h
  obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,mirror,order⟩ := ordered_placements h
  obtain ⟨n,hn,hb,i,k,m,idx,D,w,rows⟩ := positive_diagram f t s hp ct cs dt ds mirror order
  obtain ⟨r⟩ := D.read_table f t s hp ct cs dt ds n i k hb idx w rows mirror order
    (reject n i k m hn hb idx (D.distinct_chords f t s hp ct cs dt ds))
  exact ⟨P,f,t,s,hp,ct,cs,dt,ds,⟨r.val⟩⟩

/-- Sufficient finite obligation for all three original formulations,
evaluated only at positive passes and models with distinct actual chords. -/
theorem original_of_positive_chords (reject : ∀ n i k m, 0<n → n≤2 → lookup n i k=some m →
    distinctChords m=true → ∀ b∈bansFor m, ¬Candidate m b) :
    simpleGoal ∧ generalSimpleGoal ∧ ProblemArea.measureGeneralGoal SimplePolygon := by
  have norm : simpleGoal := by
    intro h
    obtain ⟨P,f,t,s,hp,ct,cs,dt,ds,mirror,order⟩ := ordered_placements h
    obtain ⟨n,hn,hb,i,k,m,idx,D,w,rows⟩ := positive_diagram f t s hp ct cs dt ds mirror order
    have excl := reject n i k m hn hb idx (D.distinct_chords f t s hp ct cs dt ds)
    obtain ⟨⟨r,same⟩⟩ := D.read_table f t s hp ct cs dt ds n i k hb idx w rows mirror order
      (excl _ (by simp [bansFor]))
    subst m
    exact matched_area_false f t s hp ct cs dt ds excl r.cover r.pairing r.lengths r.sites
      r.groups r.bounds r.flip r.x r.paths r.tri r.sq r.pt r.px
  have gen := ProblemNormalization.general_of_simple norm
  exact ⟨norm,gen,(ProblemArea.generalGoal_iff_measureGeneralGoal _).mp gen⟩

theorem original_of_finite (finite : FiniteSupply) :
    simpleGoal ∧ generalSimpleGoal ∧ ProblemArea.measureGeneralGoal SimplePolygon :=
  original_of_positive_chords (fun n i k m _ hb idx _ => finite n i k m hb idx)

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.positive_diagram
#print axioms PolygonDissection.ExteriorPortWords.Search.real_supply_of_anchor
#print axioms PolygonDissection.ExteriorPortWords.Search.original_of_positive_chords
#print axioms PolygonDissection.ExteriorPortWords.Search.original_of_finite
