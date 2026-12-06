Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5562.1796600038942172925
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:33:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=W2z1e6bR;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=GqV/IxN/;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.157, mailfrom: paul@pbarker.dev)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6CD257A0140
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:33:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 18:33:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600038;
	 x=1796686438; bh=1GP7K0uglE1aVK5l/3X1tRHO2T75E0WsNyEWb2FFfb0=; b=
	W2z1e6bRaHl44+9FYVQzR701UEqVC+UisgDTX6j3JTNUHQ+2H8i1s7Wc66EiiDyU
	NM7qa2d7xOlfGFRmA0YOHnDIfBIc2c/8fB/5U7Ic5nwRUTD1t0XcSnIam6mV9Ama
	Ak1m6r8F4SMKG5TzQ7WbswY4Y3x0lS5viorolvlW18ocBbchQbr5M+9Vw9Lg7RXT
	sLMKiyyKE1FiW3TRPxtxI0DsZWZ+bfongn77+RDKP5VU4qyOgbuKwWsWIgsZ5z2r
	MibjvENy9EXjSZW5TBwvr/BMgyCMFJvQdaJUD/cKo+GBESIGIW6HvQzvDfEEFrHs
	ANVRxdK/kP3KBqZFx9UFXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600038; x=
	1796686438; bh=1GP7K0uglE1aVK5l/3X1tRHO2T75E0WsNyEWb2FFfb0=; b=G
	qV/IxN/1EIlkotBbyTiRIml18mH/yw86jLSXtywBbWzgYp5KaNQ9bnesMzy8twTT
	/3nxXs87HAPNSlkOarwrVDLrzKwaLMz0rpoyShOa0TtFSHLfebxuT2lvMMPY+3+8
	O6DbRhc2zBrUBHmKdkPC0dSKXzkdpV1aG7SmEnHiuL8XziYquOnCHeUKk7qEG5Gg
	jK+IhU4xsHVxbZeqNF9+Ii8o3qSf4p2PbjgWhxYZ8e5NwwBfLgBoc0liXatejdKv
	yW0ZncB4XtP+nUpTScFlxJHAt+JGNqtW3ni6jfzvEX6gcA+Wtnxt1FeXtXb7oGxs
	SWhAwMh7Ekau9wQty1oIQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600038; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:FDun8qB9KZTA+ZJNdWl8mpfzK0XtGV0V6ndHP7J99eLeEqE
	+W6or1imHT9Mm0hu7Wg+CbdU0Tl4c7P7rrm2F+6SxOPpTW+ihuBmnARLGe+fPfa+
	cJQ0bTSSgYVlvDpQ2nKXJxdhrFjRF46HLtB2PY4Sg1sSc4lHJDxec/RIW9DuGIgh
	Yku2nPfP6PBaZNh7woBn6sXCfHSOdLw3phG3VVGKT5Bg7nfGeNZ6ngsOB0H8V03J
	MRxgp5o7QUuDkcuaGghG3tPdEqhCSQjpEo/aD39ocZyhECK9BONLcq2e/Rs5nDpr
	Z9k+T6So3hr7n+7AoLvsXMPuqhlYW1PvEWzxMpg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bamS2rsQdIrB2DCZP2C0ThOpacPH+abSmbP8jHWza58=:GUHya9TWaR1igb9XNWVNoUNHDfJXM5i/FsEzCGGVeQs=;
X-ME-Sender: <xms:5vAVayUYTnffGJ7ntRTShmTu0ClkcPLCo6mV5U7PAo_sPmjSMMMxGA>
    <xme:5vAVa0kloSaeYzlHxfYpYMdc096wa9rVbrmihwxQXTd9jafLgLWgmHcUUNNxR2ym9
    AQMhRpb2GwWf0FuTF89nAbvcMc9MbIUQbboAoJMuKfWg8ijzZQPrh6z>
X-ME-Received: <xmr:5vAVa0BssRsHf6vU7nJ2g1WOp9HmRM1w_P3_T7bM0_H86ErubuLrYOYal5zKY-_9yO6QHq_YCc2rVrP0fZmXGNKKxl4ImdoySTjyrxk9>
X-ME-Proxy-Cause: dmFkZTEh0FQvt7K5FmIZd1h5WWT+8Cphl2kthEKUVlfSvAvvJ7nfBX7Ktg6X+zQOG1LsVL
    iCw4GbXcqvWBVooYw7SpWZ0om09BPr08Y0PS9zFD5KNqV8ZWaptCCMoUmAC9s2ZdRVHKwR
    0pCVUeocktQxyzXJblEZjPe7TEGC7H5LS0geJBJfSdUz/dECLuoKMpEJ8nVl/7cew2BqWT
    xBV5C4RlU3SO9L1zoMqcIKxCVncupVFSwgYp01c2H81kNGy1E4546vGSZlDF8ZSCWvK/c7
    CzNwXI3DGZs7afQnXvRISsunJG2SDeyMoWPf209hzeuCQLTMG5k1BmhfOyKS4lmW7rzLHU
    SCOPrxrqMa9Z+vWcNswGjQ9twgTgjNa8Q6MWxsqYuWNIU8ihEuZA/FZHGnFZEMYMaDXrZK
    96hp0ib2hE9jtMkNiGRJd6Y/J/zlgU60kqvovcSnPhbDXPWOFnh2jStJ1pMUx/q2Rqs1sl
    ICnmoda2FPYgSeVUJuIxY/QA3aKmxrwlX7pYISf4zIrW4KtyXXt9ZiME4yBLPEMvtSbpoA
    GytvoOedPoKhiP3fcFIKmySuTkQkCECfWmlrRMapF0/docFPijsc0mddBWK1Cxla/STIlk
    CNgERSrQOzb9D00ufM66owOOzCvlYOHOM/1s/Hd4qRa+dVdkUBY9e3grX48Q
X-ME-Proxy: <xmx:5vAVa0fgpqQAHAwm99w7RLsOQJtddnLbUf8j0pwizjiN8yinyUguag>
    <xmx:5vAVa_LFx0WhyvknbLL7f4NHTVydtFGoAa8i9zwgaeZibrOcEC1Iug>
    <xmx:5vAVa3efliZk9uZK_SEt5uC00MuzySVHVhh6_T5lYGfvHGZJo_X-4g>
    <xmx:5vAVa22Cr9DKWI3M28OABpoOcq-Yo57CVOHrl3W0v9Ofx2wFwdd6jA>
    <xmx:5vAVaz7vQRtK5puh2WyxF9YDQHprHriHjcQN82ytm_tI8d2vo61Xqgmx>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:33:57 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:39 +0000
Subject: [PATCH 05/15] cpio: add file to ptest RDEPENDS
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-5-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600030; l=993;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=GUHya9TWaR1igb9XNWVNoUNHDfJXM5i/FsEzCGGVeQs=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAgYRFj95enVg9arj1oPocjhsqNrIrzlTYK4xr1pSnXfZ8AAAAhAIu/jw8P5a8ONO
 UZD+G796G1ekAnmKQzQQaCkqAgI+Rq
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252148

The symlink-tar-abs test added by CVE-2026-66484-regression.patch uses
file(1) to read back the extracted symlink targets. The test is skipped
if file is missing.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-extended/cpio/cpio_2.15.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/cpio/cpio_2.15.bb b/meta/recipes-extended/cpio/cpio_2.15.bb
index 27b37e620def..4dac7b46df2d 100644
--- a/meta/recipes-extended/cpio/cpio_2.15.bb
+++ b/meta/recipes-extended/cpio/cpio_2.15.bb
@@ -73,7 +73,7 @@ do_install_ptest_base:append() {
 DEPENDS:append:class-target = " ${@bb.utils.contains('PTEST_ENABLED', '1', 'ptest-runner', '', d)}"
 PACKAGE_WRITE_DEPS:append:class-target = " ${@bb.utils.contains('PTEST_ENABLED', '1', 'ptest-runner', '', d)}"
 
-RDEPENDS:${PN}-ptest += "coreutils"
+RDEPENDS:${PN}-ptest += "coreutils file"
 
 PACKAGES =+ "${PN}-rmt"
 

-- 
2.56.1

