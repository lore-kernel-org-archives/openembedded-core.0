Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5560.1796600034652021092
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:33:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=cc7A4Dxl;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=aqwMmuah;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.157, mailfrom: paul@pbarker.dev)
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1CA017A0140
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:33:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Sun, 06 Dec 2026 18:33:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600033;
	 x=1796686433; bh=SrVxBIMYg9OOPezroHGiMULGMxjXigxWGsfsHXR912Q=; b=
	cc7A4DxlbgZKoBQ6GlooulnfcqYsQM9Nc7r5VPZe/l1oG0qWPCReqNtA1Y5rAZJA
	3ZYjFzI7NOQzINiGhlIeaaXFxS9iJLitT23CmY3/OYOV998L2IA2i4BO79NzDd4a
	P54VWrqLBTHG/oiQ0w9bskNEmY+x3/ZsI7n3mr+Vv/eYaj/LDK3C0ikEmneKfxx9
	BpMA16XwL/Tro5r9SO6ZDdosM9Mk9SFm2EHzKukUAxyqPTwjP3sdR5xYro5UZSfO
	/PUUc+Tk35YZj15OTMqungvsAdOCRb9cKe6Q+WUffQAMwRvDfXf1YLxfX99NOdkX
	Esc7+Z38paJyb2RZAOdvTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600033; x=
	1796686433; bh=SrVxBIMYg9OOPezroHGiMULGMxjXigxWGsfsHXR912Q=; b=a
	qwMmuah0r4IC319FlZVknCe020fK1k3KFkpyjGzbOwydKAmKWSGWX025GmbExxOM
	hIf/YEMVpmuToQySnSiV+QuHmvhDxK9PhVBK6jipe7wIk4WtAEEFyqvV5Vxo9SZu
	Kdhz6sK2pMTX3QblBNTcg8Snmc60g/DWEsTwM3onKfjxBjcsZm9hXaq+onQFVUYh
	1iMjUqpGv5UN2q4qEoMnYiBx5y6Iagvn2jeEakVxOX9g6KGAX93HmhL3bHxDDaOL
	3agffQA4scwuEhaF2TMKKaOkhhzjDXb8a9lnYrjoGB3qJZX602pYivF5Q7Bzjja3
	GAS+k4yYC2M0/DcfguHoQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600033; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:Gv2Bwj3Q7jc2BUIxuYfOL5Uxzb0Y2HEf8IIEyqxLrQeShzR
	oa5rnDdRfL2Glv4hTlSunek7TiPSW2nUclqSoWr/1lAFdN1MyhgSxtGH+L/lwaJh
	5eugVEeaV5iY97aMxUQLOGRyZpxPSPUTHCkIWCfeb01XF3k8nwVZLyH2fbyRkfbT
	0P6y5CuWAmcKxL3M24PYhcYvHXu/9i5b27zA3gbbwF9ZsetgnaYT7D/pDO6pGPWX
	TrbHXoICR9E+Bx4go4xPfv4OPByfGeMgwxRiYV1MK3hNcxg3E6MOLYR4WoYjSIX1
	vfc/Jzym05CMF8ULVpMekOhxy753Bgnqwz9JA+A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MeLT0e868kFNtXsPwucAUqpEzM/Qd4HKd4fHrpucK00=:uBFKlNx0rU7hVbHpW/5u2FwLN/DWLlWAexCU3/PveCE=;
X-ME-Sender: <xms:4fAVa4L7CmtyqxvcJ2kfkW5x-N1QXMmoLBZc9csiDxPrTcglZN4RPQ>
    <xme:4fAVa-KBD-KRuR91ZfSjFkKeQ2cQnBQPrNdgMIjG98yQ3mhbkbcLaaY8dVsuPB4KG
    4cvUahpGzZWR-vQig11fIS9v4-l3mF1Nz03vCoX4xBdYuQoO9S_Eghi>
X-ME-Received: <xmr:4fAVa2VP7Bukh3Hm8e_ZoCZ7hwzCJaKRqWB0gS4TcrC9iskbsk_8Cqp_okyR_onb5knd1uSCZ0NQsfNyusKuYag1vz3Vd47eNecoczwJ>
X-ME-Proxy-Cause: dmFkZTGHUvvQPKL6cVNr3VXQlzkE1TaKE2jKCLJRvUkyiMvHlD+ujLHkJxZjS2K0ZaTZzA
    flrtnj/zmOxueZhgs7R4r5MxT1iOfX0EESXlIbEh6SP75X8/EG2kFdEmPgwXxUfMoheQ5P
    o/r0VvbbKYK15nbnCKTyeQ+3+WrGjk/8dtuU7O40kgCMnkB+B/0wHJfKxKsQc+gpH7qJMd
    J8cL1m3TabAS7fJ8j4Mu27CbfXZGdD6gkMPvK0Z29Js6t1C80T93elvb+MoLT8UbDrWv2R
    Q7F7uDjbn0uxgDPCizR1k5bcQi9cc6n6jqzrHfs0sVDwDhGtQRYR3G1P1DFHAf1Hpi0uVb
    s8+gnGd04I3pXgY8MGWOtKzQ3gSTVYDbEOyoomLlhqEWz6TCutq30HRnOLWQ/BBEO0B9SU
    jJtnmVgQlKgF2b7p+xKGE7Nb2wxvW0L3iKzqKKhS6RBfKxsR8fWARcHe4c2THGF2QoTCtF
    uKOb36f/B3+JuVmEf9PbmQkkPCpIMBhLkoj5fkhmYAA0NIM8ZJ7PCcmFfaG8EJr+VknDkB
    oNFdBLtKt7Zjsr7YeqsPqJpg/KENVMqSSfq5CzFxrXnFS69czQe/lp0L/V3HiePqVmHmBG
    ousEzYgMmbjosX5UgStyyTHO1T0oIncOZwWEoNE68r+MlKc9BN3PSjMoQHow
X-ME-Proxy: <xmx:4fAVawjV6CHUDre2Goi2kw00hG6AJKNILfXEM84E5DrEdFr81Db62g>
    <xmx:4fAVax9irtz3JhAqn1ZN7XfYj4ZFljDAyrj8SsuQe7l1l4e7z-cFSg>
    <xmx:4fAVa6CMk5aYcP86vPDnqVZQGz5M951BJxbc9QnomrEHWyhls5givw>
    <xmx:4fAVa-JSP-yn7ABtkrAMAV52frk6YnI0tlPu7OTUtqFZHiuSAqYC-A>
    <xmx:4fAVa-slU0E5nOw2OLyXpu3HLEi81fhz6J2ib3DXUZ_tpV3ve4UaeaOA>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:33:53 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:35 +0000
Subject: [PATCH 01/15] busybox: fix Upstream-Status in CVE-2024-58251.patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-1-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600029; l=1065;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=uBFKlNx0rU7hVbHpW/5u2FwLN/DWLlWAexCU3/PveCE=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGUAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEoAAAAhAO/4EiHP/rKvAUn48WdGEKp9BJRKGgES65sj8IntxQfaAAAAIQCgvnPf3qmZDo
 YrG9lyLn9pXNK3/CVQ12T+Vw0drzWD3g==
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:33:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252144

The patch was posted to the busybox mailing list by its author as part
1/2 of a reply to the CVE-2024-58251 thread. The posted attachment
matches this patch's code exactly.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-core/busybox/busybox/CVE-2024-58251.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2024-58251.patch b/meta/recipes-core/busybox/busybox/CVE-2024-58251.patch
index 713d345ca83d..5d26ef4866df 100644
--- a/meta/recipes-core/busybox/busybox/CVE-2024-58251.patch
+++ b/meta/recipes-core/busybox/busybox/CVE-2024-58251.patch
@@ -6,7 +6,7 @@ Bug-Debian: https://bugs.debian.org/1104009
 Signed-off-by: Valery Ushakov <valery.ushakov@bell-sw.com>
 
 CVE: CVE-2024-58251
-Upstream-Status: Pending
+Upstream-Status: Submitted [https://lists.busybox.net/pipermail/busybox/2025-August/091703.html]
 Signed-off-by: Peter Marko <peter.marko@siemens.com>
 ---
  networking/netstat.c | 7 ++++++-

-- 
2.56.1

