#import "../../lib.typ": chord, define-chord, section, seq, song, songbook

#show: songbook

#song(title: "Inline Markup Edge Cases")
#define-chord("HighC", "x,10,12,12,10,x")
[F\#]Lyrics with #chord[F\#], [^C], [HighC], [NotAChord], #chord("C#m"), and [[escaped]]. \
#section[Instrumental]
#section("Chorus", indent: true)[
  #seq[F\#]
  #seq[C F\#m G7 C\#/G\#]
]
#section("Outro", indent: false)[
  #seq[
    C F\# \
    G Am
  ]
  #seq[]
  #seq("F# G")
  #seq({ set text(blue); [F\# G] })
  #chord({ set text(blue); [F\#] })
]

#song(title: "Above & Autochord Off", chords: "above", autochord: false, transpose: 2)
[NotAChord] #chord[F\#]Lyrics \
#seq[F\#]
#seq[C F\#m G7]
#seq[]

#song(title: "Above Autochord Fallback & Simplify", chords: "above", autochord: true, simplify-slash: "all")
[NotAChord] [Cmaj7/F\#]Lyrics
