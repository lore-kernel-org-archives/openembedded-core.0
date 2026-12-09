Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8334.1796855588515994670
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=PwpOGU3C;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso2885275e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855587; x=1797460387; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ngwETEMBGtnYJxhZ1x3No1VgiHTr0f8QyrzT9PMaWg=;
        b=PwpOGU3C+rKrc0Keib0cmKlfbWPTKVuiIL/SUPuMsJ/qwnK2KhP2ClP98GSNVM8bVh
         aLDzMg8cU24hd/jYHgm9rEe6fXg60IQxalas8NiEwAD1k1QSC//+2RK+1eMwugc/PU1p
         MTNogwH4Kp7ZBzk5TwkssH+vetmZ3JzIZDCtZQfRB+Kte0HMqQJYog9Jev5TPdtt+AAK
         X+Ee/BI5epe5FEp3H6dlm09m4ZjtJY2Zv/88M3v/77Q/epkXNG8V8XbZ8rhScVtSGmFW
         y0XYOmUSpd323J4SEYng0W0q8cT9A6kyvpzS+2rKNEHZR77jr/U8sMMNU3/EaaBH0aEG
         wWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855587; x=1797460387;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ngwETEMBGtnYJxhZ1x3No1VgiHTr0f8QyrzT9PMaWg=;
        b=sR6noRZFg1KG043xLRMTSpkej1Hr3XyuucNR+d9OBPDzRVPEZgkrloaibOlIYXCTHg
         q4HNlFOpYLF3KFpgS7wB9LbTdJECk9gu22gW85WByvqUl3+J8LZ0SfSH1YimVYa0XlI1
         SfHDbtEZMBlGFJl6tioa46d9DWUq2AjKAXsBgDgS1JX1WgLJc0ukL7+0ouRTMNR7Z8hG
         xEiNtvR3jLNnWjDnri6kmPwBO4Jn3qWu9uDfC7Vo31y5TGgsv/IXBK2QU/bwGF7bnN65
         oydinfCQMHGIHywm/rbGOiVS076FhSMm048xPfzjrKZA5FC5qVydfCjIc677skeyFmb2
         2n/g==
X-Gm-Message-State: APuU4Z+zxuwPjpGuU+kZeCwzuYlMWpmknfKNrx1B9/L9s+q4p1wTZPh6
	Gs9+7hv4bN8ZYBu6Af2CHGvNpYFwW6M/b9LRJmKOSHNe7RwWcEY7O29m6p9XxbGPFP4xBtxG+Gl
	ZG95LQwc=
X-Gm-Gg: AZFdTZe7prvzPwIhLWLPHO1R5txpajmLigyLE+wzW/T4WCUTuFaduy3KSVl+83y1Jwc
	sHYTI2rXEYqPKeUFpb6/uLUrN9R4Zey2uOVGOLrphKDa5ku10U81R8lOtZZIHbq/trk7FlmdI4N
	o+Ba35iaNtp5zHXKdWsL/XEOpz8cUsuVUZrEGIv2V5D7pBnt57ZWhsW1A5ef12NNcOsbexN7azL
	i3yGItM2XCk/+pl+rbHT1dN0Bnjqhg+CASxi8wDWFe1xC6/QaDP7BYSeLM+3+BqSMoFAmG5KZ13
	gFvqGRAkrch14x5NM7N7JNvBckETw4GuIa20k4vtcRD5MLPYaa0LkHXJJaUQnjHNkhR1/tNbR3b
	Vsr88a9Ph1B1zB3qGue3RKdJcVHvLGmUKWCgG1B/pGILv29Es/SvIoyYkuzNGkdXuZ6UrEPNNZI
	0hHsyv/5It1rcd9mdDG8IljAwYh64ASAHc+buJMSrs2j1rjGSpo3AykWxkDWIkkI8j0Fj22/6Cj
	oTUcIJ3YHBmirEa2mN/o9STAQuGXPtGW9X/scKCxHP+1M6iTKNdFO3z0uz7cOVEFebf8eBbShzV
	GyrqiRx4R6DmPJx81syw/xX2ICHcXn1IANDUWfssnJWv6WnDSisp5zwer9S7QGBZhExD0Foepd9
	B9dBCL2Rel2Ra1cx6PfIbwfePIaw5
X-Received: by 2002:a05:600c:6994:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bc19d826abmr14234275e9.17.1796855587148;
        Wed, 09 Dec 2026 14:33:07 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.06
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:06 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 54/76] expat: fix CVE-2026-117610
Date: Wed,  9 Dec 2026 23:31:55 +0100
Message-ID: <e6f9cd2a787f63f2f6423598199a55dddd2c33a4.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252460
Content-Type: text/plain; charset="utf-8"

From: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>

This vulnerability, marked as High [1], was fixed upstream [2] since
2.10.0.

Backport the fix to expat v2.8.3.

This backport is actually partial. PR#1444 adds a second commit providing a
new test case, but the code uses helper functions not yet
defined/available. A few other commits would also need to be backported so
that the test compiles at v2.8.3.

[1] https://nvd.nist.gov/vuln/detail/cve-2026-117610
[2] https://github.com/libexpat/libexpat/pull/1444

Signed-off-by: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: refreshed patch]
---
 .../expat/expat/CVE-2026-117610.patch         | 30 +++++++++++++++++++
 meta/recipes-core/expat/expat_2.8.5.bb        |  1 +
 2 files changed, 31 insertions(+)
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-117610.patch

diff --git a/meta/recipes-core/expat/expat/CVE-2026-117610.patch b/meta/recipes-core/expat/expat/CVE-2026-117610.patch
new file mode 100644
index 00000000000..449e15221bb
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-117610.patch
@@ -0,0 +1,30 @@
+From 731159c29d2df0f98ba3a4c61e4bf5d0075acb63 Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Mon, 26 Oct 2026 17:39:32 +0100
+Subject: [PATCH] lib: Fix initial non-final empty subparser call with a
+ handler
+
+CVE: CVE-2026-117610
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/pull/1444/commits/bfc28346fa3efeb8ca56c17437d24a7344e5feab]
+Signed-off-by: João Marcos Costa <joaomarcos.costa@bootlin.com>
+
+---
+ lib/xmlparse.c | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index bff4e06..a598c88 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -3245,6 +3245,11 @@ externalEntityInitProcessor2(XML_Parser parser, const char *start,
+     }
+     parser->m_eventPtr = start;
+     return XML_ERROR_PARTIAL_CHAR;
++  case XML_TOK_NONE:
++    if (! parser->m_parsingStatus.finalBuffer) {
++      *endPtr = start;
++    }
++    return XML_ERROR_NONE;
+   }
+   parser->m_processor = externalEntityInitProcessor3;
+   return externalEntityInitProcessor3(parser, start, end, endPtr);
diff --git a/meta/recipes-core/expat/expat_2.8.5.bb b/meta/recipes-core/expat/expat_2.8.5.bb
index 07ef150e946..26bc26f9f52 100644
--- a/meta/recipes-core/expat/expat_2.8.5.bb
+++ b/meta/recipes-core/expat/expat_2.8.5.bb
@@ -28,6 +28,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/R_${VERSION_TAG}/expat-${PV}.tar.bz2  \
            file://CVE-2026-115506_p3.patch \
            file://CVE-2026-124317_p1.patch \
            file://CVE-2026-124317_p2.patch \
+           file://CVE-2026-117610.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/libexpat/libexpat/releases/"
