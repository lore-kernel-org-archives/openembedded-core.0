Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.887.1797526077995129259
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:47:58 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=C6AdbU5M;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 21586C072AE;
	Thu, 17 Dec 2026 16:48:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7E40760439;
	Thu, 17 Dec 2026 16:47:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 77014103C1F4C;
	Thu, 17 Dec 2026 17:47:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797526076; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=C/ooLO+NhnzI7yRhA1GFgNTRctqPb6hbvIqeaupV6QM=;
	b=C6AdbU5MR5Vx7HknWB0VeOlG4fv9kvpsRa4QPlcqYLNC2uN09yZIwEU9UpXSY4QHpGq+Yc
	G4LuUNv2WlbyP5vJ90piIqsEM+Mtgc3AJ0QjxemopL9kpBEMF++N4xf0XRlNzcvQSbuBhc
	yrvjyAKUkwmuCViauyxzBLN2Y5+hA9lJdlct6sdawiXXhaNRnurSuH4BoteKO2JQrKXFWv
	4YjGb3YgzOQyW2tj0DbXP2OM+ZkP0bvWEZk21Ziaj0i/LSglnZvJnhOnaEGe3fvWCkeK7v
	lil1I35n+byW8+RFSZTJuVh5lMVhhB+IHkOCql2/drjP5mCe1l2SbRjKwfYUzw==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	fabien.thomas@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [wrynose][PATCH 3/3] busybox: fix CVE-2026-38755
Date: Thu, 17 Dec 2026 17:47:35 +0100
Message-ID: <20261217164735.2860793-4-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217164735.2860793-1-joaomarcos.costa@bootlin.com>
References: <20261217164735.2860793-1-joaomarcos.costa@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 16:48:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253226

A patch [1] to fix this vulnerability, marked as High [2], was submitted =
to
Busybox's mailing list, but not yet merged.

See 'Notes' section in Debian's Security Tracker [3].

Backport the fix to busybox 1.37.0, and mark it as 'Submitted'.

[1] https://lists.busybox.net/pipermail/busybox/2026-June/092354.html
[2] https://nvd.nist.gov/vuln/detail/cve-2026-38755
[3] https://security-tracker.debian.org/tracker/CVE-2026-38755

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
---
 .../busybox/busybox/CVE-2026-38755.patch      | 72 +++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.37.0.bb   |  1 +
 2 files changed, 73 insertions(+)
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38755.patc=
h

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-38755.patch b/met=
a/recipes-core/busybox/busybox/CVE-2026-38755.patch
new file mode 100644
index 0000000000..0e2df8f42a
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-38755.patch
@@ -0,0 +1,72 @@
+From 6c4c0a79582751dcaba4e336b399b4ccac3cbd5b Mon Sep 17 00:00:00 2001
+From: Sanghyun Park <sanghyun.park.cnu@gmail.com>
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
+index 919fb66..f76848a 100644
+--- a/shell/ash.c
++++ b/shell/ash.c
+@@ -414,6 +414,7 @@ struct globals_misc {
+ 	int shlvl;
+ #define rootshell (!shlvl)
+ 	int errlinno;
++	unsigned func_depth;
+=20
+ 	char *minusc;  /* argument to -c option */
+=20
+@@ -506,6 +507,7 @@ extern struct globals_misc *BB_GLOBAL_CONST ash_ptr_=
to_globals_misc;
+ #define rootpid     (G_misc.rootpid    )
+ #define shlvl       (G_misc.shlvl      )
+ #define errlinno    (G_misc.errlinno   )
++#define func_depth  (G_misc.func_depth )
+ #define minusc      (G_misc.minusc     )
+ #define curdir      (G_misc.curdir     )
+ #define physdir     (G_misc.physdir    )
+@@ -9928,6 +9930,10 @@ evalfun(struct funcnode *func, int argc, char **a=
rgv, int flags)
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
+@@ -9946,6 +9952,7 @@ evalfun(struct funcnode *func, int argc, char **ar=
gv, int flags)
+ 	exception_handler =3D &jmploc;
+ 	shellparam.malloced =3D 0;
+ 	func->count++;
++	func_depth++;
+ 	funcname =3D func->n.ndefun.text;
+ 	funcline =3D func->n.ndefun.linno;
+ 	INT_ON;
+@@ -9967,6 +9974,7 @@ evalfun(struct funcnode *func, int argc, char **ar=
gv, int flags)
+ 	}
+ 	funcline =3D savefuncline;
+ 	lineno =3D savelineno;
++	func_depth--;
+ 	freefunc(func);
+ 	freeparam(&shellparam);
+ 	shellparam =3D saveparam;
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-c=
ore/busybox/busybox_1.37.0.bb
index cb36d1755a..ab20667b7d 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -69,6 +69,7 @@ SRC_URI =3D "https://busybox.net/downloads/busybox-${PV=
}.tar.bz2;name=3Dtarball \
            file://CVE-2026-38754.patch \
            file://CVE-2026-38752.patch \
            file://CVE-2026-38753.patch \
+           file://CVE-2026-38755.patch \
            "
 SRC_URI:append:libc-musl =3D " file://musl.cfg"
 SRC_URI:append:x86-64 =3D " file://sha_accel.cfg"
--=20
2.55.0

