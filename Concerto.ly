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
  \key f \major
}

scoreAAltoRecorder = \fixed c' {
  \global
  \time 3/4
  % Music follows here.
  \partial 4
  r4 |
  r4 r4 a4 |
  d'8[ e' f' g' a' g'] |
  f'8[ e'] d'4 e'4 |
  d'8[ e'8] f'4 r4 |
  
  r4 d'8[ c' bes a] |
  g8[ a bes g a bes] |
  c'4 c'8[ bes a f'] |
  e'4 \tuplet 3/2 {c'8[ d' c']} \tuplet 3/2 {bes8[ c' bes]} |
  
  a8[ g a c' bes a] |
  g8[ a bes g a bes] |
  a8[ g a c' bes a] |
  g8[ a bes g a bes] |
  
  c'4 \tuplet 3/2 {f'8 g' f'} \tuplet 3/2 {e'8 f' e'} |
  \repeat unfold 2 {\tuplet 3/2 {f'8 g' a'}} \tuplet 3/2 {g'8 a' bes'}
  \repeat unfold 2 {\tuplet 3/2 {a'8 bes' c''}} \tuplet 3/2 {g'8 a' bes'}
  a'4 r4 r4 |
  
  f'8[ d' c' d' bes c'] |
  a4 c'8[ bes a g] |
  a4 f4 r4 |
}

\include "courses.ly"

scoreAAltoRecorderPart = \new Staff \with {
  instrumentName = "Alto"
  midiInstrument = "recorder"
} \scoreAAltoRecorder

courseAWithRests = #(music-map skip->rest courseA)
courseBWithRests = #(music-map skip->rest courseB)

scoreALutePart = \new Staff \with {
  midiInstrument = "acoustic guitar (nylon)"
  %midiInstrument = "oboe"
  instrumentName = "Lute"
  printPartCombineTexts = ##f
  %\partCombineChords
} {\clef "treble" \key f \major \partial 4 \partCombine \courseAWithRests \courseBWithRests}

scoreALuteBassPart = \new Staff \with {
  midiInstrument = "acoustic guitar (nylon)"
  %midiInstrument = "oboe"
  instrumentName = "Lute"
  printPartCombineTexts = ##f
} {\clef "bass" \key f \major << \courseC \\ \courseD \\ \courseE \\ \courseF \\ \bass >>}

tabALutePart = \new TabStaff \with {
  instrumentName = "Lute"
  %stringTunings = \stringTuning <g, c f a d' g'>
  stringTunings = \stringTuning <a, d f a d' f'>
  tablatureFormat = #fret-letter-tablature-format
  additionalBassStrings = \stringTuning <c, d, e, f, g,>
  fretLabels = #'("a" "b" "r" "d" "e" "f" "g" "h" "i" "k")
  midiInstrument = "acoustic guitar (nylon)"
} << \courseA \\ \courseB \\ \courseC \\ \courseD \\ \courseE \\ \courseF \\ \bass >>

tabRhythmPart = \new RhythmicStaff \with {
  \magnifyStaff #5/7
  \remove Staff_symbol_engraver
  \remove Time_signature_engraver
  \override Stem.neutral-direction = #down
} \rhythm

\book {
  \bookpart {
    \score {
      <<
        \scoreAAltoRecorderPart
        \tabRhythmPart
        \tabALutePart
      >>
      \layout { }
      \midi { }
    }
  }
  
  \bookpart {
    \score {
      <<
        \scoreAAltoRecorderPart
        \scoreALutePart
        %\scoreALuteBassPart
      >>
      \layout { }
      \midi { }
    }
  }
}