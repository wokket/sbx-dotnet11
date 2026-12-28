# Security policy

## Supported versions

Only the latest published release is supported for security fixes. Published
images are immutable release tags and should be consumed by digest when
reproducibility is required.

## Reporting a vulnerability

Please report security vulnerabilities privately through
[GitHub's private vulnerability reporting](https://github.com/wokket/sbx-dotnet11/security/advisories/new).
Do not open a public issue containing exploit details.

Security reports should include the affected release or image digest, the
impact, reproduction steps, and any suggested mitigation.

## Release security

Release publication is restricted to GitHub Releases and the protected
`production` environment. Published images are multi-architecture OCI images
with build provenance, SBOM data, and a keyless Sigstore signature.
