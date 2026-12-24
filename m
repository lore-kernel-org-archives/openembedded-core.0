Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5217.1798099896705593206
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 00:11:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=ZMoq+4tS;
 spf=pass (domain: mvista.com, ip: 209.85.214.182, mailfrom: tkitano@mvista.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f45de3b78eso4780735ad.2
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 00:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798099896; x=1798704696; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJo+5A6uP6CKyUSqWeZBDGAP9s8SLS1czk48cyvPqSI=;
        b=ZMoq+4tSPnnxn08NKghWDtx+4mlzdbe8x7sTSVgCYi5IuL91WjKFUHOT8d0wc75WTo
         AhwiF6VssNY1hk9MpAMEGhfCSApKtlNnuUnZ+KY8XCOd0WEm9p3XEeP8VC1pd/ymZp6q
         VJTi4FzLHepsUueJLBlk5M8PGPOSnbwtLqO0w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099896; x=1798704696;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJo+5A6uP6CKyUSqWeZBDGAP9s8SLS1czk48cyvPqSI=;
        b=Ou8f4Jp2LnFoqTEL5hpHrdd8JGhvcmXGoqvGzYU+59+ZaEHF2lbokeqXvb2YnIBBw+
         /UQdrHmtF4GjnF9jg/UcLM+x5plnhM78IPprIkXcP/5yjq8oeI14U+RaULouBvpHIKB0
         TPQ3CUe9Vul0vB3yFwKh8yuw5i1YLmtZCuG6mNuvQkpwP88bQXR7jAPA/m0JSAvyceSj
         mOh+CU0328O/bCjjSrEjzKTyv3zLWngYoo7QB5qzffKMPxNGOCT+y/bMz/I5xzGK4/ma
         vkXnbQVfUypcwKmeW6c8KQoPSYmdJO4CHeo4V2bI0UkpKJnnQMg5UVXKnr8heDUNfQ3g
         mt8g==
X-Gm-Message-State: AB4q+uFxqZYpN7m2zeYKjIusONJoLjdPM+cKDEqNebMeYacTWHul6+0U
	eZkneFwPWPlbpcCj1FqTGe7qBpbDp9XComTwYWAKUlGTSTekKa5qsMZof5hqFJITKT/1VQ/Nae2
	wHLy5lcg=
X-Gm-Gg: AZFdTZdD19mtEdZNJTviPfGbf+x4LYRfvAOZ5CVDPUkYq/5ZIRQXeUthX66q65YEruF
	jxe4QEymCDoEwF+sZ1nLDbhAcVhmBaRgHpArE0bt8EYnqFuymtJ3g1V0gNDSZ0R+jhodkjCOb8U
	AhnE++ENArlhXSr66AtYIYVLxmFp0PQ3vBF+eKs5KQVouohGA577md0RV5zgMJ9TGFXEOMjjLLZ
	6jQ6elvn0eUo4vxWHqcpkSjvFswfBgkuCIgaeDWsFrnSruT+2lTViJT6an3/1G4T7tpAIbNJHdO
	fSrK3KhC7VGXpQnTHnzWDO1Nn2hCOkloqI1iBR7o80KjgJ64y5G+zoGNTb51nhiTNqZ/R61m4mE
	BFqN9s403zBaZDz8jimhBJjDMQOEiODbGewmAFk4pU/FKJ2XW5JVW6YVN2L84M2i89BxrTywQts
	0k50YN8qhJdRX8v0txLDi05diLOH+5xD3TWhnwvhoV6XVEWwXigUTYZsV27cuDqAiHX64Y4G8+P
	jqk2ZEfoAVOJ5JmPrqA16dDt7455+42e/jD+zu8T++BFPtIY53x/Rk+B9L40R88ddCk6/N1JPzC
	wJVN8Y7mBWdf4oGngJhIteUuKtLVDlnanOrBAKe56YahcL5zmIKPW1IRnis=
X-Received: by 2002:a05:7301:6492:b0:389:9ecb:135c with SMTP id 5a478bee46e88-38b145aaecemr9172087eec.0.1798099457249;
        Thu, 24 Dec 2026 00:04:17 -0800 (PST)
Return-Path: <tkitano@mvista.com>
Received: from localhost.localdomain ([219.101.195.210])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm14096686eec.23.2026.12.24.00.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:04:16 -0800 (PST)
From: tkitano@mvista.com
To: openembedded-core@lists.openembedded.org
Cc: Takayuki Kitano <tkitano@mvista.com>
Subject: [scarthgap][PATCH] e2fsprogs: fix inode checksum error when creating orphan file
Date: Thu, 24 Dec 2026 17:03:59 +0900
Message-ID: <20261224080359.3387447-1-tkitano@mvista.com>
X-Mailer: git-send-email 2.44.4
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 08:33:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253642
Content-Type: text/plain; charset="utf-8"

From: Takayuki Kitano <tkitano@mvista.com>

Fixes [YOCTO #16488]

Backport upstream commit 6e776e87051268b7356ad6a244db0a5ac1c10dd5.

e2fsprogs 1.47.0 can fail when creating an ext4 filesystem
with the following error:

mkfs.ext4: Inode checksum does not match inode while creating orphan file

The issue has been fixed upstream in e2fsprogs 1.47.1 and later.
Backport the upstream fix to scarthgap.

Bugzilla: https://bugzilla.yoctoproject.org/show_bug.cgi?id=16488

Tested with:
bitbake e2fsprogs
Formatting an eMMC partition with mkfs.ext4

Signed-off-by: Takayuki Kitano <tkitano@mvista.com>
---
 ...truncate-the-orphan-file-inode-if-it.patch | 58 +++++++++++++++++++
 .../e2fsprogs/e2fsprogs_1.47.0.bb             |  1 +
 2 files changed, 59 insertions(+)
 create mode 100644 meta/recipes-devtools/e2fsprogs/e2fsprogs/0001-libext2fs-don-t-truncate-the-orphan-file-inode-if-it.patch

diff --git a/meta/recipes-devtools/e2fsprogs/e2fsprogs/0001-libext2fs-don-t-truncate-the-orphan-file-inode-if-it.patch b/meta/recipes-devtools/e2fsprogs/e2fsprogs/0001-libext2fs-don-t-truncate-the-orphan-file-inode-if-it.patch
new file mode 100644
index 0000000000..0f94988325
--- /dev/null
+++ b/meta/recipes-devtools/e2fsprogs/e2fsprogs/0001-libext2fs-don-t-truncate-the-orphan-file-inode-if-it.patch
@@ -0,0 +1,58 @@
+From 6e776e87051268b7356ad6a244db0a5ac1c10dd5 Mon Sep 17 00:00:00 2001
+From: Theodore Ts'o <tytso@mit.edu>
+Date: Fri, 25 Aug 2023 17:28:01 -0400
+Subject: [PATCH] libext2fs: don't truncate the orphan file inode if it is
+ newly allocated
+
+In ext2fs_create_orphan_file(), don't try truncating inode for the
+orphan file if ext2fs_create_orphan_file() allocated the inode.  This
+avoids problems where the newly allocated inode in the inode table
+might contain garbage; if the metadata checksum feature is enabled,
+this will generally result in the function failing with a checksum
+invalid error, but this can cause mke2fs (which calls
+ext2fs_create_orphan_file) to fail.
+
+Upstream-Status: Backport [https://github.com/tytso/e2fsprogs/commit/6e776e87051268b7356ad6a244db0a5ac1c10dd5]
+Signed-off-by: Theodore Ts'o <tytso@mit.edu>
+---
+ lib/ext2fs/orphan.c | 21 ++++++++++-----------
+ 1 file changed, 10 insertions(+), 11 deletions(-)
+
+diff --git a/lib/ext2fs/orphan.c b/lib/ext2fs/orphan.c
+index e25f20ca..c2f83567 100644
+--- a/lib/ext2fs/orphan.c
++++ b/lib/ext2fs/orphan.c
+@@ -127,22 +127,21 @@ errcode_t ext2fs_create_orphan_file(ext2_filsys fs, blk_t num_blocks)
+ 	struct mkorphan_info oi;
+ 	struct ext4_orphan_block_tail *ob_tail;
+ 
+-	if (!ino) {
++	if (ino) {
++		err = ext2fs_read_inode(fs, ino, &inode);
++		if (err)
++			return err;
++		if (EXT2_I_SIZE(&inode)) {
++			err = ext2fs_truncate_orphan_file(fs);
++			if (err)
++				return err;
++		}
++	} else {
+ 		err = ext2fs_new_inode(fs, EXT2_ROOT_INO, LINUX_S_IFREG | 0600,
+ 				       0, &ino);
+ 		if (err)
+ 			return err;
+ 		ext2fs_inode_alloc_stats2(fs, ino, +1, 0);
+-		ext2fs_mark_ib_dirty(fs);
+-	}
+-
+-	err = ext2fs_read_inode(fs, ino, &inode);
+-	if (err)
+-		return err;
+-	if (EXT2_I_SIZE(&inode)) {
+-		err = ext2fs_truncate_orphan_file(fs);
+-		if (err)
+-			return err;
+ 	}
+ 
+ 	memset(&inode, 0, sizeof(struct ext2_inode));
+
diff --git a/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.0.bb b/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.0.bb
index 0288854527..234074d774 100644
--- a/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.0.bb
+++ b/meta/recipes-devtools/e2fsprogs/e2fsprogs_1.47.0.bb
@@ -5,6 +5,7 @@ SRC_URI += "file://remove.ldconfig.call.patch \
            file://ptest.patch \
            file://mkdir_p.patch \
            file://0001-libext2fs-fix-std-c23-build-failure.patch \
+           file://0001-libext2fs-don-t-truncate-the-orphan-file-inode-if-it.patch \
            "
 SRC_URI:append:class-native = " \
            file://e2fsprogs-fix-missing-check-for-permission-denied.patch \
-- 
2.44.4

