# purescript-tonejs-midi

A thin PureScript binding to [@tonejs/midi](https://github.com/Tonejs/Midi): parse a MIDI file from an `ArrayBuffer` into plain records (header, time signatures, tracks, notes).

```purescript
import ToneJs.Midi (parseMidi)

midi = parseMidi arrayBuffer
-- midi.ppq, midi.timeSignatures, midi.tracks[].notes[].{midi,time,ticks,...}
```
