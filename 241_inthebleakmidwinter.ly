\version "2.18.2"

\header {
  title = "#241 In the Bleak Midwinter"
  composer = "Arranged by Mike iLL Kilmer for UU Pensacola"
}

\paper{ print-page-number = ##f bottom-margin = 0.5\in }
melody = \relative c'' {
  \clef treble
  \key f \major
  \time 4/4
  \set Score.voltaSpannerDuration = #(ly:make-moment 4/4)
  \new Voice = "verse" {
    a4. bes8 c4 a | g2 f4 r | g4. a8 g4 d | g2. r4 |
    a4. bes8 c4 a | g2 f4 r | g4 a g4. f8 | f2. r4 |
    bes4. a8 bes4 c | d d a r | c( a) g( f) | e2. r4 |
    a4. bes8 c4 a | g2 f4 r | g4( a) g4.( f8)| f1 |

  }
}

verse = \lyricmode {
  In the bleak mid -- win -- ter fros -- ty wind made moan,
  earth stood hard as i -- ron, wa -- ter like a stone;
  snow had fall -- en, snow on snow, snow on snow,
  in the bleak mid -- win -- ter long a -- go.
}

harmonies = \chordmode {
  % Intro
  bes1 | bes | c:7| c:7 |
  g:m | bes:/f | c:7/e | ees:7 |
  ees:7 | d:7 | g4:m d:7 g:m d:7 | c1:9 |
  bes | c:7 | c:7 | f:9 |
}


\score {
  <<
    \new ChordNames {
      \set chordChanges = ##t
      \harmonies
    }
    \new Voice = "one" { \melody }
    \new Lyrics \lyricsto "verse" \verse
  >>
  \layout {
        #(layout-set-staff-size 25)
    }
  \midi { }
}

\markup \fill-line {
  \column {
  ""
  }
}
