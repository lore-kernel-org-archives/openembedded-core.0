Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98805.1797337936572764606
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:32:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=fhVdJiqY;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491971ac844so546713f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337935; x=1797942735; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lVD1SeOYWuktoydn/NOJEU5sEed1pgWcQIU88fDNlfc=;
        b=fhVdJiqYzGxwWDOaWW7GikUjZnJMgjl9YybiH0gFpmNsKW/f7hOpB42/HEYpCn8QTY
         pbMvFTzaUWMxyVxQ2KO6u5yH+0QnkIOPDqvV2ffLwrVgNzV7K60gf1fyWo/ksiGee/z3
         03SvBcddMLb18lXKgUgqlhc2Dt9sUYFlOnp4c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337935; x=1797942735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lVD1SeOYWuktoydn/NOJEU5sEed1pgWcQIU88fDNlfc=;
        b=AS8hXa5+nU8E7DqN1FfStSQZFJTl58wOiKzbITrS8SLouqxvJawbvHzbjdRrAaUn+W
         KEuu6PhAyciwCi6U9ndavHmzOhus7YYDuuUPt8vxPIfXuGsgnNJ8Fh+DMDy+hsBBeVaE
         bXdmOoeiN/FHw/G/QoHQIxWod/Uu0oRwEEgGjR9o7qj8sgCrX6nXSBelx5SY/VelRtMk
         lOH/09ouQKB3ylYzZNrZgBqdQZ+VKfvmWVhBlUBOz95P93zPgGHCiiI715mJJAHxl5u6
         7cXhEK8NAgG6FVVPvO+OJHb4DJITQ+JImK11+KnPfymG5S5tr8TT9WFQ4w91Es+jxt2I
         TcNg==
X-Gm-Message-State: AB4q+uEEj+0R7o9w2W4oOJfis3fKQaRe4Ug1P/SGDo07JFH5Lve32KQ+
	J2R1rw3ZXrbM8Mo7S+0Lr7EBNTTSYJLc/VUivEdU9C+ByKn5oUPy/dQZrWuH9m07ErFAReibVHv
	aRd9uU4c=
X-Gm-Gg: AZFdTZfqH9RA6qCJvzsxHQRntO2/vo6Qicw+xS8YZTMw058oHKBosRknVsdxAzKGeVJ
	ZuvkbceZCwKHA5m0EP5yUxQs09pFKWV4tdAANgDe/56UwEwKgN+M7cZ7DxMh8yNtiHI4hxuN0Di
	aN5O5iDTCh2CwSqaDJmmpDc+BbBLRgp9SYprmt9RK8HGqh5yVIAGVyF6NBIozNikNEU9G/Smgqv
	7Ozp5Jq/GLTrmsSryeMdciDGyS5V7SHuVuqR8DO86PlJwEAb68WrSgKPcSSrWoKh9UL63rXtvaf
	0orY4tQj0mxOR+kJgYyC1zZ13paSsalLsy73W5Xu71dWhCfh4OfJJFldbi2oEvftaTDIiwwL+03
	C4++g2XQFx1cRtaCGGMUQ/PcA705e7FT62Kdv1pdBYbeez+y5yhSZv6my/e+GRBcttV7P89oOII
	8OJ/Fy0qhqmvAn3doY72QOJRn10GUU25Dh+TLUOtWMRAJkCLKJLTu3FxwCoC3DRYGq0B/Fs7yQC
	Da5iskxftb+K2L3+oNT1450PIFwoUW1v6L0GNMIT4JU+OBKz9fD2M5fRPeRW8lfd9aW1+CFctvu
	fp3fBnnAYLFWL8Mped+ww2zs/w76v4scrplDKmQpQRrl7F7BeLzaXU4T
X-Received: by 2002:a05:6000:3111:b0:4e8:965d:8390 with SMTP id ffacd0b85a97d-4e8965d8405mr5665054f8f.27.1797337934884;
        Tue, 15 Dec 2026 04:32:14 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm3364849f8f.13.2026.12.15.04.32.14
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:14 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 7/7] classes/recipes: Use a boolean for UPSTREAM_VERSION_UNKNOWN
Date: Tue, 15 Dec 2026 12:32:06 +0000
Message-ID: <20261215123206.255801-7-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
References: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:32:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252893
Content-Type: text/plain; charset="utf-8"

Covert to a boolean type and access with getBool().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb     | 2 +-
 .../recipes-test/git-submodule-test/git-submodule-test.bb       | 2 +-
 meta/lib/oe/recipeutils.py                                      | 2 +-
 meta/lib/oeqa/selftest/cases/distrodata.py                      | 2 +-
 meta/recipes-connectivity/avahi/avahi_0.9.bb                    | 2 +-
 meta/recipes-devtools/syslinux/syslinux_6.04-pre2.bb            | 2 +-
 meta/recipes-extended/unzip/unzip_6.0.bb                        | 2 +-
 meta/recipes-support/vim/vim.inc                                | 2 +-
 8 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb b/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb
index cc06ed2c1ff..73580971e5e 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb
@@ -6,7 +6,7 @@ DEPENDS = "libxres libxext virtual/libx11 ncurses"
 SRC_URI = "https://downloads.yoctoproject.org/releases/xrestop/xrestop-0.4.tar.gz \
            file://readme.patch.gz \
            "
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 S = "${UNPACKDIR}/xrestop-0.4"
 
diff --git a/meta-selftest/recipes-test/git-submodule-test/git-submodule-test.bb b/meta-selftest/recipes-test/git-submodule-test/git-submodule-test.bb
index fd54c8508bb..c4ec95cbc07 100644
--- a/meta-selftest/recipes-test/git-submodule-test/git-submodule-test.bb
+++ b/meta-selftest/recipes-test/git-submodule-test/git-submodule-test.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda
 
 INHIBIT_DEFAULT_DEPS = True
 
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 SRC_URI = "gitsm://git.yoctoproject.org/git-submodule-test;branch=master;protocol=https"
 SRCREV = "f280847494763cdcf71197557a81ba7d8a6bce42"
diff --git a/meta/lib/oe/recipeutils.py b/meta/lib/oe/recipeutils.py
index 43890fd17a4..d5a2c204c2a 100644
--- a/meta/lib/oe/recipeutils.py
+++ b/meta/lib/oe/recipeutils.py
@@ -1094,7 +1094,7 @@ def _get_recipe_upgrade_status(data, stable_upgrade):
     pn = data.getVar('PN')
     cur_ver = uv['current_version']
 
-    upstream_version_unknown = data.getVar('UPSTREAM_VERSION_UNKNOWN')
+    upstream_version_unknown = data.getBool('UPSTREAM_VERSION_UNKNOWN')
     if not uv['version']:
         status = "UNKNOWN" if upstream_version_unknown else "UNKNOWN_BROKEN"
     else:
diff --git a/meta/lib/oeqa/selftest/cases/distrodata.py b/meta/lib/oeqa/selftest/cases/distrodata.py
index f2c6124d704..4e65d5a207c 100644
--- a/meta/lib/oeqa/selftest/cases/distrodata.py
+++ b/meta/lib/oeqa/selftest/cases/distrodata.py
@@ -29,7 +29,7 @@ class Distrodata(OESelftestTestCase):
             msg = msg + """
 The following packages failed upstream version checks. Please fix them using UPSTREAM_CHECK_URI/UPSTREAM_CHECK_REGEX
 (when using tarballs) or UPSTREAM_CHECK_GITTAGREGEX (when using git). If an upstream version check cannot be performed
-(for example, if upstream does not use git tags), you can set UPSTREAM_VERSION_UNKNOWN to '1' in the recipe to acknowledge
+(for example, if upstream does not use git tags), you can set UPSTREAM_VERSION_UNKNOWN to True in the recipe to acknowledge
 that the check cannot be performed.
 """ + "\n".join(regressed_failures)
         if len(regressed_successes) > 0:
diff --git a/meta/recipes-connectivity/avahi/avahi_0.9.bb b/meta/recipes-connectivity/avahi/avahi_0.9.bb
index d5f8cd8ae99..1225927b168 100644
--- a/meta/recipes-connectivity/avahi/avahi_0.9.bb
+++ b/meta/recipes-connectivity/avahi/avahi_0.9.bb
@@ -31,7 +31,7 @@ PV = "0.9~rc5"
 SRCREV = "71b640e686964efb27cb708f4457ffaed183c319"
 
 # The git tag check skips -rc tags and there is no 0.9 release yet
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 GITHUB_BASE_URI = "https://github.com/avahi/avahi/releases/"
 
diff --git a/meta/recipes-devtools/syslinux/syslinux_6.04-pre2.bb b/meta/recipes-devtools/syslinux/syslinux_6.04-pre2.bb
index 449a75ebf8a..0a0046ac219 100644
--- a/meta/recipes-devtools/syslinux/syslinux_6.04-pre2.bb
+++ b/meta/recipes-devtools/syslinux/syslinux_6.04-pre2.bb
@@ -33,7 +33,7 @@ SRC_URI[sha256sum] = "4441a5d593f85bb6e8d578cf6653fb4ec30f9e8f4a2315a3d8f2d0a8b3
 RECIPE_NO_UPDATE_REASON = "6.04-pre3 is broken"
 UPSTREAM_CHECK_URI = "https://www.zytor.com/pub/syslinux/"
 UPSTREAM_CHECK_REGEX = "syslinux-(?P<pver>.+)\.tar"
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 # We can build the native parts anywhere, but the target has to be x86
 COMPATIBLE_HOST:class-target = '(x86_64|i.86).*-(linux|freebsd.*)'
diff --git a/meta/recipes-extended/unzip/unzip_6.0.bb b/meta/recipes-extended/unzip/unzip_6.0.bb
index 1d22855e1c1..de8e621217f 100644
--- a/meta/recipes-extended/unzip/unzip_6.0.bb
+++ b/meta/recipes-extended/unzip/unzip_6.0.bb
@@ -34,7 +34,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/infozip/UnZip%206.x%20%28latest%29/UnZip%206.0/
         file://0001-unix-configure-fix-detection-for-cross-compilation.patch \
         file://gcc15.patch \
 "
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 SRC_URI[sha256sum] = "036d96991646d0449ed0aa952e4fbe21b476ce994abc276e49d30e686708bd37"
 
diff --git a/meta/recipes-support/vim/vim.inc b/meta/recipes-support/vim/vim.inc
index 85f95b4710f..23473af79d0 100644
--- a/meta/recipes-support/vim/vim.inc
+++ b/meta/recipes-support/vim/vim.inc
@@ -24,7 +24,7 @@ SRCREV = "816b2a05e6b8235a002fff719ea91e0f532a50f6"
 # Do not consider .z in x.y.z, as that is updated with every commit
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+\.\d+)\.0"
 # Ignore that the upstream version .z in x.y.z is always newer
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 VIMDIR = "vim${@d.getVar('PV').split('.')[0]}${@d.getVar('PV').split('.')[1]}"
 
