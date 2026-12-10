Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18868.1796902948284871351
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=gt8WP5cq;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=UZyoFtE1;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.152, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 943C114001B6
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 06:42:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902947;
	 x=1796989347; bh=pYl8nQy9Yn9tGIwVn8LD0SN/vOb9OvaNwPGfL0B9Fkc=; b=
	gt8WP5cqVQ3ldB1wKS7BqQNhYiSjREVljDjSs8/cu5vfjiAilT2E8jYdumtQldV2
	rxYpVUxaAD/sCt6zPKyJ5rQ5ISGTGpgZ4+8QgwvuoH9BEOWE4qSi8cjLKPsZCRUR
	jp5yd7J9KGUy2VM9WGOtRTdeWDIwzpQcAgtydGUW7Td0L1o8ZQauohAbB6+mqwEN
	vkoubB+/bUyrZ5kcZ9D/qmpmlC4S9E8dmVwoRsB8QmQyPhrexVb7x+tKLpwKSgkc
	HjNHBhS5H5G/ZiqSH67w4VF5yUsmoQtU/eNcNHy4n5/YA3UmTIlLzw0KNGrrkQCr
	oGb/jMrXgVcGg0Q284U2vg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902947; x=
	1796989347; bh=pYl8nQy9Yn9tGIwVn8LD0SN/vOb9OvaNwPGfL0B9Fkc=; b=U
	ZyoFtE10m6qn3soYaCL/PqkSux8TlFTEhluEarS7bw3Yi21s9pb2YMjtqYbuviaC
	go+hZe1rhYrNgr953+2iPm53C4/n+wqmNMhMdDNDk9ifO6hqLr+rsrEcwu5BiOQh
	TGb6m+HcGWniDVZJK//IlJ9X2qgfW+vsNQF7G9/zujaAkrlbffA5N4W+0RZutNFt
	4znLx/2+e2MWkITHn+JkOCXTRNiGwLY90clbzWgimfraqrBOot86mw3YnExJjGCo
	AHND3Kcle0sJVZCHecebTkkF1fw6yAXxI85RyTf1KBK7r69lT1DMUw2bB+dpMts1
	oXOlpROXxQ03e4bq+HyHw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902947; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:WEyfvB4/LVzhflF48vyGu4JUZlD1hgCKrHZ61dav3pfE2AC
	McuHwV7Rm41wV/uQpRgDMyfTYkIgucuAZUwEdneKUmqSskB9DeykEpEuAMhcnwUQ
	6AyKF/C8/+s6phgoLBi/dJFt+4z9ranoSm6DgFZIOG2uGJYqHBv9G27Rdo2P1Ohn
	LI4R+L/FTkfTmZH272BiXoFlyda5ZPgxAcs5SjIJe+6yA8kBJutpjb8hUsAgJtv9
	o7duggwiAQGp11dxpCcF81wp5RB9YMFJqVnmokdQzkq5CW0mlZNVC8ka1UCghhEu
	tjB0pZVoWquV4O7cvqKRlbEj5gcabwlIJsfoZNQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4gGHLpVnrMHCGCMAIGNjaXnzqDRUAlO+HLziUzWI5eM=:2EgK3YLwfsG9fBhw+ComPo7fo6IZhT6IieSuAbaNKyw=;
X-ME-Sender: <xms:I5Aaa8NUWscxKe73eH3ZzdapWefq69pkWvTI19Uh105F9FcFM1mlZw>
    <xme:I5Aaa4_o9B85tQN2L8zBpFmk4sq-y4b2oVH2Izd-COUe-FlEYLw0a2l9jlazza3LK
    vTAelFqaAYDH5bRvbhx7vF2ym3jLfZVL4qiADQaxfWGzYxshJ5DUy2J>
X-ME-Received: <xmr:I5Aaaw51VD60ppUigSdzIjVf0ZV09iqr_Jm-ce9_LhF3GxMwaaU4lg6JjrsdETE-AmHi-s0AFQFA_gUZ2j9QERxT3y3m41UDGTAwiiF0>
X-ME-Proxy-Cause: dmFkZTEb/nHuaS6d9F4moLCcAUj+bSc6ysQbkfLc29KpZ/9lwYtlgARjKs3zL3wwAdkLqA
    l6RBo7CFKBqM0Uovsx2HE4+CbmZ1e4GoEfSOwowSCUr9hfvo8NcbiGZtLlmxbIUKxm2saC
    +2lBNJxHbO+bi3LDS9Xcov1qIS0Ta4aikisg03Y3NTTEYPHrcbnCs9nOALjxrGMfbHFobJ
    /rUBK5wdaXRHJ31EqL+hWMfTZ6UjGj45+xfrsCl+zMCxZxq2pX0EgMOy3+gNEg0Lu8+XIX
    b8e43Ub89dYGxpTXMBR5iqSfkLYVnhqgSIIBkAArmPQZFhgSXKm6u7A03AS9OZ42yYQ0I0
    cb+CvA6O3zyWZoXI8A/meCe3BQX7Se0Iznnlgx38o776G/qCBnhK0TdgyIeEslWcjaEuKk
    zrRZ0st6W1tBr/T32bILpxgt3IlZLBk5gn/0RkwtrC1xaAxbvssxeZbpNumkIIlW7xTtYN
    C4SeySWEpKtR3wFy30+AO/eMutaGy2tWDyhapldA1lLjwm0b3zuIRijvU5JZ1uVAbvNOJT
    K14P5p8l4tM9LmiGW3yUHeVVFst2D897RZgBZ09RWDdGp+yE3FMBP841s8zScDhBsXeAnN
    /Vh19rPerA7fFyUWrAwQ9BTHzkLska83zFySvezQzybDMi9BlliQ4beUfKSw
X-ME-Proxy: <xmx:I5Aaa_2z4p8dzCtdqXnsP1HUtfUTWHYr8iy4U8VlRvJ0N-rvZiAoAQ>
    <xmx:I5Aaa3BuPv5ThuLwTn8C7ureBYeTfH6LdVPpCc9abkV-8hMesu4Scw>
    <xmx:I5Aaax2RpeSE-dijJT9o6SGxl9wzb3904jcqYbMWCaA431S3ZP4XYA>
    <xmx:I5AaaxuKL-MQIZCAV5PAReLj9ofWK-X6AyYT6z8PJEMSDg0YCV5-Ug>
    <xmx:I5Aaa7yu3LzFk0xtRvtjVYT1LYrideEJlmTEajLF1jWn3CnUUGAspeGC>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:27 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:08 +0000
Subject: [PATCH 04/10] checklayer: Drop test_bsp_defines_machines and
 test_distro_defines_distros
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-4-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=1760;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=2EgK3YLwfsG9fBhw+ComPo7fo6IZhT6IieSuAbaNKyw=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGMAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEgAAAAgemhr48CzxNnhe+NRy/K9Mz6TSBr/HRzIomI302dx5dMAAAAgTKbAZyYD56huo4
 NR8eFB/UxjuhGpOzwM6YgvwIafnfg=
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252509

A layer is only treated as a BSP or distro layer if it contains machine
or distro configuration files, so these test cases can never fail.

Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 scripts/lib/checklayer/cases/bsp.py    | 4 ----
 scripts/lib/checklayer/cases/distro.py | 4 ----
 2 files changed, 8 deletions(-)

diff --git a/scripts/lib/checklayer/cases/bsp.py b/scripts/lib/checklayer/cases/bsp.py
index 6bf04b5b00f0..05a3d89178fc 100644
--- a/scripts/lib/checklayer/cases/bsp.py
+++ b/scripts/lib/checklayer/cases/bsp.py
@@ -19,10 +19,6 @@ class BSPCheckLayer(OECheckLayerTestCase):
         self.machine_sigs = {machine: get_signatures(self.td['builddir'], machine=machine)
                              for machine in self.td['machines'] or []}
 
-    def test_bsp_defines_machines(self):
-        self.assertTrue(self.tc.layer['conf']['machines'], 
-                "Layer is BSP but doesn't defines machines.")
-
     def test_bsp_no_set_machine(self):
         from oeqa.utils.commands import get_bb_var
 
diff --git a/scripts/lib/checklayer/cases/distro.py b/scripts/lib/checklayer/cases/distro.py
index a35332451c7a..49ea7167b694 100644
--- a/scripts/lib/checklayer/cases/distro.py
+++ b/scripts/lib/checklayer/cases/distro.py
@@ -15,10 +15,6 @@ class DistroCheckLayer(OECheckLayerTestCase):
             raise unittest.SkipTest("DistroCheckLayer: Layer %s isn't Distro one." %\
                 self.tc.layer['name'])
 
-    def test_distro_defines_distros(self):
-        self.assertTrue(self.tc.layer['conf']['distros'], 
-                "Layer is BSP but doesn't defines machines.")
-
     def test_distro_no_set_distros(self):
         from oeqa.utils.commands import get_bb_var
 

-- 
2.56.1

