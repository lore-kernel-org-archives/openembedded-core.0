Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77563.1797261733759382707
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=KFqulNTh;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so35879715e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261732; x=1797866532; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZfpRUWlX3vdWFTIn7IbZ3MKoCHefkVTxDeQDujNjJ7s=;
        b=KFqulNThtTpmJ9/rcMSh4KU9CqEgEJNAiaeRoNM+gEgIEx5puCNTfd/+K6c8umpLsJ
         0NZ3GZfbRgTEi0kqfTzalhHOZOzbba5LumooztL21n7BZyRTCKs0FJc7a8iEYEAS2fsO
         MuST9LJzAYR/wz4qn+kJG0U8DfBlTOg3LW5Wk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261732; x=1797866532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZfpRUWlX3vdWFTIn7IbZ3MKoCHefkVTxDeQDujNjJ7s=;
        b=vOx2FmB4Oxxolhi12JQzwLV98k8XUwr5Bbozj2ai/ssTFgG62GLd2EyHnVvaQvUlQb
         YpOUXF399jcItpjgegHk6xRpfraJOfQECChy+6snR5l/eIJgXGajmSg3V93hiQIOlBzc
         uPmerC2h2YXjfWTUrEpvXHu56ZSjM3nQW7+8mv+k45RNYRkxtZvTSvCLZpA7lM5WLY/l
         DALSowYp//uE5oybXjSmHKz3AqO19XK0sIFCcV5epWajHwXiVFZ5X45PJNtv/mLakPE4
         ArF5oG28vz3k5VbHw+27kdHwKjKcP/dJ9lc+sOA4VPctoaWli2i5yMPraabEWHa+Kep3
         LC8A==
X-Gm-Message-State: APuU4Z/CZtM/g5JrxwuDfERxsWJe3afu38wnX1Nnv4puTdUAt1WsNlMx
	wBQb/8nDGN/7LP6eTcirqyG3qqcIr9owly/PaU49PZP5ZYaq2/dY06Mk3KOt5qGodkcTh9yQ96N
	lHOr/IqU=
X-Gm-Gg: AZFdTZepbY8UAK8t+g3JhFZ5fnfP1jHNsIlcSxOv0CibtwIxiPNQcbMk12kA/ie0eeP
	/T2pj+7guc3Ggk4vDFIc9uAkmxSX0aw7xo3z+cdqO6VK9qTJSmp82+p8xkvqqMLM7Yuj3XtcFXI
	7F/eaLboihzDznPkHT1ahSsdalWafeFoNnIxhRqWiI2qKJPUYGPwRTnsW7q2CMeoCKk5d1df88T
	BlQ8qRphRsuBXL47WbH6dyAuR1AJiqkPdf11rwQ2HumRPLF/c0XlvewrpezP7IHG4pbLjVPv4rr
	4lSvx/+g2gXt/UTfAdy29ompFvAziRPfidI6G/tyCStn1LuA2Y4Jgfxmsdb85gXhMZXTVzd+obU
	GQbhn2Q++qgORsrFYIiMTnMkS5Q52JEskJ8vrOb0cQaU13dE05EjY9kRvkfFKgb4lPhyWKoUJls
	903c8uwz1DdXTwGqxMuMwlw294V66Y2+VywOBi8j+zMmQJBw8KbKxRpKMgoCpcJjKYiXc71CDHD
	eKG6TAF+r2OiEV+9Bt3MVbBpZ/vf1Pp+Eipclfiy23W1+K12XWN+MHfH4F+QchJsbGzPBMgz/zv
	VrrMyj07ynnrS6DjC2IMl0MgB9ZwAsW7HtWycID+sxMOF/vrqTn4Zni1
X-Received: by 2002:a05:600c:3b04:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc3689ec10mr114287105e9.20.1797261732360;
        Mon, 14 Dec 2026 07:22:12 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.10
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:11 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 11/26] staging: Use getBool() for INHIBIT_SYSROOT_STRIP
Date: Mon, 14 Dec 2026 15:21:42 +0000
Message-ID: <20261214152157.592491-11-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252823
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/staging.bbclass            | 3 +--
 meta/classes-recipe/cross.bbclass              | 2 +-
 meta/classes-recipe/native.bbclass             | 2 +-
 meta/recipes-core/glibc/glibc-package.inc      | 2 +-
 meta/recipes-devtools/clang/clang-cross_git.bb | 2 +-
 meta/recipes-devtools/go/go-runtime.inc        | 2 +-
 6 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/meta/classes-global/staging.bbclass b/meta/classes-global/staging.bbclass
index 1dc7181bc88..a13d42835af 100644
--- a/meta/classes-global/staging.bbclass
+++ b/meta/classes-global/staging.bbclass
@@ -80,8 +80,7 @@ sysroot_stage_all() {
 }
 
 python sysroot_strip () {
-    inhibit_sysroot = d.getVar('INHIBIT_SYSROOT_STRIP')
-    if inhibit_sysroot and oe.types.boolean(inhibit_sysroot):
+    if d.getBool('INHIBIT_SYSROOT_STRIP'):
         return
 
     dstdir = d.getVar('SYSROOT_DESTDIR')
diff --git a/meta/classes-recipe/cross.bbclass b/meta/classes-recipe/cross.bbclass
index d36c200a48d..6e8f517e610 100644
--- a/meta/classes-recipe/cross.bbclass
+++ b/meta/classes-recipe/cross.bbclass
@@ -23,7 +23,7 @@ HOST_CC_ARCH = "${BUILD_CC_ARCH}"
 HOST_LD_ARCH = "${BUILD_LD_ARCH}"
 HOST_AS_ARCH = "${BUILD_AS_ARCH}"
 
-INHIBIT_SYSROOT_STRIP ??= ""
+INHIBIT_SYSROOT_STRIP ??= False
 
 export lt_cv_sys_lib_dlsearch_path_spec = "${libdir} ${base_libdir} /lib /lib64 /usr/lib /usr/lib64"
 
diff --git a/meta/classes-recipe/native.bbclass b/meta/classes-recipe/native.bbclass
index b357b2da7b9..f043a05e740 100644
--- a/meta/classes-recipe/native.bbclass
+++ b/meta/classes-recipe/native.bbclass
@@ -117,7 +117,7 @@ PATH:prepend = "${COREBASE}/scripts/native-intercept:"
 # reused if we manipulate the paths.
 SSTATE_SCAN_CMD ?= "${SSTATE_SCAN_CMD_NATIVE}"
 
-INHIBIT_SYSROOT_STRIP ??= ""
+INHIBIT_SYSROOT_STRIP ??= False
 
 python native_virtclass_handler () {
     import re
diff --git a/meta/recipes-core/glibc/glibc-package.inc b/meta/recipes-core/glibc/glibc-package.inc
index bea841b047e..1122688b27b 100644
--- a/meta/recipes-core/glibc/glibc-package.inc
+++ b/meta/recipes-core/glibc/glibc-package.inc
@@ -1,4 +1,4 @@
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
 
 PACKAGES = "${PN}-dbg sln nscd ldconfig ldd ldso tzcode glibc-thread-db ${PN}-pic libmemusage malloc-debug libnss-db ${PN}-pcprofile libsotruss ${PN} ${PN}-utils glibc-extra-nss ${PN}-dev ${PN}-staticdev ${PN}-doc ${PN}-src"
 
diff --git a/meta/recipes-devtools/clang/clang-cross_git.bb b/meta/recipes-devtools/clang/clang-cross_git.bb
index 0ce631efa16..264e040c428 100644
--- a/meta/recipes-devtools/clang/clang-cross_git.bb
+++ b/meta/recipes-devtools/clang/clang-cross_git.bb
@@ -32,4 +32,4 @@ do_install() {
 	ln -sf ${TARGET_PREFIX}clang ${D}${bindir}/${TARGET_PREFIX}clang++
 }
 # clang driver being copied above is already stripped
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
diff --git a/meta/recipes-devtools/go/go-runtime.inc b/meta/recipes-devtools/go/go-runtime.inc
index e5f17337bcb..de7aa852c16 100644
--- a/meta/recipes-devtools/go/go-runtime.inc
+++ b/meta/recipes-devtools/go/go-runtime.inc
@@ -89,6 +89,6 @@ INSANE_SKIP:${PN}-dev = "staticdev file-rdeps arch"
 
 INHIBIT_PACKAGE_STRIP = "1"
 INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
-INHIBIT_SYSROOT_STRIP = "1"
+INHIBIT_SYSROOT_STRIP = True
 
 BBCLASSEXTEND = "nativesdk"
