#import "../../lib.typ": content-to-string

// Plain strings and text elements
#assert.eq(content-to-string("F#m"), "F#m")
#assert.eq(content-to-string([C]), "C")
#assert.eq(content-to-string([C G Am]), "C G Am")

// Sequences with escaped sharps (#)
#assert.eq(content-to-string([F\#]), "F#")
#assert.eq(content-to-string([C F\#m G7]), "C F#m G7")
#assert.eq(content-to-string([C F\#m/C\#]), "C F#m/C#")

// Spaces and linebreaks
#assert.eq(content-to-string([C  F\#]), "C F#")
#assert.eq(content-to-string([C \ F\#]), "C   F#")

// Empty content
#assert.eq(content-to-string([]), "")

// Styled and body-wrapped content
#assert.eq(content-to-string({ set text(red); [F\#] }), "F#")
#assert.eq(content-to-string([*F\#*]), "F#")
