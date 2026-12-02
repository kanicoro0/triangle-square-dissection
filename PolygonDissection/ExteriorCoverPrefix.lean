import PolygonDissection.ExteriorCoverFibers

namespace PolygonDissection.ExteriorPortWords.Search.CoverBook

/-- Refute just the extensions of one actual sequence of chosen blocks.
Prior is in the same reverse order as in Cover.step. -/
def Closed (m : Model) (fuel rem : Nat) (prior : List Block) :=
  ∀ out, Cover m fuel rem prior out → ∀ b∈bansFor m, OddDual.Job.Refuted m (out,b)

def prefixPool (m : Model) (rem : Nat) (prior : List Block) :=
  (remainingPool m rem).filter fun c =>
    prior.all fun d => evenBits m.leaves.length (c.cut &&& d.cut)

def prefixCheck (m : Model) (book : CoverBook) (radix fuel rem : Nat) (prior : List Block) :=
  filteredCover m.leaves.length (fun bs => accepts (key radix bs) bs book)
    fuel rem prior (prefixPool m rem prior)

open private pool_contains from PolygonDissection.ExteriorCoverFibers
open private filtered_sound from PolygonDissection.ExteriorFilteredCover

theorem closed_of_book {m book radix fuel rem prior}
    (sound : Sound m book) (test : prefixCheck m book radix fuel rem prior=true) :
    Closed m fuel rem prior := by
  intro out co
  have h := filtered_sound _ co _ (fun c ad sub even => List.mem_filter.mpr
    ⟨pool_contains ad sub,List.all_eq_true.mpr even⟩) test
  exact refutes sound h

/-- Check the exact next-block alternatives at a fork. Unproductive
admissible children still have to be closed. -/
def nextListed (m : Model) (rem : Nat) (prior next : List Block) :=
  (prefixPool m rem prior).all fun c =>
    !possible m.leaves.length rem prior c || next.contains c

theorem closed_of_children {m fuel rem prior next} (nz : rem≠0)
    (listed : nextListed m rem prior next=true)
    (children : ∀ c∈next, Closed m fuel (rem ^^^ c.bits) (c::prior)) :
    Closed m (fuel+1) rem prior := by
  intro out co
  cases co with
  | done => contradiction
  | step hn ad choice rest =>
    have facts := choice
    simp only [possible,Bool.and_eq_true,beq_iff_eq] at facts
    have mem : _∈prefixPool m rem prior := List.mem_filter.mpr ⟨pool_contains ad facts.1.2,facts.2⟩
    have h := List.all_eq_true.mp listed _ mem
    exact children _ (List.contains_iff_mem.mp (by simpa [choice] using h)) out rest

theorem siblings {m t radix fuel rem prior} {children : List Block} (sound : Sound m t)
    (ok : children.all (fun c =>
      prefixCheck m t radix fuel (rem ^^^ c.bits) (c::prior))=true) :
    ∀ c∈children, Closed m fuel (rem ^^^ c.bits) (c::prior) :=
  fun c hc => closed_of_book sound (List.all_eq_true.mp ok c hc)

open private first_step from PolygonDissection.ExteriorCoverFibers

theorem exclude_closed {m} (each : ∀ k c, m.vertices.size=k+1 → blockAt m c.bits=some c →
    possible m.leaves.length (fullMask m.vertices.size) [] c=true →
    Closed m k ((fullMask m.vertices.size) ^^^ c.bits) [c]) {b} (hb : b∈bansFor m) : ¬Candidate m b := by
  rintro ⟨bs,ps,co,pa,metric,sites⟩
  obtain ⟨k,c,hk,adm,choice,rest⟩ := first_step co
  exact each k c hk adm choice bs rest b hb ps pa metric sites

end PolygonDissection.ExteriorPortWords.Search.CoverBook
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.exclude_closed
