Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18870.1796902950957886272
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=ROH2nIH3;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=YiL67EoJ;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.152, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 42A7C14001BC
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 06:42:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902950;
	 x=1796989350; bh=+tGO4kmjHsuFiqUmzajC7yhvUyXaKVJ8wr6wTe02fxg=; b=
	ROH2nIH3hAQdD9TtMommcLFeSWWNMzBh0cXSH5ZlAcZ88mlcgkpD0ZW3OjcA0XXr
	pfG4MqfFYA7Jud0Uv7+uip1yDqVaGHYmCKSwm9zG02IwtyWwr0WwpQF2g8qhNbKy
	cDbAZPCV8eenga8kK7SCzFPaBbXrvJyVmVzwSwZhL7sYlq/2Ec6Yyb4ztNkWW3rL
	kjJs4xFqvA6Dmv/bOcrPHEOaX2vuWbJvolM89jKuBNO0ncm10Rl+HfqbtPK0obxR
	qssnDPGBfiZd8VZU1W7vmiuMypi6W9eJb54Oz4ptNwOkkKdpth3HCvc3AiUwZzRL
	a9HMq71KdvwoV+1iW5quIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902950; x=
	1796989350; bh=+tGO4kmjHsuFiqUmzajC7yhvUyXaKVJ8wr6wTe02fxg=; b=Y
	iL67EoJhjjCU9ZLguf9Xv7Aupe+df0/8yXj78Y6DqrmpuPftqKvRcL0Yap9QCQ/I
	PDduJ2lLfTU9NDLQWW7sAxXTaJoGSwYNsdFnRqup5C94una+VM52zinGGPP0R9t5
	xJKismJpsHXHY+HEOlx3n1qaoI8Q+ZATwD1J5Y0jPOUrr9WImIjsOYpgvdSCl2Vv
	4rdqjwvR2SlAojPf0zY5sz2pbuXpB7vY0Smo7NF6j71J288v2jtg+E2IlKLf63LI
	llznmWpb6SZTyfFqy7I6jTRPKkzGTf8B1cS0+Q2lsGDlivyUmRey5n57sybsDFxE
	zjahsexzS+a2r523gx7OQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902950; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:STRqKPAnpNdQ4Rnf/N3+LJlS89qAuqWCizW03QS3YNC6naI
	oRFGRSyp2WZbEOEkv73h4QN8be+j3/xB1Ln1Fl516Shui7COJDnTYiRRJZHPM7Jj
	a7rGoJOi4KLBDZ3XpX6rmsJqDBDvwIvUnlLJuB6jrgWdiRr+vFy7b4pT2B8lh2XY
	S7RgONYYpKF68UKyrO235PxFNaCcL5ZMXJOPfCcGS0yWyCN5T/liWVZ4sY1fbzcY
	OH6cGprlhlqFTni1K8VHWkF5/CB5+aU4u9Aod1A0VdBmR1JrKr21dpLpdTl6oSMi
	DmueP069t6IbtRmluJrEEL36uMwk5/APjxLFdqw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Ug6keXLDTTO40LmshrqVAuRof6U3yjKWWLuZqwxrGV0=:zvCfsAaLPPnHa6BCyZkofVwQpktjlO3WRWVIS9/p9bo=;
X-ME-Sender: <xms:JpAaa8DqVMvETaFoWf7UkRA5Zisn4h0U4ooBXj720Id3QyisE-IpyA>
    <xme:JpAaa0gTpJ_rtjXBC_58gsKaZbR3BSd177trkBMAIldx6X2W63fDnz9dF39db1VeJ
    7eRVE7cya4TPlzrjVUxIn0byGPEtOEL_ty8lcjdvobjJf892Jx7j2k>
X-ME-Received: <xmr:JpAaa9Pb18w3XT4Pp0rUpbrB8mED00ldv9fNPUAkZIdX35fQyhCPhW_xr8HrkssGnIJzfFTNdLQM4FgPTO5CLeTqxi0g4Qd00tvcLn2y>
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
X-ME-Proxy: <xmx:JpAaa95zxu_yHbQHUdw2CgyiwEJMUNTk18-D-KGD-v7Q8DlGvGDluA>
    <xmx:JpAaaz1HB6JAQwzi-Y5JSQkTivtDdSRLdx9KODbAnoej2IaiH_PhkQ>
    <xmx:JpAaa2YO7rZlWDMro2AXYnsibuGvNERqO8Agv2ihssXgsBeLkC7Tdg>
    <xmx:JpAaazB46Fl-A2mv81vk2yhcoO9pCS_ehvr09Y6f6vCnGIQmkgBp_w>
    <xmx:JpAaawnyym3i5OxfsSvfPWJSruMZstbbUB-YagYTfUffKjV6aswMt-V6>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:29 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:12 +0000
Subject: [PATCH 08/10] oeqa/selftest: checklayer: Add initial tests for
 yocto-check-layer
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-8-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=7295;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=zvCfsAaLPPnHa6BCyZkofVwQpktjlO3WRWVIS9/p9bo=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGUAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEoAAAAhANB+L4V5tJz4GiS6JPH3MXp1MS77wpTAAoKdYYRJyCHlAAAAIQDjKFKENFDgG1
 0WT+OYPUDt9Ixlq1sVqlwU/G6E+KK+RA==
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252513

yocto-check-layer is regularly run against real layers, so we know it
passes for good layers. We should also confirm that it fails for bad
layers. So, add a selftest framework which generates deliberately bad
layers at runtime and runs yocto-check-layer on them.

Start with the failures which happen before any layer test cases run,
checking that yocto-check-layer exits non-zero for each of them.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/lib/oeqa/selftest/cases/checklayer.py | 149 +++++++++++++++++++++++++++++
 1 file changed, 149 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/checklayer.py b/meta/lib/oeqa/selftest/cases/checklayer.py
new file mode 100644
index 000000000000..7f1919da18cd
--- /dev/null
+++ b/meta/lib/oeqa/selftest/cases/checklayer.py
@@ -0,0 +1,149 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+import os
+import re
+import tempfile
+
+from oeqa.selftest.case import OESelftestTestCase
+from oeqa.utils.commands import runCmd, get_bb_var
+
+
+class CheckLayerResult:
+    def __init__(self, result):
+        self.status = result.status
+        self.output = result.output
+        self.statuses = {}
+        self.reports = {}
+
+        # The test name and its status are logged on separate lines, possibly
+        # with bitbake output in between, so pair each status with the most
+        # recently started test.
+        current = None
+        for line in self.output.splitlines():
+            m = re.search(r'\b(test_\w+) \([\w.]+\)$', line)
+            if m:
+                current = m.group(1)
+                continue
+            m = re.search(r'^INFO:\s+\.\.\. (ok|FAIL|ERROR|skipped)\b', line)
+            if m and current:
+                self.statuses[current] = m.group(1)
+                current = None
+
+        # Each failure is reported after all the tests have run, from a
+        # "FAIL: test_x (...)" or "ERROR: test_x (...)" line up to the next
+        # report, separator or the final count of tests run.
+        report = None
+        for line in self.output.splitlines():
+            m = re.search(r'^INFO: (?:FAIL|ERROR): (test_\w+) \(', line)
+            if m:
+                report = self.reports.setdefault(m.group(1), [])
+                continue
+            if re.search(r'^INFO: (?:Ran |={20,}$)', line):
+                report = None
+            elif report is not None:
+                report.append(line)
+        self.reports = {test: '\n'.join(lines) for test, lines in self.reports.items()}
+
+
+class CheckLayerTests(OESelftestTestCase):
+    """
+    Selftests for yocto-check-layer: Each test creates one or more deliberately
+    bad layers and checks that yocto-check-layer reports the problem(s).
+    """
+
+    @classmethod
+    def setUpClass(cls):
+        super().setUpClass()
+        cls.layerseries = get_bb_var('LAYERSERIES_CORENAMES')
+
+    def setUpLocal(self):
+        super().setUpLocal()
+        self.layersdir = tempfile.mkdtemp(prefix='checklayer-', dir=self.builddir)
+        self.track_for_cleanup(self.layersdir)
+
+        # Give the layers their own git repository so that files at the top
+        # of any repository containing the build directory (such as
+        # SECURITY.md in oe-core) are not found by test_security.
+        runCmd(['git', 'init', '--quiet', self.layersdir])
+
+    def layer_conf(self, layername):
+        return ('LAYERNAME = "%s"\n'
+                'LAYERSERIES_COMPAT = "%s"\n'
+                'LAYERDEPENDS = "oe-core"\n') % (layername, self.layerseries)
+
+    def create_layer(self, name, files):
+        """
+        Create a layer directory called `name` containing `files` (a dict
+        mapping relative paths to the content they will contain).
+        """
+        path = os.path.join(self.layersdir, name)
+        os.makedirs(path)
+        for relpath, content in files.items():
+            filepath = os.path.join(path, relpath)
+            os.makedirs(os.path.dirname(filepath), exist_ok=True)
+            with open(filepath, 'w') as f:
+                f.write(content)
+        return path
+
+    def run_check_layer(self, layer, args=''):
+        """Run yocto-check-layer on `layer`, returning a CheckLayerResult"""
+        # The layer goes before additional args, as options like --run-tests take a list
+        cmd = 'yocto-check-layer --no-auto %s %s' % (layer, args)
+        return CheckLayerResult(runCmd(cmd, ignore_status=True))
+
+    def assertFailedBeforeTests(self, result, *expected):
+        """
+        Check that yocto-check-layer failed before running any test cases,
+        reporting each of the expected strings.
+        """
+        self.assertNotEqual(result.status, 0, msg=result.output)
+        self.assertFalse(result.statuses, msg='Test cases were run:\n%s' % result.output)
+        for e in expected:
+            self.assertIn(e, result.output)
+
+    def test_empty_directory(self):
+        """An empty directory is not detected as a layer at all"""
+        layer = self.create_layer('meta-empty-dir', {})
+        result = self.run_check_layer(layer)
+        self.assertFailedBeforeTests(result)
+
+    def test_missing_layer_conf(self):
+        """A layer with a conf directory but no layer.conf is invalid"""
+        layer = self.create_layer('meta-no-layer-conf', {'conf/README': ''})
+        result = self.run_check_layer(layer)
+        self.assertFailedBeforeTests(result)
+
+    def test_layer_conf_parse_error(self):
+        """A layer whose layer.conf can't be parsed"""
+        layer = self.create_layer('meta-bad-layer-conf', {
+            'conf/layer.conf': 'this line is not valid bitbake syntax\n',
+        })
+        result = self.run_check_layer(layer)
+        self.assertFailedBeforeTests(result, os.path.realpath(layer))
+
+    def test_duplicate_layername(self):
+        """Two layers with the same LAYERNAME can't be used together"""
+        layer_a = self.create_layer('meta-duplicate-a', {
+            'conf/layer.conf': self.layer_conf('duplicate'),
+        })
+        layer_b = self.create_layer('meta-duplicate-b', {
+            'conf/layer.conf': self.layer_conf('duplicate'),
+        })
+        result = self.run_check_layer('%s %s' % (layer_a, layer_b))
+        self.assertFailedBeforeTests(result, os.path.realpath(layer_a), os.path.realpath(layer_b))
+
+    def test_duplicate_directory_name(self):
+        """Layers with the same directory name each get their own result"""
+        invalid = self.create_layer('a/meta-same-name', {'conf/README': ''})
+        valid = self.create_layer('b/meta-same-name', {
+            'conf/layer.conf': self.layer_conf('same-name'),
+        })
+        # The valid layer passes as it isn't a distro layer, so all of the
+        # distro test cases are skipped. Its results must not shadow the
+        # results from the invalid layer.
+        result = self.run_check_layer('%s %s' % (invalid, valid), '--run-tests distro')
+        self.assertNotEqual(result.status, 0, msg=result.output)

-- 
2.56.1

