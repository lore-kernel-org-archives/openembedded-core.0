Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.185.1797353808595091960
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:56:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=hmupfH4K;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5A43C497
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:45 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9ADB23F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353808; bh=p3hKQKtGZ/evj26Xd2c2KDa2fjvMlr2I3NOz5IKTLC8=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=hmupfH4KRn7nadbF3tKar3Ir7WYzjx9bhA1YeuAA6qzSmEJrFk3afb+aApeIOGjzF
	 l6sE2wJNEH9FgsIFla5xiZzNsnkzyJI1rtm/8QEdwk078tnUDLu/x1FoEp2c6TDb/g
	 iRePMxpMKYxnOnTosfrIh7W8Mr9cbHKnsEvPtonE=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 7/8] kdb: remove obsolete explicit compression command
Date: Tue, 15 Dec 2026 16:56:37 +0000
Message-ID: <20261215165638.3352156-7-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215165638.3352156-1-ross.burton@arm.com>
References: <20261215165638.3352156-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:56:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252931
Content-Type: text/plain; charset="utf-8"

As of kbd 2.8.0[1], issue 124 is fixed and -n is passed to gzip again.

[1] kdb eebaa3b ("Restore the old behavior when using gzip")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-core/kbd/kbd_2.10.0.bb | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/meta/recipes-core/kbd/kbd_2.10.0.bb b/meta/recipes-core/kbd/=
kbd_2.10.0.bb
index cb79195b241..475736f64d9 100644
--- a/meta/recipes-core/kbd/kbd_2.10.0.bb
+++ b/meta/recipes-core/kbd/kbd_2.10.0.bb
@@ -27,8 +27,7 @@ SRC_URI =3D "${KERNELORG_MIRROR}/linux/utils/${BPN}/${B=
P}.tar.xz"
=20
 SRC_URI[sha256sum] =3D "6e5ca4f8d76ee9e3a8db700b667f13e12aac9933828a64e1=
aaad93d26be9b479"
=20
-# 'gzip -n' is set due to https://github.com/legionus/kbd/issues/124
-EXTRA_OECONF =3D "--disable-tests --enable-compress=3D'gzip -n'"
+EXTRA_OECONF =3D "--disable-tests"
 PACKAGECONFIG ?=3D "${@bb.utils.filter('DISTRO_FEATURES', 'pam', d)} \
                    zlib \
                   "
--=20
2.43.0

