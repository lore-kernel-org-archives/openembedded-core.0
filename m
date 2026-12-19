Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19125.1797702979288935022
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=i2c+3B5i;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso25584185e9.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702978; x=1798307778; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uLvdz6qrjg8GRnp7vdmcJTwKaGAZFCNpMsPaIj/ZNNA=;
        b=i2c+3B5iRtZ0z/78xgphnTjaq02ix4121N2cc+Zqy1s2YbJOlJbJN1YN+GFC6SHWis
         tWKix0xYS6SshdCfbTvcwvPBM8qszqwAe4BQ8LdoOpW/NwaB69WTdussy97+8z/3OO1w
         Sd0qntabVItR7qw75z8zKs3Chng4oWYO+qs0sBswjKH1L+AXN3LCowY0oYMcHZLeBjMH
         e3Xdn+Rg0rBrzcjzTNBKr/cuKt++b0VJJjKeStGrUckxhywtZg/Y/gwx5eJiD33/HFHA
         iSUEQJIT/Z3X8FY7i3Fa9lgCromksdiqhV7rd5fPsB8m/c6cxgG+s2yuow2L3+7/8ebW
         7STQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702978; x=1798307778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uLvdz6qrjg8GRnp7vdmcJTwKaGAZFCNpMsPaIj/ZNNA=;
        b=mav+0p9mQOEdmUHpAgv3rTbFkvNzxThnk7G/QwGRJXCPMBPZVDU/E64sgdRTKcou3o
         jwL4m1mso+a+1gJFZRLU1PydmkOtMZmsNdQ27UZ+DKTG6WVl7ShS7Kxh4kbmSUp5DtD5
         Olfg4xQdCCNp2SfNs6D92JURHHlMBbvNPPbgxqKIe0IpBSc9jEgsV5R6uByUMtO3Yr2i
         vTtCzhtV69yWXhX5gojQ+cjmKn1Jw6poXuUHBd5o0St0Z2p8HFL0I0QU12Gj1HoNLs6n
         JBa+KUfI39j0RnqjZB1S/V/j0njqIrGxMT3rzndi7cyBzTWhDqve0G3knOBR523SeXpO
         lOeg==
X-Gm-Message-State: AB4q+uFzISoaNj5md9PfZ72tLYOVQRn1W1MB+nk1zXMqIjqP5gpj/m29
	OJ7jKVPsjmKa37mu3BHlxAbRCJ1atUM6uEA0TV/5beNdAZa/7CAZaK/K0TPq8PPfRItXF8zNGfC
	QT4sMhik=
X-Gm-Gg: AZFdTZfB3AEj4O2qQPuKoSma0qZEAFSTRnU/Gn2/1DYD+E4ZMTPdPUrfI+eIG+ETbc1
	0w5mTFxKNohadflTedmedDX+iw8oSigsbZEtodwJD583bbvs/gjYjFyMV8XXZfTBl0pqU46TnbK
	Vv+So4NSOwTmHxJb4tfXL0aXHBsRFsg/NYhXH7+Opu3r8oaUpCagnHXY9gxn1lL1w8BULF3QlMV
	zx/EsGu+pcv+aUlQfaw86/ZKkxLp472voRr6qiHCWUpEPGpGAiQIGRFJA8C0A2Gm50lKY80mASq
	hht3LECrXqZIejmRU5U0NKi0r6RkYdFIMveHquLQum5X1Hq6YO7rY7RiKr+qGEn5aiQZ+4emXmZ
	28fYcoxT+iVdRZb/SDp2vKO66EDKAXn9nVoki5Thl1Tqn8zyK8uRUvtWTQcUGix4yfEFgK+WtZg
	AKGJNFS/LzllHWDUQ4n+7aP2royv/+0fFqTprrcDw4Br0f1d1ROElBm3FRhhku4o/Koaw+rCO2B
	a4B/XouXJ91F6eLjObe8AX1zZ/bx42fLNjL12rxKg+AvpklpntQgb1gu1xRMjdaiBhiw2B91gbE
	vwkGN8sniXGSONVcAxranlrYuXVMIRbk+DvXUWqORszkiQ/b8+cRypOnFFy9n005iQdGQqRGaHU
	ovsZ7EZpbF7/rJ1lAVGLHhDh73OxEYQewrPfFsWshBlN3ZGWQitH9RO9OZs0ltFmkWonEbKZI
X-Received: by 2002:a05:600c:1d25:b0:4bd:a0a3:4dab with SMTP id 5b1f17b1804b1-4bdb256f797mr38070395e9.29.1797702977746;
        Sat, 19 Dec 2026 09:56:17 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.17
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:17 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 21/25] image_types: keep the rootfs mtimes in ext2/3/4 images
Date: Sat, 19 Dec 2026 18:54:24 +0100
Message-ID: <48d685a8016fe64b0a3b3173fa8515f2c8a4e2ad.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253403
Content-Type: text/plain; charset="utf-8"

From: Alex Kiernan <alex.kiernan@gmail.com>

mke2fs reads SOURCE_DATE_EPOCH from the environment and clamps the time
of every inode it creates to it. bitbake exports the image's
SOURCE_DATE_EPOCH, which is older than the REPRODUCIBLE_TIMESTAMP_ROOTFS
that reproducible_final_image_task gives every file, so an ext image
carries different mtimes from a tar or squashfs image of the same rootfs,
and anything recorded against the rootfs mtimes, such as the fontconfig
caches, is wrong in it.

Give mke2fs the rootfs mtime instead, as oe_mksquashfs does for
mksquashfs. It is just as fixed, so the image stays reproducible.

This changes the times stamped into an ext image. Every inode's atime,
ctime, mtime and crtime, and the superblock's created, last write and
last checked times, move from the image's SOURCE_DATE_EPOCH to
REPRODUCIBLE_TIMESTAMP_ROOTFS. An image recipe has no source of its own,
so its SOURCE_DATE_EPOCH is SOURCE_DATE_EPOCH_FALLBACK; with the
bitbake.conf defaults for that and REPRODUCIBLE_TIMESTAMP_ROOTFS, the
times move from 1302044400 (2011-04-05) to 1520598896 (2018-03-09).

Where a distro sets REPRODUCIBLE_TIMESTAMP_ROOTFS earlier than
SOURCE_DATE_EPOCH the inode times were not clamped and only the
superblock times change. The directory hash seed is still derived from
SOURCE_DATE_EPOCH and does not change. An ext image therefore differs
from one built before this change.

AI-Generated: Claude Opus 5.5 (Claude Code)
Signed-off-by: Alex Kiernan <alex.kiernan@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 2096871145c16d3b534a252951b960f1306740c1)
Note for wrynose: 8d1d548e36 ("image_types: make oe_mkext234fs
reproducible") is not in this branch. Only the inode times and the
superblock creation time change here. The last write/last checked times
and the directory hash seed are still set at build time, as before.

Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/classes-recipe/image_types.bbclass | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta/classes-recipe/image_types.bbclass b/meta/classes-recipe/image_types.bbclass
index 326602d960b..79b9ffb9dd3 100644
--- a/meta/classes-recipe/image_types.bbclass
+++ b/meta/classes-recipe/image_types.bbclass
@@ -81,6 +81,12 @@ oe_mkext234fs () {
 		extra_imagecmd=$@
 	fi
 
+	# mke2fs reads SOURCE_DATE_EPOCH itself and clamps every inode time to it,
+	# so give it the time the rootfs files carry, as oe_mksquashfs does.
+	if [ -n "$SOURCE_DATE_EPOCH" ]; then
+		export SOURCE_DATE_EPOCH=$(stat -c '%Y' ${IMAGE_ROOTFS})
+	fi
+
 	# If generating an empty image the size of the sparse block should be large
 	# enough to allocate an ext4 filesystem using 4096 bytes per inode, this is
 	# about 60K, so dd needs a minimum count of 60, with bs=1024 (bytes per IO)
