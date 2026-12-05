#import "../../chords.typ": define-chord, get-chord
#import "../../lib.typ": song, songbook

#show: songbook

#song(title: "Default Guitar")
#context {
  let c = get-chord("C")
  assert.eq(c.name, "C")
  assert.ne(c.frets, none)

  let fs = get-chord("F#m")
  assert.eq(fs.name, "F#m")
  assert.ne(fs.frets, none)

  let flat = get-chord("Bb")
  assert.eq(flat.name, "Bb")
  assert.ne(flat.frets, none)

  let caret = get-chord("^F#")
  assert.eq(caret.name, "^F#")
  assert.ne(caret.frets, none)

  assert.eq(get-chord("NotAChord"), none)
}

#song(title: "Transposed", transpose: 2)
#context {
  assert.eq(get-chord("C").name, "D")
  assert.eq(get-chord("F#m").name, "G#m")
  assert.eq(get-chord("B").name, "C#")
  assert.eq(get-chord("C/G").name, "D/A")
  assert.eq(get-chord("^C").name, "^D")
}

#song(title: "Simplify Diagram", simplify-slash: "diagram")
#context {
  let c = get-chord("Cmaj7/F#")
  assert.eq(c.name, "Cmaj7/F#")
  assert.eq(c.frets, get-chord("Cmaj7").frets)
}

#song(title: "Simplify All", simplify-slash: "all")
#context {
  let c = get-chord("Cmaj7/F#")
  assert.eq(c.name, "Cmaj7")
  assert.eq(c.frets, get-chord("Cmaj7").frets)
}

#song(title: "Ukulele & Custom", instrument: "ukulele")
#define-chord("Custom", "0003")
#define-chord("HighC", "x,10,12,12,10,x")
#context {
  assert.eq(get-chord("Custom").frets, "0003")
  assert.eq(get-chord("HighC").frets, "x,10,12,12,10,x")
  assert.ne(get-chord("C").frets, none)
}

#song(title: "Mandolin", instrument: "mandolin")
#context {
  assert.ne(get-chord("G").frets, none)
}
