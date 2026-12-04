Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2258.1796365940938354590
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:32:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ne7JXjyg;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so1216702eec.0
        for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 22:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365940; x=1796970740; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XdakuRTrpKdgMgS26uCk0sghQQXUd/79ONdt4+mtbUI=;
        b=ne7JXjygzpq0fqNhBAhSODyjhbAw48ucuR+PCAK2ulkiKQQz341TvAKwcNEjIicrRT
         ChFLKyHE+1CxRneTolKCa5mlKfGwnS8wD6lPjQp38KnNQejktp3JgYTzYARr3R+xEDK7
         1Z5KbrEJin861kKHx3v50TW10Ze0uXzK7KySMXpvOA07UmjjmviM9DDOwnhqgMzWzsSI
         PxmM+ohInTc9SoFt0wFDqpQA3RcxPY+sJhkcqE4tR0CLGftFqIx3MCSNuMOqZFsBJ8uu
         qLCn7mIaOBKvwKspQFGZvXJjaWq+tQlEI7GQ9jPhiESt0MLpN5q8axyqdS5/f2KV8cBw
         DXSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365940; x=1796970740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XdakuRTrpKdgMgS26uCk0sghQQXUd/79ONdt4+mtbUI=;
        b=Io/tDA97uaj0d9EsO+8+deibcSfpaAh3SvvKchDLZiTMaPs31EZ/RvXpXl2d0hQJe8
         1sSCqR/rGobclS1x7+4K7bVRR6kQkFMLyWzUmBdiIuOpbxRp/5BCAYGEH81+Z2tVnEIc
         PgXFyaqka40Xeg7txx8TxOgTbCrBvqZiemkqHgaIgQa/7Zizq9YPBM2sMlYc08NEWwdq
         pGFF5l/YrpM8Hw1fF/AsVob9FjVxyjwidyD2ex8ykEfalzAVHshUPKL/bWAtsdWQ0Dxa
         jQg8izENCNYO/U7BAiO0viEKvABpyL5btA4KisQg7Pc2+aYxcMJ3yrBcZAjvtVjv4juR
         Tdzw==
X-Gm-Message-State: APuU4Z8Q7vfRrrM3q4pQMCXzVtfTFUlfWE07oWo9hSLDsDlCqb6b3GqB
	FOBLl+Aqsr9QSSayLzTMtMv462vrDhsf5r7b4pMnyUgrwM4m+Azti/OtpCjAxRBG
X-Gm-Gg: AZFdTZeKI1OSrTIHAAp8OmRSp9JDmSahQtdOlxdw/zX2CTZUfcmM1CxyUVCDE0qNGLs
	nQHfP8GnoXnkpU4iZnGPZg2x4d3hFb5GD9N32z/b1fLPu2NK2sP959XHbLIMlRbu6+SrCYamKqH
	avMjPClkoH9S9IyMRUapTRbvfha/rfaHre1vdLwFlSwl35VI6vRLJna1dmurC7CxTO+sXs6LFd4
	OnT2NI2VaJE/d0osnR+DTyHNBeJ8NISjlmCES9DejLxV4oocILqCw6CxQwwqTMBWEFfVpl044fa
	jhmO+zVIddEBSnSLs4fydSGom32fMNx0F2NLMcU7xzdqnKfW9Hwayvr5OCy10qClLpRl7Dm9Bjc
	oAD6JgcYrgLtR0Gg7THIkE+hCyVV5Ow1GXdulEdq3aT72ke7UAXUhiKpRwz9Abjn3UiO8V/1IR4
	fo8w7xxaX6L0tyr4tjUcXJTH7r3fJrRfezTpPFTEWJDxsFVem5Mvr1MFQeVM8ojpSD6QCoYOkLU
	nJ0a5kw85QdTXQU9rtVcOuTncx9YiK3fiB7IdlJEEf5XhWlmwb8+/yqSU3OBpVhRy4I5WB7tDVV
	cD/ERvDTUm7FmECJLV/hcB9mJDlazcTJtoWDGQopN1wzsIn5TYuJ2KRy1YC1cyujCl4GY9Mwl4p
	szMF3f/mdmz+72TbE2yzAfx487NcucF1y9jgmOk9UrxW0dVSqVhx7C4x1bOkiOgkmwsh/Q+/ERe
	U/lxgwLQ9YacSTi+AG5zFSEhalk0/vZnpNgUSVvh1UWvakkuzhvdy3Vy7l/K4CKXoIzJpq/dREa
	vb/9aCtN3xhA8gSEfOWAMiSzbqOkuDO225KyPfiOjdAcUNPFaYPvUs3/FRKkfA4xRDwrB7R25Ui
	nQTb
X-Received: by 2002:a05:7301:6195:20b0:387:40ef:7b4 with SMTP id 5a478bee46e88-3875221241dmr1219033eec.38.1796365939909;
        Thu, 03 Dec 2026 22:32:19 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm5480707eec.11.2026.12.03.22.32.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:32:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH 1/2] pipewire: upgrade 1.6.11 -> 1.6.12
Date: Thu,  3 Dec 2026 22:32:15 -0800
Message-ID: <20261204063216.2449490-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:32:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251937
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- pulse-server: avoid ringbuffer wrap around and ignore monitor nodes
  when finding the default source.
- Fix races in the data loop and thread loop, and a stream crash with
  reliable output and no buffer I/O.
- Improve link permission checks.
- GStreamer, V4L2, ALSA plugin, JACK and echo-cancel fixes.
- libcamera 0.8 compatibility.

Drop 0003-spa-libcamera-device-0.8-compatibility.patch, a backport of
upstream 15c4a92cea which is in this release.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...a-libcamera-device-0.8-compatibility.patch | 50 -------------------
 ...{pipewire_1.6.11.bb => pipewire_1.6.12.bb} |  3 +-
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch
 rename meta/recipes-multimedia/pipewire/{pipewire_1.6.11.bb => pipewire_1.6.12.bb} (99%)

diff --git a/meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch b/meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch
deleted file mode 100644
index 1030d6aaaf..0000000000
--- a/meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 15c4a92ceae560a4e8c6c14b8c338db075860a57 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Barnab=C3=A1s=20P=C5=91cze?= <pobrn@protonmail.com>
-Date: Tue, 27 Oct 2026 21:28:56 +0100
-Subject: [PATCH] spa: libcamera: device: 0.8 compatibility
-
-Version 0.8 of libcamera has incompatible changes, so adjust the code,
-while keeping compatibility with older versions as well.
-
-(cherry picked from commit 54f2f51f5233026e608f8235f5377b9b473918e3)
-
-Upstream-Status: Backport [https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/15c4a92ceae560a4e8c6c14b8c338db075860a57]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- spa/plugins/libcamera/libcamera-device.cpp | 10 ++++++++++
- 1 file changed, 10 insertions(+)
-
-diff --git a/spa/plugins/libcamera/libcamera-device.cpp b/spa/plugins/libcamera/libcamera-device.cpp
-index 0aeaed855..c6b6106bc 100644
---- a/spa/plugins/libcamera/libcamera-device.cpp
-+++ b/spa/plugins/libcamera/libcamera-device.cpp
-@@ -28,6 +28,7 @@
- 
- #include <libcamera/camera.h>
- #include <libcamera/property_ids.h>
-+#include <libcamera/version.h>
- 
- using namespace libcamera;
- 
-@@ -69,12 +70,21 @@ const char *cameraLoc(const Camera& camera)
- {
- 	if (auto location = camera.properties().get(properties::Location)) {
- 		switch (location.value()) {
-+#if LIBCAMERA_VERSION_MAJOR > 0 || (LIBCAMERA_VERSION_MAJOR == 0 && LIBCAMERA_VERSION_MINOR >= 8)
-+		case properties::LocationFront:
-+			return "front";
-+		case properties::LocationBack:
-+			return "back";
-+		case properties::LocationExternal:
-+			return "external";
-+#else
- 		case properties::CameraLocationFront:
- 			return "front";
- 		case properties::CameraLocationBack:
- 			return "back";
- 		case properties::CameraLocationExternal:
- 			return "external";
-+#endif
- 		}
- 	}
- 
diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
similarity index 99%
rename from meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
rename to meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
index 5fe4f3cb90..f641cd7b6d 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -12,12 +12,11 @@ LIC_FILES_CHKSUM = " \
 
 DEPENDS = "dbus"
 
-SRCREV = "4287f31510771fc999f8a58a024c81ca10b8d55f"
+SRCREV = "d3069f761fe7d6e54980d55d59de22ce8cdf6bb4"
 BRANCH = "${@oe.utils.trim_version('${PV}', 2)}"
 SRC_URI = "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=${BRANCH};protocol=https;tag=${PV}"
 SRC_URI += "file://0001-pipewire-compress-offload.patch"
 SRC_URI += "file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch"
-SRC_URI += "file://0003-spa-libcamera-device-0.8-compatibility.patch"
 
 inherit meson pkgconfig systemd gettext useradd
 
