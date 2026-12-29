Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.870.1798506514926883638
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:08:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=QG0/G34U;
 spf=pass (domain: konsulko.com, ip: 209.85.210.169, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f242854902so4003127b3a.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798506514; x=1799111314; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gh5qWGLdC4y9v6al/STSnFPkQM4qedokTMzuuf+Divg=;
        b=QG0/G34UsoOPf1THY0JRp3JP88QCbFBJOdYki91NwfNpriMkM1V8NwG2SQpxo1m2su
         5y2TkWqj2GYQWcqgivDh6MEim8VgNOsMKaYF+YD6cr3zV+iGgLof6quLHeVtN6TeEWN+
         liQJRtFbDIaqQ30UH/Vvn7yw1PWkF6VbwkfJo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506514; x=1799111314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gh5qWGLdC4y9v6al/STSnFPkQM4qedokTMzuuf+Divg=;
        b=qHweCX9WuT5FpglFRKZ+onyFdXws8m8x985aleI7tpl8oW2SfvDBH3AtfuLUEsJYbg
         1q7uRdckJmOIaox0N7+McusdPS+3R7HNWVxq6BUSSeGZfWkRruLL2uumOQxtPLAHzyDa
         cBG2fpRFWL7+HPa/cBlbVphS9SU/b6PMfVFPFhcAi8UH1CXApe0mLXzn/6c+EZxI1hAQ
         AQDmA5FFVvE+dRX+aebr1oId2tNzhEdwdzdsfBzB8lOeoR+HcitEeyO1JHBC4Lm8UF/L
         EjCDVpZY3Q6+wawiEFx0dxUz5GhTtcwC1qVTE6Tgg76bkHJh+IauGjepnA6JyQQFPN7n
         fSLA==
X-Gm-Message-State: AB4q+uHCMPYXVBLcnMIfplOWpmg00qvDdOD2aed5+wcXita1xANHbmON
	XDLC0jsaoCHWDviW+F0NJNZeznqBE3Ls20NWJG+UMbYXZWpdjMkSpFiF7Iz4dlQdEEjBbYaLH4j
	dO2bF
X-Gm-Gg: AZFdTZdDwvauIlPxMfOfImZWjNJ1bj9KQ9/+GqTF4cL8MvUGUh+uQjyJsfily/Q7bFy
	XYo/g3Tj/RtsfsWyDB3qh9IDcgtEH791Mi7Q1yAMkn6HRyx3aSrVYiBlLRwawFv1oLN2rPOrc1j
	oUyDXbUoVLpf4wvAQgZXkjF1ipS6vPihp9d5tmt94Nesbw7myTWcLvap17RkWfxxizknpDzRNAj
	3r6QNJSfOBSPEJ5R3vlk6fc82OW4BoFGvT2fo8SQSmskI83c5iECcxVYpmHj+m79z+XVUv3Ilb3
	JI4S8w9j5oSn4jol4Ri++G9zBFWW8Lgg1Q4zZOakE8KB0CH/PM5827H3lPtywuBbyFYlQyKXnnJ
	1FJItrmalKkEHI/UUxN/EJaEfgom9PNYdSBQ3fhPYPRTWfvQvW/+e+hKxnbWfHJ/Ynipjh4MRRp
	lKdrOk93nIfcC964x8dgebfZzQZz9vxVveLpIcCbkNh8suNciKLHW3NkCdlvA99qApgutQKoqTU
	XW0jn/AYTH6zbenj02uCNMfT8trAOPX2O07gFZmkuHfIDRLYLFGnSIDDOmquXxggyo1XjQdUnxA
	vsRmAKtzBNC8TW12ZJpZwL4OqzvsIzUuDgpknBPG05mjrIzS+Gvqazl54uP7lgD08MD+9YU0qLM
	hoa1YrAIB0Vnr5s3T+TS162YekRXAVNE+DQE=
X-Received: by 2002:a05:6a00:2c89:b0:8f2:331a:b228 with SMTP id d2e1a72fcca58-8f274ba6f4amr16771185b3a.4.1798506514244;
        Mon, 28 Dec 2026 17:08:34 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:8aa:ec1c:f08:6f97])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm21022277b3a.10.2026.12.28.17.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:08:33 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 4/7] less: fix CVE-2026-145754 and CVE-2026-158802
Date: Mon, 28 Dec 2026 17:08:12 -0800
Message-ID: <20261229010820.1002351-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229010820.1002351-1-tim.orling@konsulko.com>
References: <20261229010820.1002351-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:08:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253770
Content-Type: text/plain; charset="utf-8"

Both let unsafe escape sequences bypass the "less -R" filter. The fixes
are in versions 713 and 715, but 710 is still the version upstream
recommends, so backport them.

Tested with the less ptests on qemux86-64 and qemuarm64.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../less/files/CVE-2026-145754.patch          | 32 ++++++++++++++++
 .../less/files/CVE-2026-158802.patch          | 37 +++++++++++++++++++
 meta/recipes-extended/less/less_710.bb        |  2 +
 3 files changed, 71 insertions(+)
 create mode 100644 meta/recipes-extended/less/files/CVE-2026-145754.patch
 create mode 100644 meta/recipes-extended/less/files/CVE-2026-158802.patch

diff --git a/meta/recipes-extended/less/files/CVE-2026-145754.patch b/meta/recipes-extended/less/files/CVE-2026-145754.patch
new file mode 100644
index 0000000000..1ce69dffc7
--- /dev/null
+++ b/meta/recipes-extended/less/files/CVE-2026-145754.patch
@@ -0,0 +1,32 @@
+From 7590475ba0e060f6812dec1cef00233dcc9a5713 Mon Sep 17 00:00:00 2001
+From: Mark Nudelman <markn@greenwoodsoftware.com>
+Date: Wed, 18 Nov 2026 16:15:02 -0800
+Subject: [PATCH] Fix handling of malformed UTF-8 sequence.
+
+If a UTF-8 sequence contains a nested escape sequence in the URI field,
+and the -R flag is set, the nested sequence would be sent to the terminal
+as raw text. This bypasses the checking normally done to prevent unsafe
+escape sequences from being sent to the terminal.
+Instead, treat any escape sequence nested in an OSC 8 sequence as
+an error (except for the ST sequence "ESC \" which terminates the URI).
+
+CVE: CVE-2026-145754
+Upstream-Status: Backport [https://github.com/gwsw/less/commit/7590475ba0e060f6812dec1cef00233dcc9a5713]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ line.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/line.c b/line.c
+index 82026d8a..b14642cd 100644
+--- a/line.c
++++ b/line.c
+@@ -795,7 +795,7 @@ static ansi_state ansi_step2(struct ansi_state *pansi, LWCHAR ch, lbool content)
+ 		if (ch == '\\')
+ 			return osc_return(pansi, OSC_END, valid_osc_type(pansi->otype, content) ? ANSI_END : ANSI_ERR);
+ 		/* ESC not followed by backslash. */
+-		return osc_return(pansi, pansi->ostate == OSC8_URI_CSI ? OSC8_URI : OSC_STRING, ANSI_MID);
++		return osc_return(pansi, OSC_END, ANSI_ERR);
+ 	case OSC_END:
+ 		return ANSI_END;
+ 	case OSC8_NOT:
diff --git a/meta/recipes-extended/less/files/CVE-2026-158802.patch b/meta/recipes-extended/less/files/CVE-2026-158802.patch
new file mode 100644
index 0000000000..a86faad540
--- /dev/null
+++ b/meta/recipes-extended/less/files/CVE-2026-158802.patch
@@ -0,0 +1,37 @@
+From 84ffeea7805a6f9babeef2dc1cbe93d094adbef4 Mon Sep 17 00:00:00 2001
+From: Mark Nudelman <markn@greenwoodsoftware.com>
+Date: Thu, 17 Dec 2026 12:37:39 -0800
+Subject: [PATCH] Fix sending OSC sequences to terminal if the OSC type number
+ is very large.
+
+If an OSC sequence contains a large type number that overflows an
+integer and the overflowed value is listed in LESSANSIOSCALLOW, the
+sequence will be sent to the terminal. Detect the overflow and
+treat the overflowed value as INT_MAX, which is normally disallowed.
+
+Related to #920.
+
+CVE: CVE-2026-158802
+Upstream-Status: Backport [https://github.com/gwsw/less/commit/84ffeea7805a6f9babeef2dc1cbe93d094adbef4]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+
+Backport changes: drop the NEWS and version.c hunks.
+---
+ line.c | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/line.c b/line.c
+index e4cee17c..ca73f8cc 100644
+--- a/line.c
++++ b/line.c
+@@ -839,7 +839,10 @@ static ansi_state ansi_step2(struct ansi_state *pansi, LWCHAR ch, lbool content)
+ 		{
+ 			if (ckd_mul(&pansi->otype, pansi->otype, 10) ||
+ 			    ckd_add(&pansi->otype, pansi->otype, ch - '0'))
++			{
++				pansi->otype = UINT_MAX;
+ 				return osc_return(pansi, OSC_STRING, ANSI_MID);
++			}
+ 			return osc_return(pansi, OSC_TYPENUM, ANSI_MID);
+ 		}
+ 		if (ch == ';')
diff --git a/meta/recipes-extended/less/less_710.bb b/meta/recipes-extended/less/less_710.bb
index 24c52f8fff..f6f680e2cf 100644
--- a/meta/recipes-extended/less/less_710.bb
+++ b/meta/recipes-extended/less/less_710.bb
@@ -27,6 +27,8 @@ DEPENDS = "ncurses"
 
 SRC_URI = "https://www.greenwoodsoftware.com/${BPN}/${BPN}-${PV}.tar.gz \
            file://run-ptest \
+           file://CVE-2026-145754.patch \
+           file://CVE-2026-158802.patch \
            "
 
 SRC_URI[sha256sum] = "d1008fb78dcae1323ddab664bcb352a61f022b1b131bd8018548e021d975ec7a"
-- 
2.47.3

