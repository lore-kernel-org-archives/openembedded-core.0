Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5727.1796600045436002171
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:34:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=ZlYOMOzm;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=ar+5gRA+;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id E3E611D000E0
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:34:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Sun, 06 Dec 2026 18:34:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600044;
	 x=1796686444; bh=lehq/Q1UlveQwUv6xM8DQqOB9LzBdpsi2YpIArLxaZ4=; b=
	ZlYOMOzmZzEMiysc5xlLmvxGbF/EvKlbzS0bm50XH8R+FaOl10BS+/kh+prvS8Gh
	DpKeZEYt5R0hO3vXBELCpvLR0b41/dCB1Ko48mW/Nf4c6/4AE0zvYcVdozP6zmT/
	BmTbxPrIUIB0t/2jI/GL2Y0oip9YqR7iDzWTl5Uhqye2Uq/ibxBtexU2Gv7N+JNj
	Id3peakzIDRsA/5uklvtSl6gYb6UdlxqhO8NrG0drvCTsRnSGKIjuTAuSiU9Ck3G
	akb6Kzqwbca8ETiXx/zO2rgzVm4JW6ZGgqPK1NZwaih+iU89czjZoqaexy8qLzSi
	2krqVVaY5htWQXOxYBwIrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600044; x=
	1796686444; bh=lehq/Q1UlveQwUv6xM8DQqOB9LzBdpsi2YpIArLxaZ4=; b=a
	r+5gRA+Gx+WAzCJFlicS6wsAcy9RLbHyfO9E7KxVyoI19dOqq6r5uPnzlgjMSefU
	JSGScX1DHfOc8BMliAviL/YquBCvi4qC5+5O8yLu/MuBHD59Kx7ChQkKOJ79/ijN
	XLy2Op4MIKlXXj/FVT9wQE5CSXSVwL/1MQnEzz2XRN0KXvaS+sG/Dqljc3X8hb4F
	OKlVmBkNEtrwnfIS0Vwbqjm2DL8pHD3EvdiXWaRePaXL02Jibeib/cOSN798D8jS
	cQZo4sqI2o8M38tSGYDvJbMBXRfoWL4ukrDAZZ4Q4+SjZka1yDpeGLC80DTiHcRf
	qYFLOSE0yTUMefxXDSPFw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600044; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:YegELQ0EOmiHB/74YlSgT6IHVhvid4974laiWau27oae4QW
	3miQ/OcHs25Vh1VdyPJ4ksVrwBPipnrf6lA/2zTMkZDSSiLGPwaPiaHFplOoCkiu
	dQmH16ZnulfPN8I75QjWS58pH1kwG5Si0hlCupByPp6X6U3tQrUv+awQFtC5oVl+
	ubqMMxN8R01Is7n4fXzLNEXrNmYaxycmKh6pc5rMM5xF0OihGQVtU/6e0sLa5duk
	jbj4pSDg9jGOgFf5zgSWlmgBpatmsuh+JO0AO1Y35RyTZlnkIEwFDTYgfmkxoo7D
	0o9xcta/qhhpBGNeoJ1BLrbXFGdvD0oVUB2PIRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:P4kr4didGR9vbsyNzHGMtM+5CGWPb8gcapPu8DYRQnw=:Bf1KXzhTujZOu8Szbecvj4oFwbYMWJ2M16ZpKw82jXs=;
X-ME-Sender: <xms:7PAVa0giQlbPAOVvVM7vNM2bK5-HTx-jWU64Pzyx3Jn8hkPsosWfdg>
    <xme:7PAVazDo6Ach6eH7hHCgbFay2gLtCsrsGki6pCyC0tLE4IeI_PF7N1WE9CY3GQQRM
    2rQ7jBB0qVgPIEISyQmsloUOzEjZP3Nu9EXD396wmKxaiOtBOzug3Yh>
X-ME-Received: <xmr:7PAVa5vyTn9h8rQME058EybR8WMwgkl0Y5Qo_6Dc0j4QcihR2Mwj-BKTmDjvomYjpg3L3NwzXYeqV5a0cb7q9p6pZp56hgMRaVCpVV4p>
X-ME-Proxy-Cause: dmFkZTEVlDZA8y0uSXiid+/GqCjZ7CEq0Oy+f1Woe1c5H/rq8QMJcass8GPfaaL+ouY+vS
    56XALvZ/IS4Z3G3nXGCdkHUQL1WabF+5jF+pEChiE7qw2W3ZAFB8ggNQApFS4mpznKDcfa
    I97RqjbIIXzY6w4eUF4llgpdd5XFamqBrvyNsKuA4WUCQ5GAo6+4q/WiFAiEhE40Ugqwp4
    y+jdQ0/3/aUv3mgr5B9EMOm/okG4RFz5/A1WktUtjmWjoRcdW/ukBgKC0HeHvxlUC/460s
    qcgZxj4Yjfmpe3cleJ+6eTE//dBJ8hh8cIzaLjyfoEroRjMBGI9ycoDW0Nx4Bx7Y3Ri0RR
    E86KMIktePIXzHPzV/2hhWXT26ZKTtlMoSFmWD2JnDXX/22s8I3WooOw0Ry+cGSfKo76Wy
    9tQVoxpUy7SFz9iUuylnqUzgsyBRGYiFf29dmIu3ylKBMOJ76IHsr+2LGi+T1UsFe0Kspj
    Rn7NKYjUnR3C4v4V0zYE6w5Z4B3rp//LT2qHeHY+0qnZW5+QhKe3JFAH1PcT7wMTn3BFd1
    YGKDWqiomWIwW3bYUMFjRRodBabSSPbOaRii+GFGKHFmzxf3YCBPs0aS3nH6YpigyCMu2g
    LUMBn7x/SH+2+rrl3LxHE6BHONWA0CQDLDb8h+zqFaAD3offFqFzsEZEKiWg
X-ME-Proxy: <xmx:7PAVawbXUluGGionHfoSD8NGFTpgxxso5ck_s_ECWZbeNm0yvg5zDA>
    <xmx:7PAVa0Vvw6Y4WwGZy6jzpTnf0QxHWc6NSKKcXSCfNjRw1zqHXYUFng>
    <xmx:7PAVa85JYp5HHWeMobE3kyTZqNTZ3K-vn72tbBCHtNzUg3p6njKv4Q>
    <xmx:7PAVa3gzpUciLpQIoK2u4ItcQXQTW1nbBm1hMvH8HzrnbQkrPlNzzQ>
    <xmx:7PAVaxG-I-P77VpEYc5cqMowOqgXa9Rak7fhR6B6JbwbhuDOMnJIFYaa>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:34:04 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:45 +0000
Subject: [PATCH 11/15] libsndfile1: mark CVE-2022-33064 as disputed
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-11-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600031; l=1347;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=Bf1KXzhTujZOu8Szbecvj4oFwbYMWJ2M16ZpKw82jXs=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAhAOncRJrJMFEa9wBrsrxNohXfIs0g0s81/LG/V7wu6oiFAAAAIBeWp7gf+wS1kl
 taizH2E/mtobjofjKGif8SpbT3v/oz
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252154

CVE-2022-33064 is a UBSan array-bounds report filed as issue #832
upstream [1]. The discussion there clearly shows that it's an invalid
report. Upstream closed that issue with PR #1168 [2], which we have
anyway as CVE-2026-109828-01.patch, but that just silences the false
UBSan report.

[1]: https://github.com/libsndfile/libsndfile/issues/832
[2]: https://github.com/libsndfile/libsndfile/pull/1168

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb b/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
index 593a949c7153..d90e4cc2f0b3 100644
--- a/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
@@ -40,6 +40,7 @@ SRC_URI[sha256sum] = "3799ca9924d3125038880367bf1468e53a1b7e3686a934f098b7e1d286
 LIC_FILES_CHKSUM = "file://COPYING;md5=e77fe93202736b47c07035910f47974a"
 
 CVE_PRODUCT = "libsndfile"
+CVE_STATUS[CVE-2022-33064] = "disputed: UBSan false positive, cue accesses stay within the psf_cues_alloc() allocation, see https://github.com/libsndfile/libsndfile/issues/832"
 
 S = "${UNPACKDIR}/libsndfile-${PV}"
 

-- 
2.56.1

