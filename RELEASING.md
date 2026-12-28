# Releasing

## Release procedure

1. Merge and validate the changes on `main`.
2. Create a GitHub Release whose tag matches `vMAJOR.MINOR.PATCH`, such as
   `v1.0.0` (case-sensitive).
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
