Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8330.1796855585634853994
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=PPEfD+2E;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso383985e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855584; x=1797460384; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JdYQjnO/RgUX89/dL3rxy8Khi2xDvLjeeJgVc86+wMQ=;
        b=PPEfD+2EZ607+IC263JNcZQS9Ec3hyDUawAxN+zhomsMZ1XOf2N+2Q8wSda1A3ecKb
         my0mXLjhhDzsBer6J8KNR9xBC1PqVKInsnPpDAoG6aPw7kB+8b72TTRLEewLEBDj8WlA
         JnDbfWw/WZqQAUL8Etnhv3FjIMB+XQS2UFNEQ4Hc5NqaiIYKPmv75H7PDZ0f9t8EoSxU
         aApAmjdEuAYQpxWqxr9DAMA21YiXUAcj7bsmUeYIkSJ/B4yXGMFmumXnf4bjLopB6im5
         LL4sucJmMuPCkwgGOeyPmt0AsXvr38M/2f629Hha29AqPvH7r5FFKRFQ6WPsaeYBzuqk
         fKEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855584; x=1797460384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JdYQjnO/RgUX89/dL3rxy8Khi2xDvLjeeJgVc86+wMQ=;
        b=NtY5lhZyMZp0FUNuWAtOarwb6RyihO1PEmzT539HK3rAf9nqsEj4EEQd9tHwGkmRU+
         EE12f+wnyavUP5xygqCUZ85h737emY9DgDoFpi+TvzI8femy9Y5vQ3UalLTHxe7QqdRb
         4Qz59col4iaF7jgb6OD2Di8oIZtLm91WDlCXxirmuvlKGTK/E/PL/skr9atVdLgOMOHV
         VPgK5/J8zEohqwgCnyHZaVcpPTI2SuKsO9vrO2qkDP0FBVOus752KiHx/9tOuKGfQoZM
         2SDt86hgaFS/DtbkcnlD9d62FlhO447ev5suPNZ2I89XKelVdxvQnB6Hz+z0tXTxTxIx
         clJQ==
X-Gm-Message-State: APuU4Z+KeqQa+nnWIARgohYKo53UFBWpINtSg85sCDlUi59RD/CpHt4I
	ERXAE+NFvO3H2m2IzLCh2GGASMNSlJ9CdmC1utqkGDIeb3AzDuhxkKONe5j0GHi1aaIAt057CNx
	uqqi7nEI=
X-Gm-Gg: AZFdTZd9aUF9WwNd/WtpACjq7kiMBwiN55P0XEISLVwMG4qfAexyxyVx8Lr2jqgK4Br
	qHsVaR3GimvngOiz1/yqcyjdKQ/PtFq5TjUU2cHZV9bPvG0V5mgC2GVqPcY4+hgyNgnFcWhs9a4
	cctzQgMwshIxULN0HMgcVlTNx7iMFnjx5l3RpklTvRFxTZdf0Cjos0Bbggu9fq4Z0LYaBzOYgYF
	GsRRTOSx27hGVjstTIOjlpqaQQWxm4CZDEyRH/DTW8Mwg3t66pXh59wevZzl78LUSgHjTBke/jU
	uLYfnOmqpu0Sal81TYxOhKgkARC2yRhyPvSTcYz7oo95yZZUkWIc0Btc+i2D4b1FGtyo0oCz4d6
	4yQMsPfmzGYlBM6Ib2k6lYQubJp0utakct9vczuFlIxYFbmZI/AcoMOiQggSNGDxeoFdhnnBwyk
	qPAu5meglSObiBy3uIGfDslh/RuwkBb4EWZA+ukv0KqIMYpyE2zB2WqGnMpC4i6CGzDZUKN1Irl
	l+M3c4br+dRzjoiVYV8R5a1wP1oV4o4mVanrnKuoPZ8zJNCyZGZUls87ZPcIjdVxFH99bRU7lxt
	uNNRVHXQxiQri2f3OzC4DjVUOfvKFp0Rcm3ATUsleWdq5cWKwgyBOYFB4E4XFlqfhNY9AER1jdS
	RMda4ycjLtJQrc/JSyHobfvHDgw0d
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bc0ed447dfmr79884315e9.30.1796855584150;
        Wed, 09 Dec 2026 14:33:04 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.03
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:03 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 49/76] ffmpeg: Fix CVE-2026-135736
Date: Wed,  9 Dec 2026 23:31:50 +0100
Message-ID: <da556663dedaa45aa3700647651a9e119725c6a8.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252455
Content-Type: text/plain; charset="utf-8"

From: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>

FFmpeg 4.4 before 9.1 contains a heap out-of-bounds read and write
vulnerability in libavfilter/vf_deband.c. Sending a 'deband coupling 1'
command through sendcmd or the zmq filter makes chroma planes be processed
at luma dimensions, which can corrupt heap memory.

Backport patch to fix CVE-2026-135736.

References:
[https://nvd.nist.gov/vuln/detail/CVE-2026-135736]

Upstream fix:
[https://github.com/FFmpeg/FFmpeg/commit/24ad423d908cd595c983b6c503ddb0ee94901ba2]

Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../ffmpeg/ffmpeg/CVE-2026-135736.patch       | 48 +++++++++++++++++++
 .../recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch

diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch
new file mode 100644
index 00000000000..c362bd34c36
--- /dev/null
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch
@@ -0,0 +1,48 @@
+From 24ad423d908cd595c983b6c503ddb0ee94901ba2 Mon Sep 17 00:00:00 2001
+From: Michael Niedermayer <michael@niedermayer.cc>
+Date: Sat, 14 Nov 2026 05:23:08 +0100
+Subject: [PATCH] avfilter/vf_deband: reject the coupling command for
+ subsampled formats
+
+Fixes: out of array access
+Fixes: QJKTLuAvDBVR
+Fixes: AISLE-2026-0166-00123
+
+Found-by: Joshua Rogers (AISLE)
+
+Out of array read and write Replicated through UnModified FFmpeg with ASAN
+
+CVE: CVE-2026-135736
+Upstream-Status: Backport [https://github.com/FFmpeg/FFmpeg/commit/24ad423d908cd595c983b6c503ddb0ee94901ba2]
+
+Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
+---
+ libavfilter/vf_deband.c | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/libavfilter/vf_deband.c b/libavfilter/vf_deband.c
+index 2ff4fca6fa4de..6dd08dd10f80e 100644
+--- a/libavfilter/vf_deband.c
++++ b/libavfilter/vf_deband.c
+@@ -438,11 +438,18 @@ static int filter_frame(AVFilterLink *inlink, AVFrame *in)
+ static int process_command(AVFilterContext *ctx, const char *cmd, const char *args,
+                            char *res, int res_len, int flags)
+ {
++    DebandContext *s = ctx->priv;
+     int ret = ff_filter_process_command(ctx, cmd, args, res, res_len, flags);
+ 
+     if (ret < 0)
+         return ret;
+ 
++    if (s->coupling && (s->shift[0] || s->shift[1])) {
++        av_log(ctx, AV_LOG_ERROR, "coupling needs a pixel format without chroma subsampling\n");
++        s->coupling = 0;
++        return AVERROR(EINVAL);
++    }
++
+     return config_input(ctx->inputs[0]);
+ }
+ 
+-- 
+2.43.0
+
diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb b/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
index af92a0b0df8..00ea6ab0421 100644
--- a/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
@@ -25,6 +25,7 @@ LIC_FILES_CHKSUM = "file://COPYING.GPLv2;md5=b234ee4d69f5fce4486a80fdaf4a4263 \
 SRC_URI = "https://www.ffmpeg.org/releases/${BP}.tar.xz \
            file://0002-ffbuild-common.mak-ensure-target-directories-are-cre.patch \
            file://makerace.patch \
+           file://CVE-2026-135736.patch \
            "
 
 SRC_URI[sha256sum] = "8c3850283eb25fa026482078a04051e0be17347b09ef81a0849bec15a96e002e"
