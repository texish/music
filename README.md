# music

The package `music` sets staff notation: a melody, with words under it and chord names over it. For the guitar it can have chord
boxes and strums over it, and a tab under it or in its place.

```text
\usepackage{music}
```

It comes with texish. A project with a manifest names it, with the version that it is set with:

```sh
texish add music
```

## Example

```texish
\usepackage{music}

\score[key=G, time=3/4, lyrics={A -- maz -- ing _ grace, how sweet the sound}]{
  d4 | "G" g2 ( [ b8 g8 ] ) | "G7" b2 a4 | "C" g2 e4 | "G" d2. ||
}
```

One staff with a treble clef, a sharp for the key of G and the time 3/4. Two eighth notes are joined by a beam and a slur.
The words stand under their notes, syllable by syllable, and the chord names over them.

## \score

```text
\score[options]{notes}
```

| Option | What it is | Default |
|---|---|---|
| `key` | the key by its name, `key=Bb`, a minor one as `key=F#m` | `C` |
| `time` | the time as a fraction, `time=3/4`; `C` or `C\|` for the signs of common and cut time; or `none` | `C` |
| `clef` | `treble`, `bass`, `alto` or `tenor` | `treble` |
| `lyrics` | the words, a syllable for each note | none |
| `width` | how wide the score is | as wide as its notes, and no wider than the line |
| `scale` | all of it larger or smaller, words too | `1` |
| `chordboxes` | a [chord box](#chord-boxes) in place of each chord name | `musicchordboxes` |
| `strums` | a row of [strums](#strums) over the staff | none |
| `bass` | a [second voice](#a-second-voice), the lowest | none |
| `inner` | a [third voice](#a-third-voice), between the notes and the bass | none |
| `picking` | the [letters of the picking hand](#the-letters-of-the-picking-hand) | none |
| `tab` | a [tab staff](#tablature) under the staff | `false` |
| `tabnotes` | the notes of a tab that are [not those of the score](#another-part-in-the-tab), as what a guitar picks under a song | none |
| `staff` | the staff; `[tab, staff=false]` is [tab alone](#tab-alone) | `true` |
| `tuning` | the open strings, from the thickest to the thinnest | `musictuning` |
| `capo` | the fret of the capo, `capo=3`, printed at the start | none |

A score is in common time, 4/4, and shows the sign C, unless `time` says otherwise. `time=4/4` shows the figures instead, for those
who are learning to read them. `time=none` shows nothing, and its bars may have any length: a fragment has it, and where a hymn
is set as several scores, so have those after the first.

A score too long for a line is broken at its barlines, and goes on under it. Its notes are first drawn together a little, by a
twentieth at most, where that keeps one bar more in the line. Where the last line would be less than half full, the bars are shared
out, so that all lines are about as full.

## The room of the notes

A longer note has more room after it, though not in proportion: a quarter is 3 times `musicgap` from the next note, and each doubling
adds 1.2. That is for a score whose bars have few notes shorter than a quarter. The room goes by the shortest note that most
bars have: where that is an eighth it is 2.5 from the next, and a quarter 3.7; where it is a sixteenth, the
sixteenth is 2.5 from the next, and a quarter 4.9. So short notes are never crowded. Where a line is
spread to its width, all distances grow alike. A note that needs more for its syllable, its chord name, a dot or an accidental takes it from the
others, which stay as even as they can. A barline is as far from the note after it in every line, and a whole
rest that is alone in its bar stands in the middle of it.

[Under strums](#strums) the distances are in proportion to the time.

## The notes

The notes are a list, parted by spaces: `{c d e f g a b c'}`. A note is written without spaces, its parts in this order:

| Part | Written | What it is |
|---|---|---|
| accidental | `+` `-` `n` | a sharp, a flat, a natural before the note; may be left out |
| letter | `c` to `b` | the note; `c` is middle C |
| octave | `'` `,` | up or down by an octave, and may be repeated: `c''` |
| length | `1` `2` `4` `8` `16` … `128` | a whole, a half, a quarter note and so on; a quarter if it is left out |
| dot | `.` | half as long again |
| marks | `>` `!` `=` `*` `;` | accent, staccato, tenuto, marcato, fermata; there may be several |
| tie | `-` | a tie to the next note, which has the same pitch |

So `g,2` is the G below middle C as a half note, and `+c'8>` a sharpened eighth with an accent. An accidental is printed as it
is written. It is not worked out from the key. For an instrument with strings a note may also have [its string](#the-string) before it.

These stand between the notes, each parted by spaces:

| Written | What it is |
|---|---|
| `r4`, `r8` | a rest of that length |
| `s4`, `s8` | time of that length in which nothing is printed; it may have a chord name and strums over it |
| `\|`, `\|\|`, `\|.` | a barline, a double one, and the one that ends a piece |
| `\|:`, `:\|` | the beginning and the end of a [repeat](#repeats) |
| `[ c8 d8 ]` | a beam that joins eighths or shorter notes |
| `( c d e )` | a slur, under the notes if all their stems go up, else over them, with its ends by the heads |
| `"G7"` | a chord name over the note that follows |
| `!p`, `!mf`, `!sfz` | a dynamic under the staff |
| `< c d e =` | a crescendo as far as the `=` |
| `> c d e =` | a diminuendo |

```texish
\score[time=C, clef=bass]{
  !p < c,4 e,4 g,4 c4 = | !f [ e8! d8! ] c4> r4 g,4- | g,2 c,2; ||
}
```

### Notes struck together

Notes that are struck together and last as long, a pinch on the guitar or a chord, are joined by `&` without spaces. The length, the dot, the marks and the
tie stand once, at the end:

```texish
\score[time=4/4]{
  g,&b2 c&e&g4 +f&a4 | [ g&b8 a&c'8 ] g&b&d'4- g&b&d'2 ||
}
```

| Written | What it is |
|---|---|
| `g,&b2` | two notes, both half notes |
| `c&+e&g4.>` | three, dotted quarters with one accent; an accidental stands before its note |
| `6g,&2b2` | two with [their strings](#the-string) |
| `6/3&2/0:2` | the same by string and fret, with the one length after a colon at the end |

They may be written in any order. Together they are one note in the count of the bar, in a beam and a slur, and they take one syllable and one chord name.

- **The stem** goes by the note that is farthest from the middle line, and down if two are as far. Two notes of a second are on either side of it, and the accidentals
  are in as few columns as they can be.
- **A tie** goes from each note to the one of its pitch in the next, and the notes that the next does not have end there: `g&b2- b&d'2` ties the b. It is a warning only if they have
  none in common.
- **Marks and slurs** are at the outer note, one for all.

Write `&` where all the notes last as long, and a [second voice](#a-second-voice) where one is held or has a rhythm of its own. The bass may have such notes too.

## Repeats

`|:` stands where a repeat begins, and `:|` where it ends. Where one ends and the next begins, the two are printed as one sign. A
plain, a double or a final barline beside them is not printed, so it may be written or left out.

```texish
\score[time=3/4, key=G]{
  |: d4 g4 b4 | d'2. :| |: b4 a4 f4 | g2. :|
}
```

A line that ends where a repeat begins ends with a plain barline, or with the double or final one that is written there, and the
next begins with the sign, after its clef and key.

A repeat may stand in the middle of a bar, which goes on after it. An upbeat may come before a repeat or at the beginning of it,
and the bar that ends the repeat then lacks as much: `d | |: g2 a | g2 :|` and `|: d | g2 a | g2 :|` in 3/4.

## Words

Syllables are parted by spaces, and the notes take them in order. Rests take none.

| Written | What it is |
|---|---|
| `de -- cid -- ed` | syllables of one word, joined by hyphens |
| `_` | the syllable before it is held over one note more |

After the end of a word that is held goes a line, as far as its last note, and the notes stand far enough apart for it.

```texish
\score[time=4/4, lyrics=I have de -- cid -- ed]{g4 a4 b4 c'4 | d'2 g2 ||}
```

## Chord names

A name begins at the left edge of its note. A `b` and a `#` after the root become signs, and what follows the root is raised
and smaller, as in G7, Cmaj7 and Gsus4. The bass after a slash, `F/C`, is as large as the root.

The names are in the sans-serif typeface of the document, which `\setsansfont` chooses, so that they are not taken for words, and
their size goes by the staff: `musicchordsize`. They stand close over the staff, or over what is under them. For small bold names in
the typeface of the words, as large as those:

```text
\renewcommand{\musicchordstyle}{\inplace\drawingstyle\bfseries}
\addto\musicchordsignstyle{\bfseries}
```

## Chord boxes

For a guitar, a box can stand in place of each name, with the name over it. The boxes are drawn by the package
[chords](https://github.com/texish/chords), which the document loads too, and a project adds with `texish add chords`.

```texish
\usepackage{music}
\usepackage{chords}
\chordshape[fingers=. . 2 1 3 .]{A}{x 0 2 2 2 0}
\chordshape[fingers=. 2 3 1 . .]{E}{0 2 2 1 0 0}

\score[chordboxes, key=A, time=4/4, lyrics=Noth -- ing but the blood of Je -- sus.]{
  "A" [ a8 a8 a8 b8 ] c'4 c'4 | "E" b2 "A" a2 ||
}
```

`\chordshape` gives a chord its shape once, and every score after it uses it. It takes what `\chord` takes: the options
`fingers` and `barre`, the name, and the frets from the thickest string to the thinnest, `0` for an open one and `x` for
one that is not played.

| Written | What it does |
|---|---|
| `\score[chordboxes]{…}` | boxes in this score; `chordboxes=false` for the names, where the setting asks for boxes |
| `\set musicchordboxes {true}` | boxes in all scores from here on |
| `\chordshape{N.C.}{}` | a name without frets stands alone |
| `\chordbox{A}`, `\chordbox[scale=0.8]{A}` | the box of a chord that has a shape, in the text |

A box begins at the left edge of its note, as a name does. Notes and barlines move where two boxes would touch.

## Strums

`strums` is a row of strums over the staff. It has a rhythm of its own, for the hand goes on while a note is held.

```texish
\score[time=4/4, strums=d4 d4 d8 u8 d4]{g2 b2 | a1 ||}
```

| Written | What it is |
|---|---|
| `d4` | a strum down, from the thickest string to the thinnest, toward the floor: an arrow that points down |
| `u8` | a strum up |
| `5b4` | a bass note: the number of its string in a ring, `1` for the thinnest string and `6` for the thickest |
| `b4` | a bass note on the lowest string that the chord there sounds, by its `\chordshape` |
| `r4` | no strum |

The length is written as that of a note, with a dot too, and is a quarter if it is left out: `strums=d d d d`.

Bars are parted by `|`. **When the notes have more bars, the strums begin again**, so one bar is enough for a pattern:

| Written | In 4/4 |
|---|---|
| `strums=d1` | one strum in every bar |
| `strums=d d d d` | one on every beat |
| `strums=b d d d` | a bass note, and three strums |
| `strums=d1 \| d1 \| d1 \| d2 d2` | one in each of three bars, and two in the fourth |

```texish
\usepackage{music}
\usepackage{chords}
\chordshape{A}{x 0 2 2 2 0}
\chordshape{E}{0 2 2 1 0 0}

\score[key=A, time=4/4, strums=b d d d | b d b d]{"A" c'4 e'4 c'2 | "E" b2 "A" a2 ||}
```

A strum that comes while a note is held stands between that note and the next, as far along as the time goes. The strums take
part in the spacing: every beat of a line is as long as the others, over short notes, over held ones and across the barlines, so
that the hand reads the time in the distances. A beat is longer only where its words need more room. After an upbeat the strums begin with the first whole bar;
a first bar of strums that is as short as the upbeat stands over it.

## A second voice

`bass` is a voice below the notes, with a rhythm of its own. It is held while the melody goes on, or goes on while that is held:

```texish
\score[key=G, time=3/4, bass={g,2. | g,2. | c4 e4 e4 | g,2}, lyrics={A -- maz -- ing _ grace, how sweet the sound}]{
  d4 | "G" g2 ( [ b8 g8 ] ) | b2 a4 | "C" g2 e4 | "G" d2
}
```

It is written as the notes are, with rests, beams, slurs, ties, marks and [notes struck together](#notes-struck-together). Chord names, dynamics, hairpins and words belong to the notes, and stand
there alone.

- **Its bars** are parted by `|` and go under those of the notes in order. They begin with the first whole bar, or with the upbeat if the first bar of the bass is
  as short as that. They do not begin again as strums do. Which barline is printed is said in the notes alone.
- **`s`** is time without a sign, for a beat on which the bass has nothing: `bass=s4 g,2`. `r` is a rest that is printed.
- **Stems** go up from the notes and down from the bass, in each bar in which the bass has a note or a printed rest. In the others, as in the upbeat above, the
  notes stand as they do alone. Slurs, ties and marks are over the notes and under the bass.
- **Where the two meet**, a pitch that both have is one head with two stems if the heads look the same, and two heads side by side if not. For a second, and for
  a bass that is higher than the note, the head of the bass is moved to the right. Of `g&b4` over `g,&g4` the g is one head with two stems. Accidentals are in columns, and the rests move out of the way;
  two rests of one length are one.
- **The room** between two moments at which something begins, in whichever voice, is that of a note as long as the time between them. So where a dotted half is
  held and another voice comes in on beat two, beat one has the room of a quarter and the rest of the bar that of a half note, and a syncopation goes in even steps. Only
  where the voices cross, as two notes against three, a time that neither of them counts has its share of the shortest note there, and the
  notes of the faster voice stay even. Under strums the room goes by the time, as ever.

An accidental holds in all voices as far as the end of its bar, for the frets of a [tab](#tablature). The signs are printed as they are written.

### A third voice

`inner` is a voice between the notes and the bass, for what sounds while both are held:

```texish
\score[key=G, time=3/4,
  bass={g,2. | g,2. | c2. | g,2},
  inner={s4 d4 s4 | s4 d4 s4 | s4 e4 s4},
  lyrics={A -- maz -- ing _ grace, how sweet the sound}]{
  d4 | "G" g2 ( [ b8 g8 ] ) | b2 a4 | "C" g2 e4 | "G" d2
}
```

It is written as the bass is, and all that is said of the bass holds for it, with these differences:

- **Its bars** may end before the notes do. Those that it lacks at the end are no mistake, as in the last bar above.
- **Its stems** go down too, so that every stem that goes up is the melody.
- **With the bass.** A note of each that begin together and are as long have one stem and, under beams, one beam. If they are not as long, the head of the inner voice is moved to the right, and each has its
  own stem.
- **Its rests** are in the usual place, or under the other voices where there is no room, and never over the melody. Where a rest would only be in the way, write `s`.

Beams of its own that go over moving notes of the bass are crossed by their stems. There a pinch in one of the voices is often clearer.

`inner` goes without `bass` as well. There are no more than three voices.

## Tablature

`tab` puts a tab staff under the staff. It shows the strings and the frets of the same notes, which are written once, and of the
[bass](#a-second-voice) and the [inner voice](#a-third-voice) with them. It can also have [another part](#another-part-in-the-tab) than the staff.

```texish
\usepackage{music}
\usepackage{chords}
\chordshape{G}{3 2 0 0 0 3}
\chordshape{C}{x 3 2 0 1 0}

\score[tab, key=G, time=3/4, capo=2, lyrics={A -- maz -- ing _ grace, how sweet the sound}]{
  d4 | "G" g2 ( [ b8 g8 ] ) | b2 a4 | "C" g2 e4 | "G" d2
}
```

Each number stands under its note, on the line of its string, and the thinnest string is the line on top. 0 is the open string, or with a
capo the string at the capo. A note that is tied to the one before has its number in parentheses, for it is not struck again. The words stand
between the staff and the tab. Rests, slurs and marks are on the staff alone.

### The string

The string and the fret are worked out. Who wants another string writes it before the note, or writes the string and the fret in
place of the note:

| Written | What it is |
|---|---|
| `g4` | a note as ever; its string is chosen |
| `3g4` | the same on string 3, `1` for the thinnest string; an accidental stands after it, `2+c'4` |
| `3/0:4` | string 3, fret 0, a quarter |
| `3/0` | the same: a length that is left out is a quarter |
| `2/1:8.>` | string 2, fret 1, a dotted eighth with an accent |
| `6g,&2b2` | two notes [struck together](#notes-struck-together), each on its string |
| `6/3&2/0:2` | the same by string and fret |

A string that is not written is, in this order:

1. for a note that is tied to the one before, the string of that one;
2. the string on which the chord that was named last has this note, by its `\chordshape`, and the thinner one if two have it. This is what the
   hand already holds, and it counts with `chordboxes=false` too;
3. the string with the lowest fret.

Notes that are struck together, in one voice or in the [others](#a-second-voice) too, get their strings together. Each is on a string of its own, those that are written first and then the highest
note first. A string on which a note of another voice still sounds is taken only where there is no other, and that note then ends there. One pitch in two voices at one moment is one
number. The same pitch on two strings is written with both, `1e'&2e'4`.

**Before the first chord name of a score, as in an upbeat, the lowest fret counts.** So it does after a name without a shape.

The fret goes by the key, as the player does: in A, `f4` is played as F sharp, though no sharp is printed beside it. It goes by an accidental before it
in the bar as well.

On the staff a string and a fret are the note that they sound, so a score can be written from a tab, and without `tab` too. The note has the name that the key has
for it. One that is not in the key is a sharp, or in a key with flats a flat, and has its sign. For another name write the note by
its letter.

```texish
\score[tab, key=G, time=4/4]{3/0:4 2/0 1/0 1/3 | 2/1:2 2/2:2- | 2/2:1 ||}
```

### Tab alone

`staff=false` beside `tab` leaves out the staff. What the staff says of the time is then under the lines of the tab:

```texish
\usepackage{music}
\usepackage{chords}
\chordshape{G}{3 2 0 0 3 3}
\chordshape{C}{x 3 2 0 1 0}

\score[tab, staff=false, key=G, time=4/4, chordboxes]{
  "G" r8 [ 3/0:8 2/3:8 1/3:8 ] r8 [ 3/0:8 2/3:8 1/3:8 ] | "C" 2/1:4 1/0 2/1:2 | "G" 1/3:1 ||
}
```

| Length | Under the number |
|---|---|
| whole | nothing |
| half | a stem of half the length |
| quarter | a whole stem |
| eighth and shorter | a whole stem with a flag, or a beam, which is level |

A dot stands beside the stem, at its end by the lines, and that of a whole note beside the number. Rests are in the row of the stems; a whole and a half rest have
a short line of their own there, from which the one hangs and on which the other stands. Where a rest would be in the way, write `s8`, which takes the time and prints nothing.

With a [bass](#a-second-voice) the stems, beams and rests of the notes are over the lines, in every bar, and those of the bass under them:

```texish
\score[tab, staff=false, key=G, time=4/4, bass={6/3:2 4/0:2 | 6/3:1}]{
  r8 [ 3/0:8 2/3:8 1/3:8 ] r8 [ 3/0:8 2/3:8 1/3:8 ] | 1/3:1 ||
}
```

An [inner voice](#a-third-voice) is in the lower row, with the bass or without. What the two have at one moment is one stem if it is as long, and else that of the inner voice stands beside that of the bass.

Slurs and marks are then past the stems of their row, and names, boxes and strums over the upper one.

A slur is over its numbers, and is drawn only where all of them are on one string: there it is a hammer-on or a pull-off. Over several strings it would
say only that the notes share a syllable, and is left out. A tie is not drawn, for the parentheses of the next number say it. Accents and other marks are over the lines. Dynamics
and then words are under the row of the stems; names, boxes, strums and the capo are over the first string, and repeats are as in a staff. The time is printed,
and the key is not, but it counts for the frets: `key=A` belongs there as it does over a staff.

### Another part in the tab

`tabnotes` are notes for the tab alone, and those of the score are then for the staff alone. So a melody that is sung stands over what the guitar picks:

```texish
\usepackage{music}
\usepackage{chords}
\chordshape{G}{3 2 0 0 3 3}
\chordshape{Am}{x 0 2 2 1 0}

\score[key=G, time=4/4, lyrics={When I sur -- vey the _},
  tabnotes={r8 [ 3/0:8 2/3:8 1/3:8 ] r8 [ 3/0:8 2/3:8 1/3:8 ] | r8 [ 3/0:8 2/3:8 1/3:8 ] r8 [ 3/2:8 2/1:8 1/0:8 ]},
  bass={6/3:2 4/0:2 | 6/3:2 5/0:2},
  picking=p i m a p i m a]{
  "G" g2 g4 a4 | b2 "Am" a4 b4 ||
}
```

- **The staff** has the notes of the score as one voice. Words, chord names or boxes, strums, dynamics and hairpins belong to them, and they say which barline is printed.
- **The tab** has `tabnotes`, and [`bass`](#a-second-voice), [`inner`](#a-third-voice) and [`picking`](#the-letters-of-the-picking-hand) with them. It is set as [tab alone](#tab-alone), with its rhythm beside it: over and under the
  lines if there is a bass or an inner voice, and under them if not. Rests, slurs and marks are there too.
- **Its bars** go under those of the notes as the bars of a bass do: from the first whole bar on, or from the upbeat if the first is as short, and with the same warnings. Lines are broken for both parts
  together.
- **Strings** are written or [chosen](#the-string) as elsewhere. A chord that is named over the melody counts for what is picked under it. The key counts in both parts, and an accidental in its own alone.
- **Each has its own barlines**, for each has its own player.

`tabnotes` put the tab there, and `tab` need not be written. With `staff=false` they are an error: what the tab has is then the notes of the score.

### The letters of the picking hand

`picking` is a row of letters under the lowest staff: `p` the thumb, `i` the index, `m` the middle, `a` the ring and `c` the little finger.

```texish
\score[tab, staff=false, key=G, time=4/4, bass={6/3:2 4/0:2 | 6/3:1}, picking={p i m a p i m a | pa}]{
  r8 [ 3/0:8 2/3:8 1/3:8 ] r8 [ 3/0:8 2/3:8 1/3:8 ] | 1/3:1 ||
}
```

There is an entry for each moment at which a note begins, in the notes, in the [bass](#a-second-voice) or in the [inner voice](#a-third-voice). So `pa` goes under `g,&b4` as it does under a `b4` with `g,4` in the bass:

| Written | What it is |
|---|---|
| `p` | one note, with the thumb |
| `pa` | a pinch: a letter for each note that begins there, from the thickest string to the thinnest, which is on top |
| `_` | a moment without letters |

Rests, `s` and a note that is tied to the one before have no entry. One pitch in two voices is one note.

Bars are parted by `|`. **When the notes have more bars, the letters begin again**, as strums do, so one bar is enough for a pattern. **With `||` at the end they do not**:

| Written | What it does |
|---|---|
| `picking=p i m a` | the same letters in every bar |
| `picking={p i m a \|\|}` | in the first bar alone, and after an upbeat in the first whole one |
| `picking={p i m a \| p i m a \| pa}` | each of three bars its own |
| `picking={i \| p i m}` | `i` under an upbeat of one note, and `p i m` in every bar after it |

The letters begin with the first whole bar. Where there is an upbeat, a first bar of letters that fits it stands there, if others follow.
A last bar that lacks the upbeat takes as many as it has room for, and a bar in which no note begins has none.

They go with a staff, with a tab or with both. Under a staff alone they are between the dynamics and the words, and under a tab alone before the dynamics, next to the stems. Notes
move apart where the letters need the room, and a line of music without letters has no row for them.

### Strings and capo

The tuning is written in the letters of the notes, from the thickest string to the thinnest: `e, a, d g b e'` for the guitar. Guitar music is written
an octave over its sound, and the tuning as it is written. The tab has as many lines as the tuning has strings:

```text
\set musictuning {g c e a}
\score[tab, tuning={d, a, d g b e'}]{…}
```

The first is for all scores from there on, a ukulele; the second for one score, a guitar whose thickest string is tuned down.

`capo=3` prints "Capo 3" over the start of the first line. It changes nothing else: notes, names and frets are those of the shapes that the hand plays.

## Settings

Set them after `\usepackage{music}` and before `\score`. A length in `em` goes by the type of the text, and a bare number is points.
Set a number or a word with `\set`, a length in `em` or a style with `\newcommand`.

| Name | What it is | Default |
|---|---|---|
| `musicgap` | from one line of the staff to the next; the whole score goes by it | `0.5em` |
| `musicnote` | from a quarter note to the next, before a line is spread to its width, in a score whose bars have few shorter notes; more where short notes are the rule | 3 times `musicgap` |
| `musicspacing` | how many times that a half note has; every doubling adds as much again, and `1` adds nothing. Under strums a note of twice the length always has twice as much | `1.4` |
| `musicleft` | from the left end to the first note, where only the clef is before it | 5 times `musicgap` |
| `musicpad` | the least room above and below the staff; the clef, the signs, the notes and the words take more where they need it | 3.75 times `musicgap` |
| `musiccolor` | the ink of the whole score, its words too | `drawingcolor` |
| `musicfont` | the music font: `bravura`, or `petaluma`, which looks written by hand | `bravura` |
| `musiclyricgap` | the least space between two syllables; a hyphen between them has half of it on each side | `0.55em` |
| `musiclyricdrop` | from the lowest line of the staff to the words | 3.25 times `musicgap` |
| `musicchordsize` | the size of the type of the chord names | 2.7 times `musicgap` |
| `musicchordgap` | the least space between two chord names | `0.65em` |
| `musicchordsupscale` | the size of the 7 of G7, as a fraction of that of the name | `0.7` |
| `musicchordsupraise` | how far it is raised, as a fraction of the size of the name | `0.4` |
| `musicchordrise` | from the highest line of the staff to the chord names or boxes; notes, slurs and strums under them raise them, a box by as much as they go over the staff | 1.1 times `musicgap` |
| `musicwidth` | how wide a score may be | the width of the line |
| `musicsystemgap` | the space between the lines of a long score | `0.6em` |
| `musiclyricstyle` | style of the words | `drawingstyle` |
| `musicchordstyle` | style of the chord names | `drawingstyle`, `\sffamily`, `musicchordsize` |
| `musicchordsignstyle` | style of the flats and sharps in them | `musicfont`, 0.95em |

The lines are drawn in these thicknesses, in parts of `musicgap`: a line of the staff 0.1, a stem 0.13, a ledger line 0.18, a
barline 0.19, a beam 0.5, a slur and a tie 0.08 at the ends and 0.185 in the middle, and the line after a word 0.1.

Of the chord boxes. The rest of a box goes by [the settings of chords](https://github.com/texish/chords#settings), as
`chordstrings` for another instrument.

| Name | What it is | Default |
|---|---|---|
| `musicchordboxes` | `true` for boxes in every score that does not say otherwise | `false` |
| `musicchordboxscale` | the size of a box, as a part of one by `\chord` | `0.5` |
| `musicchordboxstyle` | style of the name over a box. Its size is not that of the box: `\addto\musicchordboxstyle{\fontsize{1.3em}}` makes the names alone larger | `musicchordstyle` |
| `musicchordboxfrets` | how many frets are drawn, where a chord does not need more | `3` |
| `musicchordboxgap` | the least space between two boxes | `0.6em` |

Of the strums.

| Name | What it is | Default |
|---|---|---|
| `musicstrumheight` | how long an arrow is | 2 times `musicgap` |
| `musicstrumwidth` | how wide its head is | 1.2 times `musicgap` |
| `musicstrumrule` | the thickness of its lines | 0.13 times `musicgap` |
| `musicstrumhead` | `open`, a head of two strokes, or `solid`, a triangle | `open` |
| `musicbasssize` | the ring of a bass note, across | 2.4 times `musicgap` |
| `musicbassrule` | the thickness of that ring | 0.13 times `musicgap` |
| `musicbassstyle` | style of the number in it | `drawingstyle`, 0.8em, bold |
| `musicstrumgap` | the least space between two strums; a beat with two of them has room for both, and the others of its line are as long | `0.6em` |
| `musicstrumrise` | from the highest line of the staff to the foot of the strums, more over high notes | 0.6 times `musicgap` |
| `musicstrumsep` | from the strums to the chord names or boxes over them | 0.6 times `musicgap` |

Of the tab and the capo.

| Name | What it is | Default |
|---|---|---|
| `musictuning` | the open strings, from the thickest to the thinnest | `e, a, d g b e'` |
| `musictabgap` | from one line of the tab to the next | 1.5 times `musicgap` |
| `musictabdrop` | from the lowest ink of the staff, with its notes, or of the words under it, to the first line of the tab, or with `tabnotes` to the stems over that | 2.5 times `musicgap` |
| `musictabstyle` | style of the frets | `drawingstyle`, `\sffamily`, 1.9 times `musicgap` |
| `musicpickingstyle` | style of the letters of the picking hand | `musiclyricstyle`, `\itshape`, 2.4 times `musicgap` |
| `musiccapostyle` | style of "Capo 3" | `musiclyricstyle` |
| `musiccaponame` | the word itself, for another language: `\renewcommand{\musiccaponame}{Capodastre}` | `Capo` |

## Messages

Unless the time is `none`, a bar that is too long or too short for it is a warning:
`\score: bar 1 lasts 3/4, and the time is 4/4`. Look for a missing length: a note without one is a quarter. The first bar may
be short, as an upbeat, and the last then lacks as much.

A note in a beam that is no eighth. It needs its length, `[ c8 d8 ]`:

```texish error
\score{[ c d ]}
```

```text
\score: the note 'c' in a beam has the length 4, and a beam joins eighths and shorter notes, as c8 and c16 (line 1, column 1):
```

More syllables than notes:

```texish error
\score[lyrics=one two three]{c4 d4}
```

```text
\score: there are 3 syllables, and 2 notes to sing them; what is over is left out (line 1, column 1):
```

A tie to another pitch. For a slur write `( c4 d4 )`:

```texish error
\score{c4- d4}
```

```text
\score: the tie of 'c4-' goes to 'd4', and a tie joins two notes of one pitch; ( and ) make a slur (line 1, column 1):
```

A length, a mark or a tie within notes that are struck together. They stand at the end, `g,&b4`:

```texish error
\score{g,2&b4}
```

```text
\score: 'g,2&b4' has a length within it; notes that are struck together have one, at the end (line 1, column 1):
```

A space beside the `&`:

```texish error
\score{g, &b2}
```

```text
\score: '&b2' has no note on one side of its &; notes that are struck together are joined by & without spaces, as in g,&b2 (line 1, column 1):
```

A chord that is to have a box, and has no shape. Its name stands alone:

```texish error
\usepackage{music}
\usepackage{chords}
\score[chordboxes]{"D" d4 f4}
```

```text
\score: the chord 'D' has no shape, and its name stands without a box; say before the score which frets it has: \chordshape{D}{…} (line 3, column 1):
```

Boxes without the package that draws them:

```texish error
\score[chordboxes]{"D" d4 f4}
```

```text
\score: the package chords draws the boxes of chords, and it is not loaded: write \usepackage{chords} (line 1, column 1):
```

A bar of strums that is not as long as the time, or with `time=none` as the bar of the notes under it:

```texish error
\score[time=3/4, strums=d1]{g4 a4 b4 ||}
```

```text
\score: bar 1 of the strums lasts 4/4, and the time is 3/4 (line 1, column 25):
```

A bass note whose string is not known. Write `5b4`, or give the chord a shape:

```texish error
\score[strums=b4 d4]{"A" a2}
```

```text
\score: the bass note 'b4' needs its string, as in 5b4, or a chord with a \chordshape before it, whose lowest string it takes (line 1, column 1):
```

A bar of the bass that is not as long, and bars that it has too few or too many of. For `tabnotes` the same is said of `the tab`, and for `inner` of `the inner voice`, which may have too few:

```texish error
\score[time=3/4, bass={g,2 | g,2.}]{g2. | a2. | b2. ||}
```

```text
\score: the bass has 2 bars, and the notes have 3; the last has none (line 1, column 30):
\score: bar 1 of the bass lasts 2/4, and the time is 3/4 (line 1, column 24):
```

A chord name in the bass. It stands among the notes:

```texish error
\score[bass={"G" g,1}]{g1}
```

```text
\score: the bass has '"G"', which belongs among the notes: chord names, dynamics and hairpins stand there (line 1, column 1):
```

Two notes that begin together and want one string. Write another string for one of them, or none:

```texish error
\score[tab, bass={3/2:1}]{3/0:1}
```

```text
\score: '3/0:1' and '3/2:1' are both on string 3, and a string sounds one at a time (line 1, column 1):
```

More notes struck together than strings that have them. The highest gets its string first, so a string that is written for one of them may free another:

```texish error
\score[tab]{e,&f,1}
```

```text
\score: there is no string left for a note of 'e,&f,1'; write the strings of the others, as in 6g, (line 1, column 1):
```

Letters of the picking hand that do not fit their bar. Where they have begun again, the bar of the notes is named too: `and in bar 16 notes begin at 1 moment`:

```texish error
\score[time=3/4, picking=p i]{g4 a4 b4 ||}
```

```text
\score: bar 1 of the picking has 2 entries, and notes begin there at 3 moments (line 1, column 26):
```

A pinch with too many letters or too few:

```texish error
\score[bass=g,1, picking=p]{b1}
```

```text
\score: the picking 'p' is for 1 note, and there are 2 (line 1, column 26):
```

What is no finger:

```texish error
\score[picking=p x]{g2 a2}
```

```text
\score: 'x' is no finger; they are p, i, m, a and c, or _ for none (line 1, column 1):
```

A part for the tab under a staff, and no staff:

```texish error
\score[staff=false, tabnotes={3/0:1}]{g1}
```

```text
\score: with staff=false there is no staff for the notes, and tabnotes are for a tab under one; for tab alone write what the tab has as the notes of the score: \score[tab, staff=false]{…} (line 1, column 1):
```

Neither a staff nor a tab:

```texish error
\score[staff=false]{g4}
```

```text
\score: there is neither a staff nor a tab: write tab too, for tab alone (line 1, column 1):
```

A note on a string that is higher than it. Choose a thicker string, or leave the string out:

```texish error
\score[tab]{3e4}
```

```text
\score: the note '3e4' is lower than string 3, which is 'g' where no finger is on it (line 1, column 1):
```

A mark or a tie straight after a fret. They come after a colon, as the length does, `3/0:>` or `3/0:4>`:

```texish error
\score[tab]{3/0>}
```

```text
\score: the note '3/0>' needs its string and its fret, as in 2/1, and its length after a colon, as in 2/1:8 (line 1, column 1):
```

## Beside LilyPond

`comparison/` has short pieces written twice, for texish and for LilyPond, and a script that sets both and puts the pages under one
another, with one that measures them. It is how the engraving is tried; the package takes nothing from LilyPond.

```sh
comparison/compare.zsh out new=$(which texish)
```

## What it does not do

There is one staff with three voices at the most, and no two staves joined for a piano. There are no triplets, no grace notes, no first and second endings of a repeat, and no change of key, time or clef within a score. It makes no sound.
