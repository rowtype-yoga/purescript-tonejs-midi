import { Midi } from "@tonejs/midi";

// Parse MIDI bytes into the plain record ToneJs.Midi exposes. A thin, total
// projection of @tonejs/midi's object model onto records PureScript can hold.
export const parseMidi = (arrayBuffer) => {
  const midi = new Midi(arrayBuffer);
  return {
    ppq: midi.header.ppq,
    timeSignatures: midi.header.timeSignatures.map((ts) => ({
      ticks: ts.ticks,
      numerator: ts.timeSignature[0],
      denominator: ts.timeSignature[1],
    })),
    tracks: midi.tracks.map((t) => ({
      name: t.name || "",
      instrumentFamily: t.instrument && t.instrument.family ? t.instrument.family : "",
      notes: t.notes.map((n) => ({
        midi: n.midi,
        time: n.time,
        ticks: n.ticks,
        durationTicks: n.durationTicks,
        velocity: n.velocity,
      })),
    })),
  };
};
