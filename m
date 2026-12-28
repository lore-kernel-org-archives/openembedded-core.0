Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27779.1798451753765103804
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 01:55:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=TCLsgEoc;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-1329275-20261228095551276f77487100020750-kfqezo@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261228095551276f77487100020750
        for <openembedded-core@lists.openembedded.org>;
        Mon, 28 Dec 2026 10:55:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=7vSJwM3SyiSPRKMvRG3zUCWiHbqtOnKhK9pgBDVrzSg=;
 b=TCLsgEocWVgnoORbZQ17s3IQWkst0DcOGaDDZppR6ci2yrJWFPEcKVOiXFTwzHsodP1V0K
 7pk3bh4a3yWiJT26vphkJ8DjuZRrqpPv1nw3I69HUZYFBECrwhG3r0C72c8x5XcXqoObZNZ5
 pZhsimzzm/aGriyqRv+odxxmqWPwvaf6AqVAMgTFwdxzuKNVsLWCDhPaUxG16vXbKgQW/tU0
 1VqrQrrRStDyAXzkA9c6xqAKF6oB1+b0xdlJx+RLo5GJllKEA2WZaVrsFgaL7dUchHOhgZ7N
 JX+IjVstZdqCgp95J0qq+8DkY+O+z/r/1DQoER8xWw6D0tFeWP+AjQ+A==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
Date: Mon, 28 Dec 2026 10:55:25 +0100
Subject: [PATCH 5/6] qemu: drop the decodetree.py determinism patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-adrianf-qemu-11-2-0-v1-5-8f61aaa44165@siemens.com>
References: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
In-Reply-To: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253746

The patch made decodetree.py write relative paths into the
"/* file:line */" comments of the generated decoders. It has been a
no-op since QEMU 6.1.0: meson passes generator inputs relative to the
build directory (since meson commit 78b030cf1, 2016), and the only
absolute input came from target/riscv/meson.build passing
insn16-{32,64}.decode via meson.current_source_dir() in extra_args,
which QEMU commit 6baba30ad0 ("target/riscv: Consolidate RV32/64 16-bit
instructions") removed.

Tested by running the patched and unpatched decodetree.py on the inputs
from build.ninja; the outputs are identical and contain no absolute
paths.

AI-Generated: Uses GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/recipes-devtools/qemu/qemu.inc                |  1 -
 .../qemu/qemu/0006-qemu-Determinism-fixes.patch    | 32 ----------------------
 2 files changed, 33 deletions(-)

diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index 5ace460d7c..4df3be4207 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -26,7 +26,6 @@ SRC_URI = "https://download.qemu.org/${BPN}-${PV}.tar.xz \
            file://0001-qemu-Add-addition-environment-space-to-boot-loader-q.patch \
            file://0002-apic-fixup-fallthrough-to-PIC.patch \
            file://0004-qemu-Do-not-include-file-if-not-exists.patch \
-           file://0006-qemu-Determinism-fixes.patch \
            file://0007-tests-meson.build-use-relative-path-to-refer-to-file.patch \
            file://0008-Define-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch \
            file://0010-configure-lookup-meson-exutable-from-PATH.patch \
diff --git a/meta/recipes-devtools/qemu/qemu/0006-qemu-Determinism-fixes.patch b/meta/recipes-devtools/qemu/qemu/0006-qemu-Determinism-fixes.patch
deleted file mode 100644
index f79f5946db..0000000000
--- a/meta/recipes-devtools/qemu/qemu/0006-qemu-Determinism-fixes.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 0e53ddd77f3e643c8fc481a40b9353e4032b506e Mon Sep 17 00:00:00 2001
-From: Richard Purdie <richard.purdie@linuxfoundation.org>
-Date: Mon, 1 Mar 2021 13:00:47 +0000
-Subject: [PATCH] qemu: Determinism fixes
-
-When sources are included within debug information, a couple of areas of the
-qemu build are not reproducible due to either full buildpaths or timestamps.
-
-Replace the full paths with relative ones. I couldn't figure out how to get
-meson to pass relative paths but we can fix that in the script.
-
-Upstream-Status: Pending [some version of all/part of this may be accepted]
-RP 2021/3/1
-
-Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
----
- scripts/decodetree.py | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/scripts/decodetree.py b/scripts/decodetree.py
-index f992472b7..2e4218b14 100644
---- a/scripts/decodetree.py
-+++ b/scripts/decodetree.py
-@@ -1559,7 +1559,7 @@ def main():
-     toppat = ExcMultiPattern(0)
- 
-     for filename in args:
--        input_file = filename
-+        input_file = os.path.relpath(filename)
-         f = open(filename, 'rt', encoding='utf-8')
-         parse_file(f, toppat)
-         f.close()

-- 
2.98.0

