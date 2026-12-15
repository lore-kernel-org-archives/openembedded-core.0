Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.103364.1797350479068285958
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:01:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=GavXWKdY;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.208.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso1063232a12.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797350477; x=1797955277; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ynbqC9tX7XiEkzn7aYgsl0pnReKTOARoErWmq1c7Krk=;
        b=GavXWKdYKI+OIYYCtyeTheTt6hCzXAmCC29ya1DsU9NFyAx6TbHzYJBkMrY2/1YzAt
         5doAo2qPP+cZDkiQHzAt4D5zF8wzdlvDoEYPbBePOwF4QTsDb/2GyGGHcSNwfmkRzHob
         LJcVFpUww7eIllQ8kCjf28PwGXOpjjGTa90as=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350477; x=1797955277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ynbqC9tX7XiEkzn7aYgsl0pnReKTOARoErWmq1c7Krk=;
        b=2yBg53anIhWSZz6KMK5m5/QkVHvzJxvaTc2NVz8zuMjNnJ0yK6814kv5DwQrTMP1aI
         ZUMfBzrSoUjpW5SxgcYAfuxPynA2Grk/z1GjBvncy7K1vxelzmxwBAHwtdZXqVhKI92h
         Z2osjuTLG6+0s0XTQT1wg+/HH5IZ4zZJtakqVrkxRv+j8Y41z3vcv2QuNYh7z7fWbT9e
         8VsE2hOd+4bOU9Vx/p+KrYXLQoRglmUhh4W3lerpdPuTst5P+Chpw4YzYAWLEmLOuX3X
         8zZxMyu0GkoA5jd+EaMSVhMiEdnkMrcg56JjP5ROQK3jxXe6dL6ROBXwRrxkXuJaX+/2
         0HwQ==
X-Gm-Message-State: AB4q+uHkn50WjH7TUuUfqypWFPyni1o3TCvulOX52KvU0r69oOtSpxiH
	C1CXgA3FxTeOzuTaYq2uFGI+FGC7voFKIw/4PIH4fqzDp1QYtICqH+dTpt+4oIyiGT8DOe9LBve
	m+DC0DJY=
X-Gm-Gg: AZFdTZfLe0G8nae+tOdzJQHawsrN7dFApVfvSMkktibpnMAa+rpUoO4y94y+Li2QvoA
	CX5NE82nfbwra9/e8uRrib5/WSGmVmSCsyv3+sMsJ/pF9hZ5CpkFLtGiDogNdcF+Uc3huGtlPw3
	zx3uXv+1IP0TmlNEWCigKZ8NxJpKXkSzNXeL6HJFeqr5ZhDkS32MTyBamZaNaE9G5oLQVuWuLYo
	elGGmccGg1xlZ4+xoCMqxVp4+TEtPJE64rVtya6E3l9NKXbsBtyAXIXdRwvmno+6qb6MnsKFqub
	2mMN00uA6GsBODYdxwZX132w/wyVd1Igt4D/g0daKbuF9jlX9ExTxyUVR9Php8I8MaDm3Sbd/A0
	yX1c1gMV2QWardDTwHES650Q8xKt2XEIHH2Po+kubR7H9F6UfKdBLzwBPhwvFFI1rUP8zffxkM8
	eD0FrZNABWaxPqKNaQHO+w0X5h2P51KbtDJL8kc6ac7XwmIfbQEmKCvbNl2/2otBYaY7MgY3vfA
	Yr2gyRAt1wAypYW4xJ9ZeRi/p6jS4SfuUY9y8rP+S9FOl/hXNRJcE9B4oQW7RN0McY0SjZzyFHG
	hrah89kjagiXkvDnjQEMOc41kGiq4GvWUwXFPIPF0XBY/3OGiezV2WvpfIdC84dyqq3KMBfm3d2
	Jnw==
X-Received: by 2002:a05:6402:2b91:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6c3c72294d2mr6217512a12.37.1797350476888;
        Tue, 15 Dec 2026 08:01:16 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm4419846f8f.16.2026.12.15.08.01.15
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:01:15 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/6] classes/lib: Use bb.utils.to_boolean() for packaging and kernel variables
Date: Tue, 15 Dec 2026 16:01:08 +0000
Message-ID: <20261215160111.477877-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
References: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:01:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252915
Content-Type: text/plain; charset="utf-8"

Use to_boolean for INHIBIT_PACKAGE_STRIP, PACKAGE_STRIP_STATIC, PACKAGE_DEBUG_STATIC_SPLIT
and KERNEL_VERSION_SANITY_SKIP

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/kernel.bbclass |  2 +-
 meta/lib/oe/package.py             | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 4b1a4a6b004..1510fd2261b 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -484,7 +484,7 @@ kernel_do_install() {
 
 # Must be ran no earlier than after do_kernel_checkout or else Makefile won't be in ${S}/Makefile
 do_kernel_version_sanity_check() {
-	if [ "x${KERNEL_VERSION_SANITY_SKIP}" = "x1" ]; then
+	if [ "${@bb.utils.to_boolean(d.getVar('KERNEL_VERSION_SANITY_SKIP'), False)}" = "True" ]; then
 		exit 0
 	fi
 
diff --git a/meta/lib/oe/package.py b/meta/lib/oe/package.py
index ec5174787c6..b113d47ec08 100644
--- a/meta/lib/oe/package.py
+++ b/meta/lib/oe/package.py
@@ -1116,7 +1116,7 @@ def process_split_and_strip_files(d):
     libdir = os.path.abspath(dvar + os.sep + d.getVar("libdir"))
     baselibdir = os.path.abspath(dvar + os.sep + d.getVar("base_libdir"))
     skipfiles = (d.getVar("INHIBIT_PACKAGE_STRIP_FILES") or "").split()
-    if (d.getVar('INHIBIT_PACKAGE_STRIP') != '1' or \
+    if (not bb.utils.to_boolean(d.getVar('INHIBIT_PACKAGE_STRIP')) or \
             not d.getBool('INHIBIT_PACKAGE_DEBUG_SPLIT')):
         checkelf = {}
         checkelflinks = {}
@@ -1252,7 +1252,7 @@ def process_split_and_strip_files(d):
         results = oe.utils.multiprocess_launch(splitdebuginfo, list(elffiles), d, extraargs=(dvar, dv, d))
 
         if dv["srcdir"] and not hostos.startswith("mingw"):
-            if (d.getVar('PACKAGE_DEBUG_STATIC_SPLIT') == '1'):
+            if bb.utils.to_boolean(d.getVar('PACKAGE_DEBUG_STATIC_SPLIT')):
                 results.extend(oe.utils.multiprocess_launch(splitstaticdebuginfo, staticlibs, d, extraargs=(dvar, dv, d)))
             else:
                 results.extend((file, source_info(file, d)) for file in staticlibs)
@@ -1280,7 +1280,7 @@ def process_split_and_strip_files(d):
                     if not os.access(fpath, os.R_OK):
                         #bb.note("Link %s -> %s" % (fpath, ftarget))
                         os.link(ftarget, fpath)
-                elif (d.getVar('PACKAGE_DEBUG_STATIC_SPLIT') == '1'):
+                elif bb.utils.to_boolean(d.getVar('PACKAGE_DEBUG_STATIC_SPLIT')):
                     deststatic = dv["staticlibdir"] + os.path.dirname(src) + dv["staticdir"] + "/" + os.path.basename(file) + dv["staticappend"]
                     fpath = dvar + deststatic
                     ftarget = dvar + dv["staticlibdir"] + os.path.dirname(target) + dv["staticdir"] + "/" + os.path.basename(target) + dv["staticappend"]
@@ -1333,14 +1333,14 @@ def process_split_and_strip_files(d):
     #
     # Now lets go back over things and strip them
     #
-    if (d.getVar('INHIBIT_PACKAGE_STRIP') != '1'):
+    if not bb.utils.to_boolean(d.getVar('INHIBIT_PACKAGE_STRIP')):
         strip = d.getVar("STRIP")
         sfiles = []
         for file in elffiles:
             elf_file = int(elffiles[file])
             #bb.note("Strip %s" % file)
             sfiles.append((file, elf_file, strip))
-        if (d.getVar('PACKAGE_STRIP_STATIC') == '1' or d.getVar('PACKAGE_DEBUG_STATIC_SPLIT') == '1'):
+        if bb.utils.to_boolean(d.getVar('PACKAGE_STRIP_STATIC')) or bb.utils.to_boolean(d.getVar('PACKAGE_DEBUG_STATIC_SPLIT')):
             for f in staticlibs:
                 sfiles.append((f, 16, strip))
 
@@ -1625,7 +1625,7 @@ def process_filedeps(pkgfiles, d):
 def process_shlibs(pkgfiles, d):
     cpath = oe.cachedpath.CachedPath()
 
-    exclude_shlibs = d.getVar('EXCLUDE_FROM_SHLIBS', False)
+    exclude_shlibs = bb.utils.to_boolean(d.getVar('EXCLUDE_FROM_SHLIBS', False), False)
     if exclude_shlibs:
         bb.note("not generating shlibs")
         return
