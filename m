Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18249.1795980090929385101
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Tj3VCQNG;
 spf=pass (domain: konsulko.com, ip: 209.85.216.49, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so312483a91.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980090; x=1796584890; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cl1Fna7aycFeHZN2rT2hhGQ3TJTIRVgsgTeEswvrPZE=;
        b=Tj3VCQNGt2QarOWZu2yag2oAM+adNzIHYhjQ+NS0HIubR7PF4TzH2xZ6x4B+LRSWAM
         qlRY/G562BHSw4qzoVqEqPMkyIL9NsdVMc2j4RNVQx5vOSKFimmgk83lX4XN8G4bDeGa
         dZBAp+QaXZqXL0bXQUqhNcYGTmwrOcDWDP4AY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980090; x=1796584890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cl1Fna7aycFeHZN2rT2hhGQ3TJTIRVgsgTeEswvrPZE=;
        b=FIb5FCxo6N6DbdGp3kQiyBaaMRxznBKAESAourv+gXihvjkL7SGXT/AyTUbecxIIGL
         wCSB7lyDN5rYiPW6Hpm5FMk5XZ8kb6LivaxZd638+uUW4IKbYHKNjPurMEdU9aGukhD+
         5Cw8sPKxdjvd3WCjHnrl7KL+msDqYlKMdVPfD75RXsgHhS/hhJ82UMJajrDIhGiH7hIW
         gsWWyOgiEmF2VOLTZwIIvftvevnMwxgiABAfyp+BVgzrBzMdPbBqYE+WgiZGaFgLUKKc
         l8dOvCqdbIa0SERFJ0xagXIAziAHsJut8FckvQZhssRXH/fpTdCB2G4lNutLi6/vLua5
         onJg==
X-Gm-Message-State: APuU4Z+RNtmvQH7Ai3d4UlX8tc4yKlgb3gVZguKYzvu4Ru4CVq0OTvza
	4DoHWeF1b6U+ZDpZsBdcvSbycWGAOuEdN6HCFeNU45eujV+OiBdnRYddLAroykjcPMD/12ELyXe
	D+iQH
X-Gm-Gg: AZFdTZd9zb8bZD6kwWhqIemGIKcm5AVN0EAP2+vbEQeH14rtExm3uFJ0uRvKwJiDzug
	z6KKcuTTQxfaVJavnL6JhRTlgGyym3nCEskd9heJR2gBdVZBfVXQJjAAd7diNKNq/+0R9DafiL9
	zBIzgT2uU0hgMLEzQUZ8eg63syGiKZqbZa60Eq7IwlwSieYe7w4rS15Gsd0jYuiJN8Zm3EDmdhf
	eULFObZtRhIByyCJVzuHECiEoQkAfyO2y6xqFmiWLYvOkM3uJysfy7Nh/2NvR6jVhf4iXgNgLjN
	Pu5m1r/VZAIx242jEGUQVp7CLJ0xOe/wo78wRiYuvnZD1OxUZDJQq+BIzvKCC1iXsHwom0/YSRM
	Kbv3pTd+Wb9eC1xHDwPBUVsk2l8/4vcNwzwY6MBWlIGbp7ZbzRz9hxYWS4Gk91rJEaresKNmerj
	0ejm6dRPNgj22Gzhy8Z6zp5/HD5njzZSVPgJIrLE9lg+QqF3cazWclfxRRGdmvNJXkT2N5CDRi5
	TrJG8YJM93uHCBnANp2az5J4YuZd9wqw+IPTJ9aQoFzHf4SGwICdRX2SqoBFdNDoFNli9m2KT+l
	9LDNEtpXPBj5goGWEGx9Pr6s4z7kwGNtdKMP0LgavjjRbj50+RV7nMUqmV5bOARVzAGKiAECOqT
	TC1xyM/gekmhMWDo5xQYwZoikjFRAf6+SQrUyfitA/WUBDOwYAdoH4vcSxRvpG7CLIA==
X-Received: by 2002:a17:90a:d2cf:b0:3aa:f2c4:12e9 with SMTP id 98e67ed59e1d1-3b41c7c22b4mr28211803a91.3.1795980089282;
        Sun, 29 Nov 2026 11:21:29 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm50347144a91.1.2026.11.29.11.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:28 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 03/11] python3-docutils: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:21:06 -0800
Message-ID: <20261129192114.12997-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251538
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 25 +++++++++++++++++++
 .../python/python3-docutils_0.23.bb           |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..132a55d73a
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,25 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 7827ebc..69e6296 100755
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -3,7 +3,7 @@
+ # Use flit as a build backend (https://flit.pypa.io/)
+ # Build with (https://build.pypa.io/)
+ [build-system]
+-requires = ["flit_core>=3.11,<4"]
++requires = ["flit_core>=3.11,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ # Project metadata
diff --git a/meta/recipes-devtools/python/python3-docutils_0.23.bb b/meta/recipes-devtools/python/python3-docutils_0.23.bb
index 27ed6c5514..4b4356fa40 100644
--- a/meta/recipes-devtools/python/python3-docutils_0.23.bb
+++ b/meta/recipes-devtools/python/python3-docutils_0.23.bb
@@ -4,6 +4,7 @@ SECTION = "devel/python"
 LICENSE = "BSD-2-Clause AND CC0-1.0 AND GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING.rst;md5=ce467b04b35c7ac3429b6908fc8b318e"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "746f5060322511280a1e50eb76846ed6bf2342984b2ac04dc42caa1a8d78799e"
 
 inherit pypi python_flit_core
-- 
2.47.3

