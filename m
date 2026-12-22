Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62581.1797898961214312726
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=P8cfYXnA;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso2288795e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898960; x=1798503760; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHNXTtFAu3C7N01KZLdg+cd53SsptUK3VKe5mXoFbLQ=;
        b=P8cfYXnAWd6Kj9tSyFrFbQYQm0BpFco6qMvMzCZw2ukrUjtU2pj0KniatWNxFnb3ay
         t9hH0qAmxBnuq8PpCSYJ7LJF+jgckCsXlExFWFbYb60bR2U4VjlNgwZOjbhAMpMrsTi0
         24/IXqSKUDlIHkfn4i1DOapYxQSLieqGx2BGyZ1bElFCsF8jQKSc6aYhfIO9roG64ZA7
         pXj83V8K3av7zQHn1W3twQIdqopR1gwX5GStVPsk1RJrbwbH+O4vWh5B6SDJ6JkeDflu
         iCLdHPATjmaPbNXuZ1BxDYl/isWzf9oai1siidQeYcba2/OtF7vS/WhfSckKsD6SfA1d
         hJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898960; x=1798503760;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xHNXTtFAu3C7N01KZLdg+cd53SsptUK3VKe5mXoFbLQ=;
        b=ur3/GnBoIwhqd9wovdeLMhkW6hLz5Yeojezd7UY/1FR1Iyy2PQMaGpOiwGFpLUBbQ3
         fBO3KMT72yMPjlkLb3F6whT31EkSzSy+Ri5ixSjoLyIRmk14A/U7f5CcoRJUda9Yu0aJ
         +RuDf4e2/DiqUzSsMbCFHlfv6OGlhyhm26n65wuTHfhTtWlS4tkoPMc0xB/uXDGQw1x6
         ZhmAMWkaTvgjrd6I16X9rJR+MO/mYSb4E+Ja/heyomBHF7QWBEV51+lJceJvmiF3XwY/
         bMBP1UT6lyWZE97OfvleW9u1cVcUwMOmQicmq/cBlOR4/sLhpwxdVIOE8YPLQTXFPfvj
         be2g==
X-Gm-Message-State: AB4q+uGn7+aWVJwLdFp8lNqgaMGSJ/jKaJXoQBBrSHhu1/iCV0QXWCyL
	j4IepsYU+ZBKlszkwq4DMdQKRqhjfXrKL5/tMK//Cl7ZhRgvRJdkq2v5mHN/2VgU6fcWmCZ0ptS
	aWSR/9HE=
X-Gm-Gg: AZFdTZe9BNWCudWRlfzJ39vQGAkguSjRGQUfionoGSlmmDfVD2hNF4oggN2snjGIP0g
	mZlwBjpR+8YI5yqVk5cyRmqmbXcD9Ddh07hs6Jr8MWI9qZhKAY0vJRI3eu5bV00r5z0OzymAZhh
	20c4sf8285CjeO512eraiaa7sXIUwDT0MiT/e9DgxDPH79tjO8nvFePEJCRyVV1gpRq/+VcDefS
	TO5L02juA0VdiGvyRdukMY/KR5Mwn9zdjDC9O7qfDwZlUWnWJkrf7yK/kFFfqx8aHRhjE9iRs4Y
	72Ud5DWKG2cC1475dC9GWoSV+G8V5PjA4pD72CO6T9g59piT68ZI7pLy0ZTG6DHzrSzUJLlIJ65
	vNhPuBs+YtNz4NuQREb6lGCQtk3T5OD4CR59j2MKbD52VIkBjHkXROEYmD0kq5te4hhrJ0xY/sy
	VFCsvZQtwQQMCx3H2T47fp0imPJTpP5aCfZDY/D7qfK44kOinn4S2OULY/bftgBlRZw/kisY77P
	5IpdXmIaVq5P25H2lVHTgzA/tS6v6c2BfS8GMYD3qALs/5gv+AT86wgFyHVRRuWUt652bUZ4ThI
	QKjK8L6sUGKOq9nVIE8g7Zto6ITmWQHNKVcq80/G4Am7/mU/dAkYiiwdOwuXhoGoswcczLn/Wad
	4Q/hqCQmMDStXQxsFD2mOxjgP6/sAD4WDcksyikPZ4wi+k7HvWQ==
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdcf8e79fcmr5557255e9.34.1797898959632;
        Mon, 21 Dec 2026 16:22:39 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.39
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:39 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 25/34] libsndfile1: backport the real fix for CVE-2026-37555
Date: Tue, 22 Dec 2026 01:21:57 +0100
Message-ID: <78fec70f7b2482c3a6d86e73d6638263d4152dfa.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253530
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

CVE-2026-37555 is an integer overflow in the sf.frames calculation in the
WAV/W64 read and close paths of src/ima_adpcm.c which was left unfixed
by the work on CVE-2022-33065. It was filed upstream as issue #1120 [1]
and fixed in PR #1123 [2].

[1]: https://github.com/libsndfile/libsndfile/issues/1120
[2]: https://github.com/libsndfile/libsndfile/pull/1123

(It's also worth noting that the CVE record adds to the confusion here.
It references upstream issue #833 and commit 9a829113c88a which is the
*incomplete previous fix*, not the actual fix for CVE-2026-37555)

What we have as 'CVE-2026-37555.patch' fixes an unrelated divide-by-zero
in sds.c instead (upstream commit c32c090ff9bb). The Debian tracker
lists that as the fix only because GitHub recorded it as the merge
commit of PR #1123, which was marked as merged after an identical change
had already landed as 3d63704f6654.

Backport 3d63704f6654 as CVE-2026-37555.patch, on top of 9a829113c88a
from the previous commit. Keep the sds.c fix, which is valid but has no
CVE, under its format-patch name.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit f4b2dbeb6c7786010e186e8f1ae371b1d80d91ff)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 ...-by-zero-in-sds_byterate-for-zero-fr.patch | 43 ++++++++++
 .../libsndfile1/CVE-2026-37555.patch          | 78 +++++++++++--------
 .../libsndfile/libsndfile1_1.2.2.bb           |  1 +
 3 files changed, 88 insertions(+), 34 deletions(-)
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/0001-sds-avoid-divide-by-zero-in-sds_byterate-for-zero-fr.patch

diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1/0001-sds-avoid-divide-by-zero-in-sds_byterate-for-zero-fr.patch b/meta/recipes-multimedia/libsndfile/libsndfile1/0001-sds-avoid-divide-by-zero-in-sds_byterate-for-zero-fr.patch
new file mode 100644
index 00000000000..278ed9de679
--- /dev/null
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1/0001-sds-avoid-divide-by-zero-in-sds_byterate-for-zero-fr.patch
@@ -0,0 +1,43 @@
+From c32c090ff9bb45e1dae637957c9c9b47b3967623 Mon Sep 17 00:00:00 2001
+From: Alb3e3 <74142887+Alb3e3@users.noreply.github.com>
+Date: Sat, 27 Jun 2026 14:34:16 +0200
+Subject: [PATCH] sds: avoid divide-by-zero in sds_byterate for zero-frame
+ files
+
+sds_read_header() sets psf->sf.frames directly from the file's 3-byte
+data-length field without a lower bound, so a crafted .sds file can
+leave psf->sf.frames == 0. SDS never sets psf->bytewidth, so
+sf_current_byterate() falls through to psf->byterate (sds_byterate),
+which computes
+
+    (psf->datalength * psf->sf.samplerate) / psf->sf.frames
+
+dividing by zero -> SIGFPE crash (denial of service) when an
+application calls the public sf_current_byterate() on such a file.
+
+Guard the division with psf->sf.frames > 0, returning -1 (the same
+'unknown' value already used for the write path) otherwise.
+
+Reproduced with a 21-byte crafted .sds (data-length field = 0) under
+AddressSanitizer: 'FPE ... in sds_byterate src/sds.c:761' before the
+fix; returns -1 cleanly after.
+
+Upstream-Status: Backport [https://github.com/libsndfile/libsndfile/commit/c32c090ff9bb45e1dae637957c9c9b47b3967623]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ src/sds.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/sds.c b/src/sds.c
+index 2a0f164c..1070e653 100644
+--- a/src/sds.c
++++ b/src/sds.c
+@@ -757,7 +757,7 @@ sds_seek (SF_PRIVATE *psf, int mode, sf_count_t seek_from_start)
+ static int
+ sds_byterate (SF_PRIVATE * psf)
+ {
+-	if (psf->file.mode == SFM_READ)
++	if (psf->file.mode == SFM_READ && psf->sf.frames > 0)
+ 		return (psf->datalength * psf->sf.samplerate) / psf->sf.frames ;
+ 
+ 	return -1 ;
diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2026-37555.patch b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2026-37555.patch
index bac8476ee8c..c2e65786ae2 100644
--- a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2026-37555.patch
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2026-37555.patch
@@ -1,44 +1,54 @@
-From c32c090ff9bb45e1dae637957c9c9b47b3967623 Mon Sep 17 00:00:00 2001
-From: Alb3e3 <74142887+Alb3e3@users.noreply.github.com>
-Date: Sat, 27 Jun 2026 14:34:16 +0200
-Subject: [PATCH] sds: avoid divide-by-zero in sds_byterate for zero-frame
- files
+From 3d63704f6654e8bc02fd5b97c069e7fd6a44e44c Mon Sep 17 00:00:00 2001
+From: XananasX7 <mehdiananas007@gmail.com>
+Date: Mon, 1 Jun 2026 06:27:14 +0000
+Subject: [PATCH] ima_adpcm: fix signed integer overflow in sf.frames
+ calculations
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
 
-sds_read_header() sets psf->sf.frames directly from the file's 3-byte
-data-length field without a lower bound, so a crafted .sds file can
-leave psf->sf.frames == 0. SDS never sets psf->bytewidth, so
-sf_current_byterate() falls through to psf->byterate (sds_byterate),
-which computes
+In ima_close() and ima_reader_init(), sf.frames is calculated by
+multiplying two int-typed values (samplesperblock and blockcount/blocks).
+For large audio files these values can approach INT_MAX, causing signed
+integer overflow (undefined behavior per C11 §6.5p5) before the result
+is stored in the sf_count_t field.
 
-    (psf->datalength * psf->sf.samplerate) / psf->sf.frames
+Fix: pre-cast samplesperblock to sf_count_t before the multiplication,
+matching the pattern already used for the AIFF branch (line 241).
 
-dividing by zero -> SIGFPE crash (denial of service) when an
-application calls the public sf_current_byterate() on such a file.
+Affected code paths:
+- ima_close(): WAV/W64 write path (line 167)
+- ima_reader_init(): W64 read path (line 235)
 
-Guard the division with psf->sf.frames > 0, returning -1 (the same
-'unknown' value already used for the write path) otherwise.
+The AIFF branch (line 241) was already correct.
 
-Reproduced with a 21-byte crafted .sds (data-length field = 0) under
-AddressSanitizer: 'FPE ... in sds_byterate src/sds.c:761' before the
-fix; returns -1 cleanly after.
+Detected by UBSan: signed integer overflow in ima_adpcm.c
 
 CVE: CVE-2026-37555
-Upstream-Status: Backport [https://github.com/libsndfile/libsndfile/commit/c32c090ff9bb45e1dae637957c9c9b47b3967623]
-Signed-off-by: Peter Marko <peter.marko@siemens.com>
+Upstream-Status: Backport [https://github.com/libsndfile/libsndfile/commit/3d63704f6654e8bc02fd5b97c069e7fd6a44e44c]
 ---
- src/sds.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
+ src/ima_adpcm.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
 
-diff --git a/src/sds.c b/src/sds.c
-index 2a0f164c..1070e653 100644
---- a/src/sds.c
-+++ b/src/sds.c
-@@ -757,7 +757,7 @@ sds_seek (SF_PRIVATE *psf, int mode, sf_count_t seek_from_start)
- static int
- sds_byterate (SF_PRIVATE * psf)
- {
--	if (psf->file.mode == SFM_READ)
-+	if (psf->file.mode == SFM_READ && psf->sf.frames > 0)
- 		return (psf->datalength * psf->sf.samplerate) / psf->sf.frames ;
+diff --git a/src/ima_adpcm.c b/src/ima_adpcm.c
+index 18b56c49c6df..168aec625741 100644
+--- a/src/ima_adpcm.c
++++ b/src/ima_adpcm.c
+@@ -164,7 +164,7 @@ ima_close	(SF_PRIVATE *psf)
+ 		if (pima->samplecount && pima->samplecount < pima->samplesperblock)
+ 			pima->encode_block (psf, pima) ;
  
- 	return -1 ;
+-		psf->sf.frames = pima->samplesperblock * pima->blockcount / psf->sf.channels ;
++		psf->sf.frames = (sf_count_t) pima->samplesperblock * pima->blockcount / psf->sf.channels ;
+ 		} ;
+ 
+ 	return 0 ;
+@@ -232,7 +232,7 @@ ima_reader_init (SF_PRIVATE *psf, int blockalign, int samplesperblock)
+ 
+ 				pima->decode_block = wavlike_ima_decode_block ;
+ 
+-				psf->sf.frames = pima->samplesperblock * pima->blocks ;
++				psf->sf.frames = (sf_count_t) pima->samplesperblock * pima->blocks ;
+ 				break ;
+ 
+ 		case SF_FORMAT_AIFF :
diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb b/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
index bd7a0c1936c..593a949c715 100644
--- a/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
@@ -26,6 +26,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/libsndfile-${PV}.tar.xz \
            file://0001-Include-stdbool.h-instead-of-redefining-bool-true-an.patch \
            file://CVE-2025-56226-01.patch \
            file://CVE-2025-56226-02.patch \
+           file://0001-sds-avoid-divide-by-zero-in-sds_byterate-for-zero-fr.patch \
            file://CVE-2026-37555.patch \
            file://CVE-2024-50613.patch \
            file://CVE-2025-52194.patch \
