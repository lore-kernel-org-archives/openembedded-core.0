Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18867.1796902947720423183
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=knEmTM9v;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=XQ18Wb12;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.151, mailfrom: paul@pbarker.dev)
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 0CEE4EC046D
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 06:42:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902947;
	 x=1796989347; bh=Dgw1+BXTGAHEeydce+Wigou8jqGpC14JLx/HgzCQpWo=; b=
	knEmTM9vjx9lj6DrpDMmG1MEBefpEIlWZ9OfljR0hBwXeoK9W5mXqm0MQHBPRz+n
	BADwiXKUgg+607GD3SvLkC8zuDgPLnOFzh5UWgie9bPlMyAPy31jKzAiDkoBygIZ
	LUvgWf7zmAqMUWZ0A/ytAS0iZNetL8BdHv7pYAG/JsRvjGOc2yNUa+9GogUnhS9C
	zudwqN/jYbqgCEaGySlOrpCf3pBmcJXtX/Yw0syYes8bCNJSOpXEgKTuY0EhFkMX
	mmjQ1DiPFrQyQg28eVWaLfh6QDaSg7iazxR5/w71QNCXAYwMzIqjfzN3XC/sMc6G
	yHsRGQjmVsJGMUZ+uQ6v2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902947; x=
	1796989347; bh=Dgw1+BXTGAHEeydce+Wigou8jqGpC14JLx/HgzCQpWo=; b=X
	Q18Wb12YCM/HkEeug9ikJnAskvIGdAKCVQiArYnUuCofcJ59qv/yOCi/gbaGCdoE
	bk16TcgVSeJSigXSXfnWq+DJLDpoDArZAIPpxRV2AaBDb51Y0U1nIFinBjxsAcwE
	Q75OunPePBvInbWxZqeVX53kDgtzyY3shPI9zmTheaQBr64d0yGM88lboCqrtezN
	tnoXWSKSBMZi07nSI43tbIjrYi45EwvgtJq5kZAjyH2Rnm7YN01Qrpj1C+7PTN5m
	J8TJSvFCby+yCGAM4JTib7xaB/tYFt/Xq4JWkZXrOZhUx7JY+MtIBRtU/CA/OWvN
	7f44iWjNWJleuncgiLx8w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902947; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:FIDKEUkLK5/NoLRucDZAawm94iPeOT8gPjq/78laQQTBLta
	fHqR6RQVCyTL335s2x2KEaJ4Z0GpI1Y09zw8UQsqgPMNzckoNCZ1pNTwNHM/y0HD
	NWe8C6vr2y/G9A+jzKCIVjR+19q1BAc5fJ8EpWjHKx7c1TVCLQ7euL9HMTipQO4R
	h1rAXxLRZFVVph/cC3eoGz/meMlnIm4aP2U/coB6hVWg1P5Zy9trd3prlacEM9sM
	+KnOtTzX56MuKGYYEzPowhhbJO7nFDzohEREUqRvmRQgS97yIIqjc9OFQ9+MmiNL
	M2vmcUS7VMskUCAivdWWzc9kM98En9QsASBsBQA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:D3XDbi+EZk1MddddPE8PIpY1bHCbjnd0npi+8y9WBVo=:0IQwwBcNo64bR68X95oluLvpvqDW6XZj7ArublLRskA=;
X-ME-Sender: <xms:IpAaa2MRvnkFg89luqUgTpx2vG90TYnSPaZgH1duPifMINLOGjtgsQ>
    <xme:IpAaa6_4Y1Or36DmxCmgDyAcepDffUrMVQ-VDQ_4vGVBReQUo6FGOosVXcaal_0UY
    Us0KbobrNQJD-lrAgi2qEIR6LdeIL38jURi-IjFQvbGi54eZRziOj7R>
X-ME-Received: <xmr:IpAaa64Sm4qG3h8UZZipJkwdEdItD1wUjpxt-9i2BHDncOzSK5bvJ-20h2cgEiSla0svXyIt3Jp_qK4w0QKPjMVGdef2rplNqrFRwKET>
X-ME-Proxy-Cause: dmFkZTFv72JsG9H56pmGn4en/Z/9AGuT4jxN344nyDVSksY1bSnsJMvroTUM/WGJ2Un2QP
    xxPi5ZxJ3+qvQv/MtbT/hC8ygVmuls21XHdU1gAl0BLhSe+Nkw1FIvI0jrXyPdXu1uOneW
    2AcKSOhiuCLsHZgVznK9rFq4WtQ4AO01ROzjE57/rkBRtIdi8Fm+KXRM9mtpvVXoODaFMB
    YP+ekQ3f4h+TM9hbJ71ExtQ95Ag3SuZEqNyLDh8q8lie9+RSwiG70g6VtzduUZdyRHUZUt
    6+zYl1hXXmpxHJhdG9q6obKU3RaIsu5JLckmamsy+nic1DOQjcvHdP/ZdpAMH7/MwKV9I0
    cb+CvA6O3zyWZoXI8A/meCe3BQX7Se0Iznnlgx38o776G/qCBnhK0TdgyIeEslWcjaEuKk
    zrRZ0st6W1tBr/T32bILpxgt3IlZLBk5gn/0RkwtrC1xaAxbvssxeZbpNumkIIlW7xTtYN
    C4SeySWEpKtR3wFy30+AO/eMutaGy2tWDyhapldA1lLjwm0b3zuIRijvU5JZ1uVAbvNOJT
    K14P5p8l4tM9LmiGW3yUHeVVFst2D897RZgBZ09RWDdGp+yE3FMBP841s8zScDhBsXeAnN
    /Vh19rPerA7fFyUWrAwQ9BTHzkLska83zFySvezQzybDMi9BlliQ4beUfKSw
X-ME-Proxy: <xmx:IpAaax2REZs_oQ5lng7Gppd-YNjeFePzPyiNENf802J_hEb9Jc6WFQ>
    <xmx:I5AaaxBVXaX58v7sJS0g0v_kytS6FdaXLXrnYhH3_M_53WKEqU1RWQ>
    <xmx:I5Aaaz2DgSuF-hCLzhFPylYTFF3_3frV10YjmqpK6zrrmklmDUjG4w>
    <xmx:I5Aaa7th3p_FkZQ7pVr-roFpUOUZf2mFKSp5UkiySc1yngc82Bdtfg>
    <xmx:I5Aaa1xlkx_1Uc4du9Rtvu7VywgiAC_dQUFuqrY2ts5ICBwl_yRKqfl9>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:26 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:07 +0000
Subject: [PATCH 03/10] yocto-check-layer: Track results by layer path
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-3-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=4495;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=0IQwwBcNo64bR68X95oluLvpvqDW6XZj7ArublLRskA=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAgEVz8Nd4zVz6HJMCsQrg25EmBAtRxFsrmn+lx7RYECqsAAAAhAKAxbnrt8+64YN
 /qc7RoDpCwIf2Bdlvqel1QadVcTkXZ
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252508

Storing results by layer directory name only leads to one set of results
silently shadowing another if two layers have the same directory name.

Store results by layer path instead, and print the summary in the order
the layers were checked.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 scripts/yocto-check-layer | 31 ++++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index d98a14c9f521..3fd9b8023147 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -186,8 +186,8 @@ def main():
         if layer['type'] not in (LayerType.CORE, ) and check_bblayers(bblayersconf, layer['path'], logger):
             logger.info("%s already in %s. To capture initial signatures, layer under test should not present "
                "in BBLAYERS. Please remove %s from BBLAYERS." % (layer['name'], bblayersconf, layer['name']))
-            results[layer['name']] = None
-            results_status[layer['name']] = 'SKIPPED (Layer under test should not present in BBLAYERS)'
+            results[layer['path']] = None
+            results_status[layer['path']] = 'SKIPPED (Layer under test should not present in BBLAYERS)'
             continue
 
         logger.info('')
@@ -202,16 +202,16 @@ def main():
                     break
         if missing_dependencies:
             logger.info('Skipping %s due to missing dependencies.' % layer['name'])
-            results[layer['name']] = None
-            results_status[layer['name']] = 'SKIPPED (Missing dependencies)'
+            results[layer['path']] = None
+            results_status[layer['path']] = 'SKIPPED (Missing dependencies)'
             layers_tested = layers_tested + 1
             continue
 
         if any(map(lambda additional_layer: not add_layers(bblayersconf, [additional_layer], logger),
                    additional_layers)):
             logger.info('Skipping %s due to missing additional layers.' % layer['name'])
-            results[layer['name']] = None
-            results_status[layer['name']] = 'SKIPPED (Missing additional layers)'
+            results[layer['path']] = None
+            results_status[layer['path']] = 'SKIPPED (Missing additional layers)'
             layers_tested = layers_tested + 1
             continue
 
@@ -227,22 +227,22 @@ def main():
                     raise RuntimeError(error)
         except RuntimeError as e:
             logger.info(str(e))
-            results[layer['name']] = None
-            results_status[layer['name']] = 'FAIL (Generating world signatures)'
+            results[layer['path']] = None
+            results_status[layer['path']] = 'FAIL (Generating world signatures)'
             layers_tested = layers_tested + 1
             continue
         td['machines'] = args.machines
 
         if not add_layers(bblayersconf, [layer], logger):
             logger.info('Skipping %s ???.' % layer['name'])
-            results[layer['name']] = None
-            results_status[layer['name']] = 'SKIPPED (Unknown)'
+            results[layer['path']] = None
+            results_status[layer['path']] = 'SKIPPED (Unknown)'
             layers_tested = layers_tested + 1
             continue
 
         result = test_layer(td, layer, args.test_software_layer_signatures, args.run_tests)
-        results[layer['name']] = result
-        results_status[layer['name']] = 'PASS' if results[layer['name']].wasSuccessful() else 'FAIL'
+        results[layer['path']] = result
+        results_status[layer['path']] = 'PASS' if results[layer['path']].wasSuccessful() else 'FAIL'
         layers_tested = layers_tested + 1
 
     ret = 0
@@ -250,9 +250,10 @@ def main():
         logger.info('')
         logger.info('Summary of results:')
         logger.info('')
-        for layer_name in results_status:
-            logger.info('%s ... %s' % (layer_name, results_status[layer_name]))
-            if not results[layer_name] or not results[layer_name].wasSuccessful():
+        for layer in layers:
+            path = layer['path']
+            logger.info('%s ... %s' % (layer['name'], results_status[path]))
+            if not results[path] or not results[path].wasSuccessful():
                 ret = 2 # ret = 1 used for initialization errors
 
     cleanup_bblayers(None, None)

-- 
2.56.1

