Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8387.1796855576960094804
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=RaDCL9Sm;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso14513115e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855575; x=1797460375; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IYKSYLoxHaJw/eN+QLi2i4X37sJd6XJvV0I5Wb2T5Us=;
        b=RaDCL9Sm6HROznYSMS6LEG+C4TN9sGZ1N5p5vh42FMGRUkTWxxofygaOljPgSRGZZ5
         0jaPWav6lQYUphaRgb24p7nGssCUldDuZlF/iktGFHjN/6Xma2M6putasMXeMFfXmalO
         p883vdZ0AxUDWDGhGIF55TmfpPxbYRcGSTSpomGouV24r+7+BV/XYRXmAkZC3VLN2KTM
         ctSgbYfje0ATaYm+kk/IyWIyQqd8puuRo4eRn6QeNJXXTzWT3JM2m3LHC9OjHFJEdoYk
         zKPcUVOU4sO4mbjYrhXZKICo66tprVYueb2fxAAWYbkdgo2Rc/xhDTku/6h5ozzT9b2M
         SeQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855575; x=1797460375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IYKSYLoxHaJw/eN+QLi2i4X37sJd6XJvV0I5Wb2T5Us=;
        b=Fi/zf/+PMzcVRfs2l/zrmHdv/FpevlzH8R/sDCrtTSbf4vIT65LLLjUa25/AfRo9oy
         qaHNYUvT5BZvD6dkh+ZQGokUJmzrzgRF2UTxYr+DNsyo3n/XSx2OJ6s8ygb+3ggenO0x
         XfNlwsLBz1FJepTuMHg5+jBBopfUVmeFlz6foAcXUgcfzxEC6qNxS4/usLnLHOeuobMc
         ij5ygZGxnFD+T0He7kZbWRZq0bT9d0FkPFDAWp54BRRQFa53eXjcprcz0FWB5vgSkCW3
         HXgW3iibweKzstj4EymQM5M25gMRZsJKU3BHrK/sBVmU02qg46yfSW6S9sBxToloRNwx
         w3VA==
X-Gm-Message-State: APuU4Z+Qnk4T/4epPnmPXlf0oL213OQcYqoQXz6gkiZmCYFMAsK3dnX3
	dTVU4lW+r3xf4fWrD5wa1UAxqQ+BJEB3jY2IqINrbgy2OOyT3GCPeOAK/gTyOlXxh0fpuk0och6
	Kt4xCtto=
X-Gm-Gg: AZFdTZdRrhULV/YDtHb1SBKBAU3R4YbzEYf6lvApYHHHbRUPMcf/ZlV5uu13XBK+9Bl
	Uvm82BUVdb+9nkGsefxuGwwDmtdADfidzyldSYVpzhSAbiw0K22QwHfNAiZ8jbxXCktlKM9jZSC
	HarXSx1ri3p54xWajjT+V3hLPtkI1f3qaoPfk0RHouO9ZqXOwyLeSxRJOypDNTOgYh4nLC6BeUo
	QJOgLd6OipIDHQQ0fHgczNwh9txpMIVXL5iBO09tqAcURc6YJncEXse/Ymbnw83spenS3NPrR1L
	d0Ibr01TB6j73GYuBMCF3qipcjsP32MePfstWxNEDVMxxM8vwGKLXHGmzJi9ZhKWGcAs8j7w35M
	R8rwQFTUbW92s4yCXrQixHCg09BQ27rTKdF99m02kHnlHJgDKNVEgvRboo8cPkMkY4csolCuhpu
	3wiqLsnscuFkjpe3rPAhhURfd7oSnx3Tb8wgp8kwtjVHNoPSXjwb6bAut1C4GhvrC5qVtglBSed
	oHymAB1OyDBCrYe0HAPQkLPhXCwsYa/TewbjCnTZnvkfj96jlkn5wumwipC7QcAgGfFXJ/OqAx2
	GDcmBUYfavE9N6F0vK8pHMr7UECT0F8W9HfRLfFUZW/74fYErLey8uYPQFo6iCwu3cx7L32g0QP
	srTaRCRTkO0/1h4KtrLnVakD5BLgA
X-Received: by 2002:a05:600c:621a:b0:4bb:fb13:9ba7 with SMTP id 5b1f17b1804b1-4bc0ed05388mr74807955e9.7.1796855575454;
        Wed, 09 Dec 2026 14:32:55 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.55
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:55 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 34/76] binutils: Patch CVE-2026-91781
Date: Wed,  9 Dec 2026 23:31:35 +0100
Message-ID: <06fd4b0d017d5342c82a7f7c4d29deb45a71db9c.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252440
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

NVD[1] lists only 2.47, but PoC ([3], attachment 16881) reproduces the SEGV on 2.42 and 2.46 too.
So, backported fix from [2] to 2.47

binutils-testsuite summary:

binutils: 336 tests passed, 0 expected failures, 5 untested, 7 unsupported.
gas: 2,098 tests passed, 0 expected failures, 0 untested, 4 unsupported.
ld: 2,710 tests passed, 59 expected failures, 4 untested, 339 unsupported.

References:
[1] https://nvd.nist.gov/vuln/detail/cve-2026-91781
[2] https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=7322e9bc30cb282575a701c307851fd3d66fee68
[3] https://sourceware.org/bugzilla/show_bug.cgi?id=34449

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 67974995c69f5502c423ae3c1b0c2ae3cd29d7ea)
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../binutils/binutils-2.47.inc                |  1 +
 .../binutils/binutils/CVE-2026-91781.patch    | 36 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch

diff --git a/meta/recipes-devtools/binutils/binutils-2.47.inc b/meta/recipes-devtools/binutils/binutils-2.47.inc
index b66d9110fd2..5b57380a48a 100644
--- a/meta/recipes-devtools/binutils/binutils-2.47.inc
+++ b/meta/recipes-devtools/binutils/binutils-2.47.inc
@@ -38,4 +38,5 @@ SRC_URI = "\
      file://0012-Only-generate-an-RPATH-entry-if-LD_RUN_PATH-is-not-e.patch \
      file://0013-Define-alignof-using-_Alignof-when-using-C11-or-newe.patch \
      file://0014-Remove-duplicate-pe-dll.o-entry-deom-targ_extra_ofil.patch \
+     file://CVE-2026-91781.patch \
 "
diff --git a/meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch b/meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch
new file mode 100644
index 00000000000..ff14147097c
--- /dev/null
+++ b/meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch
@@ -0,0 +1,36 @@
+From 03e5dab2f6f1b3ccc151722f189642614fa09f13 Mon Sep 17 00:00:00 2001
+From: "H.J. Lu" <hjl.tools@gmail.com>
+Date: Thu, 30 Jul 2026 15:47:05 +0800
+Subject: [PATCH] x86-64: Return SHN_COMMON on non-ELF input
+
+elf_x86_64_common_definition segfaults on PE/x86-64 input.  Return
+SHN_COMMON on non-ELF input.  Linker now gets assertion fail at
+bfd/coffgen.c:575, instead of getting segfault.
+
+	PR ld/34449
+	* elf64-x86-64.c (elf_x86_64_common_definition): Return
+	SHN_COMMON on non-ELF input.
+
+Signed-off-by: H.J. Lu <hjl.tools@gmail.com>
+
+CVE: CVE-2026-91781
+Upstream-Status: Backport [https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=7322e9bc30cb282575a701c307851fd3d66fee68]
+Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+---
+ bfd/elf64-x86-64.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/bfd/elf64-x86-64.c b/bfd/elf64-x86-64.c
+index abf97b2dde5..0d1ef1d38bc 100644
+--- a/bfd/elf64-x86-64.c
++++ b/bfd/elf64-x86-64.c
+@@ -5518,7 +5518,8 @@ elf_x86_64_common_definition (Elf_Internal_Sym *sym)
+ static unsigned int
+ elf_x86_64_common_section_index (asection *sec)
+ {
+-  if ((elf_section_flags (sec) & SHF_X86_64_LARGE) == 0)
++  if (bfd_get_flavour (sec->owner) != bfd_target_elf_flavour
++      || (elf_section_flags (sec) & SHF_X86_64_LARGE) == 0)
+     return SHN_COMMON;
+   else
+     return SHN_X86_64_LCOMMON;
