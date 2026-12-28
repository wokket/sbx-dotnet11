# Releasing

## One-time repository setup

1. Create the `production` GitHub environment and require an explicit
   maintainer approval for deployments.
2. Add `DOCKERHUB_USERNAME` and a narrowly scoped `DOCKERHUB_TOKEN` to that
   environment. The token must be limited to pushing
   `wokket/sbx-dotnet11` and should be rotated regularly.
3. Enable branch protection, required pull-request review, required status
   checks for `Validate mixin`, and secret scanning with push protection.
4. Confirm that the Docker Hub repository is public and that its namespace
   permits multi-architecture OCI images.

The publish workflow has no registry credentials on pull requests. Its only
write-capable job is gated by the protected environment and runs for published
GitHub Releases.

## Release procedure

1. Merge and validate the changes on `main`.
2. Create a GitHub Release whose tag matches `vMAJOR.MINOR.PATCH`, such as
   `v1.0.0`.
3. Publish the release. The workflow builds `linux/amd64` and `linux/arm64`,
   refuses to overwrite an existing version tag, and pushes the image to
   `docker.io/wokket/sbx-dotnet11:<tag>`.
4. Approve the `production` deployment when prompted.
5. Confirm that the workflow records the exact image digest in the release
   notes.

Do not reuse a release tag. Publish a new patch release for corrections.

## Verification

The workflow signs the image with keyless Sigstore and creates provenance and
SBOM attestations. Verify the exact digest before consuming it:

```bash
cosign verify \
  --certificate-identity-regexp '^https://github.com/wokket/sbx-dotnet11/.github/workflows/' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  docker.io/wokket/sbx-dotnet11@sha256:<digest>
```

Use the digest rather than a tag where a reproducible sandbox is required.
