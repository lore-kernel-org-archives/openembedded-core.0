Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19112.1797702969973046824
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=SQ5Wunuv;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so22495125e9.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702968; x=1798307768; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wgWuvCfFnPqzuG5qIv2ypJw/Jo1Ndh4c6z+VDzPJZqc=;
        b=SQ5WunuvDztvEsKzNyJTWO1RelmaxaOCGCuTOw0MLCunH8GFgCOivY+gnSv6PAiTxN
         xsP0DQ4Ku5iqt2fiRQ51VHgOIjU5xiiezriOWvBXpQooe05MPRj3zsX+CvzPecI40z43
         EiJiAKsNlLEn1Cgbvse8pl6c77rk/aDi46mQxgHapCNqXU6uASaRBorKTPGMpYbD7C3c
         KdiZyBVn2v5YgxpP9flUtddVakHcy3TiQVZZy21xiCBfPyJ2A3/v1vijWF6QREqPyuNP
         dwP2nz/SHuUZzWiF88lklG7SG/CM+Yn7jJbAzjEsi++YT2E1ZySfYic01FkYAI6osKHD
         HsWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702968; x=1798307768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wgWuvCfFnPqzuG5qIv2ypJw/Jo1Ndh4c6z+VDzPJZqc=;
        b=AFBqPO6EZS3pGgzVMlVrw/JdTDYxJI+CtDl3G78X6p1y0sG4rX9Cgga7CKn1tukWLl
         lFPVdWiVeyFoYFPcRJF8e6ERah/HqqIFCGxYoqh+Ysyw8wgh6TrzPpM7zwpVflRoWtwF
         fj0nn6V3oXb+kZmLbg8nJ6RHcEK/EbsFBlCVBgUvAyMfmC53Gb0XETqdyD10Y/pTXhmZ
         nNjLC16mGCnedW03C548LLOkTmdbncbEKQ0SNHyryE9tISyvHm30eexSCAbvz0eZvtpq
         YLFBaAa3/lGhSsGZIKkjvE18RAZx+JwlDRhwB/8PNbAfsrzSWHgFlRARZEf/bkUAApXz
         uQNQ==
X-Gm-Message-State: AB4q+uFLz9b83bQN+pRobugrB3ovlx7Ok/+it0kJqXb6LLlANU2OxSC/
	Hop7cnomRWUCJWvjrt4T7MP5bgZXDupP/sGwzR0vDXuxUwIpWfdlhdCa66JEJB6RAMyQhp8M4kW
	S1nSHGbc=
X-Gm-Gg: AZFdTZfspK65qdl9ZNcYypiTaKtXqxpGo+FLy8ueqtTXBg7nC+riJKiaXvDHGLpyXRj
	SQ3BqFwdDMJV9hxXA2GzMWGj8Y3Ona/g/qNRlvhgmnWyQ2cY6Fzrqmk7CZrhSenOcBa43PBSVDl
	nH9YVNfoW4GR4gqHRTsiu7fg4CNS60GJDD70eITWZNPMNQ/0tIXDF5RP/FSbG+n7DMcNzA708q3
	FsraMzzbBsHnayC/w8d7rB3zhyywF55wINtJuhEAUUBuRXS9Eg89eh2VE/9HyUfgj8Ts7D7Vwmu
	uILbpEm8/4pcBqPVbVYjRRbHVbaHW5kGXzkduOrM7UJw5JkKIEvkdj8NARCxs+uAMpE+0SYsd+y
	useXSFEU3AYiVWop19cJ2ofXLTII8qwvPSydpHOFt5IaAc/BpjsrlB7AZUF3AInCLNGB8iSkl5f
	Ru+CBPz3M7K3C5CELAalRQOfDjNkBi9//joAE8jFRul/T9swix28E4SRioG5AaQ4yJrFllk75cq
	ys6iwhO2wMIdKdhvDabJhFdaPMR8AblI5ptQOleoRYxX8vfMh1Ejwb9SmWmOGV9/rmczX7LQWz+
	+C1T51LYFJt3yNqJRSh7FbIo7FTY4TsreY/+Qo8vIpbEjP12qufe8Zj5SimVD5Qz0eC9vF1kIqz
	0Pfg1NFqiz64JMtLnD0vqAhlmsQIZDfUiXtfuRBlYv/DDJVUm4A==
X-Received: by 2002:a05:600c:6612:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdb28ca2fcmr37907295e9.22.1797702968464;
        Sat, 19 Dec 2026 09:56:08 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:08 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 04/25] libx11: upgrade 1.8.13 -> 1.8.14
Date: Sat, 19 Dec 2026 18:54:07 +0100
Message-ID: <f030587f31d58690649adb3c13c05ad07e31cb4b.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253386
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

ReleaseNotes: https://gitlab.freedesktop.org/xorg/lib/libx11#release-1814

CVE fixed: CVE-2026-94283, CVE-2026-94284, CVE-2026-94285, CVE-2026-88806

Complete Notes:

ximcp: bound XIM_OPEN_REPLY attribute lengths (CVE-2026-94283) (!310 (merged))
ximcp: bound XIM_REGISTER_TRIGGERKEYS keylist lengths (CVE-2026-94284) (!310 (merged))
lcGenConv: bound byteM_parse_codeset() reads (CVE-2026-94285) (!310 (merged))
xkb: Check the keysym range in _XkbReadKeyActions (CVE-2026-88806) (!309 (closed))
OpenDisplay: avoid NULL dereference in out-of-memory error path (!307 (merged))
XSetFontPath: zero-initialize packed font path buffer (#248 (closed), !306 (merged))
_XSend: treat xcb_writev returning 0 as failure (!305 (merged))
_XSend: discard the output buffer after an I/O error (!305 (merged))
XkbSetIndicatorMap: avoid undefined behavior due to left shift (#246 (closed), !304 (merged))
nls: Add ca_ES.UTF-8@valencia locale (#234 (closed), !303 (merged))
Xutil.h: add include of Xresource.h (#242 (closed), !302 (merged))
xkb: fix incorrect size check when growing doodads in a section (!300 (merged))
XlibInt.c: use correct type for Win32 in SocketBytesReadable() (!299 (merged))
XlibInt.h: prevent Win32 CreateWindow macro from leaking into our code (!299 (merged))

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: d4160aec45136aba65407ce0d8f152c0f3f847db)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch       | 2 +-
 .../xorg-lib/{libx11_1.8.13.bb => libx11_1.8.14.bb}             | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-graphics/xorg-lib/{libx11_1.8.13.bb => libx11_1.8.14.bb} (92%)

diff --git a/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch b/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch
index d2c5f5f1422..6d358b1f434 100644
--- a/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch
+++ b/meta/recipes-graphics/xorg-lib/libx11/disable_tests.patch
@@ -1,4 +1,4 @@
-From 37debe301336cfb61e7f81e9e47e5e1019177d8c Mon Sep 17 00:00:00 2001
+From 26c415e836439d2212cea437e11cfb6396436fbc Mon Sep 17 00:00:00 2001
 From: Marko Lindqvist <cazfi74@gmail.com>
 Date: Tue, 8 Jan 2013 09:16:37 +0200
 Subject: [PATCH] libx11: disable tests
diff --git a/meta/recipes-graphics/xorg-lib/libx11_1.8.13.bb b/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
similarity index 92%
rename from meta/recipes-graphics/xorg-lib/libx11_1.8.13.bb
rename to meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
index f5c27e0102a..5dc74671458 100644
--- a/meta/recipes-graphics/xorg-lib/libx11_1.8.13.bb
+++ b/meta/recipes-graphics/xorg-lib/libx11_1.8.14.bb
@@ -23,7 +23,7 @@ XORG_PN = "libX11"
 
 SRC_URI += "file://disable_tests.patch"
 
-SRC_URI[sha256sum] = "69606f485c2c07c14ef64f75b7bb326d48587af33795d9ab3e607c0b5f94f11c"
+SRC_URI[sha256sum] = "bbc78c46217174655c2b32b138ad119f3ac15f50808b4d0b3a2677a4b1afc950"
 
 inherit gettext
 
