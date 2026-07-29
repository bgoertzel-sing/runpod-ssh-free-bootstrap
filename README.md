# SSH-Free RunPod Bootstrap Bundles

Immutable bootstrap materials for two bounded research jobs whose RunPod
external SSH route proved unreliable:

- HDC MusicGen structural-memory full-corpus run;
- RelaLeap clean-room settlement-depth sweep.

This repository deliberately contains no credentials, SSH keys, private data,
model caches, local Git metadata, or generated experimental results. Release
assets are source-only bundles. Each launch must verify its SHA-256 before
execution and must still obtain its own provider/resource/cost approval.

## Release contract

Each release asset has a companion `SHA256SUMS` file. The source commit,
public model/data revisions, and exact scientific command are recorded in the
asset manifest. A bootstrap must fail closed if a hash is absent or differs.

This repository does not claim that a provider startup command or artifact
return channel has been validated. A harmless transport probe is required
before either scientific job uses this path.

## Contents

- `bootstrap/`: reviewed scripts and template startup commands;
- `manifests/`: source and public-input provenance;
- release assets: immutable source bundles and checksum manifest.

## Security boundary

Only public, license-explicit input URLs belong in a bundle. Do not add API
tokens, Git credentials, Cloudflare/S3 URLs with embedded signatures, model
caches, or personal data. Public source availability does not authorize a
compute run.

## Transport probe

`bootstrap/probe-payload.sh` creates a small provenance artifact without
printing environment variables. `bootstrap/download-runpodctl.sh` retrieves
one pinned official CLI binary by SHA-256, solely for its Croc transport; and
`bootstrap/send-result-croc.sh` returns the archive through a caller-selected
rendezvous code. These scripts are locally tested but require a separately
approved provider probe before their startup-command behavior is claimed.
`bootstrap/run-remote-probe.sh` combines those steps into the container-side
probe: it verifies the public RelaLeap bundle, emits a compact record, and
returns it through Croc. Its `--no-send` mode exercises preparation locally.
