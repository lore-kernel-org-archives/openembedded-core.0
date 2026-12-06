Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5728.1796600048497329196
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:34:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=U0lmxkBS;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=bbxsI9Gl;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id E85CB1D00112
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:34:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 18:34:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600047;
	 x=1796686447; bh=oEjHVED7KNMyKSHvnQxVBXi5S1SsI3dfXi9RUTip+WQ=; b=
	U0lmxkBScUPiqP9pD3ecvfQLso/XzCWkU3doZOl6XBsiwGMDvliUKVl2TqF+hYdg
	+IFrvorpO31uFYiFeZ2oNoeZztdnWmTDDmkCG+oPaWwfxNqqDglEj8sUv0aqot9S
	a6zDe7Ajb3FIiDj5nNOvMwKmAAmJlDKD/nne5UC27rPrnpIyjPyF2AEBYmvt6owO
	/uJoomYIgX2w3En9pVIcK7J3bbolVDx1Qd3yjJ+V/4vWviR3xJ2KauKVlx4XHvli
	zIugNEwCwnjbvVhopo2nH0MdtRuwh/2mD9BnUcyB3xm5sVKqtCUXHxtdpSElyWZ4
	QEcCtc1Zvyn01U73YGorgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600047; x=
	1796686447; bh=oEjHVED7KNMyKSHvnQxVBXi5S1SsI3dfXi9RUTip+WQ=; b=b
	bxsI9GlV0IX2v+gt03M8Pox61gHlulZIzpElSzAvpN/iWFuH6Yn7t+Kq8S+YZI5J
	WmfkIZIjnUwh+CRmt1fDoNmSuU44mqMu67bG7E+FzjleaDHLOTEb+IJIsPTo58bJ
	X3+utDubGXhcqZt80WdpJzs9Sk2T09WzPcBtodIy0/CthJ2xrnJeTgtLkFttbtAg
	+1Rn1Gmrhok9nQOFsEi7SYpz+E1B4UCTVNlTeZxgX6vwv4a5scrBLNO8P1xfEFFK
	Pp0wOrW7z/qNcdClebjbBr332Ug0cQ2hYR8P6BWTe7mWu5x/QxrFFpjWjobX036K
	j02ErrpU8mxqkY9zRqqlg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600047; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:Drudpm3jCbflezYfUATVav+OUznk4qjLzD587ccjVnnd7ek
	ejNA0kKeujAWKaPPnephAxCb8C+wsyEX0nJw2bVOMdNR+XvPYJmG8dTgpMCTo/MC
	7FkOKQUuh5Nu7w6cRI98A4fNwgU5H16VzPIlhk80juGlAmJDOvy+NxaLoBsLHm6u
	kYFb/XIlsQ7CjMWzyBPuJcUL/oGTqUcSaCxxAuOiCvq5q7IUMQOOsimfU8Yhk3Xz
	bDbpQYJ7Re4yXda5rkPrBc+BaX5QJfbV52UEPRZ5AI2NP3+h+WVq3nJZIeL1BYc6
	CUkD00re8nBAgXfKxJvy4+PusVy8QcGxZoImmow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Rns2VQG7AcXYpuV/7WqkyEwsGckMq3ld2C/PEidrP7Q=:T9NwsPpoGWfhwSCfGGWMU8IY38ATmn6JAnP8xSho7SI=;
X-ME-Sender: <xms:7_AVa2EAnfFyVt3HNgk3SS-ywxTTiuUuBgHZEvC4IdO_e7Oof6pKiA>
    <xme:7_AVa9XuLz4lJLYJIEJaWFVygu-lliCybeAm7pzn0pY9E_8VOa6Tc5xYdnsPegib_
    K8NRDSeDo99l4-OIXAmlolEEF1Bt-_L1K0WUJdwOcSy-hxm7wVdRGc>
X-ME-Received: <xmr:7_AVa9wEoaEbhRlfkt_LXvvzGJD72r5ByOKQOQKu2rEaYEZOMybIgZSR0X6sN4jYQ9g3xgCrRckK_3GD_1UX0X_1EFXpm0pYz86qAfsS>
X-ME-Proxy-Cause: dmFkZTFHAJSqoyWwYC6zVicePqj4XQQx9m2rZt8IBXhETrXltAASc+Gl+x8u+yYbA56H0p
    UzaOqc7bG+G13a2gsRykGOtPhjbOtOywF9TO1IG7Xb38fNt3u5dXc2IFIh16bELboLLLs/
    5ZFYxj+TynuYG1zfonRweTJ922go+CBpNqH12DPoLp7EpR3p6DYbO5fhsY85scI+q6CojW
    HYFtpYFZOfTmaGobSGj2TdxrYMKTW08Qswa34+yw5W1C7Oy4PQFEC04DHQGvXtDtOSCpi3
    bQ7K69D8xh0fYwPOESLaCxickVRfkKPgigZXCAXV70SKmKAYeKY0HS0xEAB/fZOX40A+Re
    ITzB8t+vZpECdKUCE2edu4PlIHV7kF6wcqD7L3oTLU9iV+WrXHqagznzRUNQRHDukCgE36
    HWUfPX1QkPVMBLYhYwuFparypW6BVt+c8Axa7kL900TAACjXI+ih9Np5BATQOeY3KqFtYa
    U1OeQpjkTkoCFIxj6CfyRPT5bfirIRXfF5x1iV5r4LxkRaeLtZJ3GamdSHybuDBkM2jsUk
    +r/Z16dsqVL6qEEeLJDJYflfXDyeqzLcjqzAmPiF2ljQe0DGl7cKLN6+6qPr9usbKZ053R
    lzy4FmO7bESB7OiXryWw+emEoQUJrdFDqhQbHeXQEi6Vgy8ovaUFnoO8CydQ
X-ME-Proxy: <xmx:7_AVa7MCl-bvHbqSw3WF7xg9UPOI9x5K12JXKw-ECRQ79mAKkH0T8Q>
    <xmx:7_AVa-51g3s02OYGoVTVnqTXWqMMFNKxpJZXNlFQoKQErkWKb5J70g>
    <xmx:7_AVa8P17Gs7gtyZ5VHibnFzUlEdnDkHBxJ1k2iEdo63Xh87T1HhwQ>
    <xmx:7_AVa8mICl5N_SVFaHfPZheGv4miSjSb7EQid9ez20XjDM00WRAkqA>
    <xmx:7_AVazpN4Zz4UuL1gr-Lf0cHLx4ZSMqwNXpeJLFbx3Md25q5-euVSogr>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:34:07 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:48 +0000
Subject: [PATCH 14/15] libssh2: add CVE tag to CVE-2025-15661-1.patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-patch-fixes-v1-14-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600031; l=1072;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=T9NwsPpoGWfhwSCfGGWMU8IY38ATmn6JAnP8xSho7SI=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAgXnmq+E+J4bHKHs9eiJLeD6Hzy7Izm1LFzlgBq27+XRUAAAAhAJF9WGgxS1d6YI
 KWdx+OdH1YJJq6takZWRHTytXzbmjM
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252157

The patch adds the LIBSSH2_UNCONST() macro that the CVE-2025-15661 fix
in CVE-2025-15661-2.patch needs, but unlike the other two patches for
this CVE it had no "CVE:" tag.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch b/meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch
index 93a9e6eb5960..c25f5bdc1a4a 100644
--- a/meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch
+++ b/meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch
@@ -15,6 +15,7 @@ Only the LIBSSH2_UNCONST() macro definition in libssh2_priv.h is
 included; the remainder of that commit is not applicable to this
 stable branch.
 
+CVE: CVE-2025-15661
 Upstream-Status: Backport [https://github.com/libssh2/libssh2/commit/606c102e52f8447de2b745dd6c5ddf418defc519]
 Signed-off-by: David Nyström <david.nystrom@est.tech>
 ---

-- 
2.56.1

