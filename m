Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4241.1796933735264084247
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UsrVzbn6;
 spf=pass (domain: gmail.com, ip: 209.85.128.41, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so24075e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933734; x=1797538534; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCdgmVs08ER4PoKsuz3dfj9aIBlpAwy4DP3bgnqfuxE=;
        b=UsrVzbn6EfmCGE/6ydAt2Eq+RJlem4TAgFpVItlMkoZTv5wT9oorTwTiqzuDNdR2gG
         75ep+eK/bKNCns6LZtzbeL8ixZPDX8PmcsalKTCrBkTRHaLP65K0r0NISNLWtMiMR/Sj
         mQG6E/gp6ZtRgqKo2Vv/H2DbIfxDxvoQQVQRLmiGdWTwVrz42Vn93HuL20dRrA/Tccta
         I30SchG3XHpYLy9z+IOglxognGcRFe282lx8/278J79iGl810Okn+VWJshKx3EK7kLTj
         wjHf4WuOyRgcVTSd5aac1+u5czg5fqkfeZ8QLWer3Kb0g8JuabQOCS3hBhFmHSQ41PXI
         KvPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933734; x=1797538534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iCdgmVs08ER4PoKsuz3dfj9aIBlpAwy4DP3bgnqfuxE=;
        b=gUVF39G49beWt5I40tXskwyg3a+FhVLX0BA0o/vW/9J8rwLoXcsKcUk2/SUoPBt9j4
         ect0iE1aEJGtqvCswEKgUv9OqJNSG9moiWgpW1rlTb+jSVbv5UqDZsM4E3CZdefxltT1
         BBvv86aFMD+e9M7guVi7U+9c9PvLqMksfZKNaUKZdvisFG2xPDs1INj4S8/GERqzPvyh
         ywDbFF3tDHYPdpYrMQfEee6Mnq760r482Ta6KrMQqw63vQqnnkLH0IRPIzolFilFsOO3
         ETMKKSXGvrAEIHz2lfS0qLLQvWCHjL3U/pd9xJx6Ofn8bYF/yWxahhU202aswgXZY8/o
         nMyg==
X-Gm-Message-State: APuU4Z9QkV8eHW8w1Zp0qS/cIWsojDiV2oggmsm4zlvsOcMr6097xwvB
	XBAUB5Z0PMf932sN/ukDlwuXx2xa7vrS4LRVxZWiKJch1c5Kpz6pH/0udSF/6g==
X-Gm-Gg: AZFdTZcCDtCmg0sidjP/7AIdW23moh1mlU4ZWgNEN779i6yxg7Tg7Hjd0Wz+8wLqyZI
	e/PGTO7Oze3/Qv2h41w24LRtFBHx94Lu3uYqYXh7z3j804ty4txWP3sOM+HK5a7vu3yWq4acMtX
	MSxH9EJq25kYFioIXvFDUH7nmZIFYqpwsgBcjI3vOC+BZSZlJ8Snpy9psyRdZPeMZWZopEJFepk
	6+adD6zpBiugp1RXqU6vnHnTs2riQ0GFlWp4WEQ90YtnFmOmIovkxL9qiu701WWtzHAaxU/wXcw
	HUEXoZ2k0v2VfjzY5JrvlldwN/4KXDCprATsguYTVTbmsXwLCjrpit4OQzrUGFfZmDOjlWr/mGM
	/VQMBuKrpvfP+lk0krqukA3uD5qLSddoBri6ud9nVfzDpbBR3YaY+AwSCkQRUA7phZj4OIiXzkS
	933cIvli9+GEIYjnEf/FAbVSSxXIHck2TpqR8thhl5KvljGPvlrMcrwkZzEFeltyIYQXZjAYPzC
	GMbrcoGkPbxuKHc5NPzmc/D0GQvXnguTbXCp8m7kceGjNv51wdfr6rs0pQlgabcfpuim5TQfcrT
	8lpQXIGS2YO2pNPUXoW1GCE+A84O8Hy/5+LDju4SUK83tv6iGcMLdSFW44XlgOvYQw==
X-Received: by 2002:a05:600d:11a:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bc279fd684mr6427885e9.11.1796933733663;
        Thu, 10 Dec 2026 12:15:33 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:32 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Upgrade Helper <auh@yoctoproject.org>,
	Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 17/25] python3-pycryptodome: upgrade 3.24.1 -> 4.7.0, drop pycryptodomex
Date: Thu, 10 Dec 2026 21:15:07 +0100
Message-ID: <20261210201515.809939-17-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252575
Content-Type: text/plain; charset="utf-8"

From: Upgrade Helper <auh@yoctoproject.org>

As of 4.x, pycryptodomex variant is no longer provided.
So .inc is merged into the only remaining recipe.

License-update: additional components under Apache/ISC/MIT.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 meta/conf/distro/include/maintainers.inc             |  1 -
 .../python/python3-pycryptodome_3.24.1.bb            |  6 ------
 ...ycryptodome.inc => python3-pycryptodome_4.7.0.bb} | 12 ++++++++++--
 .../python/python3-pycryptodomex_3.24.1.bb           | 11 -----------
 4 files changed, 10 insertions(+), 20 deletions(-)
 delete mode 100644 meta/recipes-devtools/python/python3-pycryptodome_3.24.1.bb
 rename meta/recipes-devtools/python/{python-pycryptodome.inc => python3-pycryptodome_4.7.0.bb} (51%)
 delete mode 100644 meta/recipes-devtools/python/python3-pycryptodomex_3.24.1.bb

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index 2a0876f226d..bed0b893d50 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -694,7 +694,6 @@ RECIPE_MAINTAINER:pn-python3-pyasn1 = "Tim Orling <tim.orling@konsulko.com>"
 RECIPE_MAINTAINER:pn-python3-pycairo = "Trevor Gamblin <tgamblin@baylibre.com>"
 RECIPE_MAINTAINER:pn-python3-pycparser = "Tim Orling <tim.orling@konsulko.com>"
 RECIPE_MAINTAINER:pn-python3-pycryptodome = "Joshua Watt <JPEWhacker@gmail.com>"
-RECIPE_MAINTAINER:pn-python3-pycryptodomex = "Joshua Watt <JPEWhacker@gmail.com>"
 RECIPE_MAINTAINER:pn-python3-pyelftools = "Joshua Watt <JPEWhacker@gmail.com>"
 RECIPE_MAINTAINER:pn-python3-pygments = "Trevor Gamblin <tgamblin@baylibre.com>"
 RECIPE_MAINTAINER:pn-python3-pygobject = "Trevor Gamblin <tgamblin@baylibre.com>"
diff --git a/meta/recipes-devtools/python/python3-pycryptodome_3.24.1.bb b/meta/recipes-devtools/python/python3-pycryptodome_3.24.1.bb
deleted file mode 100644
index 0aa53559d67..00000000000
--- a/meta/recipes-devtools/python/python3-pycryptodome_3.24.1.bb
+++ /dev/null
@@ -1,6 +0,0 @@
-require python-pycryptodome.inc
-inherit python_setuptools_build_meta
-
-SRC_URI[sha256sum] = "3f9e74444c0ecbec7af232a95d282c74b114d53212ce075ed17b7fd7dca32bb3"
-
-CVE_PRODUCT = "pycryptodome:pycryptodome"
diff --git a/meta/recipes-devtools/python/python-pycryptodome.inc b/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
similarity index 51%
rename from meta/recipes-devtools/python/python-pycryptodome.inc
rename to meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
index a0181874cd2..c5692f42dd4 100644
--- a/meta/recipes-devtools/python/python-pycryptodome.inc
+++ b/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
@@ -2,8 +2,11 @@ SUMMARY = "Cryptographic library for Python"
 DESCRIPTION = "PyCryptodome is a self-contained Python package of low-level\
  cryptographic primitives."
 HOMEPAGE = "http://www.pycryptodome.org"
-LICENSE = "BSD-2-Clause AND Unlicense"
-LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=29242a70410a4eeff488a28164e7ab93"
+LICENSE = "BSD-2-Clause AND Unlicense AND (Apache-2.0 OR ISC OR MIT)"
+LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=a514b4a7ad24677ae50f3becb03404e3 \
+                    file://src/mldsa-native/LICENSE;md5=57d860d354e65e10bbeba94c134183ec \
+                    file://src/mlkem-native/LICENSE;md5=dbb448df1f0e5005fc53ae44fbac578e \
+                   "
 
 inherit pypi
 
@@ -26,3 +29,8 @@ FILES:${PN}-tests = " \
 "
 
 BBCLASSEXTEND = "native nativesdk"
+inherit python_setuptools_build_meta
+
+SRC_URI[sha256sum] = "64bca4827d2cd3aa068645da98195797283b0ff5a1a4171576539bb537ccda55"
+
+CVE_PRODUCT = "pycryptodome:pycryptodome"
diff --git a/meta/recipes-devtools/python/python3-pycryptodomex_3.24.1.bb b/meta/recipes-devtools/python/python3-pycryptodomex_3.24.1.bb
deleted file mode 100644
index b24e047a19a..00000000000
--- a/meta/recipes-devtools/python/python3-pycryptodomex_3.24.1.bb
+++ /dev/null
@@ -1,11 +0,0 @@
-require python-pycryptodome.inc
-inherit python_setuptools_build_meta
-
-SRC_URI[sha256sum] = "09081666ffc599976c0b8b29caf2cf82212c0f05bed233c8f8ed53e4f6e1d356"
-
-CVE_PRODUCT = "pycryptodome:pycryptodome pycryptodome:pycryptodomex"
-
-FILES:${PN}-tests = " \
-    ${PYTHON_SITEPACKAGES_DIR}/Cryptodome/SelfTest/ \
-    ${PYTHON_SITEPACKAGES_DIR}/Cryptodome/SelfTest/__pycache__/ \
-"
-- 
2.47.3

