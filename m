Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17993.1795980099117558174
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=pI6+RUWV;
 spf=pass (domain: konsulko.com, ip: 209.85.210.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a06e79e152so4607949b3a.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980098; x=1796584898; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cVYwNO8ZJaJF8k2YAPHT0VhxEW8qFeAv3gjXE2BkA4g=;
        b=pI6+RUWVUbxhLDm7BQP8057xuWIhBH0Rr4wcpLBXK0wbE1CA1W4tcwvsaWrZVe4B2s
         E1WLlWMSfes/isyURJWNGS/Df6gkbjyny7JfdQ5PnLBJTz+3ciItio/94h/ieyt9cGd2
         mgXC+I91tP4oOdr5jXgaJPiqvWdOs06FS7SIw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980098; x=1796584898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cVYwNO8ZJaJF8k2YAPHT0VhxEW8qFeAv3gjXE2BkA4g=;
        b=MvRSMIJUkPKJ5e/RSZkE2smJDv2vj/wtpAeRf+VN5uRHPPYPorOMvUxuKKn9s8l8Dz
         QSmqtyD/rGQsclDhRGa4vrszPk01X+ohhDbfRj07jj1xOmSQP1wpNtz9PtkYlP9gGPzh
         aBZ+JvYUhLcNCLgFkx9l1LdR6N4dLqs4JQfjKZVF/5ogcoHdghJyVYeduZggQBA552vN
         lyYajpcQ/2a31mEo/VSvDhrk2fFxBN6zNwdt8n6Z12AaGiwJNkCYvhOTaB+UrlCKyX3s
         12Wn2fM9JJtPsDZU35yOp5WlLaqA1N0lc2RmR/fnlO9fKiOXbr+MAAO0Y6MgUsWkgXTZ
         J8mQ==
X-Gm-Message-State: APuU4Z8Y5YRa6bpJK6RfSJYuEscQh6hgz1AyOprOZDjfcQZ2fEmsO+R/
	VEy36yKF6BetppyMfa/JyQ5+515j6x44buXl4sz+/gEB7llxX+TF+kZcCwbKX/PaCT3V4Fe2rZ0
	XIu0fCnk=
X-Gm-Gg: AZFdTZcZm9gxpTpFgOJSafbHJkEZXaN6Mu7REgGs/oBF/jFKqzi4kiofhGtM4ZiFjAI
	aaqfS8mANyy7VA286ahC4CkF4k/9kt24BJUzXZXFctp1UVT74zkuLndvTMenPB5kw/OmVtpHchM
	rM1Bv5JTpjTcIsJBNA0aGXH7MW5LWBa8r8BjySw5CMMjrmK7RJ46IyOqowaj0KL6r9NUk3eekAc
	dUKOOPilJtmqx69va0UksijmTsqIap6Tq0oHZ7FxssINRP3sQgc+keulgCVKGWyZ/xyFJAiGpq7
	0sbbju8e6zQDqQy6w3rsXW1cNXMlqxTJ49MQbcyz6M+dJ5HnYSC4Wv4GHI8Ef3RKJFULtGWvf6D
	HUEko/rRKrUD2UlXlBVyHfllnoKyOBTO9jb3CjW0REHrR2i2GFu5pQo8qHK/N0jW2kCuSAabPnR
	i9yGZQDip8WpDv4V2F4LAbAuuUP6NxahcZFKoZP28SxQEi4lZ4uIRFxhh1WxxEyDIueWT51bYzU
	U4Hi1GHfo8IVn3xm2wI+FspabzbpeasOXBzRFWz9WEC0UFGeDwVh7uombqqpdhmdzWlT7RwvJ+v
	noK20TPXUtLmDvDZZR3UBImLWeKxk340vKCyR7VYtNSdW9+GojvNUiCJzv8lOJxcmi2Woo6JK1Q
	7e9UGKLRptpxhYHzt4fYku0Q9IB3BBV5WKtP2Rj6JiGKJZJ+ujTaHDKSqtlFYDjhY4w==
X-Received: by 2002:a05:6a20:c6cd:b0:3eb:5524:af6b with SMTP id adf61e73a8af0-4014a27f0ddmr29277905637.3.1795980098448;
        Sun, 29 Nov 2026 11:21:38 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfa0sm16030585b3a.48.2026.11.29.11.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:38 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 07/11] python3-typing-extensions: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:21:10 -0800
Message-ID: <20261129192114.12997-8-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251542
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. This
backports the upstream change.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...ng-this-package-with-flit-core-4-787.patch | 19 +++++++++++++++++++
 .../python3-typing-extensions_4.16.0.bb       |  1 +
 2 files changed, 20 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-typing-extensions/0001-Allow-building-this-package-with-flit-core-4-787.patch

diff --git a/meta/recipes-devtools/python/python3-typing-extensions/0001-Allow-building-this-package-with-flit-core-4-787.patch b/meta/recipes-devtools/python/python3-typing-extensions/0001-Allow-building-this-package-with-flit-core-4-787.patch
new file mode 100644
index 0000000000..1b2d0d5252
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-typing-extensions/0001-Allow-building-this-package-with-flit-core-4-787.patch
@@ -0,0 +1,19 @@
+From: =?UTF-8?q?Miro=20Hron=C4=8Dok?= <miro@hroncok.cz>
+Date: Mon, 24 Aug 2026 18:40:42 +0200
+Subject: [PATCH] Allow building this package with flit-core 4 (#787)
+
+Upstream-Status: Backport [https://github.com/python/typing_extensions/commit/996d4d71b18eee56c53dde6a609dea188bb26a96]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index f8a4c45..473079e 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,6 +1,6 @@
+ # Build system requirements.
+ [build-system]
+-requires = ["flit_core >=3.11,<4"]
++requires = ["flit_core >=3.11,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ # Project metadata
diff --git a/meta/recipes-devtools/python/python3-typing-extensions_4.16.0.bb b/meta/recipes-devtools/python/python3-typing-extensions_4.16.0.bb
index 1e11251f5b..da2253cb20 100644
--- a/meta/recipes-devtools/python/python3-typing-extensions_4.16.0.bb
+++ b/meta/recipes-devtools/python/python3-typing-extensions_4.16.0.bb
@@ -12,6 +12,7 @@ SECTIONS = "libs"
 LICENSE = "PSF-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=fcf6b249c2641540219a727f35d8d2c2"
 
+SRC_URI += "file://0001-Allow-building-this-package-with-flit-core-4-787.patch"
 SRC_URI[sha256sum] = "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
 
 inherit pypi python_flit_core
-- 
2.47.3

