# AGENTS.md

Personal Gentoo overlay (`masters = gentoo`, `thin-manifests = true`). No intention of being merged upstream.

## Ebuilds

- After creating or updating an ebuild, **stop and ask the user to test it**:
  `sudo ebuild <pkg>-<ver>.ebuild manifest clean compile install`
- **Never write a `Manifest`** — `ebuild ... manifest` generates it.

## Conventions

- `EAPI=8`; categories mirror ::gentoo; `KEYWORDS="~amd64"` unless upstream says otherwise.
- Go packages: `inherit go-module`, upstream + vendor tarball in `SRC_URI`, `BDEPEND=">=dev-lang/go-<ver>"`.
