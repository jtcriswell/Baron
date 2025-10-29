\version "2.24.4"

\header {
  title = "Concerto for Recorder and Lute"
  composer = "Ernst Gottlieb Baron"
  % Remove default LilyPond tagline
  tagline = ##f
}

\paper {
  #(set-paper-size "letter")
  property-defaults.fonts.serif = "Times New Roman"
}

global = {
  \key g \major
  \numericTimeSignature
  \time 12/8
  \tempo 4=90
}

scoreAAltoRecorder = \fixed c' {
  \global
  % Music follows here.
  \partial 8
  b8 |
  
  \repeat volta 2 {
    \repeat unfold 2 {d'8[ g' g']} \repeat unfold 2 {d'[ a' a']}
    \repeat unfold 2 {d'8[ b' b']} \repeat unfold 2 {d'[ c'' c'']}
    
    c''4 d'8 fis'8[ g' e'] d'[ e' fis'] a4. |
    g8[ b d'] e'[ d' e'] c'[ b c'] g4 c'8 |
    cis'4. e'4. d'8[ cis' d'] a4 dis'8 |
    d'8[ fis' d'] d'[ b d'] e'4. e'4 e'8 |
    
    \repeat unfold 2 {fis'8[ a' fis']} \repeat unfold 2 {d'8[ c' d']} |
    \repeat unfold 2 {e'8[ b' e']} \repeat unfold 2 {fis'8[ a' fis']} |
    \repeat unfold 2 {d'8[ a' d']} \repeat unfold 2 {d'8[ g' d']} |
    \repeat unfold 2 {c'8[ g' c']} \repeat unfold 2 {c'8[ fis' c']} |
    
    \repeat unfold 2 {d'8[ g' g']} \repeat unfold 2 {d'8[ a' a']} |
    \alternative {
      \volta 1 {g'8[ a' g'] fis'4 g'8 fis'4. d'4 b8 |}
      \volta 2 {g'8[ a' g'] fis'4 g'8 fis'4. d'4 d'8 |}
    }
  }
}

scoreALute = \fixed c {
  \global
  % Music follows here.
  \partial 8
  d'8 |

  \repeat volta 2 {
    \repeat unfold 2 {g'8 d' d'} \repeat unfold 2 {a' d' d'} |
    \repeat unfold 2 {b'8 d' d'} \repeat unfold 2 {c'' d' d'} |
    d''8[ c'' b'\2] a'[ b' g'\2] fis'\2[ g'\2 a'] d'[ e' c'] |
    b,8[ d' g'] g'[ f' g'] e'[ d' e'] c'4 e'8 |
    
    e'8[ a e'] a'[ e' a'] fis'\2[ e' fis'\2] d'4\2 fis'8 |
    fis'8[ b fis'] b'8[ fis'\2 b'] g'[ fis'\2 g'] e'4 c''8 |
    \repeat unfold 2 {c''8[ fis'\2 c'']} \repeat unfold 2 {b'8[ fis'\2 b']} |
    \repeat unfold 2 {b'8[ e'\2 b']} \repeat unfold 2 {a'8[ e'\2 a']} |
    
    \repeat unfold 2 {a'8[ d'\2 a']} \repeat unfold 2 {g'8[ d'\2 g']} |
    \repeat unfold 2 {<g' b,>8[ c' g']} \repeat unfold 2 {fis'\2[ c' fis'\2]} |
    \repeat unfold 2 {<g' b,>8[ d'\2 d'\2]} \repeat unfold 2 {a'8[ d'\2 d'\2]} |
    
    \alternative {
      \volta 1 {b'8[ c'' b'] c''4 b'8 {a'4}\2 d8 d,4 d'8 |}
      \volta 2 {b'8[ c'' b'] c''4 b'8 {a'4}\2 d8 d,4 a'8 |}
    }
  }
}

scoreAAltoRecorderPart = \new Staff \with {
  instrumentName = "Alto"
  midiInstrument = "recorder"
} \scoreAAltoRecorder

scoreALutePart = \new Staff \with {
  %midiInstrument = "acoustic guitar (nylon)"
  midiInstrument = "oboe"
  instrumentName = "Lute"
} \scoreALute

tabALutePart = \new TabStaff \with {
  instrumentName = "Lute"
  %stringTunings = \stringTuning <g, c f a d' g'>
  stringTunings = \stringTuning <a, d f a d' f'>
  tablatureFormat = #fret-letter-tablature-format
  additionalBassStrings = \stringTuning <c, d, e, fis, g,>
  fretLabels = #'("a" "b" "r" "d" "e" "f" "g" "h" "i" "k")
  midiInstrument = "oboe"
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
