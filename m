Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8409.1796855594420713931
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=DXn9ctzF;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so10563875e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855593; x=1797460393; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=49Dp8feGRYskF7RU7QbbH+2BXVT+k3xzj6+/pWZEOUw=;
        b=DXn9ctzF5XfVbMY/AKPtei9AzbJR5j/7ukzrHxXiprzz5DFjFB8XUfjW7ONVk+//7i
         bIsHkfvRH3Gi772B0jJDOR9CKl2GVfhJYM33QfzWWWVE/joZbv7f6uXYz2U1Hk/VbK8L
         Ojd+PyxS1k8mBg/gWR8k4PHZ/XORLfFDaaSXx2WSpWLQpGQjXxrcog3ZfMx+01rnSaov
         nZz2336p58K3vi2/pjQ7Jj2adueIiQfOaWJF50mVvoGKL3LbY+V7W9nxTIPkTU7xtOec
         D21hb7fCvxFX160GjRpAvtA7pBqB2fT75KoST2NBFFDLXSi6gJGgQ/9/bFnZ2V9RZJZ+
         V2lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855593; x=1797460393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=49Dp8feGRYskF7RU7QbbH+2BXVT+k3xzj6+/pWZEOUw=;
        b=MdQwLyDhcro0EyDdWqh4ORwQY8QYXHvArH1OKczmVPHDkA1r+QYirzao5csj79B4no
         5iG1Bsq72+gUn2LZaNUVCAk6LaIy3qoVxrS6vqyMWfUb6D/eNd5zq5p6rv0dh08zx388
         46ELjGOQ6loUH/uHHEJ9v21pqmE+GmwyJkCh+tMh86TEZpj2Jh5EqjxeaG1bjBYIeC9V
         2/kx7BorkYoNEfyO9a5NHBpzXlch1d470vMLb22geIq1vXU9vmKWM9eGKrLwdNdHkJ+a
         sg+Hl3UER1+7I3/5CSHWbWqbQ5c0Ez4t0wGuS25Q5FNFn9OzyepM+HqLaJ2PNriZp1n2
         DLJw==
X-Gm-Message-State: APuU4Z/ozrAsNFNevYrPP9FnMvNRXOB4OU9GqXxBN44VT8gIVBMzCy4n
	xGQLDvQtUZN+pplhEXZp83HbwPnuZye+/iNkaGTKf+/Fn4F7cDfKjuaRb5NyDefXiXARvCDnXdQ
	Qud6hZNI=
X-Gm-Gg: AZFdTZdiie6g9+vZkCy7FYo8urfgcu9e+OqGDs88iuhuZFqWhSPho4Ns/uqKahUcnYa
	jTAyDduAUXP8QcAzVpI+RY23Dgo9aM+mM4yG3EK3I6gqBRtQiWAOC3Xdk0ptHjcazkD5HAW2v6R
	BUnewp7/eCt+BChL/Zoglya3sZ3T4HauFIEgDuWg4xqcAhfK++azeH0MI3O6Bu40WZ7LbzYWrKF
	CcyhX9RXnupx996/b8OuItvuzM5SAhbGpauZSF+RlqSGnQKu9uoD3rdLDi+iLT/H9rdDUcJYj0j
	9Z4fuPUToRjlts9CPWHN8CyWK09DEmv75tBXEkBOt3Zr651ytFWslZJxss6B+dOX/inK7bTvPBR
	1Jc1HxF0hJLjAptjSbYaFLCAVNQD+CMM4RS8FNUDrh8B6ewuhSHqfWYgM9JrukFmsizSstWbRtN
	Euna+0ppXcbapf/4UZcfFlDfEQi0Yk6EBFYwp4vg4uTN2LXvcjqX2+RKHvT/GRKbXEsgS48Y9GJ
	M7+ES6ikZmuAA3EyelQc/0GQ9A0W70FV+ixQhPcLtiRd/W3wgGwLt4zS8qNv6aZnEG0ZrorE7gy
	/yXyJPVl0sriLEmASvbxGeAkeR7dJczFWdUbuKuR4Qx1u8dwwZN3ogw4EKRqhHErfc8mHB8YTFz
	VCUi7N6c8Nq8iuTyLNZNtys/uazAc
X-Received: by 2002:a05:600d:8:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bc0ed408dfmr57777815e9.10.1796855593024;
        Wed, 09 Dec 2026 14:33:13 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:12 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 65/76] yocto-check-layer: Add --run-tests to select the tests to run
Date: Wed,  9 Dec 2026 23:32:06 +0100
Message-ID: <f4506d1a24921a914fe58d68ad649166bee6705b.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252471
Content-Type: text/plain; charset="utf-8"

From: Otavio Salvador <otavio@ossystems.com.br>

The common and distro tests ignore --machines, so a BSP layer checked in
several runs, one per group of machines, repeats them in each. Add
--run-tests, taking <module>[.<class>[.<name>]] as oe-test does, so the
common tests can run once and only the BSP ones in the others. A name
matching no test is an error rather than a run that checked nothing.

Tested on meta-freescale with "--run-tests common distro" and
"--run-tests bsp --machines imx8mm-ddr4-evk imx8mn-ddr4-evk".

Suggested-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit a72b58e99fcb3d873cabf0c29f07585fbd2de2e4)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 scripts/yocto-check-layer | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index ca4ada0f35e..4634672162d 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -32,14 +32,14 @@ CASES_PATHS = [os.path.join(os.path.abspath(os.path.dirname(__file__)),
                 'lib', 'checklayer', 'cases')]
 logger = scriptutils.logger_create(PROGNAME, stream=sys.stdout)
 
-def test_layer(td, layer, test_software_layer_signatures):
+def test_layer(td, layer, test_software_layer_signatures, run_tests):
     from checklayer.context import CheckLayerTestContext
     logger.info("Starting to analyze: %s" % layer['name'])
     logger.info('Distro: %s' % td['bbvars']["DISTRO"])
     logger.info("----------------------------------------------------------------------")
 
     tc = CheckLayerTestContext(td=td, logger=logger, layer=layer, test_software_layer_signatures=test_software_layer_signatures)
-    tc.loadTests(CASES_PATHS)
+    tc.loadTests(CASES_PATHS, modules=run_tests, modules_required=run_tests)
     return tc.runTests()
 
 def dump_layer_debug(layer):
@@ -86,6 +86,8 @@ def main():
                        help='check that software layers do not change signatures (on by default)')
     group.add_argument('--without-software-layer-signature-check', action='store_false', dest='test_software_layer_signatures',
                        help='disable signature checking for software layers')
+    parser.add_argument('--run-tests', nargs='+', metavar='TEST', default=[],
+            help='Tests to run, as <module>[.<class>[.<name>]] (default: all)')
     parser.add_argument('-n', '--no-auto', help='Disable auto layer discovery',
             action='store_true')
     parser.add_argument('-d', '--debug', help='Enable debug output',
@@ -235,7 +237,7 @@ def main():
             layers_tested = layers_tested + 1
             continue
 
-        result = test_layer(td, layer, args.test_software_layer_signatures)
+        result = test_layer(td, layer, args.test_software_layer_signatures, args.run_tests)
         results[layer['name']] = result
         results_status[layer['name']] = 'PASS' if results[layer['name']].wasSuccessful() else 'FAIL'
         layers_tested = layers_tested + 1
