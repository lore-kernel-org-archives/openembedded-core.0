Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51747.1797866416294720775
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:20:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qIP4v3Sj;
 spf=pass (domain: gmail.com, ip: 209.85.128.47, mailfrom: guifecha@gmail.com)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso15590525e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 07:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797866415; x=1798471215; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCVnQWDY8FeOWwbbjiVwDEJzRST3E8vXItgT1MYMxQY=;
        b=qIP4v3SjDqRSP8W6jtxV36TA6Ahw8LXTvs72aVnbKpunUWi800n2NJ+zqZdc1FmuNj
         U6aHFVTUq2wBxogAcRbQ/xwcKVANKIWoJAyO27ZP4uVYeEYAe6UbMJH+f+Ynr7lm5AzG
         eERdLmLk3Z/B6H6tp7u2WioXIuCDoYC5bFI1OdzHkzZJjpX0DRYHPbO03KQa1kyjk6D1
         c1nESDLPTSXXoR5uaybZDpP3UJtIAkYCJCNUOLsIULyOd04awm1Wc0R9F+XTCgb+o7Vg
         0w0xEJN9h4X+dxfgA6+CArNCM+WNQHpq1Jt9CUd6GHeMN6lsUrmRENtjPLzQIY7OZF74
         aDtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866415; x=1798471215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCVnQWDY8FeOWwbbjiVwDEJzRST3E8vXItgT1MYMxQY=;
        b=FpegclVhYjW4pPp8ER7P9uMS4Cdxz3l2r6MexVpIgjqcWi/6mb/EGyY42O5DFH4liI
         iTNlEthTSNQGwpI6bCoA4B31SYsrDj9qeR8/nL0Z+sURneLJiqtUFD0/wdnDgxsIC+j1
         bie2i6DhjaqvsmrPRykuHZ5X2IaR16Tz2jt1eYIV0rRFPWTbX5agbyMBCTuvqrKxrd/6
         ZzAfuUD9gPWecyNqk2BzrN3+iqKW/nxsr88H0p9ZkqUbXTtfkVVebVw1FWLofu4CILrb
         85kvDsYWWbsggtd2+xwDP4JpUJLoBF91MKCS1205lEjqG+Ix4g0wR14xWjxat0WYhvJx
         15bg==
X-Gm-Message-State: AB4q+uE6xGwZ8gni+n7XPqNoh2eZJ7P1CAgVIPhL/pim+G1oDWSlA3Td
	WMknIioCyzW+kY40S45VPvOs5ND6hItd3ax44E0XG2hLsW7r59eOHJLzo/QNp/Up
X-Gm-Gg: AZFdTZcQYSpfroGkvPj/we4D9bSv0eCCB+S8On691VBJDLjVeIUeznyg3b+idynTIex
	vOxjhFq9m5z29rWJe3SDJliRSND4HGWwICPzfsk7WzDU+WpbMw46M9yNY/XrCtOwPjiwX63WSUL
	rO+atU43pOCQ2yJCYbzMfJ/0rvYIitQzD+EQEwqBZLwXAc6sK7YfQHkTsWbSe2vu4faX1Su4Xgu
	0wY0kjMuCEd0ejWLPCVUtpO1Y1ZhQGONGsunEcSt21ra6q0jEazfik/HqtvXnxCPmDyfMBz5k9O
	Tn6OpIj4btvqdICT+FusuuNB6uSYZWPFYI0O1mW4tYeHgmqzN2c1SQYHZfoQ4bY6WTJB9SNuCT1
	CYV7CSm1YKHeZ/WMGMtxgM6Jd92py3eo6AdpGpKwToyZRG15GxXlkvElQWPg2nJa/zdWiFP46YT
	3M/1Xdo1vb+PU8f9MD++S2DN4zdNg/CgN0VxBpnWRu+orXIdBAnzS2vzLLBpzxwhWIpRB4kvAVa
	CO6y3CCI5B21y+RfF7MAZQ8pNFaXHvBAsZ4H88wVQ3uyVHrDzWBFps0vIWMUCQgYOi1ZgGSP3Ae
	CM4rNiXXQ8sFI8eJ/TmkCebSpvH0ftQ6aEfVrp6v4JoFgw+oyMfDkAHjfESmffIjWNVTr6LSC+C
	mCG5bwDLLAdPVOTT3DR9CvxZh1xxBTDE=
X-Received: by 2002:a05:600c:8411:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcc482724mr17895235e9.15.1797866414606;
        Mon, 21 Dec 2026 07:20:14 -0800 (PST)
Return-Path: <guifecha@gmail.com>
Received: from ctw-bre-004.bmw.criticaltechworks.com ([213.205.68.220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm12324201f8f.0.2026.12.21.07.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:20:14 -0800 (PST)
From: guilhermegssantos <guifecha@gmail.com>
X-Google-Original-From: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>,
	guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
Subject: [PATCH 1/2] insane: report crates listed more than once in SRC_URI
Date: Mon, 21 Dec 2026 15:20:04 +0000
Message-ID: <20261221152005.1011666-2-guilherme.gs.santos@ctw.bmwgroup.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221152005.1011666-1-guilherme.gs.santos@ctw.bmwgroup.com>
References: <20261221152005.1011666-1-guilherme.gs.santos@ctw.bmwgroup.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 15:20:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253484
Content-Type: text/plain; charset="utf-8"

From: Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>

The crate fetcher stores each crate as <name>-<version>.crate in DL_DIR,
whatever the registry. If SRC_URI lists one crate version from two
registries, only the first entry is fetched and the other is skipped. A
wrong registry can then go unnoticed while DL_DIR or a mirror holds the
file, and the fetch fails only on a clean host.

Extend the src-uri-bad check in do_recipe_qa to report any (name,
version) listed more than once in crate:// SRC_URI entries. It runs
before do_fetch, so the download cache cannot hide the problem.

Tested with python3-bcrypt and duplicate entries (before and after the
original, with and without the file in DL_DIR, with INSANE_SKIP), and
with "bitbake -c recipe_qa world" (no new issues).

Add a selftest, buildoptions.SanityOptionsTest.test_src_uri_duplicate_crate,
covering duplicates, distinct versions and INSANE_SKIP.

AI-Generated: Uses GitHub Copilot (Claude Sonnet 5.5)
AI-Generated: Uses OpenCode (Claude Opus 5.5)
Signed-off-by: Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>
Signed-off-by: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
---
meta-openembedded's uutils-coreutils fails this check: its crates.inc
merges Cargo.lock and fuzz/Cargo.lock. Patch 2/2 stops do_update_crates
from writing duplicates, and the regenerated crates.inc is sent
separately to openembedded-devel. The check could instead live in the
bitbake crate fetcher; happy to move it if preferred.

 meta/classes-global/insane.bbclass           | 19 ++++++++++++++
 meta/lib/oeqa/selftest/cases/buildoptions.py | 26 ++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/insane.bbclass
index e422728034..ccd20af64f 100644
--- a/meta/classes-global/insane.bbclass
+++ b/meta/classes-global/insane.bbclass
@@ -1628,6 +1628,25 @@ python do_recipe_qa() {
             if re.search(r"git(hu|la)b\.com/.+/.+/archive/.+", url) or "//codeload.github.com/" in url:
                 oe.qa.handle_error("src-uri-bad", "%s: SRC_URI uses unstable GitHub/GitLab archives, convert recipe to use git protocol" % pn, d)
 
+        # The crate fetcher stores each crate as <name>-<version>.crate in DL_DIR,
+        # regardless of the registry. If one (name, version) appears more than once,
+        # only one entry is ever fetched and a wrong registry can go unnoticed.
+        seen_crates = {}
+        for url in d.getVar("SRC_URI").split():
+            if not url.startswith("crate://"):
+                continue
+            (_, _, path, _, _, _) = bb.fetch.decodeurl(url)
+            parts = path.rstrip("/").split("/")
+            if len(parts) < 2:
+                continue
+            name, version = parts[-2:]
+            seen_crates.setdefault((name, version), []).append(url)
+
+        for (name, version), urls in seen_crates.items():
+            if len(urls) > 1:
+                oe.qa.handle_error("src-uri-bad", "%s: crate %s %s is in SRC_URI more than once: %s"
+                                   % (pn, name, version, " ".join(urls)), d)
+
     pn = d.getVar('PN')
     test_naming(pn, d)
     test_missing_metadata(pn, d)
diff --git a/meta/lib/oeqa/selftest/cases/buildoptions.py b/meta/lib/oeqa/selftest/cases/buildoptions.py
index 264fe09b95..1d5065ba1f 100644
--- a/meta/lib/oeqa/selftest/cases/buildoptions.py
+++ b/meta/lib/oeqa/selftest/cases/buildoptions.py
@@ -100,6 +100,32 @@ class SanityOptionsTest(OESelftestTestCase):
         line = self.getline(res, "QA Issue: xcursor-transparent-theme-dbg is listed in PACKAGES multiple times, this leads to packaging errors.")
         self.assertTrue(line and line.startswith("WARNING:"), msg=res.output)
 
+    def test_src_uri_duplicate_crate(self):
+        """Check do_recipe_qa reports the same crate version listed twice in SRC_URI."""
+        self.write_config("INHERIT:remove = \"report-error\"")
+
+        crate = "crate://crates.io/bcrypt/4.3.0"
+        other_registry = "crate://example.com/bcrypt/4.3.0"
+        other_version = "crate://crates.io/bcrypt/4.2.0"
+
+        def recipe_qa(srcuri, skip=""):
+            self.write_recipeinc('emptytest', 'SRC_URI = "%s"\nINSANE_SKIP = "%s"\n' % (srcuri, skip))
+            try:
+                return bitbake("-c recipe_qa emptytest", ignore_status=True)
+            finally:
+                self.delete_recipeinc('emptytest')
+
+        res = recipe_qa("%s %s" % (crate, other_registry))
+        self.assertNotEqual(res.status, 0, msg=res.output)
+        self.assertIn("QA Issue: emptytest: crate bcrypt 4.3.0 is in SRC_URI more than once", res.output)
+
+        res = recipe_qa("%s %s" % (crate, other_version))
+        self.assertEqual(res.status, 0, msg=res.output)
+        self.assertNotIn("is in SRC_URI more than once", res.output)
+
+        res = recipe_qa("%s %s" % (crate, other_registry), skip="src-uri-bad")
+        self.assertEqual(res.status, 0, msg=res.output)
+
     def test_layer_without_git_dir(self):
         """
         Summary:     Test that layer git revisions are displayed and do not fail without git repository
-- 
2.43.0

