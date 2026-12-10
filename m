Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19004.1796902951605140561
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=b6lxAwDI;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=WVRDRylm;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.152, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DFA9F14001C1
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 06:42:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902950;
	 x=1796989350; bh=qI0wT5G9FpzW76MFC0JqXsDaDTvWNfA68CPd5G50luU=; b=
	b6lxAwDI6XNSikRWSgjSUv75L34QVCNCNakDCRGJtb0nqofQBRx9rn+RoTUfIsL5
	//C4vrAtl2zRlC9qTAPapy8dQSKsJcpwb/UD0fRLFOuzyZQ+bkx3kiW28rEnuP+5
	twGql+tiTNGFr42SdRhbDmJqHY1zryl6kL3m15YasKsDYTN0NCiNinti/oj9Oq+n
	7rSl7q3j3R71HuB2m16eDtmWylThOs2HTw4Eqtz1OqQT/ux3yEWwnbH1zQFGQuTh
	t8IcpqdvGdqiGA+0r+HddQMyygUYqxAjb/oMukZTAo6m6r+P3TTj/2hRChvI2nfu
	3ihByauHnaxwGBTb8lFS6A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902950; x=
	1796989350; bh=qI0wT5G9FpzW76MFC0JqXsDaDTvWNfA68CPd5G50luU=; b=W
	VRDRylmW5f1CWPs90i8OPNXuHcHXRvX65uBQ6iK2eAqYDU5XIxFhVWoJTQb5GXXc
	TAdAst6OGNiM0rPQAWaM1PfYHsXmJ2X/JYew6di9VO26J2r8u76yz/YCUUYds/uZ
	7kvObsZXPJUgFDynNElLsTZetrd+pSwRK3A6aoBD1XcGJF9/1kJJEejLzSKP9dWQ
	Jnt1lWnldA9pTMhisTo4WUKgFIRLfXwuN6EvZieHPLcC2b3vBPTwo7vee0H1ADH6
	GcMzfjlUia7qsKb4hjnOZT41DqaIDxoXluE26n7gPg+Bq5clYjK2hGbgMmyEuEKm
	Ug1UFrUAfysH+PAaFPUcg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902950; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:YxkhjxOEt3FcNx1dUBioHZcON6WcBiSHNemvdIh5QBikR5W
	HHJbUZKdW2EJRd68naw8JXMfiiYPp2M2n8J/fSogUnvpnBBYaW+CjE9toPSI59l/
	llQZnlaXIDFEgQMdabupqbNpIhy/ZAwbXBoQ7JuAlIb6orJIEnZs5FAiD1hUxI04
	oeJZEwKoF4aWW7DIrSbkwuXsp46flwDMh0bval9NvtTEYKISMADp01ceoieriaQp
	GybLdZH2pFehyoAOkwt3aV9FrsOwzlPA2PQn1nZADbMZsUkCLRU0r9pPJ8tGTDqI
	+DVBX0EqOZOgonXTXuRt4AUx0POHPp+f8Fk30+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ipJTfQLoxARgZE7+LmV3SKt1Ej42XkkV6bS2TQ2oWX8=:Kg4HZzmem8IT4uCAmflpe7YWd/slsHfgYA+B+QOEch4=;
X-ME-Sender: <xms:JpAaaxkNblOtPNIuouYQMS6u0hTENcWIdectWLWt5veo76BTPqB01g>
    <xme:JpAaay2pP__Zfy6ENJTHKUfSXbANrzQT5GLILjlQzMh6Ua4-NgGJZjUXTAJvznNFR
    LLX3ZWGtb2MCOdZjrNKAXLQMiPJE0I8zuV5DFiKKfkXdRKDEPooT8s>
X-ME-Received: <xmr:JpAaa1Rs3g9a4ywMUsmXCWvxowVYb8HaLPZXfbOr36dRKFcR2PvrfzLmvxPwqmZfnmdYNIxyDcby0j1PPd4BKwxEoX07z3TkhkrSJvCs>
X-ME-Proxy-Cause: dmFkZTGSXwznapOl4tSj83vlgjRHtqCgaD+sZ90UScnSyMPMN2/nbnIwrHKV1sa/e/fHkQ
    G9mLM1YDAtkFCuZfRAsk0VNwjAMXnpzQ1xvgWckdS0Cji8GcGI+MhgcwW7M2hKM82JG3u8
    xv9nHzXibKXsOwMPC/aIrbcIAks2GS+6/n2TjEUSFOJIPpnAxULDpdEUWxqatyowvMcTkG
    lKk4ZsHQ0UzDOJiZEcfcuFT5tjTrziKhyhXdNNLgmFC8ySD+jY7ovLpOT+URS7k7ZB/VVh
    JWwpU1fcUdaRAqa67zk6Rz5bZq1LS4XzMuz9BJzpwz2NOdzugmZiJ3YDh6gdtcD+6N/NEG
    cs3QT0j9go2t3gN4Qhoysd7ZhbiFIUiMrUybPvpr18YmffhzUOHqRGVC8+gp0bZOH4iM5j
    sy312lwHNSnzpD3fW51Y3o6fpFL8nnXaQmcZKWcn0+R19OSeK/VOWxNF5Wn3Vzzx7lQarN
    tW77F/HWvy6y3EPipxZx9SfsNPMeNvGzkLUsLqnlRLtG4pse23UbhuEUJPb0480J4bUcPV
    ktZ6WTRJb8XjVUSBBYkSLsAud1FkXuJNZroIZAOix50AOiQvpGUqfOw+Z+Y/vVm/uXpjB9
    EQip8UMXwXGcijwXYddaM2cwq1FBo9NmiVMgxSC0BzZ1D6kC7p/pjvYjDdfQ
X-ME-Proxy: <xmx:JpAaa8vgUXSZ3mpQT27SCoNcxQ_66OTokCvuv_2Ys0px1ILyPNgLWQ>
    <xmx:JpAaayaWvUWth9WvqaA-W91bPvNQTeVwHz2uxKbYkmVR_vVZixD4fw>
    <xmx:JpAaa5v9PgPNdUiTAzKHrX5AC1oE3n8S3mq567F2pDY1BcKevi9Jng>
    <xmx:JpAaa8HvIwqOtLnp34sjOUwEOzUFAgk5pyOE0NW2C6pDPm18-wDiqg>
    <xmx:JpAaa3LphxI2eZSemIphV-fOmu9asZOpukkdsT_9vqdBanCQdsFRvZ29>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:30 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:13 +0000
Subject: [PATCH 09/10] oeqa/selftest: checklayer: Test common checks with
 bad layers
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-9-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=10781;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=Kg4HZzmem8IT4uCAmflpe7YWd/slsHfgYA+B+QOEch4=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGMAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEgAAAAfElS9uGOjGduOPkb2wJuwHo/ginvbzX//otaWvIREKAAAACEAycgOe74O7fTHNY
 mnUNydHAkZ0CEK9CyyRCyepPehJQQ=
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252514

Add tests covering:
- an empty layer
- a layer with a recipe which doesn't parse
- a layer whose layervars.conf doesn't parse
- a bad software layer

Between them these make each common test case except
test_show_environment fail, and cover every way test_readme and
test_patches_upstream_status can fail.

Check the status of each yocto-check-layer test case run. Where a test
case can fail for multiple reasons, check that its failure report names
the expected file, recipe or task. Deliberately avoid checking the
wording of failure messages so that we can continue to improve the user
experience without having to re-write all the test cases.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/lib/oeqa/selftest/cases/checklayer.py | 170 +++++++++++++++++++++++++++++
 1 file changed, 170 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/checklayer.py b/meta/lib/oeqa/selftest/cases/checklayer.py
index 7f1919da18cd..32e4e6caa35c 100644
--- a/meta/lib/oeqa/selftest/cases/checklayer.py
+++ b/meta/lib/oeqa/selftest/cases/checklayer.py
@@ -11,6 +11,15 @@ import tempfile
 from oeqa.selftest.case import OESelftestTestCase
 from oeqa.utils.commands import runCmd, get_bb_var
 
+LICENSE_MIT = """\
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+"""
+
+GOOD_SECURITY = """\
+Report security issues to the maintainer.
+"""
+
 
 class CheckLayerResult:
     def __init__(self, result):
@@ -105,6 +114,25 @@ class CheckLayerTests(OESelftestTestCase):
         for e in expected:
             self.assertIn(e, result.output)
 
+    def run_check_layer_tests(self, layer, tests):
+        """Run the given yocto-check-layer test cases on layer"""
+        return self.run_check_layer(layer, '--run-tests %s' % ' '.join(tests))
+
+    def assertCheckFailed(self, result, test, *expected):
+        """
+        Check that a yocto-check-layer test case failed, and that its failure
+        report includes each of the expected strings.
+        """
+        self.assertIn(result.statuses.get(test), ('FAIL', 'ERROR'),
+                      msg='%s did not fail:\n%s' % (test, result.output))
+        report = result.reports.get(test, '')
+        for e in expected:
+            self.assertIn(e, report, msg='%s failure did not report "%s":\n%s' % (test, e, report))
+
+    def assertCheckPassed(self, result, test):
+        self.assertEqual(result.statuses.get(test), 'ok',
+                         msg='%s did not pass:\n%s' % (test, result.output))
+
     def test_empty_directory(self):
         """An empty directory is not detected as a layer at all"""
         layer = self.create_layer('meta-empty-dir', {})
@@ -147,3 +175,145 @@ class CheckLayerTests(OESelftestTestCase):
         # results from the invalid layer.
         result = self.run_check_layer('%s %s' % (invalid, valid), '--run-tests distro')
         self.assertNotEqual(result.status, 0, msg=result.output)
+
+    def test_empty_layer(self):
+        """A layer with an empty layer.conf and no other content"""
+        layer = self.create_layer('meta-empty', {'conf/layer.conf': ''})
+        result = self.run_check_layer_tests(layer, [
+            'common.CommonCheckLayer.test_layername',
+            'common.CommonCheckLayer.test_layerseries_compat',
+            'common.CommonCheckLayer.test_readme',
+            'common.CommonCheckLayer.test_security',
+            'common.CommonCheckLayer.test_parse',
+        ])
+        self.assertNotEqual(result.status, 0, msg=result.output)
+        self.assertCheckFailed(result, 'test_layername')
+        self.assertCheckFailed(result, 'test_layerseries_compat')
+        self.assertCheckFailed(result, 'test_readme')
+        self.assertCheckFailed(result, 'test_security')
+        # bitbake should fail to parse a layer without LAYERNAME
+        self.assertCheckFailed(result, 'test_parse', os.path.realpath(layer))
+
+    def test_recipe_parse_error(self):
+        """A layer with a recipe that fails to parse"""
+        layer = self.create_layer('meta-bad-parse', {
+            'conf/layer.conf': self.layer_conf('bad-parse'),
+            # Give the readme file maintainer and patch info, but no email address
+            'README': 'Maintainer: Check Layer\n\nSend patches to the maintainer.\n',
+            'SECURITY.md': GOOD_SECURITY,
+            'recipes-bad/bad-parse/bad-parse.bb': LICENSE_MIT +
+                'this line is not valid bitbake syntax\n',
+        })
+        result = self.run_check_layer_tests(layer, [
+            'common.CommonCheckLayer.test_parse',
+            'common.CommonCheckLayer.test_show_environment',
+            'common.CommonCheckLayer.test_world',
+            'common.CommonCheckLayer.test_world_inherit_class',
+            'common.CommonCheckLayer.test_signatures',
+            'common.CommonCheckLayer.test_readme',
+        ])
+        self.assertNotEqual(result.status, 0, msg=result.output)
+        self.assertCheckFailed(result, 'test_parse', 'bad-parse.bb')
+        self.assertCheckFailed(result, 'test_world', 'bad-parse.bb')
+        self.assertCheckFailed(result, 'test_world_inherit_class', 'bad-parse.bb')
+        self.assertCheckFailed(result, 'test_signatures', 'bad-parse.bb')
+        self.assertCheckFailed(result, 'test_readme')
+
+        # The configuration is valid, so test_show_environment should still
+        # pass.
+        self.assertCheckPassed(result, 'test_show_environment')
+
+    def test_layervars_parse_error(self):
+        """A layer whose layervars.conf can't be parsed"""
+        layer = self.create_layer('meta-bad-layervars', {
+            'conf/layer.conf': self.layer_conf('bad-layervars'),
+            'conf/layervars.conf': 'this line is not valid bitbake syntax\n',
+            'README': '',
+            'SECURITY.md': '',
+            # layervars.conf is only parsed with the layer's own recipes
+            'recipes-bad/bad-layervars/bad-layervars.bb': LICENSE_MIT +
+                'INHIBIT_DEFAULT_DEPS = "1"\n',
+        })
+        result = self.run_check_layer_tests(layer, [
+            'common.CommonCheckLayer.test_show_environment',
+            'common.CommonCheckLayer.test_parse',
+            'common.CommonCheckLayer.test_readme',
+            'common.CommonCheckLayer.test_security',
+        ])
+        self.assertNotEqual(result.status, 0, msg=result.output)
+        self.assertCheckFailed(result, 'test_parse', 'meta-bad-layervars/conf/layervars.conf')
+        self.assertCheckFailed(result, 'test_readme')
+        self.assertCheckFailed(result, 'test_security')
+
+        # The global configuration doesn't include the bad layervars.conf, so
+        # test_show_environment should still pass.
+        self.assertCheckPassed(result, 'test_show_environment')
+
+    def test_bad_software_layer(self):
+        """A software layer with recipes that break the common checks"""
+        layer = self.create_layer('meta-bad-software', {
+            # Changes the provider for every recipe depending on it
+            'conf/layer.conf': self.layer_conf('bad-software') +
+                'PREFERRED_PROVIDER_python3-sphinx-native = "bad-software-sphinx-native"\n',
+            # Readme file contains patch info and email address, but no maintainer info
+            'README': 'Send patches to <check-layer@example.com>.\n',
+            # No SECURITY.md
+            'recipes-bad/bad-software-qa/bad-software-qa.bb': LICENSE_MIT +
+                'INHIBIT_DEFAULT_DEPS = "1"\n'
+                'INSANE_SKIP:${PN} = "installed-vs-shipped"\n',
+            'recipes-bad/bad-software-qa/files/0001-no-upstream-status.patch':
+                'Subject: [PATCH] A patch without upstream status\n'
+                '\n'
+                '--- a/file\n'
+                '+++ b/file\n'
+                '@@ -1 +1 @@\n'
+                '-a\n'
+                '+b\n',
+            'recipes-bad/bad-software-qa/files/0002-malformed-upstream-status.patch':
+                'Subject: [PATCH] A patch with a malformed upstream status\n'
+                '\n'
+                'Upstream-Status: Not-a-status\n'
+                '\n'
+                '--- a/file\n'
+                '+++ b/file\n'
+                '@@ -1 +1 @@\n'
+                '-a\n'
+                '+b\n',
+            'recipes-bad/bad-software-network/bad-software-network.bb': LICENSE_MIT +
+                'INHIBIT_DEFAULT_DEPS = "1"\n'
+                'do_compile[network] = "1"\n',
+            'recipes-bad/bad-software-depends/bad-software-depends.bb': LICENSE_MIT +
+                'INHIBIT_DEFAULT_DEPS = "1"\n'
+                'DEPENDS = "bad-software-missing-dependency"\n',
+            'recipes-bad/bad-software-sphinx/bad-software-sphinx-native.bb': LICENSE_MIT +
+                'INHIBIT_DEFAULT_DEPS = "1"\n'
+                'PROVIDES = "python3-sphinx-native"\n'
+                'inherit native\n',
+            'recipes-bad/less/less_%.bbappend':
+                'do_install:append() {\n'
+                '    install -d ${D}${datadir}/bad-software\n'
+                '}\n',
+        })
+        result = self.run_check_layer_tests(layer, [
+            'common.CommonCheckLayer.test_readme',
+            'common.CommonCheckLayer.test_security',
+            'common.CommonCheckLayer.test_patches_upstream_status',
+            'common.CommonCheckLayer.test_world',
+            'common.CommonCheckLayer.test_world_inherit_class',
+            'common.CommonCheckLayer.test_signatures',
+        ])
+        self.assertNotEqual(result.status, 0, msg=result.output)
+        self.assertCheckFailed(result, 'test_readme')
+        self.assertCheckFailed(result, 'test_security')
+        self.assertCheckFailed(result, 'test_patches_upstream_status',
+                               '0001-no-upstream-status.patch',
+                               '0002-malformed-upstream-status.patch')
+        self.assertCheckFailed(result, 'test_world', 'bad-software-missing-dependency')
+        self.assertCheckFailed(result, 'test_world_inherit_class',
+                               'bad-software-qa', 'bad-software-network')
+
+        # less: Signature will change due to bbappend.
+        # mmc-utils: Signature will change due to new provider of
+        # python3-sphinx-native and PREFERRED_PROVIDER setting in layer.conf.
+        self.assertCheckFailed(result, 'test_signatures',
+                               'less:do_install', 'mmc-utils:do_prepare_recipe_sysroot')

-- 
2.56.1

