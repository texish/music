\version "2.26.0"
\include "../head.ily"
pattern = { s4\D s8\D s8\U s4\D s4\D }
\score { <<
  \new Dynamics { \sd \pattern \pattern \pattern \pattern }
  \new Staff { \time 4/4 \autoBeamOff g'4 b' g'2 | a'2. b'4 | g'1 | g'8[ a'] b'4 g'2 \bar "||" }
  >>
  \layout { ragged-right = ##f } }
