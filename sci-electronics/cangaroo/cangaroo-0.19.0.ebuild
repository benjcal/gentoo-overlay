# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit desktop python-single-r1 qmake-utils

DESCRIPTION="Open-source CAN bus analyzer"
HOMEPAGE="https://github.com/OpenAutoDiagLabs/CANgaroo"
SRC_URI="https://github.com/OpenAutoDiagLabs/CANgaroo/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	dev-libs/libnl:3
	dev-qt/qtbase:6[gui,network,widgets,xml]
	dev-qt/qtcharts:6
	dev-qt/qtserialport:6
"
DEPEND="${RDEPEND}"
BDEPEND="
	$(python_gen_cond_dep 'dev-python/pybind11[${PYTHON_USEDEP}]')
	virtual/pkgconfig
"

S="${WORKDIR}/CANgaroo-${PV}"

src_prepare() {
	default

	echo "${PV}" > VERSION || die
	sed -i -e "s/^PY_CMD = python3$/PY_CMD = ${EPYTHON}/" src/src.pro || die
}

src_configure() {
	pushd src >/dev/null || die
	eqmake6
	popd >/dev/null || die

	pushd canifconfig >/dev/null || die
	eqmake6
	popd >/dev/null || die
}

src_compile() {
	emake -C src
	emake -C canifconfig
}

src_install() {
	dobin bin/cangaroo canifconfig/canifconfig
	domenu cangaroo.desktop
	newicon -s 256 src/assets/cangaroo.png cangaroo.png
	newicon -s scalable src/assets/cangaroo.svg cangaroo.svg
}
