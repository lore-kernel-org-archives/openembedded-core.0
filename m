Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21768.1797517559203980067
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 06:25:59 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=UPYQHXX5;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A78E71A1AFA
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 14:25:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 74ECC604ED;
	Thu, 17 Dec 2026 14:25:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E6242103C1195;
	Thu, 17 Dec 2026 15:25:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517552; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZWO4LNvSzL+JYfJIKWuinZVFFkTVeJEQlpV04lHZ6A4=;
	b=UPYQHXX5GtBtYE6paeGw1lZdcj4rjPzQj7WyR37CEZ93T09pf9U0qTyjhuXT6wjgA15v7b
	C/fzasj0JD7YMcbGGYIQLvy9AHfWVe3pvCenPl2m727bMTqXQnOgfHTEiQyMW9bgrFQ5g+
	XcOoLWz58q7dl0xkru+L2ZHkKZ5qDzsGADlGnaypDkMeGE/87FC9n7ikCs7n53Kr13iqy1
	jPl3ElyrwQEpY22TeSs4InlxhxeCiudyVDcPIZ1RCftvMVtRSQANt2hyF+MxFVjCFY2bwn
	1nLwBri0c2no0sMWwEph1x8bdvmKRDE6S9tYd65KEKYXvMxWN9EVRYgXvsp4OQ==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	fabien.thomas@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [scarthgap][PATCH v2 1/3] busybox: fix CVE-2026-38752
Date: Thu, 17 Dec 2026 15:25:31 +0100
Message-ID: <20261217142533.797578-2-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217142533.797578-1-joaomarcos.costa@bootlin.com>
References: <20261217142533.797578-1-joaomarcos.costa@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 14:26:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253207

A patch [1] to fix this vulnerability, marked as High [2], was submitted =
to
Busybox's mailing list, but not yet merged.

See 'Notes' section in Debian's Security Tracker [3].

Backport the fix to busybox 1.36.1, and mark it as 'Submitted'.

[1] https://lists.busybox.net/pipermail/busybox/2026-June/092351.html
[2] https://nvd.nist.gov/vuln/detail/cve-2026-38752
[3] https://security-tracker.debian.org/tracker/CVE-2026-38752

Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
---
 .../busybox/busybox/CVE-2026-38752.patch      | 85 +++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.36.1.bb   |  1 +
 2 files changed, 86 insertions(+)
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.patc=
h

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-38752.patch b/met=
a/recipes-core/busybox/busybox/CVE-2026-38752.patch
new file mode 100644
index 0000000000..a1f6d457a0
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-38752.patch
@@ -0,0 +1,85 @@
+From e06931d982c4e681fe4dac9da94f34f09c95e137 Mon Sep 17 00:00:00 2001
+From: =3D?UTF-8?q?Jo=3DC3=3DA3o=3D20Marcos=3D20Costa?=3D <joaomarcos.cos=
ta@bootlin.com>
+Date: Tue, 1 Dec 2026 16:00:24 +0100
+Subject: [PATCH] awk: fix stack overflow in evaluate()
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+Recursive awk functions can keep re-entering evaluate() until the
+process stack is exhausted. Track active function-call depth and report =
a
+normal awk error once the limit is reached instead of overflowing the
+stack.
+
+Signed-off-by: Sanghyun Park <sanghyun.park.cnu@gmail.com>
+
+CVE: CVE-2026-38752
+Upstream-Status: Submitted [https://lists.busybox.net/pipermail/busybox/=
2026-June/092351.html]
+
+Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.c=
osta@bootlin.com>
+---
+ editors/awk.c | 9 +++++++++
+ 1 file changed, 9 insertions(+)
+
+diff --git a/editors/awk.c b/editors/awk.c
+index a53b1933f..137e9d194 100644
+--- a/editors/awk.c
++++ b/editors/awk.c
+@@ -591,6 +591,7 @@ struct globals2 {
+ 	smalluint exitcode;
+=20
+ 	unsigned evaluate__seed;
++	unsigned evaluate__func_depth;
+ 	var *evaluate__fnargs;
+ 	regex_t evaluate__sreg;
+=20
+@@ -661,6 +662,7 @@ static const char EMSG_UNEXP_TOKEN[] ALIGN1 =3D "Une=
xpected token";
+ static const char EMSG_DIV_BY_ZERO[] ALIGN1 =3D "Division by zero";
+ static const char EMSG_INV_FMT[] ALIGN1 =3D "Invalid format specifier";
+ static const char EMSG_TOO_FEW_ARGS[] ALIGN1 =3D "Too few arguments";
++static const char EMSG_RECURSION[] ALIGN1 =3D "Recursion limit exceeded=
";
+ static const char EMSG_NOT_ARRAY[] ALIGN1 =3D "Not an array";
+ static const char EMSG_POSSIBLE_ERROR[] ALIGN1 =3D "Possible syntax err=
or";
+ static const char EMSG_UNDEF_FUNC[] ALIGN1 =3D "Call to undefined funct=
ion";
+@@ -2899,6 +2901,7 @@ static var *evaluate(node *op, var *res)
+ #define fnargs (G.evaluate__fnargs)
+ /* seed is initialized to 1 */
+ #define seed   (G.evaluate__seed)
++#define func_depth (G.evaluate__func_depth)
+ #define sreg   (G.evaluate__sreg)
+=20
+ 	var *tmpvars;
+@@ -3211,13 +3214,17 @@ static var *evaluate(node *op, var *res)
+ 			var *argvars, *sv_fnargs;
+ 			const char *sv_progname;
+ 			int nargs, i;
++			enum { MAX_AWK_FUNC_DEPTH =3D 1000 };
+=20
+ 			debug_printf_eval("FUNC\n");
+=20
+ 			if (!op->r.f->defined)
+ 				syntax_error(EMSG_UNDEF_FUNC);
++			if (func_depth >=3D MAX_AWK_FUNC_DEPTH)
++				syntax_error(EMSG_RECURSION);
+=20
+ 			/* The body might be empty, still has to eval the args */
++			func_depth++;
+ 			nargs =3D op->r.f->nargs;
+ 			argvars =3D nvalloc(nargs);
+ 			i =3D 0;
+@@ -3245,6 +3252,7 @@ static var *evaluate(node *op, var *res)
+=20
+ 			g_progname =3D sv_progname;
+ 			fnargs =3D sv_fnargs;
++			func_depth--;
+=20
+ 			break;
+ 		}
+@@ -3600,6 +3608,7 @@ static var *evaluate(node *op, var *res)
+ 	return res;
+ #undef fnargs
+ #undef seed
++#undef func_depth
+ #undef sreg
+ }
+=20
diff --git a/meta/recipes-core/busybox/busybox_1.36.1.bb b/meta/recipes-c=
ore/busybox/busybox_1.36.1.bb
index 70d984b7c6..629fe758f6 100644
--- a/meta/recipes-core/busybox/busybox_1.36.1.bb
+++ b/meta/recipes-core/busybox/busybox_1.36.1.bb
@@ -68,6 +68,7 @@ SRC_URI =3D "https://busybox.net/downloads/busybox-${PV=
}.tar.bz2;name=3Dtarball \
            file://CVE-2026-29004-02.patch \
            file://CVE-2026-38754.patch \
            file://CVE-2024-58251.patch \
+           file://CVE-2026-38752.patch \
            "
 SRC_URI:append:libc-musl =3D " file://musl.cfg "
 # TODO http://lists.busybox.net/pipermail/busybox/2023-January/090078.ht=
ml
--=20
2.55.0

