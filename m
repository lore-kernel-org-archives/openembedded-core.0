Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3187.1797543241217135438
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 13:34:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Mxshpoau;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 18658143D
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:33:53 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 5F8143F632
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797543235; bh=hoEr42gQSESuaTVGYPieeiBzhUevBMSWOjIJKndzgPw=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=MxshpoauELdo28Fkr4JjlZWwDeyZuGnXW4Cec6Dzal8lxxB7FYLepNsate98E8MuD
	 jzpyY4c1MmiT4yE69r458o+UHBTz3gtMua69IxidbLiq7wy5tVG+DHDDma2dfj2pe9
	 qM4XNkv5S2I1AqzKDV9Knhyj4POMkFb+uCT+vyvg=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/4] elfutils: clean up bzip2 DEPENDS
Date: Thu, 17 Dec 2026 21:33:50 +0000
Message-ID: <20261217213352.4091339-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217213352.4091339-1-ross.burton@arm.com>
References: <20261217213352.4091339-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:34:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253241
Content-Type: text/plain; charset="utf-8"

Now that we don't have bzip2-replacement-native[1], we can clean up the
bzip2 dependencies further when indirection was previously used.

[1] oe-core c52ce524b86 ("bzip2: drop the bzip2-replacement-native provid=
er")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/elfutils/elfutils_0.197.bb | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/reci=
pes-devtools/elfutils/elfutils_0.197.bb
index 797703f6533..7514eb387e2 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -31,13 +31,10 @@ EXTRA_OECONF =3D "--program-prefix=3Deu-"
 # Only used at runtime for make check but we want deterministic makefile=
s for ptest so hardcode
 CACHED_CONFIGUREVARS +=3D "ac_cv_prog_HAVE_BUNZIP2=3Dyes"
=20
-DEPENDS_BZIP2 =3D "bzip2-native"
-DEPENDS_BZIP2:class-target =3D "bzip2"
-
 PACKAGECONFIG ??=3D "${@bb.utils.contains('DISTRO_FEATURES', 'debuginfod=
', 'debuginfod libdebuginfod', '', d)} \
                    ${@bb.utils.contains('DISTRO_FEATURES', 'minidebuginf=
o', 'xz', '', d)} \
                   "
-PACKAGECONFIG[bzip2] =3D "--with-bzlib,--without-bzlib,${DEPENDS_BZIP2}"
+PACKAGECONFIG[bzip2] =3D "--with-bzlib,--without-bzlib,bzip2"
 PACKAGECONFIG[xz] =3D "--with-lzma,--without-lzma,xz"
 PACKAGECONFIG[zstd] =3D "--with-zstd,--without-zstd,zstd"
 PACKAGECONFIG[libdebuginfod] =3D "--enable-libdebuginfod,--disable-libde=
buginfod,curl json-c"
--=20
2.43.0

