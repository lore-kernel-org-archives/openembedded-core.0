Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9234.1796986243568702188
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:50:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=oSn7+6BH;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 52F2B1476
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 02:50:40 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 98BB43F632
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 02:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796986242; bh=Ul1lf+dDuQ4V68mxfZCbfWXLWd1pEhZwdO1XZmTkMAs=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=oSn7+6BHa/l6R7v4fitPiAqc0q8V0cflasqtQZOYlC4c0HpSuvmIT1IiA0ILRoduY
	 Nilzl5Mw9gnQmNQFQW9uII9BxpsMSQ13eTkAyLWBBbaJNWpb5bmWmMKWdQJgscMFym
	 M+GmUQlQfmTngwx7AK0obYSNTXHTF0L6Oy/HH9pI=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/4] weston: don't force pipewire off
Date: Fri, 11 Dec 2026 10:50:26 +0000
Message-ID: <20261211105037.3608665-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211105037.3608665-1-ross.burton@arm.com>
References: <20261211105037.3608665-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:50:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252617
Content-Type: text/plain; charset="utf-8"

Don't pass -Dbackend-pipewire=3Dfalse in EXTRA_OEMESON as there is a
PACKAGECONFIG that passes the same value.  This is disabled by default,
so this patch has no affect on the configure.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-graphics/wayland/weston_16.0.2.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-graphics/wayland/weston_16.0.2.bb b/meta/recipe=
s-graphics/wayland/weston_16.0.2.bb
index e91381f472c..e01807db765 100644
--- a/meta/recipes-graphics/wayland/weston_16.0.2.bb
+++ b/meta/recipes-graphics/wayland/weston_16.0.2.bb
@@ -31,7 +31,7 @@ LDFLAGS +=3D "${@bb.utils.contains('DISTRO_FEATURES', '=
lto', '-Wl,-z,undefs', '',
=20
 WESTON_MAJOR_VERSION =3D "${@'.'.join(d.getVar('PV').split('.')[0:1])}"
=20
-EXTRA_OEMESON +=3D "-Dbackend-pipewire=3Dfalse -Dtests=3Dfalse"
+EXTRA_OEMESON +=3D "-Dtests=3Dfalse"
=20
 PACKAGECONFIG ??=3D "${@bb.utils.contains('DISTRO_FEATURES', 'wayland', =
'kms wayland egl clients', '', d)} \
                    ${@bb.utils.contains('DISTRO_FEATURES', 'x11 wayland'=
, 'xwayland', '', d)} \
--=20
2.43.0

