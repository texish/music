\version "2.26.0"
\include "../head.ily"
\score { <<
  \chords { s4 g2. s c g2 s4 s2. s2. d }
  \new Staff { \time 3/4 \key g \major \autoBeamOff \partial 4
    d'4 | g'2 b'8([ g']) | b'2 a'4 | g'2 e'4 | d'2 d'4 | g'2 b'8([ g']) | b'2 a'4 | d''2.~ | d''2 \bar "||" }
  \addlyrics { A -- maz -- ing grace, how sweet the sound That saved a wretch like me! __ }
  >>
  \layout { ragged-right = ##f } }
