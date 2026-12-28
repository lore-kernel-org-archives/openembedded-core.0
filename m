Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27665.1798451753764800353
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 01:55:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=aq7acrIE;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-1329275-20261228095551b0e88c48cb0002072f-hylk9d@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261228095551b0e88c48cb0002072f
        for <openembedded-core@lists.openembedded.org>;
        Mon, 28 Dec 2026 10:55:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=28QJ62KXgDSUults88Igk+kcBiG6hwixhraCs1jmfVs=;
 b=aq7acrIEpfvwr93RYfcZnMdjWHsNfahY9LV41K1SO7A5+NrSIZsdnEqtd3MxKTsahWjSLq
 hn5WtRx/uEf/mdcjpH9ctwSjhXdFUAucNZztm9fuIp+eCrnMhOOcvzdkhVoI6QjJwXT4yirV
 8EK5mHDoej4hmMOUAAXpEvyqY6neU6eLVSO9PrzV4fbiFMGXXZYaUPBxWwZg/x8AtMHtyZB7
 oHcQUAuXSKcF9ajgeJLHMZU86AY9E+x+2swkg2z6idTh5R1i/tzpkYsfy+N3fou27RmnSIEK
 9Yj9BCDj4nkm388OuzTSaqwWgvfaYE4joSLGZVNf2vOFOgwMPxZ33v8A==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
Date: Mon, 28 Dec 2026 10:55:26 +0100
Subject: [PATCH 6/6] qemu: drop the if_alg.h include guard patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-adrianf-qemu-11-2-0-v1-6-8f61aaa44165@siemens.com>
References: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
In-Reply-To: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:55:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253742

The patch included linux/if_alg.h in linux-user/syscall.c only when
CONFIG_AF_ALG is set, to support build hosts without that header. The
header exists since Linux 2.6.38, but CONFIG_AF_ALG only reflects the
crypto_afalg option, which is never enabled. The include was therefore
always skipped, ALG_SET_KEY and ALG_SET_AEAD_AUTHSIZE were undefined and
the SOL_ALG setsockopt() emulation was compiled out, so guests using the
kernel crypto API got ENOPROTOOPT.

Tested with an i386 program that binds an AF_ALG hmac(sha256) socket and
sets its key: setsockopt(SOL_ALG, ALG_SET_KEY) fails with ENOPROTOOPT
under qemu-i386 with the patch and succeeds natively and without it.

AI-Generated: Uses GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/recipes-devtools/qemu/qemu.inc                |  1 -
 ...04-qemu-Do-not-include-file-if-not-exists.patch | 31 ----------------------
 2 files changed, 32 deletions(-)

diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index 4df3be4207..18cab4e386 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -25,7 +25,6 @@ SRC_URI = "https://download.qemu.org/${BPN}-${PV}.tar.xz \
            file://run-ptest \
            file://0001-qemu-Add-addition-environment-space-to-boot-loader-q.patch \
            file://0002-apic-fixup-fallthrough-to-PIC.patch \
-           file://0004-qemu-Do-not-include-file-if-not-exists.patch \
            file://0007-tests-meson.build-use-relative-path-to-refer-to-file.patch \
            file://0008-Define-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch \
            file://0010-configure-lookup-meson-exutable-from-PATH.patch \
diff --git a/meta/recipes-devtools/qemu/qemu/0004-qemu-Do-not-include-file-if-not-exists.patch b/meta/recipes-devtools/qemu/qemu/0004-qemu-Do-not-include-file-if-not-exists.patch
deleted file mode 100644
index 0ea4c4be50..0000000000
--- a/meta/recipes-devtools/qemu/qemu/0004-qemu-Do-not-include-file-if-not-exists.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 22780a91b5f681c224494d03a12f38e334eaf5b0 Mon Sep 17 00:00:00 2001
-From: Oleksiy Obitotskyy <oobitots@cisco.com>
-Date: Wed, 25 Mar 2020 21:21:35 +0200
-Subject: [PATCH] qemu: Do not include file if not exists
-
-Script configure checks for if_alg.h and check failed but
-if_alg.h still included.
-
-Upstream-Status: Submitted [https://lists.gnu.org/archive/html/qemu-devel/2020-03/msg07188.html]
-Signed-off-by: Oleksiy Obitotskyy <oobitots@cisco.com>
-
-[update patch context]
-Signed-off-by: Sakib Sajal <sakib.sajal@windriver.com>
----
- linux-user/syscall.c | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/linux-user/syscall.c b/linux-user/syscall.c
-index 2837835dd..ce2748b16 100644
---- a/linux-user/syscall.c
-+++ b/linux-user/syscall.c
-@@ -117,7 +117,9 @@
- #include <linux/blkpg.h>
- #include <netpacket/packet.h>
- #include <linux/netlink.h>
-+#if defined(CONFIG_AF_ALG)
- #include <linux/if_alg.h>
-+#endif
- #include <linux/rtc.h>
- #include <sound/asound.h>
- #ifdef HAVE_BTRFS_H

-- 
2.98.0

