Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28006.1798453639332961276
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:27:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RDP6xSKB;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adaf3b69aso5460104eec.0
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453639; x=1799058439; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zA7/3eLFIS+qJpZul4da7lLgteUBWoBCHzbicd6xhog=;
        b=RDP6xSKBaTvmKqDci5vjcTlZx5ursno091CTUd9r2XAfATz6UFcRqe8xjjHC2KB/T6
         iRcAKZFI9gzr9JeaBOVYThLpU1HgnIsmDo13q2CBAZc3wAGG2ASGsSAwlvfR7RMeAh0P
         McOqIIuSDEkrz84eKVWK3WptJgtkn1ZUYZHIa7/tKkbnYILszi9oZ7E1OmVjihk9rTzc
         Eg8SkSRLWgcL3llgVI1dr21g1mchIO0ldrJoYHESuggpAz4j/FwOng6+T3JxD/mJMNCi
         ljDpyQcbI8raoJLr7yOohkzPVPgoy59L31Y+hsO6HSjYuVYg0l0GsB8qJyLPvwMQO5ln
         KVZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453639; x=1799058439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zA7/3eLFIS+qJpZul4da7lLgteUBWoBCHzbicd6xhog=;
        b=wbgXqcbY7wqBPKs2E4nHkiK8Q1xoxhTLifYdorlowBrtJOucBJbS4ReL7itABeODd5
         JHnGjm9BsWCuXJaNQC+BqsBmGGUWKykDFZ2dq3flyu33B/0e8SYmhs22FzU+zCSHJkc/
         1Eoq02QnlAYrFZOGzpF/3q3XKQmnHZIl2jHW9YmN4vx2SQN2ygJd8RPwgkebny0O78ci
         4gPF55A+ksZI1B5+oKpq2OAXOl8LjQcn59F6H7xySBrYepOVtas6MXbhMU073tN0QU4f
         Bb6V2rJoZIHhHQyRPH/4o7zhZgG6kB3p6UKRN18fuyFe6KctMLMpzvYyU/hRsOnPdbKX
         LpAA==
X-Gm-Message-State: AB4q+uHDBYciu/fceJzOQ8aZDLM2s16viAhzHJHfZ0ZktU032Dgr2pgg
	3YkJD0DjNEgt3FrSAswhlI3SM9NIXR2r1FCZ3X73OlZsL0JIM6pCRQwuSULymu4B
X-Gm-Gg: AZFdTZdAyrILscDOxrWoZOmz97UIE0wH00ZFXmNN7a2XP5v5GeRB4Ai7wHUcDu46MhV
	wzhwQm0fl+X0D01O26APqEwgEsp83oQ/+UPztyGFJXhbGTn+inGJzXe+RePXiapBMhtOrOAjpZv
	POAILkVaFtzUZUeDJauDja1KNFZYGlmoFkyd8zukhAES/d/3XGE0ynNkT4X7/0+8NNsU3DrQtUT
	7OArmKs+wriHub2Xhsnv4HIClWMUGnn/b0DBY5X1PwHRsCpGmZZG0lUMNBDb9Z0Fj4xMibn2Sd7
	1anlerupJlHjJRdVlXcgrTN9l53wd/rPjpWjyelXVzcss69DLl3gavZFSK7SvEDc0PQy35QyeK7
	VvubVIb9uz/H6aqyWVmlkKtHOXM0exsoI89ceIGzXehPnUaLOvzylVXoSRhLSPO65+hNzPOQPEu
	vYGfx9K4CEA1Rt7XEbpkDW2yctSxwG4XVZPktGYEAGCR1Dcwzm8P53cbhztV4kDoiGh23WZPe7+
	uKmLxPasw4+Oykx8H6M/StBIXSdwOLUk4qP8HVwjHKjjB6ueE7a8idnLaXU5RGXM7PgiTaXaLfF
	E1m0LcAKk2IL5LFHX4rFIAqJR4znaw7qFd2+adAiT76KPb6nNQp4VXTHV1ZR6ja8CmRb9hlm
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr12686317eec.0.1798453638588;
        Mon, 28 Dec 2026 02:27:18 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25811306eec.10.2026.12.28.02.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:27:18 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 7/8] gettext: do not detect libacl, libattr, json-c and libcurl
Date: Mon, 28 Dec 2026 19:26:59 +0900
Message-ID: <20261228102700.758394-8-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228102700.758394-1-yamane07ynct@gmail.com>
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:27:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253755
Content-Type: text/plain; charset="utf-8"

gettext-native was linked with libattr, json-c and libcurl of the build
host when their headers were installed there:

- libattr: disable xattr support unless the selinux PACKAGECONFIG, which
  depends on attr, is enabled.
- json-c and libcurl: they are only used by the C version of the spit
  program, which has no option to disable it, so add one with a patch. The
  Python version is installed instead, as before on hosts without them.

gettext-native was not linked with libacl by default, but libacl was
detected when selinux was enabled. Give libacl a PACKAGECONFIG of its own.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 ...-gettext-tools-add-disable-spit-in-c.patch | 34 +++++++++++++++++++
 meta/recipes-core/gettext/gettext_1.0.bb      |  5 ++-
 2 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch

diff --git a/meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch b/meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch
new file mode 100644
index 0000000000..61a3eb1616
--- /dev/null
+++ b/meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch
@@ -0,0 +1,34 @@
+From 0fc7184ae8c8a9049875ebc01ecb3b154d1ea0f7 Mon Sep 17 00:00:00 2001
+From: Daisuke Yamane <yamane07ynct@gmail.com>
+Date: Sat, 26 Dec 2026 20:38:44 +0000
+Subject: [PATCH] gettext-tools: add --disable-spit-in-c
+
+libjson-c and libcurl are used whenever they are found, with no option to
+turn them off. Add one, so that the build does not depend on the host.
+
+Upstream-Status: Inappropriate [oe specific]
+
+AI-Generated: Uses Claude Code (Claude Opus 5.6)
+Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
+---
+ gettext-tools/configure.ac | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/gettext-tools/configure.ac b/gettext-tools/configure.ac
+index f30f3a6..125fe78 100644
+--- a/gettext-tools/configure.ac
++++ b/gettext-tools/configure.ac
+@@ -563,7 +563,12 @@ fi
+ AC_MSG_RESULT([$gt_libcurl_found])
+ 
+ dnl Check in which form to install the 'spit' program.
+-AM_CONDITIONAL([BUILD_SPIT_IN_C], [test -n "$LIBJSON_C" && test -n "$LIBCURL"])
++AC_ARG_ENABLE([spit-in-c],
++  [  --disable-spit-in-c     do not build the C version of 'spit', which needs
++                          libjson-c and libcurl],
++  [], [enable_spit_in_c=yes])
++AM_CONDITIONAL([BUILD_SPIT_IN_C],
++  [test "$enable_spit_in_c" != no && test -n "$LIBJSON_C" && test -n "$LIBCURL"])
+ 
+ dnl Check for Emacs and where to install .elc files.
+ dnl Sometimes Emacs is badly installed. Allow the user to work around it.
diff --git a/meta/recipes-core/gettext/gettext_1.0.bb b/meta/recipes-core/gettext/gettext_1.0.bb
index 4bfcee20ee..7613365738 100644
--- a/meta/recipes-core/gettext/gettext_1.0.bb
+++ b/meta/recipes-core/gettext/gettext_1.0.bb
@@ -21,6 +21,7 @@ RCONFLICTS:${PN} = "proxy-libintl"
 
 require gettext-sources.inc
 SRC_URI += " \
+           file://0001-gettext-tools-add-disable-spit-in-c.patch \
            file://use-pkgconfig.patch \
            file://run-ptest \
            file://serial-tests-config.patch \
@@ -38,6 +39,7 @@ export OBJC = "${CC}"
 
 EXTRA_OECONF += "--without-lispdir \
                  --disable-csharp \
+                 --disable-spit-in-c \
                  --disable-libasprintf \
                  --disable-java \
                  --disable-native-java \
@@ -70,7 +72,8 @@ PACKAGECONFIG[libxml] = "--without-included-libxml,--with-included-libxml,libxml
 # or problems if $libdir isn't $prefix/lib.
 PACKAGECONFIG[libunistring] = "--with-libunistring-prefix=${STAGING_DIR_HOST},--with-included-libunistring,libunistring"
 PACKAGECONFIG[msgcat-curses] = "--with-libncurses-prefix=${STAGING_DIR_HOST},--disable-curses,ncurses,"
-PACKAGECONFIG[selinux] = "--with-selinux,--without-selinux --disable-acl,attr libselinux"
+PACKAGECONFIG[selinux] = "--with-selinux,--without-selinux --disable-xattr,attr libselinux"
+PACKAGECONFIG[acl] = "--enable-acl,--disable-acl,acl"
 
 do_install:append:libc-musl () {
 	rm -f ${D}${libdir}/charset.alias
-- 
2.43.0

