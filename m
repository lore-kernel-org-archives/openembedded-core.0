Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5566.1796600044717241158
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:34:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=JpJOe9Vq;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=wzTSZ/aX;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id E6B311D000E0
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:34:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Sun, 06 Dec 2026 18:34:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600043;
	 x=1796686443; bh=2EWHTa0hg6Dms4VMGcRP0ZMPS5vg/fksooWxVnUlp88=; b=
	JpJOe9Vqg2MGwT7RVy4lGAT6CbZ2D9d2skhnD99megq3pk5sS204Z/bL9ckMSAzw
	+dtCUJpzUQ1BIqv44sG2WsGLBtlcifyY6YDyHBmsURx7Gf6mc7zEh0ND5jPgqETX
	O6NHjNbb2LRCDjYhaLbV4Ab4xKIg3yUolsP8FVP7W3S5YzocOrjyAaOxdcSS6LLq
	SWxF2JSReH3y9MJedjqpTRGHu4SL4ga1rv39nU1bXnCPTem4Dni3kpdh+scjnLL/
	AVkXAJRKlRRDwtNpzBY8tiqUttP8SnyJL9+3caKI1u83J38T4cfNQTZ5qqZwgOhO
	P1Nn0fkInIGNOFZj/RFSbw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600043; x=
	1796686443; bh=2EWHTa0hg6Dms4VMGcRP0ZMPS5vg/fksooWxVnUlp88=; b=w
	zTSZ/aXdmV9RHnLlrwRgVpogp2/bQZ8RyLWAYdJMmh6bfDitMEB2aY1N4LPr8sb7
	NfbLi2fdd+SgUFC0dl6C+YlPRgYIoFzNosK9CSE5MQCng5HaKPHq85G0VRurSf01
	IlJIcFS0jXe1txsOv/Ps06bzLpf9J+aSKU2FNrkA/gCXZCesezcgjpMrRziQrONT
	KeKhaicqYrBYAsTtx8yqGnQqbtzv8wbhHpKdkU+6OyHJsJveFLMXvavm4cnZPqil
	rKb3V3NMaer9z3JIhjpELBxRptncr6CPWvv/jd3K+FsIknFxbL9ZQiY4Vt9QXizH
	Pt4VpT1jbNMoCH/d2MmWg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600043; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:oy++YrDgqaixD1ZV1bSK4T7b91gel6oLMWcWoDh45UXSIj0
	Lb06wWjJ+t0SzzAuXjwPpGpKKq3Tt6uq0qaZyZhmyKsasBri8/npH1uI8N1BY9nG
	wxY9e8EVxBB5paJlKxxSkdBUKXg6gkbAsV7FyyMo0tD8FzQhr5eyvrGUBkqdLoln
	SExs+TdVmn4JcfdO53pSo9yczgmMnAw8fvycZTBrEDLBxVjavnoy255P7gPJ4K+x
	5eSEFnUq8E+BuTJPDeIyAEVovKzYhRifXJ1B/AKuNPdufKLSIeRmvl0UAlYT0UkO
	HrzQkxTNfJCEmZotycJEup6MEGEPOivYd2B0PUw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9KxJvr+808mLWvfbissMmlWNGg0ME0XYFH7fWYPid3s=:ThyaUQ3+nwwyKzAX/zLatX6XkDT4PS0tOVFVyyZJ/X0=;
X-ME-Sender: <xms:6_AVa0zcAuzPEIOFD-ipgXSNje3vOjWPXGXqn8wBwP-U0Zhe4wd2ig>
    <xme:6_AVa-Szx-U02kU3YjGqgFQ-dRqLpS-LcwLc3EGT1foIoGQ8CshJKCYRYHcRM8ddQ
    vy21cWmuunkIiSqE_TTMDMvMW1pOViI7cG2ygOQVdeXKjlDxFiWUpSz>
X-ME-Received: <xmr:6_AVaz9mHwQQcpAQVxZXUaSBG_DMD1VswomO0NRbWOqSyOIuztsqDFFqMXdAAHo4oHOjHzpCdqYLlWDj8VfI6W17lBpjxqs0IGWcAyq9>
X-ME-Proxy-Cause: dmFkZTEIH1xrvkhssWn1cgJ20qXdTncljZNSQkieu1ejewu5AMGc66US8dSGiNa8Nu1aHM
    Cl5mxHrb1RqfSCCRLo0fJTKa1vINwIvpw84JXB+4QiZQQI0VDd3dosO2LndsN9q34yn9nq
    DFjD9Xudhk7sS91UrmpGzKkK06lX5YZ6AZzoBRVlDyfr+y+AcaEOCQ0JEEOq0ByRalC0Am
    wn67wl2Q0McAmMSyqGr3Xavce0E1T+ld6pUYZIrIKn+xPGNhqZC3mbTKLWgGuXVnZAqIRL
    NUe+mO9AL1b4Eo+/ifjVJq6uv8nNLz0bjG2paglwLx/clgctZWrrkP/6dl/SNW3r0efLrD
    mSyP35AoHdl8KDi5l80fHtkGqJmffat2PvCzx2HY5iXRP+gCnq8rNO5zRjxHIu+No4qMQY
    8U2an9U9a4Sv+JxbI/YStERyEmBcwenJUJWurx4mkoBKDPnYpjeMeeDtFtYhI0yqHd+vuO
    t1zAj1ASJ6Z3+W/Oo0NSf27dNqRjQ/5uHLnG98hKw06DT92lQiyqhYxeFEObgWKeqSl1P0
    6JwhpKPoackJW3/nqC/kRMg6kFxOp7z6QYKPgqe9jR3JbSuUsYUjFf4r2hXtKWnXzzsEtc
    dcQcYfdw//MVmLSVZrSrusUiYKVeCo8+mI5nK4wC6FrE18CuemNgXMKKWMyg
X-ME-Proxy: <xmx:6_AVa9prKQNa37FKWmjeWx80iqIcGcgYF4lKyZfZkOZ5EJ-xaQKC4Q>
    <xmx:6_AVa4lFR_LSafngQgaxdYYnr8U9zyEhhnRKPUQd92kK6PjxOHiwvg>
    <xmx:6_AVa8KctbYT_aqVQbmq2kkVXPAfFK4zQ0jukK3zdAG__BZlYB_aYw>
    <xmx:6_AVa1y9lpBd3Dk_Vy6my66GGPOLz1Lkf-5lEuJYCFPyHwAptEMEuQ>
    <xmx:6_AVa1UGREIO5CYKYtxOVtz_-0K2dBicYsgBXAeDuR0PW7zhujsDqhM_>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:34:03 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:44 +0000
Subject: [PATCH 10/15] libsndfile1: backport the real fix for
 CVE-2026-37555
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-patch-fixes-v1-10-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600031; l=8661;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=ThyaUQ3+nwwyKzAX/zLatX6XkDT4PS0tOVFVyyZJ/X0=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGMAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEgAAAAgcnD5w3bBlJtVWijrXUXFmBlrhjkjvQhEUa8+bM0zQ1wAAAAgLbNQlMQ5lO5sD/
 T2K62unJZqzRQFFkT5djws0KZoHoY=
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252153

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
---
 ...ivide-by-zero-in-sds_byterate-for-zero-fr.patch | 43 ++++++++++++
 .../libsndfile/libsndfile1/CVE-2026-37555.patch    | 78 ++++++++++++----------
 .../libsndfile/libsndfile1_1.2.2.bb                |  1 +
 3 files changed, 88 insertions(+), 34 deletions(-)

diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1/0001-sds-avoid-divide-by-zero-in-sds_byterate-for-zero-fr.patch b/meta/recipes-multimedia/libsndfile/libsndfile1/0001-sds-avoid-divide-by-zero-in-sds_byterate-for-zero-fr.patch
new file mode 100644
index 000000000000..278ed9de6795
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
index bac8476ee8ce..c2e65786ae2a 100644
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
index bd7a0c1936c4..593a949c7153 100644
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

-- 
2.56.1

