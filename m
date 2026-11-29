Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18253.1795980102755839657
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=NtL4/3/G;
 spf=pass (domain: konsulko.com, ip: 209.85.210.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so6887700b3a.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980102; x=1796584902; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxlamtDSUWEmdQV5TMxpF/zTMomGqS2CMi7Xrye1vUo=;
        b=NtL4/3/GYiEZdZEPfYLuKKfcz5wK16kUf/UDazfY08H4ztmtPQ3r/qzOGQQS7wTHGk
         Jux62bI7o+YTh0e/2xCklqaj01TKahwWjyVLLluj27K6Qnx8fhHMDZVtU3qR0gIU3pzf
         RkQCmeY8uXHNDGajrlEllSm9SHD1/y5krt//8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980102; x=1796584902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FxlamtDSUWEmdQV5TMxpF/zTMomGqS2CMi7Xrye1vUo=;
        b=C7xY1z3llilyychAArYQZ0N3x0Swdm2rke/VITjIRVqR7plQyumkzkpZ7zbhf0kour
         9pfdkK2FDHmbGCosGNVNp+fxbuM0WqPoQposbXhdGE2zCD//4BnRHgeF6gDO7dL577YQ
         3AeThlpl0Kb7J0E3FpGkJAzWjXOjkEtZntNt6mwe1gGbYBcce+Jl1EBBgDCJEpDg84YS
         aVhzK2LRKzeAbaO/xvml+r2dhIhA512enF1Tr5g5LV6aDc/+/R5UxRvfPQ+dAhfooUFC
         uZ9z7o/QTP4mFrjssWptv/pv60W7j5K9ZciYEDZTBMsswDQvWBeEMlieNF5DyXfXzVMD
         kLdA==
X-Gm-Message-State: APuU4Z/lANCmwmWBA3Dg6qwW4PTdFisqhzHh6Dki102D30GIkMdNMV8D
	L8OnjhDk16YrLED+14lowptyeVs5WgWgF0/Kze0wnQE4S4twCh3sTR2rWoY422zZEzYCcc09PsZ
	I90wjI0g=
X-Gm-Gg: AZFdTZcp2RxYn9xVhwDJ1yTUUyh269sQAuU6Zmr/xgBY96PjCu2Af96m7Wpy/ogaNov
	w/sVa9wNCPUVJ66tkTw5pSTGEMr8oZpKwh/JDRneVEhhtdeTHV4R+T0hSincoScn0NEJXQMQmqH
	bKf+XgqyE6Yzyn/o266/hBvC0CJe3lRgERTCh/iwaC51dv9BwvQarzmqRkWk18vcYGyVcKUwJWj
	PX4hA9y8U2ajsvehxSYnbmkF4V5+A5WsiigYFBuO9sBBtN0NFyiysArXKMdsacnyV7m7TyPM+v8
	eflXZJAyfKwrLJdxU7Bq/yEaNUKomPQxpSOJhiFZIFt1GISBke5/wbrwhCOJOGL1oXyAWPxNcdG
	KFdm5M27kt5appeWcnKrno2K40Qa6bbkyymQNjGoFuxU3etCvj0YVe6kDhbwPhjTguD4RobXsgV
	FApCqaSf0YCwV7BkQKOiOn0oMtB+zrosqehV7MX5oGq2mVVfjMCMbfjFg8LhTVA03e1awWz/HUS
	Z8/lRox2DXLkZ2Evm+FEwxu3cuCLZgJKKuHMAR4zsnGqwfLq7VbtdoQylH+Ev9OfziYHBQFlF4h
	wZ7FY8hjP4aaxXRkmLhz5Qa/qNISvCGy8Sg6x0GcMDHjQSjO0d7kYZlwY9F4BdLyU5iS32MghDG
	qhZ6KuO4Thizis34nayqghxehQ7nzUA6VCGcQUj5ooBa6YGYLilLsnGD2pl4mxfE4W8XZmJJFC2
	NUei6nn9gWPPw=
X-Received: by 2002:a05:6a21:7d05:b0:3e2:13d6:812c with SMTP id adf61e73a8af0-4014c94a647mr32722000637.32.1795980102163;
        Sun, 29 Nov 2026 11:21:42 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce0ea2f49a2sm783957a12.0.2026.11.29.11.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:41 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 09/11] python3-sphinx-tags: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:21:12 -0800
Message-ID: <20261129192114.12997-10-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251544
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python/python3-sphinx-tags_0.4.bb         |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-sphinx-tags/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta/recipes-devtools/python/python3-sphinx-tags/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-sphinx-tags/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..bf8b4b734c
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-sphinx-tags/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,23 @@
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
+index a9fea10..b25d9f1 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core >=3.2,<4"]
++requires = ["flit_core >=3.2,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta/recipes-devtools/python/python3-sphinx-tags_0.4.bb b/meta/recipes-devtools/python/python3-sphinx-tags_0.4.bb
index fad627e64d..663f69384c 100644
--- a/meta/recipes-devtools/python/python3-sphinx-tags_0.4.bb
+++ b/meta/recipes-devtools/python/python3-sphinx-tags_0.4.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://sphinx-tags.readthedocs.io/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=05c148fce9144d129e885beada2a6c94"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "3065219bacf47567c706f2237d5665b22f3a5167367b4c4568bcda4371a5359d"
 
 inherit pypi python_flit_core
-- 
2.47.3

