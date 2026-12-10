Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18998.1796902946451337149
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=c4ZxzxEV;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=3JcXdd/K;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.151, mailfrom: paul@pbarker.dev)
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id BFBE3EC0465
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:25 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 06:42:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902945;
	 x=1796989345; bh=3URv4RqCypjUVbxXJQguGgeQkpM59zIC7AtLhgpv6Dw=; b=
	c4ZxzxEVijRLoYn4KKI5ub0stuYhsapf2SLHWe+bpX/BrZrjxQLzvLk7bD8q62xW
	udFgVUY/Kb0WS7shsysBqPNmG/B/30Ane+3mImbSAJ1MAthl0VWKd/B2jGDqeAfK
	7RbOejKp03M+DsbpbTHI+zh5quUg8Sq9w1uGvChJaksnsRNqm//zn99EQPMbpnRP
	DvHEkalx2bGZRHkmDXWIZwHk2oBIOiQIwnPcd8yTxpVp1WQjf8AnP6GTRP+fAozF
	HyF+JK0vE1HCI9591Mi9BmjhEE7/p3H0bXCuytQXNpb9FV2tEgrHTGM823SS7Wm6
	8gSeIN9Pf/Ty6EkBAuz2Tg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902945; x=
	1796989345; bh=3URv4RqCypjUVbxXJQguGgeQkpM59zIC7AtLhgpv6Dw=; b=3
	JcXdd/KGiwroRjVm6vCQOCyMXj1hiKt2yIEh09PssjbBzv3qQS7EscU6IpcP+mKL
	HqPGecYliHkBlqdCYE4QqPUCGaowVfLHryFcnC+3gmjQi/E1Jx+xS6/vF+D3taIs
	z/BVBXo+TLoXL4QAqeuMJMLBVuuFIfgQAs57t0hKJxyr5zqIO8p39Lsg/kQsNY8/
	lD8DnSh9mNKPyLXR9VuiJKDkh0zaUSTVPG58JrwZUFojADEaAfYh2kGFQcbngQUv
	2kwPOm1Z1GrZ5cNUQ+K1eh5kLNjhLcbXHkdywjYqqDAjeCSmxThWPeXXCDG9hh41
	r3bJ/iSCw5xhDwfvgJfJQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902945; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:P1JVF2G4TlUafXdCKtZGYNYIkNCAAb62q7Fk/Md7JpKXYJd
	ygpxgguNVQpJ6j+Zd1ueJ5ZmgIsuqGNYCcQJppIA811wxeqWobz7Qaw0iAygcgDa
	unpT+bPGIpLoNHaeWb5LWV4T0eJuAuQ8pvHKSzjIUBeTh+jMgfP0/O12AzEKbQ35
	oBRPqq3VgwTV/xFpIcoWWN8lPA8tuB+xSsyyIB77rdhs+x1Upf4Oj1FIR+vNFxSx
	OkwgORK8XJP3LUIXGwmQtPrEvM57g/+7n/b9+MUb+GYLbwKV5Fb7z9wtCWGUXJU+
	8XlgYzJOA8k+772WHfx8ZAfGvVL/ozZ4KbZfEiQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PHJVNBrZUeBiNLil8JShE80QSv6HJyMx33IU0DcCXjY=:ycX2KM2Ijq67z00rSPRoNHsBItBNhp5MA5/jonIViaM=;
X-ME-Sender: <xms:IZAaax603ZpEqRKno0SSNzL8R9ttSxGq1vvonoPSrwp0eEf5sE1LWQ>
    <xme:IZAaa05EdAj-Y_JZIkftE8mtl_oypIjU49PD-zv_RnkC9LVlbTrZyXUqyAvf2oXPo
    fGEOJy8EvU6wCS__1KdQMBUkIAASt2SccVrwx0t4nTtA0aePUxd2MmJ>
X-ME-Received: <xmr:IZAaa2EfEN-kFVbxLZjEWZyi5hSAfI6n73R-ZbOdlnREVLF4yy8ZCVCFWxOcGZG_oCTMqiwDHeQrJNc_j9CFbDxFk6SMmG6d8hItjScK>
X-ME-Proxy-Cause: dmFkZTFv72JsG9H56pmGn4en/Z/9AGuT4jxN344nyDVSksY1bSnsJMvroTUM/WGJ2Un2QP
    xxPi5ZxJ3+qvQv/MtbT/hC8ygVmuls21XHdU1gAl0BLhSe+Nkw1FIvI0jrXyPdXu1uOneW
    2AcKSOhiuCLsHZgVznK9rFq4WtQ4AO01ROzjE57/rkBRtIdi8Fm+KXRM9mtpvVXoODaFMB
    YP+ekQ3f4h+TM9hbJ71ExtQ95Ag3SuZEqNyLDh8q8lie9+RSwiG70g6VtzduUZdyRHUZUt
    6+zYl1hXXmpxHJhdG9q6obKU3RaIsu5JLckmamsy+nic1DOQjcvHdP/ZdpAMH7/MwKV9o4
    0RuXYP/TSImUVQgYEA6tB12PwjfGpfNEKxA4G+246LsoVptZT0fdv3bgGGiD2rTdiC3wf/
    TVhj3iYdkJtHLg9T4yhxok9tFzHKIpJJIfG4sXuj7B/DDJBDHHs0+ca1M+dx7poZ9KK0K8
    K8oUOyNgIFyLpOjk4EMOkAmXMVq8fmw2XAHcekiEY/KLUuyTCmiFV7zk8y4LpjeLtZXEwY
    bjx6V1eYStBcN22AcflXAarORXFLMblXe8Bxs+xjjEywI1Ih1pOrdPyqsOm6BcvTT9BaCk
    AIonsBysO+dAJ9aPj0X9gENQ5+4t6zAQ1pEl/xhlZVOpmjlUWYCEYYFg896g
X-ME-Proxy: <xmx:IZAaa1TLVKlV8KS1EficX9J5OdFuoVfxf5rhIYvV5ML8Ml1YJ6ak0A>
    <xmx:IZAaa3uI_npdD1B6jv7MhgC5g8O0yOK_MOhvGg8wi2-M-SbmHjnqbQ>
    <xmx:IZAaa8yJ-iXuGfc4NU384pSfTuxqOcG5Pr0wuXKvL3Q4lLOFchc4Jg>
    <xmx:IZAaa56mHg-47k5BSkwihWxzuAUOAYpxZmOQj5L82lASlH1wMKNCBw>
    <xmx:IZAaa0eq4WXoNDgOLd6lQ_MjjKNmfTGCsFJfLGVwDxpx2b4MEGN9QBuF>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:25 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:05 +0000
Subject: [PATCH 01/10] checklayer: common: Fix readme file selection
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-1-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=1004;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=ycX2KM2Ijq67z00rSPRoNHsBItBNhp5MA5/jonIViaM=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGUAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEoAAAAhAKOWXEasMJZiuYiqRTbC9z4LBFIlQ6Pe8URhPDxoNEhnAAAAIQCrNuPMoUTFyr
 c8RhDta2t1qbUqXifzo5OW1Ux55KMhQA==
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252506

The comment says that the readme file with the shortest name is
considered the "main" one, but that was not what the code was selecting.

Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 scripts/lib/checklayer/cases/common.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/lib/checklayer/cases/common.py b/scripts/lib/checklayer/cases/common.py
index 67610fa36bab..ecd6462df4d1 100644
--- a/scripts/lib/checklayer/cases/common.py
+++ b/scripts/lib/checklayer/cases/common.py
@@ -38,7 +38,7 @@ class CommonCheckLayer(OECheckLayerTestCase):
         # There might be more than one file matching the file pattern above
         # (for example, README.rst and README-COPYING.rst). The one with the shortest
         # name is considered the "main" one.
-        readme_file = sorted(readme_files)[0]
+        readme_file = min(readme_files, key=len)
         data = ''
         with open(readme_file, 'r') as f:
             data = f.read()

-- 
2.56.1

