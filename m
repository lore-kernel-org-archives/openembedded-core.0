Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8313.1796855573311313240
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=mdUBvSZx;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2466f8f.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855572; x=1797460372; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LEwi1E9wLnqJPqaY8VLDkptIkRvrva4BV6fpmi6O1Gw=;
        b=mdUBvSZxHgIXNHuohlCRW2tzGz2vFsAcmv94sKg3G6Es/Xxd5XcRv6p8EIKK6uBSvn
         WDwXMz9smKtfbjchLOC5ZLladoX0tgjJ3HbjzL5IxiC0rZyG0LEsR/IbxyeOW16oX2o/
         ugZgWdqIZKX5r92XxGypjbg9gEKPplbb1TRjnXu0AYROxIIlEUf1hsV1VzZ/oefwtLg1
         aq85jjrq27TrXIjJrquRxE9lu2EV56xCSHTnAajE/J7198lHWDAMZ+ZM7PbutZfz12yV
         vVslyqkkFs/a8GF5a61YlgeddBpQcwqolmrpKrhwrcnBLP8VNI09D9w1whlvi61NAz91
         xWrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855572; x=1797460372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LEwi1E9wLnqJPqaY8VLDkptIkRvrva4BV6fpmi6O1Gw=;
        b=zhBFAtgMoHAcDO+wNSlZ967e69OMBqU3hJX6aRKUYJW662WhpKAcdz+EHi62OAtdhG
         eDtcfpcMIAFDzK1oj4/l/o762yZGdjnoqnIy4Q7U6SSL/8p1so2rdhnxaJO+1Te+f62r
         tSdgV3SSCjlofjiE2x7g/BkxMdjy8xDLMqLoWZ/e3tlnbqcvgAVDeccIsWly0edksfe/
         ugmawmEa7fhSkgZK0qrHyl6o0et3xrIii9VIer6dohOrx5YJ34CcvpCr3c+F2wnhiWhE
         2G4E/jqtaKoLlm7ZuWdRhnT+9PZ1WmABuvhjC6JC2PqBKh2IPhyr/mvWFkwnx4tfFNxy
         jV1g==
X-Gm-Message-State: APuU4Z/Teu5m7OARr/55d+bUXIvvVuJTycaceCGbbb56cuzwXSto4iqH
	OY243uGMv4yMwRITJiMkop/NHN+WHIOWBX75rXiJgg+/gj2V2BZh98c2KmuHphn7z9eIFk7pHJe
	oJ72wRjg=
X-Gm-Gg: AZFdTZcbfmeEyS+Xe1K7Sxv1BINOjFuKC2u1XgD/VmrJR+BeCLBvZJ5FJ6WewZeOaHr
	7nXUrgaRJLi67+WIYmPIT7dook9YLEbdPdakjsVFbiDLzgkYJYA0B84cDh3iD/QHCwST9V2DVmb
	oXig2voV8FQCtsPxIsg91ggIu/L2X3UhmkdNctXIzLQOAnFbqGn3AXw7dKJdTJ2IdgfaILwOWK1
	9/GCuFn0AMHWo3btpX4Geu/fPwwNPLrYG+xyZE4oaxRntH9AvmuYQ8HZ65uC4xbTVA2Di/bAxQ+
	Td/NMbDBIOOl4WRVzbuBpwDuoMp9dH9MyYH//jDpWd0G/wHQBOvauT6tZkwlTiEyt94VHjC91RY
	lz22JLrpOE7qIh/Nkbtw2ewSzOj6Fti3hsdzOTNBKXCyC8OgzlWlQGVWsK3E2tQsD0JZpDiplBo
	zVJHZeXMboqOZEGaZ7C2sitmybYDEvcD1Rt61j+WkxzvLEysgO3kkZvqzeme7EZJJAshDWmaGS+
	o6JTe8fJ4WJh0nwCduAykQzntizJhZG3RLpmAZGzod/vKHJDYylbL1UPnsVQwCY41Ns5raOBtuY
	o5iv2X4wZtJjby4zPcb54nFa4KHgmhK5Pu29R/OnAsTZTAXR7+ZjJrdQX61h7FJWqUIXgBLsvSZ
	nqxKeEFGgX6op/7GyOz02nQE+vp8x
X-Received: by 2002:a05:600c:8b09:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bc151a32d1mr25282865e9.7.1796855571868;
        Wed, 09 Dec 2026 14:32:51 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.51
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:51 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 27/76] image_types: keep the rootfs mtimes in ext2/3/4 images
Date: Wed,  9 Dec 2026 23:31:28 +0100
Message-ID: <70519bebb936119e53ab0e81ddcaeed6ae2cbba2.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252433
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
Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/classes-recipe/image_types.bbclass | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta/classes-recipe/image_types.bbclass b/meta/classes-recipe/image_types.bbclass
index c0b3a780131..a5637c2226c 100644
--- a/meta/classes-recipe/image_types.bbclass
+++ b/meta/classes-recipe/image_types.bbclass
@@ -92,6 +92,12 @@ oe_mkext234fs () {
 		extra_imagecmd=$@
 	fi
 
+	# mke2fs reads SOURCE_DATE_EPOCH itself and clamps every inode time to it,
+	# so give it the time the rootfs files carry, as oe_mksquashfs does.
+	if [ -n "$SOURCE_DATE_EPOCH" ]; then
+		export SOURCE_DATE_EPOCH=$(stat -c '%Y' ${IMAGE_ROOTFS})
+	fi
+
 	# For reproducible builds, make mke2fs/e2fsck deterministic: a fixed time and
 	# directory hash seed (the fsck "-D" pass reorders directories using it).
 	# This mirrors what wic does for its ext4 partitions.
