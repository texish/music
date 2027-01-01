\version "2.26.0"
\include "../head.ily"
\score { \new Staff << \new Voice { \time 4/4 \autoBeamOff \voiceOne
  <g' b'>4 <a' c''> <b' d''>2 | <g' b'>4 <f' a'>4. <g' a'>8 <c'' e''>4 | <fis' a'>2 <d'' f''>4~ <d'' f''> | <g' b'>1 \bar "||" }
  \new Voice { \autoBeamOff \voiceTwo
  <g g'>4 <c' e'> <g d'>2 | <c' d'>4 <c' d'>2 <c' g'>4 | <dis' b'>2 <g b>4~ <g b> | <g d'>1 } >> }
