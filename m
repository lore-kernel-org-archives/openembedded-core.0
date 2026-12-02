Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33906.1796212208363186118
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 03:50:09 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=eNdZ2yDu;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C88E9C2AC48
	for <openembedded-core@lists.openembedded.org>; Wed,  2 Dec 2026 11:50:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id ADFCA6075F;
	Wed,  2 Dec 2026 11:50:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A7DA11EA169D;
	Wed, 02 Dec 2026 12:49:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796212201; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=4qwXhwbnrhn8lSXPvzSqhCw0GqNXvhSB3FTdi1DjEQI=;
	b=eNdZ2yDunlB9Elsm5yV52GFbATb1+b3m0KLvtbk5XDjLsOWS8mRUx4egWAkJ9ZacWFQa1d
	whdxxvpXiPcpyJ/lHXo9e2ENRsWlCg/Jf3mCwrRKO2ru5tDBP9EpEtHjFDmpQVNa/rkCoP
	SlWhzRwGoJuRI5IVxAZoR7rf3tjvycE4QMP1QxqBH5AmqqeZ9dfG771Nn7tLbC8qHGG6Bo
	6RbHBhb9O/tT5Uv5BcyY3Y9Jy66wAVkqjNBA41lHmQs2zKXSY0xun+umaUX9dwyzq2WNE9
	ungNtQiPmUPB+MyqNE//zsUBfFyAusw5gW6ztMfJf3XTSRzGmX07D6KxEOo2ug==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [scarthgap][PATCH RESEND] zlib: fix CVE-2026-85091
Date: Wed,  2 Dec 2026 12:47:34 +0100
Message-ID: <20261202114735.1577393-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:50:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251822

This vulnerability, marked as High [1], was fixed upstream [2] since
v1.4.

Backport the fix to zlib v1.3.1.

This was tested with the poc [3] mentioned in Debian's Security tracker
[4], which doesn't produce any heap-buffer-overflow errors. For reference=
,
this is the output of 'poc' without the fix:

=3D=3D1190853=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on addre=
ss 0x7f0496071800 at pc 0x7f04972b741d bp 0x7ffd3392d3b0 sp 0x7ffd3392cb7=
0
WRITE of size 2 at 0x7f0496071800 thread T0
    #0 0x7f04972b741c in vsnprintf (/lib64/libasan.so.8+0xb741c) (BuildId=
: fd074f20195c3dc106c8f366d4cbad1efb955954)
    #1 0x000000410b23 in gzvprintf (...)/build/workspace/sources/zlib/gzw=
rite.c:407
    #2 0x00000041149a in gzprintf (...)/build/workspace/sources/zlib/gzwr=
ite.c:435
    #3 0x000000400e20 in main (...)/build/workspace/sources/zlib/poc.c:44

[1] https://nvd.nist.gov/vuln/detail/CVE-2026-85091
[2] https://github.com/madler/zlib/commit/df84af25dc1942490e1d1c899a07619=
152a46148
[3] https://gist.github.com/thesmartshadow/e0b9481792afb7c31e86fee1ff0844=
90
[4] https://security-tracker.debian.org/tracker/CVE-2026-85091

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
---
 .../zlib/zlib/CVE-2026-85091.patch            | 35 +++++++++++++++++++
 meta/recipes-core/zlib/zlib_1.3.1.bb          |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 meta/recipes-core/zlib/zlib/CVE-2026-85091.patch

diff --git a/meta/recipes-core/zlib/zlib/CVE-2026-85091.patch b/meta/reci=
pes-core/zlib/zlib/CVE-2026-85091.patch
new file mode 100644
index 0000000000..896971683c
--- /dev/null
+++ b/meta/recipes-core/zlib/zlib/CVE-2026-85091.patch
@@ -0,0 +1,35 @@
+From b75b8c6be592a4e16f2b8dbdb11e79e448ab85a3 Mon Sep 17 00:00:00 2001
+From: Mark Adler <git@madler.net>
+Date: Wed, 16 Sep 2026 16:26:14 -0700
+Subject: [PATCH] Fix buffer overflow bug in non-blocking gzwrite.
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+This addresses CVE-2026-85091.
+
+CVE: CVE-2026-85091
+Upstream-Status: Backport [https://github.com/madler/zlib/commit/df84af2=
5dc1942490e1d1c899a07619152a46148]
+
+Signed-off-by: Jo=C3=A3o Marcos Costa <joaomarcos.costa@bootlin.com>
+---
+ gzwrite.c | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/gzwrite.c b/gzwrite.c
+index 435b462..fd340f0 100644
+--- a/gzwrite.c
++++ b/gzwrite.c
+@@ -223,8 +223,11 @@ local z_size_t gz_write(gz_statep state, voidpc buf=
, z_size_t len) {
+                 n =3D (unsigned)len;
+             state->strm.avail_in =3D n;
+             state->x.pos +=3D n;
+-            if (gz_comp(state, Z_NO_FLUSH) =3D=3D -1)
++            if (gz_comp(state, Z_NO_FLUSH) =3D=3D -1) {
++                state->strm.avail_in =3D 0;
++                state->strm.next_in =3D state->in;
+                 return 0;
++            }
+             len -=3D n;
+         } while (len);
+     }
diff --git a/meta/recipes-core/zlib/zlib_1.3.1.bb b/meta/recipes-core/zli=
b/zlib_1.3.1.bb
index e42578fd7e..bfcf8ea2ee 100644
--- a/meta/recipes-core/zlib/zlib_1.3.1.bb
+++ b/meta/recipes-core/zlib/zlib_1.3.1.bb
@@ -11,6 +11,7 @@ SRC_URI =3D "https://zlib.net/${BP}.tar.gz \
            file://0001-configure-Pass-LDFLAGS-to-link-tests.patch \
            file://run-ptest \
            file://CVE-2026-27171.patch \
+           file://CVE-2026-85091.patch \
            "
 UPSTREAM_CHECK_URI =3D "http://zlib.net/"
=20
--=20
2.55.0

