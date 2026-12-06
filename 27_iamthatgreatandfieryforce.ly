\version "2.18.2"

\header {
  title = "#27 I Am That Great and Fiery Force"
  composer = "Hildegard of Bingen Arranged by MK 4 UU Pensacola"
}

\paper{ print-page-number = ##f bottom-margin = 0.5\in }
melody = \relative c' {
  \clef treble
  \key bes \major
  \time 3/4
  \set Score.voltaSpannerDuration = #(ly:make-moment 4/4)
  \new Voice = "verse" {
    f4 f f | g2 g4 | a2 a4 | f2 r4 |
    f f f | g2 g4 | a2 a4 | f2 f4 |
    bes2 bes4 | g2 g4 | c4.( bes8) a( g) | f2 f4 |
    bes2 bes4 | c d4.( c8) | bes2 a4 | bes2. |
  }
}

verse = \lyricmode {
  I am that great and fie -- ry force
  spar -- kling in ev -- ery -- thing that lives; in
  shin -- ing of the riv -- er's course, in
  green -- ing grass that glo -- ry gives.
}

verse_two = \lyricmode {
  I shine in glit -- ter on the seas
  in burn -- ing sun, in moon ad stars. In
  un -- seen wind, in ver -- dant trees I
  breathe with -- in, both near and far.
}
verse_three = \lyricmode {
  And where I breathe there is no death,
  and mea -- dows glow with beau -- ties rife. I
  am in all, the spir -- it's breath, the
  thun -- dered word, for I am Life.
}

harmonies = \chordmode {
  % Intro
  f2./c | f/c | f:7/ees | f:7/ees
  d:m | d:m | bes | bes |
  g:m/d | g:m/d | ees | ees |
  e:m7.5 | e:m7.5 | ees | bes |
}


\score {
  <<
    \new ChordNames {
      \set chordChanges = ##t
      \harmonies
    }
    \new Voice = "one" { \melody }
    \new Lyrics \lyricsto "verse" \verse
    \new Lyrics \lyricsto "verse" \verse_two
    \new Lyrics \lyricsto "verse" \verse_three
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
