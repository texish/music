\version "2.26.0"
\include "../head.ily"
\score { <<
  \chords { s4 g2. d c g }
  \new Dynamics { \sd s4 s4\D s8\D s8\U s4\D s4\D s8\D s8\U s4\D s4\D s8\D s8\U s4\D s4\D s8\D s8\U }
  \new Staff { \time 3/4 \key g \major \autoBeamOff \partial 4
    b'8[ a'] | g'4 g' b'8[ d''] | a'4 a' d''8[ e''] | d''4 b' a'8[ g'] | g'2 \bar "||" }
  \addlyrics { Come, thou Fount of ev -- ery bless -- ing, Tune my heart to sing thy grace; }
  >>
  \layout { ragged-right = ##f } }
