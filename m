Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5564.1796600040991833371
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:34:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=Z8+WmO9Z;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=Zmu/L861;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 6D6401D00112
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:34:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sun, 06 Dec 2026 18:34:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600040;
	 x=1796686440; bh=2a+DD0tsQep4QgtLc0BRW+ye5vZHzTnPULXmsd58i6g=; b=
	Z8+WmO9ZOeL6iVHMGDGmKwSwGrXkLJOXRjDjFQm059upTiMrHT11ZzgcRjUtNtSd
	eXjchglFyurUAZaxhe4+C5kDPm3XNwT0b0MDEUcWRrI6clamOXOqf+TDzChJq2+Y
	72UIEh+e969A8u6WokWsmpZiVgib8IOXvJsKYOnrxBby4hthSbFeXqTy5BFhEXd6
	AZic1no+VtNWvUlzstO/kor2sVorYyC+2IgwMKj5p/2s9sF1xIz3e7JBxl27bY+W
	hMsPMPjpI8bkY0PaFSqSPZFpqQwWF//Q3B/mZXwcpSpeHMvd7BPLcN0Zes1j6kHQ
	R568TSZaoCLCtzZZ1+W/0Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600040; x=
	1796686440; bh=2a+DD0tsQep4QgtLc0BRW+ye5vZHzTnPULXmsd58i6g=; b=Z
	mu/L861VHJrvofGvTKrxYSU/u44bplreP3DaNyv8VU6AnAnAX/0ZN24ucWNLrDZ+
	ZPlR9faVPczQUMI0aBGJi10iS/PgnvL0tj0dAlqlkZS06avfcCNLjBHqui2FhUCX
	MzSSnQlmsklwmdrD6dEPXIncs85dF3Jiaa6PblJYUQpfpijAR2RfSjibdMTUDY/w
	S72B0ekctRZd7oJmuXqR1feYxr5jq3SfgafXC7oXlnoHw0EZnCy/igSTWJnSZCaY
	bqe+zk5qxUPg4tlh86Rt97ihaJke13EmtXVVv68uewrdpIKojyOrnHOvKTHxYGd5
	QEpVMTUvZSLVB+vpQOUaA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600040; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:iFun1fuPa/jnV0cqnGr6EUK5KBGLs365JnYA+u92LiZmMVT
	ViTzDYZwM3PZguK52DIX34VZTBNfWLtIyaCfh2TlZAQvF0mbrLiPnclO59CCKpaj
	nv9LeFL69FPPS73lEnWD9YqNgT7PZEI6XLeWLzwCfytsBjFPJB7SalknSLLORA0o
	enCHGMv4JjxomZw97cJoJ4O7dTcM71AxGjLn7T7+Vc3/XHIEurDUb+Mh5gS1UQB5
	fJlPlwWEqJnIlmKCt8wN3lg9i9+BnSR1kgkzriyWa48UTWk9+Sk7tw1tHRA3qFtS
	XhU3b4OPkrPs1ox7ol40Ahk8nNWy6l9VBdC+EBA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZYauUSSo7bsioP6qT5T1RcV/OovLq9BZvZTPvzKZJQ8=:SOMd8EKkNQ/2gRtS/Gc/brzyM+Ce4uVgP5tNoOqQSRo=;
X-ME-Sender: <xms:6PAVawS1Z2HutgXf6o87xMxHCmYPM6vM71Ic05-u_0iiXXOV82ObBg>
    <xme:6PAVazxKDdYjhlX98N4ZrGwHM3Fb7njiCvH9rYSfMIVykgnPZYDjEzUKIedvhOsBx
    040x8FFJg35b_Yxkn0PwCNkHDm576QkoBEvU34JqLnsgeW5wQYH3ck>
X-ME-Received: <xmr:6PAVa7d5878IJ7ilGU42kWQhVlsxa2VDsa-QVY3Lz8dowtVwd_3JUjTaUXZaOiF3DV1QaJrwBxhYHU0deB0GLExInz0Oq4vsHG_8AnRf>
X-ME-Proxy-Cause: dmFkZTGlVZbyxmtg+X4jenkFQkDnPaOiMY9GaNYQNe7Mmmz+X+f9gxflawqmtZYGBwQWz5
    VHrAD0gxOWONLuQSNiIGoXjazGnxfIGtMYCktS4y8HvpXtk9G5zuHbF+rp1tuZgKBm5imw
    BYrAK7lWsDPlPVrmgJQgU7VqxzPFOqM2JC0ifgiTsmUotqMaMj/zI7q8Q9LA7SxaCGU8Ez
    XpB3l5kUvqWqqnE19WXVPch63xXSnRDkMe+/gFwXqmZeSu9GHuEGdU6q/alXbtq/hl1cKi
    ANXV4AgBkTIZeiQn6arnH2zZaY2r9iPgBi/+C4+2rtDLBVJALdRz40VI/x7oMpQc3ZPFsd
    Ww1QBDq/MGNaAxsAK44kENqwoBNUqWX58933B78itUvxd50NmDHvSLyghsdvWa1VLj4KCL
    ZrzU+EdyMN1qQARuUaOsDGoBChet00yUy4Czkcy/ML8ZC67o4DzyQVK/W37S2G/odGVTj9
    2AyfV/tiuqsF20T/v606yH7RuAEQzlZ+8x1am6382lmZ3TgnZTzD1TWLebqdFQ65wAP+5a
    83oBWyMiAR1zy1u7qyQtHtL9pslf1kk5M3SBbJmB8ToSWnPqE3Xx9rQiuujNmOB2W8h01x
    rC2994xAi8njIfYHCfBMP5hTAnIqS3/3efPKKgAcDTzwvsj6zxs8hQ0Po3kg
X-ME-Proxy: <xmx:6PAVa_KFk4jnJZQaMRh6ED34060UUrKsVXmtVcHcMqCl0smtCjtgAg>
    <xmx:6PAVa8HxBfJLPrsHz7pmhNhztHmoPDNMpeksmYKeqyO1cxAx09MQjw>
    <xmx:6PAVa5pAPz1V8B9Er9jC1eXnZN7Ak31oCW9ez2qd2VNBgB0Io_3kOw>
    <xmx:6PAVa1SQhd0OnX8ddjRaOO_mpYAfAIIi2YbZXLbvS5uefUS2HwJScg>
    <xmx:6PAVa40upaahpPjC4plx9AJa4ShBNamWr96AR4K0bEV-_okCGdPh8GPP>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:33:59 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:41 +0000
Subject: [PATCH 07/15] tar: add coreutils and xz to ptest RDEPENDS
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-7-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600030; l=924;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=SOMd8EKkNQ/2gRtS/Gc/brzyM+Ce4uVgP5tNoOqQSRo=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAgKlRxNyMvD5YMuihNuk+t1LuVT5YOfLWEciiJuA50s6AAAAAhANPG2M/qf6v48g
 H/iK3y7HkFjE9NFgMvLNqVbYDDOw+c
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252150

The tests added by the CVE-2026-5704 patches decode their test archives
with base64 and xz. The tests are skipped if either is missing.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-extended/tar/tar_1.35.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/tar/tar_1.35.bb b/meta/recipes-extended/tar/tar_1.35.bb
index 940cd8d41e05..50b974bf955e 100644
--- a/meta/recipes-extended/tar/tar_1.35.bb
+++ b/meta/recipes-extended/tar/tar_1.35.bb
@@ -105,4 +105,4 @@ CVE_STATUS[CVE-2025-45582] = "disputed"
 
 # A test uses cmp to compare two 8GB files. Busybox's cmp does the job usually, but it is much slower than
 # diffutils' cmp, and the test times out when there is a high load on the host machine.
-RDEPENDS:${PN}-ptest += "diffutils"
+RDEPENDS:${PN}-ptest += "coreutils diffutils xz"

-- 
2.56.1

