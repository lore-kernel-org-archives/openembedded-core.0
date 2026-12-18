Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13994.1797610766289300848
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 08:19:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=SKKGZXBQ;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc28257948so16078665e9.3
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 08:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797610765; x=1798215565; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2q+bSxDLtcD3XpFMJqFzeT8nWLHm/cOmLj87fx2A0SA=;
        b=SKKGZXBQzUM7SCtQbGomi2tdRkXuEPvg49ZYBaB4NEmMm/DevamD/D1mw04KGy+oG5
         SsLWGesqlDkMldhUn8FHtPHQkBSxJPBbAbmpOZ+xNkpauUvnWCZXaEGaLclv9g63wG/N
         vljfgB/zMPYrsb2z6GEY6Clyx7qiQXmeHkF9A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610765; x=1798215565;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2q+bSxDLtcD3XpFMJqFzeT8nWLHm/cOmLj87fx2A0SA=;
        b=VgQ28J7bE2tY9bu+Kmtm3dGE3ehr1skQilDjsP1pl+gO85MWd86XlpkznltaN6in6e
         vdk4srlYNZiGpJr0Cvku21G4+eLAAcxuDtqAK+43dNWhZPU4pifGjF8oigR/j8hkOofI
         8j5QAg/WtSrmtOH4Hi+1CT78uosqr5BTRHDqy88cRw/b6ylP8pfQa5KJJOl0g/cU4lyb
         MjAMhmrNMllSo8Abmgr5e9vMtOFc/lz26NvyE8UWGS/ik4kEGKk8UQjHRruiXVam2d8d
         2RNrmCogDUFNFI5MsJvOxNFNJMhK77WDMtgVL4usHkKUQu72paq46BQQPpu9VANYGdAA
         WCXw==
X-Gm-Message-State: AB4q+uGL/No51qD8g7X5UeJi+iJs9JRR7PvRyAiAhrRhyDrEbss3QpMl
	E/hvbUCkQeR0TLW2p6D0wtF/137VORJPldoVSKLqGVwbVgxbXk9B0qCRpUGLmJBLQ9SQQhSGVsi
	XxNR3kLU=
X-Gm-Gg: AZFdTZf5r5kIMgzmijpDx40/uHIPKEiSxevJ+eLRut0GoKVGAjx3gXKUcmebEC2davz
	jOzqjKR0xqQOwCQ8Dv28OP6CGg+8oxFKhw0GFJPJN7l7kmvqY0yvIJeOgZyFYDCYbNMKUhv2HF8
	HsB68t28OfD3d9PscGkKAUDNkmUj/hzDafi4XH8TnGqIbTI8xK7rWsdBuGdK7NwJrGLpXnoajK3
	RnSiglix/gLT9Y9lb+V1/rm25yuhTvJvEEGL6TrOWKA1dL8bnoAYlx1uRtNeChrKKZxfb+6oH/4
	pi1efv0n47tr/BFkcjgcs5EV1Lcovaw8R3F1zNVKU1yL6/D+dtIRvFD/3JqnuGB9uqAOWlx91hq
	nO3Osk8x835G0mEhhuokYQudq6s1kCFP3H8boCIuONh4jrotjeXX+dAGdyNlRrP9RmV+G5sZfUf
	W3p79cfX9KQr5ODausJ1jws7ZZ+HlJPa8BoZbFHspqejgXSQzaNR9BZThQiS/TweKzEZ0vnxkkz
	VcfriCv8LPE4dhDgIivTrUuRUGk2wMIiIcpidkOM90+v1IYr8PWcIRKB9Ve33epygGtJFp0Smr8
	Di41TYFeciwUMqJnQqIxHp5gFzqk9WudkIEaNAwSukw/52e+nzVZpSIiD1UX6u7Y94hqBFNkQNq
	vNw==
X-Received: by 2002:a05:600c:a086:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bda5ee1f80mr50282905e9.2.1797610764349;
        Fri, 18 Dec 2026 08:19:24 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:860a:5c40:8c36:cb4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm10061756f8f.57.2026.12.18.08.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:19:23 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Cc: Your Name <you@example.com>
Subject: [PATCH] classes/lib: Use named fields to access BB_TASKDEPDATA instead of indexes
Date: Fri, 18 Dec 2026 16:19:22 +0000
Message-ID: <20261218161922.3168764-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 16:19:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253321
Content-Type: text/plain; charset="utf-8"

From: Your Name <you@example.com>

We updted BB_TASKDEPDATA to have named fields a while ago. Switch to using
them for all accesses as BitBike will drop support for the indexes soon.

This makes the code much more readable.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/insane.bbclass           |  2 +-
 meta/classes-global/package.bbclass          |  6 +-
 meta/classes-global/package_pkgdata.bbclass  | 36 ++++++------
 meta/classes-global/staging.bbclass          | 58 ++++++++++----------
 meta/classes-recipe/cross.bbclass            |  4 +-
 meta/classes-recipe/license_image.bbclass    |  4 +-
 meta/classes-recipe/native.bbclass           |  4 +-
 meta/classes-recipe/populate_sdk_ext.bbclass |  6 +-
 meta/lib/oe/copy_buildsystem.py              |  2 +-
 meta/lib/oe/package_manager/__init__.py      | 12 ++--
 10 files changed, 67 insertions(+), 67 deletions(-)

diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/insane.bbclass
index e4227280346..dfde40bab9b 100644
--- a/meta/classes-global/insane.bbclass
+++ b/meta/classes-global/insane.bbclass
@@ -1286,7 +1286,7 @@ python do_package_qa () {
     taskdepdata = d.getVar("BB_TASKDEPDATA", False)
     taskdeps = set()
     for dep in taskdepdata:
-        taskdeps.add(taskdepdata[dep][0])
+        taskdeps.add(taskdepdata[dep].pn)
 
     for package in packages:
         skip = set((d.getVar('INSANE_SKIP') or "").split() +
diff --git a/meta/classes-global/package.bbclass b/meta/classes-global/package.bbclass
index 4f5b28c2f34..2b92d86c6a0 100644
--- a/meta/classes-global/package.bbclass
+++ b/meta/classes-global/package.bbclass
@@ -255,8 +255,8 @@ python package_get_auto_pr() {
         if d.getVar("BB_RUNTASK") != "do_package":
             taskdepdata = d.getVar("BB_TASKDEPDATA", False)
             for dep in taskdepdata:
-                if taskdepdata[dep][1] == "do_package" and taskdepdata[dep][0] == pn:
-                    return taskdepdata[dep][6]
+                if taskdepdata[dep].taskname == "do_package" and taskdepdata[dep].pn == pn:
+                    return taskdepdata[dep].unihash
         return None
 
     # Support per recipe PRSERV_HOST
@@ -283,7 +283,7 @@ python package_get_auto_pr() {
         bb.warn('Task %s requested do_package unihash, but it was not available.' % d.getVar('BB_RUNTASK'))
         #taskdepdata = d.getVar("BB_TASKDEPDATA", False)
         #for dep in taskdepdata:
-        #    bb.warn('%s:%s = %s' % (taskdepdata[dep][0], taskdepdata[dep][1], taskdepdata[dep][6]))
+        #    bb.warn('%s:%s = %s' % (taskdepdata[dep].pn, taskdepdata[dep].taskname, taskdepdata[dep].unihash))
         return
 
     if d.getVar('PRSERV_LOCKDOWN'):
diff --git a/meta/classes-global/package_pkgdata.bbclass b/meta/classes-global/package_pkgdata.bbclass
index d2eb8249370..daccfe50ef0 100644
--- a/meta/classes-global/package_pkgdata.bbclass
+++ b/meta/classes-global/package_pkgdata.bbclass
@@ -56,7 +56,7 @@ python package_prepare_pkgdata() {
     configuredeps = []
     for dep in taskdepdata:
         data = taskdepdata[dep]
-        if data[1] == mytaskname and data[0] == pn:
+        if data.taskname == mytaskname and data.pn == pn:
             start = dep
             break
     if start is None:
@@ -80,32 +80,32 @@ python package_prepare_pkgdata() {
     # If start is an sstate task (like do_package) we need to add in its direct dependencies
     # else the code below won't recurse into them.
     for dep in set(start):
-        for dep2 in setscenedeps[dep][3]:
+        for dep2 in setscenedeps[dep].deps:
             start.add(dep2)
         start.remove(dep)
 
     # Create collapsed do_populate_sysroot -> do_populate_sysroot tree
     for dep in taskdepdata:
         data = setscenedeps[dep]
-        if data[1] not in sstatetasks:
+        if data.taskname not in sstatetasks:
             for dep2 in setscenedeps:
                 data2 = setscenedeps[dep2]
-                if dep in data2[3]:
-                    data2[3].update(setscenedeps[dep][3])
-                    data2[3].remove(dep)
+                if dep in data2.deps:
+                    data2.deps.update(setscenedeps[dep].deps)
+                    data2.deps.remove(dep)
             if dep in start:
-                start.update(setscenedeps[dep][3])
+                start.update(setscenedeps[dep].deps)
                 start.remove(dep)
             del setscenedeps[dep]
 
     # Remove circular references
     for dep in setscenedeps:
-        if dep in setscenedeps[dep][3]:
-            setscenedeps[dep][3].remove(dep)
+        if dep in setscenedeps[dep].deps:
+            setscenedeps[dep].deps.remove(dep)
 
     # Direct dependencies should be present and can be depended upon
     for dep in set(start):
-        if setscenedeps[dep][1] == "do_packagedata":
+        if setscenedeps[dep].taskname == "do_packagedata":
             if dep not in configuredeps:
                 configuredeps.append(dep)
 
@@ -118,23 +118,23 @@ python package_prepare_pkgdata() {
         new = []
         for dep in next:
             data = setscenedeps[dep]
-            for datadep in data[3]:
+            for datadep in data.deps:
                 if datadep in done:
                     continue
                 taskdeps = {}
-                taskdeps[dep] = setscenedeps[dep][:2]
-                taskdeps[datadep] = setscenedeps[datadep][:2]
+                taskdeps[dep] = (setscenedeps[dep].pn, setscenedeps[dep].taskname)
+                taskdeps[datadep] = (setscenedeps[datadep].pn, setscenedeps[datadep].taskname)
                 retval = setscene_depvalid(datadep, taskdeps, [], d, msgbuf)
                 done.append(datadep)
                 new.append(datadep)
                 if retval:
                     msgbuf.append("Skipping setscene dependency %s" % datadep)
                     continue
-                if datadep not in configuredeps and setscenedeps[datadep][1] == "do_packagedata":
+                if datadep not in configuredeps and setscenedeps[datadep].taskname == "do_packagedata":
                     configuredeps.append(datadep)
-                    msgbuf.append("Adding dependency on %s" % setscenedeps[datadep][0])
+                    msgbuf.append("Adding dependency on %s" % setscenedeps[datadep].pn)
                 else:
-                    msgbuf.append("Following dependency on %s" % setscenedeps[datadep][0])
+                    msgbuf.append("Following dependency on %s" % setscenedeps[datadep].pn)
         next = new
 
     # This logging is too verbose for day to day use sadly
@@ -148,10 +148,10 @@ python package_prepare_pkgdata() {
     msg_adding = []
 
     for dep in configuredeps:
-        c = setscenedeps[dep][0]
+        c = setscenedeps[dep].pn
         msg_adding.append(c)
 
-        manifest, d2 = oe.sstatesig.find_sstate_manifest(c, setscenedeps[dep][2], "packagedata", d, multilibs)
+        manifest, d2 = oe.sstatesig.find_sstate_manifest(c, setscenedeps[dep].fn, "packagedata", d, multilibs)
         destsysroot = pkgdatadir
 
         if manifest:
diff --git a/meta/classes-global/staging.bbclass b/meta/classes-global/staging.bbclass
index 7b7abce8448..00998ac14c3 100644
--- a/meta/classes-global/staging.bbclass
+++ b/meta/classes-global/staging.bbclass
@@ -296,10 +296,10 @@ python extend_recipe_sysroot() {
     owntaskdeps = []
     for dep in taskdepdata:
         data = taskdepdata[dep]
-        if data[1] == mytaskname and data[0] == pn:
+        if data.taskname == mytaskname and data.pn == pn:
             start = dep
-        elif data[0] == pn:
-            owntaskdeps.append(data[1])
+        elif data.pn == pn:
+            owntaskdeps.append(data.taskname)
     if start is None:
         bb.fatal("Couldn't find ourself in BB_TASKDEPDATA?")
 
@@ -322,8 +322,8 @@ python extend_recipe_sysroot() {
     def print_dep_tree(deptree):
         data = ""
         for dep in deptree:
-            deps = "    " + "\n    ".join(deptree[dep][3]) + "\n"
-            data = data + "%s:\n  %s\n  %s\n%s  %s\n  %s\n" % (deptree[dep][0], deptree[dep][1], deptree[dep][2], deps, deptree[dep][4], deptree[dep][5])
+            deps = "    " + "\n    ".join(deptree[dep].deps) + "\n"
+            data = data + "%s:\n  %s\n  %s\n%s  %s\n  %s\n" % (deptree[dep].pn, deptree[dep].taskname, deptree[dep].fn, deps, deptree[dep].provides, deptree[dep].taskhash)
         return data
 
     #bb.note("Full dep tree is:\n%s" % print_dep_tree(taskdepdata))
@@ -333,7 +333,7 @@ python extend_recipe_sysroot() {
     # If start is an sstate task (like do_package) we need to add in its direct dependencies
     # else the code below won't recurse into them.
     for dep in set(start):
-        for dep2 in setscenedeps[dep][3]:
+        for dep2 in setscenedeps[dep].deps:
             start.add(dep2)
         start.remove(dep)
 
@@ -342,28 +342,28 @@ python extend_recipe_sysroot() {
     # Create collapsed do_populate_sysroot -> do_populate_sysroot tree
     for dep in taskdepdata:
         data = setscenedeps[dep]
-        if data[1] not in sstatetasks:
+        if data.taskname not in sstatetasks:
             for dep2 in setscenedeps:
                 data2 = setscenedeps[dep2]
-                if dep in data2[3]:
-                    data2[3].update(setscenedeps[dep][3])
-                    data2[3].remove(dep)
+                if dep in data2.deps:
+                    data2.deps.update(setscenedeps[dep].deps)
+                    data2.deps.remove(dep)
             if dep in start:
-                start.update(setscenedeps[dep][3])
+                start.update(setscenedeps[dep].deps)
                 start.remove(dep)
             del setscenedeps[dep]
 
     # Remove circular references
     for dep in setscenedeps:
-        if dep in setscenedeps[dep][3]:
-            setscenedeps[dep][3].remove(dep)
+        if dep in setscenedeps[dep].deps:
+            setscenedeps[dep].deps.remove(dep)
 
     #bb.note("Computed dep tree is:\n%s" % print_dep_tree(setscenedeps))
     #bb.note(" start is %s" % str(start))
 
     # Direct dependencies should be present and can be depended upon
     for dep in sorted(set(start)):
-        if setscenedeps[dep][1] == "do_populate_sysroot":
+        if setscenedeps[dep].taskname == "do_populate_sysroot":
             if dep not in configuredeps:
                 configuredeps.append(dep)
     bb.note("Direct dependencies are %s" % str(configuredeps))
@@ -378,23 +378,23 @@ python extend_recipe_sysroot() {
         new = []
         for dep in next:
             data = setscenedeps[dep]
-            for datadep in data[3]:
+            for datadep in data.deps:
                 if datadep in done:
                     continue
                 taskdeps = {}
-                taskdeps[dep] = setscenedeps[dep][:2]
-                taskdeps[datadep] = setscenedeps[datadep][:2]
+                taskdeps[dep] = (setscenedeps[dep].pn, setscenedeps[dep].taskname)
+                taskdeps[datadep] = (setscenedeps[datadep].pn, setscenedeps[datadep].taskname)
                 retval = setscene_depvalid(datadep, taskdeps, [], d, msgbuf)
                 if retval:
                     msgbuf.append("Skipping setscene dependency %s for installation into the sysroot" % datadep)
                     continue
                 done.append(datadep)
                 new.append(datadep)
-                if datadep not in configuredeps and setscenedeps[datadep][1] == "do_populate_sysroot":
+                if datadep not in configuredeps and setscenedeps[datadep].taskname == "do_populate_sysroot":
                     configuredeps.append(datadep)
-                    msgbuf.append("Adding dependency on %s" % setscenedeps[datadep][0])
+                    msgbuf.append("Adding dependency on %s" % setscenedeps[datadep].pn)
                 else:
-                    msgbuf.append("Following dependency on %s" % setscenedeps[datadep][0])
+                    msgbuf.append("Following dependency on %s" % setscenedeps[datadep].pn)
         next = new
 
     # This logging is too verbose for day to day use sadly
@@ -451,7 +451,7 @@ python extend_recipe_sysroot() {
 
     installed = []
     for dep in configuredeps:
-        c = setscenedeps[dep][0]
+        c = setscenedeps[dep].pn
         if mytaskname in ["do_sdk_depends", "do_populate_sdk_ext"] and c.endswith(("-initial", "-initial-native")):
             bb.note("Skipping initial setscene dependency %s for installation into the sysroot" % c)
             continue
@@ -499,10 +499,10 @@ python extend_recipe_sysroot() {
 
     # Handle all removals first since files may move between recipes
     for dep in configuredeps:
-        c = setscenedeps[dep][0]
+        c = setscenedeps[dep].pn
         if c not in installed:
             continue
-        taskhash = setscenedeps[dep][5]
+        taskhash = setscenedeps[dep].taskhash
         taskmanifest = depdir + "/" + c + "." + taskhash
 
         if os.path.exists(depdir + "/" + c):
@@ -521,10 +521,10 @@ python extend_recipe_sysroot() {
     binfiles = {}
     # Now handle installs
     for dep in sorted(configuredeps):
-        c = setscenedeps[dep][0]
+        c = setscenedeps[dep].pn
         if c not in installed:
             continue
-        taskhash = setscenedeps[dep][5]
+        taskhash = setscenedeps[dep].taskhash
         taskmanifest = depdir + "/" + c + "." + taskhash
 
         if os.path.exists(depdir + "/" + c):
@@ -537,7 +537,7 @@ python extend_recipe_sysroot() {
 
         os.symlink(c + "." + taskhash, depdir + "/" + c)
 
-        manifest, d2 = oe.sstatesig.find_sstate_manifest(c, setscenedeps[dep][2], "populate_sysroot", d, multilibs)
+        manifest, d2 = oe.sstatesig.find_sstate_manifest(c, setscenedeps[dep].fn, "populate_sysroot", d, multilibs)
         if d2 is not d:
             # If we don't do this, the recipe sysroot will be placed in the wrong WORKDIR for multilibs
             # We need a consistent WORKDIR for the image
@@ -632,7 +632,7 @@ python extend_recipe_sysroot() {
         bb.note("Running postinst {}, output:\n{}".format(p, subprocess.check_output([p], stderr=subprocess.STDOUT)))
 
     for dep in manifests:
-        c = setscenedeps[dep][0]
+        c = setscenedeps[dep].pn
         os.symlink(manifests[dep], depdir + "/" + c + ".complete")
 
     with open(taskindex, "w") as f:
@@ -694,8 +694,8 @@ python target_add_sysroot_deps () {
     taskdepdata = d.getVar("BB_TASKDEPDATA", False)
     deps = {}
     for dep in taskdepdata.values():
-        if dep[1] == "do_populate_sysroot" and not dep[0].endswith(("-native", "-initial")) and "-cross-" not in dep[0] and dep[0] != pn:
-            deps[dep[0]] = dep[6]
+        if dep.taskname == "do_populate_sysroot" and not dep.pn.endswith(("-native", "-initial")) and "-cross-" not in dep.pn and dep.pn != pn:
+            deps[dep.pn] = dep.unihash
 
     d.setVar("HASHEQUIV_EXTRA_SIGDATA", "\n".join("%s: %s" % (k, deps[k]) for k in sorted(deps.keys())))
 }
diff --git a/meta/classes-recipe/cross.bbclass b/meta/classes-recipe/cross.bbclass
index 1cd6053fafd..7eff0c75e13 100644
--- a/meta/classes-recipe/cross.bbclass
+++ b/meta/classes-recipe/cross.bbclass
@@ -131,8 +131,8 @@ python cross_add_do_populate_sysroot_deps () {
     taskdepdata = d.getVar("BB_TASKDEPDATA", False)
     pn = d.getVar("PN")
     deps = {
-        dep[0]:dep[6] for dep in taskdepdata.values() if
-            dep[1] == current_task and dep[0] != pn
+        dep.pn:dep.unihash for dep in taskdepdata.values() if
+            dep.taskname == current_task and dep.pn != pn
     }
 
     d.setVar("HASHEQUIV_EXTRA_SIGDATA", "\n".join("%s: %s" % (k, deps[k]) for k in sorted(deps.keys())))
diff --git a/meta/classes-recipe/license_image.bbclass b/meta/classes-recipe/license_image.bbclass
index f34c397a860..d96ae589a68 100644
--- a/meta/classes-recipe/license_image.bbclass
+++ b/meta/classes-recipe/license_image.bbclass
@@ -320,9 +320,9 @@ def get_deployed_dependencies(d):
     # Get all the dependencies for the current task (rootfs).
     taskdata = d.getVar("BB_TASKDEPDATA", False)
     pn = d.getVar("PN")
-    depends = list(set([dep[0] for dep
+    depends = list(set([dep.pn for dep
                     in list(taskdata.values())
-                    if not dep[0].endswith("-native") and not dep[0] == pn]))
+                    if not dep.pn.endswith("-native") and not dep.pn == pn]))
 
     # To verify what was deployed it checks the rootfs dependencies against
     # the SSTATE_MANIFESTS for "deploy" task.
diff --git a/meta/classes-recipe/native.bbclass b/meta/classes-recipe/native.bbclass
index 4e7f9fc74ec..f8399582d78 100644
--- a/meta/classes-recipe/native.bbclass
+++ b/meta/classes-recipe/native.bbclass
@@ -204,8 +204,8 @@ python native_add_do_populate_sysroot_deps () {
     taskdepdata = d.getVar("BB_TASKDEPDATA", False)
     pn = d.getVar("PN")
     deps = {
-        dep[0]:dep[6] for dep in taskdepdata.values() if
-            dep[1] == current_task and dep[0] != pn
+        dep.pn:dep.unihash for dep in taskdepdata.values() if
+            dep.taskname == current_task and dep.pn != pn
     }
 
     d.setVar("HASHEQUIV_EXTRA_SIGDATA", "\n".join("%s: %s" % (k, deps[k]) for k in sorted(deps.keys())))
diff --git a/meta/classes-recipe/populate_sdk_ext.bbclass b/meta/classes-recipe/populate_sdk_ext.bbclass
index 37facde7706..1b7864096f8 100644
--- a/meta/classes-recipe/populate_sdk_ext.bbclass
+++ b/meta/classes-recipe/populate_sdk_ext.bbclass
@@ -55,9 +55,9 @@ def get_sdk_install_targets(d, images_only=False):
         tasklist = bb.build.tasksbetween('do_image_complete', 'do_build', d)
         tasklist.remove('do_build')
         for v in depd.values():
-            if v[1] in tasklist:
-                if v[0] not in sdk_install_targets:
-                    sdk_install_targets += ' {}'.format(v[0])
+            if v.taskname in tasklist:
+                if v.pn not in sdk_install_targets:
+                    sdk_install_targets += ' {}'.format(v.pn)
 
     if not images_only:
         if bb.utils.to_boolean(d.getVar('SDK_INCLUDE_PKGDATA'), False):
diff --git a/meta/lib/oe/copy_buildsystem.py b/meta/lib/oe/copy_buildsystem.py
index 5a0f5f058ba..d320d59439f 100644
--- a/meta/lib/oe/copy_buildsystem.py
+++ b/meta/lib/oe/copy_buildsystem.py
@@ -176,7 +176,7 @@ class BuildSystem(object):
 def generate_locked_sigs(sigfile, d):
     bb.utils.mkdirhier(os.path.dirname(sigfile))
     depd = d.getVar('BB_TASKDEPDATA', False)
-    tasks = ['%s:%s' % (v[2], v[1]) for v in depd.values()]
+    tasks = ['%s:%s' % (v.fn, v.taskname) for v in depd.values()]
     bb.parse.siggen.dump_lockedsigs(sigfile, tasks)
 
 def prune_lockedsigs(excluded_tasks, excluded_targets, lockedsigs, onlynative, pruned_output):
diff --git a/meta/lib/oe/package_manager/__init__.py b/meta/lib/oe/package_manager/__init__.py
index 605ca6fead7..02fda6aeb52 100644
--- a/meta/lib/oe/package_manager/__init__.py
+++ b/meta/lib/oe/package_manager/__init__.py
@@ -505,7 +505,7 @@ def create_packages_dir(d, subrepo_dir, deploydir, taskname, filterbydependencie
     start = None
     for dep in taskdepdata:
         data = taskdepdata[dep]
-        if data[1] == mytaskname and data[0] == pn:
+        if data.taskname == mytaskname and data.pn == pn:
             start = dep
             break
     if start is None:
@@ -521,8 +521,8 @@ def create_packages_dir(d, subrepo_dir, deploydir, taskname, filterbydependencie
     while start:
         next = []
         for dep2 in start:
-            for dep in taskdepdata[dep2][3]:
-                if include_self or taskdepdata[dep][0] != pn:
+            for dep in taskdepdata[dep2].deps:
+                if include_self or taskdepdata[dep].pn != pn:
                     if "do_" + taskname in dep:
                         pkgdeps.add(dep)
                 elif dep not in seen:
@@ -531,10 +531,10 @@ def create_packages_dir(d, subrepo_dir, deploydir, taskname, filterbydependencie
         start = next
 
     for dep in pkgdeps:
-        c = taskdepdata[dep][0]
-        manifest, d2 = oe.sstatesig.find_sstate_manifest(c, taskdepdata[dep][2], taskname, d, multilibs)
+        c = taskdepdata[dep].pn
+        manifest, d2 = oe.sstatesig.find_sstate_manifest(c, taskdepdata[dep].fn, taskname, d, multilibs)
         if not manifest:
-            bb.fatal("No manifest generated from: %s in %s" % (c, taskdepdata[dep][2]))
+            bb.fatal("No manifest generated from: %s in %s" % (c, taskdepdata[dep].fn))
         if not os.path.exists(manifest):
             continue
         with open(manifest, "r") as f:
