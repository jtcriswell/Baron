\version "2.24.4"

\header {
  title = "Concerto for Recorder and Lute"
  composer = "Ernst Gottlieb Baron"
  % Remove default LilyPond tagline
  tagline = ##f
}

global = {
  \key g \major
  \numericTimeSignature
  \time 12/8
  \tempo 4=70
}

scoreAAltoRecorder = \fixed c' {
  \global
  % Music follows here.
  \partial 8
  b8 |
  
  \repeat unfold 2 {d'8[ g' g']} \repeat unfold 2 {d'[ a' a']}
  \repeat unfold 2 {d'8[ b' b']} \repeat unfold 2 {d'[ c'' c'']}
  
  c''4 d'8 fis'8[ g' e'] d'[ e' fis'] a4. |
  g8[ b d'] e'[ d' e'] c'[ b c'] g4 c'8 |
  cis'4. e'4. d'8[ cis' d'] a4 dis8 |
  
}

scoreALute = \fixed c {
  \global
  % Music follows here.
  \partial 8
  d'8 |
  \repeat unfold 2 {a'8 d' d'} \repeat unfold 2 {b' d' d'} |
  \repeat unfold 2 {cis''8 d' d'} \repeat unfold 2 {d'' d' d'} |
  e''8[ d'' b'\2] b'[ cis'' g'\2]
}

scoreAAltoRecorderPart = \new Staff \with {
  instrumentName = "Alto"
  midiInstrument = "recorder"
} \scoreAAltoRecorder

scoreALutePart = \new Staff \with {
  midiInstrument = "acoustic guitar (nylon)"
  instrumentName = "Lute"
} \scoreALute

tabALutePart = \new TabStaff \with {
  instrumentName = "Lute"
  stringTunings = \stringTuning <g, c f a d' g'>
  %stringTunings = \stringTuning <a, d f a d' f'>
  tablatureFormat = #fret-letter-tablature-format
  %additionalBassStrings = \stringTuning <c, d, e, fis, g,>
  fretLabels = #'("a" "b" "r" "d" "e" "f" "g" "h" "i" "k")
} {\scoreALute}

\book {
  \score {
    <<
      \scoreAAltoRecorderPart
      \scoreALutePart
      \tabALutePart
    >>
    \layout { }
    \midi { }
  }
}