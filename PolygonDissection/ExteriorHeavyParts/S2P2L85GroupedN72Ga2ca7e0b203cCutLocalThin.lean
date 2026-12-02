import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L85Data
import PolygonDissection.ExteriorHeavyParts.S2P2L85GroupedN0G33d8962ae075CutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGT58To82
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGT83To112
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L85G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior72 : List Block := [⟨642,1,2499⟩,⟨18717,1,112371⟩,⟨106560,2,110592⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t72 (fun _ h => h)
def prior73 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨100373,1,185919⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t73 (fun _ h => h)
def prior74 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨100693,1,210687⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t74 (fun _ h => h)
def prior75 : List Block := [⟨642,1,2499⟩,⟨26973,1,186099⟩,⟨98304,2,184320⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t75 (fun _ h => h)
def prior76 : List Block := [⟨642,1,2499⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t76 (fun _ h => h)
def prior77 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8194,2,196611⟩]
private def next77 : List Block := [⟨114952,2,221388⟩,⟨114976,2,221424⟩,⟨120104,1,225276⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 8)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨114952,2,221388⟩::prior77) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act4 SelfS2P2L85G1x2x4x8.act8) (prior:=⟨114976,2,221424⟩::prior77) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨120104,1,225276⟩::prior77) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)⟩)⟩)
def prior78 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65536,2,163840⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t78 (fun _ h => h)
def prior79 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨122882,2,122883⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t79 (fun _ h => h)
def prior80 : List Block := [⟨704,1,27072⟩,⟨2327,1,100092⟩,⟨122888,2,122892⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t80 (fun _ h => h)
def prior81 : List Block := [⟨704,1,27072⟩,⟨8194,2,196611⟩,⟨117021,1,222963⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t81 (fun _ h => h)
def prior82 : List Block := [⟨906,1,100623⟩,⟨2069,1,1599⟩,⟨16384,2,12288⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT58To82.t82 (fun _ h => h)
def prior83 : List Block := [⟨906,1,100623⟩,⟨2069,1,1599⟩,⟨90176,2,118784⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t83 (fun _ h => h)
def prior84 : List Block := [⟨906,1,100623⟩,⟨2069,1,1599⟩,⟨122912,2,122928⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t84 (fun _ h => h)
def prior85 : List Block := [⟨906,1,100623⟩,⟨2069,1,1599⟩,⟨122944,2,98304⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t85 (fun _ h => h)
def prior86 : List Block := [⟨906,1,100623⟩,⟨16384,2,12288⟩,⟨108629,1,112191⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t86 (fun _ h => h)
def prior87 : List Block := [⟨962,1,125187⟩,⟨2069,1,1599⟩,⟨24584,2,208908⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t87 (fun _ h => h)
def prior88 : List Block := [⟨962,1,125187⟩,⟨2069,1,1599⟩,⟨81920,2,176128⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t88 (fun _ h => h)
def prior89 : List Block := [⟨962,1,125187⟩,⟨2069,1,1599⟩,⟨122888,2,122892⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t89 (fun _ h => h)
def prior90 : List Block := [⟨962,1,125187⟩,⟨24584,2,208908⟩,⟨100373,1,185919⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t90 (fun _ h => h)
def prior91 : List Block := [⟨1154,1,2883⟩,⟨2389,1,124671⟩,⟨122888,2,122892⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t91 (fun _ h => h)
def prior92 : List Block := [⟨1154,1,2883⟩,⟨8200,2,196620⟩,⟨117077,1,198399⟩]
private def next92 : List Block := [⟨4640,1,3504⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next92) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act2 SelfS2P2L85G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior92) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)
def prior93 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨18717,1,112371⟩]
private def next93 : List Block := [⟨4640,1,3504⟩,⟨102944,1,187824⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next93) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act2 SelfS2P2L85G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior93) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨102944,1,187824⟩::prior93) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)⟩)
def prior94 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨117021,1,222963⟩]
private def next94 : List Block := [⟨4640,1,3504⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next94) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act2 SelfS2P2L85G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior94) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)
def prior95 : List Block := [⟨1154,1,2883⟩,⟨18717,1,112371⟩,⟨98304,2,184320⟩]
private def next95 : List Block := [⟨4640,1,3504⟩,⟨12896,1,224688⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next95) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act2 SelfS2P2L85G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior95) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act4 SelfS2P2L85G1x2x4x8.act8) (prior:=⟨12896,1,224688⟩::prior95) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped.p95
