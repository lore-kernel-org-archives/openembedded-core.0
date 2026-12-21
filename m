Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49593.1797858609599035375
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:10:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=F+gpTE1t;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 59D8941A3C;
	Mon, 21 Dec 2026 13:10:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797858609;
	b=TiUXq8Eb09tcia3nT8uZAXVKhTla2AFgtSbhcbt3aZ2bP1eQlddRH4zbaUQpIoNKmrOU
	 9BER07QCawmV5D6JYxiYBtS1LSjh3gsRqgdGA942F9vDvjPZ2Ax7urDwNhAKdsm6tinTU
	 k7DusPVDmBPi4skCj5Cujx3MnZOx5BMsqI+TOMMY/DRDV2Rxpn/m2AWadSYdg/rZS0Yjr
	 PgE85ryzpqNuyoLvXUxOmzKccvszRjcyy33FmM5FIVyviCZ+mzDz/VEgmaZCU4Z/ZLOMt
	 Qgzo8pRuTL+4sW8Kvrx/I9jZYKCcrIP7g8uzfY2VZAR26bmauxCGgCEzeQBM+ndIbzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797858609;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6CMfMga/8VC7CrQZP9esdnOj6VbkTaRsKsIkujRfAT8=;
	b=1PBnIbLKfP7TDYi4YcD22nRPczIhXROYzxwsVwO9fh2ZAsTf6wpZnaa5abCmDFkElCZe
	 2AJL+lfmjsr2d2ln6A+9CDPrgpitG/pJZvhbHYQg8O/Kwy5sdizbL15+1wg/sIh71PTet
	 OSaMTE7JZkVBAog2OtAlCzmCUbPQABCuVrb3dDyIWlJ4jLxzCaakGYd4gcQWCmkgpAcUe
	 tvh6zsl6tiWP4xyV7wwPoyc7PwZsE5bGU2ESfNhqGUsA3lxtSSQ/tqpR7zsZrq+74dF+c
	 NPtBhOCOoKdxuulTe0m1DoFMpm7b6calgznOINGXguIcAYWSbD7N5ZrH7aaTX7P0lmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE6851F000E4;
	Mon, 21 Dec 2026 13:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858609;
	bh=6CMfMga/8VC7CrQZP9esdnOj6VbkTaRsKsIkujRfAT8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F+gpTE1tmtUQpd4pWwADnncgf4W/2ZGTxiz+cmF/gRt7dsNzRMPE2BA/mg3RhXgbq
	 J5mFu5ls3jbghVP1FctxVZXdYoXoELyY1fCsUdt2pIoMT8BqLkZrfbVMFYXnWjLN0S
	 I/ZmgEhOZWlhFh8DXsm43mh56q90P/Pv/qbHUHZJG04puzmmYZC0dpCxsCgEBTmJdm
	 uuMIeFGGrZSq+HonKz7PKkg0ZXEtrGehB3MHz1fnJhwoxlaiQyUofWQzJqzNZpAm99
	 4QpFgtYIBfG/v/Ap3coIG2vSbB8CXrO1yCOADmXzznCnDS6fkYo9yuSwZiogeUhEJd
	 w+kqft+BsZt0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F2D556264;
	Mon, 21 Dec 2026 13:10:06 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Mon, 21 Dec 2026 13:10:01 +0000
Subject: [PATCH 7/8] busybox: fix CVE-2026-124742
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-busybox-cves-v1-7-a81b58ff5f41@ericsson.com>
References: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
In-Reply-To: <20261221-busybox-cves-v1-0-a81b58ff5f41@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>, 
 Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797858603; l=8615;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=ipVFzipuIbeUOscWmMIwz3BEvBsEaYh/RVfG/P7B9Po=;
 b=S3AeOGRr1wn6A1XFux4Zp+q1DpVuJfqb9MLqqX6FLe5gUkTRLxjvPJXojPhQPdX3xlbtRqooy
 4kSL2FTgtdoBb1l834TgQvCeSgfJa/5pBSDJeg/sE0t5zJuDi7HL8v7
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:10:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253468

From: Daniel Turull <daniel.turull@ericsson.com>

Backport the upstream fix [1] for CVE-2026-124742 [2], a divide-by-zero
in the volume_id FAT prober when a crafted image has
sectors_per_cluster set to zero. The CVE record [2] lists [1] as the
fix; see also the Red Hat report [3].

Tested with busybox ptest: no regressions.

[1] https://github.com/vda-linux/busybox_mirror/commit/b7c89c493a889e749d98cd9b7fd55be124639215
[2] https://www.cve.org/CVERecord?id=CVE-2026-124742
[3] https://bugzilla.redhat.com/show_bug.cgi?id=2571620

AI-Generated: Uses Kiro (commit message only)
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-124742.patch          | 172 +++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |   1 +
 2 files changed, 173 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-124742.patch b/meta/recipes-core/busybox/busybox/CVE-2026-124742.patch
new file mode 100644
index 0000000000..4d32a24c7f
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-124742.patch
@@ -0,0 +1,172 @@
+From f61b5115264b91881d926fd240b3d1f51eb96937 Mon Sep 17 00:00:00 2001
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
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/b7c89c493a889e749d98cd9b7fd55be124639215]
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
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-core/busybox/busybox_1.38.0.bb
index 178194846a..55f2477c72 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -70,6 +70,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-108119-02.patch \
            file://CVE-2026-88831.patch \
            file://CVE-2026-88840.patch \
+           file://CVE-2026-124742.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


