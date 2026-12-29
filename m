Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6207.1798551252819493799
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 05:34:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=NIGtTr+q;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A018060A6D;
	Tue, 29 Dec 2026 13:34:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798551251;
	b=ZsGEFuVEC8cem7FAf13LCCsNc0ag7qgXiKfu0yGxBdrs4IennUkT+aJ70jz2P1BT1Nih
	 o0WmcUSYRIN+K3lJwF70kmphy+o7GR1gmOvfU/AttVQsBVgm7F1egA7BtETlrP495xMR/
	 PijArBMtjTRQqx8/LA1MpBBCbeH8uA/uydfh0uUVIdPezWmgvufFnrJ3TkxFwU4HhETiz
	 VL74BKMNDOPja+sM9PFv6zTFP3xd5OXnFmFCyMKcm89qMD+1Vf+8vbCkxhznHcnEBXno/
	 crQ2RQ2CL/i3/f6A6TN6/390rGli9Y48ssOtWI7OkAsN9Z/LBDRBLuIKYyikFxtkRQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798551251;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ycw9ACUkgkng+s6icQ5E68417HVe71nTlZzvBKFDvn4=;
	b=fzCWphgf5G7vtoguYHvJfT3brOsmqP5TlxR7LanbmiUQKyFgLAf3AyIn+QFn/DAj2p5Y
	 hck4cii829IEcQqSrEOH2RQEmfdItUUxuju33dYp9Yav0SOERXCPVFodzRQ8YAfTfh8d9
	 T6ZUzrjV5t9NplRau9xYKjOhxKcJnGZJdBE9n8WrvZbNPXDLl2IpAgOhuBI4BY7dnXFsQ
	 6QesJ+ZLPm3F5yJcwpRSICzB4hUEUsS9sxocCZ/fuKM6ORrFxWLDRxTFiC2UmBdyi6n9F
	 uf2+gym3TObYZ14elL5UUW2wVkT41dO5hDvwqYJyscpFGCUtHc4jdTiz19FVFErHjQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 90B291F000DB;
	Tue, 29 Dec 2026 13:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798551251;
	bh=ycw9ACUkgkng+s6icQ5E68417HVe71nTlZzvBKFDvn4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=NIGtTr+qvArvaHpQIopiuSJIhiFIn3vv+GwXsm5YJTZ7oGTyJogsk1USazwLtNkVo
	 r2A+scjs7W1fjdTxx3n85qqwtH9V/QtmnJBLOYHhkSqjNLBAAc+flYVItph9ULfv0o
	 ISqGY9q6uHciNeyrquS6ipjUlGSXUT+6zDOKZWOQJTaZlkenPChQwN+FhnTERDXkJa
	 iNzeBJ8GG/VFJGHU8PRLT+fX9ZgXP2sIPuVZxZfwfO8Mc8t7A+STcTzqOnZLUg4r0u
	 7131J/Enqax3SvGLl5Zv4iLOZCm31MPoM5+hqGj0RcCC2EWhE6jV3KlVjVJgVDWFfa
	 6Qse3DeJy+0Xw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 200A2586D5;
	Tue, 29 Dec 2026 13:34:10 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Tue, 29 Dec 2026 13:34:09 +0000
Subject: [PATCH v3] spdx30: add upstream backport refs to patch files
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-spdx-upstream-v3-1-451bb41ac7b8@ericsson.com>
X-B4-Tracking: v=1; b=H4sIANC2M2sC/3XOTQ6CMBAF4KuQrq1hpvwUV97DuIBSpSZQ0oEGQ
 7i7LW4MicuXvPnerIy0M5rYJVmZ096QsUMI4pQw1dXDU3PThswwxQIQgNPYLnweaXK67jnousC
 qlGVaIgs3o9MPs+ze7f7NNDcvraaIxEZnaLLuvQ96iL1/tgee8lI0FeZ5IxDENbyqiOxwVrZnk
 ff4A6A8AsiBK8BMSoBMVvkB2LbtA6vSoRkAAQAA
X-Change-ID: 20261211-spdx-upstream-1ea629787072
To: JPEWhacker@gmail.com, openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798551249; l=12001;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=JvkDlsPo3cT0Zo4KSTc6A1Z1oqHKwhW4As5qvYl28Bo=;
 b=Bl42+Hqjs2lwNELI7fcMVBbCwTtjulXhI4gw5Q8DVttzcrj4czpqtg5xVdHADZpcvP/B4q4Yq
 0TXjKCS5NIYAJyhNLRsDQeChypVhArO+Rhj5F43eBK7POaBb7Nw2Vbc
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 13:34:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253797

From: Daniel Turull <daniel.turull@ericsson.com>

Patches with "Upstream-Status: Backport [...]" get a vcs ExternalRef per
upstream URL on their software_File, so that SBOM consumers can trace
patches back to upstream. As with the vcs reference of git downloads,
the locator is only the repository or commit URL. A commit that follows
a URL is added to the comment. It is done in the build document and in the
static one, where the VEX data links the CVEs to the patch files.

Headers that spread the URLs over several lines are not handled.

No recipe in meta-selftest has a backported patch, so add the
spdx-backport-test recipe with patches for the different header forms.

Tested with oe-selftest -r spdx.SPDX30Check.test_patch_upstream_backport_refs.

AI-Generated: Uses Kiro (claude-sonnet-5.5)
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
Changes in v3:
- Add Sign-off-by on the test patches to have patchtest happy.
- Link to v2: https://patch.msgid.link/20261228-spdx-upstream-v2-1-c12488114895@ericsson.com

Changes in v2:
- Adapt to new bitbake boolean expressions.
- Use new location for get_upstream_status from qa instead of patch
- Tested again with selftest -r spdx
- Rebased on top of master-next
- Link to v1: https://patch.msgid.link/20261211-spdx-upstream-v1-0-73b9255b3213@ericsson.com
---
 .../spdx/files/0001-backport-cve.patch             | 10 +++++
 .../spdx/files/0002-backport-two-urls.patch        |  9 +++++
 .../spdx/files/0003-backport-bare.patch            |  9 +++++
 .../spdx/files/0004-backport-git.patch             |  9 +++++
 .../spdx/files/0005-backport-punctuation.patch     |  9 +++++
 .../spdx/files/0006-backport-gitweb.patch          |  9 +++++
 .../recipes-test/spdx/spdx-backport-test_1.0.bb    | 19 +++++++++
 meta/lib/oe/spdx30_tasks.py                        | 45 +++++++++++++++++-----
 meta/lib/oeqa/selftest/cases/spdx.py               | 39 +++++++++++++++++++
 9 files changed, 148 insertions(+), 10 deletions(-)

diff --git a/meta-selftest/recipes-test/spdx/files/0001-backport-cve.patch b/meta-selftest/recipes-test/spdx/files/0001-backport-cve.patch
new file mode 100644
index 0000000000..5a5aaae7a0
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0001-backport-cve.patch
@@ -0,0 +1,10 @@
+Fix something
+
+CVE: CVE-2099-0001
+Upstream-Status: Backport [https://git.example.com/proj/commit/?id=1111]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+
+--- /dev/null
++++ b/file1
+@@ -0,0 +1 @@
++file1
diff --git a/meta-selftest/recipes-test/spdx/files/0002-backport-two-urls.patch b/meta-selftest/recipes-test/spdx/files/0002-backport-two-urls.patch
new file mode 100644
index 0000000000..6d3096bc53
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0002-backport-two-urls.patch
@@ -0,0 +1,9 @@
+Fix something else
+
+Upstream-Status: Backport [https://example.com/c/aaaa, https://example.com/c/bbbb]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+
+--- /dev/null
++++ b/file2
+@@ -0,0 +1 @@
++file2
diff --git a/meta-selftest/recipes-test/spdx/files/0003-backport-bare.patch b/meta-selftest/recipes-test/spdx/files/0003-backport-bare.patch
new file mode 100644
index 0000000000..d7c7e6ba82
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0003-backport-bare.patch
@@ -0,0 +1,9 @@
+Fix something without a reference
+
+Upstream-Status: Backport
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+
+--- /dev/null
++++ b/file3
+@@ -0,0 +1 @@
++file3
diff --git a/meta-selftest/recipes-test/spdx/files/0004-backport-git.patch b/meta-selftest/recipes-test/spdx/files/0004-backport-git.patch
new file mode 100644
index 0000000000..93b0bf4fff
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0004-backport-git.patch
@@ -0,0 +1,9 @@
+Fix something from a git repository
+
+Upstream-Status: Backport [git://git.example.com/proj.git 0123456789abcdef0123456789abcdef01234567]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+
+--- /dev/null
++++ b/file4
+@@ -0,0 +1 @@
++file4
diff --git a/meta-selftest/recipes-test/spdx/files/0005-backport-punctuation.patch b/meta-selftest/recipes-test/spdx/files/0005-backport-punctuation.patch
new file mode 100644
index 0000000000..fe08dd2d0a
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0005-backport-punctuation.patch
@@ -0,0 +1,9 @@
+Fix something with a noisy header
+
+Upstream-Status: Backport [https://example.com/c/cccc 20230101, https://example.com/c/dddd deadbeef, https://example.com/c/eeee 0123456789abcdef0123456789abcdef0123456, https://example.com/c/ffff 0123456789abcdef0123456789abcdef012345678), see https://example.com/c/cccc.]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+
+--- /dev/null
++++ b/file5
+@@ -0,0 +1 @@
++file5
diff --git a/meta-selftest/recipes-test/spdx/files/0006-backport-gitweb.patch b/meta-selftest/recipes-test/spdx/files/0006-backport-gitweb.patch
new file mode 100644
index 0000000000..2e225a20e9
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0006-backport-gitweb.patch
@@ -0,0 +1,9 @@
+Fix something from a gitweb URL
+
+Upstream-Status: Backport [https://git.example.com/?p=proj.git;a=commit;h=0123abcd]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+
+--- /dev/null
++++ b/file6
+@@ -0,0 +1 @@
++file6
diff --git a/meta-selftest/recipes-test/spdx/spdx-backport-test_1.0.bb b/meta-selftest/recipes-test/spdx/spdx-backport-test_1.0.bb
new file mode 100644
index 0000000000..d976f45cf5
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/spdx-backport-test_1.0.bb
@@ -0,0 +1,19 @@
+SUMMARY = "Test recipe for the upstream references of backported patches in SPDX"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+INHIBIT_DEFAULT_DEPS = True
+
+SRC_URI = "file://0001-backport-cve.patch \
+           file://0002-backport-two-urls.patch \
+           file://0003-backport-bare.patch \
+           file://0004-backport-git.patch \
+           file://0005-backport-punctuation.patch \
+           file://0006-backport-gitweb.patch \
+           "
+
+S = "${UNPACKDIR}"
+
+inherit nopackages
+
+EXCLUDE_FROM_WORLD = True
diff --git a/meta/lib/oe/spdx30_tasks.py b/meta/lib/oe/spdx30_tasks.py
index a8ae117e23..9fcbf0dc64 100644
--- a/meta/lib/oe/spdx30_tasks.py
+++ b/meta/lib/oe/spdx30_tasks.py
@@ -463,6 +463,28 @@ def enrich_source_package(d, dl, fd, file_name, primary_purpose):
             )
 
 
+def add_patch_upstream_refs(spdx_file, patch_file):
+    """Add the upstream URLs of a backported patch as external references."""
+    status = oe.qa.get_upstream_status(patch_file)
+    if not status or status[0] != "Backport":
+        return
+
+    seen = {url for r in spdx_file.externalRef for url in r.locator}
+    # A URL, which does not end in punctuation, and the full commit hash that may follow it
+    for url, rev in re.findall(r"((?:https?|git)://[^\s\]<>)]*[^\s\]<>).,;:'\"])(?:\s+([0-9a-f]{40})\b)?", status[1]):
+        if url in seen:
+            continue
+
+        seen.add(url)
+        spdx_file.externalRef.append(
+            oe.spdx30.ExternalRef(
+                externalRefType=oe.spdx30.ExternalRefType.vcs,
+                locator=[url],
+                comment="Upstream-Status: Backport" + (", commit " + rev if rev else ""),
+            )
+        )
+
+
 def set_package_identity(d, dl, fd):
     """Set name, version and PURL of a download that names a package.
 
@@ -525,6 +547,8 @@ def add_download_files(d, objset):
                     fd.localpath,
                     purposes=[primary_purpose],
                 )
+                if primary_purpose == oe.spdx30.software_SoftwarePurpose.patch:
+                    add_patch_upstream_refs(file, fd.localpath)
                 inputs.add(file)
 
         else:
@@ -872,17 +896,18 @@ def create_recipe_spdx(d):
                 )
                 patches = []
                 for idx, filepath in enumerate(resources):
-                    patches.append(
-                        recipe_objset.new_file(
-                            recipe_objset.new_spdxid(
-                                "patch", str(idx), os.path.basename(filepath)
-                            ),
-                            os.path.basename(filepath),
-                            filepath,
-                            purposes=[oe.spdx30.software_SoftwarePurpose.patch],
-                            hashfile=os.path.isfile(filepath),
-                        )
+                    patch = recipe_objset.new_file(
+                        recipe_objset.new_spdxid(
+                            "patch", str(idx), os.path.basename(filepath)
+                        ),
+                        os.path.basename(filepath),
+                        filepath,
+                        purposes=[oe.spdx30.software_SoftwarePurpose.patch],
+                        hashfile=os.path.isfile(filepath),
                     )
+                    if os.path.isfile(filepath):
+                        add_patch_upstream_refs(patch, filepath)
+                    patches.append(patch)
 
                 if patches:
                     recipe_objset.new_scoped_relationship(
diff --git a/meta/lib/oeqa/selftest/cases/spdx.py b/meta/lib/oeqa/selftest/cases/spdx.py
index 3cb2ad74d3..2cb58120a1 100644
--- a/meta/lib/oeqa/selftest/cases/spdx.py
+++ b/meta/lib/oeqa/selftest/cases/spdx.py
@@ -397,6 +397,45 @@ class SPDX30Check(SPDX3CheckBase, OESelftestTestCase):
             f"in SPDX output (defensive handling verified)"
         )
 
+    def test_patch_upstream_backport_refs(self):
+        """Test that the upstream URLs of backported patches are external references."""
+        vcs = oe.spdx30.ExternalRefType.vcs
+        comment = "Upstream-Status: Backport"
+        url = "https://git.example.com/proj/commit/?id=1111"
+
+        def patch_refs(objset):
+            return {
+                f.name: [(r.externalRefType, r.locator[0], r.comment) for r in f.externalRef]
+                for f in objset.foreach_type(oe.spdx30.software_File)
+            }
+
+        refs = patch_refs(self.check_recipe_spdx(
+            "spdx-backport-test",
+            "{DEPLOY_DIR_SPDX}/{SSTATE_PKGARCH}/builds/build-spdx-backport-test.spdx.json",
+        ))
+        self.assertEqual(refs["0001-backport-cve.patch"], [(vcs, url, comment)])
+        self.assertCountEqual(refs["0002-backport-two-urls.patch"], [
+            (vcs, "https://example.com/c/aaaa", comment),
+            (vcs, "https://example.com/c/bbbb", comment),
+        ])
+        self.assertEqual(refs["0003-backport-bare.patch"], [])
+        self.assertEqual(refs["0004-backport-git.patch"], [
+            (vcs, "git://git.example.com/proj.git", f"{comment}, commit 0123456789abcdef0123456789abcdef01234567"),
+        ])
+        self.assertEqual(refs["0005-backport-punctuation.patch"], [
+            (vcs, f"https://example.com/c/{c}", comment) for c in ("cccc", "dddd", "eeee", "ffff")
+        ])
+        self.assertEqual(refs["0006-backport-gitweb.patch"], [
+            (vcs, "https://git.example.com/?p=proj.git;a=commit;h=0123abcd", comment),
+        ])
+
+        refs = patch_refs(self.check_recipe_spdx(
+            "spdx-backport-test",
+            "{DEPLOY_DIR_SPDX}/{SSTATE_PKGARCH}/static/static-spdx-backport-test.spdx.json",
+            task="create_recipe_spdx",
+        ))
+        self.assertEqual(refs["0001-backport-cve.patch"], [(vcs, url, comment)])
+
     def test_version_extraction_patterns(self):
         """Test that version extraction works for various package formats.
 

---
base-commit: ba883d316dbb6c31fdf9781b786b06aa959373eb
change-id: 20261211-spdx-upstream-1ea629787072

Best regards,
--  
Daniel Turull <daniel.turull@ericsson.com>


