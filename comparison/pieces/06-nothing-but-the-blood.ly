\version "2.26.0"
\include "../head.ily"
\score { <<
  \chords { a1 s1 s1 e2 a2 }
  \new Staff { \time 4/4 \key a \major \autoBeamOff
    a'4 a' a' b' | cis'' e'' cis''2 | a'8[ a' a' b'] cis''4 cis'' | b'2 a' | }
  \addlyrics { What can wash a -- way my sin? Noth -- ing but the blood of Je -- sus; }
  >>
  \layout { ragged-right = ##f } }
