Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5568.1796600046510334260
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:34:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=lJ+Dz9I6;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=BPLRJ/R0;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id ED2E61D000E0
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:34:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Sun, 06 Dec 2026 18:34:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600045;
	 x=1796686445; bh=44N2uXz65ddAocrdKOA2qdPrW842bYwuYT5cePxou7k=; b=
	lJ+Dz9I6j5ZYb4noIEpQ1ogLpZQIwZMgfceysk2HIYa3kywV3uXoKf5+C7KE0EyN
	P1BqhPac+2gIwSAIZqJmSPNnrN6eYOcl4Qzv0S0Q/fi8+g2o45Vsm+WQsNa+56qI
	vqHSyD4ieJg0CA/crkycwOQaamgeKw3VLg+ra4hs/tYMCaHg75k1aVlrpHhMHhQW
	Bff07Z2I+H5TSWICl7/V+0m/OngeB5YA3WnIRXhyVgE9+VBg++aEu2hR7AhFvbIN
	cFv1yeyjxUXTXBVskMWDaTSlEfG8H4KTweHN+5hfi29R8mD9lCjIvV2hLe7sT/Sn
	g5oJDf5wx40p4pymtcdsyA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600045; x=
	1796686445; bh=44N2uXz65ddAocrdKOA2qdPrW842bYwuYT5cePxou7k=; b=B
	PLRJ/R05CYSHHAyeCcxAW/aLGWT3/XVYbecMe2K0auM5yoev5SjaOcMsQSzdrTSR
	XxlSxR87wmarrfZw8aXp/Cw2ugoFUWUNsPgkuG83oU57oHdJTPrz9n0TQOUK5ETy
	7GlvdU0ZxgfdKl7s+j5upNBs+Gt7iJ8j7QDTJWKDIluXk6APfSIyzhAn9x5bySe+
	vJsA0mooaOVMMEl3TrW5753wmyRb3cvm2p1gg+O4QCnlApgUXvBVx7Bk9CHDuOVu
	3tJWDRNOvM9+ZfnQ0D7fawe7Ic88iXiFgd128APmCnYPc4TuzvIVNgRIYkvpCa/r
	gby1kr/DRMAvYJh8u1eZQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600045; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:NSQy3GeVYaE42FZhGqGo+gV670DUk2nv0xyIEYTpnwfNoYE
	efiEQQOOfZtCNTMs80/22gTAXkYoFATZd+cz3ckUNdEaCiLzRbzpwBc83zL+zDvl
	o/77vZQqg55nO5i78NoKXIZKxg21iyd7bTrnc+1fFIweW6WggS2j0GqAxNfDwTU4
	0RXQfSFmWXDPcLszPrYLlrh5Ph2UHqKtYpq6B/jam6y3B6uoABz9eoQYKb8j5FyO
	MRenJHF9Y0FLTeIbjr5RE8KxzXYVN/i+jTUgGfAVzOahPMAimma0eCfhHhAPgXX1
	G3Hp/fbBArwlAAl7bbL3E/hcMJ7Z4YZ86NOH0Xg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:aiMqTKT+MNrgk7GNv+myOSB/GX+sDtvX9SJh1KBjRps=:ASPSD5Neh2WHPBpg1eZqGoEGpG79wmkuZd3DKDlSzEs=;
X-ME-Sender: <xms:7fAVa2a9xNLUQoIsMK1XJ9a76F4jW0DavJCWh2nIDcAeJVEDPScdhQ>
    <xme:7fAVa_bniWaGlH-1U6ttlJKl30D8_G14kmeOmYn64FOavzrQwlxFSVuEIGuauKzv5
    0mNSPSM-kNOvwNFhPQRNWSm20a1jz8PiWjfyxXZyAoADqyfGlY4RQ8>
X-ME-Received: <xmr:7fAVa-m9L-4swfH5DWZfY_ApyyW-P3rLIprksriYmS4rI-lfD19m0S6Z6CZX2ywbFxzaUM7MGIgCNQytKAjluog_yFODvqUQwp2G1kn3>
X-ME-Proxy-Cause: dmFkZTEVlDZA8y0uSXiid+/GqCjZ7CEq0Oy+f1Woe1c5H/rq8QMJcass8GPfaaL+ouY+vS
    56XALvZ/IS4Z3G3nXGCdkHUQL1WabF+5jF+pEChiE7qw2W3ZAFB8ggNQApFS4mpznKDcfa
    I97RqjbIIXzY6w4eUF4llgpdd5XFamqBrvyNsKuA4WUCQ5GAo6+4q/WiFAiEhE40Ugqwp4
    y+jdQ0/3/aUv3mgr5B9EMOm/okG4RFz5/A1WktUtjmWjoRcdW/ukBgKC0HeHvxlUC/460s
    qcgZxj4Yjfmpe3cleJ+6eTE//dBJ8hh8cIzaLjyfoEroRjMBGI9ycoDW0Nx4Bx7Y3Ri0N6
    c4GYziVBkP5xUpoAvH7FC0gW9YFdi7G1GmZm3273/oY94dKH6Enyrgw0XFmwdtXpmssfNY
    TH9Q3wYIVMLGNCZcsd5D7+Fz0EBQ3gdXaMApjBhez85gB+MCp9YJYVO2fSXxk2Yv7Vhu8p
    ouRnthP7fTpeO5Q04zG+Hvs4vKawb/f5yanvCCLKW08ngW2ZCW63XdYyE5KGOCCKdxMUrH
    yU2dAmiUUuQe6Q+I5maI1Rv4w4d9A1ptcTKDMRGB226qjbNpEu/mLxfM7htDrfXQ6Ubupf
    130GN7ySiIMaGHcWDJLkk49xuAQgccg//4g1jy9OOYhM9Pm6YnL4wTNWO7kw
X-ME-Proxy: <xmx:7fAVazx7mZcdeSGf6V_-iUJxDXT2RdoVCLVi0B8UIuF1odVLZmWRTA>
    <xmx:7fAVa0PeJ_7DnA-dJDapN-DJ32yO12KrbLdPAzikCHZMqQqSmm5RUA>
    <xmx:7fAVa_S_BaY_e_zKUpEHboJurvB7AZA--EI3OhG6U-PIMYL-7bGUEg>
    <xmx:7fAVa6albEPvGDHt3Nlf2joTr2S5XkjLFjT5J-N_34iNtmqymNzeHw>
    <xmx:7fAVaw-EkfKw6yb-tMiD7VWUXIJBjTAmFA-FI-3iI2EtgUMWclMUQ6fT>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:34:05 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:46 +0000
Subject: [PATCH 12/15] libsndfile1: add upstream URL to
 CVE-2024-50612.patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-12-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600031; l=1123;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=ASPSD5Neh2WHPBpg1eZqGoEGpG79wmkuZd3DKDlSzEs=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGUAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEoAAAAhALr3vY+aIKSuoC8jFg8GHBa/Bgkb2ukjPNgpuU1zxue6AAAAIQCTr38va5j3es
 gy5Bae/tXjdzumBwLC4Sbnm0qw44xfJg==
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252155

Upstream-Status gave only the commit hash; use the full commit URL like
the other patches in the recipe.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50612.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50612.patch b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50612.patch
index 368dd5446b2d..bbd5183700aa 100644
--- a/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50612.patch
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50612.patch
@@ -4,7 +4,7 @@ Date: Fri, 15 Nov 2024 19:46:53 -0800
 Subject: [PATCH] src/ogg: better error checking for vorbis. Fixes #1035
 
 CVE: CVE-2024-50612
-Upstream-Status: Backport [4755f5bd7854611d92ad0f1295587b439f9950ba]
+Upstream-Status: Backport [https://github.com/libsndfile/libsndfile/commit/4755f5bd7854611d92ad0f1295587b439f9950ba]
 Signed-off-by: Ross Burton <ross.burton@arm.com>
 ---
  src/ogg.c        |  12 ++--

-- 
2.56.1

