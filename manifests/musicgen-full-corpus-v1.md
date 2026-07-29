# MusicGen full-corpus v1

- Source commit: `41022d5c26e5aa174ca68fc14ae78755f551435d`.
- This commit is the prior frozen full-run source plus a stronger fail-closed
  rejection of missing Stage-A NLL aggregates. A future paid run must state
  this pin explicitly.
- Model: `facebook/musicgen-small`; AudioCraft `1.3.0`; frozen backbone.
- Public inputs: 24 explicit-CC MTG-Jamendo tracks listed in the bundled
  `audio_manifest.tsv`; the pod must re-download and SHA-256 verify them.
- Entry stages: `stage0`, `stageS`, `stageA`, `stageC`, `stageD`, with the
  existing frozen gates and restart semantics.

The source bundle excludes audio, model weights, package caches, credentials,
and results.
