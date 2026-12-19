Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19391.1797702975067908341
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=J4+dA5hg;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so29319205e9.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702974; x=1798307774; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A9bbAfcxEcYONfifejgA7+whD8DOjexhAaT2BMbxxTs=;
        b=J4+dA5hgO2hIxrOGhzz79vLpZJir05jR1vmvTgdit1LfXny6moa+8cwcZm7wjPmC5u
         mKG90utVo28FIU4awNXhIjLD8jtGWZzAEAYy4ApFStU1nUE3rvWmmrFTFjUD8JtZ2CIn
         AKbz3+BjWKsfSCyLShEL+cb6wG9UxcMuTuVI8UDYZH6zLR7CEYWfHetzJOZQzslDWAX1
         POZ4PrKxs50AH+ZNZbO0pWLsKGVW1UmTXldZBBsp2WLASoi6UStecsZ5ehWOXk3bR7uo
         CEUI4S+TPHs6qQxpn5PBnTk7LAX3RV2PUrwsEPizAJzXsRW8/0GCY3clP8KMT6xgvlO0
         TMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702974; x=1798307774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=A9bbAfcxEcYONfifejgA7+whD8DOjexhAaT2BMbxxTs=;
        b=01CNO5ERxibQhrcDQaFMSw8LbtPVLMDt6COHom9thUDgdsYg6gxFyYL85a4MaZTpQC
         4KuCuhLpsLJ07RpMHPjptnT0pInlmdgVj9ZtTYqQ7xX/ZkDdIYJrmyzE9CGzHTRBxXjG
         TV8wPtykDupqYFcsgjLtSq2Fz/086u1AVE3qFFzNwsO0vGTwPKDFemKIY0OoZ8w5rQwi
         7oh4me9vwBWkuelfTIeDApldzzMhSFb5r49Jj4rc+J2qPZAtlU1ltYMMems8dfH02rWS
         WJkvegDiajE3SlH6g7oP2sBEpGVf/1SQF7BkjvKtHCIVNfoUFrykz5QYenHkj/OULxbH
         u6LA==
X-Gm-Message-State: AB4q+uGAEWQzyYv9fF9DuLyyL7laXIrlR0se2ETfRnJ07spSJ3sqmd5K
	bZUpMsfPKh2cRzjirF/HkJtdu95sbkjHVUZfjL8Jig2pt9iRc0JeXNpPyAFbklbUd6AbpTlRXuF
	4mNdHJSU=
X-Gm-Gg: AZFdTZfD82wJ4dGts2X8Zzd5Q3yHD+SjY1RH0H4IJo69CQVy+S3GJQb0q6aYhhNOinH
	1XeR25YCsUtN/lEnfkwFLgaAHOxPU1MIvm8Si2gREdOti7L0r6LptQfSU/vbZZSPeNB6wpWAQd4
	y2gQV52jl/jCnGZGlGqgSWzpwWz5Z/aB0M/oMbxFD73e7AAx7wsUnVwe9Jus7lRUVTiZI1PqmYc
	kJ1dJC5Ba2angXwvwIcSKu+Bf6MuRC75qBXymb47hTDh/iqnyEUN5TFCwkpQHZAIi14Zv/Y8ExT
	OLs2dnHV8l+5ErTy3nLw+m9fASYCXefihAOM4DdTh2ZZ8n/aGxZVfvVzvrpXxDDdQ7EoplPZCG4
	7BSovdfJEMLaNzrLtMsTIcLGwLtjTcC6ABI3MqkezIKYTp8A+f28Bt7d5N5OxaheC4woLC8NzVc
	syK/fuO9lEUPiB9NDZHJN6LP0KEoMz/2g6g0yKxchB7hYKj7LfYLrix/VRkTkVrQTM5KKqME81r
	h369zSYXHgciIRl77NxJPB48gckyjYFrh5b/oE/4C+IMsm64HjmWuRfxLvLyk6iK0qaX0sd4QFs
	qHtz1Zydm1RzBxnSehrl3k6mWWCusydZF63Ad/eQHj/J5bRrYNGxtq55q/pBnLqW0im7qfKzIQh
	XwWPZ2V38xkhopVUC4AUJbmg3sad7DHixfqko2C4U/e7wC/L3sw==
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr40890125e9.22.1797702973602;
        Sat, 19 Dec 2026 09:56:13 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.13
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:13 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 13/25] binutils: Patch for CVE-2026-90828
Date: Sat, 19 Dec 2026 18:54:16 +0100
Message-ID: <2b14dcc4ec91c33128e35d8b79bf38d927eca149.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253395
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

backport [3] fix mentioned in [2] for CVE [1]

References:
[1] https://nvd.nist.gov/vuln/detail/cve-2026-90828
[2] https://sourceware.org/bugzilla/show_bug.cgi?id=34450
[3] https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=123e4a5eab2db300b44288dcc1a29c903f9622f9

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 057105d757e2079c7bc602c113f15d0b396f764b)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../binutils/binutils-2.46.inc                |  1 +
 .../binutils/binutils/CVE-2026-90828.patch    | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch

diff --git a/meta/recipes-devtools/binutils/binutils-2.46.inc b/meta/recipes-devtools/binutils/binutils-2.46.inc
index 10a15f564a8..2f63c8d8a59 100644
--- a/meta/recipes-devtools/binutils/binutils-2.46.inc
+++ b/meta/recipes-devtools/binutils/binutils-2.46.inc
@@ -44,4 +44,5 @@ SRC_URI = "\
      file://CVE-2026-18220.patch \
      file://CVE-2026-3441_CVE-2026-3442.patch \
      file://CVE-2026-91781.patch \
+     file://CVE-2026-90828.patch \
 "
diff --git a/meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch b/meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch
new file mode 100644
index 00000000000..a84e1fb8472
--- /dev/null
+++ b/meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch
@@ -0,0 +1,29 @@
+From a8d25ed8b1ac9d8e47fcce90cb901bacf863074c Mon Sep 17 00:00:00 2001
+From: Alan Modra <amodra@gmail.com>
+Date: Tue, 22 Sep 2026 21:27:03 +0930
+Subject: [PATCH] PR 34450 SEGV in elf_orphan_compatible
+
+Don't trust that SHF_LINK_ORDER set means linked_to is non-NULL.
+
+	* ldelf.c (elf_orphan_compatible): Sanity check linked_to before
+	dereferencing.
+
+CVE: CVE-2026-90828
+Upstream-Status: Backport [https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=123e4a5eab2db300b44288dcc1a29c903f9622f9]
+Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+---
+ ld/ldelf.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/ld/ldelf.c b/ld/ldelf.c
+index 3d36e033b0c..50eb8d18799 100644
+--- a/ld/ldelf.c
++++ b/ld/ldelf.c
+@@ -2087,6 +2087,7 @@ elf_orphan_compatible (asection *in, asection *out)
+ 	  || ((elf_section_flags (in) & SHF_LINK_ORDER) != 0
+ 	      && (elf_section_flags (out) & SHF_LINK_ORDER) != 0
+ 	      && elf_linked_to_section (in) != NULL
++	      && elf_linked_to_section (out) != NULL
+ 	      && (elf_linked_to_section (in)->output_section
+ 		  != elf_linked_to_section (out)->output_section))
+ 	  || ((elf_section_flags (out) ^ elf_section_flags (in))
