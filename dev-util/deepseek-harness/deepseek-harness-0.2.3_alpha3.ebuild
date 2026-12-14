# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PV="0.2.3a3"

DESCRIPTION="DeepSeek Harness: open-source plugin-based AI agent harness (prebuilt runtime)"
HOMEPAGE="https://github.com/deepseek-ai/deepseek-harness"
SRC_URI="
	amd64? (
		https://files.pythonhosted.org/packages/b1/29/09a42230ba7a04a5df491bcf45b35431740c1a1db418fd779eb3fae29302/deepseek_harness_runtime_bin-${MY_PV}-py3-none-manylinux_2_28_x86_64.whl
		-> ${P}-amd64.whl
	)
	arm64? (
		https://files.pythonhosted.org/packages/89/b5/1db551ffead3e52557b4911a3005ff50f57e95dd6b8f6408ea4360742ff3/deepseek_harness_runtime_bin-${MY_PV}-py3-none-manylinux_2_28_aarch64.whl
		-> ${P}-arm64.whl
	)
"

S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="-* ~amd64 ~arm64"
RESTRICT="strip"

QA_PREBUILT="opt/deepseek-harness/*"

RDEPEND="
	app-shells/bash
	>=sys-libs/glibc-2.28
"

BDEPEND="app-arch/unzip"

src_unpack() {
	unzip -q "${DISTDIR}/${P}-${ARCH}.whl" -d "${WORKDIR}" || die
}

src_install() {
	local triplet
	case ${ARCH} in
		amd64) triplet="linux-x64" ;;
		arm64) triplet="linux-arm64" ;;
		*) die "Unsupported ARCH: ${ARCH}" ;;
	esac

	local dir="/opt/deepseek-harness"
	local runtime="${WORKDIR}/deepseek_harness_runtime/runtime"

	exeinto "${dir}"
	doexe "${runtime}/deepseek-harness-sdk-runtime-${triplet}"
	doexe "${runtime}/deepseek-harness-sdk-runtime-${triplet}-rg"

	insinto "${dir}/${triplet}"
	doins "${runtime}/${triplet}/downloads.json"

	dosym -r "${dir}/deepseek-harness-sdk-runtime-${triplet}" /usr/bin/dsh

	dodoc "${WORKDIR}"/deepseek_harness_runtime_bin-*.dist-info/licenses/LICENSE
	dodoc "${WORKDIR}"/deepseek_harness_runtime_bin-*.dist-info/licenses/THIRD_PARTY_NOTICES.md
}
