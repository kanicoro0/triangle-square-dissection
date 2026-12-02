import PolygonDissection.ExteriorFiniteCheck
namespace PolygonDissection.ExteriorPortWords.Search.Example1
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def shape : Model := ⟨#[⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,1,-4⟩,⟨false,2,-6⟩,⟨false,3,-6⟩,⟨true,1,3⟩,⟨true,2,6⟩,⟨true,2,6⟩,⟨true,1,3⟩,⟨true,1,3⟩,⟨true,2,9⟩,⟨true,3,6⟩],[⟨0,1,0,0,false⟩,⟨1,2,0,0,false⟩,⟨2,3,0,1,false⟩,⟨3,4,0,1,false⟩,⟨4,5,0,2,false⟩,⟨5,0,0,2,false⟩,⟨7,8,1,3,false⟩,⟨8,9,1,3,false⟩,⟨9,10,1,3,false⟩,⟨10,11,1,4,false⟩,⟨11,12,1,5,false⟩,⟨12,7,1,6,false⟩],2⟩
def weights : List Weight := [#[0,-1,-1,1,1,1,-1],#[0,-1,1,1,-1,-1,-1],#[0,1,-1,1,-1,-1,-1],#[-1,0,-1,1,1,1,-1],#[-1,0,1,1,-1,-1,-1],#[1,0,-1,1,-1,-1,-1],#[-1,-1,0,1,1,1,-1],#[-1,1,0,1,-1,-1,-1],#[1,-1,0,1,-1,-1,-1],#[1,-1,0,1,-1,1,-1],#[1,0,-1,1,-1,1,-1],#[0,1,-1,1,-1,1,-1],#[0,0,1,0,-1,0,-1],#[0,0,1,0,-1,-1,0],#[0,0,1,0,0,-1,-1],#[0,1,0,0,-1,-1,0],#[0,1,0,0,0,-1,-1],#[0,1,-1,1,1,-1,-1],#[0,1,0,0,-1,0,-1],#[1,0,0,0,-1,-1,0],#[1,0,0,0,0,-1,-1],#[1,-1,0,1,1,-1,-1],#[1,0,-1,1,1,-1,-1]]

theorem input_eq : modelList profiles0[1]! = [shape] := by decide
def bans : List Ban := [.half,.anchor,.cut 1]
theorem checked : bans.all (check shape weights) = true := by decide +kernel

theorem excluded {m b} (hm : m ∈ modelList profiles0[1]!) (hb : b ∈ bans) : ¬Candidate m b := by
  rw [input_eq, List.mem_singleton] at hm
  subst m
  exact refute (List.all_eq_true.mp checked _ hb)

end PolygonDissection.ExteriorPortWords.Search.Example1
#print axioms PolygonDissection.ExteriorPortWords.Search.Example1.excluded
