# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="CAN UDS simulator and fuzzer"
HOMEPAGE="https://github.com/zombieCraig/uds-server"
COMMIT="4ec7e7dec8894aeb852a300da79cd2f25bb2dbc2"
SRC_URI="https://github.com/zombieCraig/uds-server/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

S="${WORKDIR}/uds-server-${COMMIT}"

src_compile() {
	emake \
		CC="$(tc-getCC)" \
		CFLAGS="${CFLAGS}" \
		CPPFLAGS="${CPPFLAGS}" \
		LDFLAGS="${LDFLAGS}"
}

src_install() {
	dobin uds-server
	dodoc README.md
}
