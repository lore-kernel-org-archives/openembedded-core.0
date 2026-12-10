Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21598.1796912154710263365
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:15:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=KgMQHFkp;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 69B1345A28;
	Thu, 10 Dec 2026 14:15:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912154;
	b=TWfSzEYzjoBr+sD4kQhongat9aP8CXpmU942T3OwS9yrj4+uVL2Ei0Nv9DQ8wriyL0TM
	 NEvGhuS0QP4fDeBhmctnxgY8JP69LrZoUvmrRUKh8xLEKNMux/hXuAzZ0ashhEJ9pnMJD
	 8Rp2HYNEbL6QCzTuOzO9I+mNuYdtCw2lPbLSeXhD0cVI/uIosfx/ggqqdUD65pXDpiKez
	 hdw4rcveSDslmdUh0sfEZ7K9N4l7dsnWIiQebRgDPaXhtN8pEtGTBWWaURfJ7dC3GZ8L7
	 kZbshhcRi6Je3qHYZSTwKRxQjWbSsa6c52TrZlXHaKmOgEs5ygERo4qasgawI7TlHZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4VpPpedxQ0/j05hmlqpj3m1w3ZV81mni+mN8uBWz9qE=;
	b=Mu5SWsdBBXmDVG/COGX2693pcgg1nsp738mkxyFZW4nN7MlWr7xqrDcfCFmpOOBq0GVv
	 17/qHAw+JhwxyxZ45i2MvGDabg7hDsBhF5FU3gWSJAnDwFE82ZiUdlfMJjCnD4RuaOfeQ
	 Z0T04tlq7VaeqqVQDWpUY2eDBSEQk71HhR8yzXgdRXZbva8z0E/XiSo/PIFSMWa6kHbGE
	 2qndUYBONmRxwXZK919ymmFpjrLcu2xSMdwqAj2X6uWGSS6lSPs1qNa9CGpb6+XwvF2/L
	 5L8bh25T2+nNIuIhThZTXmxWLts/gi3Ck3LpTbJtMMQs+FhzT+cItgACZhUMU+Tunhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF8D21F00A14;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912154;
	bh=4VpPpedxQ0/j05hmlqpj3m1w3ZV81mni+mN8uBWz9qE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KgMQHFkpz0Lt7B7x+yrc1h0Zl5vyJEd6xfflMgj0JqhJodhyrqBrBAXZRzCCwv4cg
	 vYamJG3+RzqXItT82yzDLAf6jZ+Txz8l9kacbzvaHDHUTnUpUcq52qoyppSGmiEbye
	 KrIdDCaS5UR4W4o3eajp5DDAVTF//rNmICbLBeWdhRzLyZDRH+RDZTggF+o+vBRDPR
	 XTOElBESXHjXQyVJPnF+seGXVh3kjodN+TOPLLDipuJzltU4fvh+uNDkv0mafcVAZI
	 feCsqEgsOu6MqBJVLmptJ08qjw+GuyfNS+TiTf1qH9D9T1FEUgT8imaVOWwNnF+Omj
	 Xl8OFwRrZOuPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 613B7520C4;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:15:42 +0000
Subject: [wrynose][PATCH 6/7] busybox: fix CVE-2026-124742
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-6-131ccc42f758@ericsson.com>
References: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912150; l=8461;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=GdCcEAABu2B9+Hgqq/qFJ0wRVo02uV/BWTRCb5lGgUg=;
 b=s4S5LL2CjPphfBGjWxjaiQCD5GLgptjuyx0bE/+oLqJD6qiJYofo82H4OQkB0wZNZfh915KYn
 O9ta0bKY/qvBM3HHybyMHMPUAYu1UEBmby2XOS0aV7v26lqlWD7Fq/x
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:15:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252534

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-124742.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-124742
  https://www.cve.org/CVERecord?id=CVE-2026-124742
  https://osv.dev/list?q=CVE-2026-124742

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/b7c89c4 [nvd]

Tested with ptest:
Before: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0
After: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-124742.patch          | 172 +++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.37.0.bb        |   1 +
 2 files changed, 173 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-124742.patch b/meta/recipes-core/busybox/busybox/CVE-2026-124742.patch
new file mode 100644
index 0000000000..4d6fac1bcc
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-124742.patch
@@ -0,0 +1,172 @@
+From 6375ce985b7e996ae407f98bb46be81cc97b28bb Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Sun, 8 Nov 2026 18:25:22 +0100
+Subject: [PATCH] volume_id/fat: prevent possible division by zero and crash
+
+function                                             old     new   delta
+volume_id_probe_vfat                                 830     841     +11
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-124742
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/b7c89c4]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ util-linux/volume_id/fat.c | 91 +++++++++++++++++++-------------------
+ 1 file changed, 46 insertions(+), 45 deletions(-)
+
+diff --git a/util-linux/volume_id/fat.c b/util-linux/volume_id/fat.c
+index fe3750880..176d33655 100644
+--- a/util-linux/volume_id/fat.c
++++ b/util-linux/volume_id/fat.c
+@@ -39,41 +39,43 @@
+ 
+ struct vfat_super_block {
+ 	uint8_t		boot_jump[3];
+-	uint8_t		sysid[8];
+-	uint16_t	sector_size_bytes;
+-	uint8_t		sectors_per_cluster;
+-	uint16_t	reserved_sct;
+-	uint8_t		fats;
+-	uint16_t	dir_entries;
+-	uint16_t	sectors;
+-	uint8_t		media;
+-	uint16_t	fat_length;
+-	uint16_t	secs_track;
+-	uint16_t	heads;
+-	uint32_t	hidden;
+-	uint32_t	total_sect;
++	uint8_t		sysid[8];            /* 003 name - can be used to special case partition manager volumes */
++	uint16_t	sector_size_bytes;   /* 00b bytes per logical sector */
++	uint8_t		sectors_per_cluster; /* 00d sectors/cluster */
++	uint16_t	reserved_sct;        /* 00e reserved sectors (sector offset of 1st FAT relative to volume start) */
++	uint8_t		fats;                /* 010 number of FATs */
++	uint16_t	dir_entries;         /* 011 root directory entries */
++	uint16_t	sectors;             /* 013 volume size in sectors */
++	uint8_t		media;               /* 015 media code */
++	uint16_t	fat_length;          /* 016 sectors/FAT, must be 0 for FAT32 */
++	uint16_t	secs_track;          /* 018 sectors per track */
++	uint16_t	heads;               /* 01a number of heads */
++	uint32_t	hidden;              /* 01c hidden sectors (sector offset of volume within physical disk) */
++	uint32_t	total_sect;          /* 020 volume size in sectors (if sectors == 0 at offset 013) */
+ 	union {
+ 		struct fat_super_block {
+-			uint8_t		unknown[3];
+-			uint8_t		serno[4];
+-			uint8_t		label[11];
+-			uint8_t		magic[8];
++			uint8_t		unknown[3];      /* 024 drive number,flags,ext_boot_sign(0x28/0x29)*/
++			uint8_t		serno[4];        /* 027 volume serial number */
++			uint8_t		label[11];       /* 02b volume label (exists if ext_boot_sign=0x29) */
++			uint8_t		magic[8];        /* 036 typically "FATnn" (exists if ext_boot_sign=0x29) */
+ 			uint8_t		dummy2[192];
+ 			uint8_t		pmagic[2];
+ 		} PACKED fat;
+ 		struct fat32_super_block {
+-			uint32_t	fat32_length;
+-			uint16_t	flags;
+-			uint8_t		version[2];
+-			uint32_t	root_cluster;
+-			uint16_t	insfo_sector;
+-			uint16_t	backup_boot;
+-			uint16_t	reserved2[6];
+-			uint8_t		unknown[3];
+-			uint8_t		serno[4];
+-			uint8_t		label[11];
+-			uint8_t		magic[8];
+-			uint8_t		dummy2[164];
++			uint32_t	fat32_length;    /* 024 sectors/FAT */
++			uint16_t	flags;           /* 028 bit 8: fat mirroring, low 4: active fat */
++			uint8_t		version[2];      /* 02a major, minor filesystem version (I see 0,0) */
++			uint32_t	root_cluster;    /* 02c first cluster in root directory */
++			uint16_t	insfo_sector;    /* 030 filesystem info sector (usually 1) */
++			uint16_t	backup_boot;     /* 032 backup boot sector (usually 6) */
++			uint16_t	reserved2[6];    /* 034 unused */
++			uint8_t		drive_number;    /* 040 BIOS drive number */
++			uint8_t		reserved3;       /* 041 unused */
++			uint8_t		ext_boot_sign;   /* 042 0x29 if fields below exist (DOS 3.3+) */
++			uint8_t		serno[4];        /* 043 volume serial number */
++			uint8_t		label[11];       /* 047 volume label */
++			uint8_t		magic[8];        /* 052 typically "FATnn" */
++			uint8_t		dummy2[164];     /* 05a */
+ 			uint8_t		pmagic[2];
+ 		} PACKED fat32;
+ 	} PACKED type;
+@@ -152,24 +154,27 @@ int FAST_FUNC volume_id_probe_vfat(struct volume_id *id /*,uint64_t fat_partitio
+ 	if (vs == NULL)
+ 		return -1;
+ 
++	/* cluster size check */
++	if (vs->sectors_per_cluster == 0
++	 || (vs->sectors_per_cluster & (vs->sectors_per_cluster-1))
++	) {
++		return -1;
++	}
++	/* ^^^ ensuring nonzero _before_ "goto valid"s below, or else DIV/0 later */
++
+ 	/* believe only that's fat, don't trust the version
+ 	 * the cluster_count will tell us
+ 	 */
+ 	if (memcmp(vs->sysid, "NTFS", 4) == 0)
+ 		return -1;
+-
+ 	if (memcmp(vs->type.fat32.magic, "MSWIN", 5) == 0)
+ 		goto valid;
+-
+ 	if (memcmp(vs->type.fat32.magic, "FAT32   ", 8) == 0)
+ 		goto valid;
+-
+ 	if (memcmp(vs->type.fat.magic, "FAT16   ", 8) == 0)
+ 		goto valid;
+-
+ 	if (memcmp(vs->type.fat.magic, "MSDOS", 5) == 0)
+ 		goto valid;
+-
+ 	if (memcmp(vs->type.fat.magic, "FAT12   ", 8) == 0)
+ 		goto valid;
+ 
+@@ -184,23 +189,15 @@ int FAST_FUNC volume_id_probe_vfat(struct volume_id *id /*,uint64_t fat_partitio
+ 	) {
+ 		return -1;
+ 	}
+-
++//TODO: the above check is bogus, FAT partitions are not required to contain boot code
+ 	/* heads check */
+ 	if (vs->heads == 0)
+ 		return -1;
+-
+-	/* cluster size check */
+-	if (vs->sectors_per_cluster == 0
+-	 || (vs->sectors_per_cluster & (vs->sectors_per_cluster-1))
+-	) {
+-		return -1;
+-	}
+-
++//TODO: the heads value is meaningless (and unused) on most modern storage
+ 	/* media check */
+ 	if (vs->media < 0xf8 && vs->media != 0xf0)
+ 		return -1;
+-
+-	/* fat count*/
++	/* fat count */
+ 	if (vs->fats != 2)
+ 		return -1;
+ 
+@@ -227,6 +224,7 @@ int FAST_FUNC volume_id_probe_vfat(struct volume_id *id /*,uint64_t fat_partitio
+ 	fat_size_sct = le16_to_cpu(vs->fat_length);
+ 	if (fat_size_sct == 0)
+ 		fat_size_sct = le32_to_cpu(vs->type.fat32.fat32_length);
++//TODO: zero here means it's not a FAT volume (FAT table can't have zero sectors). > 0x7fffffff bogus too
+ 	fat_size_sct *= vs->fats;
+ 	dbg("fat_size_sct 0x%x", fat_size_sct);
+ 
+@@ -250,6 +248,9 @@ int FAST_FUNC volume_id_probe_vfat(struct volume_id *id /*,uint64_t fat_partitio
+ 	if (cluster_count > FAT16_MAX)
+ 		goto fat32;
+ 
++//TODO: check "dir_entries != 0"? It can't be zero for FAT12/16
++//TODO: check "vs->fat_length != 0"? FAT12/16 must use this 16-bit field for FAT sector count, only FAT32 can fall back to vs->type.fat32.fat32_length
++
+ 	/* the label may be an attribute in the root directory */
+ 	root_start_off = (reserved_sct + fat_size_sct) * sector_size_bytes;
+ 	dbg("root dir start 0x%llx", (unsigned long long) root_start_off);
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-core/busybox/busybox_1.37.0.bb
index 3f89d5b10b..e7473e70d2 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -72,6 +72,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-88839.patch \
            file://CVE-2026-88831.patch \
            file://CVE-2026-108119.patch \
+           file://CVE-2026-124742.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


