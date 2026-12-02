# AUR Maintainer: Didrole <Didrole@gmail.com>
# Updated fork Maintainer: PHLA7 <pedrohenriquelimaabreu@gmail.com>
pkgname=cato-client-bin
pkgver=6.0.1.9678
pkgrel=1
pkgdesc='VPN client from Cato Networks to connect to the Cato Cloud.'
arch=('x86_64')
url='https://clientdownload.catonetworks.com/'
license=('custom')
depends=(
	'glibc' 'gcc-libs' 'zlib' 'systemd' 'ca-certificates'
	# cato-sdp-ui (Flutter GUI)
	'gtk3' 'glib2' 'pango' 'harfbuzz' 'at-spi2-core' 'cairo' 'gdk-pixbuf2'
	'wayland' 'libepoxy' 'fontconfig' 'hicolor-icon-theme'
	# system tray icon (dlopen'ed by the GUI)
	'libayatana-appindicator'
)
optdepends=(
	'networkmanager: DNS configuration through nmcli'
	'xdg-utils: open browser-based login from cato-sdp'
)
makedepends=('libarchive')
options=('!strip' '!debug')
backup=('etc/ld.so.conf.d/cato-client.conf'
        'etc/xdg/autostart/com.catonetworks.cato_sdp.desktop')
install=cato-client-bin.install

source=("cato-client-install-${pkgver}.deb::https://clients.catonetworks.com/linux/${pkgver}/cato-client-install.deb"
        "cato-client-bin.sysusers"
        "cato-client-bin.tmpfiles"
)
sha256sums=('5afd894e5173a83b639dba51cce9b0206696e48117e8af2418c0ef8d4aedc667'
            '3c51ce0ebde44edf062e2c9db69c95949ee2031f4e85156f2f401d6e8767f704'
            '0336a53bcfb3ac28eecfb5da917b102df80b1fa30e910e0a06d9a8cda04a0d39')

package() {
	bsdtar -xpf "${srcdir}/data.tar.xz" -C "${pkgdir}/"

	# Arch merges /usr/sbin into /usr/bin; binaries' hardcoded /usr/sbin paths
	# still resolve through the /usr/sbin -> bin symlink.
	mv "${pkgdir}"/usr/sbin/* "${pkgdir}/usr/bin/"
	rmdir "${pkgdir}/usr/sbin"
	sed -i 's|/usr/sbin|/usr/bin|g' "${pkgdir}"/usr/lib/systemd/system/*.service

	# Packages must not ship /usr/local; register the Cato root CA via p11-kit
	install -Dm644 "${pkgdir}/usr/local/share/ca-certificates/CatoNetworksRootCA.crt" \
		"${pkgdir}/usr/share/ca-certificates/trust-source/anchors/CatoNetworksRootCA.crt"
	rm -r "${pkgdir}/usr/local"

	# The GUI launcher drops privileges itself and refuses to run unless setuid root
	chmod 4755 "${pkgdir}/usr/bin/cato-sdp-ui"

	install -Dm644 "${srcdir}/cato-client-bin.sysusers" "${pkgdir}/usr/lib/sysusers.d/cato-client-bin.conf"
	install -Dm644 "${srcdir}/cato-client-bin.tmpfiles" "${pkgdir}/usr/lib/tmpfiles.d/cato-client-bin.conf"
}
