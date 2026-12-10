Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4237.1796933727866517181
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X1aUmv1f;
 spf=pass (domain: gmail.com, ip: 209.85.128.48, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so41455e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933726; x=1797538526; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1/hRJwz3v+az1W3PFZwQ2I51KDtVRvR+FhVEZ6BGoc=;
        b=X1aUmv1fzOaFbriyAgjrh2kitaO0d17HZkEuSEf5y/j9k6tJBjwMgwE6W8n9l9Xurn
         7nXDJsVUdJ+JF7rINXoPyW1/6ieSssiJi5yMDGnFRFC2jE0H9U7R3KQLSxYWWlLGztw7
         lYVkOmdV6Km7hkI+EFVSjtbLZcx21rK9B4otylo3zLuRiT5mcOq6I0ofyd/reUiSsIOT
         430ppIZHVB5Akek0vkxsWwF1yZwLdihRBPFZtiUAvsgZXxWvtFQtGU3q8yLXD7J4kj87
         SsZJLKiRjS+9+I/HHKNaaEdgXDmmSFD8WLxyxr3eWK7oygHglNG4wsPcq/ziCRvFGMkk
         FgTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933726; x=1797538526;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y1/hRJwz3v+az1W3PFZwQ2I51KDtVRvR+FhVEZ6BGoc=;
        b=DP4YZv1GKIAuIvkoR1IDPiENyvSYtPSLyHK4n+gFAygEPK2YYvE1LLXgmRWVuXF101
         rrVX2I7qYaWQNLaivLi7xja3FWwLG6m4JpD8oU9MD6rVfolPq0hJAup8dquJTaNtuSg/
         yOW0HGI6Y+hpraaMWKNKu8bHQXz2Rcv1/FcpHOEJ3LPRA537PN5721svNOok3urxl3TH
         u7wL1kqLosy2lpq0M0TKwYzsDYm9z1Up2osylUV5ZiYOuvsSTskIAgCXN5foLREqYSsJ
         8QC2dgZMvMxbfnBvCWGUgdXP8N00TYGr8C5QIUnLi4UYq8DBXe0P93FGu6MGTmyvrvM0
         pgSw==
X-Gm-Message-State: APuU4Z8eO2DQA8NHOJCIoekdDHDlmVOwDjhjZcTqxhLZ0yXMLYd9+BxR
	8q6pH5fFoTgvan93Hb8/qSxmjKYwaTtCvF2NZLjeIHZdB0nfYQR/7qjvkwMiQw==
X-Gm-Gg: AZFdTZcof7/7XChUAi2OgsSNqT4KabRMR/OKV1W6s0G62lRvzfnPnX6+Tng/n7gQFnA
	f4G3bDbHWuW9BrNR4RpXqlRqAbRZOuA1Zc96AnN6i1sCv563ga7r3V0jfxUGKYOEsHd19PXudtj
	C7HqDSmvGMA29Q5GSRt4YcKkKoJTWmYH9hZ5d1I5sOjOQFOOZjRi2kmIBTnLO2AgkM2W9HFvhNz
	TpKonoo6IuzlDhEqsxWD0EvFJv5Xnhvow3KuT4rwWHyy1efWW7XE7l/3RYipOnI+nN9UF4rEbjq
	GkmmlM8QsCukExgmks73fFB62SZfdhSXgDWP+f5/kDjmPppEziY7VcqtNmUCRk3lhaJ9NDKN/ij
	h3n9kw9aaILpI5Zd5293+8h36I72wRvfYj5q73WG+RX1SrbF4KVE5FWIO/PqNqMAsgnb+xJvXO2
	cu+6irLeHF+0vQfw6fS24nYdEo+D6sXa42ah+MimVWPjusxkt15B2mWQnEJgcifMbglJsyeXdb5
	YpMHs4ovxCVSU83lVnM07QWt/ZiRF9cdk/ZXh3m4LRIkTPx2309pV5MViRdHTOfAJuue+SyP9yk
	c2L86O/2xYa7/YxszYAcXVYdH0yvEjN9nky/A1aDyUvdmUY5B8jVZSJXboCo+3Y0Pw==
X-Received: by 2002:a05:600c:8719:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc286704demr4233485e9.8.1796933726424;
        Thu, 10 Dec 2026 12:15:26 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:26 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 09/25] python3-docutils: upgrade 0.23 -> 0.23.1
Date: Thu, 10 Dec 2026 21:14:59 +0100
Message-ID: <20261210201515.809939-9-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252567
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Release 0.23.1 (2026-11-26)
===========================

  - Encode "alt" text if an image is inserted as <video> or <object>.
  - Don't embed images if "file_insertion_enabled" setting is False.
    Fixes vulnerability reported by Zachariah Mithani.

  - Support extension "ogv" for video/ogg files.
  - Encode "alt" text if an image is inserted as <object>.
    Fixes vulnerability reported by Zachariah Mithani.

  - Report error for image URIs containing unbalanced braces, "^^", or "\".
    Fixes vulnerability reported by Zachariah Mithani.

  - Don't embed images if "file_insertion_enabled" setting is False.
    Fixes vulnerability reported by Zachariah Mithani.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...0001-pyproject.toml-allow-building-with-flit_core-4.patch | 5 +++++
 .../{python3-docutils_0.23.bb => python3-docutils_0.23.1.bb} | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-docutils_0.23.bb => python3-docutils_0.23.1.bb} (86%)

diff --git a/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
index 132a55d73a8..8647a4e2b49 100644
--- a/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
+++ b/meta/recipes-devtools/python/python3-docutils/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -1,4 +1,6 @@
+From 52165d4db56fb0a662ca351bd13061c9fb86dcba Mon Sep 17 00:00:00 2001
 From: Tim Orling <tim.orling@konsulko.com>
+Date: Fri, 4 Dec 2026 13:58:22 +0000
 Subject: [PATCH] pyproject.toml: allow building with flit_core 4
 
 flit_core 4 only drops features this project does not use (the
@@ -10,6 +12,9 @@ Upstream-Status: Pending
 AI-Generated: Uses Claude Code (Claude Opus 5.5)
 Signed-off-by: Tim Orling <tim.orling@konsulko.com>
 ---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
 diff --git a/pyproject.toml b/pyproject.toml
 index 7827ebc..69e6296 100755
 --- a/pyproject.toml
diff --git a/meta/recipes-devtools/python/python3-docutils_0.23.bb b/meta/recipes-devtools/python/python3-docutils_0.23.1.bb
similarity index 86%
rename from meta/recipes-devtools/python/python3-docutils_0.23.bb
rename to meta/recipes-devtools/python/python3-docutils_0.23.1.bb
index 4b4356fa400..0678dbf617d 100644
--- a/meta/recipes-devtools/python/python3-docutils_0.23.bb
+++ b/meta/recipes-devtools/python/python3-docutils_0.23.1.bb
@@ -5,7 +5,7 @@ LICENSE = "BSD-2-Clause AND CC0-1.0 AND GPL-3.0-only"
 LIC_FILES_CHKSUM = "file://COPYING.rst;md5=ce467b04b35c7ac3429b6908fc8b318e"
 
 SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
-SRC_URI[sha256sum] = "746f5060322511280a1e50eb76846ed6bf2342984b2ac04dc42caa1a8d78799e"
+SRC_URI[sha256sum] = "8a83ac8810e41228b6f20e96a183abd2460a1757f78e2603e3d4b31fe7d29622"
 
 inherit pypi python_flit_core
 
-- 
2.47.3

