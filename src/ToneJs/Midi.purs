module ToneJs.Midi
  ( Midi
  , Track
  , Note
  , TimeSignature
  , parseMidi
  ) where

import Data.ArrayBuffer.Types (ArrayBuffer)

-- | One note of a track: its pitch (MIDI number), onset in seconds and in ticks
-- | (tempo-independent musical time), duration in ticks, and velocity (0–1).
type Note =
  { midi :: Int
  , time :: Number
  , ticks :: Int
  , durationTicks :: Int
  , velocity :: Number
  }

-- | A track: its name, the General-MIDI instrument family (`""` if none), and its
-- | notes in onset order.
type Track =
  { name :: String
  , instrumentFamily :: String
  , notes :: Array Note
  }

-- | A time-signature change at a tick: numerator over denominator (e.g. 3/4).
type TimeSignature =
  { ticks :: Int
  , numerator :: Int
  , denominator :: Int
  }

-- | A parsed MIDI file: its pulses-per-quarter-note, the time-signature map, and
-- | every track.
type Midi =
  { ppq :: Int
  , timeSignatures :: Array TimeSignature
  , tracks :: Array Track
  }

-- | Parse a MIDI file's bytes into a plain record, via the `@tonejs/midi` library.
-- | Pure: the same bytes always parse to the same value.
foreign import parseMidi :: ArrayBuffer -> Midi
