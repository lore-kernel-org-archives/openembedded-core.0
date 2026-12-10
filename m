Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18999.1796902947157052461
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=iYtIkmbc;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=Wcn3/4tv;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.152, mailfrom: paul@pbarker.dev)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6BC7014001C1
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:26 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Thu, 10 Dec 2026 06:42:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902946;
	 x=1796989346; bh=/cKsqiWTo9H2lh/KTbipsqNlX3gkSZWSfRIbDSCoyc8=; b=
	iYtIkmbcbLbPoDfg1jLSzdjWdjv/Pz3m1dOMDDXAO18gHJ8CMbswLz4Mw+Pmpfzi
	Nql3aRvLAwfm80K4V2L4rL6CG5GIrFiciRK4prWjPvfWl/L/E9CtaYJH7Vk+mX9A
	UejEqzujEl6E7fjCT1yAYkqfg50opkPAEsUSDeLXieJNUttXaj1gziC+PuCtslBu
	SL1lpuQlymMAzpIS+4hbFBoxJecMY2LW3aOLyCpGOTBwBSlqG3cAUwrm5ntrcx4k
	ccanv6A6gd1+LAMG6Z7EBj0jHzWE1EGCoMsBXOLFoHl2HnJsQBLwihuHkI2mFCY/
	cmMLjGLR+dkiHC+mWis14A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902946; x=
	1796989346; bh=/cKsqiWTo9H2lh/KTbipsqNlX3gkSZWSfRIbDSCoyc8=; b=W
	cn3/4tvMKJNgXVewnKmQ85TPhczfS12/bRZvhJk2P1IvaAmHV7tzRtEJE1YLL384
	9aLvktdjog/sFQz12QhIu27DG0UPNz3oK7r6m+5SLz4FBRqWPs8by92hg5ne5gJY
	uZs5gDMkd9DLYJWJDnCwgwHe/RmSTAWCFIvv0eVD2NOj7UmffyFa5YPdzJUG/QPM
	7zjnx5NJ2Bf3Ihjf9gb7kcULUR++1A243Mi3kQZmIFInduYmBVWGsOu/5VA2kTLN
	phcVFL6Z6MYHqT6m/AIuUBe+y7P5iiPKau6RO5zfKXrU7dlN9bIFWBIucEntHrdM
	dSbEsFBuxvjKCm+n630fg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902946; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:c9U9B9dsuoVskxPgghw1Qke33LMXNKXDVujBeBEjat4rXGl
	jp+JNmfsJvxrfpppf1CwAr4vkpSY175HANk6LVT+wUxqv9JEjnZGyplZth0Vs3HO
	1tA/KusEC6R+HznhhI3oAAmudu1NIrOh58g87K1tU8aqjlVYh3j4gBT5FYOtswL6
	DZAoD1guplud/NLUnIfXDoEcDlaK8RVLMfnJ7Vr78YYUo+rhSsMN9nOQwj42J7ar
	gTTADuAUVVtW51zZHbf1WabOt3+2SsX/nDAj4GOP3v+u2JHwPQqHF1Az3YT4c51X
	v/RYZM3et3Y4m0clM165CAWqUjG5qceFSgXKj9w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:K3qG9HkF3CCga7hzoN8CY5UTFz/B6eRP/OAVbzrLAmc=:lo8y+0qgMHWq6JdcrN4ZpbL+lCjAr7kjJaEBbEh9IVU=;
X-ME-Sender: <xms:IpAaaxbbZ_RDMhbTVDXp3wAcHL45hWkmQ89XGFY85aaKHDOoHN83kA>
    <xme:IpAaa-ar6UN-zQQpmlE0r_GYmzl-l62kWue87YpRHBa9nrF496Fs9BzlNChrfzM_L
    PwN_-5hFQvotbO0GkILyi58WHdZqqmgQxzhH3dN7Ygz9BSWEkz7cQ>
X-ME-Received: <xmr:IpAaaxnLP_sRnHgmpB8igofrhB5ndFDq1JU_Fqh0EwcpwJI1P8MWCyc8pCxFuhJHVI1039zw2ajPOzt5U4dgBqKDqfIMAcWgFnsmcFuI>
X-ME-Proxy-Cause: dmFkZTEb/nHuaS6d9F4moLCcAUj+bSc6ysQbkfLc29KpZ/9lwYtlgARjKs3zL3wwAdkLqA
    l6RBo7CFKBqM0Uovsx2HE4+CbmZ1e4GoEfSOwowSCUr9hfvo8NcbiGZtLlmxbIUKxm2saC
    +2lBNJxHbO+bi3LDS9Xcov1qIS0Ta4aikisg03Y3NTTEYPHrcbnCs9nOALjxrGMfbHFobJ
    /rUBK5wdaXRHJ31EqL+hWMfTZ6UjGj45+xfrsCl+zMCxZxq2pX0EgMOy3+gNEg0Lu8+XIX
    b8e43Ub89dYGxpTXMBR5iqSfkLYVnhqgSIIBkAArmPQZFhgSXKm6u7A03AS9OZ42yYQ0Z7
    dib3AZ0KkX32FcaqnDzniTwyMVAdmmbYQBXCWr3z1D0K8k3ejy4LcYcfrjzOtaO/dzoMgQ
    9pNsLQlK3jMr+6Eel8iqARLDLlS/8btD79dkIZyeqK5vqwezltnOksLc9/+S7W2hVkoWt1
    xZ9xEo5Sr4cQe84L4PvCXOFBnlNfHyJ6NeH6zx8owDO//cNXZlw6hpHK6G7MYYbkqedgr3
    2ptPVcdVwkNo4xfioUZtgmm/WpfEjjBAgTnKzhsswTjn8XdWUhPcpUoRiPgXSLEAqYzqKU
    uUHx87u/5shFm/op0O3QgXT7NAp5g4SB3Ei588wuabUuSMIYj/ZxyX0zwyZA
X-ME-Proxy: <xmx:IpAaa6w4iFuL5EfhXvPY6EBZ3u5jfIuy0P__GEIsTpMfSvKzLJDf1A>
    <xmx:IpAaa_MmQaxwlTQ9NkuhlHDiNjtXp0LWS5OlAanp4nMgIxcMZc_sqw>
    <xmx:IpAaa-TSVyAAbasvr8-4v_R8gH6S-vCAQwgsBEQPBy1lPbgPgsvhVg>
    <xmx:IpAaa9ZVoqqlk-tKTBPkeckEn6gD78XB1nVt3k2AFBVcbi1oIMVUfA>
    <xmx:IpAaa7_k7NFsQCTO84x-RqvYssuFWUoyy7lkAM_VsaDIh5v5GoPOw_La>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:25 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:06 +0000
Subject: [PATCH 02/10] checklayer: common: Do not dump whole readme file if
 info is missing
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-2-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=1743;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=lo8y+0qgMHWq6JdcrN4ZpbL+lCjAr7kjJaEBbEh9IVU=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAgT9xwayenVAdpr/AP3GLk5Z7VJka0/Ohrfk/xJGpizR8AAAAhAMzSqJ+K7e0sK6
 lTbY7JKWPUeOVE40isjRBKcYbtcXCY
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252507

unittest's assert functions print their arguments if the assertion
fails, in test_readme() this results in the whole of the readme text
being dumped to the log in escaped form (i.e. newlines become '\n',
etc).

Instead we can just print a simple failure message. We can also give the
name of the readme file that we checked to avoid ambiguity.

Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 scripts/lib/checklayer/cases/common.py | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/scripts/lib/checklayer/cases/common.py b/scripts/lib/checklayer/cases/common.py
index ecd6462df4d1..372abff6f6e6 100644
--- a/scripts/lib/checklayer/cases/common.py
+++ b/scripts/lib/checklayer/cases/common.py
@@ -50,11 +50,14 @@ class CommonCheckLayer(OECheckLayerTestCase):
             print("Layer README references another README; skipping further README checks.")
             return
 
-        self.assertIn('maintainer', data.lower(), msg="No maintainer info found in README.")
-        self.assertIn('patch', data.lower(), msg="No patching information found in README.")
+        if 'maintainer' not in data.lower():
+            self.fail("No maintainer info found in %s." % readme_file)
+        if 'patch' not in data.lower():
+            self.fail("No patching info found in %s." % readme_file)
         # Check that there is an email address in the README
         email_regex = re.compile(r"[^@]+@[^@]+")
-        self.assertTrue(email_regex.search(data), msg="No email address found in README.")
+        if not email_regex.search(data):
+            self.fail("No email address found in %s." % readme_file)
 
     def find_file_by_name(self, globs):
         """

-- 
2.56.1

