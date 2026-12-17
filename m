Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23035.1797521633420229190
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 07:33:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=K9jDFHLx;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 096C61A1AFD;
	Thu, 17 Dec 2026 15:33:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D45B6604ED;
	Thu, 17 Dec 2026 15:33:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3CC0D103C1F6C;
	Thu, 17 Dec 2026 16:33:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797521625; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=O0NQwKAFffbAOF8hY8V/c15f35m7bLJw34fNM8J9f8U=;
	b=K9jDFHLxj6DvB/2F0sr5Q2km83WKD063wxCD5ZpBmS1tqfdzVjpSgLLsegEqZTn9u57Mnt
	Gq/nJ5L1MnlTJsyNn4umeqL9ggZaNwa++dR3uROCWJjTba9j49yJRwTGKbzISTcrOmJZM1
	8TiW3xI7MM2OoZPiHS9XNIEuB1BnoLuM7TpPGUGQubkMywk6igYSjvBuzlK30IrZ4HnNNd
	9joYifzsuJgPNu5q0rdyYRkbMCwSB8kTasdbKZr8+xmdfTetoBjerJxZrKwL2j3wL39TLf
	gjDB8wyf0FDw46Nrwk65lkG1Nol+HqSHjLtYIEQnoXCL9A1y39c+MKEoRrFM4A==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	fabien.thomas@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [blacksail][PATCH 2/3] busybox: fix CVE-2026-38753
Date: Thu, 17 Dec 2026 16:33:24 +0100
Message-ID: <20261217153325.1490697-3-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217153325.1490697-1-joaomarcos.costa@bootlin.com>
References: <20261217153325.1490697-1-joaomarcos.costa@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 15:33:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253216

A patch [1] to fix this vulnerability, marked as High [2], was submitted =
to
Busybox's mailing list, but not yet merged.

See 'Notes' section in Debian's Security Tracker [3].

Backport the fix to busybox 1.38.0, and mark it as 'Submitted'.

[1] https://lists.busybox.net/pipermail/busybox/2026-June/092352.html
[2] https://nvd.nist.gov/vuln/detail/cve-2026-38753
[3] https://security-tracker.debian.org/tracker/CVE-2026-38753

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
---
 .../busybox/busybox/CVE-2026-38753.patch      | 56 +++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb   |  1 +
 2 files changed, 57 insertions(+)
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38753.patc=
h

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-38753.patch b/met=
a/recipes-core/busybox/busybox/CVE-2026-38753.patch
new file mode 100644
index 0000000000..3e3e76f134
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-38753.patch
@@ -0,0 +1,56 @@
+From 46823144a5f13ba7b3a4fbaac3b593b2d2458eca Mon Sep 17 00:00:00 2001
+From: =3D?UTF-8?q?Jo=3DC3=3DA3o=3D20Marcos=3D20Costa?=3D <joaomarcos.cos=
ta@bootlin.com>
+Date: Thu, 17 Dec 2026 15:50:34 +0100
+Subject: [PATCH] awk: fix use-after-free in awk_sub()
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+awk_sub() receives the replacement text as a pointer into awk variable
+storage. Evaluating the regular expression argument can change that
+storage through as_regex(), leaving the replacement pointer dangling
+before strlen() and the replacement loop use it.
+
+Copy the replacement string before calling as_regex() so substitution
+uses stable storage for the duration of the operation.
+
+Signed-off-by: Sanghyun Park <sanghyun.park.cnu@gmail.com>
+
+CVE: CVE-2026-38753
+Upstream-Status: Submitted [https://lists.busybox.net/pipermail/busybox/=
2026-June/092352.html]
+
+Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.c=
osta@bootlin.com>
+---
+ editors/awk.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/editors/awk.c b/editors/awk.c
+index f15832b..8a51827 100644
+--- a/editors/awk.c
++++ b/editors/awk.c
+@@ -2555,6 +2555,7 @@ static char *awk_printf(node *n, size_t *len)
+ static int awk_sub(node *rn, const char *repl, int nm, var *src, var *d=
est /*,int subexp*/)
+ {
+ 	char *resbuf;
++	char *repl_copy;
+ 	const char *sp;
+ 	int match_no, residx, replen, resbufsize;
+ 	int regexec_flags;
+@@ -2572,7 +2573,9 @@ static int awk_sub(node *rn, const char *repl, int=
 nm, var *src, var *dest /*,in
+ 	resbuf =3D NULL;
+ 	residx =3D 0;
+ 	match_no =3D 0;
++	repl_copy =3D xstrdup(repl);
+ 	regex =3D as_regex(rn, &sreg);
++	repl =3D repl_copy;
+ 	sp =3D getvar_s(src ? src : intvar[F0]);
+ #if defined(REG_STARTEND)
+ 	src_string =3D sp;
+@@ -2662,6 +2665,7 @@ static int awk_sub(node *rn, const char *repl, int=
 nm, var *src, var *dest /*,in
+ 	setvar_p(dest ? dest : intvar[F0], resbuf);
+ 	if (regex =3D=3D &sreg)
+ 		regfree(regex);
++	free(repl_copy);
+ 	return match_no;
+ }
+=20
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-c=
ore/busybox/busybox_1.38.0.bb
index 06684b764c..c6c444a488 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -62,6 +62,7 @@ SRC_URI =3D "https://busybox.net/downloads/busybox-${PV=
}.tar.bz2;name=3Dtarball \
            file://CVE-2026-38754.patch \
            file://CVE-2026-136411.patch \
            file://CVE-2026-38752.patch \
+           file://CVE-2026-38753.patch \
            "
 SRC_URI:append:libc-musl =3D " file://musl.cfg"
 SRC_URI:append:x86-64 =3D " file://sha_accel.cfg"
--=20
2.55.0

