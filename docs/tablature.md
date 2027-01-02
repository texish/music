# Tablature, pinches and more voices

The design of what `\score` gets for fingerpicking on the guitar. All [pieces](#the-order-of-building) are built: repeat signs, the tab staff, tab alone, the second voice, and the letters of the picking hand, which are version 1.4.0, and after it
pinches with `&` and the third voice, `inner`. Besides them a tab can have [another part](#another-part-in-the-tab) than the staff. The words "today" and "now" mean version 1.3.1, which has one voice on one staff.

## In short

```text
\score[tab, key=G, time=3/4, capo=2, bass={g,2. | g,2. | c2. | g,2}, lyrics={A -- maz -- ing _ grace, how sweet the sound}]{
  d4 | "G" g2 ( [ b8 g8 ] ) | b2 a4 | "C" g2 e4 | "G" d2
}
```

It is a score as before, with additions in its options. `tab` puts a tab staff under the staff. `bass` is a second voice, held while
the melody goes on. `capo` prints "Capo 2". The strings and frets are worked out: the melody begins on 4/0, 3/0 and 2/0, and
the bass notes are 6/3, 6/3, 5/3 and 6/3.

**A score without the new options and the new signs in its notes is set exactly as it is now.** The one exception is a repeat sign
at the end of a line or beside another barline, which is a fault today ([Repeat signs](#repeat-signs)).

## The syntax

### The options

| Option | What it is | Default |
|---|---|---|
| `tab` | a tab staff under the staff | `false` |
| `staff` | the staff of five lines; `[tab, staff=false]` is tab alone | `true` |
| `tuning` | the open strings from the thickest to the thinnest, as they are written on the staff | `musictuning` |
| `bass` | a second voice, the lowest | none |
| `inner` | a third voice, between the two | none |
| `picking` | the letters of the picking hand | none |
| `capo` | the fret of the capo, printed at the start | none |
| `tabnotes` | notes for the tab alone, under a staff with others | none |

`tab` and `staff` are switches as `chordboxes` is, so a bare `tab` works anywhere among the options, and a misspelt value is an error.

**Both staves come from one input**, unless the tab has [another part](#another-part-in-the-tab). The tab is another view of the same notes, and with two lists every correction would have to
be made twice, and a slip would print two staves that disagree. What a tab says and a staff does not, the string, is said at the note.

### A note and its string

The string stands before the note, as it does in the strum `5b4`. Or the string and the fret are written in place of the note:

| Written | What it is |
|---|---|
| `g4` | a note as ever; its string and fret are [chosen](#the-string-that-is-chosen) |
| `3g4` | the same on string 3; the fret is worked out, here 0 |
| `3/0:4` | string 3, fret 0, a quarter |
| `3/0` | the same, for a length that is left out is a quarter |
| `2/1:8.>` | string 2, fret 1, a dotted eighth with an accent |

Nothing that is valid now begins with a digit, so these forms are free. String 1 is the thinnest, as in the strums. The colon
parts the length from the fret, which may have two digits. An accidental goes between the string and the letter: `2+c'4`.

On the ordinary staff `2/1:4` is printed as the note that it is, C. So a score can be written from a tab. The name of the note goes by
the key: if the key has the pitch, it is that note without a sign; otherwise it is a sharp in C and in the keys with sharps, and a flat in the
keys with flats. It gets a sign, a natural too, where the key or an earlier sign in the bar makes one necessary. Who wants another name writes
the note by its letter.

### A pinch

Notes that are struck together and last as long are joined by `&`, without spaces. The length, the marks and the tie stand once, at the end:

```text
\score[tab]{g,&g2 g,&b2 | 6g,&2b2 6/3&2/0:2 ||}
```

The parts can have any order. They are one note to the beams, the slurs, the words and the count of the bar. A
tie goes from each of them to the note of the same pitch in the next. One that the next does not have ends there, and only if they have none in common is it a warning.

One pitch twice is a mistake, unless it is written on two different strings, as `1e'&2e'4`: that is a unison of two strings, with two heads beside one another.

One token stays one moment in time. That is what the package is built on, and why the sign joins, rather than being a pair of
brackets with spaces between, as in `< g, b >4`; besides, `<` and `>` are the hairpins.

### Two voices and three

`bass` has a lower voice, in the syntax of the notes, with pinches, beams, slurs, ties and rests. `inner` has a voice between the
bass and the notes, for what sounds while both are held.

- Their bars are parted by `|`. They go under the bars of the notes in order and, as with the strums, begin with the first whole bar,
  unless their own first bar is as short as the upbeat. They do not begin again when the notes have more: a bass follows the
  harmony.
- `s8` is time without a sign, in every voice. `r8` is a rest that is printed.
- Which barline is printed is said in the notes alone.
- Chord names, dynamics, hairpins and words belong to the notes, and none of them stand in `bass` or `inner`.

Use a pinch where all its notes last as long, and a voice where one is held or has a rhythm of its own.

### The letters of the picking hand

`picking` is a row, as the words and the strums are, so that the notes stay easy to read: `picking=p i m a p i m a`.

There is an entry for each moment at which a note begins, in any voice. `p`, `i`, `m`, `a` and `c` are the thumb, the index, the
middle, the ring and the little finger. `pa` is a pinch: a letter for each note that begins there, from the thickest string to the
thinnest. `_` is a moment without letters. Rests, `s`, and a note that is tied to the one before have no entry. Bars are parted by
`|`, and begin again when the notes have more, as those of the strums do, with the same rule for an upbeat: a first bar of letters that fits the
upbeat, with an entry for each moment and a letter for each note, is that of the upbeat, if others follow it.

**`||` at the end says that they do not begin again.** `picking={p i m a p i m a ||}` has letters in the first bar, after an upbeat in the first whole one, and none
after it, and there is no warning. A pattern that stays the same is often printed so.

One pitch in two voices is one note here, as it is one number in the tab, unless it is written on two strings. So the same letters go with a tab and without.

A bar that begins again is no mistake under a bar in which no note begins, and it has no letters there; nor in a last bar that lacks the upbeat, where what is over is left out.
A bar of `_` alone is for a bar in which no note begins.

The letters are in a row under the lowest staff, a pinch with its thinnest string on top. With the ordinary staff alone the row is between
the dynamics and the words. The first row is as far from the lines as words are, `musiclyricdrop`, or 0.6 times `musicgap` clear of the notes, the numbers, the stems or the dynamics
over it, if that is farther. A line of music without letters has no room for them, and one without a pinch has room for one row.

### Another part in the tab

A hymn that is sung while the guitar picks has a melody that is not played, and a part for the guitar that is not sung. The staff has the one and the tab the other:

```text
\score[key=G, lyrics={When I sur --}, bass={6/3:2 4/0:2}, picking=p i m a p i m a,
  tabnotes={r8 [ 3/0:8 2/3:8 1/3:8 ] r8 [ 3/0:8 2/3:8 1/3:8 ]}]{"G" g2 g4 a4}
```

The notes of the score are then the staff and nothing else, and `tabnotes`, `inner`, `bass` and `picking` the tab and nothing else. What was left open is decided as the page decides it for tab alone:

- **The form.** The notes were to be written `tab={…}`, in the option that is the switch too. texish 0.0.9 has no option that is both: a switch takes `true` or `false`, and an option that is a text cannot be named alone, as `[tab]` is. So
  they have an option of their own. Where texish gets such an option, only the head of `\score` and the name in two messages change.
- **The staff** is one voice with its usual stems, also where the tab has a bass. Slurs, ties and marks are as there is nothing under it.
- **The rhythm** is at the tab: under it for one voice; with a bass or an inner voice the notes are over it, from end to end, and these under it.
- **The moments** of both parts are one set of columns. So a number is in the middle under the note that is sung with it, and the distances go by the shortest note of either. The heads, dots and signs of one part are not in the way of the other, and
  need no room of it.
- **Bars** are those of the notes: upbeat, repeats, double bars and the ends of lines. `tabnotes` are read as `bass` is, and get its warnings, with `the tab` for the name.
- **Barlines** are not drawn through from the staff to the tab, with words between them or without, as is usual between a singer and a player. The thin rule at the start of a line joins the two.
- **Chord names and boxes** stand over the staff, among the notes of the melody, and count for the strings of the tab from the moment at which they stand. None are in `tabnotes`, as none are in `bass`.
- **Accidentals.** The key counts in both. An accidental holds in its own part, for the singer does not read the tab, nor the other way round. `tabnotes` by letters are read as tab alone is: the fret says it, and no sign is drawn.
- **`tuning`** is that of the tab. **`capo`** is printed over the first line, and changes nothing: melody and tab are both as the hand plays them.
- **Slurs, ties, rests and marks** of the tab are as in tab alone: a slur on one string only, a tie as parentheses, rests in the row of the stems.
- **Letters** have an entry for each moment at which something begins in the tab. What is sung has none.
- **The distance.** `musictabdrop` is from the lowest ink of the staff, or of the words or the dynamics, to what the tab has over its lines: the stems, if there are some there. The letters are clear of the row under it, as in tab alone.

`musicOnStaff` and `musicOnTab` do what they are given for one of the two parts, the second as if the tab stood alone, with `msStaff` false and the measures of its lines. So what plans and draws a tab alone is used as it is.

### The capo

`capo=3` prints "Capo 3" over the start of the first line, at its left end, clear over what is there. It changes no note: the
notes, the chord names and the frets are those of the shapes that the hand plays, which is how guitar music is written. Fret 0
is the string at the capo.

### Repeat signs

They work today, and the README is mistaken when it says that there are none. `|:` and `:|` are printed with the right rules
and dots and with room for them, at the start of a score, within it, in the middle of a bar, and under strums. Three things are wrong:

1. A line may end after `|:`, and the sign is then at the end of the line before the part that is repeated. The line must break
   before it: it ends with a plain barline, and the next one begins, after its clef and key, with `|:`.
2. `| |:` prints both barlines side by side. A plain barline next to a repeat sign has to disappear into it.
3. `:| |:` prints two whole signs, with two thick rules. The sign for it is one thick rule between two thin ones, with dots on
   both sides.

### Settings

| Name | What it is | Default |
|---|---|---|
| `musictuning` | the open strings | `e, a, d g b e'` |
| `musictabgap` | from one line of the tab to the next | 1.5 times `musicgap` |
| `musictabdrop` | from the lowest ink of the staff, with its notes, or of the words under it, to the first line of the tab | 2.5 times `musicgap` |
| `musictabstyle` | style of the frets | `drawingstyle`, `\sffamily`, 1.9 times `musicgap` |
| `musicpickingstyle` | style of the letters | `musiclyricstyle`, `\itshape`, 2.4 times `musicgap` |
| `musiccapostyle` | style of "Capo 3" | `musiclyricstyle` |
| `musiccaponame` | the word itself, for another language | `Capo` |

The letters have the height of an x, and are read from as far away as the frets. At 2.4 times `musicgap` an x is about 0.95 times `musicgap` high, and a figure of the frets 1.3; at 0.8em, the
size that was planned, it is 0.65, and too small from a music stand.

Guitar music is written an octave over its sound. The tuning is therefore given as it is written, in the same letters as the
notes: the open thin string is `e'`, in the top space of the treble staff. The tuning also says how many lines the tab has:
`\set musictuning {g c e a}` is a ukulele and has four, and `tuning={d, a, d g b e'}` is a guitar with its thickest string tuned down.

## Three test pieces

They are those of the guitar course. With the rule for the strings, the letters of the notes alone would give every fret in them.

### 1. A first exercise, tab alone

```text
\score[tab, staff=false, key=G, time=4/4, chordboxes,
  bass={6/3:2 4/0:2 | 5/3:2 4/2:2 | 4/0:2 5/0:2 | 6/3:1},
  picking={p i m a p i m a | p i m a p i m a | p i m a p i m a | pa}]{
  "G" r8 [ 3/0:8 2/3:8 1/3:8 ] r8 [ 3/0:8 2/3:8 1/3:8 ] | "C" r8 [ 3/0:8 2/1:8 1/0:8 ] r8 [ 3/0:8 2/1:8 1/0:8 ] |
  "D" r8 [ 3/2:8 2/3:8 1/2:8 ] r8 [ 3/2:8 2/3:8 1/2:8 ] | "G" 1/3:1 ||
}
```

What is drawn:

- The sign TAB and the time; over each bar the box of its chord, or its name without `chordboxes`.
- Over the tab the stems of the upper strings, each three joined by a level beam, and before them the eighth rest, over the bass note of the beat.
  **The rests are shown in tab alone**, since nothing else says that the upper strings begin after the beat. Written `s8`, they are not, and the
  rhythm then reads from the bass.
- Under the tab the half stems of the two bass notes, at 1 and at 3.
- In bar 4 the numbers 3 and 3, on strings 1 and 6, exactly under one another. They are whole notes and have no stems.
- Under it all the row p i m a p i m a, and in bar 4 an a over a p.

Without `staff=false` the staff is over it, with the rests there, the upper notes with stems up and the half notes with stems down. **The tab
under a staff has neither rests nor stems.** With letters the upper strings are `r8 [ g8 d'8 g'8 ]` in the bar of G, and the bass is `g,2 d2`.

### 2. "Amazing Grace" with the melody on top

```text
\score[tab, key=G, time=3/4,
  bass={g,2. | g,2. | c2. | g,2},
  picking={i | pi m i | pm i | pi i | pi},
  lyrics={A -- maz -- ing _ grace, how sweet the sound}]{
  d4 | "G" g2 ( [ b8 g8 ] ) | "G" b2 a4 | "C" g2 e4 | "G" d2
}
```

What is drawn:

- The staff, with the melody's stems up and the bass's down, in every bar but the upbeat, where there is no bass and `d` stands as in one voice
  (its stem is up too, for it is low). The notes are where they are written, an octave over the sound, with a plain treble clef.
- On "one" the two heads are over one another, and in the tab their two numbers: 3/0 and 6/3, 2/0 and 6/3, 3/0 and 5/3, 4/0 and 6/3.
- The slur is over the two eighths, as the melody is the upper voice. It is not in the tab: here it says that the two share a syllable, and in a tab
  it would say that the second is not struck.
- **The words are between the staff and the tab**, below the lowest bass note. They belong to the melody, and the singer reads them
  with the staff. Under the tab they would be next to the letters p i m a, and would look like them. There is no option for it.
- The upbeat has its own bar in `picking`. The bass begins by itself with the first whole bar. The last bar lacks the upbeat, in
  both voices, and there is no warning.

### 3. The same with the chord filled in

```text
\score[tab, key=G, time=3/4,
  bass={g,2. | g,2. | c2. | g,2},
  inner={s4 d4 s4 | s4 d4 s4 | s4 e4 s4},
  lyrics={A -- maz -- ing _ grace, how sweet the sound}]{
  d4 | "G" g2 ( [ b8 g8 ] ) | "G" b2 a4 | "C" g2 e4 | "G" d2
}
```

`inner` ends with the third whole bar. The last one has no third voice, and for `inner` that is no mistake.

What is drawn: piece 2, and on beat two a quarter with its **stem down**, 4/0 in the tab in bars 1 and 2, and 4/2 in bar 3. It has a column
of its own between the held half note and beat three, and the distances there are those of quarters. The stem goes down so that all stems up are the melody: the eye follows the
tune through them. With its stem up, the E on beat two of bar 3 would look like a melody note, as the next one is the same E.

Strings 3, 4 and 6 sound together, and no two voices want the same one. In bar 3 the E of the melody takes string 4 after the inner note has ended.

More than three voices are not made.

## The pitch and the string

### The pitch

"An accidental is printed as it is written. It is not worked out from the key", says the README, and that stays so. The course
writes `f4` in the key of A, and its reader plays F sharp. The fret has to be that of the sharp. So the pitch of a note is, in
this order:

1. that of its own accidental, if one is written;
2. that of the note that is tied to it, over a barline;
3. that of an earlier note of the same letter and octave in the bar, in any voice, in the order of time, if an accidental was written there;
4. that of the key.

### The string that is chosen

A string that is written is always taken. For the others, one moment after the other, with the highest note of a moment first:

0. A note that is tied to the one before is on the string of that one: it goes on there, whatever chord is named in between.
1. A string is free if no other note of the moment has it. Strings that are written are given out first.
2. If a chord is named there and has a `\chordshape`, a note that is in the shape, pitch for pitch, is on the string that has it.
   This is what the hand already holds. If the shape has the pitch twice, it is the thinner string.
3. Otherwise it is the string with the lowest fret, which is the highest open string that is not over the note: the open position.
4. A string on which a note of another voice is still held counts as taken in steps 2 and 3, if there is another. If there is
   none, the note takes it, and the held note ends there, as it does on the instrument.

A chord counts from its name to the next name. It counts with `chordboxes=false` as well, for the shapes belong to the
document. A shape with another number of strings than the tuning is not looked at.

There is no search for the best fingering of a whole phrase: it could change a fret at one end of a line because of a new note at the other,
and a teacher wants to be able to foresee the result. Whoever plays higher on the neck writes the string, or names the chord.

Notes of one pitch at one moment, in two voices, are one fret on one string.

## The tab staff

- **Lines.** As many as strings, as thin as those of the staff, `musictabgap` apart. String 1 is on top.
- **Frets.** The middle of the number is under the middle of the head. The line is not drawn behind it: it is drawn in pieces, with
  0.25 times `musicgap` of white on each side of the number. A piece that would be shorter than that white is left out, for it looks like a speck. Nothing is covered with white, so a tinted page is right too.
- **Clef.** The sign TAB from the music font, U+E06D, or U+E06E for four strings or fewer. Both fonts have both. The key is never in the
  tab, and the time only if it is alone.
- **Barlines** have the same places on both staves. Between the staves they go through, unless there are words between: there
  each staff has its own, as in songs. At the start of every line one thin rule joins the two staves. The dots of a repeat are
  in the spaces on either side of the middle.
- **A tied note** has its fret in parentheses, `(3)`: it goes on and is not struck again. This is the same under a staff, alone,
  and on a new line.
- **A slur** is in tab alone, and not in a tab under a staff, which has it. It is drawn only where all its notes are on one string, whichever voice they are in: to a guitarist
  a curve between two frets is a hammer-on or a pull-off. Over several strings it would say only that the notes share a syllable, so it is left out without a warning, and
  takes no room. It is over the numbers, or where the stems are on its side, over those; the slurs of the bass are under its stems.

From top to bottom a line of music has: the capo; chord names or boxes; strums; the staff; dynamics; words; the tab; the
letters. With tab alone it is: the tab, the letters, dynamics, words.

### The rhythm of tab alone

It is outside the lines, and no stem ever crosses a number:

| Length | Sign |
|---|---|
| whole | no stem |
| half | a stem of half the length |
| quarter | a whole stem |
| eighth and shorter | a whole stem with a flag, or a beam, which is always level |

One voice has its stems under the tab. With more voices those of the notes are over it, and those of `bass` and `inner` under it, in every bar of the score. Names, boxes and strums are
clear of the whole row over the tab, so that they are on one line over one line of stems. A dot
stands to the right of the stem at its foot, by the tab; that of a whole note follows the number. A rest stands in the row of the
stems of its voice, never among the numbers, where at the same moment another voice may have one. The whole and the half rest have
there the short line that the font has for them outside a staff, U+E4F4 and U+E4F5.

The row begins 0.6 times `musicgap` past a number on the outermost string. A whole stem is 3.5 long, as in a staff, and all of them are longer where
a flag, the bars of a beam, or a rest under a beam need it, so that they end on one line; the edge of a beam is on that line too. `musicRowPlan` reckons a row outwards from the lines, by
`msUpOf` on either side, so that the notes can have one over the tab when there is a bass.

A tie is not drawn: the parentheses say it. Articulations and fermatas are over the lines, and over a slur; between the lines they could be taken for part of a number. With more voices
they are past the stems of their row, those of the lower voices under the tab.

**`bass` and `inner` share the row under the tab.** What begins in both at one moment and is as long is one stem, one rest and one beam, as [on a staff](#several-voices-on-a-staff). If it is not as long, the stem or the rest of `inner`
is to the right of that of the bass by the width of a head and a stem, as its head is there, or farther past a flag, a dot or a rest: on one another, a half note and a quarter would look like a quarter. The numbers stay over one another.
A stem under a beam of the other voice ends a quarter of a space before the beam, for it would otherwise look like one of its own. Two notes that begin together have their marks once. A whole rest in a bar in
which the other of the two has something stands at the beginning of the bar.

## How it fits into the package

### Places and moments

Now everything is known by the place of a token in `msList`, and a token has one step (`msStepOf`), one length and one
column. Under strums there are columns without a token of the notes (`skTok`, `skPart`, `skCol`). Three changes carry the rest:

1. **The heads of a place.** `msHeadsOf[i]` has the heads of a place from the lowest to the highest, each with its step,
   accidental, pitch, string and fret. `msStepOf` gives way to `musicLowStep(i)` and `musicHighStep(i)`, which are equal for a
   single head; so every reckoning of today comes out as it does.
2. **The tokens of the other voices** come after those of the notes in the same list, and `msMany` is the last place of the notes. All
   that is known by place works for all. `msVoiceOf[i]` has the voice, and a line of music has a range of places in each. A
   barline of the bass has no column of its own: that of the barline in the notes is taken for it.
3. **Moments.** After the lists are read, `musicMoments` puts the beginnings of all notes, rests and strums of each bar in the
   order of time. Each time that occurs is one column. It takes over what `musicStrumsOver` does for the strums alone.

### The distances

How far a column is from the next goes by the time between them: it is the `musicIdeal` of a note as long as that. So two quarters in the
bass under a half note stand as far apart as quarters do, and where a dotted half is held and another voice has a quarter on beat two, beat one has
the room of a quarter. The part of the held note's room that falls there would be less than that, as the room does not grow in proportion to the time, and what
is left for the other beats would be too much.

A cross rhythm is the exception. In two dotted quarters against three quarters the second dotted quarter begins in the middle of a quarter. With an
eighth's room for each half, this quarter would be wider than the two others, though nobody counts eighths there. So a time that is shorter than the
shortest note which sounds around it, and no whole number of times as long as any note, rest or `s` that hangs together with it, has its share of that
shortest note. In a syncopation there is always an eighth, or an `s8`, that the voices are apart by, so its steps are even. `musicMomentsCut` does this,
and only where a time is not as long as the shortest note that sounds in it: with one voice, and with voices that move together, there is no such time.

`musicShortest` finds the shortest note of a bar over all voices. Under strums the distances are in proportion to the time, as now.

`musicPlace`, `musicFill` and `musicBreakShare` know only columns, and stay. What the notes need of one another is given to them
in `msNeeds`, with these additions:

- the needs along one voice are found as now, for each by itself;
- a note needs room from what is in the column before, in whichever voice: for its accidentals, and for heads that are
  moved aside;
- two numbers that follow one another on one string need their widths and 0.6 times `musicgap`, parentheses counted. One digit
  never decides, for a head is wider;
- letters of the picking hand need their widths, and 0.6 times `musicgap`.

A head that is moved to the left of the stem, and every column of accidentals, are ink to the left of the place, as an accidental
is now. So a melody stays on its line, and the first note of a score gets its room through `spFirstAcc`.

### Several heads on a stem

- **The stem** goes by the head that is farthest from the middle line, and down if two are as far. It begins at the head that is
  far from its end, and ends an octave after the one that is near. In a beam the near heads decide how high it is, and the far
  ones which way.
- **Seconds.** The heads are gone through from the one at the foot of the stem. A head that is a second from the one before is
  set on the other side of the stem, unless that one is there already.
- **Accidentals** are in as few columns as they can be: the highest next to the heads, then the lowest, then the second highest
  and so on. Each takes the nearest column in which no sign is nearer to it than a seventh, six steps.
- **Dots** are in one column to the right of all heads. That of a head on a line is in the space above, and if another has it, in
  the space below. Where that has one too, as in a cluster, it is in the nearest space that is free.
- **Ledger lines** go as far as the outermost head, and are longer where a head is moved aside.
- **Ties** of the upper half are over, of the lower half under, and a middle one is on the side away from the stem. In two voices
  all are on the side of their voice, and beside a flag all are away from the stem. They begin after all heads of the pinch and end before all of the next. **Slurs and
  marks** go by the outer head, as now.

### Several voices on a staff

- **Stems** of the notes go up and those of `bass` and `inner` down, in every bar in which one of these has a note or a printed rest. A bar in
  which they have only `s`, or nothing, is set as one voice is.
- **Curves and marks.** Slurs, ties and marks of the notes are over them, those of the others under them. Marks are as far from the end of a stem as they are from the edge of a head, and
  a tie begins and ends beside a stem that is on its side, as a slur does.
- **Rests** of the notes are two spaces up and those of the bass two down from where they are, and farther, by whole spaces, until they are clear of the
  other voices by a quarter of a space. Those of `inner` are in the usual place, or the fewest whole spaces from it at which they are clear of the heads and the stems of the others; that is under the bass where there is no room between, and never over the
  notes, for there it would be read as a rest of theirs. Rests of the same length that begin together are one, in the usual place, or clear of what the third voice has. A rest of the notes and one of the bass are two if `inner` has something between them.
- **Shared heads.** Two notes of one pitch are one head with two stems, if both heads are black, or both are those of half notes, and both or neither have a dot.
  Otherwise they are side by side, that of the notes on the left; so are two whole notes, which have no stems to show that they are two. `bass` and `inner` have stems on one side, and so share one only if their lengths are the same.
- **Seconds** between the voices, and voices that cross: the head of the notes is on the left and the other on the right, so
  that the two stems are in line, one above the other. The notes stay in their place and the lower voice gives way. Where the voices cross, both stems are between the heads and go past one another,
  so the lower voice is a quarter of a space farther, and as much past a flag.
- **`bass` and `inner` at one moment** with the same length are one stem with both heads, which are placed as those of a pinch; their marks are those of one note. Under beams that is so if all notes of the one beam are on stems of
  the other, and this is then the beam of both. With different lengths the heads of `inner` go to the
  right by the width of a head and a stem, so that each has its own stem. A whole note of `inner` has none, and keeps its place unless it is a second from the bass or lower. A tie from a head that is moved is as long as from
  another.
- **Accidentals** of a moment are placed for all voices together, by the rule above. A sign that two have on one pitch is
  printed once.
- **Dots** of the lower voices go to the space below for a head on a line. That of a bass with an inner note to its right is past the stem of this, and past its head if that is beside the dot.
- **What is not solved**: a beam of `inner` over a bass that moves under it is crossed by the stems of the bass, for all of them go down.

### Two staves

They are one picture with one set of columns, so what is over one another cannot drift apart. `msBottom`, the lowest line of the
staff, is raised by the height of the tab and of what goes with it, and the tab is drawn under it from `msTokX`. With tab alone,
`msStaffTall` takes the place of the four spaces that several functions have as a number, and heights over the staff, for strums
and names, count from string 1.

### The functions that change

| Function | What changes |
|---|---|
| `\score` | the new options; the heights of the tab, the letters and the capo; `msStaffTall` |
| `musicParse`, `musicParseRest`, `musicTokKind` | a string, `string/fret:length`, `&`, `s`; each part of a pinch is read by what reads a note now |
| `musicSpacePlan`, `musicSpaceWalk`, `musicSpaceNote`, `musicSpaceAcc`, `musicSpaceMark` | once for each voice; they keep the heads |
| `musicBarCount`, `musicBarCheck`, `musicSayAtBar` | for the other voices too, with their own message |
| `musicColumns`, `musicIdeal`, `musicShortest`, `musicMomentsCut` | columns from the moments |
| `musicStrumPlace`, `musicStrumsOver`, `musicStrumRate`, `musicStrumRoom` | find the moment rather than the note |
| `musicBreak`, `musicSystemPlace`, `musicSystemPicture`, `musicReach` | a range of places for each voice; the break before `\|:` |
| `musicWalk`, `musicSystemClose`, `musicSystemOpen` | go through each voice; an open slur or tie is kept for each; the parts of `\|:` |
| `musicStemAlone`, `musicBeamPlan`, `musicBeamLacks`, `musicStem` | near and far heads; a direction that is given |
| `musicInkNote`, `musicInkTie`, `musicSlurPlan`, `musicSlurOver`, `musicArtPlan`, `musicOverPlan` | the outer heads; the side that the voice has |
| `musicNote`, `musicLedgers`, `musicDot`, `musicAccidental`, `musicAccLeft`, `musicRest`, `musicRestMiddle` | several heads; the side of the voice |
| `musicBarRule`, `musicBarDots` and the barlines | both staves; the signs of a repeat that meet |

New are `musicMoments`, `musicPitches`, `musicFrets` (strings and frets), `musicHeadSides` and `musicAccColumns`
(seconds and accidentals), `musicTabLines`, `musicTabFrets`, `musicTabStems`, `musicPickingPlan`, `musicPickingDraw` and `musicHeights` (the heights of each line of music by itself).

## The messages

Errors, where what is written cannot be set:

| Written | Message |
|---|---|
| `\score[staff=false]{g4}` | `\score: there is neither a staff nor a tab: write tab too, for tab alone` |
| `3s4` | `\score: '3s4' has a string, and no string sounds in s, which is time without a sign` |
| `7g4` | `\score: the note '7g4' is on string 7, and there are 6` |
| `3/0:5` | as now: `the note '3/0:5' has the length 5, and a length is 1, 2, …` |
| `3/x`, `3/` | `\score: the note '3/x' needs its string and its fret, as in 2/1, and its length after a colon, as in 2/1:8` |
| `3r4` | `\score: the rest '3r4' has a string, and no string sounds in a rest` |
| `3/25` | `\score: the note '3/25' is on fret 25, and a neck has 24 at most` |
| `3e4` | `\score: the note '3e4' is lower than string 3, which is 'g' where no finger is on it` |
| `c,4` | `\score: the note 'c,4' is lower than every string of the tuning` |
| `3g&3b` | `\score: '3g&3b' has two notes on string 3, and a string sounds one at a time` |
| `c,&…` of more notes than strings | `\score: there is no string left for a note of '…'; write the strings of the others, as in 6g,` |
| `bass={\|}` | `\score: there are no notes in the bass`; for `inner`, in these messages and the warnings, `the inner voice` |
| `bass={3/2:2}` under `3/0:4` | `\score: '3/0:4' and '3/2:2' are both on string 3, and a string sounds one at a time` |
| `bass={e,2}` under `f,2` | `\score: there is no string left for the note 'e,2'; write the strings of the others, as in 6g,` |
| `g,2&b4` | `\score: 'g,2&b4' has a length within it; notes that are struck together have one, at the end` |
| `g,&r4` | `\score: 'g,&r4' has a rest in it, and & joins notes` |
| `g&g4` | `\score: 'g&g4' has one note twice` |
| `g&s4` | `\score: 'g&s4' has time without a sign in it, and & joins notes` |
| `g>&b4`, `g-&b4` | `\score: 'g>&b4' has '>' within it; notes that are struck together have their marks and their tie at the end` |
| `g&`, `&b4` | `\score: '&b4' has no note on one side of its &; notes that are struck together are joined by & without spaces, as in g,&b2` |
| `bass={"G" g,2.}` | `\score: the bass has '"G"', which belongs among the notes: chord names, dynamics and hairpins stand there` |
| `picking=p x` | `\score: 'x' is no finger; they are p, i, m, a and c, or _ for none` |
| `picking={\|}` | `\score: there are no letters in the picking` |
| `tuning={e 3}` | `\score: '3' in the tuning is no note; the strings are named from the thickest to the thinnest, as e, a, d g b e'` |
| `capo=x` | `\score: capo is the number of a fret, not x` |
| `staff=false, tabnotes={…}` | `\score: with staff=false there is no staff for the notes, and tabnotes are for a tab under one; for tab alone write what the tab has as the notes of the score: \score[tab, staff=false]{…}` |

Warnings, with the place in the source, as those of the strums:

| What | Message |
|---|---|
| a bar that is too long or short | `\score: bar 2 of the bass lasts 2/4, and the time is 3/4`, or without a time, and under a short bar of the notes, `…, and the bar of the notes 3/4` |
| too few bars of bass, or of `tabnotes`, which are `the tab` | `\score: the bass has 3 bars, and the notes have 4; the last has none`; not for `inner` |
| too many | `\score: the bass has 5 bars, and the notes have 4; what is over is left out` |
| letters that do not fit their bar | `\score: bar 1 of the picking has 7 entries, and notes begin there at 8 moments` |
| the same in another bar than their own, where they have begun again | `\score: bar 1 of the picking has 8 entries, and in bar 16 notes begin at 1 moment` |
| a pinch with too few letters, or too many | `\score: the picking 'pa' is for 2 notes, and there are 3` |
| bars of letters that are not all used the last time | `\score: the picking has 2 bars, and the notes have 3; it begins again, and the last time not all are used` |
| too many | `\score: the picking has 3 bars, and the notes have 2; what is over is left out` |

Letters that do not fit are set as far as they go, and each bar or pinch of them is warned of once. The bars have the numbers of the notes, so the first whole bar is 1.

A written string is not questioned, even where the frets of a moment are too far apart for a hand. Without `tab` strings are read
and have no effect, and no message about one that is missing or taken is given: the same notes can be set with and without tab.

## What is left out

- Bends, slides, vibrato, harmonics, dead notes, and letters for hammer-ons and pull-offs.
- Triplets and grace notes, which the staff does not have either.
- Brackets for a first and a second ending, and *da capo*.
- More than three voices, and more than one staff of five lines.
- Fingers of the left hand beside the heads. The chord boxes show them.
- Beams that are made without `[` and `]`.
- A treble clef with a small 8. Guitar music is generally printed without.
- A choice of position, as "from fret 5 on". Strings that are written do it.

## The order of building

Each piece is a step that is tested by itself. The sizes are lines, estimated by the strums, which are 300 in `music.texish`.

| | Piece | What it gives | Package | Tests |
|---|---|---|---|---|
| 1 | Repeat signs | the three corrections, a section of the README | 60 | 80 |
| 2 | The tab staff | `tab` under the staff, `tuning`, strings, `2/1:8`, pitches, chosen strings, `capo`, both staves barred; one voice, single notes | 400 | 350 |
| 3 | Tab alone | `staff=false`, stems, flags, beams, rests, `s` | 200 | 150 |
| 4 | Pinches | `&`, several heads on a stem, on both staves | 300 | 300 |
| 5 | The second voice | `bass`, the moments, two voices on a staff and a tab | 500 | 400 |
| 6 | The third voice | `inner` | 100 | 120 |
| 7 | The letters | `picking` | 120 | 100 |

Pieces 4 and 6 are released as 1.5.0, and the others as 1.4.0. After 5 the test pieces 1 and 2 are complete but for the letters,
after 6 also the third. Piece 5 does not need 4, and may come before it. It is the one with risk, as it changes how columns are found. So in it
`musicMoments` comes first, with the strums moved over to it, and all tests and pages as before; the voices come after that, and are a list
of any number from the start, so that 6 is small.

Every piece is proved by:

- the tests of today without a change, and the pieces in `comparison/` with the same page before and after;
- the lessons of the course, set before and after, with the same pages;
- tests of its own: places of frets, heads and stems, the gaps in the lines, every message;
- new pieces in `comparison/` beside LilyPond: the three test pieces, clusters, and voices that meet.

## What texish has to give

Nothing was found lacking. The glyphs, lists, maps, switches, and warnings with a place are all there.

## Settled

The three choices that were open are decided as they were recommended:

1. **A half note in tab alone** has a stem of half the length. It has to be seen as shorter at a glance, beside whole stems and at reading
   distance. If the rendering does not show that, the length is changed, not the sign.
2. **The other voices** are the options `bass` and `inner`, rows with their own rhythm over the same bars, as the strums are.
3. **The letters** are a row under the lowest staff, and it begins again by itself, unless it ends with `||`.

The guitar course asks for these besides, and each is tested:

- **A hymn is several scores**, one for each line, the later ones with `time=none`. Most begin with an upbeat and end in a short bar. Two such
  scores after one another are set with `tab`, `bass` and `picking`, and with tab alone too.
- **Before the first chord name**, as in an upbeat, a note goes by step 3 of the rule for strings, the lowest fret. The README says so.
- **Reading from a music stand**, about a metre away: frets and letters are looked at on letter paper at `scale=0.8` and `scale=1.0`. The letters
  p i m a grow with `scale`, as the frets do.

## What was tried

With texish 0.0.8, outside the package:

- **A tab staff under the staff**, in a copy of the package with some 40 lines more: "Amazing Grace" in A, with words and
  chord names, in two lines. The frets came from the letters, the key and the rule of the lowest fret; the lines had true gaps. Notes, numbers
  and barlines were in line. The `f4` of the course came out as fret 4 of string 4, F sharp.
- **The notes of the three test pieces** by their letters, one voice after another, in the same copy. Every fret was that of the list of the course.
- **The new signs.** `6g,&1e'4`, `6/3&2/0:2.` and `3g8` arrive as one item each, in a `tabular` too, where `&` has another
  meaning outside the braces.
- **The options.** A bare `tab` after `bass=g,2. | a2,` is read as an option if it is declared as a switch. Otherwise it
  becomes a part of the bass, which is why there is no `tab=only`.
- **The signs** TAB of Bravura and of Petaluma, 6 staff spaces high for six strings and 4 for four, and the rests with a line of their own.
- **Repeat signs**, in several scores, one of them broken into lines and one with strums.

Not tried: several voices in one set of columns, and several heads on a stem. Columns within a held note are what the strums have
today, so `musicPlace` is not expected to change.

LilyPond was run on short pieces to see the habits of engraving for seconds, shared heads, rests, two and three voices, and tab alone.
