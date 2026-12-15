Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98801.1797337932287101003
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:32:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=aJg+04kU;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.218.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c530a7692bcso98517466b.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337931; x=1797942731; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fq3EHxET66U3PJZ0373tM9Ya9k/eYKIQtkdrU8bQWjs=;
        b=aJg+04kUQhVLFnEAlX+q3Tqoh/3vpA+T+hDfwWZJ1G59q3egyMIkNdJ3j5Sa1/ElVu
         Ea28Xtq/xj5qRj0Klrb3t3MwCth+DkrMyKAFkTpRjbJZRSQNFrxXwRFaF+nC1sUQDG/r
         QKN2QzYngWoyEnbulnFOmjE248zGTzBiMQVOI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337931; x=1797942731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fq3EHxET66U3PJZ0373tM9Ya9k/eYKIQtkdrU8bQWjs=;
        b=1z5rVF2meeS8jPbrflIRKgObnrJAkyoH91oLST/z+zESDZr5onY4qZumFW1NW0gc9a
         af7331iJmAvrwEhzKJVv16FNFSZtbq7iqNeQJopAOP+VTZxdt629PaF3J2mMde3jZRhL
         e1plclh3fI8E1NswnK7bzLqScTP93GSGtVwDJi+SmxR3kwLH8HOf5nNOdKCGVWOse1bK
         Gj36kyCw8+R0VKWSctnkAcOZsFkW4erbVx7skDl6hMJy5n3SWev9FX4G0b8dswnuOmvb
         c7muoW7CDFNa/oHYEeD/JDgxBiWf2IalMW3Fr0GC9GCEESYRssWLAliJ/Nq7z9yP5wkQ
         pkGQ==
X-Gm-Message-State: APuU4Z/HQ7vYW8kTWxl3GzlOLcIcmSeSP5feDfFlznVdfGIUR7ymg+m5
	/GAlsK20K/wCV5jptSx7PQfl3WOS5XTlfvYR+AKjTSpEvJPuY5UP+d+jlWrwKS98hRGdyHFFbXt
	GcV1wLEM=
X-Gm-Gg: AZFdTZdReh7o1JsFM/fw8ah/1iUG4kFEpCPqjOR6BYW1R+vLBHg+zBIeCxlbJJCPJsk
	7YBT050i8AjVAEzj1c+gccfVhJ8I7Mg6urCtENut2/8CJd3NN2BKjE0XUqp4WnfwRU4dpI5cKD8
	V2wH1opaK3zrHLvt104QTf32dQIhxtZkREXeW0j9mlSqk8iWwru6ycRy709J/8NXcdIaCKSBHW8
	h4jvKJELNpHa0WE8LJRxw4ZxuLOufmole2azRjgz6n7swgwIHF+LpP7lrYbiPKQJSbawEJ21XDI
	IV9kD0xTWd4YrT9Qi4fdi3aoNHpshq2X97AO4ucpfPnDx08Cdmem8YnIrvCkWaJENzDkYwnbJ9K
	VdtKpCruaxJtjBsWaAn1dy537nWM1Jaq9fF5etmlLm3Y8U9SS7DtVxDH+bfe+veXy19ZwGmT9MX
	0AVllKmvuuUqmygc3QZ6pwXt0gqjjZvWQHownzngc0FChfD0XIFqgEDXcUTJIfP6oZAo2I1HFvA
	61iZOWxao/k/mGRcyZd1BzB4/wpYMyWkCyL+ggeE7bFKdgoXeVFWP4Nym4RWXJubSeKa3aonfgh
	jJuLjNnF6F7tCiB0KUB2hmC3P+Gk55H1IcMsxXP17HXXNNZZyTQkgHXf
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id a640c23a62f3a-c55f3bf0a9fmr636571066b.41.1797337930531;
        Tue, 15 Dec 2026 04:32:10 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm3364849f8f.13.2026.12.15.04.32.09
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:09 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/7] classes/recipes: Use a boolean for INHIBIT_PACKAGE_DEBUG_SPLIT
Date: Tue, 15 Dec 2026 12:32:02 +0000
Message-ID: <20261215123206.255801-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
References: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:32:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252888
Content-Type: text/plain; charset="utf-8"

Covert to a boolean type and access with d.getBool().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-skeleton/recipes-skeleton/useradd/useradd-example.bb | 2 +-
 meta/lib/oe/package.py                                    | 4 ++--
 meta/lib/oe/utils.py                                      | 2 +-
 meta/recipes-core/newlib/libgloss_git.bb                  | 2 +-
 meta/recipes-devtools/go/go-common.inc                    | 2 +-
 meta/recipes-devtools/go/go-runtime.inc                   | 2 +-
 meta/recipes-graphics/piglit/piglit_git.bb                | 2 +-
 7 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/meta-skeleton/recipes-skeleton/useradd/useradd-example.bb b/meta-skeleton/recipes-skeleton/useradd/useradd-example.bb
index bddfcf6f716..d0912459065 100644
--- a/meta-skeleton/recipes-skeleton/useradd/useradd-example.bb
+++ b/meta-skeleton/recipes-skeleton/useradd/useradd-example.bb
@@ -73,4 +73,4 @@ FILES:${PN}-user3 = "${datadir}/user3/*"
 
 # Prevents do_package failures with:
 # debugsources.list: No such file or directory:
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
diff --git a/meta/lib/oe/package.py b/meta/lib/oe/package.py
index cfa008d0521..ec5174787c6 100644
--- a/meta/lib/oe/package.py
+++ b/meta/lib/oe/package.py
@@ -1117,7 +1117,7 @@ def process_split_and_strip_files(d):
     baselibdir = os.path.abspath(dvar + os.sep + d.getVar("base_libdir"))
     skipfiles = (d.getVar("INHIBIT_PACKAGE_STRIP_FILES") or "").split()
     if (d.getVar('INHIBIT_PACKAGE_STRIP') != '1' or \
-            d.getVar('INHIBIT_PACKAGE_DEBUG_SPLIT') != '1'):
+            not d.getBool('INHIBIT_PACKAGE_DEBUG_SPLIT')):
         checkelf = {}
         checkelflinks = {}
         checkstatic = {}
@@ -1248,7 +1248,7 @@ def process_split_and_strip_files(d):
     #
     # First lets process debug splitting
     #
-    if (d.getVar('INHIBIT_PACKAGE_DEBUG_SPLIT') != '1'):
+    if (not d.getBool('INHIBIT_PACKAGE_DEBUG_SPLIT')):
         results = oe.utils.multiprocess_launch(splitdebuginfo, list(elffiles), d, extraargs=(dvar, dv, d))
 
         if dv["srcdir"] and not hostos.startswith("mingw"):
diff --git a/meta/lib/oe/utils.py b/meta/lib/oe/utils.py
index 8fa40da2d11..0eec86635c2 100644
--- a/meta/lib/oe/utils.py
+++ b/meta/lib/oe/utils.py
@@ -647,7 +647,7 @@ def make_arch_independent(d):
 
     # No need to do shared library processing or debug symbol handling
     d.setVar("EXCLUDE_FROM_SHLIBS", "1")
-    d.setVar("INHIBIT_PACKAGE_DEBUG_SPLIT", "1")
+    d.setVar("INHIBIT_PACKAGE_DEBUG_SPLIT", True)
     d.setVar("INHIBIT_PACKAGE_STRIP", "1")
 
     # These multilib values shouldn't change allarch packages so exclude them
diff --git a/meta/recipes-core/newlib/libgloss_git.bb b/meta/recipes-core/newlib/libgloss_git.bb
index 0739651eed5..a0f9a6c2631 100644
--- a/meta/recipes-core/newlib/libgloss_git.bb
+++ b/meta/recipes-core/newlib/libgloss_git.bb
@@ -45,4 +45,4 @@ FILES:${PN}-dev += "${libdir}/cpu-init/*"
 FILES:${PN}-dev += "${prefix}/${TARGET_SYS}/include/machine/*.h"
 
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
diff --git a/meta/recipes-devtools/go/go-common.inc b/meta/recipes-devtools/go/go-common.inc
index a96e67617b4..b7ec5d3282a 100644
--- a/meta/recipes-devtools/go/go-common.inc
+++ b/meta/recipes-devtools/go/go-common.inc
@@ -24,7 +24,7 @@ CVE_PRODUCT = "golang:go"
 CVE_STATUS[CVE-2024-3566] = "not-applicable-platform: Issue only applies on Windows"
 CVE_STATUS[CVE-2024-24786] = "cpe-incorrect: this CVE is for golang-google-protobuf"
 
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 SSTATE_SCAN_CMD = "true"
 
 export GOROOT_OVERRIDE = "1"
diff --git a/meta/recipes-devtools/go/go-runtime.inc b/meta/recipes-devtools/go/go-runtime.inc
index de7aa852c16..eb51331efaa 100644
--- a/meta/recipes-devtools/go/go-runtime.inc
+++ b/meta/recipes-devtools/go/go-runtime.inc
@@ -88,7 +88,7 @@ FILES:${PN}-staticdev = "${libdir}/go/pkg/${TARGET_GOTUPLE}"
 INSANE_SKIP:${PN}-dev = "staticdev file-rdeps arch"
 
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INHIBIT_SYSROOT_STRIP = True
 
 BBCLASSEXTEND = "nativesdk"
diff --git a/meta/recipes-graphics/piglit/piglit_git.bb b/meta/recipes-graphics/piglit/piglit_git.bb
index 8ed812a9649..5c15df9d9da 100644
--- a/meta/recipes-graphics/piglit/piglit_git.bb
+++ b/meta/recipes-graphics/piglit/piglit_git.bb
@@ -56,7 +56,7 @@ do_configure:prepend() {
 # Forcibly strip because Piglit is *huge*, and don't bother trying to split/strip the result.
 OECMAKE_TARGET_INSTALL = "install/strip"
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 RDEPENDS:${PN} = "waffle waffle-bin python3 python3-mako python3-json \
 	python3-misc \
