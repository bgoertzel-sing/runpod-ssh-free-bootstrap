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

`v0.2.0` adds the MusicGen full-corpus v2 bundle. It retains the frozen
scientific source and changes only the execution preflight: complete spaCy
import closure and truthful terminal-status reporting.

## Security boundary

Only public, license-explicit input URLs belong in a bundle. Do not add API
tokens, Git credentials, Cloudflare/S3 URLs with embedded signatures, model
caches, or personal data. Public source availability does not authorize a
compute run.
