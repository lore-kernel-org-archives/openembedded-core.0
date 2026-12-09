Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8392.1796855582398224541
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=O4WEJgHI;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so7433985e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855581; x=1797460381; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i3FuDEmfYa9fyNOlgJf7fl2G1HxoM+n7yqeE9I+Zn6g=;
        b=O4WEJgHIp+tY4uoNO0UVJ1b9K4d3QznSkbFR6k2WlVbBiJxUrgCcGHb/FXCuupSK2G
         rIYvSpeUwBzeBaeUvz/VZlXJWD4zHj+vsq+1DDEb2Dum1mgrPVwnAJ9hd94Dj6m2Sr4V
         wSXfrCY0ch9rhpFw+yWjBcLULkNbq64x+Kj0RNg5rNYXlc6dZlFrUTwT7jDpo9ClwH9C
         zfKhUs2cKgA/MHK4OtCQkKvbNOTAedM760kQIJ7nI41zBuF+slPh/+Dv7EvbZnRlmvKu
         gVIrB1VwzyC4yZ2kaN2PXSnJbV2v2PIFbUr1R124gGOPr3sGSsTNq1/0d9jWKyc5IqNb
         J9bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855581; x=1797460381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=i3FuDEmfYa9fyNOlgJf7fl2G1HxoM+n7yqeE9I+Zn6g=;
        b=lEm93q1ZyJ+0ZL/0HNoFm8FtPRCL+gqbqX5OplB1vO0KTpG/H0oFhTj0NRXX9Fx6ud
         5OofRzlboR6fkhVosQOXcf46SA5xjUi8BIyBxNQVo5y/HlneKM4LyHw+jRdzvqtYXGTs
         CklBwkHQAZf8BtRJGfwkfJh3j+2bZxF9455UXhn0n3NjYZGY0gnotKULwT8TVmou6jFj
         xxy+2ogFKID2k0qpE/K0GsGIU/Im+Dnh2efw9g97LWtMCcghGTqypbAmoqCHYHgez8yL
         rgAdkGsJS9hgdUBXvmv3YrC+Z5tO248nuy+F/rrshkDfAuNbg5V/VdVm/Ly1cU8QTiIk
         HOkA==
X-Gm-Message-State: APuU4Z+SArg/Qd7LnEWJYrv2o/5mVLDjJmDRI2ffEWTu7vrF0P+Gjwwz
	CqS/wXzqdguAcw1H8uzZOyz4Fz+780GFT+tT3GKclHGJKFOlMgm9cuDOvRd8gMDqnP07757rVVq
	CE7IRnCE=
X-Gm-Gg: AZFdTZf8ayFCNQDARCww8N04Ste2dzxRkhbT0fGaWBDPoJe47wIPnVrDKq6FrEq43V5
	WHw8IHHoFp+Y7vbSDplITdLjrJ211UJKWcSoqlnoB9RJQ3M05tJTjViVF5L7ggYqLrUCMfB2HG1
	N/HUtus3XS0mtYSXdZIeShMZH6Nt6TNiq11rVsLyHzVimira77JJm1UIr+hkVU1alWksLCGKEgO
	ANMfimJLJtVn6Kr4H0vE33tBF/KVB0/4rPDHnRk1OF88/dj1rki8XB+ckLyjYmJ503B4mUlbkfw
	HCBC2wIdb9fDTgOvaMqk1I7VlGefVN5qRdpTLplMTLfeQArmeRyh43vSxDu4f9a+N6W6Mq9Sufk
	PljG/F8cfCFKPP0u9n9438kmS9dbIR6393fKTTQAQZ4p1+7xuC6VMvzPCwfUlbMgMqzwgWmmCRk
	rKj2kcYOq9ZKJ4hWXwOfSFX5tGVDYDoqnXwuuHNM+N5xyYAFMI6a/P78BYB9J8xE75d+ddZw33f
	7COoAiZzMKy9rZQGpuvZVbXWNbrV5gDNdSHNvo4ZpdqcpmThcnZXZ1DPnztIjkKQB89TrvDL84S
	WtBIl1YS2LIaTZKvtfwzwZLb8uhynNYg8SyIgPBQQTIU6XmjCSVuofhqDtFEUB9UfYb82iF7YGe
	f339OpBVR6fJebPoOLS3NEsTd/YJq
X-Received: by 2002:a05:600c:3e0c:b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bc0ed124ffmr78140665e9.11.1796855580895;
        Wed, 09 Dec 2026 14:33:00 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.00
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:00 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 43/76] zstd: patch CVE-2026-124851
Date: Wed,  9 Dec 2026 23:31:44 +0100
Message-ID: <b958ba9d295d45a18d79ad8bc35ec79d2fc89f4b.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252449
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch per https://security-tracker.debian.org/tracker/CVE-2026-124851

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../zstd/zstd/CVE-2026-124851.patch           | 98 +++++++++++++++++++
 meta/recipes-extended/zstd/zstd_1.5.7.bb      |  1 +
 2 files changed, 99 insertions(+)
 create mode 100644 meta/recipes-extended/zstd/zstd/CVE-2026-124851.patch

diff --git a/meta/recipes-extended/zstd/zstd/CVE-2026-124851.patch b/meta/recipes-extended/zstd/zstd/CVE-2026-124851.patch
new file mode 100644
index 00000000000..23d9c99d540
--- /dev/null
+++ b/meta/recipes-extended/zstd/zstd/CVE-2026-124851.patch
@@ -0,0 +1,98 @@
+From 0c9d297531a9f15a717ff24604afc0843b3b1427 Mon Sep 17 00:00:00 2001
+From: Nick Terrell <terrelln@fb.com>
+Date: Fri, 6 Nov 2026 08:53:26 -0800
+Subject: [PATCH] decompress: prevent stale literal leaks after output buffer
+ wraps
+
+After the streaming output buffer wraps, the external dictionary and
+current prefix must share the frame history window. Retaining expired
+history can allow malformed offsets to expose uninitialized bytes or
+literals from earlier decompressions on the same context.
+
+Once a full window has been decoded, limit external history to the
+portion not occupied by the current prefix. Apply this bound before
+subsequent blocks even when output remains contiguous. Also zero the
+wildcopy padding after decoder-owned literals, including both parts of a
+split literal buffer, so permitted over-reads only see initialized bytes.
+
+CVE: CVE-2026-124851
+Upstream-Status: Backport [https://github.com/meta/zstd/commit/0c9d297531a9f15a717ff24604afc0843b3b1427]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ lib/decompress/zstd_decompress_block.c | 35 ++++++++++++++++++++++++++
+ 1 file changed, 35 insertions(+)
+
+diff --git a/lib/decompress/zstd_decompress_block.c b/lib/decompress/zstd_decompress_block.c
+index 7b02e9658..6c7ef11cc 100644
+--- a/lib/decompress/zstd_decompress_block.c
++++ b/lib/decompress/zstd_decompress_block.c
+@@ -123,6 +123,25 @@ static void ZSTD_allocateLiteralsBuffer(ZSTD_DCtx* dctx, void* const dst, const
+     }
+ }
+ 
++/**
++ * Zeros the bytes directly after the decompressed literals so that over-reads
++ * only read zeros, rather than potentially uninitialized memory, or bytes from
++ * prior decompressions.
++ */
++static void ZSTD_zeroLiteralsBufferPadding(ZSTD_DCtx* dctx, size_t litSize)
++{
++    if (dctx->litBufferLocation == ZSTD_split) {
++        BYTE* const litBufferEnd = dctx->litBuffer + litSize - ZSTD_LITBUFFEREXTRASIZE;
++        assert(litBufferEnd == dctx->litBufferEnd);
++        ZSTD_memset(litBufferEnd, 0, WILDCOPY_OVERLENGTH);
++        ZSTD_memset(dctx->litExtraBuffer + ZSTD_LITBUFFEREXTRASIZE, 0, WILDCOPY_OVERLENGTH);
++    } else {
++        BYTE* const litBufferEnd = dctx->litBuffer + litSize;
++        assert(litBufferEnd == dctx->litBufferEnd);
++        ZSTD_memset(litBufferEnd, 0, WILDCOPY_OVERLENGTH);
++    }
++}
++
+ /*! ZSTD_decodeLiteralsBlock() :
+  * Where it is possible to do so without being stomped by the output during decompression, the literals block will be stored
+  * in the dstBuffer.  If there is room to do so, it will be stored in full in the excess dst space after where the current
+@@ -240,6 +259,7 @@ static size_t ZSTD_decodeLiteralsBlock(ZSTD_DCtx* dctx,
+ 
+                 RETURN_ERROR_IF(HUF_isError(hufSuccess), corruption_detected, "");
+ 
++                ZSTD_zeroLiteralsBufferPadding(dctx, litSize);
+                 dctx->litPtr = dctx->litBuffer;
+                 dctx->litSize = litSize;
+                 dctx->litEntropy = 1;
+@@ -283,6 +303,7 @@ static size_t ZSTD_decodeLiteralsBlock(ZSTD_DCtx* dctx,
+                     {
+                         ZSTD_memcpy(dctx->litBuffer, istart + lhSize, litSize);
+                     }
++                    ZSTD_zeroLiteralsBufferPadding(dctx, litSize);
+                     dctx->litPtr = dctx->litBuffer;
+                     dctx->litSize = litSize;
+                     return lhSize+litSize;
+@@ -329,6 +350,7 @@ static size_t ZSTD_decodeLiteralsBlock(ZSTD_DCtx* dctx,
+                 {
+                     ZSTD_memset(dctx->litBuffer, istart[lhSize], litSize);
+                 }
++                ZSTD_zeroLiteralsBufferPadding(dctx, litSize);
+                 dctx->litPtr = dctx->litBuffer;
+                 dctx->litSize = litSize;
+                 return lhSize+1;
+@@ -2183,6 +2205,19 @@ void ZSTD_checkContinuity(ZSTD_DCtx* dctx, const void* dst, size_t dstSize)
+         dctx->prefixStart = dst;
+         dctx->previousDstEnd = dst;
+     }
++    /* The external dictionary and current prefix share the frame window.
++     * As the prefix grows after a wrap, retaining a full external window
++     * could let corrupt offsets alias the destination and expose stale literals.
++     * decodedSize > 0 ensures the frame header has initialized windowSize.
++     * Only kicks in after decoding windowSize bytes because the entire dictionary is
++     * valid as long as a single byte of the dictionary is in the window.
++     */
++    if (dstSize > 0 && dctx->isFrameDecompression && dctx->decodedSize > 0 && dctx->decodedSize >= dctx->fParams.windowSize) {
++        size_t const prefixSize = (size_t)((const char*)dctx->previousDstEnd - (const char*)dctx->prefixStart);
++        size_t const extDictSize = (size_t)((const char*)dctx->prefixStart - (const char*)dctx->virtualStart);
++        U64 const maxExtDictSize = prefixSize < dctx->fParams.windowSize ? dctx->fParams.windowSize - prefixSize : 0;
++        dctx->virtualStart = (const char*)dctx->prefixStart - (size_t)MIN((U64)extDictSize, maxExtDictSize);
++    }
+ }
+ 
+ 
diff --git a/meta/recipes-extended/zstd/zstd_1.5.7.bb b/meta/recipes-extended/zstd/zstd_1.5.7.bb
index 4c3b377c14c..655cb1de06f 100644
--- a/meta/recipes-extended/zstd/zstd_1.5.7.bb
+++ b/meta/recipes-extended/zstd/zstd_1.5.7.bb
@@ -15,6 +15,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=0822a32f7acdbe013606746641746ee8 \
 SRC_URI = "git://github.com/facebook/zstd.git;branch=release;protocol=https;tag=v${PV} \
            file://run-ptest \
            file://0001-cli-tests-skip-zstd-max-level-when-memory-is-insuffi.patch \
+           file://CVE-2026-124851.patch \
            "
 
 SRCREV = "f8745da6ff1ad1e7bab384bd1f9d742439278e99"
