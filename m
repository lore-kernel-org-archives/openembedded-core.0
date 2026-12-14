Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.69056.1797226005598210178
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 21:26:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@wkennington.com header.s=google header.b=Scv4kCIF;
 spf=pass (domain: wkennington.com, ip: 74.125.82.178, mailfrom: william@wkennington.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso794306eec.1
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 21:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797226005; x=1797830805; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:cc
         :to:subject:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6DheHmLA851jqb2N1p7M0od+DJfDJy+91rWVh+qq1E=;
        b=Scv4kCIFY4L4zjPB18qYOEFyySaMPfgvNtCGNRIqd6yEUK5YjjJwFtEsNq6uzVCYHZ
         x0zKovTz+sR/pX1+YwrMPFYQOdA19LpNV8jBvdWoOEeFO69tWCqDkP+2aZXtvMdEYkQb
         gmS0W4ezknH2VaA4ZI1vs8k+Y8quqV/Y3bcZorL+jah+CO4EOzT79/3EmHAm6TqDcn5I
         ZkGKtut1scenY2CevZlYc9jf+ewPt2HwE7+RHSSmmy1Z/JWDCe1kcyuvC7Hj3hKIi4R7
         uIfUbA1MhcNJzuuu9yIIeE/1XRem7pehec5b8sQu7lrchTECpPs6HmGxQrPyg8GhMgHb
         6h9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226005; x=1797830805;
        h=content-transfer-encoding:content-type:mime-version:message-id:cc
         :to:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6DheHmLA851jqb2N1p7M0od+DJfDJy+91rWVh+qq1E=;
        b=flksqr8I34e11q+R4xP4RcUAX9FEul1Bf7tywYBvSOQ5HxeoZu7/T8c178Ibr1I99T
         DrpzliuBuPup7M+Wz1+p1+z3KTIuVCOUqE+f+ORC6FAge2l8gXoSc4eY4iciGW/ClBAX
         xialHzddUAUSOTXUbyMJyLVMMHSiywwOeOZhhd6joguTrxxR+tfqmbnLrHazvCkHo07+
         vx6W/wZ8droj4/Vtz+kC3sU+9EAhG2o/L+N7fenPjRizrY2r6M5pLUMHyf6Zse5F5SjH
         e0LNdKGmkXfhkwEQURi9hOCZkJqbjwbRTgYSmU6YzEK22Myq5hzdaXwX/6eSirl0Un1y
         ly6A==
X-Gm-Message-State: AB4q+uENCRKY/CT47hAw2qjrxcOaBlfpcRpDFQa9ihCPtLwx9/lQLtly
	YGfRR0aKbrRLc4IpFs6F8zPQfosIS7pvL8Gev6BClYZnxNXF3VW8K4/SWvLmvg+zxKmLwii85e1
	sPKbC4+M=
X-Gm-Gg: AZFdTZegbLiEb5u7v4wT7yvcSk4zdKGIZhIp8FQlAMH0Xk1cun4HYEtjuLylhsY1O0E
	qBBbRRpUQzNdOLyZ4rP9JEq+K6uRaH9yCLmsnOhP/khDm0i8zrKERUBbOm3PbmjtxQyAghMwP9J
	5aOY5lG+0gQ1FfYBORLfmIL52QhZNO3zJ0/0vcVTvKUROKONhpTsFZY2FpfK48Vl8xGFcNJ2RrX
	ajxflchMwM+bbS66gPmAk9PA125mURGuQpZ6Vkcw8V/ayM1EmIKTOdYyqKA7I4izEwR8xHyP3i2
	997gs93jxs7doXmm9XhlOkaq3F9yKBG54NE3lXirb5tpaWRzbFaWICks7v1FVlBpcQSDQJy7/Ic
	SWEVnavdEoYfAtouthft+c5ew4gaernt6tvlHbqZkHTNMDenb29oV6rVS3JW2FDcu3BEDGDXZAx
	V7/mlhMBnZq5CxJYEWqCuGdJCPEbL/YrZOSgmrEj+MnnvM3Z6sJm1jWsR1Rv33uBwk6SDxTon2q
	DrkNNxEDlIhYQKN8fvx6fqsGLj5i2/06ukT2/rffK/bAkO6uotlHESZm9fxVYNiYmTBuIkjWfDx
	93LABEnhXzgo37ndQN4t990f0jq79a5F+UR0hiQ/DkqBfvIpDCacapKyQ1IuxQ3wtiyzst/I1+p
	sTs/84L1KzQ==
X-Received: by 2002:a05:7300:7304:b0:386:c724:cc68 with SMTP id 5a478bee46e88-389fc804f8emr5811097eec.2.1797226004781;
        Sun, 13 Dec 2026 21:26:44 -0800 (PST)
Return-Path: <william@wkennington.com>
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:59a7:2a59:715a:3b52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm39912759eec.14.2026.12.13.21.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:26:44 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Sun, 13 Dec 2026 21:26:43 -0800
Subject: [PATCH] sstate: Skip reinstall when matching stamp and manifest
 exist
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
Message-ID: <179722600360.2834412.9894922236445165296.sstate-skip-reinstall-v1@wkennington.com>
MIME-Version: 1.0
X-Mailer: b4 0.14.3
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 05:26:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252742

When multiple multiconfigs share TMPDIR and TUNE_PKGARCH (differing only
in MACHINE_ARCH), tasks like do_package_write_ipk have identical
taskhashes and share stamps and sstate manifests, while do_packagedata
uses stamp-extra-info = "${MACHINE_ARCH}". If the first machine runs
do_package_write_ipk as a real task, the second machine's stamp check
walks its own missing do_packagedata stamp and schedules
do_package_write_ipk_setscene for the same hash.

sstate_installpkg() unconditionally called sstate_clean(), removing the
already-installed manifest and deployed files before unpacking the same
archive back. Concurrent tasks from the first machine (such as
do_rootfs) reading that manifest then fail with a missing manifest or
missing package file.

Add sstate_installed() and return early in sstate_installpkg() when a
hash-based signature generator is active, the manifest and any
sstate-plaindirs already exist, and the matching normal or setscene
stamp for this task is already on disk. BitBake still writes the
setscene stamp for the second machine without removing the existing
manifest or outputs, while a changed hash continues to clean and
reinstall as before.

Add an oe-selftest case in SStateTests verifying with qemux86 and
qemux86copy sharing TMPDIR that a matching setscene task preserves the
manifest and deployed ipk inodes and that switching PR still replaces
the stale manifest. Also verified on a live 3-multiconfig image build
(sharing TMPDIR and x86-64-v3 tune) where a deferred
do_package_write_ipk_setscene overlaps sibling do_rootfs tasks: without
this patch both do_rootfs tasks fail with a missing sstate manifest, and
with this patch repeated runs pass.

AI-Generated: Uses Gemini
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 meta/classes-global/sstate.bbclass          | 32 ++++++++++
 meta/lib/oeqa/selftest/cases/sstatetests.py | 67 +++++++++++++++++++++
 2 files changed, 99 insertions(+)

diff --git a/meta/classes-global/sstate.bbclass b/meta/classes-global/sstate.bbclass
index 4f8128d3d4..52f4e94abc 100644
--- a/meta/classes-global/sstate.bbclass
+++ b/meta/classes-global/sstate.bbclass
@@ -346,11 +346,43 @@ def sstate_install(ss, d):
 
 sstate_install[vardepsexclude] += "SSTATE_ALLOW_OVERLAP_FILES SSTATE_PKGARCH SSTATE_MANFILEPREFIX STAMP"
 
+def sstate_installed(ss, d):
+    import oe.sstatesig
+
+    if not hasattr(bb.parse.siggen, "get_stampfile_hash"):
+        return False
+
+    manifest, _ = oe.sstatesig.sstate_get_manifest_filename(ss['task'], d)
+    if not os.path.exists(manifest):
+        return False
+
+    for plain in ss['plaindirs']:
+        if not os.path.exists(plain):
+            return False
+
+    mcfn = d.getVar('BB_FILENAME')
+    if not mcfn:
+        return False
+
+    taskname = "do_" + ss['task']
+    for t in (taskname, taskname + "_setscene"):
+        stamp = bb.parse.siggen.stampfile_mcfn(t, mcfn)
+        if stamp and os.path.exists(stamp):
+            return True
+
+    return False
+sstate_installed[vardepsexclude] += "BB_FILENAME"
+
 def sstate_installpkg(ss, d):
     from oe.gpg_sign import get_signer
 
     sstateinst = d.expand("${WORKDIR}/sstate-install-%s/" % ss['task'])
     d.setVar("SSTATE_CURRTASK", ss['task'])
+
+    if sstate_installed(ss, d):
+        bb.debug(2, "Sstate for task %s is already installed, skipping" % ss['task'])
+        return True
+
     sstatefetch = d.getVar('SSTATE_PKGNAME')
     sstatepkg = d.getVar('SSTATE_PKG')
     verify_sig = bb.utils.to_boolean(d.getVar("SSTATE_VERIFY_SIG"), False)
diff --git a/meta/lib/oeqa/selftest/cases/sstatetests.py b/meta/lib/oeqa/selftest/cases/sstatetests.py
index bb85d3818e..d39f99b136 100644
--- a/meta/lib/oeqa/selftest/cases/sstatetests.py
+++ b/meta/lib/oeqa/selftest/cases/sstatetests.py
@@ -244,6 +244,73 @@ class SStateTests(SStateBase):
         result = runCmd('git add bar.txt; git commit -asm "add bar"', cwd=srcdir)
         bitbake("dbus-wait-test -c unpack")
 
+    def test_sstate_multiconfig_shared_tmpdir_manifest_preserved(self):
+        # Verify that running a setscene task for a second multiconfig sharing
+        # TMPDIR and TUNE_PKGARCH (differing only in MACHINE_ARCH, which splits
+        # do_packagedata stamps via stamp-extra-info) does not remove and
+        # reinstall an already-installed manifest and its deployed files when
+        # the hash matches, while still replacing them when the hash changes.
+        self.append_config("""
+BBMULTICONFIG = "mc1 mc2"
+PACKAGE_CLASSES = "package_ipk"
+ALLOW_EMPTY:multiconfig-test-parse = "1"
+""")
+        self.write_config('MACHINE = "qemux86"\n', 'mc1')
+        self.write_config('MACHINE = "qemux86copy"\n', 'mc2')
+
+        bitbake("mc:mc1:multiconfig-test-parse -c cleansstate")
+        bitbake("mc:mc1:multiconfig-test-parse -c package_write_ipk")
+
+        bb_vars = get_bb_vars(['SSTATE_MANIFESTS', 'SSTATE_PKGARCH'], 'mc:mc1:multiconfig-test-parse')
+        manifest = os.path.join(
+            bb_vars['SSTATE_MANIFESTS'],
+            'manifest-%s-multiconfig-test-parse.package_write_ipk' % bb_vars['SSTATE_PKGARCH']
+        )
+        self.assertTrue(os.path.exists(manifest), "Expected manifest %s to exist" % manifest)
+
+        with open(manifest, "r") as f:
+            ipks = [line.strip() for line in f if line.strip().endswith(".ipk")]
+        self.assertTrue(ipks, "Expected at least one .ipk in manifest %s" % manifest)
+        ipk_path = ipks[0]
+        self.assertTrue(os.path.exists(ipk_path), "Expected deployed ipk %s to exist" % ipk_path)
+
+        # Hold open file descriptors across the second multiconfig's setscene
+        # task so unlinking+recreating cannot reuse the same inode.
+        with open(manifest, "rb") as mf, open(ipk_path, "rb") as pf:
+            mf_stat = os.fstat(mf.fileno())
+            pf_stat = os.fstat(pf.fileno())
+
+            bitbake("mc:mc2:multiconfig-test-parse -c package_write_ipk")
+
+            self.assertGreater(os.fstat(mf.fileno()).st_nlink, 0,
+                               "Manifest %s was unlinked during matching setscene task" % manifest)
+            self.assertEqual(mf_stat.st_ino, os.stat(manifest).st_ino,
+                             "Manifest %s was replaced during matching setscene task" % manifest)
+            self.assertGreater(os.fstat(pf.fileno()).st_nlink, 0,
+                               "Deployed file %s was unlinked during matching setscene task" % ipk_path)
+            self.assertEqual(pf_stat.st_ino, os.stat(ipk_path).st_ino,
+                             "Deployed file %s was replaced during matching setscene task" % ipk_path)
+
+        # Now change PR so a different hash is staged, then switch back to r0
+        # (from sstate) and verify setscene still replaces the stale manifest.
+        pr_override = 'PR:pn-multiconfig-test-parse = "r1"\n'
+        self.append_config(pr_override)
+        bitbake("mc:mc1:multiconfig-test-parse -c package_write_ipk")
+        with open(manifest, "r") as f:
+            r1_ipks = [line.strip() for line in f if line.strip().endswith(".ipk")]
+        self.assertTrue(any("_1.0-r1_" in p for p in r1_ipks),
+                        "Expected r1 ipk in manifest, got %s" % r1_ipks)
+
+        self.remove_config(pr_override)
+        with open(manifest, "rb") as mf:
+            bitbake("mc:mc1:multiconfig-test-parse -c package_write_ipk")
+            self.assertEqual(os.fstat(mf.fileno()).st_nlink, 0,
+                             "Stale manifest %s should have been replaced when hash changed" % manifest)
+        with open(manifest, "r") as f:
+            r0_ipks = [line.strip() for line in f if line.strip().endswith(".ipk")]
+        self.assertTrue(any("_1.0-r0_" in p for p in r0_ipks),
+                        "Expected r0 ipk restored in manifest, got %s" % r0_ipks)
+
 class SStateCreation(SStateBase):
     def test_sstate_creation_distro_specific(self):
         self.run_test_sstate_creation(['binutils-cross-'+ self.tune_arch, 'binutils-native'], hostdistro_specific=True)
-- 
2.56.1.987.g2ec0ab4260-goog

