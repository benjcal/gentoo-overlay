# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module shell-completion

DESCRIPTION="The glamourous AI coding agent for your favourite terminal"
HOMEPAGE="https://github.com/charmbracelet/crush"
SRC_URI="
	https://github.com/charmbracelet/crush/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/gentoo-zh-drafts/crush/releases/download/v${PV}/${P}-vendor.tar.xz
"
S="${WORKDIR}/${P}"

LICENSE="FSL-1.1-MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
BDEPEND=">=dev-lang/go-1.27.4"

src_compile() {
	ego build -o ${PN} -trimpath \
		-ldflags "-X github.com/charmbracelet/crush/internal/version.Version=${PV}"
}

src_install() {
	for sh in bash fish zsh; do
		./${PN} completion "${sh}" > "completion.${sh}" || die
	done

	dobin ${PN}

	newbashcomp completion.bash ${PN}
	newfishcomp completion.fish ${PN}
	newzshcomp completion.zsh _${PN}
}
