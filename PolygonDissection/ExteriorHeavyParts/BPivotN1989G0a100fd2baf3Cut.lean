import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotN1168Gd75d1a1b2bf9Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1194G526a5ccbe75dCut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1989 : List Block := [⟨906,1,2319⟩,⟨10325,1,222783⟩,⟨245760,2,221184⟩]
private def next1989 : List Block := [⟨5152,1,3888⟩]
theorem p1989 : CoverBook.AtBlocks record.model prior1989 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1989) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1989) (dest:=prior1169) (by decide +kernel) p1169),(by simp)⟩)
def prior1990 : List Block := [⟨906,1,2319⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩]
private def next1990 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p1990 : CoverBook.AtBlocks record.model prior1990 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1990) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1990) (dest:=prior1170) (by decide +kernel) p1170),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior1990) (dest:=prior1192) (by decide +kernel) p1192),(by simp)⟩)⟩)
def prior1991 : List Block := [⟨906,1,2319⟩,⟨16384,2,12288⟩,⟨108629,1,177727⟩]
private def next1991 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p1991 : CoverBook.AtBlocks record.model prior1991 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1991) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1991) (dest:=prior1171) (by decide +kernel) p1171),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136224,1,167728⟩::prior1991) (dest:=prior1193) (by decide +kernel) p1193),(by simp)⟩)⟩)
def prior1993 : List Block := [⟨906,1,2319⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩]
private def next1993 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p1993 : CoverBook.AtBlocks record.model prior1993 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1993) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1993) (dest:=prior1173) (by decide +kernel) p1173),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior1993) (dest:=prior1194) (by decide +kernel) p1194),(by simp)⟩)⟩)
def prior1994 : List Block := [⟨906,1,2319⟩,⟨18453,1,13887⟩,⟨106560,2,176128⟩]
private def next1994 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p1994 : CoverBook.AtBlocks record.model prior1994 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1994) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1994) (dest:=prior1174) (by decide +kernel) p1174),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136224,1,167728⟩::prior1994) (dest:=prior1195) (by decide +kernel) p1195),(by simp)⟩)⟩)
def prior1995 : List Block := [⟨906,1,2319⟩,⟨18453,1,13887⟩,⟨237632,2,12288⟩]
private def next1995 : List Block := [⟨5152,1,3888⟩]
theorem p1995 : CoverBook.AtBlocks record.model prior1995 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1995) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1995) (dest:=prior1175) (by decide +kernel) p1175),(by simp)⟩)
def prior1996 : List Block := [⟨906,1,2319⟩,⟨24608,2,208944⟩,⟨100373,1,120383⟩]
private def next1996 : List Block := [⟨136256,1,192256⟩]
theorem p1996 : CoverBook.AtBlocks record.model prior1996 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1996) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior1996) (dest:=prior1198) (by decide +kernel) p1198),(by simp)⟩)
def prior1997 : List Block := [⟨906,1,2319⟩,⟨26677,1,210447⟩,⟨98304,2,118784⟩]
private def next1997 : List Block := [⟨136256,1,192256⟩]
theorem p1997 : CoverBook.AtBlocks record.model prior1997 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1997) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior1997) (dest:=prior1199) (by decide +kernel) p1199),(by simp)⟩)
def prior1998 : List Block := [⟨906,1,2319⟩,⟨65536,2,98304⟩,⟨157781,1,120383⟩]
private def next1998 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p1998 : CoverBook.AtBlocks record.model prior1998 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1998) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1998) (dest:=prior1176) (by decide +kernel) p1176),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37920,1,24368⟩::prior1998) (dest:=prior1196) (by decide +kernel) p1196),(by simp)⟩)⟩)
def prior1999 : List Block := [⟨906,1,2319⟩,⟨65536,2,98304⟩,⟨190517,1,124431⟩]
private def next1999 : List Block := [⟨5184,1,28416⟩]
theorem p1999 : CoverBook.AtBlocks record.model prior1999 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1999) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1999) (dest:=prior1185) (by decide +kernel) p1185),(by simp)⟩)
def prior2000 : List Block := [⟨906,1,2319⟩,⟨65536,2,98304⟩,⟨190549,1,99903⟩]
private def next2000 : List Block := [⟨5152,1,3888⟩]
theorem p2000 : CoverBook.AtBlocks record.model prior2000 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2000) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2000) (dest:=prior1177) (by decide +kernel) p1177),(by simp)⟩)
def prior2001 : List Block := [⟨906,1,2319⟩,⟨67605,1,99903⟩,⟨155712,2,118784⟩]
private def next2001 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p2001 : CoverBook.AtBlocks record.model prior2001 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2001) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2001) (dest:=prior1178) (by decide +kernel) p1178),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37920,1,24368⟩::prior2001) (dest:=prior1197) (by decide +kernel) p1197),(by simp)⟩)⟩)
def prior2002 : List Block := [⟨906,1,2319⟩,⟨67605,1,99903⟩,⟨188448,2,122928⟩]
private def next2002 : List Block := [⟨5184,1,28416⟩]
theorem p2002 : CoverBook.AtBlocks record.model prior2002 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2002) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2002) (dest:=prior1186) (by decide +kernel) p1186),(by simp)⟩)
def prior2003 : List Block := [⟨906,1,2319⟩,⟨67605,1,99903⟩,⟨188480,2,98304⟩]
private def next2003 : List Block := [⟨5152,1,3888⟩]
theorem p2003 : CoverBook.AtBlocks record.model prior2003 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2003) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2003) (dest:=prior1179) (by decide +kernel) p1179),(by simp)⟩)
def prior2004 : List Block := [⟨906,1,2319⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
private def next2004 : List Block := [⟨5152,1,3888⟩,⟨13408,1,225072⟩]
theorem p2004 : CoverBook.AtBlocks record.model prior2004 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2004) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2004) (dest:=prior1180) (by decide +kernel) p1180),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13408,1,225072⟩::prior2004) (dest:=prior1191) (by decide +kernel) p1191),(by simp)⟩)⟩)
def prior2005 : List Block := [⟨906,1,2319⟩,⟨81920,2,110592⟩,⟨174165,1,112191⟩]
private def next2005 : List Block := [⟨5152,1,3888⟩]
theorem p2005 : CoverBook.AtBlocks record.model prior2005 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2005) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2005) (dest:=prior1181) (by decide +kernel) p1181),(by simp)⟩)
def prior2006 : List Block := [⟨906,1,2319⟩,⟨83989,1,112191⟩,⟨172096,2,110592⟩]
private def next2006 : List Block := [⟨5152,1,3888⟩]
theorem p2006 : CoverBook.AtBlocks record.model prior2006 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2006) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2006) (dest:=prior1182) (by decide +kernel) p1182),(by simp)⟩)
def prior2007 : List Block := [⟨962,1,26883⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩]
theorem p2007 : CoverBook.AtBlocks record.model prior2007 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t2 (by exact fun _ h => h))
def prior2008 : List Block := [⟨962,1,26883⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩]
theorem p2008 : CoverBook.AtBlocks record.model prior2008 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t2 (by exact fun _ h => h))
def prior2009 : List Block := [⟨962,1,26883⟩,⟨2069,1,1599⟩,⟨122888,2,188428⟩]
theorem p2009 : CoverBook.AtBlocks record.model prior2009 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t2 (by exact fun _ h => h))
def prior2010 : List Block := [⟨962,1,26883⟩,⟨2069,1,1599⟩,⟨245760,2,221184⟩]
theorem p2010 : CoverBook.AtBlocks record.model prior2010 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t2 (by exact fun _ h => h))
def prior2011 : List Block := [⟨962,1,26883⟩,⟨2069,1,1599⟩,⟨253960,2,24588⟩]
theorem p2011 : CoverBook.AtBlocks record.model prior2011 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t2 (by exact fun _ h => h))
def prior2013 : List Block := [⟨962,1,26883⟩,⟨10269,1,198195⟩,⟨245760,2,221184⟩]
private def next2013 : List Block := [⟨5152,1,3888⟩]
theorem p2013 : CoverBook.AtBlocks record.model prior2013 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2013) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2013) (dest:=prior1212) (by decide +kernel) p1212),(by simp)⟩)
def prior2014 : List Block := [⟨962,1,26883⟩,⟨65536,2,98304⟩,⟨190493,1,124467⟩]
private def next2014 : List Block := [⟨5152,1,3888⟩]
theorem p2014 : CoverBook.AtBlocks record.model prior2014 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2014) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2014) (dest:=prior1213) (by decide +kernel) p1213),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2014
