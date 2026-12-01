"""Cue table for "The Soldier Who Never Left" -> music.wav + sfx.wav (stems only).

Run:  python3 audio.py      then:  python3 mix.py voice.mp3 music.wav sfx.wav
For a new story keep the structure and rewrite only the cue list. Times are frames (T.F) or seconds.
Do NOT mix, duck or compress here: mix.py sets the final levels (music and SFX at 50 % of the voice).
"""
from synth import *

T = Track.for_voice()
music, sfx = T.new(), T.new()
F = T.F

# ---------------- music ----------------
TWIST = T.dur - 5.0
march(T, music, end=TWIST, bpm=104, prog=PROG_MINOR)
drone(T, music, TWIST)

# ---------------- sfx cue table ----------------
T.place(sfx, whoosh(0.6), T.F(0), 0.5)

T.save(music, "music.wav")
T.save(sfx, "sfx.wav", crest_db=14)   # tame transients so SFX can sit near 50 % under the peak cap
