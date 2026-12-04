Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16.1796411969887196161
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 11:19:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=RQWcJPjq;
 spf=pass (domain: konsulko.com, ip: 209.85.216.47, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so955928a91.1
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 11:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796411969; x=1797016769; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEFbx29yNLUeGwxK/cKm5L7Gy1avxlBG4X2LF0AT0sE=;
        b=RQWcJPjqYS5Y/edSZEW8C0jS+fdYnA03XXyOH/qsLErD826bs/sAg5KUtSBafnMAiQ
         VarS9Chtgedi/mNvg2oS5GldhYpJlmupl2pwWclWqLSM3eNBqd5sA5gXnpYwBmF8ErU2
         IoLbw2DV2jqi5t/ERrzYgVBkzs6l8kSGSm9Ng=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411969; x=1797016769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEFbx29yNLUeGwxK/cKm5L7Gy1avxlBG4X2LF0AT0sE=;
        b=IbOheCUg4TsKBur7c2A43Na0sd5fPfhIepYKXNncA9YwljX6Gca7LzbvXNiOfICfdK
         lBXTTLh8CIYS7rvHPbXI1O7L7Zewp4lwsh5TQ8/uY1I5AeJgGP3Fkgpj6PHk7MbKdTU7
         KnoA9NeqaRbbQtuot1U2xqNcpJaxqgt0oahHuyHmUvNtsaGF8ToXuFx3D4zB+LpIvmGu
         Ah2ShEYKVy+rsXxx9CQKayZfcA8nsFznKcKybEfpvSzaCYjxd7ILWOQS6qxFlkSadPjN
         FemJ6297o4qFPGX72iIEUAaFxe4nnTjnG3P5m4aWM7AOIiC21PWq7XjeDiWDKHSscqzi
         VejA==
X-Gm-Message-State: AB4q+uFnHUGL2YgYEuOMPeCrR7gyBnzuGrFIYV+9Lp0xJWpuLDi+Fsin
	xt6/hf8HfzeMg2IwQV0CvZI5foBrTSMCQde4TNWCwkivQ74kRS7sTKYsakvH0veoKYvgv/vrv72
	qInZD
X-Gm-Gg: AZFdTZcA4cLJOzVXgcs44uGaZbJz0tg/otKqCm93Vfqo6b88PlxhI73i1QOK+tiJVyS
	itqQStQxOxZX9DEZD9JV1nKjLNRvWmRnFoZBVDV8sDmZCSA/CCocZ/EZLDPHej/zT5Olxn3fpOP
	ys0yAWdaW4GkKZaSTT3Us7m67eIMUCs3jta92bzGETyLHD9IDWWzmyWkzPoYpOS7kwoK2b1PdRY
	Et2+q2JXv+bZd0jMbbnDRMx1bAQa0rRRePlquvBi5Kk0Ur6GFyfYO3a3kIglIdcW1MOkHw2+bgg
	g4xAIX25B5jnOZtsJZ1DUIxBUPZAC1zGc776Qvc5XHDG2QHrKoPlH5IrXmfObQfSaXMe3C4/9Z9
	uEjaAtEFpKA9eSJUdcuilXSWsvzZ8tfP14mSLUlTV0u3ZSS4eDI2XvQRMMdQaJjWQhr0+AB9EZD
	rsbhEBrzd6lGvPLfgLhmFsWFRsKAly99foCiiws00BgX0V0jfWMs9uuUoqcAbS9RuFOt5ZITh2g
	/JrtabLv8YiEkapRIDS2ZyWinFDDmC7kHw7ktAs1bu0MGPfRvi5ybxQ6yqsKvCyzME3VhyimjRG
	XWqv0k5TnwKSYNvbIZjiYVI2OGitdg+eOe24lCrXeyrRe97KUeMC41fMoNN3XlLy/1pU2ABuxLw
	Fwel3NeNW8ETopHY=
X-Received: by 2002:a17:90b:3845:b0:3ac:9669:8461 with SMTP id 98e67ed59e1d1-3b5cba74e48mr4448167a91.15.1796411969169;
        Fri, 04 Dec 2026 11:19:29 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:5eeb:9d70:b81f:8b6])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f109dbdsm2221406b3a.8.2026.12.04.11.19.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:19:28 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 2/7] python3-setuptools-rust: upgrade 1.13.0 -> 1.14.0
Date: Fri,  4 Dec 2026 11:17:19 -0800
Message-ID: <20261204191922.676542-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204191922.676542-1-tim.orling@konsulko.com>
References: <20261204191922.676542-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 19:19:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252093
Content-Type: text/plain; charset="utf-8"

Refresh the rustc_info.py patch, which applied with fuzz after upstream
changed the type hints. 1.14.0 drops Python 3.9 and requires
setuptools 83.0 or newer.

Changelog: https://github.com/PyO3/setuptools-rust/blob/v1.14.0/CHANGELOG.md

Built for target and native, and used to build python3-bcrypt and
python3-cryptography.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
Test results:
No ptest. Built for target and native; python3-bcrypt and
python3-cryptography build with it and their ptests pass.

 ...tuptools_rust-rustc_info.py-do-not-add-unstable-op.patch | 6 +++---
 ...ols-rust_1.13.0.bb => python3-setuptools-rust_1.14.0.bb} | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-devtools/python/{python3-setuptools-rust_1.13.0.bb => python3-setuptools-rust_1.14.0.bb} (90%)

diff --git a/meta/recipes-devtools/python/python3-setuptools-rust/0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch b/meta/recipes-devtools/python/python3-setuptools-rust/0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch
index 313e7454c1..015e58c893 100644
--- a/meta/recipes-devtools/python/python3-setuptools-rust/0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch
+++ b/meta/recipes-devtools/python/python3-setuptools-rust/0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch
@@ -30,11 +30,11 @@ Signed-off-by: Alexander Kanavin <alex@linutronix.de>
  1 file changed, 2 deletions(-)
 
 diff --git a/setuptools_rust/rustc_info.py b/setuptools_rust/rustc_info.py
-index ad37249..f470e04 100644
+index 326746c..b348358 100644
 --- a/setuptools_rust/rustc_info.py
 +++ b/setuptools_rust/rustc_info.py
-@@ -68,8 +68,6 @@ def get_rustc_cfgs(target_triple: Optional[str], env: Env) -> RustCfgs:
- def get_rust_target_info(target_triple: Optional[str], env: Env) -> List[str]:
+@@ -69,8 +69,6 @@ def get_rustc_cfgs(target_triple: str | None, env: Env) -> RustCfgs:
+ def get_rust_target_info(target_triple: str | None, env: Env) -> list[str]:
      cmd = ["rustc", "--print", "cfg"]
      if target_triple:
 -        if _is_custom_target(target_triple):
diff --git a/meta/recipes-devtools/python/python3-setuptools-rust_1.13.0.bb b/meta/recipes-devtools/python/python3-setuptools-rust_1.14.0.bb
similarity index 90%
rename from meta/recipes-devtools/python/python3-setuptools-rust_1.13.0.bb
rename to meta/recipes-devtools/python/python3-setuptools-rust_1.14.0.bb
index f07533793c..549dd8cf65 100644
--- a/meta/recipes-devtools/python/python3-setuptools-rust_1.13.0.bb
+++ b/meta/recipes-devtools/python/python3-setuptools-rust_1.14.0.bb
@@ -10,7 +10,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=011cd92e702dd9e6b1a26157b6fd53f5"
 
 SRC_URI += "file://0001-setuptools_rust-rustc_info.py-do-not-add-unstable-op.patch"
-SRC_URI[sha256sum] = "f2afcf4baeee689910ce49cfa8aad4e08cce72f417449bcc32891b8664fdc726"
+SRC_URI[sha256sum] = "506bcfa4431dfdc864b669e254c5573e309adce30802b2c41a736804d0450135"
 
 inherit cargo pypi python_setuptools_build_meta
 
-- 
2.47.3

