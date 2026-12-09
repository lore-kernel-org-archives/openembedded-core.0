Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8397.1796855586175278942
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=MdsZijVe;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3040125e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855585; x=1797460385; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K/UhnZYNcOIHWWt3kkkqKq7qH1SUUKF9GcrBUNmQbO8=;
        b=MdsZijVekc27Dqu9zOlpD+bLu4j9p8wvRSJ+3qqLpag3r546nMFolnBSWFSxw0yNL1
         OV8iFfZ3x6lVMCI/n0ZYdxe4ZQu85fqxh2zzyQ8nUGo4BmPExe2zyEkY0IIJuDCdFZpg
         qyDbnJZJbSWoAOHXUbZTpLrrc6JGqwsha6DmCSWpjfyH8AVEO/60rQGUHgB3iF/z7Qg+
         GqAKlL251GJ8NVN5Kr0hyxjnRykO/05h62Hj7fEqm0vcrqR13fFcY2EDs8LktnQPG/Sl
         5r+dut6uCaUt9aHE9CqTtzrGYUGWr1nGA1np6HI0Wr7H7N2XAoVNrLhZaQjT2E37CoUx
         imtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855585; x=1797460385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K/UhnZYNcOIHWWt3kkkqKq7qH1SUUKF9GcrBUNmQbO8=;
        b=RdjwxelcFjHvLcZb8VfklcT95axOUq2tZOuvLOE29nlzT6DeXmZ08hFGJdVjq37hK+
         bW2isazQcpXZ3PmaQDke7ejhioMtd3Tmy4tb2bWtOnrzLEdFEKol0yvILYSmHap5A/Ec
         jKR8tgCN2KI6etZmokk11O4fYlUm7C77oT60vJl/IRuxTGNDQbPZigmoaBCP7He2cLBY
         /NZe99rYlHlZfTOfnUN0WUMjFtAYIP0R9K0ynhk9IC2WdHdfIfqaIHwmDN8nMewHOVM6
         cync8Tn8oGV/0vmlyYGH0sJ9S27MxpCmbf2+T7xt/ZRZ6spLkgfM5KwQqgqa7wD43Y4u
         Z5kQ==
X-Gm-Message-State: APuU4Z9vZRwlZygayMTw4N7P+giyLy+fBcgnz7sA4yg7g4gnAe2RM4Gb
	3c+KLep+RNb0n3X1Tvg02cVO0UNXkflgsFAwhAZUrAHYAVHydaCBHx/k6tq/kWkxLyxU/C1YvGa
	A67xHH4Q=
X-Gm-Gg: AZFdTZcg3ggnhCB2yd7nFdchT2Nlupd4aAhh0Ezc/Rhat7/2NFVu54/A7kUZ7J1/LuH
	w5tbPN31V27XQSlRIY9rt7ysbrLYOQQWHCLH55XU7prk7fNMLEzRo5w9pDODfE4WRjUFRj7BOop
	5nc+XCmvh1JbobsK+SK0Ea9S7IF5336ImCw4K7r4NDLXpahnIUSDpjeBJrcnI7ibXUZ08C+C9r4
	nJtmIzbPW78Gl548ONbQX34/WpdLS8JuH7omI5a6dXB6iFe5ogiukK1URQ1+wGQyA2uTofBJ+54
	cT/+8rPiMWN5WaT4U649/TPbJzDCwslO6POSkiWO1Dpf/GY6MY182+F3EzLmMfgOEdZ34hrDhai
	ZW+Bi6Y5b4JoFbBOjX1U/ApsucKO9ny8kqXslZwTqLAhxycu+vbnGolIEnul5I3/0Fd4pfRbSnd
	znLksAbVJEfKB4tSKRo8ttSPgfZxNsr0JhNyKlmXXfVMIzleUxiAKpcHWJReurdN0bO8QEra6gu
	fNUR2lPPHShZZdpL7o8IDrilat8UwwKA5uhZ8EVHyC3s7wo6BYpH/TW3uCgffPzm6cBcI5ByUmV
	ArNSCLYFirqsIET8Wwd60FddcrL43IPJpSrUt++xx5ZiuWf1KE7squFmFgsPo44YdI7No5wfGoW
	tKBorNcXjRZ5cx25dvFAkBKU18sTI
X-Received: by 2002:a05:600c:3507:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bc19d77acamr15339405e9.13.1796855584724;
        Wed, 09 Dec 2026 14:33:04 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.04
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:04 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 50/76] ffmpeg: Fix CVE-2026-135743
Date: Wed,  9 Dec 2026 23:31:51 +0100
Message-ID: <5e27eb29f02e1e65fe3531f703459b0d0f5df4a7.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252456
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
 .../recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb |  1 +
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
diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb b/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
index 00ea6ab0421..81903e318a6 100644
--- a/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb
@@ -26,6 +26,7 @@ SRC_URI = "https://www.ffmpeg.org/releases/${BP}.tar.xz \
            file://0002-ffbuild-common.mak-ensure-target-directories-are-cre.patch \
            file://makerace.patch \
            file://CVE-2026-135736.patch \
+           file://CVE-2026-135743.patch \
            "
 
 SRC_URI[sha256sum] = "8c3850283eb25fa026482078a04051e0be17347b09ef81a0849bec15a96e002e"
