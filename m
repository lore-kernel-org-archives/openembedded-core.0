Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12270.1798621844412350039
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QSG16Kf0;
 spf=pass (domain: gmail.com, ip: 209.85.216.45, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so2392297a91.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621844; x=1799226644; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GchEWswnxorjlXzmloWjCbn7FmpF6FWM0w/HJteNxI4=;
        b=QSG16Kf0nBqfVU4l/8beRn8JHE1a0oy9CZPt3A9dWZJXHXKaqe6zPKGokPWXCT9DPg
         qNAAnj2q9rw68TWWAr3pNbsYKajanzJ+Y7rHx/yneMMNiNpWXIZTCRH1cPiU91tTbmBu
         f7Ndo1ESY4OJN0e8H2NoCGmHt/K8RFbZCJ3kGKYIIsrPfqdTJVuoq/DVV9Wks+10tJSE
         xzZFW5kXqGy1sPYvrutHdwUWEEg3lkdb3HBdQlAgLJ5uF6tkwElEAPt0nP221+AHefus
         m95s1yV6iQw77Ef020Kt3tyU7YKmCWkPdE8qOzw92IcTFzV4gjOey0m7X6Qwg0oHrh9o
         uCKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621844; x=1799226644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GchEWswnxorjlXzmloWjCbn7FmpF6FWM0w/HJteNxI4=;
        b=jx8QRIV6b0lAazBn3ELJgtutm0QBCP8oeEb/pxQzUOvW4JpnD5ZVPb5UzfJAg2pkzp
         5x2w/r+3EJUZrRcbOByo7wRdVHnUiJx/0GaLITyH18SgTvZkNn4bySa1aoNwvoFdTeAP
         ZcYcpVJbSnW2Z5ynK2lgCf2lYG+Fjf7cmzGzFieXAQIjCMIy7e1cc/jeDslmP0ByqiKH
         MYRw5IFGh6CsVyfqLFxvf1yQOmGWpILKRN5dwHL/3ZCDt2F32ESvf3Wb75K7LAxA1VLb
         C89k+9OAqvpLZeLqs1WmSZfQ6wyvCcqvbK1auu7FN2pm16CKIwNx5xf128uwJOYixZ8r
         GZyw==
X-Gm-Message-State: AB4q+uHY0/yeT8otACtykizd8+bvqu2MDT6PDlu85dnRo8H+5Ic9Ttwa
	Cqk4AtX4x9wR+gb9WREeznAFe7jjR9/7jKaSptIE7W8PgX4ofnMAQaaMXnbvo9/Z
X-Gm-Gg: AZFdTZe2Y8iIbsFZG9VCahbcT+VrmAVTS2SuMRFUCAp5zA8fx2UB8b76LHEyCeEWp93
	5jOkZe49qo40wZXdvFfR2UNfF/bCK2jOeK4FfTfnjYnKyhQQR8wIUQ+b9H00ySoK++Wcu0Qeizt
	9Nyrlpw5/61M4BfMfr6aEPKPtT0sl5oKhptIwuL45z8WwTJLWslJGNHClBRiBr3CMt7xji+dDrX
	k9ieummN2++RLE6YQeVWHHNgTch5zd0HUqeHXqC6Eeb4RMnDcUx+viH/+rkMDPTb1lRTS+LBo7K
	fAwJBB28kGlRh7ZxhoLlVC8SGEmOKt0JfkBvBFriYsqXoiq/ggSv4LAXLUX4oBZVMw3SJ93D3NS
	IiCkm2KH0PwYW/lwT1qzp9Xse3sM4gjabO6L+pvQbIAEJub7lrDBzZbDGSI+JQeuqqZu0xl0kM7
	1HZkBQU1iH9tJRFLDTzxsng+88zbaxbSWeWQDiDQlYMDCt3mHRa9vs5Fa21i6S10/9QZ4xwxcfl
	3R64eokbO5cn38U7phSsbftVjRBU/dO/TKCcoPTItTeuDK9E4zZur6UFU8DEB31bgDbDHGLF613
	luUT/jUxYf1+Hu451Z82BZ9BgmuZ2sMvO2DlmqsqSHMg/wjCsO3EbOIx03I3rJkf/CDpQvrMQQ7
	zIUeHjNIGzLkQm2rfKE5Dx1K0tMB0s4tWjQWbZG3s/Yyw
X-Received: by 2002:a17:90b:4b85:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3bbbb7bcb26mr18567054a91.52.1798621843758;
        Wed, 30 Dec 2026 01:10:43 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:43 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 05/14] nghttp2: upgrade 1.71.0 -> 1.72.0
Date: Wed, 30 Dec 2026 22:10:04 +1300
Message-ID: <20261230091013.1040055-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253835
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/nghttp2/nghttp2/releases/tag/v1.72.0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../nghttp2/{nghttp2_1.71.0.bb => nghttp2_1.72.0.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/nghttp2/{nghttp2_1.71.0.bb => nghttp2_1.72.0.bb} (84%)

diff --git a/meta/recipes-support/nghttp2/nghttp2_1.71.0.bb b/meta/recipes-support/nghttp2/nghttp2_1.72.0.bb
similarity index 84%
rename from meta/recipes-support/nghttp2/nghttp2_1.71.0.bb
rename to meta/recipes-support/nghttp2/nghttp2_1.72.0.bb
index 214545ab812..8966cd2767d 100644
--- a/meta/recipes-support/nghttp2/nghttp2_1.71.0.bb
+++ b/meta/recipes-support/nghttp2/nghttp2_1.72.0.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=764abdf30b2eadd37ce47dcbce0ea1ec"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/nghttp2-${PV}.tar.xz"
 
-SRC_URI[sha256sum] = "c0f55121d88650e4b9227aec28cebaf664d2417ca60fe70be0f8d38829f52116"
+SRC_URI[sha256sum] = "19c0d906518f5bdd83d15a682380c5feada51af719ba80060d0d8b770ee7ef6e"
 
 inherit cmake manpages python3native github-releases
 
