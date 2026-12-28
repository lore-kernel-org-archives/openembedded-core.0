Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.31006.1798467391476731773
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 06:16:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=jDUUS2YN;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 405BD612EF;
	Mon, 28 Dec 2026 14:16:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798467390;
	b=KoNbKoTNsVm3WZ57ygdmpQ5Y39syhUCkMhOQQaWCpy8SQz5citLt76Rvzz3aZNlKGXFY
	 NnYt5jYiQGvS92yNidUmUPaaPKz+CqsCU0RYqdfBnu05nxyeNKr3pCxu7Hk5ztzZuzANx
	 kghfNavD2iq0pzYX/4oru73tnoRMbjC8UU6mNoq+mrTYtXld82t+ABDcFRm+bULPGxyi6
	 Te/VL/pX8jcvijm2rTzuAmCdprcvEcVI1Gy+m4ILAS0MTqqao6ptse7nGxsYpZ6Nwb6f4
	 2b8f820QOQZwMyXH6ufAyzNNCM8H4O4owq6gR9cAaR1ON8fox0ei6x2BPDf5dmZyuZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798467390;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pzjT+5gdP+7DMdJJ5ssytLAv+OrkhaiOsxfA6wp5wPs=;
	b=NHzO5gISXn1UuCK4eSM8TgM19B0tU9/cXj933ANDehMoMyxku/EEfIX/sx/6Y+5pS2gO
	 02SvpHQzwule/Pc1dT6XqtqBgzgJQ922DAfO7huyUqicpJXiOBN2pxOG1m3x7CN6IilXM
	 NQswerSnZubE+29t9OiDkIP6nfFHVa8WhVJuwLg4teDm6pm4RGsr6McUSmCevTX8sju4Y
	 mPYQsWs0J1Jv9tGty55kpHQNf5OuURMGbXhoPAdUrt8VAO9gYTb40iKRGrcrrCa7YY0QT
	 CwgL03PjHQSY2gThgA96wIaaoGxEZvPExABI4tYllYrb314MvVMLxRf+EGZSlSx28yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D9791F000D9;
	Mon, 28 Dec 2026 14:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798467389;
	bh=pzjT+5gdP+7DMdJJ5ssytLAv+OrkhaiOsxfA6wp5wPs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jDUUS2YNyZd5aOK7p0cEFhfQg6JoPlRBKHFJk2dgYn7OSCRGgo3CJufnkjsuMUKpd
	 Rv8GhTmxvYIxB00uXHMk43O83ugFie4fMksaVpPswPrN09EXNXbHaFiA4xM34wEVBx
	 DYnBN+dm6kvF5JtQwf6JySUHo8qC5ohAeDLM3t/s3z2q77uqiaI4JFobPrlEX3wD4Z
	 0dN0XKHj84xTz/KMx7iT66+e7XgBMGaUoPp3Br/pa9BVlYvngzxX8B+fsZIn3njkXE
	 0p5IBtsSdEH9NO5OTdH6U32Rw5KX/d7WpAM2lLSeO6E0m9P5estwZrStzQz3eaFRy9
	 ckfxym9uqeTdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CD735837C;
	Mon, 28 Dec 2026 14:16:28 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 28 Dec 2026 14:16:20 +0000
Subject: [PATCH v2] spdx30: add upstream backport refs to patch files
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-spdx-upstream-v2-1-c12488114895@ericsson.com>
X-B4-Tracking: v=1; b=H4sIADRvMmsC/3WOwQqDMBBEf0X23BR3RVN78j+KB43bmoImZFUs4
 r832nOPD2bezAbCwbLAPdkg8GLFujECXRIwfTO+WNkuMlBKBRKiEt+tavYyBW4GhdwUVOqbTjV
 B7PjAT7uevkf9Y5nbN5vpkByJ3srkwuccXPDI/XMvqFKls7akPG8zwqyKV42IG6/GDVDv+/4FU
 t/uV78AAAA=
X-Change-ID: 20261211-spdx-upstream-1ea629787072
To: JPEWhacker@gmail.com, openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798467388; l=11459;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=b4/MdoYXeiCv06r8MXLzWa/ooave/V6nEuZ11Wi9Nk0=;
 b=fjS5/NmoGEgk/gNTxLQH6LrYErY0s+tuVXUd/KN67RsNDYyt2M5oUBvtxWMz9mz9u/yW7goNG
 fSe3qZ1kC1jArcpT+kUcnEx4an+KIi4my6hglzdgXo7Pk2Xjjd1Db8g
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 14:16:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253763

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
Changes in v2:
- Adapt to new bitbake boolean expressions.
- Use new location for get_upstream_status from qa instead of patch
- Tested again with selftest -r spdx
- Rebased on top of master-next
- Link to v1: https://patch.msgid.link/20261211-spdx-upstream-v1-0-73b9255b3213@ericsson.com
---
 .../spdx/files/0001-backport-cve.patch             |  9 +++++
 .../spdx/files/0002-backport-two-urls.patch        |  8 ++++
 .../spdx/files/0003-backport-bare.patch            |  8 ++++
 .../spdx/files/0004-backport-git.patch             |  8 ++++
 .../spdx/files/0005-backport-punctuation.patch     |  8 ++++
 .../spdx/files/0006-backport-gitweb.patch          |  8 ++++
 .../recipes-test/spdx/spdx-backport-test_1.0.bb    | 19 +++++++++
 meta/lib/oe/spdx30_tasks.py                        | 45 +++++++++++++++++-----
 meta/lib/oeqa/selftest/cases/spdx.py               | 39 +++++++++++++++++++
 9 files changed, 142 insertions(+), 10 deletions(-)

diff --git a/meta-selftest/recipes-test/spdx/files/0001-backport-cve.patch b/meta-selftest/recipes-test/spdx/files/0001-backport-cve.patch
new file mode 100644
index 0000000000..d07a3d56da
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0001-backport-cve.patch
@@ -0,0 +1,9 @@
+Fix something
+
+CVE: CVE-2099-0001
+Upstream-Status: Backport [https://git.example.com/proj/commit/?id=1111]
+
+--- /dev/null
++++ b/file1
+@@ -0,0 +1 @@
++file1
diff --git a/meta-selftest/recipes-test/spdx/files/0002-backport-two-urls.patch b/meta-selftest/recipes-test/spdx/files/0002-backport-two-urls.patch
new file mode 100644
index 0000000000..32952954c2
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0002-backport-two-urls.patch
@@ -0,0 +1,8 @@
+Fix something else
+
+Upstream-Status: Backport [https://example.com/c/aaaa, https://example.com/c/bbbb]
+
+--- /dev/null
++++ b/file2
+@@ -0,0 +1 @@
++file2
diff --git a/meta-selftest/recipes-test/spdx/files/0003-backport-bare.patch b/meta-selftest/recipes-test/spdx/files/0003-backport-bare.patch
new file mode 100644
index 0000000000..6f75478588
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0003-backport-bare.patch
@@ -0,0 +1,8 @@
+Fix something without a reference
+
+Upstream-Status: Backport
+
+--- /dev/null
++++ b/file3
+@@ -0,0 +1 @@
++file3
diff --git a/meta-selftest/recipes-test/spdx/files/0004-backport-git.patch b/meta-selftest/recipes-test/spdx/files/0004-backport-git.patch
new file mode 100644
index 0000000000..b510352e76
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0004-backport-git.patch
@@ -0,0 +1,8 @@
+Fix something from a git repository
+
+Upstream-Status: Backport [git://git.example.com/proj.git 0123456789abcdef0123456789abcdef01234567]
+
+--- /dev/null
++++ b/file4
+@@ -0,0 +1 @@
++file4
diff --git a/meta-selftest/recipes-test/spdx/files/0005-backport-punctuation.patch b/meta-selftest/recipes-test/spdx/files/0005-backport-punctuation.patch
new file mode 100644
index 0000000000..be2ffd16c5
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0005-backport-punctuation.patch
@@ -0,0 +1,8 @@
+Fix something with a noisy header
+
+Upstream-Status: Backport [https://example.com/c/cccc 20230101, https://example.com/c/dddd deadbeef, https://example.com/c/eeee 0123456789abcdef0123456789abcdef0123456, https://example.com/c/ffff 0123456789abcdef0123456789abcdef012345678), see https://example.com/c/cccc.]
+
+--- /dev/null
++++ b/file5
+@@ -0,0 +1 @@
++file5
diff --git a/meta-selftest/recipes-test/spdx/files/0006-backport-gitweb.patch b/meta-selftest/recipes-test/spdx/files/0006-backport-gitweb.patch
new file mode 100644
index 0000000000..ed65818bf7
--- /dev/null
+++ b/meta-selftest/recipes-test/spdx/files/0006-backport-gitweb.patch
@@ -0,0 +1,8 @@
+Fix something from a gitweb URL
+
+Upstream-Status: Backport [https://git.example.com/?p=proj.git;a=commit;h=0123abcd]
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


