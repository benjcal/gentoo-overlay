# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )
DISTUTILS_USE_PEP517=poetry-core
inherit distutils-r1 pypi

DESCRIPTION="Dictionary wrapper for quick access to deeply nested keys"
HOMEPAGE="https://github.com/pawelzny/dotty_dict"
SRC_URI="$(pypi_sdist_url "${PN}")"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
