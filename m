Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29146.1796030683150066466
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 01:24:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=C0FwpXKE;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BBFDA4E41790
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 09:24:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 935EA6007C
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 09:24:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B5CE911EA1024;
	Mon, 30 Nov 2026 10:24:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796030680; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=L4Z7+Un1TeQPHdIyg9sMbz1bbKaLfbjQKqAETnePC/U=;
	b=C0FwpXKEHul708U4aCn8NRSNVm7cbXeGmsMrJBY0vZROBsSrlST03aV4Qihv1m2DEbDhA/
	JbSQFWBbCaZiCW0RfEf2HdhNWj5Yoclifa+XM34cREaVAcS1ZbRWfx7OAqwPzrZiWLNqZo
	x8NkSkM5XNimfQmLVwbaIyZLgypMbVz3bmKMvyhM4pJN9U/cGebfLBigbbpmZbbvJQJRxo
	CQ0txCBFvHlBejEJWqglsSbxfSDgYh9pbl/9PenLG0YLhvUQrG5IEGTGqs6o72ji+7WMsT
	AOggxr6Sx5Ofjpo2KzXVGZqMQWS6z4SixBbGropJzlaxZLzE+scWNZH+a2FJsA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Mon, 30 Nov 2026 10:24:31 +0100
Subject: [PATCH v3] zstd: add bench, compress, dict, trace to PACKAGECONFIG
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-zstd-1-6-0-v3-1-b3664570bd09@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNQQ7CIBBFr9KwFgPTQlNX3sO4sDC1GC0NIFGb3
 l2oMWk3k/+T/95MxKMz6MmhmIjDaLyxQyrlriCqvwxXpEanToCB5Bwq+vFBU04lZVQCRykFMKw
 0ScDosDOvRXY6/7p/tjdUIRvyojc+WPdevkWed3+xWIsjT6cRnWBKto1GeWytDXcz7JV9kKyOs
 IbrDQwplDVwpqFTrIItPM/zF9k5JrH1AAAA
X-Change-ID: 20261124-zstd-1-6-0-621e66520e4d
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3107;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=9D8I6eVJ1LKhPmDIxjTX614/GKbsARcn/qGNHJ0Qo3E=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrDUDQelvvUDVVzRLWIns7yFZo2PxmowOaa/i3H
 QQX+/Hv0W6JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaw1A0AAKCRDRgEFAKaOo
 NoxaEACSw6PrvWaNJm6jzlWAuOMjsMdvsvRkz15EbDEVPghD/g043RG53U+s9EukAAI2BPEQ0XY
 k3WthyforQTVTOfNDbkQDc2enwMrrWfVFUm2qYLGuTp+CN2Ph1FQlhOVShrfKj/xKfsVsGX47Dl
 Wdv7MA+elA5PqfW0SaiE7uPCU3wxCEOWcjw5pGa/8k3z4R0WmPvmLOY8wZl6UlaHu/Fa1SPwPwd
 4W/v423W/U1cETxbuLqnW9rVhYmXSJmt1jO41BLCWyUIOSTT6TaVfHlx8W/UfVtkWK0h3cQWP6i
 xNQwXaultFXNDnfNJWbTApY/Zk+gYOyRsx++9wzfGCIuMWt61/QR0ck7LRKblxRbuHjeYAFR7H0
 WVWoANRIFDpW/rjU0vU8ZJK4RLtD0Pm2AmePaFPA6nKjjaG0UrqlBeDT/teN7lMFRiIMAbXdUpo
 mPB2UPjNlFB7fDPRXwKDNgRQvgPphc5BS/eaxoncuEKuyxct0Qh6z3lrqDKGHic7tSsAXnBDZXw
 wIxEPuuTpbmFdvIiM2APBIzyq1Xvr0Ku/T5wjWepTaOwjm35+kG+zX+jDIIu4BIRI8iCgLM97C0
 J7K3cFfn2gzfpjDm7e1qgIPo88yZ3RT9ki0OU3CqnxJiab8urPC3Q3TaSV+0NB9iTSbxLVRIroo
 x+NhFFuAqBziOcQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 09:24:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251585

Add some PACKAGECONFIG knobs matching zstd's configuration knobs:

- bench toggles the integrated benchmark module (now disabled by default)
- compress toggles zstd compression support (enabled by default)
- dict compiles zstd with support for the integrated dictionary builder
  (now disabled by default)
- trace can display a stack backtrace when execution
  generates a runtime exception (now disabled by default)

The bench and dict options are required for the ptest suite: enable them
for targets when the ptest distro feature is enabled, native build don't
need it.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Changes in v3:
- add back bench + dict for ptests
- Link to v2: https://patch.msgid.link/20261127-zstd-1-6-0-v2-1-37210d2fc042@bootlin.com

Changes in v2:
- Patch 1/2 was merged.
- Adjust PACKAGECONFIG options names and the ones enabled by default.
- My mistake, but some options have to be passed in MOREFLAGS with Zstd,
  so define it at the recipe-level and set it based on PACKAGECONFIG.
- Link to v1: https://patch.msgid.link/20261125-zstd-1-6-0-v1-0-95f50c6b9de6@bootlin.com
---
 meta/recipes-extended/zstd/zstd_1.6.0.bb | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-extended/zstd/zstd_1.6.0.bb b/meta/recipes-extended/zstd/zstd_1.6.0.bb
index 6e4e07050a..4d27e795ba 100644
--- a/meta/recipes-extended/zstd/zstd_1.6.0.bb
+++ b/meta/recipes-extended/zstd/zstd_1.6.0.bb
@@ -22,9 +22,14 @@ UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 CVE_PRODUCT = "zstandard"
 
-PACKAGECONFIG ??= ""
+PACKAGECONFIG ??= "compress"
+PACKAGECONFIG:append:class-target = "${@bb.utils.contains("DISTRO_FEATURES", "ptest", " bench dict", "", d)}"
+PACKAGECONFIG[bench] = ""
+PACKAGECONFIG[compress] = ""
+PACKAGECONFIG[dict] = ""
 PACKAGECONFIG[lz4] = "HAVE_LZ4=1,HAVE_LZ4=0,lz4"
 PACKAGECONFIG[lzma] = "HAVE_LZMA=1,HAVE_LZMA=0,xz"
+PACKAGECONFIG[trace] = ""
 PACKAGECONFIG[zlib] = "HAVE_ZLIB=1,HAVE_ZLIB=0,zlib"
 
 # See programs/README.md for how to use this
@@ -32,8 +37,17 @@ ZSTD_LEGACY_SUPPORT ??= "4"
 
 EXTRA_OEMAKE += "V=1"
 
+# Extra configuration tweaks have to be passed in MOREFLAGS when compiling
+# zstd, which we define using our PACKAGECONFIG definition.
+ZSTD_MOREFLAGS = "\
+    ${@bb.utils.contains("PACKAGECONFIG", "bench", "", "-DZSTD_NOBENCH", d)} \
+    ${@bb.utils.contains("PACKAGECONFIG", "compress", "", "-DZSTD_NOCOMPRESS", d)} \
+    ${@bb.utils.contains("PACKAGECONFIG", "dict", "", "-DZSTD_NODICT", d)} \
+    ${@bb.utils.contains("PACKAGECONFIG", "trace", "", "-DZSTD_NOTRACE", d)} \
+"
+
 do_compile () {
-    oe_runmake ${PACKAGECONFIG_CONFARGS} ZSTD_LEGACY_SUPPORT=${ZSTD_LEGACY_SUPPORT}
+    oe_runmake ${PACKAGECONFIG_CONFARGS} ZSTD_LEGACY_SUPPORT=${ZSTD_LEGACY_SUPPORT} MOREFLAGS="${ZSTD_MOREFLAGS}"
     oe_runmake ${PACKAGECONFIG_CONFARGS} ZSTD_LEGACY_SUPPORT=${ZSTD_LEGACY_SUPPORT} -C contrib/pzstd
 }
 

---
base-commit: 39019629a4ad25557f120ec98305a4a2ad6a8558
change-id: 20261124-zstd-1-6-0-621e66520e4d

