Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1546.1797378010886641164
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Lw7AbK2Y;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so9773645e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378009; x=1797982809; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a5ldPUrSflke1//YmYghFUk8mtHB7/fQnjwOEJvoptk=;
        b=Lw7AbK2YWRMyEQqcFlxEcOm6hYSi7deTuMmfBHAq9ufA1oPILCIGQi5c/BKHadQ+aK
         GhnWj8gDpyWzA57X3iX5mdht+lbEhjasouPbPOI+gDuNFv4wDSUxakc2H9rbxbRmBhxM
         IU9AOs4yI36FSTl0od8x6QTEdqIxzy9qOslg2DhXOgWCijzinEf0IdhIZ+NOFL1CZz9b
         Nd9ARotyolcXYZ5LPpaFMR1GQl7sIga58I/IKQfeOD5SepzOo2H7Q7pLcIvATGPqwBOA
         uRl62F9PagwW/ShC4EKR4GsjERNkkSBYQYjg/T9KqnuzS2o+P6aQQ5cnOw+Rf/hdiLec
         EZGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378009; x=1797982809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a5ldPUrSflke1//YmYghFUk8mtHB7/fQnjwOEJvoptk=;
        b=wrnJRzjzHEogCl1PihxPhJOJepaJepUgKIdKiEKdOx+gvdEJdkSL0i032nHgyDBD0G
         w+2w3j+Xzm1Wh49MGRk6gK6w+Uhuoi+yS/B/4YHPuFslRvIE/T48Blt0IB07Eghjmncr
         +idiNuFjzDCyQFlurQ8/iuEd6i/swvBV+FhTkkiviJBqZJcwZy142h5XlYCWFZU/VCjY
         eVwosQCJGkPbttxCRB0/M1k62nj+khaNSadALURFV1lMqkX7Xl7T7N6dzvPUybraGRiL
         3wxQbzI4Wlb3JAT8JAH6cVCtNRg7EchaeNFZGHcxSfA7xEenbKcwjXI5cDXTtladLWL8
         yEmg==
X-Gm-Message-State: AB4q+uEzIzrJ8jLbXtyEqI3C6uoT/Ui1mWJZbBI3ZHknalofq7v7dVOI
	tsE7M+7tHiBdBvYcK/049z7W365+xwNvPtkg+YUYcxoCovYqox43kcr88A8vyhavutuiYHlq1Le
	CV6hy7ws=
X-Gm-Gg: AZFdTZex11eP0o2sq9rzSmI85xxxHrYf61YTBoIvwXOsgp849nPiSB6YWlVVrt5qwDO
	EYWKmhC34AuSXhQEYvadO2RsJuIMvdKFaWn96P3nun3/66Q7xHfOgt6mBsdvy2SEdLkepRZ78LU
	v0lrWiPor8bZi8Jc30zc8+bLTFycFpd5/hIL8MrcjF80+DkAATKCHsq5m6lOT/weFmMRrOvIRji
	0sUZDj9R1FTdAYIbvjvthlTh+hK2hNN06wQfYbR/7SI/BvrnpX+A2QlWPLGzhBiHEjqJDnffxdg
	n906UjPjCYap41cgHAniGlyvLrRvBFdLLY2OeFHpfvrBZEE2Spb3oZKfFKvTfqu5MwjlGuwY7Sr
	WBt2dXMgyC0+HdgQqq8s6MMgM96mBh9NQdHwcjNG+3wM0bhAmf7TCAWfh0WD9LXT6lSEv6N2b+A
	li5yHwbkGZGjBCYVAUzgZiD/0OSywnj8z1dWe9OkcPdNzsbEPrjooRgdx7P8bkrQFgpU32DTcx/
	Pqore+85y58vV89amPWLgEhbnnhaozEPQ2ZpL1/QId2lZHyDLZ3IqWKIuNmIpJx2EPf7nSgSPZ5
	p26k8cN+lccdYYxV1AnSGshfC7c/AG/le3AKJrqsQCXQx2N/rtotLwUZk7IchDb6iWnrWGve5DK
	7f9KcwnWZjESM5piClMlH8B5WdZRBgj5o1oYP9JzDAFWTfnw9Xw==
X-Received: by 2002:a05:600c:4e15:b0:4bd:9166:4634 with SMTP id 5b1f17b1804b1-4bd936bc865mr9052235e9.18.1797378009151;
        Tue, 15 Dec 2026 15:40:09 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:08 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 62/78] zstd: patch CVE-2026-124851
Date: Wed, 16 Dec 2026 00:38:57 +0100
Message-ID: <cab04bed977534125053f84a99240b61b3e93d57.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253019
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch per https://security-tracker.debian.org/tracker/CVE-2026-124851

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../zstd/zstd/CVE-2026-124851.patch           | 98 +++++++++++++++++++
 meta/recipes-extended/zstd/zstd_1.5.7.bb      |  5 +-
 2 files changed, 102 insertions(+), 1 deletion(-)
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
index 0e872b95aaf..86030f8acae 100644
--- a/meta/recipes-extended/zstd/zstd_1.5.7.bb
+++ b/meta/recipes-extended/zstd/zstd_1.5.7.bb
@@ -10,7 +10,10 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=0822a32f7acdbe013606746641746ee8 \
                     file://COPYING;md5=39bba7d2cf0ba1036f2a6e2be52fe3f0 \
                     "
 
-SRC_URI = "git://github.com/facebook/zstd.git;branch=release;protocol=https"
+SRC_URI = " \
+    git://github.com/facebook/zstd.git;branch=release;protocol=https \
+    file://CVE-2026-124851.patch \
+"
 
 SRCREV = "f8745da6ff1ad1e7bab384bd1f9d742439278e99"
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
