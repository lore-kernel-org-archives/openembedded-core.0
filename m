Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.726.1797525807279357579
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:43:27 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=2tSGq2Zd;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E08C94E419DA;
	Thu, 17 Dec 2026 16:43:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B7E6460439;
	Thu, 17 Dec 2026 16:43:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AD76F103C104C;
	Thu, 17 Dec 2026 17:43:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797525805; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9RFrtE+BnFBQg0DNg5oNPBnHADcQhS54GqTnJ7tWihw=;
	b=2tSGq2ZddjVzxO4THfXItwSqhJ7D2wmGc/SyR2sm2GH4/ifpZzISfGHiaWw5SjsRbQCjmX
	P5812GZp6uCwqR+/q2YbzLP97CMiGk5iv/+Fr3Hc9KHQNGyYrHrmpCSKqKS9/F8swTIlVn
	snWhdWO5GNIygHjggtfvEegV2kCdnTPlFvcCYOxS4lnwWv4EyK+NH1I+WXVqsMkkiEiIuf
	tD6UItysj+rR8k4T3MzJvN4PciRG/ulBo8Zhswo8Jfoon6WyJ9tkModoE9U5H41VKROwa5
	jfQ0+rV84SwWlgEH3fHblT2YjcYb7vzWYjB7iX7ps12GTTPBMCShA1XVOKC3jQ==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	fabien.thomas@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [PATCH 2/3] busybox: fix CVE-2026-38753
Date: Thu, 17 Dec 2026 17:43:12 +0100
Message-ID: <20261217164313.2858659-3-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
References: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 16:43:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253221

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
index a4b36170e8..49f8c81604 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -64,6 +64,7 @@ SRC_URI =3D "https://busybox.net/downloads/busybox-${PV=
}.tar.bz2;name=3Dtarball \
            file://0001-testsuite-provide-good-reference-.zip-file.patch =
\
            file://unzip_good.zip;unpack=3D0 \
            file://CVE-2026-38752.patch \
+           file://CVE-2026-38753.patch \
            "
 SRC_URI:append:libc-musl =3D " file://musl.cfg"
 SRC_URI:append:x86-64 =3D " file://sha_accel.cfg"
--=20
2.55.0

