Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77561.1797261749823889889
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=YHnIsI0N;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35636435e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261748; x=1797866548; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SWzlNhTzlcLwe0SrNLKFSBnqeXHGytkRBHhJEteIHZE=;
        b=YHnIsI0N65bdE230Noqev8pfynwJFw10NmMTPV7SbUJ/+1m7qTWnUISuirS9mXcIB2
         HiyHmIIq8GaBCuvsTm3VC99qmelx1uEE5d4pHfPpZZ3OZfMw1IoeL5gpZdHlQrzhggjK
         H2ACe9TQi58SeF7DPxhSZhwZ0f+zg5xVDwyVs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261748; x=1797866548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SWzlNhTzlcLwe0SrNLKFSBnqeXHGytkRBHhJEteIHZE=;
        b=tMq5BN5dZ7RBC68T7rejbCo/gqvh/kgwph17J/HWJvOIEzHJ0CafjF9JuO3Slr1Z5W
         HJfVgg3qk9x9MT1F7Co1noalJuUtK4xFXM3adaBzvoe0Uu8lOf7PXSKfCtJzthQAfs9j
         vynXzTgO4uUEnRmYtBKaUiyDMLE98O5wNeDwAgydENLkLipt5hN/rjnxRyeuwkg5N1FP
         gLpkQSSkKj9qW3ihoo4Zt8db/Jm6CNLa514PHVQb4myRN485rUruDl7aCtiDnzX7O0QE
         TyYE9bUQ5ZoEiJ0pKTcNvgTTLEjyNSqYI1ZfKyWiwyobyDNzqB9323tKz4cvawScywYN
         Sbag==
X-Gm-Message-State: APuU4Z8OcWOoUx9v+QFLrn3j9mToG+ZfOS6mCZXcIHLkauYvCbqGe+RR
	S4aMz8IqywbyGQTUN1KS2R8lwHMkKf3gqZ4CLY//6RxvVKzAVbmtD7UpYmP3BTs/YvVvx0kYfIK
	Le6OnFN0=
X-Gm-Gg: AZFdTZfwuKifbkUztfp0GDJm1UQOGlqgfbAjT6L88xnsWF1sBUz+I9xdzs5HIUQrkfI
	ZsXZ4vQTq4KFnKj1HGkJEifSZTXYbaq2WNkb5aXIyTk4jn76YKlk3920q4Ujq4NR9zPyB8YGwnp
	xu1KMNOt3oDFinEa1GHnDJc179cRlz91VkWx3AibKeeNyWfGMsYRPqJL+bH9gQB85Sgb3BIfKmt
	VHndBE7XslWZkrxXneiGS8f5WTb4sB0WEVkqnYezFBTDxlN3ie8TLWvUYVzSkVZ1cJ6S1lpqf7A
	g674xFafj44tOT9az6N1jX7KTxAL8iJqxIHZ35NQy6N2pYwqHfVR6GKYn3scxR87vZCLKbSmROp
	XL5PrhN5qEwl71efgAGb78mzSOhpFEA3d3p0gmRCQsLsvF0qx3Oma/1elSFXR2qnu6Qxx0k9e2i
	AkdmD1MMxDe2wdzBtv4Zgc+6ZxIiL3S/R1ceFYu98ucnxVsnSceCHAv/dBeHnp7jmu7mSyU4SL4
	fWS41/0WJ+eDyV4jBAnI3OhYWXafvk8ZhAneeHHaI2qwQHQjC4reXMl8DX5DI4zCn3y3n78Ni/n
	wXLz6ri6Zn/AI2nDT0JXGy3ewBPkS8RgoUYEoYWbu1Gn9z8EPPXbbUqV
X-Received: by 2002:a05:600c:4e01:b0:4b8:d17e:da27 with SMTP id 5b1f17b1804b1-4bc368b8f55mr116213545e9.27.1797261747963;
        Mon, 14 Dec 2026 07:22:27 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.26
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:27 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 23/26] classes/lib/scripts: Use booleans for func/python/task/export/unexport flags
Date: Mon, 14 Dec 2026 15:21:54 +0000
Message-ID: <20261214152157.592491-23-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252836
Content-Type: text/plain; charset="utf-8"

BitBake has updated to use booleans for these task flags so we need to update
the metadata references to match.

The python task flag needs special care since it also used by PACKAGECONFIG
entries so we need to ensure it is only referenced for functions.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/package_rpm.bbclass   |  2 +-
 meta/classes-global/sstate.bbclass        |  2 +-
 meta/classes-recipe/cml1.bbclass          |  2 +-
 meta/classes-recipe/go.bbclass            | 12 ++++++------
 meta/classes-recipe/image.bbclass         |  8 ++++----
 meta/classes-recipe/native.bbclass        |  4 ++--
 meta/classes/archiver.bbclass             |  2 +-
 meta/classes/externalsrc.bbclass          |  2 +-
 meta/classes/terminal.bbclass             |  8 ++++----
 meta/conf/bitbake.conf                    |  2 +-
 meta/lib/oe/data.py                       |  2 +-
 meta/lib/oeqa/utils/commands.py           |  2 +-
 meta/recipes-bsp/gnu-efi/gnu-efi_4.0.4.bb |  2 +-
 meta/recipes-multimedia/x264/x264_git.bb  |  2 +-
 scripts/contrib/bbvars.py                 |  2 +-
 scripts/lib/devtool/ide_sdk.py            | 10 +++++-----
 scripts/lib/devtool/menuconfig.py         |  2 +-
 scripts/lib/devtool/standard.py           |  2 +-
 scripts/lib/recipetool/append.py          |  2 +-
 scripts/verify-bashisms                   |  2 +-
 20 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/meta/classes-global/package_rpm.bbclass b/meta/classes-global/package_rpm.bbclass
index c3ee66b28c6..58540387b10 100644
--- a/meta/classes-global/package_rpm.bbclass
+++ b/meta/classes-global/package_rpm.bbclass
@@ -625,7 +625,7 @@ python do_package_rpm () {
 
     # Build the rpm package!
     d.setVar('BUILDSPEC', cmd + "\n" + cleanupcmd + "\n")
-    d.setVarFlag('BUILDSPEC', 'func', '1')
+    d.setVarFlag('BUILDSPEC', 'func', True)
     bb.build.exec_func('BUILDSPEC', d)
 
     if d.getVar('RPM_SIGN_PACKAGES') == '1':
diff --git a/meta/classes-global/sstate.bbclass b/meta/classes-global/sstate.bbclass
index ae490b0e8a3..217d7cfafb3 100644
--- a/meta/classes-global/sstate.bbclass
+++ b/meta/classes-global/sstate.bbclass
@@ -456,7 +456,7 @@ python sstate_hardcode_path_unpack () {
 def sstate_clean_cachefile(ss, d):
     import oe.path
 
-    if d.getVarFlag('do_%s' % ss['task'], 'task'):
+    if d.getBoolFlag('do_%s' % ss['task'], 'task'):
         d.setVar("SSTATE_PATH_CURRTASK", ss['task'])
         sstatepkgfile = d.getVar('SSTATE_PATHSPEC')
         bb.note("Removing %s" % sstatepkgfile)
diff --git a/meta/classes-recipe/cml1.bbclass b/meta/classes-recipe/cml1.bbclass
index cf89c004fd0..bcfb4a194ef 100644
--- a/meta/classes-recipe/cml1.bbclass
+++ b/meta/classes-recipe/cml1.bbclass
@@ -53,7 +53,7 @@ python do_menuconfig() {
     # setup native pkg-config variables (kconfig scripts call pkg-config directly, cannot generically be overriden to pkg-config-native)
     d.setVar("PKG_CONFIG_PATH", "")
     d.setVar("PKG_CONFIG_LIBDIR", "${STAGING_LIBDIR_NATIVE}/pkgconfig:${STAGING_DATADIR_NATIVE}/pkgconfig")
-    d.setVarFlag("PKG_CONFIG_SYSROOT_DIR", "unexport", "1")
+    d.setVarFlag("PKG_CONFIG_SYSROOT_DIR", "unexport", True)
     # ensure that environment variables are overwritten with this tasks 'd' values
     d.appendVar("OE_TERMINAL_EXPORTS", " PKG_CONFIG_PATH PKG_CONFIG_LIBDIR PKG_CONFIG_SYSROOT_DIR")
 
diff --git a/meta/classes-recipe/go.bbclass b/meta/classes-recipe/go.bbclass
index b540471ba2d..b2da547b054 100644
--- a/meta/classes-recipe/go.bbclass
+++ b/meta/classes-recipe/go.bbclass
@@ -26,17 +26,17 @@ export GOHOSTARCH = "${BUILD_GOARCH}"
 export GOHOSTOS = "${BUILD_GOOS}"
 export GOWORK = "off"
 
-GOARM[export] = "0"
+GOARM[export] = False
 GOARM:arm:class-target = "${TARGET_GOARM}"
-GOARM:arm:class-target[export] = "1"
+GOARM:arm:class-target[export] = True
 
-GO386[export] = "0"
+GO386[export] = False
 GO386:x86:class-target = "${TARGET_GO386}"
-GO386:x86:class-target[export] = "1"
+GO386:x86:class-target[export] = True
 
-GOMIPS[export] = "0"
+GOMIPS[export] = False
 GOMIPS:mips:class-target = "${TARGET_GOMIPS}"
-GOMIPS:mips:class-target[export] = "1"
+GOMIPS:mips:class-target[export] = True
 
 DEPENDS_GOLANG:class-target = "virtual/${TUNE_PKGARCH}-go virtual/${TARGET_PREFIX}go-runtime"
 DEPENDS_GOLANG:class-native = "go-native"
diff --git a/meta/classes-recipe/image.bbclass b/meta/classes-recipe/image.bbclass
index 58ba40612e1..3834b61e381 100644
--- a/meta/classes-recipe/image.bbclass
+++ b/meta/classes-recipe/image.bbclass
@@ -266,7 +266,7 @@ fakeroot python do_rootfs () {
     progress_reporter.next_stage()
 
     # generate rootfs
-    d.setVarFlag('REPRODUCIBLE_TIMESTAMP_ROOTFS', 'export', '1')
+    d.setVarFlag('REPRODUCIBLE_TIMESTAMP_ROOTFS', 'export', True)
     create_rootfs(d, progress_reporter=progress_reporter, logcatcher=logcatcher)
 
     progress_reporter.finish()
@@ -279,7 +279,7 @@ addtask rootfs after do_prepare_recipe_sysroot
 fakeroot python do_image () {
     from oe.utils import execute_pre_post_process
 
-    d.setVarFlag('REPRODUCIBLE_TIMESTAMP_ROOTFS', 'export', '1')
+    d.setVarFlag('REPRODUCIBLE_TIMESTAMP_ROOTFS', 'export', True)
     pre_process_cmds = d.getVar("IMAGE_PREPROCESS_COMMAND")
 
     execute_pre_post_process(d, pre_process_cmds)
@@ -524,7 +524,7 @@ python () {
         task = "do_image_%s" % t.replace("-", "_").replace(".", "_")
 
         d.setVar(task, '\n'.join(cmds))
-        d.setVarFlag(task, 'func', '1')
+        d.setVarFlag(task, 'func', True)
         d.setVarFlag(task, 'fakeroot', True)
         d.setVarFlag(task, 'imagetype', t)
 
@@ -602,7 +602,7 @@ def get_rootfs_size(d):
 python set_image_size () {
         rootfs_size = get_rootfs_size(d)
         d.setVar('ROOTFS_SIZE', str(rootfs_size))
-        d.setVarFlag('ROOTFS_SIZE', 'export', '1')
+        d.setVarFlag('ROOTFS_SIZE', 'export', True)
 }
 
 #
diff --git a/meta/classes-recipe/native.bbclass b/meta/classes-recipe/native.bbclass
index f043a05e740..b37ca15b711 100644
--- a/meta/classes-recipe/native.bbclass
+++ b/meta/classes-recipe/native.bbclass
@@ -102,8 +102,8 @@ STAGING_DIR_TARGET = ""
 EXTRA_NATIVE_PKGCONFIG_PATH ?= ""
 PKG_CONFIG_PATH .= "${EXTRA_NATIVE_PKGCONFIG_PATH}"
 PKG_CONFIG_SYSROOT_DIR = ""
-PKG_CONFIG_SYSTEM_LIBRARY_PATH[unexport] = "1"
-PKG_CONFIG_SYSTEM_INCLUDE_PATH[unexport] = "1"
+PKG_CONFIG_SYSTEM_LIBRARY_PATH[unexport] = True
+PKG_CONFIG_SYSTEM_INCLUDE_PATH[unexport] = True
 
 # we dont want libc-*libc to kick in for native recipes
 LIBCOVERRIDE = ""
diff --git a/meta/classes/archiver.bbclass b/meta/classes/archiver.bbclass
index f34d52d3000..cbc03bb9a9c 100644
--- a/meta/classes/archiver.bbclass
+++ b/meta/classes/archiver.bbclass
@@ -583,7 +583,7 @@ python do_dumpdata () {
         bb.data.emit_env(f, d, True)
         # emit the metadata which isn't valid shell
         for e in d.keys():
-            if d.getVarFlag(e, "python", False):
+            if d.getBoolFlag(e, "func", False) and d.getBoolFlag(e, "python", False):
                 f.write("\npython %s () {\n%s}\n" % (e, d.getVar(e, False)))
 }
 
diff --git a/meta/classes/externalsrc.bbclass b/meta/classes/externalsrc.bbclass
index e3c59be6fbb..df86f64af46 100644
--- a/meta/classes/externalsrc.bbclass
+++ b/meta/classes/externalsrc.bbclass
@@ -97,7 +97,7 @@ python () {
         if d.getVar('CONFIGUREOPT_DEPTRACK') == '--disable-dependency-tracking':
             d.setVar('CONFIGUREOPT_DEPTRACK', '')
 
-        tasks = filter(lambda k: d.getVarFlag(k, "task"), d.keys())
+        tasks = filter(lambda k: d.getBoolFlag(k, "task"), d.keys())
 
         for task in tasks:
             if os.path.realpath(d.getVar('S')) == os.path.realpath(d.getVar('B')):
diff --git a/meta/classes/terminal.bbclass b/meta/classes/terminal.bbclass
index 3e5bd7964c3..f3a44abbed3 100644
--- a/meta/classes/terminal.bbclass
+++ b/meta/classes/terminal.bbclass
@@ -24,7 +24,7 @@ def emit_terminal_func(command, envdata, d):
     cmd_func = 'do_terminal'
 
     envdata.setVar(cmd_func, 'exec ' + command)
-    envdata.setVarFlag(cmd_func, 'func', '1')
+    envdata.setVarFlag(cmd_func, 'func', True)
 
     runfmt = d.getVar('BB_RUNFMT') or "run.{func}.{pid}"
     runfile = runfmt.format(func=cmd_func, task=cmd_func, taskfunc=cmd_func, pid=os.getpid())
@@ -51,14 +51,14 @@ def oe_terminal(command, title, d):
 
     for v in os.environ:
         envdata.setVar(v, os.environ[v])
-        envdata.setVarFlag(v, 'export', '1')
+        envdata.setVarFlag(v, 'export', True)
 
     for export in oe.data.typed_value('OE_TERMINAL_EXPORTS', d):
         value = d.getVar(export)
         if value is not None:
             os.environ[export] = str(value)
             envdata.setVar(export, str(value))
-            envdata.setVarFlag(export, 'export', '1')
+            envdata.setVarFlag(export, 'export', True)
         if export == "PSEUDO_DISABLED":
             if "PSEUDO_UNLOAD" in os.environ:
                 del os.environ["PSEUDO_UNLOAD"]
@@ -74,7 +74,7 @@ def oe_terminal(command, title, d):
         if value is not None:
             os.environ[key] = str(value)
             envdata.setVar(key, str(value))
-            envdata.setVarFlag(key, 'export', '1')
+            envdata.setVarFlag(key, 'export', True)
 
     # Use original PATH as a fallback
     path = d.getVar('PATH') + ":" + origbbenv.getVar('PATH')
diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index ee0833bc047..71555125479 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -920,7 +920,7 @@ BAD_RECOMMENDATIONS ?= ""
 # Make sure SHELL isn't exported
 # (can break any number of things if the user's shell isn't POSIX-compliant,
 # including the flock command). The user's shell shouldn't affect our builds.
-SHELL[unexport] = "1"
+SHELL[unexport] = True
 
 # Used by canadian-cross to handle string conversions on TARGET_ARCH where needed
 TRANSLATED_TARGET_ARCH ??= "${@d.getVar('TARGET_ARCH').replace("_", "-")}"
diff --git a/meta/lib/oe/data.py b/meta/lib/oe/data.py
index 00ed0961bbf..575afd4e679 100644
--- a/meta/lib/oe/data.py
+++ b/meta/lib/oe/data.py
@@ -64,7 +64,7 @@ def export2json(d, json_file, expand=True, searchString="",replaceString=""):
             continue
         elif key.startswith("do_"):
             continue
-        elif d.getVarFlag(key, "func"):
+        elif d.getBoolFlag(key, "func"):
             continue
 
         keys2export.append(key)
diff --git a/meta/lib/oeqa/utils/commands.py b/meta/lib/oeqa/utils/commands.py
index 35459358535..9144601d840 100644
--- a/meta/lib/oeqa/utils/commands.py
+++ b/meta/lib/oeqa/utils/commands.py
@@ -291,7 +291,7 @@ def get_bb_vars_flags(variables=None, flags=None, target=None, postconfig=None):
 
         if variables is None:
             for var in d.keys():
-                if var.startswith('__') or d.getVarFlag(var, 'func'):
+                if var.startswith('__') or d.getBoolFlag(var, 'func'):
                     continue
                 val = d.getVar(var)
                 if val is not None:
diff --git a/meta/recipes-bsp/gnu-efi/gnu-efi_4.0.4.bb b/meta/recipes-bsp/gnu-efi/gnu-efi_4.0.4.bb
index 13ee39a2d77..0cd6a73ae0d 100644
--- a/meta/recipes-bsp/gnu-efi/gnu-efi_4.0.4.bb
+++ b/meta/recipes-bsp/gnu-efi/gnu-efi_4.0.4.bb
@@ -51,7 +51,7 @@ EXTRA_OEMAKE = "'V=1' 'ARCH=${@gnu_efi_arch(d)}' \
 
 # gnu-efi's Makefile treats prefix as toolchain prefix, so don't
 # export it.
-prefix[unexport] = "1"
+prefix[unexport] = True
 
 do_install() {
         oe_runmake install INSTALLROOT="${D}"
diff --git a/meta/recipes-multimedia/x264/x264_git.bb b/meta/recipes-multimedia/x264/x264_git.bb
index f0278cae646..fde8ce50299 100644
--- a/meta/recipes-multimedia/x264/x264_git.bb
+++ b/meta/recipes-multimedia/x264/x264_git.bb
@@ -56,6 +56,6 @@ do_install() {
     oe_runmake install DESTDIR=${D}
 }
 
-AS[unexport] = "1"
+AS[unexport] = True
 
 COMPATIBLE_HOST:x86-x32 = "null"
diff --git a/scripts/contrib/bbvars.py b/scripts/contrib/bbvars.py
index a9cdf082ab9..d4fc356bd08 100755
--- a/scripts/contrib/bbvars.py
+++ b/scripts/contrib/bbvars.py
@@ -114,7 +114,7 @@ def main():
         def bbvars_update(data):
             if prog.match(data):
                 bbvars.add(data)
-            if tinfoil.config_data.getVarFlag(data, 'python'):
+            if tinfoil.config_data.getBoolFlag(data, 'func') and tinfoil.config_data.getBoolFlag(data, 'python'):
                 try:
                     parser.parse_python(tinfoil.config_data.getVar(data))
                 except bb.data_smart.ExpansionError:
diff --git a/scripts/lib/devtool/ide_sdk.py b/scripts/lib/devtool/ide_sdk.py
index 8a28f434d90..ff511c8fda2 100644
--- a/scripts/lib/devtool/ide_sdk.py
+++ b/scripts/lib/devtool/ide_sdk.py
@@ -1308,13 +1308,13 @@ class RecipeModified:
         exported_vars = {}
 
         vars = (key for key in d.keys() if not key.startswith(
-            "__") and not d.getVarFlag(key, "func", False))
+            "__") and not d.getBoolFlag(key, "func", False))
         for var in sorted(vars):
-            func = d.getVarFlag(var, "func", False)
-            if d.getVarFlag(var, 'python', False) and func:
+            func = d.getBoolFlag(var, "func", False)
+            if func and d.getBoolFlag(var, 'python', False):
                 continue
-            export = d.getVarFlag(var, "export", False)
-            unexport = d.getVarFlag(var, "unexport", False)
+            export = d.getBoolFlag(var, "export")
+            unexport = d.getBoolFlag(var, "unexport")
             if not export and not unexport and not func:
                 continue
             if unexport:
diff --git a/scripts/lib/devtool/menuconfig.py b/scripts/lib/devtool/menuconfig.py
index 97463797f37..cb169b69737 100644
--- a/scripts/lib/devtool/menuconfig.py
+++ b/scripts/lib/devtool/menuconfig.py
@@ -37,7 +37,7 @@ def menuconfig(args, config, basepath, workspace):
         check_workspace_recipe(workspace, args.component)
         pn = rd.getVar('PN')
 
-        if not rd.getVarFlag('do_menuconfig','task'):
+        if not rd.getBoolFlag('do_menuconfig', 'task'):
             raise DevtoolError("This recipe does not support menuconfig option")
     finally:
         tinfoil.shutdown()
diff --git a/scripts/lib/devtool/standard.py b/scripts/lib/devtool/standard.py
index 9038a1b66ca..0a637840a37 100644
--- a/scripts/lib/devtool/standard.py
+++ b/scripts/lib/devtool/standard.py
@@ -918,7 +918,7 @@ def modify(args, config, basepath, workspace):
                         '        mv ${S}/.config ${S}/.config.old\n'
                         '    fi\n'
                         '}\n')
-            if rd.getVarFlag('do_menuconfig', 'task'):
+            if rd.getBoolFlag('do_menuconfig', 'task'):
                 f.write('\ndo_configure:append() {\n'
                 '    if [ ${@d.getBool("KCONFIG_CONFIG_ENABLE_MENUCONFIG")} = True ]; then\n'
                 '        cp ${KCONFIG_CONFIG_ROOTDIR}/.config ${S}/.config.baseline\n'
diff --git a/scripts/lib/recipetool/append.py b/scripts/lib/recipetool/append.py
index 076a449e426..0e30dd23d98 100644
--- a/scripts/lib/recipetool/append.py
+++ b/scripts/lib/recipetool/append.py
@@ -185,7 +185,7 @@ def get_func_deps(func, d):
     deps |= set((d.getVarFlag(func, "vardeps") or "").split())
     funcdeps = []
     for dep in deps:
-        if d.getVarFlag(dep, 'func'):
+        if d.getBoolFlag(dep, 'func'):
             funcdeps.append(dep)
     return funcdeps
 
diff --git a/scripts/verify-bashisms b/scripts/verify-bashisms
index fc3677c6ed0..9530d104268 100755
--- a/scripts/verify-bashisms
+++ b/scripts/verify-bashisms
@@ -140,7 +140,7 @@ if __name__=='__main__':
                 pns.add(realfn)
                 data = tinfoil.parse_recipe_file(realfn)
                 for key in data.keys():
-                    if data.getVarFlag(key, "func") and not data.getVarFlag(key, "python"):
+                    if data.getBoolFlag(key, "func") and not data.getBoolFlag(key, "python"):
                         script = data.getVar(key, False)
                         if script:
                             filename = data.getVarFlag(key, "filename")
