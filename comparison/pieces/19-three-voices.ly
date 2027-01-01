\version "2.26.0"
\include "../head.ily"
\score { \new Staff << \new Voice { \time 3/4 \key g \major \autoBeamOff \voiceOne
  b'2 a'4 | c''2 b'4 | <b' d''>2. \bar "||" }
  \new Voice { \autoBeamOff \voiceFour
  d'4 d' fis' | e'8[ fis' g' e'] d'4 | r4 g'2 }
  \new Voice { \autoBeamOff \voiceTwo
  g2. | c'2 g4 | g2. } >> }
