Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7996.1798115413771778589
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 04:30:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=t7bLGRYo;
 spf=pass (domain: konsulko.com, ip: 209.85.221.54, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso1959143f8f.0
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 04:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798115412; x=1798720212; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yO3JqqbAD/42cIlN9eSP06Ygaqnxj8Gqwo6046OwVF4=;
        b=t7bLGRYoz514XxnFo/To4BknNgCAEnIuNoMoqQUQHTlqHW7S37IDrYR8+pom/QXUkk
         3rwRJVhbDVDCvIVFfauInu9pdE9QCzzWzGx7RhIma3cQLL6J71mMIKWH9tpKmKUd2TSj
         sCqeQgdSBPp9VU0xWmPlM1jeZZaZioZx/BMy8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115412; x=1798720212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yO3JqqbAD/42cIlN9eSP06Ygaqnxj8Gqwo6046OwVF4=;
        b=yBnNn6PQ4GyUso8+3eu/V/aMlcWGsXbZoxdgesBJoH3msQfkgVcA+FcBN3KI5rLNMy
         n5bEUU8P5qFBlFZRMp6FzN3vuY9JLxe7mxwoniwzpsX08g/OGqAHumoXHyND6WAQ7G7m
         vUQZKQNT7QGNhZ5Dhn35qrU3HjeslsIeAzg6OZ7c3YX86HZEqz+k0U+QQVc5oLPc3P1N
         qqA8fZWEEJgx2LHgpV0oIsG0juIUaZx3IUOFae9Q72OTsd7TApWQcnwHntDjdPb/dp88
         m+7JLKe+2JUNaVePJTTrCVtDgr6pBPiW8VyqM2D2BCOUKET/w0Lgu6XXX/YSm8znzy87
         P8sw==
X-Gm-Message-State: AB4q+uGpmuUaRD+E7ipwtbpBKk9rJ1dIVb+Ttaa6qmrG8rfbc/ppZdea
	InpbBMCyHR5NnIH9HJbTiqpBgrkf4TZkoxOHQtW3I2eFOaYfpBalekcKA5FUM2ecL4672oU+kkj
	/7JHzh6w=
X-Gm-Gg: AZFdTZenFqCpgE1z/UqSHU7zQzLd9kMoQ1NOkmtNwB3C5kVi3kpB0T8NgysQocznVaG
	Gp4OJaabv0R+YNpUUb7DHitL9srDwEvxXjm1I9+6tVrlLu7hMJewenJJv/8WSz0u8YBwxUqLXZH
	HWeKg+olIZmSts2M51EACEPEGgnu8ndxT/SnTu1TU5kB1I3NRDBgcVBXLqeVlaiQqdbACZmr0Qs
	Q5B/7V/75PnqO/HKxr1T8YT9nTZ5ayp7//9D92u4V3eQK3ptQSFzfumWcpazaw+xhekQTtoMnRA
	0221cGP3eGeueMB64xHY4l3p+Xa/zc48VU7tFTJrjJ1aZ3OpntWdL4bXmVKMvz6LuBldo4JekdC
	dEOTgLhJPV8MtfovPEaxQ4j8lJFqAlFx9EgHrWHV08othJpAj6G8vIjIQ+1XmVMhuQYPzEnOYas
	7TE1LWnuHQUppmn8Lzu7EnwDfzPkHBhQgExFpYu1J/fqFY54bHi2lbw495hkzJ6cES9o4TWntV4
	1nMkqYhzqkrZmdIWoi3HwSVyO3fdMtZzCKt6uE+Gvxb3HIw8CVKXYRA0PEUdqiAU/HInkRE/ee5
	K8rrOlrlV1jmfRAflV7X0Ufg8++INXbsEi1betfVzDetsiN/BuFZConU/3IWma6qpnRCMsm7GJd
	K1y8vngtqJATjB84LvjiYuQ==
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr16535240f8f.34.1798115412068;
        Thu, 24 Dec 2026 04:30:12 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan ([2001:818:c3da:6c00:a4e3:eb54:80ab:d9ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm11704341f8f.22.2026.12.24.04.30.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:30:11 -0800 (PST)
From: Filipe Pires <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Filipe Pires <filipe.pires@konsulko.com>
Subject: [PATCH] devtool: upgrade: drop redundant PV, warn on file name mismatch
Date: Thu, 24 Dec 2026 12:30:10 +0000
Message-ID: <20261224123010.1372424-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 12:30:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253646
Content-Type: text/plain; charset="utf-8"

When a recipe sets PV explicitly, devtool upgrade always rewrote it to
the new version. If the recipe file was also renamed, the PV line then
just repeats the version from the file name. If the file was not
renamed because its name does not end in the old PV, the recipe ends up
with a file name that no longer matches its version, without any
notice.

Drop PV when the file was renamed and PV is only a plain assignment of
the old version in the recipe file itself. Otherwise update PV as
before, and warn when the file name version does not match the new PV.
Add selftests for both cases.

[YOCTO #15800]

Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 .../devtool/devtool-upgrade-test6_1.5.3.bb    | 17 +++++++++++
 .../devtool-upgrade-test6_1.5.3.bb.upgraded   | 15 ++++++++++
 .../devtool/devtool-upgrade-test7_1.5.bb      | 17 +++++++++++
 .../devtool-upgrade-test7_1.5.bb.upgraded     | 17 +++++++++++
 meta/lib/oeqa/selftest/cases/devtool.py       | 28 +++++++++++++++++++
 scripts/lib/devtool/upgrade.py                | 21 +++++++++++++-
 6 files changed, 114 insertions(+), 1 deletion(-)
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-upgrade-test6_1.5.3.bb
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-upgrade-test6_1.5.3.bb.upgraded
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-upgrade-test7_1.5.bb
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-upgrade-test7_1.5.bb.upgraded

diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test6_1.5.3.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test6_1.5.3.bb
new file mode 100644
index 00000000..927e05c5
--- /dev/null
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test6_1.5.3.bb
@@ -0,0 +1,17 @@
+SUMMARY = "Pipe viewer test recipe for devtool upgrade test"
+LICENSE = "Artistic-2.0"
+LIC_FILES_CHKSUM = "file://doc/COPYING;md5=9c50db2589ee3ef10a9b7b2e50ce1d02"
+
+PV = "1.5.3"
+
+SRC_URI = "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
+UPSTREAM_CHECK_URI = "http://www.ivarch.com/programs/pv.shtml"
+RECIPE_NO_UPDATE_REASON = "This recipe is used to test devtool upgrade feature"
+
+SRC_URI[sha256sum] = "681bcca9784bf3cb2207e68236d1f68e2aa7b80f999b5750dc77dcd756e81fbc"
+
+S = "${UNPACKDIR}/pv-${PV}"
+
+EXCLUDE_FROM_WORLD = True
+
+inherit autotools
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test6_1.5.3.bb.upgraded b/meta-selftest/recipes-test/devtool/devtool-upgrade-test6_1.5.3.bb.upgraded
new file mode 100644
index 00000000..a1dde663
--- /dev/null
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test6_1.5.3.bb.upgraded
@@ -0,0 +1,15 @@
+SUMMARY = "Pipe viewer test recipe for devtool upgrade test"
+LICENSE = "Artistic-2.0"
+LIC_FILES_CHKSUM = "file://doc/COPYING;md5=9c50db2589ee3ef10a9b7b2e50ce1d02"
+
+SRC_URI = "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
+UPSTREAM_CHECK_URI = "http://www.ivarch.com/programs/pv.shtml"
+RECIPE_NO_UPDATE_REASON = "This recipe is used to test devtool upgrade feature"
+
+SRC_URI[sha256sum] = "9dd45391806b0ed215abee4c5ac1597d018c386fe9c1f5afd2f6bc3b07fd82c3"
+
+S = "${UNPACKDIR}/pv-${PV}"
+
+EXCLUDE_FROM_WORLD = True
+
+inherit autotools
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test7_1.5.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test7_1.5.bb
new file mode 100644
index 00000000..927e05c5
--- /dev/null
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test7_1.5.bb
@@ -0,0 +1,17 @@
+SUMMARY = "Pipe viewer test recipe for devtool upgrade test"
+LICENSE = "Artistic-2.0"
+LIC_FILES_CHKSUM = "file://doc/COPYING;md5=9c50db2589ee3ef10a9b7b2e50ce1d02"
+
+PV = "1.5.3"
+
+SRC_URI = "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
+UPSTREAM_CHECK_URI = "http://www.ivarch.com/programs/pv.shtml"
+RECIPE_NO_UPDATE_REASON = "This recipe is used to test devtool upgrade feature"
+
+SRC_URI[sha256sum] = "681bcca9784bf3cb2207e68236d1f68e2aa7b80f999b5750dc77dcd756e81fbc"
+
+S = "${UNPACKDIR}/pv-${PV}"
+
+EXCLUDE_FROM_WORLD = True
+
+inherit autotools
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test7_1.5.bb.upgraded b/meta-selftest/recipes-test/devtool/devtool-upgrade-test7_1.5.bb.upgraded
new file mode 100644
index 00000000..084dc42a
--- /dev/null
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test7_1.5.bb.upgraded
@@ -0,0 +1,17 @@
+SUMMARY = "Pipe viewer test recipe for devtool upgrade test"
+LICENSE = "Artistic-2.0"
+LIC_FILES_CHKSUM = "file://doc/COPYING;md5=9c50db2589ee3ef10a9b7b2e50ce1d02"
+
+PV = "1.6.0"
+
+SRC_URI = "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
+UPSTREAM_CHECK_URI = "http://www.ivarch.com/programs/pv.shtml"
+RECIPE_NO_UPDATE_REASON = "This recipe is used to test devtool upgrade feature"
+
+SRC_URI[sha256sum] = "9dd45391806b0ed215abee4c5ac1597d018c386fe9c1f5afd2f6bc3b07fd82c3"
+
+S = "${UNPACKDIR}/pv-${PV}"
+
+EXCLUDE_FROM_WORLD = True
+
+inherit autotools
diff --git a/meta/lib/oeqa/selftest/cases/devtool.py b/meta/lib/oeqa/selftest/cases/devtool.py
index bb01a9c1..40a6c9ee 100644
--- a/meta/lib/oeqa/selftest/cases/devtool.py
+++ b/meta/lib/oeqa/selftest/cases/devtool.py
@@ -2551,6 +2551,34 @@ class DevtoolUpgradeTests(DevtoolBase):
         # Check changelog
         self._check_changelog(recipe, oldrecipefile)
 
+    def _test_devtool_upgrade_pv(self, recipe, newfilename):
+        self.assertTrue(not os.path.exists(self.workspacedir), 'This test cannot be run with a workspace directory under the build directory')
+        self.track_for_cleanup(self.workspacedir)
+        self.add_command_to_tearDown('bitbake-layers remove-layer */workspace')
+        version = '1.6.0'
+        oldrecipefile = get_bb_var('FILE', recipe)
+        tempdir = tempfile.mkdtemp(prefix='devtoolqa')
+        self.track_for_cleanup(tempdir)
+        result = runCmd('devtool upgrade %s %s -V %s' % (recipe, tempdir, version))
+        newrecipefile = os.path.join(self.workspacedir, 'recipes', recipe, newfilename)
+        self.assertExists(newrecipefile, 'Recipe file should exist after upgrade')
+        with open(oldrecipefile + '.upgraded', 'r') as f:
+            desiredlines = f.readlines()
+        with open(newrecipefile, 'r') as f:
+            newlines = f.readlines()
+        self.assertEqual(desiredlines, newlines)
+        self.assertEqual(get_bb_var('PV', recipe), version)
+        return result
+
+    def test_devtool_upgrade_drop_pv(self):
+        # PV matching the file name version is redundant once the file is renamed
+        self._test_devtool_upgrade_pv('devtool-upgrade-test6', 'devtool-upgrade-test6_1.6.0.bb')
+
+    def test_devtool_upgrade_pv_filename_mismatch(self):
+        # The file is not renamed, so PV is kept and the user is warned
+        result = self._test_devtool_upgrade_pv('devtool-upgrade-test7', 'devtool-upgrade-test7_1.5.bb')
+        self.assertIn('does not match the recipe file name', result.output)
+
     def test_devtool_upgrade_recipe_upgrade_extra_tasks(self):
         # Check preconditions
         self.assertTrue(not os.path.exists(self.workspacedir), 'This test cannot be run with a workspace directory under the build directory')
diff --git a/scripts/lib/devtool/upgrade.py b/scripts/lib/devtool/upgrade.py
index 73c55e3d..009425ee 100644
--- a/scripts/lib/devtool/upgrade.py
+++ b/scripts/lib/devtool/upgrade.py
@@ -102,6 +102,16 @@ def _recipe_contains(rd, var):
             return True
     return False
 
+def _pv_is_redundant(rd, pv):
+    """True if PV is only set by a plain PV = "<pv>" in the recipe file itself"""
+    fn = os.path.abspath(rd.getVar('FILE'))
+    recipedir = os.path.dirname(fn) + os.sep
+    history = [e for e in rd.varhistory.variable('PV') if 'flag' not in e and 'file' in e]
+    local = [e for e in history if os.path.abspath(e['file']).startswith(recipedir)]
+    return (len(local) == 1 and local[0] is history[-1]
+            and os.path.abspath(local[0]['file']) == fn
+            and local[0]['op'] == 'set' and local[0]['detail'] == pv)
+
 def _rename_recipe_dirs(oldpv, newpv, path):
     for root, dirs, files in os.walk(path):
         # Rename directories with the version in their name
@@ -383,7 +393,16 @@ def _create_new_recipe(newpv, checksums, srcrev, srcbranch, srcsubdir_old, srcsu
 
     newvalues = {}
     if _recipe_contains(rd, 'PV') and newpv != oldpv:
-        newvalues['PV'] = newpv
+        newname = os.path.basename(fullpath)
+        if newname != os.path.basename(origpath) and _pv_is_redundant(rd, oldpv):
+            newvalues['PV'] = None
+            logger.info('Dropping PV value since it now matches the version in the recipe file name')
+        else:
+            newvalues['PV'] = newpv
+            filepv = os.path.splitext(newname)[0].partition('_')[2]
+            if filepv and filepv != 'git' and filepv != newpv:
+                logger.warning('PV (%s) does not match the recipe file name %s, you may want to rename it to %s_%s.bb'
+                               % (newpv, newname, pn, newpv))
 
     if srcrev:
         newvalues['SRCREV'] = srcrev
-- 
2.49.0

