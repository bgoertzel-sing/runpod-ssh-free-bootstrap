# MusicGen full-corpus v2

- Scientific source: MusicGen implementation commit
  `41022d5c26e5aa174ca68fc14ae78755f551435d`; no scientific stage, corpus,
  model, or gate parameter changed from v1.
- Bundle asset: `musicgen-full-corpus-v2-source.tar.gz`, SHA-256
  `e0b544f9d5b2b189103832bd7edf6427d971ff45ca6a46eae70d1663646aebee`.
- Bootstrap asset: `bootstrap/musicgen-full-corpus-r3-bootstrap.sh`; it adds
  the previously omitted `click` dependency and performs the exact Stage-0
  AudioCraft import before a scientific command can be launched.
- Launcher contract: `run-and-report.sh` appends `PIPELINE_EXIT:<status>` and
  exits with the actual scientific command status, including through `tee`.
- Model: `facebook/musicgen-small`; AudioCraft `1.3.0`; frozen backbone.
- Public inputs: 24 explicit-CC MTG-Jamendo tracks listed in the bundled
  `audio_manifest.tsv`; each must be SHA-256 verified before launch.
- Entry stages: `stage0`, `stageS`, `stageA`, `stageC`, `stageD`, with the
  existing frozen gates and restart semantics.

The source-only archive excludes audio, model weights, caches, credentials,
local Git metadata, and experimental results.
