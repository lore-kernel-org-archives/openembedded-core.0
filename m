Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18869.1796902948992877291
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=acWkoxY1;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=rVnHD2Dd;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.152, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 406FE14001C1
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 06:42:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902948;
	 x=1796989348; bh=9PPgyTsdaOwORPb2kO4ZcGxR+cUB0p+xemmX15NDPq8=; b=
	acWkoxY1crK7HBIQho4Q3wUKKpx16OH0ESBJfXtmpR3r/s0Ozx3fg+73kAt9fSbp
	K2E8guh3eUILsI2jhfGZDI3C999ArZaLDSL3hDiaz3rp/zxB+nhHtIWhxqpc8kBi
	TOlA0O9LJNtOXWxp+s+MPi3YsozFzEcW7yQijTybLNu6BNuGSSVM6Ve8CziSNZJ4
	rtmODwL9/ODK9PtZ+21OddtSQp8DmVARr0P0IUzPYdnu7TASIAXU8V64X2juGYbb
	5kpRlyKqis4iWlN7PKxs6xHmoU34pFf66wlGffX+wsGhYIR1H13GF4rA7tjMnIsy
	DXKvuzgMtTv6+ejjrjzCUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902948; x=
	1796989348; bh=9PPgyTsdaOwORPb2kO4ZcGxR+cUB0p+xemmX15NDPq8=; b=r
	VnHD2DdOPpWXq+aW1qVOvZdxQdGfjcpcgRmXFN68PsZTFwo2dbWCifSO85T19Lmn
	zaGK79DbSaUG5H6/CV+GZBAYhJ3SqGspsTy22Y3jMyMcUOwjxUikyO5dzAergeXf
	m5yECuxlSF1oNknLvc/doub0okDwUh6UhMTf4EkNQGkPP58TJlu5OLLHfATyA5Bf
	MVMn+T1+NTyR5tj377l6KBv+M0nPRTbh6cH/QrEOZ9n+ZrK+cLWdr7A+ZGEm34fA
	K9AVGUFmf/hTZvemi/GhlSzw2XrC8dZAm5rJ9KPSTJ6ifxjxOIZQHlQ2iaFy+NzP
	hjwHciMTm0DhJn/D4OYgg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902948; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:gaCXhw7chIJ4Vi5HVjXr8UJyQiHtvrSx2Qvm6Rt2Mwv8ttE
	JcBRktt32k5fxVWE2Duzr/NPXmnQrlRb4n6eb//NH5HV9Fb6t691i38+Ovq+bWFG
	iUDkh7sMLcIULw1zPK8qgyo1RONQjvbrPENpZTJWVLpVbJJ/KGPhuNO6hgkH7vBw
	Tl1o68hsnKtRUhCfBwp/p5U06nBFo99E8MEC65+bp3cpBfho5/GVK3sY1w8/EBPX
	iTJwXV3hCfIY/tsS8ZvMtZBIVRpMJ5YzRUOmr4VNanDiHBQhtnWXgvcrN+sVgueQ
	dry+He6tgnCitw7MgpXRdhQ2HmzJnByRu7Jp9FA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TM8ELqVRDMGy7B1iXsk4wTbMKvG4Hv8rRn0hXADg/Dc=:oSClz2+pSsJROD+2sYGPLcazvT0g1lUL7DvZSi8uGv8=;
X-ME-Sender: <xms:JJAaa4N1NgbADQ81d50B-p0wgDJClUWzOF4lid5ZjPGBX-dK-ie4iw>
    <xme:JJAaa09aG1ryIDiDn3MivakD6E_5CQFgpiI7zxSa6tT3uLVRV6fjl3-uZg_39T94D
    BSI5_UZiEAgvgiGYQ37e6-6ooZmmEzA9pieTY9R55jtRjSCQ4ib17V9>
X-ME-Received: <xmr:JJAaa85j5ecukysub7fky0Y5NiLZMO-jGjiXlnEpWvhG1gyyIyBLipmGwNw5zavt6m2Z0qeD-aL-KV7NPsCd4pb8yiMFBOrb4pNcezzq>
X-ME-Proxy-Cause: dmFkZTEb/nHuaS6d9F4moLCcAUj+bSc6ysQbkfLc29KpZ/9lwYtlgARjKs3zL3wwAdkLqA
    l6RBo7CFKBqM0Uovsx2HE4+CbmZ1e4GoEfSOwowSCUr9hfvo8NcbiGZtLlmxbIUKxm2saC
    +2lBNJxHbO+bi3LDS9Xcov1qIS0Ta4aikisg03Y3NTTEYPHrcbnCs9nOALjxrGMfbHFobJ
    /rUBK5wdaXRHJ31EqL+hWMfTZ6UjGj45+xfrsCl+zMCxZxq2pX0EgMOy3+gNEg0Lu8+XIX
    b8e43Ub89dYGxpTXMBR5iqSfkLYVnhqgSIIBkAArmPQZFhgSXKm6u7A03AS9OZ42yYQ0hZ
    mQWx8cmoqEdH2bhKWML3JqDOwOj8hX4KoswzGLfvG6rfEtfzWmzQpZY/nc9ZatrV6LHfFw
    AT2re3wciOPtst9PuHbEe03tSX1fULm94AKINhfkivE+SSlVxpH4/zEJAzWRAjD7hE9iDb
    XRAq62WjS2Sng1yuNyJzXD5UGdRYKP4XvRJ6JvWDK444I8Fx+mIjxFYHGkT0xglFg4baJV
    roaLbMwpMqurFp/H7I2ri8jhI95dDpHD5Ux1t3hSja9EHbKbbv105mSHz50oeUyIP+jm/p
    cdNKAwb21uJWPhZkkSxUUk55+aJFO4bsoGQxTjWtCLSkWSahybrftYSViaQg
X-ME-Proxy: <xmx:JJAaa73bGKIi20LhZiLgcXkG9Y2Acgb44OWFUeCDcJOresvbtMOAYA>
    <xmx:JJAaazDbA7wiWLLSsn56W99EQMhmjnUSxvdJZQS3AmlbI8Q_z2FZ3g>
    <xmx:JJAaa91eadJ6c9DHU_Bx_7hdi3FhyssOGmWaH4lMhK0fyGWySVNp3A>
    <xmx:JJAaa9ukaDf0UfjBZ2d8cfUwDM6EDmvTA_dHdkXaoYwggiksqruvHA>
    <xmx:JJAaa3x7l_clpPtOYmVbZRXedmAwE0lIs4hy4kk_fd2z8rtx2F946y5y>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:27 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:09 +0000
Subject: [PATCH 05/10] yocto-check-layer: Only exit zero if all layers
 passed
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-5-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=3402;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=oSClz2+pSsJROD+2sYGPLcazvT0g1lUL7DvZSi8uGv8=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGMAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEgAAAAgTN77t7Hg6mw9bHVduOC0SQCThRYs96bmQ9/UVrRGPGEAAAAgVZ4vsIkqMSKj9T
 ineI99HU37ugQBmzKY6FSTwXj8qqg=
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252510

We should not be silently skipping layer checks and exiting cleanly if
layers are mis-configured, missing dependencies, etc.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 scripts/yocto-check-layer | 25 ++++++++++---------------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 3fd9b8023147..9c4d2b2c3812 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -175,7 +175,6 @@ def main():
     results = collections.OrderedDict()
     results_status = collections.OrderedDict()
 
-    layers_tested = 0
     for layer in layers:
         if layer['type'] in (LayerType.ERROR_NO_LAYER_CONF, LayerType.ERROR_BSP_DISTRO):
             continue
@@ -204,7 +203,6 @@ def main():
             logger.info('Skipping %s due to missing dependencies.' % layer['name'])
             results[layer['path']] = None
             results_status[layer['path']] = 'SKIPPED (Missing dependencies)'
-            layers_tested = layers_tested + 1
             continue
 
         if any(map(lambda additional_layer: not add_layers(bblayersconf, [additional_layer], logger),
@@ -212,7 +210,6 @@ def main():
             logger.info('Skipping %s due to missing additional layers.' % layer['name'])
             results[layer['path']] = None
             results_status[layer['path']] = 'SKIPPED (Missing additional layers)'
-            layers_tested = layers_tested + 1
             continue
 
         logger.info('Getting initial bitbake variables ...')
@@ -229,7 +226,6 @@ def main():
             logger.info(str(e))
             results[layer['path']] = None
             results_status[layer['path']] = 'FAIL (Generating world signatures)'
-            layers_tested = layers_tested + 1
             continue
         td['machines'] = args.machines
 
@@ -237,24 +233,23 @@ def main():
             logger.info('Skipping %s ???.' % layer['name'])
             results[layer['path']] = None
             results_status[layer['path']] = 'SKIPPED (Unknown)'
-            layers_tested = layers_tested + 1
             continue
 
         result = test_layer(td, layer, args.test_software_layer_signatures, args.run_tests)
         results[layer['path']] = result
         results_status[layer['path']] = 'PASS' if results[layer['path']].wasSuccessful() else 'FAIL'
-        layers_tested = layers_tested + 1
 
+    # Every layer gets a result, and only succeed if all of them passed.
+    # ret = 1 is used for initialization errors.
     ret = 0
-    if layers_tested:
-        logger.info('')
-        logger.info('Summary of results:')
-        logger.info('')
-        for layer in layers:
-            path = layer['path']
-            logger.info('%s ... %s' % (layer['name'], results_status[path]))
-            if not results[path] or not results[path].wasSuccessful():
-                ret = 2 # ret = 1 used for initialization errors
+    logger.info('')
+    logger.info('Summary of results:')
+    logger.info('')
+    for layer in layers:
+        path = layer['path']
+        logger.info('%s ... %s' % (layer['name'], results_status[path]))
+        if not results[path] or not results[path].wasSuccessful():
+            ret = 2
 
     cleanup_bblayers(None, None)
 

-- 
2.56.1

