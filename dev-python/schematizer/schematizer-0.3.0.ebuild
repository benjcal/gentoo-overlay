# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=maturin
PYTHON_COMPAT=( python3_{11..14} )

CRATES="
	autocfg@1.5.1
	block-buffer@0.10.4
	cfg-if@1.0.5
	cpufeatures@0.2.17
	crypto-common@0.1.7
	digest@0.10.7
	equivalent@1.0.3
	foldhash@0.2.0
	generic-array@0.14.7
	hashbrown@0.17.1
	heck@0.5.0
	indexmap@2.14.2
	indoc@2.0.8
	itoa@1.0.19
	libc@0.2.191
	memchr@2.8.3
	memoffset@0.9.1
	once_cell@1.21.4
	portable-atomic@1.15.0
	proc-macro2@1.0.107
	pyo3@0.23.5
	pyo3-build-config@0.23.5
	pyo3-ffi@0.23.5
	pyo3-macros@0.23.5
	pyo3-macros-backend@0.23.5
	quote@1.0.47
	rustversion@1.0.23
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_json@1.0.154
	sha1@0.10.7
	syn@2.0.119
	syn@3.0.10
	target-lexicon@0.12.16
	typenum@1.20.1
	unicode-ident@1.0.27
	unindent@0.2.4
	version_check@0.9.5
	zmij@1.0.23
"

RUST_MIN_VER="1.85"

inherit cargo distutils-r1 pypi

DESCRIPTION="Turn a generic hierarchical netlist (JSON) into a KiCad schematic"
HOMEPAGE="https://github.com/devbisme/schematizer"
SRC_URI="$(pypi_sdist_url "${PN}")"
SRC_URI+=" ${CARGO_CRATE_URIS}"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions MIT Unicode-3.0 Unlicense
	ZLIB
"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/simp-sexp[${PYTHON_USEDEP}]
"

QA_FLAGS_IGNORED="usr/lib.*/py.*/site-packages/schematizer/_engine.*.so"

# pyo3 0.23 knows python<=3.13; abi3 wheels are forward-compatible
export PYO3_USE_ABI3_FORWARD_COMPATIBILITY=1

src_unpack() {
	pypi_src_unpack
	cargo_crate_unpack
	cargo_gen_config
}
