Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12982.1796998829892479513
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 06:20:29 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=FtuLV5Mk;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 614E11476
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:20:26 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id BCF153F632
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796998829; bh=hjQsDfZqZmqqnISSLXaUTC5S2whcO7v3fQ9x48IX6u8=;
	h=From:To:Subject:Date:From;
	b=FtuLV5MkD66pqYCZwg7up6tRIPMThw00M4J8bFrbogWQiMrvosZiasLuYzC9mRXQx
	 iSORql+p816LVpGwwvj1W5XGthevnJlXKca0i3Tompmr+5sQ3jqElm0iGxDa4UusGt
	 oIAQ5E/Ll+PqSnKjYAxdTQ8UcpE10DKvFWsgkx5w=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] systemd: inherit python3native
Date: Fri, 11 Dec 2026 14:20:26 +0000
Message-ID: <20261211142026.189694-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:20:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252633
Content-Type: text/plain; charset="utf-8"

The systemd build uses a number of tools written in Python, primarily
jinja2, so inherit python3native for clarity.

This dependency currently comes in via meson.bbclass, but that should be
considered a side-effect not documented behaviour.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-core/systemd/systemd-boot_262.2.bb | 2 +-
 meta/recipes-core/systemd/systemd_262.2.bb      | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/systemd/systemd-boot_262.2.bb b/meta/recip=
es-core/systemd/systemd-boot_262.2.bb
index bab2e7ae27b..a47f04a3fcc 100644
--- a/meta/recipes-core/systemd/systemd-boot_262.2.bb
+++ b/meta/recipes-core/systemd/systemd-boot_262.2.bb
@@ -5,7 +5,7 @@ require conf/image-uefi.conf
=20
 DEPENDS =3D "libcap util-linux gperf-native python3-jinja2-native python=
3-pyelftools-native"
=20
-inherit meson pkgconfig gettext
+inherit meson pkgconfig gettext python3native
 inherit deploy
=20
 PACKAGE_ARCH =3D "${MACHINE_ARCH}"
diff --git a/meta/recipes-core/systemd/systemd_262.2.bb b/meta/recipes-co=
re/systemd/systemd_262.2.bb
index ca7d5bf5329..1331ea24948 100644
--- a/meta/recipes-core/systemd/systemd_262.2.bb
+++ b/meta/recipes-core/systemd/systemd_262.2.bb
@@ -9,7 +9,7 @@ DEPENDS:append:libc-musl =3D " libucontext"
=20
 SECTION =3D "base/shell"
=20
-inherit useradd pkgconfig meson perlnative update-rc.d update-alternativ=
es systemd gettext bash-completion manpages features_check mime
+inherit useradd pkgconfig meson perlnative python3native update-rc.d upd=
ate-alternatives systemd gettext bash-completion manpages features_check =
mime
=20
 # unmerged-usr support is deprecated upstream, taints the system and wil=
l be
 # removed in the near future. Fail the build if it is not enabled.
--=20
2.43.0

