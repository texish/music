% What all the pieces for LilyPond have: a staff space of 5 points, 1/72 of an inch, as musicgap has in the pieces for texish.
#(set-global-staff-size 20.075)
\paper {
  indent = 0
  ragged-right = ##t
  tagline = ##f
  print-page-number = ##f
  line-width = 6\in
}
% A row of strums over the staff: s4\D is one down and s4\U one up. Each has a place in time, as a note has.
sd = { \override TextScript.self-alignment-X = #CENTER \override TextScript.parent-alignment-X = #CENTER \textLengthOn }
D = _\markup \center-align \combine \draw-line #'(0 . 2) \arrow-head #Y #DOWN ##f
U = _\markup \center-align \combine \draw-line #'(0 . -2) \arrow-head #Y #UP ##f
% A slur or a tie holds a syllable, and a beam does not.
\layout { \context { \Staff melismaBusyProperties = #'(melismaBusy slurMelismaBusy tieMelismaBusy) } }
% The time in figures, as time=4/4 has it in the pieces for texish; a TimeSignature.style of C is their time=C.
\layout { \context { \Staff \numericTimeSignature } }
