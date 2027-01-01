\version "2.26.0"
\include "../head.ily"
\score { \new Staff << \new Voice { \time 4/4 \autoBeamOff \voiceOne
  g''2 e''8[ d''] c''4 | r2 g''4. f''8 | c''4 g' g' a' | g'4 a' b' a' | c''1 \bar "||" }
  \new Voice { \autoBeamOff \voiceTwo
  c'2 g | r4 e' r e' | c'8[ g'] e'4 f'4. e'8 | g'2 b' | c'1 } >> }
