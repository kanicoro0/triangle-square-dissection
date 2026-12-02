import PolygonDissection.ExteriorHeavyParts.S2P0L158Data
import PolygonDissection.ExteriorChargeExchange
namespace PolygonDissection.ExteriorPortWords.Search.Swap2P0L158Guard
set_option maxHeartbeats 0
open Renamed SiteFixed
private abbrev m := HeavyS2P0L158.record.model
private def flag (bits i : Nat) : Int := if bits.testBit i then 1 else 0
private theorem weighted (bits i : Nat) (w : Int) :
    (if bits.testBit i then w else 0)=w*flag bits i := by
  cases h : bits.testBit i <;> simp [flag,h]
private theorem bounds (bits i : Nat) : 0≤flag bits i ∧ flag bits i≤1 := by
  cases h : bits.testBit i <;> simp [flag,h]
private theorem counts (T S a d r : Int) (hT : 0≤T ∧ T≤3) (hS : 0≤S)
    (ha : 0≤a) (hd : d≤2) (hr : 0≤r)
    (bal : -4*T-6*a-6+3*S+6*d=0) (rank : 1-T-S=2*r-2) : False := by
  obtain ⟨lo,hi⟩ := hT
  interval_cases T <;> omega
theorem forced {b : Block} (adm : blockAt m b.bits=some b) (h : hit b 6) : hit b 13 ∨ hit b 14 := by
  by_contra! no
  obtain ⟨_,_,bal,⟨r,_,rank⟩,_,_⟩ := read_block adm
  change ((if b.bits.testBit 0 then (-4:Int) else 0)+((if b.bits.testBit 1 then (-6:Int) else 0)+((if b.bits.testBit 2 then (-4:Int) else 0)+((if b.bits.testBit 3 then (-6:Int) else 0)+((if b.bits.testBit 4 then (-4:Int) else 0)+((if b.bits.testBit 5 then (-6:Int) else 0)+((if b.bits.testBit 6 then (-6:Int) else 0)+((if b.bits.testBit 7 then (3:Int) else 0)+((if b.bits.testBit 8 then (6:Int) else 0)+((if b.bits.testBit 9 then (3:Int) else 0)+((if b.bits.testBit 10 then (3:Int) else 0)+((if b.bits.testBit 11 then (6:Int) else 0)+((if b.bits.testBit 12 then (3:Int) else 0)+((if b.bits.testBit 13 then (6:Int) else 0)+((if b.bits.testBit 14 then (6:Int) else 0)+((if b.bits.testBit 15 then (0:Int) else 0)+((if b.bits.testBit 16 then (0:Int) else 0)+((if b.bits.testBit 17 then (0:Int) else 0)+((if b.bits.testBit 18 then (0:Int) else 0)+0)))))))))))))))))))=0 at bal
  change ((if b.bits.testBit 0 then (-1:Int) else 0)+((if b.bits.testBit 1 then (0:Int) else 0)+((if b.bits.testBit 2 then (-1:Int) else 0)+((if b.bits.testBit 3 then (0:Int) else 0)+((if b.bits.testBit 4 then (-1:Int) else 0)+((if b.bits.testBit 5 then (0:Int) else 0)+((if b.bits.testBit 6 then (1:Int) else 0)+((if b.bits.testBit 7 then (-1:Int) else 0)+((if b.bits.testBit 8 then (0:Int) else 0)+((if b.bits.testBit 9 then (-1:Int) else 0)+((if b.bits.testBit 10 then (-1:Int) else 0)+((if b.bits.testBit 11 then (0:Int) else 0)+((if b.bits.testBit 12 then (-1:Int) else 0)+((if b.bits.testBit 13 then (0:Int) else 0)+((if b.bits.testBit 14 then (0:Int) else 0)+((if b.bits.testBit 15 then (0:Int) else 0)+((if b.bits.testBit 16 then (0:Int) else 0)+((if b.bits.testBit 17 then (0:Int) else 0)+((if b.bits.testBit 18 then (0:Int) else 0)+0)))))))))))))))))))=2*(r:Int)-2 at rank
  have h6 : flag b.bits 6=1 := by simp [flag,show b.bits.testBit 6=true from h]
  have h13 : flag b.bits 13=0 := by simp [flag,Bool.eq_false_iff.mpr no.1]
  have h14 : flag b.bits 14=0 := by simp [flag,Bool.eq_false_iff.mpr no.2]
  simp only [weighted] at bal rank
  have f0 := bounds b.bits 0
  have f2 := bounds b.bits 2
  have f4 := bounds b.bits 4
  have f7 := bounds b.bits 7
  have f9 := bounds b.bits 9
  have f10 := bounds b.bits 10
  have f12 := bounds b.bits 12
  have f1 := bounds b.bits 1
  have f3 := bounds b.bits 3
  have f5 := bounds b.bits 5
  have f8 := bounds b.bits 8
  have f11 := bounds b.bits 11
  let T := flag b.bits 0+flag b.bits 2+flag b.bits 4
  let S := flag b.bits 7+flag b.bits 9+flag b.bits 10+flag b.bits 12
  let a := flag b.bits 1+flag b.bits 3+flag b.bits 5
  let d := flag b.bits 8+flag b.bits 11
  apply counts T S a d (r:Int) <;> try dsimp only [T,S,a,d]
  all_goals omega
end PolygonDissection.ExteriorPortWords.Search.Swap2P0L158Guard
#print axioms PolygonDissection.ExteriorPortWords.Search.Swap2P0L158Guard.forced
