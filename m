Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11731.1797604915731214223
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 06:41:56 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=U6EHFOxk;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 99EA21A1B25
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 14:41:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 608E46044E;
	Fri, 18 Dec 2026 14:41:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C6607103C1017;
	Fri, 18 Dec 2026 15:41:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797604912; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=ePGrG7atZEFxbbUNLStX4Z4keakS47j0GlmeCFX0cVE=;
	b=U6EHFOxkn3nikoSLtcOSYIU1ee88ZSN4Mwi0gEnnVGiE8xfOB2/qGocXSZjZazA7fb5XwB
	no6BvvfFsDqLSzHenzN3xQ82cHL2rmsyHL23sarNv2WNayhd7z1REvVfQNc73+x14hC2yn
	yA9BNJrNgSOg95t9HGlah2tQMkBuUQOUMz7cO/GKQYFOE/LSnB7Fxhco0T4ParSgg6Sqw4
	ieZYUyUt3N4+EvFktCJZx64z13CVj8rprVbuH1mDI8Ge/BphBr0043f9xHlcUimUC7d3LE
	/TXEs+3PUoCC1ZtdrlYHOXm37kMZiql5gyXzsg62yriBD9w+mHBilNrlhVFS3A==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [PATCH] glibc: fix CVE-2026-136270
Date: Fri, 18 Dec 2026 15:41:44 +0100
Message-ID: <20261218144144.1520560-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 14:42:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253316

A patch [1] to fix this vulnerability, marked as High [2], is available i=
n
'master' branch of glibc.

See 'Notes' section in Debian's Security Tracker [3].

Backport the fix to glibc v2.44.

[1] https://sourceware.org/git/?p=3Dglibc.git;a=3Dcommit;h=3D360590d3b233=
9f1418e82806c334a3dffc7313e7
[2] https://nvd.nist.gov/vuln/detail/cve-2026-136270
[3] https://security-tracker.debian.org/tracker/CVE-2026-136270

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
---
 .../glibc/glibc/CVE-2026-136270.patch         | 70 +++++++++++++++++++
 meta/recipes-core/glibc/glibc_2.44.bb         |  1 +
 2 files changed, 71 insertions(+)
 create mode 100644 meta/recipes-core/glibc/glibc/CVE-2026-136270.patch

diff --git a/meta/recipes-core/glibc/glibc/CVE-2026-136270.patch b/meta/r=
ecipes-core/glibc/glibc/CVE-2026-136270.patch
new file mode 100644
index 0000000000..90b239e165
--- /dev/null
+++ b/meta/recipes-core/glibc/glibc/CVE-2026-136270.patch
@@ -0,0 +1,70 @@
+From f5156c714458bf1bdd5cc524cf4668e33b116754 Mon Sep 17 00:00:00 2001
+From: Ozgun Kultekin <ozgunkultekin@gmail.com>
+Date: Mon, 9 Nov 2026 06:03:26 +0000
+Subject: [PATCH] intl: Ignore OUTPUT_CHARSET in AT_SECURE programs
+ (CVE-2026-136270)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+OUTPUT_CHARSET selects the iconv target charset for every translated
+message, including translated printf format strings.  Re-encoding a
+translation into a charset that is not ASCII-compatible (ISO-2022-*,
+EBCDIC, UTF-7) can produce '%' bytes that did not exist in the
+translation, or leave the result unterminated, so a setuid program's
+invoker could inject printf directives into its messages.
+
+Add OUTPUT_CHARSET to UNSECURE_ENVVARS so that it is removed from the
+environment of AT_SECURE processes, and read it with
+__libc_secure_getenv in get_output_charset for programs that set it
+again after startup.
+
+Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
+Reviewed-by: Adhemerval Zanella <adhemerval.zanella@linaro.org>
+Reviewed-by: Carlos O'Donell <carlos@redhat.com>
+Reviewed-by: Siddhesh Poyarekar <siddhesh@gotplt.org>
+
+CVE: CVE-2026-136270
+Upstream-Status: Backport [https://sourceware.org/git/?p=3Dglibc.git;a=3D=
commit;h=3D360590d3b2339f1418e82806c334a3dffc7313e7]
+
+Signed-off-by: Jo=C3=A3o Marcos Costa <joaomarcos.costa@bootlin.com>
+---
+ intl/dcigettext.c           | 12 +++++++++++-
+ sysdeps/generic/unsecvars.h |  1 +
+ 2 files changed, 12 insertions(+), 1 deletion(-)
+
+diff --git a/intl/dcigettext.c b/intl/dcigettext.c
+index e9611dae7a..fe10567f22 100644
+--- a/intl/dcigettext.c
++++ b/intl/dcigettext.c
+@@ -1481,7 +1481,17 @@ get_output_charset (struct binding *domainbinding=
)
+=20
+       if (!output_charset_cached)
+ 	{
+-	  const char *value =3D getenv ("OUTPUT_CHARSET");
++	  /* OUTPUT_CHARSET selects the iconv target of every translated
++	     message, including translated printf format strings.  Re-encoding
++	     into a non-ASCII-compatible charset (ISO-2022-*, EBCDIC) can turn
++	     ordinary letters into '%' directives, so an AT_SECURE program mus=
t
++	     not let its caller choose it (the variable is also listed in
++	     UNSECURE_ENVVARS).  */
++# ifdef _LIBC
++	  const char *value =3D __libc_secure_getenv ("OUTPUT_CHARSET");
++# else
++	  const char *value =3D ENABLE_SECURE ? NULL : getenv ("OUTPUT_CHARSET=
");
++# endif
+=20
+ 	  if (value !=3D NULL && value[0] !=3D '\0')
+ 	    {
+diff --git a/sysdeps/generic/unsecvars.h b/sysdeps/generic/unsecvars.h
+index 33755179f3..d594752427 100644
+--- a/sysdeps/generic/unsecvars.h
++++ b/sysdeps/generic/unsecvars.h
+@@ -32,6 +32,7 @@
+   "MALLOC_TRIM_THRESHOLD_\0"						      \
+   "NIS_PATH\0"								      \
+   "NLSPATH\0"								      \
++  "OUTPUT_CHARSET\0"							      \
+   "RESOLV_HOST_CONF\0"							      \
+   "RES_OPTIONS\0"							      \
+   "TMPDIR\0"								      \
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/gl=
ibc/glibc_2.44.bb
index d01bc8d925..f1fb8780b7 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -60,6 +60,7 @@ SRC_URI =3D  "${GLIBC_GIT_URI};branch=3D${SRCBRANCH};na=
me=3Dglibc \
            file://0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selft=
est.patch \
            file://0022-Propagate-ffile-prefix-map-from-CFLAGS-to-ASFLAGS=
.patch \
            file://0023-malloc-Add-disable-malloc-default-thp-configure-o=
pti.patch \
+           file://CVE-2026-136270.patch \
 "
 B =3D "${WORKDIR}/build-${TARGET_SYS}"
=20
--=20
2.55.0

