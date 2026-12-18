Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14552.1797613257000806897
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 09:00:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=RNdhUsZl;
 spf=pass (domain: mvista.com, ip: 209.85.214.176, mailfrom: sdoshi@mvista.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f533bc59c2so14832105ad.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1797613256; x=1798218056; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NrjF2xkYrDJXeXTdWraW2g0FB/jM3tbefsefA+aXMcY=;
        b=RNdhUsZlABUuqC9a5RCBTQXB+G3HLt6j5RpVJ7opKnsK590TajHt2aYMDr91RpPe+m
         m03NmXzmTO0IOQFOFUclBhPyRYan9rvdZnVEJnSqVoGdHr5JJl0tcdvqCzNNVzEnX22f
         KY2azK+gULV1ot12sGMG8GTZ5pMXjt3xtbr2A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613256; x=1798218056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NrjF2xkYrDJXeXTdWraW2g0FB/jM3tbefsefA+aXMcY=;
        b=A+rww2UyovhRpggG29CO0Lkl/ygw9KJfnF7c38bB92Z5B6C4qb0NRKGb9QQvatYR1r
         EULpB3d6l5FCsfBtA9didMtfomupzOAtLx6I3VwzBwbgDWxr1c8TQZwg7Q17f/E0PkCi
         hw+2WaDMWeJabJcvLzMAORuodLT9M85rucT+pGPJvr5aZRGRLBrjnM0yk5CacIfiJEm1
         gt7cmjN/x3xYPTp3PIUrw+qBdy6VgMZS0boYFBu2S4l6ZM0hNRmyE7q2CclCa8lK+35f
         zkPzLUynGZla8cjc2vIv7PIDbkvYpaua/o7o8o9PhDSgk2QhZ/QEsQZwCXax+unkIoxX
         XeVQ==
X-Gm-Message-State: AB4q+uFC0P9dm0pKt+L3gfZuext+8L03r5cpCggQXK1vAey5PJnz4hKM
	SntL9ACMJYOZfco63CAt6FJOpX3Cr2tEbh8d8EwXXUWjaz7BiqJ7ZIYGgVfxrVKJwJmYWtip3rT
	5/TxHdSI=
X-Gm-Gg: AZFdTZejhPy4sWvLNnuF1jrngliRW4Cu1iLWvPziqCkTEkKfjzgrQc1toeAFShdVhEo
	KeSoB0JLD+KvCizhmS+f5VoVQsTpi5YmjJEFldgUBK0BI3zaWf7Xbeau3Bq4cbWIroBgOmfec5i
	mbmN2k5Y+YyeAr1hfoD8Yth3DkwZFW2ko6dkuB8ElL3yOraygnTFiSyzjavi5hC8QGATa665MT4
	vNq2xaO7xMTTME1YomtRkD9LO1uQrj5V5zbzRIsVetVu8m7jHqPdQbY/d7bxGq5TabSRKA8wrvs
	f9b3zrssu0Rm5UxxYmmPDCWe6MijYTXXdw2UIN+g+iCONX8gTakzMiWyjLpRf0DoFjVhKEgiMNC
	p98NDyBAjyNX0Y0pHZ6l8IHKBYXyn9iqFDk4rPgYcM2qn1ZhebnATgXZx1BmVdlgxuMH6xgAXy0
	mlduG4k0NO0ItlSJnycGVOlCdHrOlsV03jCWor+jbwJQmjQ3f2OZmNrtKoJWewwLz4plqacOkLr
	yrDXbRq/XapdB8LIJrKnoeRmG62dJ1wEpWZHOids3y+tHEgDDafIS0ROjPi7XfaaVaCGR//DG9P
	5uCXaWSjxD3x0scRRlGMotvCdIVqg6lCTbCOG9DNy2jTCqmdxf8dz0g/z/TUpQ==
X-Received: by 2002:a17:902:ce92:b0:2f4:d8ad:d2e4 with SMTP id d9443c01a7336-2f56b6e8362mr24453425ad.73.1797613256333;
        Fri, 18 Dec 2026 09:00:56 -0800 (PST)
Return-Path: <sdoshi@mvista.com>
Received: from MVIN00030.mvista.com ([2409:40c1:300c:5b56:f2a9:3a43:f846:ccb4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm101019865ad.50.2026.12.18.09.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:00:55 -0800 (PST)
From: Siddharth <sdoshi@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Siddharth Doshi <sdoshi@mvista.com>
Subject: [OE-core][scarthgap][PATCH] bind: upgrade 9.18.49 -> 9.18.50+git
Date: Fri, 18 Dec 2026 22:30:47 +0530
Message-Id: <20261218170047.1049054-1-sdoshi@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 17:01:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253325
Content-Type: text/plain; charset="utf-8"

From: Siddharth Doshi <sdoshi@mvista.com>

Bump bind9 to 9.18.50+git, latest commit as on Dec-18-26 to include all
CVE-fixes.

CVE's fixed:
CVE-2026-10723
CVE-2026-10822
CVE-2026-11331
CVE-2026-11622
CVE-2026-11721
CVE-2026-12617
CVE-2026-13204
CVE-2026-13321
CVE-2026-19033
CVE-2026-19630
CVE-2026-19662
CVE-2026-19666
CVE-2026-19667
CVE-2026-19941
CVE-2026-75029
CVE-2026-78301
CVE-2026-80274
CVE-2026-81563
CVE-2026-81736
CVE-2026-94300
CVE-2026-96888
CVE-2026-97313

Other Changes between 9.18.49 -> 9.18.50+
==========================================
https://github.com/isc-projects/bind9/compare/v9.18.49...bind-9.18

Signed-off-by: Siddharth Doshi <sdoshi@mvista.com>
---
 .../bind/{bind_9.18.49.bb => bind_9.18.bb}    | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)
 rename meta/recipes-connectivity/bind/{bind_9.18.49.bb => bind_9.18.bb} (88%)

diff --git a/meta/recipes-connectivity/bind/bind_9.18.49.bb b/meta/recipes-connectivity/bind/bind_9.18.bb
similarity index 88%
rename from meta/recipes-connectivity/bind/bind_9.18.49.bb
rename to meta/recipes-connectivity/bind/bind_9.18.bb
index fef00e363f..29c9c416b3 100644
--- a/meta/recipes-connectivity/bind/bind_9.18.49.bb
+++ b/meta/recipes-connectivity/bind/bind_9.18.bb
@@ -8,7 +8,9 @@ LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=c7a0b6d9a1b692a5da9af9d503671f43"
 
 DEPENDS = "openssl libcap zlib libuv"
 
-SRC_URI = "https://ftp.isc.org/isc/bind9/${PV}/${BPN}-${PV}.tar.xz \
+PV = "9.18.50+git"
+
+SRC_URI = "git://gitlab.isc.org/isc-projects/bind9.git;protocol=https;branch=bind-9.18 \
            file://conf.patch \
            file://named.service \
            file://bind9 \
@@ -18,11 +20,11 @@ SRC_URI = "https://ftp.isc.org/isc/bind9/${PV}/${BPN}-${PV}.tar.xz \
            file://bind-ensure-searching-for-json-headers-searches-sysr.patch \
            file://0001-named-lwresd-V-and-start-log-hide-build-options.patch \
            file://0001-avoid-start-failure-with-bind-user.patch \
-           file://CVE-2026-19667-1.patch \
-           file://CVE-2026-19667-2.patch \
            "
 
-SRC_URI[sha256sum] = "c43ce4548ebed788cd9df63658a7de105ceafba43fcd63fa352b1093e525cd24"
+SRCREV = "4b06d00d3d4c53ee05acb55c47ef8b2d8deff956"
+
+S = "${WORKDIR}/git"
 
 UPSTREAM_CHECK_URI = "https://ftp.isc.org/isc/bind9/"
 # follow the ESV versions divisible by 2
@@ -107,9 +109,17 @@ FILES:${PN}-dev += "${bindir}/isc-config.h"
 FILES:${PN} += "${sbindir}/generate-rndc-key.sh"
 
 PACKAGE_BEFORE_PN += "${PN}-libs"
-# special arrangement below due to
-# https://github.com/isc-projects/bind9/commit/0e25af628cd776f98c04fc4cc59048f5448f6c88
-FILES_SOLIBSDEV = "${libdir}/*[!0-9].so ${libdir}/libbind9.so"
-FILES:${PN}-libs = "${libdir}/named/*.so* ${libdir}/*-${PV}.so"
+FILES_SOLIBSDEV = ""
+FILES:${PN}-dev:remove = "${libdir}/lib*.so"
+FILES:${PN}-dev += " \
+    ${libdir}/libbind9.so \
+    ${libdir}/libdns.so \
+    ${libdir}/libirs.so \
+    ${libdir}/libisc.so \
+    ${libdir}/libisccc.so \
+    ${libdir}/libisccfg.so \
+    ${libdir}/libns.so \
+"
+FILES:${PN}-libs = "${libdir}/named/*.so* ${libdir}/lib*-*.so"
 
 DEV_PKG_DEPENDENCY = ""
-- 
2.34.1

