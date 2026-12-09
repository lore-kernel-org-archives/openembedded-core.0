Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8374.1796855567076045029
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=JCQRo0Vk;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso372685e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855566; x=1797460366; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KcSloVwXY7nbYIuewGF4gwUN9CkU/QlsDwmyqAPmwKo=;
        b=JCQRo0VkoWbC99s3+9qInuUTAJN56xuMwhtsj351aLFcqN7peJFLflNSe0qlU8iUZB
         lTnmEPT+eLIXjI2cYahy8g7RYNdEUAY5tSvODWfMON6gA6eQ3yBo0IAEjkwGI8CKVYWh
         Mhv/pvf7GS4GDjJOeXqJqqbde9exg07yxuZGVjejqWeMtAG/rHW+o7X29Vm+l+DAkzYg
         r8F0AIg4kzNJCkkQ6yAMFG3x5B5S2f5FPHtgzJKEnT7KbdUx0rLS9VWaxTljH3ww1eZu
         JBZuopWBTjHPJS1upZ3IfHSkpWIgpy+y9HNqTe+nujZIhfoQCKU3ebDE4FKMQDKb9dfE
         ERiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855566; x=1797460366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KcSloVwXY7nbYIuewGF4gwUN9CkU/QlsDwmyqAPmwKo=;
        b=MnevOKv4OyKGkZ2lpRDD5cxzaIJO8SiFnvs/FXU2lfOLZceGRvgS03wyZ5yp5K8PZ5
         D+xyuugIjGjGIq0NmMiEba/4Pe3SisYpDLP4rP63lj1ycyTWkQ9v88CdxYCugzofBoXu
         E4GJBWCYovq/bH8LxUtuv/Wed4cUMx6Qgc907tewpw7zVr0XkUsp4y7EuZ3ONFE373zT
         Ec/9JarzROpYpt30YPdUOowKuKo1XaxV+dXRYk2g7xpuLyoEVSqaQzZvyg57Tf9TeNBu
         sKzmG0JYYywfBGFL3TRcXyqYaJNdMe3YD799quizbg/2YKIgHOdsmm7QFdMrVqC0GRws
         KIoQ==
X-Gm-Message-State: APuU4Z8ZLhPgcELFr8YibbelqKG/ywSzq2urHYl7293zk2e2fTKdwbfi
	m4uqf1OLnX8Q9UpGUtn7ztwn+niJ/rnuYWkEN5DCFX0rYIbyGm9ul/8mswDltQxqOB4j2HjFw+W
	4bwTfUXk=
X-Gm-Gg: AZFdTZc2wI53ahiR1Sz0c0E8vGaF75tA+rEjdur/s68MqmsLxfg8U0S7lsFzeCgn4zW
	NqwbjJC5HpCOeyQV+YPBXW0RdkYY0y3XRXp/QHZCPGOzdsmlxb2rqF4VWEy/D/fr25tzCdy+Xkp
	2BHzzQpYSMsiRZMHD1e9ekWG6pq2gUzDUgPMZcnLePBo5g0FU2w7Zsbz66qpR2h29kMZKjBteAx
	Tz7fDZ3Hwt/ONAW/TZ/NcUNjRaLXqfusSt8HMc1vlVLRUNBFd9Xu5k1bmBqryiodJJosuliZitE
	zbYhUjAWh05btYB4kkfJxAFQcehMzUdCoo6DPSSBqL5317+NZCHV9vNeHL4LYifOtvAsM9Ln/fe
	dcHpnuPcdVYTmLqa3JNogEoZPhOOtlwvvNBqna4nwJnOYkDbACJvN7rAW/FVyf/W1LOub4OO2Y6
	hOdmUVSgiCvkF8Itm/ZjB03CUzCGLO/FBQ+iEHmwPevvy/Qui0RH3UNTYFDftJXwF8bqzt6KslE
	g2qjIUawNNw8g5R1/ns93F6OxbFgJ1arZN+LHEs9mc5nb3R9qnYvP76q2E5+5W6mZt0JgM4wW82
	etkk6hnOsOFLX1hEF5dmqEg1s0qutUVp5RBq44M+gtcyCEAe83t1WmO3c4cufcchgWCdTjGPbo+
	e7uur7OVRSWC3coYRcXcYrMRseBcn
X-Received: by 2002:a05:600c:5489:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bc0ed3caf5mr80827445e9.30.1796855565612;
        Wed, 09 Dec 2026 14:32:45 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.45
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:45 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 15/76] oeqa/selftest: Add tests for source download enrichment
Date: Wed,  9 Dec 2026 23:31:16 +0100
Message-ID: <7265c046c48676d92afcd2e48a507a93809c1a6a.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252421
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

test_gitsm_source_version builds git-submodule-test, which uses gitsm,
and checks that its source download carries the SRCREV as version.

test_git_purl_mappings_rerun_create_spdx builds fastfloat twice, first
with the default mapping and then with github.com mapped to another
PURL type, and checks that the second SPDX carries the new PURL. Before
the enrichment became part of the task signature, the second build
restored the first SPDX from sstate.

Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 3ca309cbd38e7115705a9871c389b4641ec88c63)
Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oeqa/selftest/cases/spdx.py | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/spdx.py b/meta/lib/oeqa/selftest/cases/spdx.py
index 8285189382c..e65ab46f308 100644
--- a/meta/lib/oeqa/selftest/cases/spdx.py
+++ b/meta/lib/oeqa/selftest/cases/spdx.py
@@ -443,3 +443,50 @@ class SPDX30Check(SPDX3CheckBase, OESelftestTestCase):
                 r'\d',
                 f"Version '{version}' for package '{name}' should contain digits"
             )
+    def test_gitsm_source_version(self):
+        """Test that gitsm source downloads are enriched like git ones.
+
+        git-submodule-test is fetched with gitsm://, so its source download
+        must carry the SRCREV as version.
+        """
+        objset = self.check_recipe_spdx(
+            "git-submodule-test",
+            "{DEPLOY_DIR_SPDX}/{SSTATE_PKGARCH}/builds/build-git-submodule-test.spdx.json",
+        )
+
+        srcrev = get_bb_var("SRCREV", "git-submodule-test")
+        for pkg in objset.foreach_type(oe.spdx30.software_Package):
+            location = pkg.software_downloadLocation or ""
+            if location.startswith("git+https://git.yoctoproject.org/git-submodule-test"):
+                self.assertEqual(pkg.software_packageVersion, srcrev)
+                break
+        else:
+            self.fail("git-submodule-test gitsm source download not found")
+
+    def test_git_purl_mappings_rerun_create_spdx(self):
+        """Test that SPDX_GIT_PURL_MAPPINGS is part of the do_create_spdx signature.
+
+        fastfloat is fetched from github.com. Build it with the default
+        mapping, then map github.com to another PURL type: do_create_spdx
+        must run again instead of restoring the first result from sstate.
+        """
+        spdx_path = "{DEPLOY_DIR_SPDX}/{SSTATE_PKGARCH}/builds/build-fastfloat.spdx.json"
+        location_prefix = "git+https://github.com/fastfloat/fast_float"
+        srcrev = get_bb_var("SRCREV", "fastfloat")
+
+        def source_purl(objset):
+            for pkg in objset.foreach_type(oe.spdx30.software_Package):
+                if (pkg.software_downloadLocation or "").startswith(location_prefix):
+                    return pkg.software_packageUrl
+            self.fail("fastfloat git source download not found")
+
+        objset = self.check_recipe_spdx("fastfloat", spdx_path)
+        self.assertEqual(source_purl(objset), f"pkg:github/fastfloat/fast_float@{srcrev}")
+
+        objset = self.check_recipe_spdx(
+            "fastfloat",
+            spdx_path,
+            extraconf='SPDX_GIT_PURL_MAPPINGS = "github.com:pkg:selftest"\n',
+        )
+        self.assertEqual(source_purl(objset), f"pkg:selftest/fastfloat/fast_float@{srcrev}")
+
