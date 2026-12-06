Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5725.1796600043328986795
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:34:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=EsIDs1TF;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=GTb4Zqy1;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.157, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CE2A17A0140
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:34:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sun, 06 Dec 2026 18:34:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600042;
	 x=1796686442; bh=HXXAwFg6HuVt71HLm1lGQwazgSvqIom07AnmfFPOxLw=; b=
	EsIDs1TFbBSmaFLq6vu18Z9RgbEpD4hdks86JLlMB9ZtzmV/Pf/JqVJ8psgm3IbR
	iCM+NF8TtlmfzYphuLi7lHfeauwJNm9wmYgMRVHYjupj1p4QfWW0385y99Kpzg+9
	Uc4tQ/p/dd0avGNsWOpOH8uAkYuLTEqX46onXFosjPqHg3HERPIctTvRfRXzzn5e
	xLuOZjJPh+WZCntS0MsrtRFJqua+Ur2A4vb5guDYV5aaPwghgS5G25IfC5drRaYh
	qTsk5voQLyDQHcWj7CtMI96sdszzRAoUEmsL3+QMi3OLyhMnpkwTA4GRh64r7b/q
	gcC1kZcu9a3BehRe8D4vCw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600042; x=
	1796686442; bh=HXXAwFg6HuVt71HLm1lGQwazgSvqIom07AnmfFPOxLw=; b=G
	Tb4Zqy1MaE7vLp47JNeeJrdMH/qwL/ENh6YGwzsDzYuXw2kkfKL2OumEwuyFXvZ9
	OX1B/XQvrfrXw0FtqIyh3HooxeK29y5PYBli/zL9S9sEVqbbvay2EnL2tsuE1oFy
	cA4sAqu+gzNeoj/cQGWtNKB5PJDXcee9XxqvHTZ+WckmCtyDnQaMaTUDhI1OvIcU
	EEN9eXj94BMnck5uo6VaCy2cfnetjosoclVyu0VdQEHYjq8pkUWql3q8w4aLo9UZ
	NnG3p0ZIdsEbuQlO5H+JzjsJszGDteJ+I0ln8WQsOCJEsyRAsoYpoNwDAgEJjxPv
	J3TtudXwJSWsrG13fcjxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600042; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:ElFLxvYJqRz5FwGyPaROCPizGtCwWL2wwAexcrYA3TCoxva
	w1Lb+0vbyOeMmbQEtTcOW95z3/kXdfY3bgx/CllnWGCXy4a7VDr1GuilCpazb+pI
	mTRVyT++yRQb8pw3IgLt+z/w8qx/ax+2S5DGSg3isqtwa5R3LY4z4eGBesrghEo/
	rmwVsB62pKzEfMjPUPHDIjUyV2+JCfcUjAdIT3t/zSImjgmfWCtD4u10iLwFsPfd
	MOmEt6hgCBcP+rXIzjZITvacf8hHF+6QzZvbCU/joU0GDrd3kgtp2nipyNljUPeu
	l6w6kPHUC05dwwCYakAOrPbEkS6t+NrXr7sI/zw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:HThmU7Ie1/ZcUlb5FATknX/WAY/2CmwIaz51GtvEiFM=:FYzZVSLbzXIrvv2tYrkSTQX9apMXk0enFXplRoWV3Jg=;
X-ME-Sender: <xms:6vAVa78xaCUjOmpm2GovQq9MjYeKYUXv02_L5e4-kEPwQecz9bGuEQ>
    <xme:6vAVa9tntuCxqMaNJJL__dHlvgtaVf1v5uWLdRuB8vu-SVkuqGmMnb-owIpbthAj2
    lx8JeiG2OY0aR2qpeEgZ46ntduX9bEq601mtyUGvPpYsfdVqxMhi00>
X-ME-Received: <xmr:6vAVa2rwJWsBp1kSDb6H3nvZaOfH-MEwziIcbaVVSm993dHqIJn4m_wONHZG15l5TlZPl3NSwLy8DOZaAsWP3IVgyMjX4HooF930tIdK>
X-ME-Proxy-Cause: dmFkZTG1Zdpn/pyBuG7ovxUcjfntibJc2tjKdo0AKc7MDzyuq3pcEqwr7k8Yth++QCTkla
    gfQ4Ca1LZmU6iWXkisOIcxcmGdkd+GZy+IG/WxBbL8FT5L/5bqTylgr2jDaE5VouqJeF4N
    PT9lOXYnh56k/HBZaLd1h65Wxp6HaVFVxhCvJZgB/ZsLG4qCj/FOtaQ9eisS5nWUM7qc1t
    qTVb7/i1n7ebC0pgO/0orxmDKf6b0tecHO7UcqgnquQYEwmVq4zqVVYi68y+UPxRcCn3d3
    6dCzH926sZN2pDkPDtJQyKhimdYiOEH0FjSanW1n5trUUSZDgYZNRMeLgqvHQHp8EDTyoj
    QlRvDzOIeSybm5mHbgxV1Uxa7TRRS/bj2CuOSlf2B1qq69KRphKpfTcnswkLddCzC3NxbB
    r/IXl3v19OpfRDfsosVRPkdm4rK9MG4polzOJXfyl35c7P6c7PEHT6q5yz1ozrXp4U2Ff9
    xJdTZFhv7FSymGTVotB1PZdoMZAp9JhIODsLpALOu4ifjS3mOLNm9/PAjkQ5bXGHo4fEbI
    cTr9UqKzqK8dsWD9KUqZIHjDTHZb1srgJ+xB1YNbAeLcbPTjJYcQz0MM3CJ+Grh22LZaem
    EQzgqgO4GMNUWZOIHWmrOGxof+B7LNUKg+8Os5mSaXzPyGOIFfLBS0v3uk3w
X-ME-Proxy: <xmx:6vAVayniuGpRg3W95VcV2G0qZTmexjJRWYr9-y85h6Q_JWDOcqBN2w>
    <xmx:6vAVayyfe4GZcuTdgNXgyuU7dQFsMOb-iJ8vWFRRfX6r8p5KCUJRvg>
    <xmx:6vAVayk5zLSCShFEKzzNT8_2wB5YpP-QuffdqBsTB_UqMysipMs9NA>
    <xmx:6vAVazffr5HwUXJvBqZGeswnaPcnr2sMfmfgbZiDfp6uwaRaYTehxA>
    <xmx:6vAVa3jtjBz2xQDjkC_z2VFAo9wnBsbFKt1BrjodHxRuNVYAIMUniHf7>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:34:02 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:43 +0000
Subject: [PATCH 09/15] libsndfile1: backport remaining fixes for
 CVE-2022-33065
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-9-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600030; l=9383;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=FYzZVSLbzXIrvv2tYrkSTQX9apMXk0enFXplRoWV3Jg=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGUAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEoAAAAhAIDoWSnwCVYpb1keZGdEECgS3qmrwHLedbSQ3iTwNOk+AAAAIQDTq0X12PdtgM
 1WDu4toIOPqUD2naKIbZ4UKX9JP0P8Og==
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252152

Backport the remaining 4 patches from libsndfile pull request #979, each
of which is tagged as a CVE-2022-33065 fix upstream.

It's worth noting that Kirkstone already carries all 13, imported from
Ubuntu.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 .../libsndfile/libsndfile1/CVE-2022-33065-10.patch | 36 +++++++++++++++
 .../libsndfile/libsndfile1/CVE-2022-33065-11.patch | 32 +++++++++++++
 .../libsndfile/libsndfile1/CVE-2022-33065-12.patch | 37 +++++++++++++++
 .../libsndfile/libsndfile1/CVE-2022-33065-13.patch | 52 ++++++++++++++++++++++
 .../libsndfile/libsndfile1_1.2.2.bb                |  4 ++
 5 files changed, 161 insertions(+)

diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-10.patch b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-10.patch
new file mode 100644
index 000000000000..bd832a6dae8c
--- /dev/null
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-10.patch
@@ -0,0 +1,36 @@
+From 3fb27a2c93a11dd3321b0b13140d89ebb39060cb Mon Sep 17 00:00:00 2001
+From: Alex Stewart <alex.stewart@ni.com>
+Date: Tue, 17 Oct 2023 11:50:53 -0400
+Subject: [PATCH] nms_adpcm: fix int overflow in sf.frames calc
+
+When calculating sf.frames from the blocks_total PNMS variable, it is
+theoretically possible to overflow the blocks_total int boundaries,
+leading to undefined behavior.
+
+Cast blocks_total to a long-sized sf_count_t before the calculation, to
+provide it with enough numeric space and because that is the final
+typing regardless.
+
+CVE: CVE-2022-33065
+Fixes: https://github.com/libsndfile/libsndfile/issues/833
+
+Signed-off-by: Alex Stewart <alex.stewart@ni.com>
+
+Upstream-Status: Backport [https://github.com/libsndfile/libsndfile/commit/3fb27a2c93a11dd3321b0b13140d89ebb39060cb]
+---
+ src/nms_adpcm.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/nms_adpcm.c b/src/nms_adpcm.c
+index dca85f0b0f8a..61d171c730ab 100644
+--- a/src/nms_adpcm.c
++++ b/src/nms_adpcm.c
+@@ -1090,7 +1090,7 @@ nms_adpcm_init (SF_PRIVATE *psf)
+ 	else
+ 		pnms->blocks_total = psf->datalength / (pnms->shortsperblock * sizeof (short)) ;
+ 
+-	psf->sf.frames		= pnms->blocks_total * NMS_SAMPLES_PER_BLOCK ;
++	psf->sf.frames		= (sf_count_t) pnms->blocks_total * NMS_SAMPLES_PER_BLOCK ;
+ 	psf->codec_close	= nms_adpcm_close ;
+ 	psf->seek			= nms_adpcm_seek ;
+ 
diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-11.patch b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-11.patch
new file mode 100644
index 000000000000..aee65d3b8a42
--- /dev/null
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-11.patch
@@ -0,0 +1,32 @@
+From 09f8f8d5544d98a5a2d28504c02314a2a816ac37 Mon Sep 17 00:00:00 2001
+From: Alex Stewart <alex.stewart@ni.com>
+Date: Tue, 17 Oct 2023 11:57:23 -0400
+Subject: [PATCH] pcm: fix int overflow in pcm_init()
+
+Cast the int-sized bytewidth variable to a long-sized sf_count_t type
+prior to calculating the blockwidth, to provide the calculation with
+enough numeric space and sf_count_t is the final typing regardless.
+
+CVE: CVE-2022-33065
+Fixes: https://github.com/libsndfile/libsndfile/issues/833
+
+Signed-off-by: Alex Stewart <alex.stewart@ni.com>
+
+Upstream-Status: Backport [https://github.com/libsndfile/libsndfile/commit/09f8f8d5544d98a5a2d28504c02314a2a816ac37]
+---
+ src/pcm.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/pcm.c b/src/pcm.c
+index bdf461839e86..a42e48681962 100644
+--- a/src/pcm.c
++++ b/src/pcm.c
+@@ -127,7 +127,7 @@ pcm_init (SF_PRIVATE *psf)
+ 		return SFE_INTERNAL ;
+ 		} ;
+ 
+-	psf->blockwidth = psf->bytewidth * psf->sf.channels ;
++	psf->blockwidth = (sf_count_t) psf->bytewidth * psf->sf.channels ;
+ 
+ 	if ((SF_CODEC (psf->sf.format)) == SF_FORMAT_PCM_S8)
+ 		chars = SF_CHARS_SIGNED ;
diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-12.patch b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-12.patch
new file mode 100644
index 000000000000..2304d04938f7
--- /dev/null
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-12.patch
@@ -0,0 +1,37 @@
+From 49704025956f03751d3436a0bb42287cd7f434b6 Mon Sep 17 00:00:00 2001
+From: Alex Stewart <alex.stewart@ni.com>
+Date: Tue, 17 Oct 2023 12:01:00 -0400
+Subject: [PATCH] rf64: fix int overflow in rf64_read_header()
+
+When checking for mismatches between the filelength and riff_size, it is
+possible to overflow the temporary riff_size value used in the
+comparison by adding a static offset; which is probably fine, but it is
+offensive to overflow fuzzers.
+
+Since filelength is always a positive value, simply move the offset to
+the other side of the comparison operator as a negative value, avoid the
+possibility of an overflow.
+
+CVE: CVE-2022-33065
+Fixes: https://github.com/libsndfile/libsndfile/issues/833
+
+Signed-off-by: Alex Stewart <alex.stewart@ni.com>
+
+Upstream-Status: Backport [https://github.com/libsndfile/libsndfile/commit/49704025956f03751d3436a0bb42287cd7f434b6]
+---
+ src/rf64.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/rf64.c b/src/rf64.c
+index 123db445a232..c60399fb309e 100644
+--- a/src/rf64.c
++++ b/src/rf64.c
+@@ -242,7 +242,7 @@ rf64_read_header (SF_PRIVATE *psf, int *blockalign, int *framesperblock)
+ 							} ;
+ 						} ;
+ 
+-					if (psf->filelength != riff_size + 8)
++					if (psf->filelength - 8 != riff_size)
+ 						psf_log_printf (psf, "  Riff size : %D (should be %D)\n", riff_size, psf->filelength - 8) ;
+ 					else
+ 						psf_log_printf (psf, "  Riff size : %D\n", riff_size) ;
diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-13.patch b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-13.patch
new file mode 100644
index 000000000000..4989443b83b2
--- /dev/null
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-13.patch
@@ -0,0 +1,52 @@
+From 9a829113c88a51e57c1e46473e90609e4b7df151 Mon Sep 17 00:00:00 2001
+From: Alex Stewart <alex.stewart@ni.com>
+Date: Tue, 17 Oct 2023 12:19:12 -0400
+Subject: [PATCH] ima_adpcm: fix int overflow in ima_reader_init()
+
+When calculating sf.frames, pre-cast samplesperblock to sf_count_t, to
+provide the calculation with enough numeric space to avoid overflows.
+
+Other changes in this commit are syntactic, and only to satisfy the git
+pre-commit syntax checker.
+
+CVE: CVE-2022-33065
+Fixes: https://github.com/libsndfile/libsndfile/issues/833
+
+Signed-off-by: Alex Stewart <alex.stewart@ni.com>
+
+Upstream-Status: Backport [https://github.com/libsndfile/libsndfile/commit/9a829113c88a51e57c1e46473e90609e4b7df151]
+---
+ src/ima_adpcm.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/src/ima_adpcm.c b/src/ima_adpcm.c
+index bc61f4e5ad71..7464d1b33308 100644
+--- a/src/ima_adpcm.c
++++ b/src/ima_adpcm.c
+@@ -187,7 +187,7 @@ ima_reader_init (SF_PRIVATE *psf, int blockalign, int samplesperblock)
+ 	**	to avoid having to branch when pulling apart the nibbles.
+ 	*/
+ 	count = ((samplesperblock - 2) | 7) + 2 ;
+-	pimasize = sizeof (IMA_ADPCM_PRIVATE) + psf->sf.channels * (blockalign + samplesperblock + sizeof(short) * count) ;
++	pimasize = sizeof (IMA_ADPCM_PRIVATE) + psf->sf.channels * (blockalign + samplesperblock + sizeof (short) * count) ;
+ 
+ 	if (! (pima = calloc (1, pimasize)))
+ 		return SFE_MALLOC_FAILED ;
+@@ -238,7 +238,7 @@ ima_reader_init (SF_PRIVATE *psf, int blockalign, int samplesperblock)
+ 		case SF_FORMAT_AIFF :
+ 				psf_log_printf (psf, "still need to check block count\n") ;
+ 				pima->decode_block = aiff_ima_decode_block ;
+-				psf->sf.frames = pima->samplesperblock * pima->blocks / pima->channels ;
++				psf->sf.frames = (sf_count_t) pima->samplesperblock * pima->blocks / pima->channels ;
+ 				break ;
+ 
+ 		default :
+@@ -391,7 +391,7 @@ aiff_ima_encode_block (SF_PRIVATE *psf, IMA_ADPCM_PRIVATE *pima)
+ static int
+ wavlike_ima_decode_block (SF_PRIVATE *psf, IMA_ADPCM_PRIVATE *pima)
+ {	int		chan, k, predictor, blockindx, indx, indxstart, diff ;
+-	short	step, bytecode, stepindx [2] = { 0 };
++	short	step, bytecode, stepindx [2] = { 0 } ;
+ 
+ 	pima->blockcount ++ ;
+ 	pima->samplecount = 0 ;
diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb b/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
index 3a0e1cc6a46c..bd7a0c1936c4 100644
--- a/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
@@ -18,6 +18,10 @@ SRC_URI = "${GITHUB_BASE_URI}/download/${PV}/libsndfile-${PV}.tar.xz \
            file://CVE-2022-33065-07.patch \
            file://CVE-2022-33065-08.patch \
            file://CVE-2022-33065-09.patch \
+           file://CVE-2022-33065-10.patch \
+           file://CVE-2022-33065-11.patch \
+           file://CVE-2022-33065-12.patch \
+           file://CVE-2022-33065-13.patch \
            file://CVE-2024-50612.patch \
            file://0001-Include-stdbool.h-instead-of-redefining-bool-true-an.patch \
            file://CVE-2025-56226-01.patch \

-- 
2.56.1

