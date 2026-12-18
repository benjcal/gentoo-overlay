# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit shell-completion

DESCRIPTION="The open source coding agent"
HOMEPAGE="https://opencode.ai https://github.com/anomalyco/opencode"
SRC_URI="
	https://github.com/anomalyco/opencode/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	amd64? (
		https://github.com/oven-sh/bun/releases/download/bun-v1.4.4/bun-linux-x64.zip -> bun-1.4.4-linux-x64.zip
	)
"

S="${WORKDIR}/opencode-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="network-sandbox strip"

BDEPEND="app-arch/unzip"
RDEPEND="sys-apps/ripgrep"

PATCHES=( "${FILESDIR}/${P}-primary-selection.patch" )

src_compile() {
	export PATH="${WORKDIR}/bun-linux-x64:${PATH}"
	export BUN_INSTALL_CACHE_DIR="${T}/bun-cache"
	export HOME="${T}"
	export OPENCODE_VERSION="${PV}"
	export OPENCODE_CHANNEL="prod"

	bun install \
		--cpu="x64" \
		--os="linux" \
		--filter './' \
		--filter './packages/cli' \
		--frozen-lockfile \
		--ignore-scripts \
		--no-progress || die "bun install failed"

	cd packages/cli || die
	bun --bun ./script/build.ts --single --skip-install --skip-ripgrep --skip-web-ui || die "build failed"
}

src_install() {
	dobin packages/cli/dist/cli-linux-x64/bin/opencode
	dosym opencode /usr/bin/opencode2

	export HOME="${T}"
	local shell
	for shell in bash fish zsh; do
		"${D}/usr/bin/opencode" --completions "${shell}" > "${T}/${PN}.${shell}" || die "failed to generate ${shell} completions"
	done
	newbashcomp "${T}/${PN}.bash" "${PN}"
	dofishcomp "${T}/${PN}.fish"
	newzshcomp "${T}/${PN}.zsh" "_${PN}"
}
