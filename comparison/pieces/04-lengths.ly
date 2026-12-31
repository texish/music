\version "2.26.0"
\include "../head.ily"
\score { { \override Staff.TimeSignature.style = #'C \time 4/4 \autoBeamOff
  g'1 | g'2 a' | g'4 a' g' a' | g'8[ a'] g'[ a'] g'2 | g'2. a'4 | g'4. a'8 g'4. a'8 | g'16[ a' g' a'] g'8[ a'] a'2 \bar "||" } }
