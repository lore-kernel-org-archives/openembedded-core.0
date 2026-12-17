Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.770.1797525809406216423
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:43:29 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=HAxbxljs;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 055DA4E419DA;
	Thu, 17 Dec 2026 16:43:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C983B60439;
	Thu, 17 Dec 2026 16:43:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FEEA103C1ED9;
	Thu, 17 Dec 2026 17:43:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797525807; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CfBQmRX58O8NKgU2domTrMKInhwu1RkGSodJ4bZMs0Y=;
	b=HAxbxljs5hRUp6CfG+JcyOG+ryzEmalc0KoFeNHZ3tnIo+VmWwFna5KnvOuEX6ewglJVWM
	79NqVGn3bYk0YsLiA3hJ7ijm9H/14KvJY68PdDieCtieA6FQfHSz7XwuZrbN7u5aHFa6po
	LGvPGfkC/DGHyIl0fLTavQDzGxniD4JQrvR3Ru4/s2nYSHPvU9gZ7MWYBP+jekqTEzv+MC
	E3G4Ms3T4sgjeZhHVcxuBQUKdMwxjV4wS/xTSeqCRKtZ+cUQnBm+zAVSrNTyugPoSOoyaI
	D7MZMTT6708ANzXLLzAzy13yac75IE/nQg80vII+OS4+snNE39jWjS/lpfpc5g==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	fabien.thomas@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [PATCH 3/3] busybox: fix CVE-2026-38755
Date: Thu, 17 Dec 2026 17:43:13 +0100
Message-ID: <20261217164313.2858659-4-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
References: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 16:43:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253222

A patch [1] to fix this vulnerability, marked as High [2], was submitted =
to
Busybox's mailing list, but not yet merged.

See 'Notes' section in Debian's Security Tracker [3].

Backport the fix to busybox 1.38.0, and mark it as 'Submitted'.

[1] https://lists.busybox.net/pipermail/busybox/2026-June/092354.html
[2] https://nvd.nist.gov/vuln/detail/cve-2026-38755
[3] https://security-tracker.debian.org/tracker/CVE-2026-38755

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
---
 .../busybox/busybox/CVE-2026-38755.patch      | 72 +++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb   |  1 +
 2 files changed, 73 insertions(+)
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38755.patc=
h

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-38755.patch b/met=
a/recipes-core/busybox/busybox/CVE-2026-38755.patch
new file mode 100644
index 0000000000..9ed9da7aed
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-38755.patch
@@ -0,0 +1,72 @@
+From b9bcc0ae74684a2abc6f51e7a359995d8bd313f2 Mon Sep 17 00:00:00 2001
+From: =3D?UTF-8?q?Jo=3DC3=3DA3o=3D20Marcos=3D20Costa?=3D <joaomarcos.cos=
ta@bootlin.com>
+Date: Thu, 17 Dec 2026 16:10:26 +0100
+Subject: [PATCH] ash: fix stack overflow in evalfun()
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+Recursive shell functions can repeatedly enter evalfun() until the
+process stack is exhausted. Track active shell function calls and raise =
a
+normal shell error when the recursion limit is reached.
+
+The counter is decremented through the existing funcdone cleanup path so
+errors raised from inside the function body unwind it correctly.
+
+Signed-off-by: Sanghyun Park <sanghyun.park.cnu@gmail.com>
+
+CVE: CVE-2026-38755
+Upstream-Status: Submitted [https://lists.busybox.net/pipermail/busybox/=
2026-June/092354.html]
+
+Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.c=
osta@bootlin.com>
+---
+ shell/ash.c | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/shell/ash.c b/shell/ash.c
+index b8ff67b..4c7c778 100644
+--- a/shell/ash.c
++++ b/shell/ash.c
+@@ -481,6 +481,7 @@ struct globals_misc {
+ 	int shlvl;
+ #define rootshell (!shlvl)
+ 	int errlinno;
++	unsigned func_depth;
+=20
+ 	char *minusc;  /* argument to -c option */
+=20
+@@ -588,6 +589,7 @@ extern struct globals_misc *BB_GLOBAL_CONST ash_ptr_=
to_globals_misc;
+ #define rootpid     (G_misc.rootpid    )
+ #define shlvl       (G_misc.shlvl      )
+ #define errlinno    (G_misc.errlinno   )
++#define func_depth  (G_misc.func_depth )
+ #define minusc      (G_misc.minusc     )
+ #define curdir      (G_misc.curdir     )
+ #define physdir     (G_misc.physdir    )
+@@ -10309,6 +10311,10 @@ evalfun(struct funcnode *func, int argc, char *=
*argv, int flags)
+ 	int savefuncline;
+ 	char *savefuncname;
+ 	char *savetrap =3D NULL;
++	enum { MAX_ASH_FUNC_DEPTH =3D 1000 };
++
++	if (func_depth >=3D MAX_ASH_FUNC_DEPTH)
++		ash_msg_and_raise_error("function recursion limit exceeded");
+=20
+ 	if (!Eflag) {
+ 		savetrap =3D trap[NTRAP_ERR];
+@@ -10327,6 +10333,7 @@ evalfun(struct funcnode *func, int argc, char **=
argv, int flags)
+ 	exception_handler =3D &jmploc;
+ 	shellparam.malloced =3D 0;
+ 	func->count++;
++	func_depth++;
+ 	funcname =3D func->n.ndefun.text;
+ 	funcline =3D func->n.ndefun.linno;
+ 	INTON;
+@@ -10348,6 +10355,7 @@ evalfun(struct funcnode *func, int argc, char **=
argv, int flags)
+ 	}
+ 	funcline =3D savefuncline;
+ 	lineno =3D savelineno;
++	func_depth--;
+ 	freefunc(func);
+ 	freeparam(&shellparam);
+ 	shellparam =3D saveparam;
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-c=
ore/busybox/busybox_1.38.0.bb
index 49f8c81604..480185f68c 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -65,6 +65,7 @@ SRC_URI =3D "https://busybox.net/downloads/busybox-${PV=
}.tar.bz2;name=3Dtarball \
            file://unzip_good.zip;unpack=3D0 \
            file://CVE-2026-38752.patch \
            file://CVE-2026-38753.patch \
+           file://CVE-2026-38755.patch \
            "
 SRC_URI:append:libc-musl =3D " file://musl.cfg"
 SRC_URI:append:x86-64 =3D " file://sha_accel.cfg"
--=20
2.55.0

