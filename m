Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19001.1796902949622274304
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=XrV2V8Cw;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=BzTQHnvk;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.151, mailfrom: paul@pbarker.dev)
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id E494EEC0474
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 06:42:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902948;
	 x=1796989348; bh=bMFJPGj3VkOiJC9xC2TzubX3J/0TikVsVEh9VmeGAeE=; b=
	XrV2V8Cw1xmggKLhS4ENaMCGUIPgN4uq785c2xq0fcegW7wTsGbt4al4FPe21inI
	Lk0ZoJqm6sEXFq0JrikeP0jmwUwiZKHO9V0mnSyKKlI0uyRoMRxpNHuk7brfaLt/
	gFlQm/MWfoCcgVUm3WSa/vPEFNYa7YUQ4Lk/metXN1FLGJCFIBN1pE9NRxDvq7bQ
	fzlmotZ9ahS28mzKrnFjZ6cvFf2FAdouTVIOys/m3QtFfAaWywGbPgP6vYJtOtJg
	RiOL8ZOmkipPXk3SKbXXiZPxY5YZsNZ1l/0yW24ZqDiayZrwDXn1JjhFemOzn1we
	W9MxWL5QWRG1cle/3SxXew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902948; x=
	1796989348; bh=bMFJPGj3VkOiJC9xC2TzubX3J/0TikVsVEh9VmeGAeE=; b=B
	zTQHnvkupnI9gi4Foq6zTZLsj8DAkq1OCBKYXXNrKA4XZXuEY0Jre0xuc9zq/3fu
	5GaMLNJ3VIsmkxZ1zAkbs8NQ/6MAQHP/9RqARWKinxbCAcTuDafI2iJFGSpwu+1i
	asys/Len2wwagZ3BeJ21VyKRrf893eqGGN9cE36aYz979SHAfQIBHLryjoekjezV
	q+Dmeqw+nDft2qOjH9B+H1QB0+HXuj91pVd8619nScWqFstjcltb7kL8fL/qK6CQ
	ib0EV7toHjjqZI0n5C+0jjJaDDjJfXStC8qYYsizycbbdyQuokB+CSkePVhN1+n4
	wbj193Mh3beM72ugJpiEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902948; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:k60EHvumOkLCDYrlRABKoWfl2DQFolaKvd6z0GfHKGNVkAs
	8QiVHu/cFD+n0ukICjcttgJN6uku1E7j4KeMyv05se8fQE4j37ry8v8ipTHc0xkj
	l8OzpCF9O2QsWJzjvpUdJIKzdaj9Z5xN4ZSxUvt05kPw68UoVmah30oAqC7wJMtl
	i/SXHWe/1DEfo/c5lELUQSonv7wR4pbMvr1QrTRXDOtQOWZchF8P3KD/tfggsvvO
	9cp0y/BJ+Vle7R9MR7KSMcxw+IURBcCT9BFaSRYm02ZTeV/fsxzNGwY4ThHTIL/a
	VZMolp+j09OhdMRYybS7+ADN0wUNue5kCh90p2g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dSB8hyfjJKDiG7W0Hp+AWj6NrdgierLUXf3YRlNc0Gs=:tLfBucUNlQdskNPQObsHELSzZBqowGkVwC7GfnW/i18=;
X-ME-Sender: <xms:JJAaa-dw2Rwou2Qnil1NjLa2IftHnH3zO0OKMaqFM-_OvSwhEm-UqQ>
    <xme:JJAaa-M7jOP6hW6s41LE9lvIGnVIhWkHcd55jFmXdy_z1JOxoqamrZp_ERtXs_Ml1
    czq8OKWp4j5nlAf3FEa9PANcRmkmaHkSC8tmDnOQg3CG7c9b_TPTc2R>
X-ME-Received: <xmr:JJAaa9JnECQ8iluFwwobxOvEjXlqWHYF2jm1mTxoUoYtz7dF7CwbhZcISpn8ZQZ7PbrKh0X59gakaxWnnBAGesZj8M671Yw5eTPZXm60>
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
X-ME-Proxy: <xmx:JJAaa3EptREdgiCrDo1WsSVLav59XqMJlbPWfcjBkB8TXxxNleQDhA>
    <xmx:JJAaa9SoUGn8YMrZ-Jre73mJVpAwJx4HpDnytFSaY4e9trRJIBgc2Q>
    <xmx:JJAaa7FFDmgcPfXDYLW5k5ykaqEo9y5KJ6kpAIMdXWfuzHTOXZ1O9Q>
    <xmx:JJAaax9lcbkzyFRxRhNX02bAJZBP_kGHfazT8bAt9fBG2uKWAJwKBw>
    <xmx:JJAaayDrLxTb5nTZyEtgt77mKOfC93optOVciHHx5t0oOFu-2wTplKPs>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:28 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:10 +0000
Subject: [PATCH 06/10] checklayer: Always test signatures for software
 layers
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-6-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=4501;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=tLfBucUNlQdskNPQObsHELSzZBqowGkVwC7GfnW/i18=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGUAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEoAAAAhAKGcHofA9dBdc+dYigqFSkwFeTITLOoEb+P6kD4hj+ooAAAAIQDQkryIoLX+Lx
 5XOxhSBraFwyu6JFC8W8WR9Hgk6pGGkA==
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252511

As we now capture signatures earlier in the test process, having an
option to skip the test_signatures case doesn't actually give any
benefit.

Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 scripts/lib/checklayer/cases/common.py |  5 -----
 scripts/lib/checklayer/context.py      |  3 +--
 scripts/yocto-check-layer              | 12 +++---------
 3 files changed, 4 insertions(+), 16 deletions(-)

diff --git a/scripts/lib/checklayer/cases/common.py b/scripts/lib/checklayer/cases/common.py
index 372abff6f6e6..37b7c62779d5 100644
--- a/scripts/lib/checklayer/cases/common.py
+++ b/scripts/lib/checklayer/cases/common.py
@@ -138,11 +138,6 @@ class CommonCheckLayer(OECheckLayerTestCase):
                 msg="Found following patches with malformed or missing upstream status:\n%s" % '\n'.join([str(patch) for patch in patches]))
 
     def test_signatures(self):
-        if self.tc.layer['type'] == LayerType.SOFTWARE and \
-           not self.tc.test_software_layer_signatures:
-            raise unittest.SkipTest("Not testing for signature changes in a software layer %s." \
-                     % self.tc.layer['name'])
-
         if self.world_sigs is None:
             raise RuntimeError(self.world_error)
         msg = compare_signatures(self.td['sigs'], self.world_sigs)
diff --git a/scripts/lib/checklayer/context.py b/scripts/lib/checklayer/context.py
index aff2534fcfda..76e482f51968 100644
--- a/scripts/lib/checklayer/context.py
+++ b/scripts/lib/checklayer/context.py
@@ -11,7 +11,6 @@ import re
 from oeqa.core.context import OETestContext
 
 class CheckLayerTestContext(OETestContext):
-    def __init__(self, td=None, logger=None, layer=None, test_software_layer_signatures=True):
+    def __init__(self, td=None, logger=None, layer=None):
         super().__init__(td, logger)
         self.layer = layer
-        self.test_software_layer_signatures = test_software_layer_signatures
diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 9c4d2b2c3812..23a01022562b 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -32,13 +32,13 @@ CASES_PATHS = [os.path.join(os.path.abspath(os.path.dirname(__file__)),
                 'lib', 'checklayer', 'cases')]
 logger = scriptutils.logger_create(PROGNAME, stream=sys.stdout)
 
-def test_layer(td, layer, test_software_layer_signatures, run_tests):
+def test_layer(td, layer, run_tests):
     from checklayer.context import CheckLayerTestContext
     logger.info("Starting to analyze: %s" % layer['name'])
     logger.info('Distro: %s' % td['bbvars']["DISTRO"])
     logger.info("----------------------------------------------------------------------")
 
-    tc = CheckLayerTestContext(td=td, logger=logger, layer=layer, test_software_layer_signatures=test_software_layer_signatures)
+    tc = CheckLayerTestContext(td=td, logger=logger, layer=layer)
     tc.loadTests(CASES_PATHS, modules=run_tests, modules_required=run_tests)
     return tc.runTests()
 
@@ -79,12 +79,6 @@ def main():
             help='List of MACHINEs to be used during testing', action='store')
     parser.add_argument('--additional-layers', nargs="+",
             help='List of additional layers to add during testing', action='store')
-    group = parser.add_mutually_exclusive_group()
-    group.add_argument('--with-software-layer-signature-check', action='store_true', dest='test_software_layer_signatures',
-                       default=True,
-                       help='check that software layers do not change signatures (on by default)')
-    group.add_argument('--without-software-layer-signature-check', action='store_false', dest='test_software_layer_signatures',
-                       help='disable signature checking for software layers')
     parser.add_argument('--run-tests', nargs='+', metavar='TEST', default=[],
             help='Tests to run, as <module>[.<class>[.<name>]] (default: all)')
     parser.add_argument('-n', '--no-auto', help='Disable auto layer discovery',
@@ -235,7 +229,7 @@ def main():
             results_status[layer['path']] = 'SKIPPED (Unknown)'
             continue
 
-        result = test_layer(td, layer, args.test_software_layer_signatures, args.run_tests)
+        result = test_layer(td, layer, args.run_tests)
         results[layer['path']] = result
         results_status[layer['path']] = 'PASS' if results[layer['path']].wasSuccessful() else 'FAIL'
 

-- 
2.56.1

