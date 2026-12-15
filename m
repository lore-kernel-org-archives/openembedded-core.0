Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1529.1797377998980335167
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=eATsZPM8;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e3b22e971so837078f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377997; x=1797982797; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RBhKe8IT8KohwlZkWxBJO1PTwreKXBKG+PfsELNuK5k=;
        b=eATsZPM8Ofh051U9sTo3c4opsz92zIoNK7Rz0qVlvNgME7f7r1dqK/fe66g23JwUDo
         7qMnc7FHVveLlovQi9bL6HA1lLB26j2OWcNTx2qDu6l9bk4nMiv+jNbI0jy1QY/dWCi+
         f20owVYDyB+oOrCfvrkp0OHQjSk39HIMi3/CYNfeI71iqDd9Yn1wwt//uEcL84SEIxdJ
         3p1JU25ncwghV569tfn0JZv0D4J59KrG14a+7tWAfFcXLwuBkK+sfevzDZ/8ccsEsW4/
         /arSTlsIB8CYR8rFBYdMWoOBlwWVxaEgid7k1lKz7z3h84nJ0deQcNeny/pxkg8f8gpk
         NUSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377997; x=1797982797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RBhKe8IT8KohwlZkWxBJO1PTwreKXBKG+PfsELNuK5k=;
        b=RQV8LvzfSLFRNPv2JI218WJxyWoD+q0YRhyjZH5F6MSf9vXgW8KxBG5H03xDnFUUuK
         GcfmLQelFX0ZtHTxaYADghalB7L1gXjxk139BlFCoyJsA4J5aRhXYFg5bW8FJuXauAxU
         eeBdX9pKxQHGTG+fbTwjb9rpupeQq8m31uT+ltPcmHpIv3oExznfFQRSfJTY4exji8Ta
         istnMgrv9w1h/30q0TFINzHm7ZV1KjqUTtTCVdqdUpaAFPX064nZVW8gY4hZPcpBHHSQ
         Ah/RrUSHBiBEI2vQTDNvVVfopg5Sdsc0NU9w0JMPdYN2L/6HsDa6csrU2cam4QAMnMe1
         lkwA==
X-Gm-Message-State: AB4q+uHgBH1S5R5xRv60ocwTZNMksL0W1Jf63cP2Sm1m0k1GkPPebv0k
	nnXZLHubTVzRRnWNzDNwJCZ6U4gPBUej2jru74dNQh4UhGw2Cvss4LBfeQqHBaU+UzHXVwFc+p8
	PFBwuPuc=
X-Gm-Gg: AZFdTZcaQdMhNTKa+AVknyv+uqVjMJay8jMS3UDdkDvCf0oFRzPp0o7RzG55jntWxjb
	x2AleQ80HDWM5u2xCDZU+2HN8j7l40yULgduwKyfAZh+wFasVYIgFRwCYtZ+ti2yPyAJQLfKDEd
	goVRPBIBtXuazCVKFfW3i+9PXg7YN/Vvs6GEi+2HDU34T5nL16p/f+25+L/SEEb3Am4KPyP5aNi
	uai97f6Jy26XgOjEvtlWYDhMhTEEbAL48MA0LvM6ttWYx9S5rD3ewQe2xU9dd3BW74DSpQHAsWb
	FMSqzislKOaRajfOqNkH8gPZEZ7vM8I+8wfClE8FhNDrVx48L1MWXmxdI04f/OcP/t7A82wGtJr
	skeo0AD20aQTyLk5QowWxKBJayN/bRostu5anUBrQ5B3gh6WrIiF8b2XrU0xoD20smTSSZRXPaW
	xwrozeoskqScdDNg+MRh2wg//3AiuzrSHDPTi7pekuDRImEaC71GQmKQRwe8WrLShalCoLLsde4
	1V10lKflMzR9W5pFssW2TT4TfIQb/UFarts8Wrtj0SCMerDfKOFzHWqyn8lyCBXu+6iffhYqey4
	uT3df6JVGXDk/Hds7ey1vRR2NAPFxhkeDQnRxKF+flZlyhpV2KXDNrlc4K+5XyjlHRzmR5kZAaf
	MBMm/ljf0BPnQLFR+lxr9zT7ZZqOmyCQpoZQ5nG59r6bglXDDmabGny+P8DmyLh646N+ti4I=
X-Received: by 2002:a05:6000:310e:b0:4a8:647c:f965 with SMTP id ffacd0b85a97d-4ea5dd138e1mr1455229f8f.41.1797377997505;
        Tue, 15 Dec 2026 15:39:57 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.57
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:57 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 40/78] ffmpeg: fix CVE-2026-135736
Date: Wed, 16 Dec 2026 00:38:35 +0100
Message-ID: <ddd0bf1bad716f0084aa0687487dbe2e9a2ae915.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252997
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
 .../recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch

diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch
new file mode 100644
index 00000000000..317d93a85e8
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
+index be66cb0958030..502416496fd62 100644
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
diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
index fe6286f7dcc..98e7c869064 100644
--- a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
@@ -44,6 +44,7 @@ SRC_URI = "https://www.ffmpeg.org/releases/${BP}.tar.xz \
            file://CVE-2026-66036_p2.patch \
            file://CVE-2026-66041.patch \
            file://CVE-2026-75143.patch \
+           file://CVE-2026-135736.patch \
            "
 
 SRC_URI[sha256sum] = "6136812ea6d4e68bdba27e33c2a94382711cdf4f8602ffef056ff792bd6f9818"
