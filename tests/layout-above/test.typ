#import "../../lib.typ": section, seq, song, songbook

#set page(width: 14cm, height: auto, margin: 1cm)
#show: songbook.with(chords: "above")

#song(title: "Above Layout", artist: "Test Artist")

#section[Intro]
#seq[C F\#m Bb G7]

#section[Verse][
  [C]Sing a [F\#m]song in [Bb]above mode, \
  With [[literal]] and [NotAChord] [C]shown.
]

#section[Bridge]
#section("Outro", indent: false)[
  [C]Closing [G7]line.
]
