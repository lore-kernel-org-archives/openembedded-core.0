Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1524.1797377999416515831
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=etZNh7UC;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3edaso871631f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377998; x=1797982798; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KTrUiTmOKbegcerBWsKQfUcZP3BQbsi0EvQAtFQjQYU=;
        b=etZNh7UCrc/jb+5wCxEE95r+SxMpWn7z2Fz3God+VSB0filMiyP0FEcGGrBxbhljKY
         u+HOBDzj7HxlTZzmZW39Op/aAn8wywc1yw5DsDS7AxTXKMXXn8i4BixupEddEKeuOCJX
         8eu2bHabq3BaMM7dnvU2nTRmSq5yUmvUaTXT5MGLYmsYclmdF+5W3v9uI17aIH0xdsAG
         6DgDm1EmPme8iGEfAJxExRB5/uOL2m76z8AApjGUXOKpSxIOSnaThQsAfvATqMEKd28i
         3JuVz1yKb+Akb8u/p2UKQBvHWB9D+AIoJtxibW28V4Ck3rKLfHNQxPrCykrLWJ7DEdGV
         rEbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377998; x=1797982798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KTrUiTmOKbegcerBWsKQfUcZP3BQbsi0EvQAtFQjQYU=;
        b=0cTLisuRw0VTRM3iaPseGbWsqo8KX9emUIOaMWYuJtsZbO3VW2iAZUm6+aYNz4K4J2
         JkYlJctviv0kUAipTXQ+VowzeKoA6x6YfBNOfyvXtS4rgYFB65x7uUR8q+DVDQmoP8eu
         7q78zdHGLdwjZEL7KpaOZa1t2wN+ORVt6vUhm9Akx01JbxduGxwHOxl1HId+ftim7XtB
         TiHx+9C0ynZN0IQJYr7laHQJL7cIZaYaSJTpRDZzfTBy05aPBIxVG68UDzcEz1mmhukE
         tPACKpkF9EVni1ZE8QfwP53BRD1+Ophs03X4vl3evSrBzpTGX96MOHrWCGkuDOHpdVh9
         tIWw==
X-Gm-Message-State: AB4q+uF97iQboYW5Gf2cm3SqsNit1xzzP1ZHLCDhJYbWqfCBeGrUgDaJ
	T5FGbmz8xOgXR4DijTkTdRlcNpgwnXC8Fm81ZdKcLAtvQWIaeSz089AABpKcvfLN9GZLsbEDE7t
	0/jS3ooY=
X-Gm-Gg: AZFdTZcp8q5E5Q5ooqVsfCqcL+EOMYMggDnJwtDcijLhMXrnLoB9D5hS7drSPOu0hTx
	RnaA4eAaRDuLmzDB1ujleYy7ByyL75rYOQ/WPPgCEagRwe23c518N3w+l14YoMG9KPuPjOgOxpb
	6v2yhBm+17hpdRzRnFm9BJ1cwFE34i2/xfy3dy/wC3I4zN7px0uX3tmIM0SP4GjxnE0tn4b23Dn
	/+TkUE+zsvkTe7YD8zTBhV6MxvriDESC77LPE90PTEo5dKmvfrkpRg/AL+WC70vE1p16Y9gwoOb
	wHW8QUYyGkbxRKtYTUtEMlP8n1rr7jcmkJC9DnlGnu53GA8g2B6fm6qnstHGiecbx67d+ouSWIm
	zFaHy6gjT07PENbZzgedHTnHhUF08c7T66fcs6wMiotEfy1f1g8JOQj7/ek7Z0GKGV07IFeygAS
	9Hj3kFkJfD9Xg3/QTFXY7wX7RO0+/6BjWnVQ7qTsZQcSfCtmVt7N2feOJ3IrNvVo0E4Km0bxFP1
	EcJG5LelZ+xMC8/Am4hItfdUfj3UwqHqa1KTSzx+p78UXF7NL/adsPxFyW4kLb4vX3nlXDzK1ju
	iXaovjMdutfxKHingqGh3JCnBRCWeq1wZl3Zk54BeGbN5LpzP1ZH+kMl7TjBh/vqrHowDbKyVvk
	nFhn688YT8Oaja9TQgy0piIL2AukYPzJG7q+8VIG2259ZEGclLw==
X-Received: by 2002:a5d:484e:0:b0:4e9:a85b:f00e with SMTP id ffacd0b85a97d-4ea83a8f72cmr615264f8f.21.1797377997955;
        Tue, 15 Dec 2026 15:39:57 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.57
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:57 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 41/78] ffmpeg: fix CVE-2026-135743
Date: Wed, 16 Dec 2026 00:38:36 +0100
Message-ID: <05bc38f855eeaeabb39eafdb683aa3b0e8b730e1.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252998
Content-Type: text/plain; charset="utf-8"

From: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>

FFmpeg 4.3 before 9.1 contains a heap out-of-bounds read and write
vulnerability in the dynaudnorm filter. cqueue_resize() miscalculates the
gain history queue element counts when gausssize changes at runtime, so
gausssize commands sent through asendcmd or the azmq filter can corrupt heap
memory.

Backport patch to fix CVE-2026-135743.

References:
[https://nvd.nist.gov/vuln/detail/CVE-2026-135743]

Upstream fix:
[https://github.com/FFmpeg/FFmpeg/commit/3dd257f99b5cdc1bf38e1cadff1e34ec559c7b7c]

Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../ffmpeg/ffmpeg/CVE-2026-135743.patch       | 52 +++++++++++++++++++
 .../recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb |  1 +
 2 files changed, 53 insertions(+)
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch

diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch
new file mode 100644
index 00000000000..301cd636c44
--- /dev/null
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch
@@ -0,0 +1,52 @@
+From 3dd257f99b5cdc1bf38e1cadff1e34ec559c7b7c Mon Sep 17 00:00:00 2001
+From: Michael Niedermayer <michael@niedermayer.cc>
+Date: Sat, 14 Nov 2026 05:14:09 +0100
+Subject: [PATCH] avfilter/af_dynaudnorm: resize the gain histories by the
+ change of the filter size
+
+Fixes: out of array access (memmove with negative size)
+Fixes: out of array write
+Fixes: ArUvqAYbevNM
+Fixes: AISLE-2026-0166-00680
+
+Found-by: Joshua Rogers (AISLE)
+The out of array write was found during triage of the security report
+
+Out of array access Replicated through UnModified FFmpeg with ASAN
+Out of array write Replicated through UnModified FFmpeg with ASAN
+no further issues found with 3000 iterations of a random gausssize command sequence generator
+
+CVE: CVE-2026-135743
+Upstream-Status: Backport [https://github.com/FFmpeg/FFmpeg/commit/3dd257f99b5cdc1bf38e1cadff1e34ec559c7b7c]
+
+Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
+---
+ libavfilter/af_dynaudnorm.c | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/libavfilter/af_dynaudnorm.c b/libavfilter/af_dynaudnorm.c
+index 938f99f75ccd9..9bb77d96939d9 100644
+--- a/libavfilter/af_dynaudnorm.c
++++ b/libavfilter/af_dynaudnorm.c
+@@ -259,14 +259,14 @@ static void cqueue_resize(cqueue *q, int new_size)
+     av_assert2(q->max_size >= new_size);
+     av_assert2(MIN_FILTER_SIZE <= new_size);
+ 
+-    if (new_size > q->nb_elements) {
+-        const int side = (new_size - q->nb_elements) / 2;
++    if (!cqueue_empty(q) && new_size > q->size) {
++        const int side = (new_size - q->size) / 2;
+ 
+         memmove(q->elements + side, q->elements, sizeof(double) * q->nb_elements);
+         for (int i = 0; i < side; i++)
+             q->elements[i] = q->elements[side];
+-        q->nb_elements = new_size - 1 - side;
+-    } else {
++        q->nb_elements += side;
++    } else if (!cqueue_empty(q)) {
+         int count = (q->size - new_size + 1) / 2;
+ 
+         while (count-- > 0)
+-- 
+2.43.0
+
diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
index 98e7c869064..1dc7317c64d 100644
--- a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
@@ -45,6 +45,7 @@ SRC_URI = "https://www.ffmpeg.org/releases/${BP}.tar.xz \
            file://CVE-2026-66041.patch \
            file://CVE-2026-75143.patch \
            file://CVE-2026-135736.patch \
+           file://CVE-2026-135743.patch \
            "
 
 SRC_URI[sha256sum] = "6136812ea6d4e68bdba27e33c2a94382711cdf4f8602ffef056ff792bd6f9818"
