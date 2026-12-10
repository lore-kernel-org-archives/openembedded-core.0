Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18871.1796902952134601289
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=fDN9GU3X;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=LUWD0Bza;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.151, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 7255EEC03FD
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 06:42:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902951;
	 x=1796989351; bh=cnbN0ZcBhVsLsgKCGrLU6aSJiNzeTy9XCbzMhp0C7SY=; b=
	fDN9GU3XUbqrFjkGY/eHy7F3oQtAQoQWzx4Cotk1QCzuD8Mgiz0OamtcHkPkg/lc
	xqcgWVIDegc5vg2eSHc4XwAQhZTEa9Ozq9o69+i3Wlhpl4PgYAjqFCt7iogRYgjX
	dd2aQ9rjFa42nB0Aq6XcthL+7C7gzbytl/s+L1levPapplOKyHnlQAEdr9e59Utg
	xNSU2FprToqdeuKb/4zxVChLgKE1nK3WiNUD/kxXwpL6ByvqkDx3vvsvJkvY37Gd
	T+DmrsiommZi23FjHDonlJRuiEURLpR5rRyxltxX1PsCjNeKc0q1qUEYV7Zp+9+k
	71P3b6rKIY5CvfUZ+pIMDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902951; x=
	1796989351; bh=cnbN0ZcBhVsLsgKCGrLU6aSJiNzeTy9XCbzMhp0C7SY=; b=L
	UWD0BzaPf/OacNYeaMHrHCJiQscs+5r33dtrpcWIcsNJ9h/HFP/J5M0vxvzYKrnZ
	SQSG4OzLeQLJ7gPpBrXJ6u4d21Anf9KHdAAkzSksWZlybu/4EmgI8rxYbk1L3lb5
	NU357t8eYdZLj+KmNEtcjcYCoP1jS6nwRAPDMwb4JMXuGkCHtVDL+bqk4+REXBG/
	XJB6KqZO9eqgO9zGSw2C6r5ZLDN8kV0HV/7Z587l+KMvkxGpQ+zeNQftHkXKQOt1
	5mk61vGHx+WtmRZNnCW7knyYdxY4nzS+qQvGi7QwNkvSNtDfzXXIVXDMRl5uJOqB
	2Hn3s3T+9T82jwjhoSqyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902951; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:C0K0+OlvagC82yRWIVOssrmNyKire6BXlLSGM4Bm8HCo5Zd
	Qd0kUsYohrLLzTbgVhho+p6YhOWqH1zi+9wK+tpzLEFD2V8tmn7h0HV5NoZr+fVe
	WI876mJZ2AucVs+87oBK+/K7jHo+YJMHBOUErTFkTtZL2PvRw77h5CDoV+KGS8yP
	G3r7VPOeQprrnYeUyR1YmDBnXamaQVu5yH9v07PcisEfdfGwxR7kiTrQK4rI9qiH
	s0zLtK81XM4vZy2OpYHV/UKri9UJ2rqtcJIdWBX5ZQ2TV9PFAL3ppb1pa8/GvoSV
	BtK9EDybduH5IB0jYl2uzCjI6BvG/B/784Msd6w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zIVzhGqys0F+gKepB9yMhsXLtzGx5obMJI7qhXIsErc=:0mBAOJCoycumocQYUhoOpQRTjXy7dlM+D4QGH8pL74s=;
X-ME-Sender: <xms:J5Aaa1T0u6GNCgWIXsbBxy2pLKAuOOdQ7EpEzfz7e-tZG0LM1tAxZQ>
    <xme:J5Aaa0wfjqhL1J1YzBXE3TtTDCugsP_afaZzomPufa1QBVWqEBO76V70LEsrtE71B
    LBXG6qgUsoXRwxPJGnloJpVuibMegeuoHBCWQ6U-1Y94iEEFXTYg-w>
X-ME-Received: <xmr:J5Aaa4eR-mqzJ0UDszASlm7eAZ0jFh4WjfXoFNkPK74RL_jjdt2EBiuvB46ixQkQzdIge_2Q_3n4W7FO808kp9McP49zFCmDMHd3Sa4C>
X-ME-Proxy-Cause: dmFkZTFv72JsG9H56pmGn4en/Z/9AGuT4jxN344nyDVSksY1bSnsJMvroTUM/WGJ2Un2QP
    xxPi5ZxJ3+qvQv/MtbT/hC8ygVmuls21XHdU1gAl0BLhSe+Nkw1FIvI0jrXyPdXu1uOneW
    2AcKSOhiuCLsHZgVznK9rFq4WtQ4AO01ROzjE57/rkBRtIdi8Fm+KXRM9mtpvVXoODaFMB
    YP+ekQ3f4h+TM9hbJ71ExtQ95Ag3SuZEqNyLDh8q8lie9+RSwiG70g6VtzduUZdyRHUZUt
    6+zYl1hXXmpxHJhdG9q6obKU3RaIsu5JLckmamsy+nic1DOQjcvHdP/ZdpAMH7/MwKV9JT
    Iqy9JwN48E+JG+qcmH59ds8U7/gWWVFAuzA3oqdAYT2KUdfF0f2DSLyBQMDrPsucNec6QN
    1cdYAYWnDs3+cq11ML+8jDzeYDqk79+f+KXMssi8ce0ESiumzziDoKgg+nUex1RYlqHs6O
    AhuoFKSE9OVPuy4fUqxUg113nzORQZLsr0vhaT6PZfU5TiAzWGXq7T1eRmseM1WqRcz36c
    iwvzlaKNuHC5XYENYUtbr6fP0kPJ/OVNdGAmYcsXPSM4vIhR+dJfH+MpQaM07ryhDi3du8
    7uskgY+Tcj0x9mFC5BNvwnMoAQBfsSYPpLpTMPl0nY6vnedVuZHKB8PWrzvg
X-ME-Proxy: <xmx:J5Aaa4KJvQ3JRiYzwx7zWNl3Jd9f48aj0rIShmPEgRGhNSXiGiEXng>
    <xmx:J5AaaxHW3IxgjQTz2zEtTxmrCBTUhD2jnP3f7niemaWFBdni4oqNLg>
    <xmx:J5Aaa6pWnhWKDTObFaJxy5QDvw9QaekvTw7YPE1qsOiJk81_5g8vOQ>
    <xmx:J5AaayRVlKJRFnpKp8DWGP4HGpqwt0bH2xhaWMUR-YugVUscekIqFg>
    <xmx:J5Aaa9161PSzX5ghvome-v04ajcDnSLx1Qk3zbvE9SNzW2IEUIk7N6VH>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:31 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:14 +0000
Subject: [PATCH 10/10] oeqa/selftest: checklayer: Test a layer which is
 both BSP and distro
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-10-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=2180;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=0mBAOJCoycumocQYUhoOpQRTjXy7dlM+D4QGH8pL74s=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAhAJj6uqBtJCC2WGk9akMvrj3c2nV0yoyWE7GldgpecHKVAAAAIBH/KS4nW80tUJ
 BJn2M5+EipVUhWFzvyPUbqSvOLInsq
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252515

Such a layer is invalid, but yocto-check-layer should still run both the
BSP and distro test cases on it so that all of its problems are reported
at once.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/lib/oeqa/selftest/cases/checklayer.py | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/checklayer.py b/meta/lib/oeqa/selftest/cases/checklayer.py
index 32e4e6caa35c..94b37f4eb464 100644
--- a/meta/lib/oeqa/selftest/cases/checklayer.py
+++ b/meta/lib/oeqa/selftest/cases/checklayer.py
@@ -317,3 +317,26 @@ class CheckLayerTests(OESelftestTestCase):
         # python3-sphinx-native and PREFERRED_PROVIDER setting in layer.conf.
         self.assertCheckFailed(result, 'test_signatures',
                                'less:do_install', 'mmc-utils:do_prepare_recipe_sysroot')
+
+    def test_bsp_and_distro_layer(self):
+        """
+        A layer which is both a BSP and a distro layer, which is invalid but
+        should still have the BSP and distro checks run against it.
+        """
+        layer = self.create_layer('meta-bsp-distro', {
+            'conf/layer.conf': self.layer_conf('bsp-distro'),
+            # Readme file contains maintainer info and email address, but no patch info
+            'README': 'Maintainer: Check Layer <check-layer@example.com>\n',
+            'SECURITY.md': GOOD_SECURITY,
+            'conf/machine/bsp-distro-machine.conf': 'require conf/machine/qemux86-64.conf\n',
+            'conf/distro/bsp-distro-distro.conf': 'DISTRO_NAME = "BSP and distro"\n',
+        })
+        result = self.run_check_layer_tests(layer, [
+            'bsp.BSPCheckLayer.test_bsp_no_set_machine',
+            'distro.DistroCheckLayer.test_distro_no_set_distros',
+            'common.CommonCheckLayer.test_not_bsp_and_distro',
+            'common.CommonCheckLayer.test_readme',
+        ])
+        self.assertNotEqual(result.status, 0, msg=result.output)
+        self.assertCheckFailed(result, 'test_not_bsp_and_distro')
+        self.assertCheckFailed(result, 'test_readme')

-- 
2.56.1

