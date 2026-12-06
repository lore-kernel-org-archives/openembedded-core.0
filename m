Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5720.1796600036979596873
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:33:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=ejoGqQzU;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=nB6JTwm1;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 59E4C1D000E0
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:33:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sun, 06 Dec 2026 18:33:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600036;
	 x=1796686436; bh=r2mOrZk+0r2e/vmxyrZLI5pukQVsef0P/EIb5IM6aUw=; b=
	ejoGqQzUGTyxl9ngSGMsg7ohMBJPIt+GJIfngodIvhT56pN1xkJyZMK1v0uQKApk
	NIb73xuUbb/T16y2nZCCr/YSdtUdpKVe9aguL0yzPt6u7HB4ebrl1MFZXpoAQIdb
	EIaYcVqD30hnlYNVaCKsm/PNL/s12ZfbCnRZID/1AZLPvDMBKXcURQytKqdZERDt
	vcrIZ2cLUrDAKuU+7B24sATYZhk2EqjVF1Q7+JtAlzrjvJsGb6RV3M1svYwu5uuS
	RK1cSvItn9iuk+QrvzjcL7T5aAfxhcmz3HymssLKrfRfLCGIVaCvl9zNuT/+8MAn
	F7ZL5jvWhND78Mu6wfysyg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600036; x=
	1796686436; bh=r2mOrZk+0r2e/vmxyrZLI5pukQVsef0P/EIb5IM6aUw=; b=n
	B6JTwm13nfYczvtvDB+4ksXSgNO5uhhC7ZA8wz39NZrDpLXeNCr6359otvIcINmu
	fsRkv+1E0ZxSePU5Sy8nMnoJzG8P/2nuocOsIkne8Ju/7J9C5wUeAj4+kyiel/fa
	TfplWfMDlhV1IjpZmGZFsmfg/sauFeQ4oLfZBgw71gyiRFhmWfnZ9ESTtDWApvyu
	pTYkZ5VQXP9iAN38UCed0mtZbYevit5cgaS/St4+dvjecp+OG7O8E8A2375uj6NA
	kOOgFIM++kRH1M19Vzfy2xKba9j2adg9QRHNZeHocg/41xLeYOG1vqvYWpx/pzyX
	RX8i0yHV2LL9eOkq1cqLw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600036; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:XgB5CvbXDzrx0o0LZ7EqQw1ZB5lJB/uKT20BRXN2jZp4pV+
	tMn2Xr64J4puuXOXCaL9DPAfyaW7RA9S3qikQ4e/98IeqahMhgR9iPUnID2cUor+
	riZ1iShJkskLKQe4tRsw8Y5Txjj4TJXjIVUwnJE1mxeMRgTXchSUVRpmSMeIqSPp
	0i56UsaYn7DYJt2tuiVLtfNWOxsQ3jvwc03Ib2BQVGajkt9e67g8rM+1BlG5HOFl
	u1eot214NjqZSlQh9jJ/SM0A/c6jtfVSt6IiCL/j4pNNGc0/OpMLJY0Yi6aTPQeO
	ysyQDj8MkHmYY4P2N1BxYZ1O0d/HyMqMz2cH1GA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JxpiqNyo/OUCwEeSBHBeNMIGffYVZPOnuk0RquBCyKc=:Iz8Qi8ZP0y6zFOpPRFJypmH9ej9wX8RQazxNAm2g/7k=;
X-ME-Sender: <xms:5PAVayVSAz0WcwlzvsthFzWp4gySekBAnJ3f6JERndaEpoe5Pu9HFg>
    <xme:5PAVa0nX5p5ZCTRBF_HfWfu-7oaNqNFB961dv4hxr_UbUYqG-pHgqzeXLyPrMWkbC
    N0CDTIIDQWmiX297wzQoPRBE0PbypAmGZuVCx4Y6obbWRz7kBhKSgBj>
X-ME-Received: <xmr:5PAVa0A2Sge2Yy7nXeFR1BdX3qh0Orf2iwqpf5afIQGvDu5LZoIrxslw6OYDAghawM5HFVwVHPi7ePWaRurx9RzfbPyTbgG9t9pmOBPx>
X-ME-Proxy-Cause: dmFkZTGMsZf+z+w9gqF3VgUGxtnXQV5369+zCvUL1zHSFxwf31UrDxnORfxk9crl8RChXI
    Tgh1ecDaVw3xfhKJDQyx6K1Sg0nRyZHHykyuEsOlFC/BdR0N3UezhEEvYu92meyhL0tzrR
    4jvF/WrC4FFl5TFY0L9uKeroOVmotwnqu2IDpV73eWpOEO3FGjWTXAosL6hfze9vOGC306
    T4lTT54XGvtufQM+HSYUgF1L9L0Ct0XPFhWwRN0ckcv1fa8bEdsPQMCH6kZpeR6FBAMaN7
    q5uW5IYhgkonkGpHyKZPyOhk4XGA598oH126mKfI7JAro9g+xFHR7a6iwfeUu/qLKk44gp
    SDk7y6qNN8ntIy2NgQdSDlJlr/jlpcGmz2OydWs28s/kjsX0KRD5A1iY92x19GrFnpg+2F
    AWbmCukVRNLf4o70OcBhb1rsqWMlrIZ2OA3ROlKL96+ZiDcaSM2Pc9d9fXN+J56eHZQaf/
    b4Cjn92Yrm8iTXFvfvIEeRNfMZKrQMhQ41hU6Aw+TvXJRbnOcYiRE/40S0TKhBkqQi//2s
    kizDEiYofBSHolyn0jcDZuqgM8/0W7ITjBAkwSHGeQYyHMFNaFa/pOm+nuwQKK98ANxVTJ
    +C15Oz59E948vqM/tUJMYFzNOcnUuuAXS6TMa9dfCEFBC+JSeFSheLHvLO/w
X-ME-Proxy: <xmx:5PAVa0fiMHIJB417lZrOB-sErrJSlufPbeI75ekm-GVJwRjPHxel2w>
    <xmx:5PAVa_KfVp-uJXJ8Ju16ej6jAU8CtOHVBiEV9-09aN7YDfHTXV-EFw>
    <xmx:5PAVa3dxRZh4GNoN5uLUK2XiIQ_-Pd8h0a-UWdGgd5I-xmusuJSrRQ>
    <xmx:5PAVa23syuBJDOS9L_r123MPZn7ifWxfHOJhxwFMooZpx8eh-HytDQ>
    <xmx:5PAVaz7JRTcJyu7iauMN94N_tr2wUmyEYBs1_fCFQc-5vLAFRkJ1bgRc>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:33:55 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:37 +0000
Subject: [PATCH 03/15] cpio: fix CVE tag in CVE-2026-66486.patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-3-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600030; l=974;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=Iz8Qi8ZP0y6zFOpPRFJypmH9ej9wX8RQazxNAm2g/7k=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAhANxI45x2lN3+QlW3dLhA5IT264UkmBjQaZqrth0U4MJRAAAAIHegBSBjRa4hwn
 BqO9WzihUcoGGbyAbZnz+TUlF6Mdt4
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252146

Match the CVE tag with the patch filename.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-extended/cpio/files/CVE-2026-66486.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/cpio/files/CVE-2026-66486.patch b/meta/recipes-extended/cpio/files/CVE-2026-66486.patch
index 93199a337ef9..52da9f1a24a9 100644
--- a/meta/recipes-extended/cpio/files/CVE-2026-66486.patch
+++ b/meta/recipes-extended/cpio/files/CVE-2026-66486.patch
@@ -12,7 +12,7 @@ Subject: [PATCH] Quote file names in error messages and in listings.
 (process_args): Set default quoting style.
 * tests/CVE-2019-14866.at: Fix expected output.
 
-CVE: CVE-2026-66485
+CVE: CVE-2026-66486
 Upstream-Status: Backport [https://git.savannah.gnu.org/cgit/cpio.git/commit/?id=2ff9600c9ef32e88759843cdbde74c8db5ae9b30]
 Signed-off-by: Peter Marko <peter.marko@siemens.com>
 ---

-- 
2.56.1

