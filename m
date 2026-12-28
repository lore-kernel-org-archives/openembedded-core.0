Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.27775.1798451753764306854
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 01:55:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=ONrv6lDH;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-1329275-20261228095550c7c05c6d7400020754-elb4qd@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 20261228095550c7c05c6d7400020754
        for <openembedded-core@lists.openembedded.org>;
        Mon, 28 Dec 2026 10:55:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Y/0zN6KLRzjC4sMJ+Y6fh2yVxV2AhJhtp/ePsRv+Vrg=;
 b=ONrv6lDHycjAWiAmul9IEJv8bpoWn5+WMUdV5u+s4xQW9ntLxyX3M+rUVbstcenOfGBGby
 OeWrlK4CdZS8uGit/cHRIcXyDPQw0VkZwksv+mV+jIa9stvb+H/c7p7iNR7IXtfbE1dFkE7U
 PC/dzptTr7RLoig2r2wRQwP94v+yN+qBr+DVduTN/9alyK8dxG4RWiXarpHO4+DUBdohd+dh
 iY1utZHkwQ6+NkqLXDKXP3X+AmcFobDdLKWZQlJv2GU88Ftr12ObJicTAA/MucZmyCmjFqyI
 zMA3jhZLNNSZPsOiu1ghvaJv9qWfsZJQkFVxoGmqm4Q8EpsLwFiB2RCg==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
Date: Mon, 28 Dec 2026 10:55:21 +0100
Subject: [PATCH 1/6] qemu: upgrade 11.1.4 -> 11.2.0
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-adrianf-qemu-11-2-0-v1-1-8f61aaa44165@siemens.com>
References: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
In-Reply-To: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>, 
 Changqing Li <changqing.li@windriver.com>, Khem Raj <raj.khem@gmail.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253743

Release highlights (https://wiki.qemu.org/ChangeLog/11.2):
- Arm: 'max' is now an alias for the new 'max-v9' CPU on AArch64 TCG
- RISC-V: new extensions (Zicclsm, Zvabd, initial sdext) and many fixes
- x86: TCG emulation of APX instructions
- linux-user: mlock2() and mount_setattr() syscalls, many fixes
- The check-tcg tests are now integrated into meson
- The AF_ALG cipher backend is deprecated
- Security fixes: CVE-2026-93834 (9pfs), CVE-2026-101291 (websockets),
  CVE-2026-132127 (ppc)

Refresh patches:
- 0001/0002/0003-target-riscv-*: helpers are now defined with HELPER()
- 0007-tests-meson.build-use-relative-path-to-refer-to-file: also
  convert the new test-cpr and test-ram-discard-manager sources

Re-send patches to qemu-devel and update their Upstream-Status:
- 0007-tests-meson.build-use-relative-path-to-refer-to-file: the
  previous status did not reference a submission.
  https://lists.nongnu.org/archive/html/qemu-devel/2026-12/msg05745.html
- 0008-Define-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li: v2 of the
  2022 submission. The commit message is reworded following review
  (only MAP_SYNC is missing, and only on mips) and carries Richard
  Henderson's Reviewed-by. The code is unchanged.
  https://lists.nongnu.org/archive/html/qemu-devel/2026-12/msg05743.html

The TCG tests are now built with meson and configure no longer
generates the .mak files, so drop the sed calls adjusting them from
do_install_ptest.

AI-Generated: Uses GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 ...qemu-native_11.1.4.bb => qemu-native_11.2.0.bb} |  0
 ...tive_11.1.4.bb => qemu-system-native_11.2.0.bb} |  0
 meta/recipes-devtools/qemu/qemu.inc                | 14 +---------
 ...v-extract-sfence_vma_allowed-from-helper_.patch | 13 +++++----
 ...02-target-riscv-add-helper_tlb_flush_page.patch | 15 ++++++-----
 ...v-use-a-targeted-TLB-page-flush-for-sfenc.patch |  9 ++++---
 ....build-use-relative-path-to-refer-to-file.patch | 31 ++++++++++++++--------
 ...SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch | 31 +++++++++++++++-------
 .../qemu/{qemu_11.1.4.bb => qemu_11.2.0.bb}        |  0
 9 files changed, 66 insertions(+), 47 deletions(-)

diff --git a/meta/recipes-devtools/qemu/qemu-native_11.1.4.bb b/meta/recipes-devtools/qemu/qemu-native_11.2.0.bb
similarity index 100%
rename from meta/recipes-devtools/qemu/qemu-native_11.1.4.bb
rename to meta/recipes-devtools/qemu/qemu-native_11.2.0.bb
diff --git a/meta/recipes-devtools/qemu/qemu-system-native_11.1.4.bb b/meta/recipes-devtools/qemu/qemu-system-native_11.2.0.bb
similarity index 100%
rename from meta/recipes-devtools/qemu/qemu-system-native_11.1.4.bb
rename to meta/recipes-devtools/qemu/qemu-system-native_11.2.0.bb
diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index 552b0d2d01..020d427b37 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -43,7 +43,7 @@ SRC_URI = "https://download.qemu.org/${BPN}-${PV}.tar.xz \
 UPSTREAM_CHECK_URI = "https://www.qemu.org"
 UPSTREAM_CHECK_REGEX = "qemu-(?P<pver>\d+(\.\d+)+)\.tar"
 
-SRC_URI[sha256sum] = "2ec793f6eb71425797906837e05f7539df2ba580810d5bcfcbb06f2dc9b07458"
+SRC_URI[sha256sum] = "baae6eac4a6dbeffaff194e23f0fe7f72514480071bb2d0f0e9b70c3b4aaded5"
 
 CVE_STATUS[CVE-2007-0998] = "not-applicable-config: The VNC server can expose host files uder some circumstances. We don't enable it by default."
 
@@ -84,18 +84,6 @@ do_install_ptest() {
 	# Don't check the file genreated by configure
 	sed -i -e "1s,#!/usr/bin/bash,#!${base_bindir}/bash," ${D}${PTEST_PATH}/tests/data/acpi/disassemble-aml.sh
 
-	# Strip the paths from the QEMU variable, we can use PATH
-	makfiles=$(find ${D}${PTEST_PATH} -name "*.mak")
-	sed -i -e "s#^QEMU=.*/qemu-#QEMU=qemu-#g" $makfiles
-
-	# Strip compiler flags as they break reproducibility
-	sed -i -e "s,^CC=.*,CC=gcc," \
-	       -e "s,^CCAS=.*,CCAS=gcc," \
-	       -e "s,^LD=.*,LD=ld," $makfiles
-
-	# Update SRC_PATH variable to the right place on target
-	sed -i -e "s#^SRC_PATH=.*#SRC_PATH=${PTEST_PATH}#g" $makfiles
-
 	# https://gitlab.com/qemu-project/qemu/-/issues/1403
 	rm ${D}${PTEST_PATH}/tests/unit/test-io-channel-command
 }
diff --git a/meta/recipes-devtools/qemu/qemu/0001-target-riscv-extract-sfence_vma_allowed-from-helper_.patch b/meta/recipes-devtools/qemu/qemu/0001-target-riscv-extract-sfence_vma_allowed-from-helper_.patch
index 83abf1c193..88c10fcc03 100644
--- a/meta/recipes-devtools/qemu/qemu/0001-target-riscv-extract-sfence_vma_allowed-from-helper_.patch
+++ b/meta/recipes-devtools/qemu/qemu/0001-target-riscv-extract-sfence_vma_allowed-from-helper_.patch
@@ -1,4 +1,4 @@
-From 526adac7781d1a11e38ea2e9b9945a4119ada073 Mon Sep 17 00:00:00 2001
+From b9539360221cd863e87b11ddfbd1742467875af3 Mon Sep 17 00:00:00 2001
 From: Trevor Gamblin <tgamblin@baylibre.com>
 Date: Mon, 24 Aug 2026 17:54:21 +0000
 Subject: [PATCH] target/riscv: extract sfence_vma_allowed() from
@@ -16,14 +16,14 @@ Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
  1 file changed, 13 insertions(+), 6 deletions(-)
 
 diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
-index 3e94005d2..8039df2b4 100644
+index f9c79fe6b..de7efc54a 100644
 --- a/target/riscv/tcg/op_helper.c
 +++ b/target/riscv/tcg/op_helper.c
-@@ -588,18 +588,25 @@ void helper_wrs_nto(CPURISCVState *env)
+@@ -660,18 +660,25 @@ void HELPER(wrs_nto)(CPURISCVState *env)
      }
  }
  
--void helper_tlb_flush(CPURISCVState *env)
+-void HELPER(tlb_flush)(CPURISCVState *env)
 +static bool sfence_vma_allowed(CPURISCVState *env, uintptr_t ra)
  {
 -    CPUState *cs = env_cpu(env);
@@ -44,10 +44,13 @@ index 3e94005d2..8039df2b4 100644
 +    return true;
 +}
 +
-+void helper_tlb_flush(CPURISCVState *env)
++void HELPER(tlb_flush)(CPURISCVState *env)
 +{
 +    if (sfence_vma_allowed(env, GETPC())) {
 +        tlb_flush(env_cpu(env));
      }
  }
  
+-- 
+2.56.1
+
diff --git a/meta/recipes-devtools/qemu/qemu/0002-target-riscv-add-helper_tlb_flush_page.patch b/meta/recipes-devtools/qemu/qemu/0002-target-riscv-add-helper_tlb_flush_page.patch
index ba21a36873..8e7f711211 100644
--- a/meta/recipes-devtools/qemu/qemu/0002-target-riscv-add-helper_tlb_flush_page.patch
+++ b/meta/recipes-devtools/qemu/qemu/0002-target-riscv-add-helper_tlb_flush_page.patch
@@ -1,4 +1,4 @@
-From d43f3aa4c537e2bbb649cec6ed9fda9f21d0bf9c Mon Sep 17 00:00:00 2001
+From 115a80623fa23cc2296c602fcca303fb36890d90 Mon Sep 17 00:00:00 2001
 From: Trevor Gamblin <tgamblin@baylibre.com>
 Date: Mon, 24 Aug 2026 17:54:45 +0000
 Subject: [PATCH] target/riscv: add helper_tlb_flush_page()
@@ -16,7 +16,7 @@ Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
  2 files changed, 8 insertions(+)
 
 diff --git a/target/riscv/helper.h b/target/riscv/helper.h
-index 542b7c264..2b88888f8 100644
+index 1cffcad58..0fb082dfe 100644
 --- a/target/riscv/helper.h
 +++ b/target/riscv/helper.h
 @@ -138,6 +138,7 @@ DEF_HELPER_1(ctr_clear, void, env)
@@ -28,20 +28,23 @@ index 542b7c264..2b88888f8 100644
  DEF_HELPER_4(ctr_add_entry, void, env, tl, tl, tl)
  /* Native Debug */
 diff --git a/target/riscv/tcg/op_helper.c b/target/riscv/tcg/op_helper.c
-index 8039df2b4..723a45d18 100644
+index de7efc54a..ae5b5ab6c 100644
 --- a/target/riscv/tcg/op_helper.c
 +++ b/target/riscv/tcg/op_helper.c
-@@ -610,6 +610,13 @@ void helper_tlb_flush(CPURISCVState *env)
+@@ -682,6 +682,13 @@ void HELPER(tlb_flush)(CPURISCVState *env)
      }
  }
  
-+void helper_tlb_flush_page(CPURISCVState *env, target_ulong addr)
++void HELPER(tlb_flush_page)(CPURISCVState *env, target_ulong addr)
 +{
 +    if (sfence_vma_allowed(env, GETPC())) {
 +        tlb_flush_page(env_cpu(env), addr);
 +    }
 +}
 +
- void helper_tlb_flush_all(CPURISCVState *env)
+ void HELPER(tlb_flush_all)(CPURISCVState *env)
  {
      CPUState *cs = env_cpu(env);
+-- 
+2.56.1
+
diff --git a/meta/recipes-devtools/qemu/qemu/0003-target-riscv-use-a-targeted-TLB-page-flush-for-sfenc.patch b/meta/recipes-devtools/qemu/qemu/0003-target-riscv-use-a-targeted-TLB-page-flush-for-sfenc.patch
index c5cd9f901d..2d12c25ae5 100644
--- a/meta/recipes-devtools/qemu/qemu/0003-target-riscv-use-a-targeted-TLB-page-flush-for-sfenc.patch
+++ b/meta/recipes-devtools/qemu/qemu/0003-target-riscv-use-a-targeted-TLB-page-flush-for-sfenc.patch
@@ -1,4 +1,4 @@
-From cc236b32a32c4ad7374c665329ae84381f4ea793 Mon Sep 17 00:00:00 2001
+From 3b0a144b07911532aa9253d9fb92df54f6ff2ddf Mon Sep 17 00:00:00 2001
 From: Trevor Gamblin <tgamblin@baylibre.com>
 Date: Mon, 24 Aug 2026 17:55:00 +0000
 Subject: [PATCH] target/riscv: use a targeted TLB page flush for sfence.vma
@@ -26,10 +26,10 @@ Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
  1 file changed, 5 insertions(+), 1 deletion(-)
 
 diff --git a/target/riscv/tcg/insn_trans/trans_privileged.c.inc b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
-index ebbbb0117..2b1bb83bf 100644
+index e22df6fbe..4d883f3cc 100644
 --- a/target/riscv/tcg/insn_trans/trans_privileged.c.inc
 +++ b/target/riscv/tcg/insn_trans/trans_privileged.c.inc
-@@ -156,7 +156,11 @@ static bool trans_sfence_vma(DisasContext *ctx, arg_sfence_vma *a)
+@@ -180,7 +180,11 @@ static bool trans_sfence_vma(DisasContext *ctx, arg_sfence_vma *a)
  {
  #ifndef CONFIG_USER_ONLY
      decode_save_opc(ctx, 0);
@@ -42,3 +42,6 @@ index ebbbb0117..2b1bb83bf 100644
      return true;
  #endif
      return false;
+-- 
+2.56.1
+
diff --git a/meta/recipes-devtools/qemu/qemu/0007-tests-meson.build-use-relative-path-to-refer-to-file.patch b/meta/recipes-devtools/qemu/qemu/0007-tests-meson.build-use-relative-path-to-refer-to-file.patch
index c27f1cd709..4714889528 100644
--- a/meta/recipes-devtools/qemu/qemu/0007-tests-meson.build-use-relative-path-to-refer-to-file.patch
+++ b/meta/recipes-devtools/qemu/qemu/0007-tests-meson.build-use-relative-path-to-refer-to-file.patch
@@ -1,7 +1,7 @@
-From 6df80e04b667999912aeb0e29710f9d9213f84a3 Mon Sep 17 00:00:00 2001
+From 37ff6bbe72536459f160a19cca000d15a5debf3c Mon Sep 17 00:00:00 2001
 From: Changqing Li <changqing.li@windriver.com>
 Date: Thu, 14 Jan 2021 06:33:04 +0000
-Subject: [PATCH] tests/meson.build: use relative path to refer to files
+Subject: [PATCH] tests/units/meson.build: use relative path to refer to files
 
 Fix error like:
 Fatal error: can't create tests/ptimer-test.p/..._qemu-5.2.0_hw_core_ptimer.c.o: File name too long
@@ -9,22 +9,19 @@ Fatal error: can't create tests/ptimer-test.p/..._qemu-5.2.0_hw_core_ptimer.c.o:
 when build path is too long, use meson.source_root() will make this
 filename too long. Fixed by using relative path to refer to files
 
-Upstream-Status: Submitted [send to qemu-devel]
+Upstream-Status: Submitted [https://lists.nongnu.org/archive/html/qemu-devel/2026-12/msg05745.html]
 
 Signed-off-by: Changqing Li <changqing.li@windriver.com>
-
-Refresh to apply on v11.1.0.
-
-Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
+Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
 ---
- tests/unit/meson.build | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
+ tests/unit/meson.build | 10 +++++-----
+ 1 file changed, 5 insertions(+), 5 deletions(-)
 
 diff --git a/tests/unit/meson.build b/tests/unit/meson.build
-index 885df4c0d..588098093 100644
+index 37b561d..ddf470b 100644
 --- a/tests/unit/meson.build
 +++ b/tests/unit/meson.build
-@@ -128,17 +128,17 @@ endif
+@@ -128,24 +128,24 @@ endif
  
  if have_system
    tests += {
@@ -43,5 +40,17 @@ index 885df4c0d..588098093 100644
 -    'test-smp-parse': [qom, meson.project_source_root() / 'hw/core/machine-smp.c'],
 +    'test-smp-parse': [qom, '../../hw/core/machine-smp.c'],
      'test-vmstate': [migration, io],
+-    'test-cpr': [migration, io, meson.project_source_root() / 'migration/cpr.c'],
++    'test-cpr': [migration, io, '../../migration/cpr.c'],
      'test-yank': ['socket-helpers.c', qom, io, chardev],
      'test-ram-discard-manager': [
+       'test-ram-discard-manager.c',
+       'test-ram-discard-manager-stubs.c',
+-      meson.project_source_root() / 'system/ram-discard-manager.c',
++      '../../system/ram-discard-manager.c',
+       genh, qemuutil, qom
+     ],
+   }
+-- 
+2.98.0
+
diff --git a/meta/recipes-devtools/qemu/qemu/0008-Define-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch b/meta/recipes-devtools/qemu/qemu/0008-Define-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch
index a3db5585b1..6a4a970b8d 100644
--- a/meta/recipes-devtools/qemu/qemu/0008-Define-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch
+++ b/meta/recipes-devtools/qemu/qemu/0008-Define-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch
@@ -1,24 +1,34 @@
-From 25726c315b87e400b32dcadf4f8627fc53dc9290 Mon Sep 17 00:00:00 2001
+From 68f34d134404f3586f99cb06cda841baf0cc4234 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Mon, 21 Mar 2022 10:09:38 -0700
 Subject: [PATCH] Define MAP_SYNC and MAP_SHARED_VALIDATE on needed linux
  systems
 
-linux only wires MAP_SYNC and MAP_SHARED_VALIDATE for architectures
-which include asm-generic/mman.h and mips/powerpc are not including this
-file in linux/mman.h, therefore these should be defined for such
-architectures on Linux as well. This fixes build on mips/musl/linux
+The fallback definitions of MAP_SYNC and MAP_SHARED_VALIDATE are only
+provided for non-Linux hosts, on the assumption that <linux/mman.h>
+always provides both.
 
-Upstream-Status: Submitted [https://lists.nongnu.org/archive/html/qemu-devel/2022-03/msg05298.html]
+That holds for MAP_SHARED_VALIDATE, which <linux/mman.h> defines for
+all architectures. MAP_SYNC however lives in
+<asm-generic/mman-common.h>, which mips does not include from its
+<asm/mman.h>. As a result the build fails on Linux/mips (e.g. with
+musl).
+
+Include <linux/mman.h> on Linux and then provide the 0x0 fallbacks
+for whichever flag is still undefined, regardless of host OS. Move
+the "qemu/osdep.h" include first, as required by QEMU coding style.
+
+Upstream-Status: Submitted [https://lists.nongnu.org/archive/html/qemu-devel/2026-12/msg05743.html]
+
+Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
 Signed-off-by: Khem Raj <raj.khem@gmail.com>
-Cc: Zhang Yi <yi.z.zhang@linux.intel.com>
-Cc: Michael S. Tsirkin <mst@redhat.com>
+Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
 ---
  util/mmap-alloc.c | 10 +++++++---
  1 file changed, 7 insertions(+), 3 deletions(-)
 
 diff --git a/util/mmap-alloc.c b/util/mmap-alloc.c
-index ed14f9c64..038f5b4b5 100644
+index ed14f9c64d..038f5b4b55 100644
 --- a/util/mmap-alloc.c
 +++ b/util/mmap-alloc.c
 @@ -10,14 +10,18 @@
@@ -43,3 +53,6 @@ index ed14f9c64..038f5b4b5 100644
  #include "qemu/mmap-alloc.h"
  #include "qemu/host-utils.h"
  #include "qemu/cutils.h"
+-- 
+2.98.0
+
diff --git a/meta/recipes-devtools/qemu/qemu_11.1.4.bb b/meta/recipes-devtools/qemu/qemu_11.2.0.bb
similarity index 100%
rename from meta/recipes-devtools/qemu/qemu_11.1.4.bb
rename to meta/recipes-devtools/qemu/qemu_11.2.0.bb

-- 
2.98.0

