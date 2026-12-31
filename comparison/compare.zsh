#!/bin/zsh
# Sets the pieces of this folder with LilyPond and with texish, so that their pages can be looked at beside one another.
#
#   comparison/compare.zsh <folder> <name>=<program> [<name>=<program>]...
#
# Each program is a texish with the package `music` that it is to be tried with, in the share/texish/packages beside its
# bin. The folder gets, for LilyPond as `lilypond` and for each program under its name:
#
#   <name>/<piece>.png   the piece at 400 dots to the inch, cut to its ink
#   <name>/<piece>.svg   the same as SVG, which measure.py reads
#   screen/<piece>.png   all of them under one another at 144 dots to the inch, as a screen has them, three times as large
#   pairs/<piece>.png    all of them under one another, large
#
# The staff is 20 points high in all of them. LilyPond is only run here: nothing of it is part of the package, and what it
# makes stays in the folder, which is not kept in the repository. It needs lilypond, pdftoppm, pdftocairo and magick.
setopt err_exit no_unset pipe_fail
(( $# >= 2 )) || { print -u2 "usage: comparison/compare.zsh <folder> <name>=<program>..."; exit 2 }
here=${0:A:h} out=${1:A}; shift
pieces=($here/pieces/*.ly(:t:r))
names=(lilypond)
rm -rf $out/{screen,pairs}
mkdir -p $out/{lilypond,screen,pairs}

# cut <name> <piece> <pdf> <page>
cut() {
  pdftoppm -r 400 -f $4 -l $4 -singlefile -png $3 $out/$1/$2
  magick $out/$1/$2.png -trim +repage -bordercolor white -border 20 $out/$1/$2.png
  pdftoppm -r 144 -f $4 -l $4 -singlefile -png $3 $out/$1/$2.screen
  magick $out/$1/$2.screen.png -trim +repage -bordercolor white -border 7 $out/$1/$2.screen.png
  pdftocairo -svg -f $4 -l $4 $3 $out/$1/$2.svg
}

lilypond --loglevel=WARNING -o $out/lilypond $here/pieces/*.ly
for piece in $pieces; do cut lilypond $piece $out/lilypond/$piece.pdf 1; done

for given in "$@"; do
  name=${given%%=*} program=${given#*=}
  names+=($name)
  mkdir -p $out/$name
  {
    cat $here/head.texish
    for piece in $pieces; do cat $here/pieces/$piece.texish; print -r '\newpage'; done
  } > $out/$name/all.texish
  $program -o $out/$name/all.pdf $out/$name/all.texish
  page=0
  for piece in $pieces; do cut $name $piece $out/$name/all.pdf $(( ++page )); done
done

for piece in $pieces; do
  magick $out/${^names}/$piece.png -append $out/pairs/$piece.png
  magick $out/${^names}/$piece.screen.png -append -filter point -resize 300% $out/screen/$piece.png
done
