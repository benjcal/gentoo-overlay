# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit meson

DESCRIPTION="Instrument cluster simulator for SocketCAN"
HOMEPAGE="https://github.com/zombieCraig/ICSim"
COMMIT="2b3333ef866987d8adc9c15ff15b9b9189edf85b"
SRC_URI="https://github.com/zombieCraig/ICSim/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3 BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	media-libs/libsdl2
	media-libs/sdl2-image
	net-misc/can-utils
"
DEPEND="${RDEPEND}"
BDEPEND="
	net-misc/can-utils
	virtual/pkgconfig
"

S="${WORKDIR}/ICSim-${COMMIT}"

PATCHES=( "${FILESDIR}/${P}-meson.patch" )

src_install() {
	dobin "${BUILD_DIR}/icsim"
	newbin "${BUILD_DIR}/controls" icsim-controls

	insinto /usr/share/icsim
	doins data/ic.png data/joypad.png data/needle.png data/spritesheet.png data/sample-can.log
	exeinto /usr/share/icsim
	doexe setup_vcan.sh

	dodoc README.md
}
