Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19397.1797702978262113288
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Gxs3K5OX;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so17378335e9.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702977; x=1798307777; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9uJIXilfXDx7PbfX+bN0J6z068HOQ/9jMqhGHukshV0=;
        b=Gxs3K5OXnzW/zpME9Y+JvwdufrgXLLDz95AHJ544zYhMWctp1+X1Boq0bzmxqdwp/o
         mEulcSRIV9qHu+wCf8ebuQEditGym/tL7zP8/PgIyIjXUBY60WJqrJ8Y0M+w++qJ9tRX
         qoEqvPZVDtTQ9npIRRo20dUDRj6HKZfWsf77toxYrmCBrucu+p77YEMWH4azfJWSJ5a9
         VvMxFCnIPd/hvmi/aUl7PFlJfZ+PvTBO0FsEkZ37LTIslrJXwi8Jj2lt0l5cwXoYyDib
         amJIfyKwKV4GWcAIt/R6PQHbcsaXwx5O1k/7X6GagzvMwkIChuT+x298p4LenxIuBpju
         5fiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702977; x=1798307777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9uJIXilfXDx7PbfX+bN0J6z068HOQ/9jMqhGHukshV0=;
        b=gyF/+4hMO/bmo1hR9AErkBRJyrupmBsJbRITiRu5tMp5/9sfxjdqxUrkHEZyEBpvIH
         dIDxctzbaumlGPq3/XFOFV0D4GCmDn1PDUKA6EO4ZZEZftRW6bOsRd4vcGQTHKHj4QjI
         oQp1QCGWN22EFgTr1MA3In5BFiw39KEI3nnPFG/QulA5wUDlWo9nWr3nh9RKXKEVl1UQ
         L044/QB5DWP87NgDZDjS4T818LMxBivs44aeJ+lAy5Jy7/4bzvFCu+ZhIfT+n+uwwZRY
         WKep5BbOeRUNGxFNd2xImD7syV65jJsys0LgDHB6LSOj0euqDxK66ihaTu4wycm98ua3
         VDhw==
X-Gm-Message-State: AB4q+uF7ly9Drigvxb81oP7yImFzeRwDbMeUw55qUr3IwjJP/owWoCUO
	fyS2VX5dYrBIQOxpBi1uiPzIaPtaBJL+uH83KU8smueqSRmvJfs2TCx0Ukd5CUuA6N6SLEgPK3C
	qZKeOGjQ=
X-Gm-Gg: AZFdTZduJBR/nv3/zxjYwPy3FN1W7ZEpxWk+9u3K78dfOXfzmC2pJU9kAZhLwm8Hat0
	SeMFvStm1JrtcI/VUrLL6Ers8QZYkt4LHxUsh0kKmZdwgLnZrZFAMOreNPDqWsYWOYXxYOvhF7x
	9Sms/w/uZI3e6WPtPv9u8Ryhu8+m3BNMS9lWStEm9BukwkI8N9AWqt6Z5ueon3yV+vg5zqK8dDs
	a68chJcOODj8IWvwfRU0FjrS5L/ALrWrn8jmlEEZHGCSL6JvgKAIRLI2lqq6JRXCDkhLJs8YwDL
	+W2qAsA5O7j9EtB3YWGbKN6hldeqrBAkATkURAsxk2BRk9TXCuHiCW5c2/GLFxhtDAhy1vYvYjz
	cjIlNYfomZT1ONxj33wVkhsLUS5lxXfkMdAedhO2tOjrFBOm67FDwOVkRdtP7kJAzDfFHdyq/iK
	+dy/cneFY/ewQhuhTugnd67s5Y5RD05hJpMvyk5iTyMTz5AAWZcAaA27KhgKl0xXRTJIRFu7RH3
	wmg9ohT2Pdd77fTqcT5Nxox/yg8EjYyK+U1hLhxXS5c/LRfxmUTxjO/X8oTSq6GTj/BZD2M1Br1
	piFIgk/4Wd0l2JZn7Xlmwi06Mn+xX5mk5DU2gBaO9tp1U1p59yDH5mT5DQTrxbdATwx73wogxqh
	rNpFNGJdN/9dSRhJR2Tx01uFTsP8em6XIYSLT2B8gLD3enHJKgHEYpnRaAsPfHPhcQ3exPyQ=
X-Received: by 2002:a05:600c:6610:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdb28c2ac3mr41095835e9.35.1797702976743;
        Sat, 19 Dec 2026 09:56:16 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.16
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:16 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 19/25] oeqa/selftest: Add tests for source download enrichment
Date: Sat, 19 Dec 2026 18:54:22 +0100
Message-ID: <6374fa41a9cf86834ace2dc38343ed566a8e55eb.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253401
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
