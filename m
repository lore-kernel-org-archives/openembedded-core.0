Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10729.1796398326413928284
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 07:32:06 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=lql9ilGY;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0587114BF
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 07:32:03 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 795B93F632
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 07:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796398325; bh=guT7qEy87xsoyx8zrfgAzEwCvPZyge1IfJa3d4/cPew=;
	h=From:To:Subject:Date:From;
	b=lql9ilGYIGbAAqTJM2gP6JpAwKQSmrqViTCxMGLP01ZSx1f89goGjo+jqeCblSXiS
	 bpUlVjpvpIz2CzGK3OGsUREiRXT0EJ3MUa23KTUX/TSNZjl+VXR214OgzzdXAKABLq
	 WBGZ5omeiMThEBUf++APXR148lEPe978JcOJaqVU=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v3 1/4] pipewire: minor tweaks
Date: Fri,  4 Dec 2026 15:31:58 +0000
Message-ID: <20261204153201.710211-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 15:32:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252000
Content-Type: text/plain; charset="utf-8"

Some minor tweaks to the recipe:
- consolidate SRC_URI
- Update the comment on the 32-bit time issue
- Remove unused BLUETOOTH_AAC
- Delete pointless comments

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../pipewire/pipewire_1.6.11.bb               | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb b/meta/r=
ecipes-multimedia/pipewire/pipewire_1.6.11.bb
index 5fe4f3cb907..c0aa4250c6e 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
@@ -14,15 +14,17 @@ DEPENDS =3D "dbus"
=20
 SRCREV =3D "4287f31510771fc999f8a58a024c81ca10b8d55f"
 BRANCH =3D "${@oe.utils.trim_version('${PV}', 2)}"
-SRC_URI =3D "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=3D=
${BRANCH};protocol=3Dhttps;tag=3D${PV}"
-SRC_URI +=3D "file://0001-pipewire-compress-offload.patch"
-SRC_URI +=3D "file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-con=
st-do-.patch"
-SRC_URI +=3D "file://0003-spa-libcamera-device-0.8-compatibility.patch"
+
+SRC_URI =3D "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=3D=
${BRANCH};protocol=3Dhttps;tag=3D${PV} \
+           file://0001-pipewire-compress-offload.patch \
+           file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-=
do-.patch \
+           file://0003-spa-libcamera-device-0.8-compatibility.patch \
+"
=20
 inherit meson pkgconfig systemd gettext useradd
=20
-# https://gitlab.freedesktop.org/pipewire/pipewire/-/work_items/5616
-# Remove when https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_r=
equests/3206 merges
+# Remove when this is in a release:
+# https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/b64a1cf5b7e1=
abff16ee88c779bc2d2d147f3212
 INSANE_SKIP:append =3D " 32bit-time"
=20
 USERADD_PACKAGES =3D "${PN}"
@@ -89,7 +91,6 @@ LDFLAGS +=3D "${@bb.utils.contains_any('TUNE_FEATURES',=
 'riscv32 armv5 mips ppc32
 PIPEWIRE_SESSION_MANAGER ??=3D "wireplumber"
=20
 FFMPEG_AVAILABLE =3D "${@bb.utils.contains('LICENSE_FLAGS_ACCEPTED', 'co=
mmercial', 'ffmpeg', '', d)}"
-BLUETOOTH_AAC =3D "${@bb.utils.contains('LICENSE_FLAGS_ACCEPTED', 'comme=
rcial', 'bluez-aac', '', d)}"
=20
 PACKAGECONFIG:class-target ??=3D " \
     ${@bb.utils.contains('DISTRO_FEATURES', 'zeroconf', 'avahi', '', d)}=
 \
@@ -132,20 +133,15 @@ PACKAGECONFIG[ncurses] =3D ",,ncurses"
 PACKAGECONFIG[pulseaudio] =3D "-Dlibpulse=3Denabled,-Dlibpulse=3Ddisable=
d,pulseaudio,,${MLPREFIX}pipewire-pulse"
 PACKAGECONFIG[pipewire-alsa] =3D "-Dpipewire-alsa=3Denabled,-Dpipewire-a=
lsa=3Ddisabled,alsa-lib"
 PACKAGECONFIG[pipewire-jack] =3D "-Dpipewire-jack=3Denabled -Dlibjack-pa=
th=3D${libdir}/${PW_MODULE_SUBDIR}/jack,-Dpipewire-jack=3Ddisabled,jack,,=
${MLPREFIX}pipewire-jack,jack"
+# pw-cat needs sndfile packageconfig to be enabled
 PACKAGECONFIG[pw-cat] =3D "-Dpw-cat=3Denabled,-Dpw-cat=3Ddisabled"
 PACKAGECONFIG[raop] =3D "-Draop=3Denabled,-Draop=3Ddisabled,openssl"
-# Starting with version 0.3.60, readline usage can be turned off in pw-c=
li.
-# If it is disabled, getline() is used as a fallback.
 PACKAGECONFIG[readline] =3D "-Dreadline=3Denabled,-Dreadline=3Ddisabled,=
readline"
 PACKAGECONFIG[sdl2] =3D "-Dsdl2=3Denabled,-Dsdl2=3Ddisabled,virtual/libs=
dl2"
 PACKAGECONFIG[sndfile] =3D "-Dsndfile=3Denabled,-Dsndfile=3Ddisabled,lib=
sndfile1"
 PACKAGECONFIG[systemd] =3D "-Dlibsystemd=3Denabled,-Dlibsystemd=3Ddisabl=
ed,systemd"
 PACKAGECONFIG[systemd-system-service] =3D "-Dsystemd-system-service=3Den=
abled,-Dsystemd-system-service=3Ddisabled,systemd"
-# "systemd-user-service" packageconfig will only install service
-# files to rootfs but not enable them as systemd.bbclass
-# currently lacks the feature of enabling user services.
 PACKAGECONFIG[systemd-user-service] =3D "-Dsystemd-user-service=3Denable=
d,-Dsystemd-user-service=3Ddisabled,systemd"
-# pw-cat needs sndfile packageconfig to be enabled
 PACKAGECONFIG[udev] =3D "-Dudev=3Denabled,-Dudev=3Ddisabled,udev"
 PACKAGECONFIG[v4l2] =3D "-Dv4l2=3Denabled,-Dv4l2=3Ddisabled,udev"
 PACKAGECONFIG[volume] =3D "-Dvolume=3Denabled,-Dvolume=3Ddisabled"
--=20
2.43.0

