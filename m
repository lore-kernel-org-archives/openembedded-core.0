Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17992.1795980094622364147
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=XvCCeC59;
 spf=pass (domain: konsulko.com, ip: 209.85.214.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f01f296937so71723395ad.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980094; x=1796584894; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E8IlLN+0cwVfUFGXvmnTT9DkD0QY6cqboWGxGEqPzrU=;
        b=XvCCeC59IUd5pF5vNW9e3mWv4Z8eLJNGbrCJl7MkOAI+WhCdRnNj+/sYXW21DAVZIl
         /vjFoez/K2kOHUaPW5nt/04SuXm2aabgkB5H5/HhKxNpQSUvHnPD413tGSB8VNVs7W57
         FsK8O3ky702AFkWbrEPKdT1uWsh+KQIZnnzsA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980094; x=1796584894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E8IlLN+0cwVfUFGXvmnTT9DkD0QY6cqboWGxGEqPzrU=;
        b=DMFAfv/znIWW00OZFg6WDTRyeZxTmBKGPrYYYEvipImNj2exeT5nLFq/8NW1RQobb6
         8qYElQgrYGcH8RJHG+jW5hbZHLsm4POpwLHyNFTyVHqzVmVQeAm8RNJo3K561EKBS5Tc
         HTJcoaQ1yk6MRdSxDIw8bTaw2Qpxgsb6w8F1aCj9ythTS5v/emUHeCpuoL8DD4I1tO+D
         qKhl2tqz/kJMfzyMrYlOymd2yAGPePdSssslbdzQ0B3cs2SVrd9ShglUPRl7l/didExE
         SQ1EsL95kza03m/WPYWg5AxLgAZK3BOhT6EB+MR4Fv5DAIXk9MUqXle2zTSu5P4GIOUZ
         F9+Q==
X-Gm-Message-State: APuU4Z/C01IbhANBoIQlF0SUDUCsVShQMkFK78JyFyokr2jGilrCVi5V
	IGrR0xb5qd4+NYbI8i1BP2dL5l8HnxpKcHOSAoA5U+BbRGo41ap4X7b/9IGWLwsSZGjyd7YprlO
	JCWfns50=
X-Gm-Gg: AZFdTZeD83Nx92rVCeP36rtkoO6WZTlPtIdlUNkvXVlzo7fMFJ/C7Wi163QjKwGYD/8
	S+fNzSk2ASoMHG4eg3ntY3zH66zlau4dFof0vvNSqGrcdnoKfOWG5HBnBihmdms67XpAzw56V7+
	T0yRKNne5RK26FHUlzifT+BqChGu5Z5dmHBO+5O3mbyoYsyHlEmDGg7X2zzlWdzt+XBFuLJQ/Aa
	BDtnhXpZKDIk8RJP3+bn29jUrAOUKZ1WiBUpSw2CqtKtZ8eL9HeujvyyNkQgGIc8q6XV/QoLtt1
	VTYZ1qu5g+T3hAFPhXjLQzaGJEb4lNjqj75nP0l/3sLLCfWaisdfE59r8TeubAqgj8aOHZPYnid
	vKSGUln0UkmBiU2Q4lwxjEMn+QRGscIvaq5PqYJple90Hl5DSL/8SgaoV9xINmG6qYbLLLEaRlJ
	6lvHHkRaqHZ3XGef+CduByjOtvXrfagcaVqHAkJh/kQM7LfqGw2X7BMtLqpJBcBI9ANSRxAesE2
	DdYrRAA7zJJCELte06OlcC4m5l83MUEIjvwMtrDlAA9b2oEEXv0yxRXAsNDjun1vOxCfrAUX2+F
	jh6OB3njHxahwm1TjgHPchpcJv28QRcomGEmYe2Xv5Fv513Ouy+iD2gVffbdLMvow6Gxo06Fysj
	UcWZOD+mUUqnNnAu0F2hOaBxvxPUkMujgvYMUtZfCUPGsARlSqfhphTxoWUDWhB5Vxw==
X-Received: by 2002:a17:902:e551:b0:2d7:107c:917b with SMTP id d9443c01a7336-2f03ee6f09dmr350600505ad.0.1795980093764;
        Sun, 29 Nov 2026 11:21:33 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f12028dsm148906635ad.60.2026.11.29.11.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:33 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 05/11] python3-roman-numerals: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:21:08 -0800
Message-ID: <20261129192114.12997-6-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251540
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. The same
change is proposed upstream.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 25 +++++++++++++++++++
 .../python/python3-roman-numerals_4.1.0.bb    |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-roman-numerals/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta/recipes-devtools/python/python3-roman-numerals/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-roman-numerals/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..41851f20c9
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-roman-numerals/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,25 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Submitted [https://github.com/AA-Turner/roman-numerals/pull/124]
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index 26aadb1..09e4993 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -3,7 +3,7 @@
+ # Use flit as a build backend (https://flit.pypa.io/)
+ # Build with (https://build.pypa.io/)
+ [build-system]
+-requires = ["flit_core>=3.12,<4"]
++requires = ["flit_core>=3.12,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ # Project metadata
diff --git a/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb b/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb
index d7aaea006a..25df9c6d4f 100644
--- a/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb
+++ b/meta/recipes-devtools/python/python3-roman-numerals_4.1.0.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://github.com/AA-Turner/roman-numerals/"
 LICENSE = "0BSD AND CC0-1.0"
 LIC_FILES_CHKSUM = "file://LICENCE.rst;md5=bfcc8b16e42929aafeb9d414360bc2fd"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "1af8b147eb1405d5839e78aeb93131690495fe9da5c91856cb33ad55a7f1e5b2"
 
 inherit pypi python_flit_core
-- 
2.47.3

