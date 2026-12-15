Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1541.1797378007329950262
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=fpglHDss;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso8264315e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378006; x=1797982806; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PDjnRosXRYIacB4pYJYkr203va+strYOCIg3t3rE++w=;
        b=fpglHDssMVdYb0e4WA/w3sJkHYEV+VdDJRdQeIwD1DdaAFH/IzvzXygjQlOSq4uQnd
         PZnoITJU3iJpVjfD/I5e2KJl+ATEH9Y2lnnfkC+EMQK/aAiJnCMtrGoK2+rGk4sDiGE/
         EHz0+B4M+4F9hY759tf8QgoQffMEZCYdST2yNdup0buRAjjeOukcMNj/hm+/isz+q7NP
         8zvGWS5LDCmo+GtEHl3ygK+LfloNPlnZO/j3iyxeEHKeMGjESBP/o/eayMssNix48hec
         7zLjvvgYuvSKJc8rDDB7TCj1QtdWFEJTvGYlW1khXePxTyTvxMTnaQ/3Iw1hMx4rVvFJ
         K1Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378006; x=1797982806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PDjnRosXRYIacB4pYJYkr203va+strYOCIg3t3rE++w=;
        b=oGsCtldIUBPFuaQxK2QkkNvIgJnqmxzhkqm0Skdixye2szsOGGcaWdTB1oZxBRKZE0
         vZsn7yBied9eXKqpSNSEbxOfCU1BZBJc8M9RWdGrC+p1wa2poZKl7FfcF6fDRdEksqEk
         N00t1jvXnjNMEPjB1BQpyQqIPJwQta/fgbO6X+XQ3+nFATXox8hGiVYsNWixSWEbQib+
         cKRjIcOECddiHDH8mWcK4uC7t2BcF1ryvgYn8w9228oboYQC4soHtw+AQn7dh8wFmd3I
         bV2BzcGdgmz7dpK3Pvx3Q35XvELhb+TCqQr/6SbYjW7eUyrouv3XNTXbT0WOe5o5d4J1
         +b1A==
X-Gm-Message-State: AB4q+uHjSL4GHOsSRotTU1SsY5C2TOW4z/JKpHv9xcV4zEXjOw4CAh2Z
	MvnHHY4CbqRU1MWYCu15SEm+mMb3PdlP+3+uvhcTe6T0U9fC9Kio+9DD2kBabkfusRnDIVzy0Nh
	YSi/0SE4=
X-Gm-Gg: AZFdTZdgY5abydQGAFgK+WNOPiNPWb9rN8MYF/aSuTeNwFFunIBPCXCNKTf8FgkdtKv
	ysgGYAlRsa88xYIY0SzyG11rGALh6Kduptn6f+Qay/ru3Wr/OBOTW59uowZ7BbF8PhscD2P2Foh
	KRXsKNnSyHwJkc0gmfbnlYh6Se2ZfR4yKE8xOKfYsIOBwL5QCDm8/cj1ELOpdp3wnBjuutBicE9
	Tv98i9hZgTpVT0d/qJz4GMc0u2vdXAZ8biKXcCo3nOW0p4aKRoq6eUdxMdQAsCt3onrfwWK0km8
	DmHhTt9eIUhVwmjwN7v6Hpgf2K0DIwR/lcbRhwAy08hjEHLQqHtplFhEupWp8+OlblsY2eQqgE/
	YixqfS6b+Pvc0kSNMIjfCrZ5C7EYtkTl1WGqm5wFkhvMJ0LZOcUJfqdr+yL7evxFXUHG8JIy3Cs
	RIlemGvg/c0s4yI2oKF4l4AIrVjDfEINeFPpUyGoB8j87F8GRzySXK4+4HZ+bssi9Lfbs/uU85a
	XcwJ7oK3rl+8/IjrjQSQYdi+GWDAf2h5cBrtJsbcR2dn2Vf2ACoO2NA/TnSK6GFHx0bmqKapGdZ
	MCNM21tY5NIUSPAHhWTsFHanJSxZqUbDv5Y3FjquoERU4TSo1Ie4MH9uEQ+cgoqQzYfqBfuEdNZ
	++MG13Qb7LiTcuyzIdZ3geifPY8aRnJlS7YcThOGR5DVqyLgW9Q==
X-Received: by 2002:a05:600c:c168:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bd92d1dd19mr15592435e9.17.1797378005894;
        Tue, 15 Dec 2026 15:40:05 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.05
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:05 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 57/78] oeqa/sdk/cases/rust.py: Expand test to verify cargo build builds for target
Date: Wed, 16 Dec 2026 00:38:52 +0100
Message-ID: <60a462236cfe920df24b1b0e92f9ee78ab411276.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253014
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Fixes [YOCTO #15061]

Ensure that cargo build successfully builds the binary for the target by default.
This test validates whether the default build process produces the expected output
for the specified target.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 482cc0ad714e60adf670b07fdd5bd8b0255ab1f3)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oeqa/sdk/cases/rust.py | 37 ++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/sdk/cases/rust.py b/meta/lib/oeqa/sdk/cases/rust.py
index 4b115bebf52..b4a8a1b6717 100644
--- a/meta/lib/oeqa/sdk/cases/rust.py
+++ b/meta/lib/oeqa/sdk/cases/rust.py
@@ -7,6 +7,10 @@
 import os
 import shutil
 import unittest
+import json
+import subprocess
+import re
+
 
 from oeqa.sdk.case import OESDKTestCase
 
@@ -32,8 +36,39 @@ class RustCompileTest(OESDKTestCase):
 
     def test_cargo_build(self):
         self._run('cd %s/hello; cargo add zstd' % (self.tc.sdk_dir))
-        self._run('cd %s/hello; cargo build' % self.tc.sdk_dir)
+        result_env = self._run("echo $CARGO_BUILD_TARGET")
+        rust_target_sys = result_env.strip()
+        result = self._run(
+            "cd %s/hello; cargo build --message-format=json-render-diagnostics"
+            % self.tc.sdk_dir
+        )
+
+        executable_path = None
+        for line in result.splitlines():
+            try:
+                msg = json.loads(line)
+            except json.JSONDecodeError:
+                continue
+
+            # Cargo emits multiple JSON messages; we want the executable
+            if isinstance(msg, dict) and msg.get("executable"):
+                executable_path = msg["executable"]
+
+        parts = executable_path.split(os.sep)
+        target_index = parts.index("target")
+        path_component = parts[target_index + 1]
+        if path_component in ("debug", "release"):
+            file_output = subprocess.check_output(["file", executable_path]).decode().strip()
+            match = re.search(r"/sysroots/([^/]+)/lib/", file_output)
+            target_triple = match.group(1) if match else None
+        else:
+            target_triple = path_component
 
+        self.assertTrue(
+            rust_target_sys == target_triple,
+            f"Cargo built natively for the nativesdk host instead of '{rust_target_sys}.\n"
+            f"Cargo build needs to build for target by default not nativesdk_host"
+        )
 class RustHostCompileTest(OESDKTestCase):
     td_vars = ['MACHINE', 'SDK_SYS']
 
