Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1522.1797377991059754123
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=pqwQvnTn;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so982197f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377990; x=1797982790; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=49Dp8feGRYskF7RU7QbbH+2BXVT+k3xzj6+/pWZEOUw=;
        b=pqwQvnTnX58UWtWL2PfjbIEbffVMe+sT9j7N4+PCOSTgopPQMh+ZZCpgcgWIF9uxhZ
         D6E3zRayW8Mf/drfa20lHs0AbKa3ublpp8IwQHSmAzTLxEgqxNf07G0XkPkzX7GNsbXZ
         Sk8xuBzBIa23wZRSydjd06NItP7+ygi1h7LzFsZfvXedHNBZ/DLpt9TcSpxxfY7WeS8M
         vGLBAG6xXPQEWAZWhMAllVx2vLdTh3Mes+/jhpfTVSZUg/YtIxyY+ZgwdFx2YLmxWZxq
         CWVfWbUEMEDAAMqNEdvRI8rtIuaLHnWbl8aWearN4cLr3dnV8/dtEKIm0fUXNyR27ji3
         MHMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377990; x=1797982790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=49Dp8feGRYskF7RU7QbbH+2BXVT+k3xzj6+/pWZEOUw=;
        b=GAuyh3Gw/XKhDNFUMTTS+2BTgmLa5L5G8tYprXgE6+2Eonc+2DE9/Yg4NoFKd33kS1
         o6O7783V9o8flawdlGtpNKhA3QIKhjAZM0yn6uvqfDqHmVmmYzqoxx7SvCUabKHLhA5g
         kk1Kym7G78VtGOfQ+5MU6OrqSSu28OF9Ns8xfxH6sH4/U9wqnFcTbSjwbeoR9yupNDKl
         0LR8+JJPGVuxkLMpfb0XrkckDTiGUkHCL/B2S5ykWKtd6g29mnd9XSAXtyTlGAKMY+Wi
         pk5TkLfBwy36FI61VexftPF9lknidzOwRIdbYN8IVXqAP6u5Vd+lXGnM3Nyc9UA89Pzl
         RvSA==
X-Gm-Message-State: AB4q+uHcXyAaHQzfMHlAknVes4GIGxqFS66kYJqDPIgjorxumJMeYf9f
	Pal+mtic7MowSo3MPugbamU+2PIrZGd4rpez7vSTKZNzi4R9NeFB0UwnU40M+ggzRY8XDerTZSr
	NCCgzr5U=
X-Gm-Gg: AZFdTZfD0Q06xqsyR6tkvb6DBOpS/w0plrNO7R6oNnw4LbGA9mXlnAXng4Puetp4jmr
	ytQZKAvxLneP9l0HPHwpRHgFhLpJztCLRH6H/XrqbWC+Zp01byX1FLkyhY9o8gh0PsPHchNo5rm
	eFLEnae7CbiwvpKvFPc8SNsg7dT3oQXiuyZyhYd9vwiptoVUx99audhU5w3wz19iMj4gS9Xi6uG
	BJnW3bv7uPKo8Rl38sgD33ZpF5i9uGFrcByWwS+RqpkjMGW26a7ZLwj8GQLHdPWE2TDSD3kqoNI
	XZbWwaxznQ1kpF+IJ/TiakrRa02p02D/p6W5CS5GPlaBWojdB+2mQY5MM5FTnX96pX/MQtNot85
	OUMrj0PTRo5H54NcX5EGyFxvo9VMI7Y/kHNyDPO7KrARLGg4jYPrzC40HEQ7COINTAf40yI19SS
	GK5tq8wNrSqlEbKvAIrrBp+72k7yjod33j3CiRmbaxVnai6YFx7UNJsI8QLu/evFZ0kHoJBdV1a
	mj5fSiF1P2odiqt/NV0Q8PSgKzDcxZIxuly87505K9GAf4t6Vi5+iSY3Jx216eE+nrB3l6PHnkO
	ro8/Ly/TrmZj8W35e0LSWKAbpYCqXqpZnTZ9n0gQWDd2OgfSZsrwzzJDgdgQxOlzqEDgxf3IBua
	eJGWyFOH27Sm6kc71SJn5o0ivo1I+KzJfbJOG0JcaV0BqoA9Z4A==
X-Received: by 2002:a05:6000:4508:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4ea59f8977cmr847291f8f.1.1797377989564;
        Tue, 15 Dec 2026 15:39:49 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.48
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:49 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 26/78] yocto-check-layer: Add --run-tests to select the tests to run
Date: Wed, 16 Dec 2026 00:38:21 +0100
Message-ID: <babf7d0710f888f7c548e4371269257224637f51.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252983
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
