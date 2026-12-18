# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )
DISTUTILS_USE_PEP517=setuptools
inherit distutils-r1 pypi

DESCRIPTION="Typing stubs for colorama"
HOMEPAGE="https://github.com/python/typeshed"
SRC_URI="$(pypi_sdist_url "${PN}")"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
