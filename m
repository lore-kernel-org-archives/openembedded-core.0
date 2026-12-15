Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1526.1797377993818017012
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=O+OmTR5K;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14548565e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377992; x=1797982792; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z58NCu4Gn/D0mDPDmk7bvgVj3G7R90zprWM/EAooGnM=;
        b=O+OmTR5KwU84m6DFQXsVZxLeQe4utltBZWgrM3SfrQqhgp5c4vCkZBFyiKinMYLjyh
         LVLalONWsZLXT4kvOY9jF8Qiq3MoA+P/7w+iEdMpoYkOcGp2kFubOQ7pukaeyKHVxQKX
         kBNAcsEWdvQTGZfUniiVVz7tApZFVNUn/0Gnw9D9av3ntnc+eRRQOflPyMLuzaE6V0Ef
         UvmtsRiVXAGdkh50J5MIZKbsyaVKhF7RpwOAYVZMe3i1nV3w1NqoY5Fl02IiRQlBZaKt
         b5Hh60j8ns6+Zpg7NYCiLLV00oBVCMTceodrtXd0U175MUeZqEz/ZdLJQD9yuq/vfMum
         tdiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377992; x=1797982792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z58NCu4Gn/D0mDPDmk7bvgVj3G7R90zprWM/EAooGnM=;
        b=IAzJfovSYuaM/v8LGiusw+yAn8SJeukYFnaaAa40/z4yoL2RUEI4SuPpAEv7dutuOC
         OyvwaD2IEfx0FtNCnzjLhkZ+n+CjVJtmLU1Iw0/pZpDinFOUFbQmx9b4vy6EDxKemgIt
         DYG4RJqMksA1nw3DYjTSEg3Og9dJ6JRaPxE2jXgLtfjUDvoVUzyCDpyzl5yAOI3rca4c
         WZD2A3oCFH4sP+VXx14PswH658CZSTHo9a8kenL2UswhDnY6YKRQF+ETzLcyD4g53fvB
         lUzoowD1BSvgtM2HR1DXjmJXnboZL/6vMh25JBxm+6ysLGNM7altxaKK1RNC8lreAHPO
         IUgA==
X-Gm-Message-State: AB4q+uHBS1CZrw8Of7bFDEho7m5wZL85gsit7g04uEBgeKa+JcTBu3L4
	2u4YuE4DS1j8DyYd2WaTZTVNokJYfdmE95lXwTp9+oMe3FYqYA/iWYglZAg+u1R0Ze6KT+9bihn
	ZWGAG3C0=
X-Gm-Gg: AZFdTZcIGEC0nTybC+5nTdF9DuHXPzX6BalkB3KmvuuMtvYf6YUJG0UGaHd+h4rjr4G
	xc+BovYWfnoyy5gzU9mFh3JcXBFqX6k8ga/R0FD2e9VdPaIUxmI97EDQy/GX+H8Vl12jv8P12Gz
	UmqlenGL4/Eko0tm46FhrUpFCm5kJqtDQUzs8zqKi9gcVLa2LxcEXBSh11NO9C0M2ECedV7SepW
	89OMBX1dadeVdOmdM8rXj6ErfK1gVi9NmXHVEtvh0dryW/i978SlM96/D8KfkyWUxrW+5t2/DIM
	VXKvrpXV4tZWJgA3UC9+zsTJT0vsoKylD1ISjO19hvziVL4w5Krs6tmstlkhLb6mIFowZKHbEQ9
	FYeO9p3eg/CGO6i1ibFXYbppGq+cHunJx/W44ruOZzoJHxIjlo6Yb2c66tU0+ivYu8qgCwriWKA
	+5mbyyklsbAliivxYOU60liPB5tEMRVfs4RNrzTatN8uR0ItYQ+BKW+/GTgm48ow0hcmBl7+G4+
	K+lgORnHvg4rY83dSQ7W7xMPIMqizazWfLH9gWAF7vUuxLb6CqEN45m2Xmcqr+BeJpwPBa4v8bo
	Myvg3V9Wky+MuXnesd5uyQm/2v2Qft5AGJ9avC5TN28aiUG028P12ignuaqODxRnfF0JsURJyaA
	eKV8RgcB/K2e7T/0aoH4uVMgY1Evxhf1bWDErrURpaM2RArnlsw==
X-Received: by 2002:a05:600c:468d:b0:4bc:3a46:f6e7 with SMTP id 5b1f17b1804b1-4bd9369c26emr10443975e9.3.1797377992333;
        Tue, 15 Dec 2026 15:39:52 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.51
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:52 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 32/78] zip: patch CVE-2018-13410
Date: Wed, 16 Dec 2026 00:38:27 +0100
Message-ID: <35a86062658d4d16976718eadc9cec8d06b5651d.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252989
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch from [1].
This patch is a precondition for patching CVE-2026-130335.
Remove related CVE_STATUS entry.
Zip is not maintained anymore, so there is no upstream.

[1] https://salsa.debian.org/lts-team/packages/zip/-/blob/debian/3.0-12+deb11u1/debian/patches/15-buffer-overflow-cve-2018-13410.patch

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 14ebf5bf6d48c1908491d47b2cec1bf6cd8dcaf4)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../zip/zip-3.0/CVE-2018-13410.patch          | 24 +++++++++++++++++++
 meta/recipes-extended/zip/zip_3.0.bb          |  2 +-
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch

diff --git a/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch b/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch
new file mode 100644
index 00000000000..81c1f13286e
--- /dev/null
+++ b/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch
@@ -0,0 +1,24 @@
+From: Florent 'Skia' Jacquet <florent.jacquet@canonical.com>
+Subject: Fix buffer overflow when using '-T -TT'
+Bug-Debian: https://bugs.debian.org/1093629
+Bug-Ubuntu: https://launchpad.net/bugs/2093024
+Forwarded: https://sourceforge.net/p/infozip/bugs/81/
+
+strlen(unzip_path) + strlen(zipname) + " " + "'" + "'" + '\0'
+The additional space required in the `cmd` buffer is 4, not 3.
+
+CVE: CVE-2018-13410
+Upstream-Status: Inactive-Upstream [lastrelease: 2008]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+
+--- a/zip.c
++++ b/zip.c
+@@ -1437,7 +1437,7 @@
+     /* Replace first {} with archive name.  If no {} append name to string. */
+     here = strstr(unzip_path, "{}");
+ 
+-    if ((cmd = malloc(strlen(unzip_path) + strlen(zipname) + 3)) == NULL) {
++    if ((cmd = malloc(strlen(unzip_path) + strlen(zipname) + 4)) == NULL) {
+       ziperr(ZE_MEM, "building command string for testing archive");
+     }
+ 
diff --git a/meta/recipes-extended/zip/zip_3.0.bb b/meta/recipes-extended/zip/zip_3.0.bb
index d1092551f7f..30d33654a77 100644
--- a/meta/recipes-extended/zip/zip_3.0.bb
+++ b/meta/recipes-extended/zip/zip_3.0.bb
@@ -19,12 +19,12 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/infozip/Zip%203.x%20%28latest%29/3.0/zip30.tar.
            file://0001-unix-configure-use-_Static_assert-to-do-correct-dete.patch \
            file://0001-configure-Include-dirent.h-for-closedir-opendir-APIs.patch \
            file://0001-fileio.c-fix-a-buffer-overflow-detected-issue.patch \
+           file://CVE-2018-13410.patch \
            "
 UPSTREAM_VERSION_UNKNOWN = "1"
 
 SRC_URI[sha256sum] = "f0e8bb1f9b7eb0b01285495a2699df3a4b766784c1765a8f1aeedf63c0806369"
 
-CVE_STATUS[CVE-2018-13410] = "disputed: Disputed and also Debian doesn't consider a vulnerability"
 CVE_STATUS[CVE-2018-13684] = "cpe-incorrect: Not for zip but for smart contract implementation for it"
 
 # zip.inc sets CFLAGS, but what Makefile actually uses is
