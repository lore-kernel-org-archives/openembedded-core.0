Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4242.1796933736534888875
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DW2rTNDz;
 spf=pass (domain: gmail.com, ip: 209.85.128.53, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso1750805e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933735; x=1797538535; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWyAhb8hJd7iBZkjJcIRa3BhwmIydIich+vKHvXsCw4=;
        b=DW2rTNDzZtccGMP8cLc7abAR9TOkF0jJgI0IwPOTsyYE4FohDlplC4Jkmvx+qiJWNY
         YX7EZVXqzJFrDQ31RzuicvGTKCs4sQbxLn6J4/Aq6X0x1c7G003IABH/qxCE9uk2vTkR
         MEU/Ozi2I4RSwB9bVftKFPcFgMdkWQRhTXONeFmlQ+MrmO9lJlaVlRHd5aSfIe5KtXjx
         E0Cmz2by3vpZyedGQUsviV8L+U+Cll7qeU1WPrYoWiVt83cFT7X41qGF8YBCO32Z5RgR
         fHRQi3X9lWx35sg+ekFQQyfKZNmLFIHaAAtlNa3f9fbSm6ub3iwZa5cV1FhFWUpcYOce
         LiLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933735; x=1797538535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWyAhb8hJd7iBZkjJcIRa3BhwmIydIich+vKHvXsCw4=;
        b=B4WFgScEIumeY2Kf5hJ/QE/C2MwAi7yxNh+kxV99wwP36pqxaiEeHxNBf/zJ2JX+VX
         GBMmoztpjJgoPQZk36sx3o4P05K9RE//V2HPAcQ+bUZ48b2YkP9RwJGc/y559fmOcRB5
         C/QZeMlVUa/32GAxCRukhkty+Q1jHYzJ6KHn6GYMCnaY4Rs90qjPtS/4m9ONOU7eeXwN
         7b4mb4MFI3YlOmN3/H0zx7lHHCZ1ZYIqfioIs1+vi2z8PAIvu7GFQTcJ3zLCl4CrLWjl
         fBk1/2eA2jQNeEX3VXi6l9lt6SnbqVRvnn7vD61bWRNiq5kx0Qn8+b6ScG7sEprCoui0
         yN7g==
X-Gm-Message-State: APuU4Z9I+hJoQ3l3mc6SptNJMd/JYen/QZBkGC4n/PtXw4mGVOARZvlt
	Z5tsm5HEm2HKH5kF/h9R4vIYJiqPlJfpZ5PtZfTg2IKSijMzWt5rGhQC4LOolw==
X-Gm-Gg: AZFdTZec8pLIXchD7/+o3d2gxN3DdWqgWKMpqU7DJFBfN+VRLQtlT8X2wkE1kAS9xxy
	eoPXLOFRxDyBbz+/6AGVXdyFkQbCLmeAnAH7QAeCMyAQ8v6RwJUBNdKjQkJRqQPVC+TCpKfLNi0
	Y+I8odctP9WOUfROmmZwqIL5Cs4e4rF2LO+i5xBekS9DmEB/OnXs1imbiBJQQxQHx1M4JcDPwOW
	hkw/BMdMrEE5qXmf4imyduRJwgZu0qPoF3RwqqGS8gE43Va58v1wGP022BkcvwAbMngOCsPlwtI
	xqnkK99VoZQ2ohV8wtO/O/NyXoOxUO3c+Y0cmpYdT4HGGDNsB78/fjyzIhJodlrs5vIwI8DTqOa
	7arEsqugFLvB/pJtAVFC2CoP6lok5oIlYiaOj7gIESkRv1cDrjqzEBop9KGottwnpiLEWWi9ojP
	Sqmq6hYtF1/X7KRFWhGIBiyAMz0lXhYjPd+DiQCQhU7zUGkPqxIv5qbdUwl0AeJe7I25incTnhD
	jOhONa/PP+MojAiYrH3yU1u76WVLEtln2g7kOBy95uMexW/uBZMD8tJ1gO5UeLjXhmI+K7BsBow
	XClXyS2s8WKYECMmz0KCpQi8oHmMg9VFUE8VEWzVgOVB1A8xrc6729AieWBy+5OEXg==
X-Received: by 2002:a05:600c:3e88:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc27a543femr8249995e9.34.1796933735027;
        Thu, 10 Dec 2026 12:15:35 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:34 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 18/25] python3-shacl2code: upgrade 1.1.0 -> 1.3.2
Date: Thu, 10 Dec 2026 21:15:08 +0100
Message-ID: <20261210201515.809939-18-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252576
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Add a patch to python3-spdx-python-model to bump the version restriction.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...e_1.1.0.bb => python3-shacl2code_1.3.2.bb} |  2 +-
 .../0001-Update-shacl2code-to-1.3.2.patch     | 25 +++++++++++++++++++
 .../python/python3-spdx-python-model_0.0.6.bb | 10 ++++----
 3 files changed, 31 insertions(+), 6 deletions(-)
 rename meta/recipes-devtools/python/{python3-shacl2code_1.1.0.bb => python3-shacl2code_1.3.2.bb} (79%)
 create mode 100644 meta/recipes-devtools/python/python3-spdx-python-model/0001-Update-shacl2code-to-1.3.2.patch

diff --git a/meta/recipes-devtools/python/python3-shacl2code_1.1.0.bb b/meta/recipes-devtools/python/python3-shacl2code_1.3.2.bb
similarity index 79%
rename from meta/recipes-devtools/python/python3-shacl2code_1.1.0.bb
rename to meta/recipes-devtools/python/python3-shacl2code_1.3.2.bb
index dc98e445e00..4cc8470be73 100644
--- a/meta/recipes-devtools/python/python3-shacl2code_1.1.0.bb
+++ b/meta/recipes-devtools/python/python3-shacl2code_1.3.2.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=0582f358628f299f29c23bf5fb2f73c9"
 
-SRC_URI[sha256sum] = "0f3a243c6482a0f95c5a793288d304908506b51b82dc6133de22be477cd75c24"
+SRC_URI[sha256sum] = "2dd0b7a4fd50958d0783764da6ca9ede1805ccdd22b6bed3afbf89136e8962be"
 
 inherit pypi python_hatchling
 
diff --git a/meta/recipes-devtools/python/python3-spdx-python-model/0001-Update-shacl2code-to-1.3.2.patch b/meta/recipes-devtools/python/python3-spdx-python-model/0001-Update-shacl2code-to-1.3.2.patch
new file mode 100644
index 00000000000..437a72ad109
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-spdx-python-model/0001-Update-shacl2code-to-1.3.2.patch
@@ -0,0 +1,25 @@
+From a1e006e53d1246d9515b8648042ecec73f9f4dcf Mon Sep 17 00:00:00 2001
+From: Arthit Suriyawongkul <arthit@gmail.com>
+Date: Tue, 1 Sep 2026 20:42:13 +0700
+Subject: [PATCH] Update shacl2code to 1.3.2
+
+Upstream-Status: Submitted [https://github.com/spdx/spdx-python-model/pull/56]
+Signed-off-by: Arthit Suriyawongkul <arthit@gmail.com>
+Signed-off-by: Alexander Kanavin <alex@linutronix.de>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 94b511c..67d5334 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -49,7 +49,7 @@ issues = "https://github.com/spdx/spdx-python-model/issues"
+ requires = [
+     "hatchling >= 1.27.0",
+     "hatch-build-scripts >= 0.0.4",
+-    "shacl2code == 1.1.0",
++    "shacl2code == 1.3.2",
+ ]
+ build-backend = "hatchling.build"
+ 
diff --git a/meta/recipes-devtools/python/python3-spdx-python-model_0.0.6.bb b/meta/recipes-devtools/python/python3-spdx-python-model_0.0.6.bb
index cebf27a11ce..104a4505056 100644
--- a/meta/recipes-devtools/python/python3-spdx-python-model_0.0.6.bb
+++ b/meta/recipes-devtools/python/python3-spdx-python-model_0.0.6.bb
@@ -6,11 +6,11 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
 SRC_URI[sha256sum] = "f1938eb08d08218278122849bba123b8993a0171e9b4f5ea6af7aeb71f3204d7"
 
-SRC_URI += " \
-    https://spdx.org/rdf/3.0.1/spdx-context.jsonld;name=spdx1 \
-    https://spdx.org/rdf/3.0.1/spdx-json-serialize-annotations.ttl;name=spdx2 \
-    https://spdx.org/rdf/3.0.1/spdx-model.ttl;name=spdx3 \
-"
+SRC_URI += "https://spdx.org/rdf/3.0.1/spdx-context.jsonld;name=spdx1 \
+           https://spdx.org/rdf/3.0.1/spdx-json-serialize-annotations.ttl;name=spdx2 \
+           https://spdx.org/rdf/3.0.1/spdx-model.ttl;name=spdx3 \
+           file://0001-Update-shacl2code-to-1.3.2.patch \
+           "
 
 SRC_URI[spdx1.sha256sum] = "c72b0928f094c83e5c127784edb1ebca2af74a104fcacc007c332b23cbc788bd"
 SRC_URI[spdx2.sha256sum] = "c6a54b51230eb2bf3b31302546af201f303e0b7931c1db404d7f5b72b6f863e6"
-- 
2.47.3

