#import "../../lib.typ": section, seq, song, songbook

#set page(width: 14cm, height: auto, margin: 1cm)
#show: songbook.with(chords: "inline", instrument: "guitar")

#outline(depth: 1)

#song(title: "Song One", chords: "above", diagrams: false, autochord: false)
#section[Verse]
[C]First song has chords above, no diagrams, and autochord off.

#song(title: "Song Two", instrument: "ukulele", transpose: 2, simplify-slash: "all")
#section[Chorus]
#seq[C F\#m]
[C]Second song uses [G]ukulele and [Cmaj7/F\#]simplified slash.
