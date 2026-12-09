Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8344.1796855600470343051
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ec6FE/MG;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so388105e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855599; x=1797460399; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V/MD7VTYPMRFexHLhfPpzIClJzThhtQ3By/HM0uCgns=;
        b=ec6FE/MGZMODaItK8IG4tG7ARyqwGV34gdR5LUY4qrGUGvjcm/AP7kp0QigZTYHtlS
         UbJjxwGAX4UnPSl1uM5DljuLo1125D1Jb8lcaKGqBhTxk6hZXYRx5nbHygXAhVlVa/B6
         D3wteGt/mVjsibRe8n75sf7XWAB3WFRvb+Bli93AApbBFH2z2LUg/NoQK1HZlQA7roM8
         GlKWDW7bTFNUniGh5ImMvoWgOeaTIteDy5OHXWAn3r+hy0S+yb6UGbiR9xQG63xKY5xm
         GcI3iyrqh4yVLyIibokNhxuK5AOUxiVqYXjBIhYr3DHQ6OsXcfa8EX/vaKB+5QrOnBHC
         3ZKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855599; x=1797460399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/MD7VTYPMRFexHLhfPpzIClJzThhtQ3By/HM0uCgns=;
        b=ICRUkCuXe2nAmQQg/SyUdIo2+LxusplNxHUykmezYou6yVcpuIqCwEOupi7FTgzfDM
         wS0leOHJ7kQeWVz2/vkTv25o9o6fPwsYpF7G+HrCqts2uh7H6npGdcevfsC1sZ7zVjrm
         VYjL8eEEs1TmPErxY4w9wAPOKV03Q8Evgese2VkM0CDl3gADN8GfzgCFiM3mot/1kIqc
         GsRwkfB+pQsZUin2QUmR2n3T0fp4U6JVqFkku8Wh+dbfRXNU8l+guAIwpofcTGhZSKcJ
         SiUDYpkk79T7GmoBYEIARTiUsXChevYMDtHS3KjZLjr0kXhnc6LFhxWzNHpHv9MYJzzJ
         ZKLw==
X-Gm-Message-State: APuU4Z8hPvPGOcWtk8HCOYgsdc4hykgrJL4gupjlDiP2lCConGeFct8v
	gm8r9HurYlY/X2/VL1Gy1CIwQn6sbZARhJzCRQ+Q/gH53BS8EGr3xMjrH5aiNBS13EOr4JPegJK
	Nm0b/IDQ=
X-Gm-Gg: AZFdTZfzKPUwhmoV8+HMKg7Jh4Xk8yT+eCmGxrEc+I77vtIIteIiUqViFscs4p/spK7
	XnOMPi/U+g1nCO3gwQKSFT9bUoqi6leJzM4qrmPE6ARbO3NVmBRFSFfYnu0SqVNXkUfgc1XG9DT
	WqdKJO04mk+E5+cmkOBuGe1xMZ4FAk3L6R6+eZnNK+/hvx2lkkO7I+ErE4U/V4BW8T7VjPeiB4L
	841cqs+UgP5KU/bPkOSL8UKn06Zpnb7ZGuABASZx4qPzAtkYuUEgPilpZMJ17DnHsD5QSzt3wE0
	H0DBmKL0ei0iScZnPeRO2RDUi1aQhgINy9DfezJ6azE+MdsSCTp6EGNakPMOv2ivrqjzvj3jmkf
	HdTb9YJOjgVR+kJtb5NBtqqCXM+sNRAq3w8rn6eNu6WfNZxjIXV/Pw+4UUAhle05j88glC2X41+
	4CSmfNWo8ZNImBv0piXtKRiWD9Ra8qwnH1B8T6NptaZmQxJ/24uEq5uuxXtCs0IzoUJr6FQojP+
	ZRjZO7DT/NdqXQ7SyWo5D1QdDJCMyOECvtZU6jI3zVpd1ngIyH9GCBHCmnaFnAEkcgNmHd8wSVp
	lIQ8lJhuKy6uImrmeTS1WfOGrwpotAN0vjhgalFK2LKnABWEohfl9tvw7MctLp1CUqWYBiUKsdD
	WDUintTKn47KqrkGwE4O7+o4SocHqov2wxTRWbysQ6XK0WEQw4Q==
X-Received: by 2002:a05:600c:8b17:b0:4a1:df52:3e36 with SMTP id 5b1f17b1804b1-4bc0ed43595mr83522805e9.27.1796855599073;
        Wed, 09 Dec 2026 14:33:19 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.18
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:18 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 76/76] oeqa/sdk/cases/rust.py: Expand test to verify cargo build builds for target
Date: Wed,  9 Dec 2026 23:32:17 +0100
Message-ID: <0233fe4d405efeef80f8559bafd0c1f2a3b77010.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252482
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
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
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
 
