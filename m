Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18476.1796656355611396121
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:12:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=doxCfd7W;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Ipo+yZlQ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQCEk2404906
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 15:12:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=p6qSq0b//wK
	5UUTRMSLfUuz6EkM1BGOEkezNedaaTY0=; b=doxCfd7WagY1Odiey/+3s4wRqkl
	9E+6qTpAA3rcuVeJpM16xmMvd5Bzkm/RtI/4CHh38hECtMOp3OGGVBzoN8XIJzIY
	+ElekrvlEVbTqUHXmK9dyodw4MKzbSIoYzhOV8K3BT729LlIoLj6RaEeIuTgMErA
	Z4IRYo85aA6RGMueCwi9UnN57SSz77GB94g48vAeEDjpynBlBMifMCRiqPhCjIYb
	VtZeLLSPtsfHO8pGZ9cTzPStU7MRFoiQ2h6KjvvdizCyiHGZd7Yk4WHaNcar1SVT
	F0YOy6XGOwT9fGzF2puHT8f6dTFCj4vvexcYMnDLglu4Ro9gZfUNLzp/F5w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0tc6v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:12:34 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso508965137.3
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 07:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656354; x=1797261154; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6qSq0b//wK5UUTRMSLfUuz6EkM1BGOEkezNedaaTY0=;
        b=Ipo+yZlQOMEslCI7MjOjV231eGsW9gBINe4pRTaZQ2qqQLzx9tgsTu8S6LwDjq+LeC
         l4gKn22pZ8nxEdQw+R3//l5z6PihybKAxOKyhWm89s/W/xD8MnSGRvIGtMA6okg+hOZt
         qmsOutTcOQSeaQNA4gpIpwq2eXZ3+pm0+2d60lX3h9FS8X3G3dHsS2voxM0710Vk3axD
         S0y9hZaTejC4vsaYgBO0O5C9x3/AnJOhli/Rl6Ode9sG27m0ad8mUGJ1mWWQ6ivQIN7w
         j5Oik1PNh/X++ea25iHD2Psj3BVceKHyXflb/fcsCl3MGqMrZW4t7RQ8PbnevJkWRBBt
         ZLOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656354; x=1797261154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6qSq0b//wK5UUTRMSLfUuz6EkM1BGOEkezNedaaTY0=;
        b=SDEGrMOzcjA9WIqqKsJnEMmopqqoIZ0MTkv11dmmXc2z3ubxqSvuRhgKmntk1dWs8/
         aRw9jTHTrQaHpBxBeDYfZj0AcOQAiViGpiMtMkvIMUYtwMAX+UiVAwMDzJV2MSoOAz5F
         /jxTmUcWCJkzDmhUZkbnaWn4MEL95odMVbS8gx8UDMzV+uC9elaC3f3C3a1M0kIn/DlH
         +BLvxt3dGUZ3JyoX7KKv1sazIY23iFPYgdfV/J5UHnC9Qt3Ba594UnQwmVQM57wgyTiW
         azFb236ndtMzxXnRiZC5owkDmVlAePHaAFeuQFjKQqoT1Dy2hKDHPYpkA4o/p9zTMC5T
         KuYA==
X-Gm-Message-State: AB4q+uGgdlOjsWh3MlLYIr+Haxx+3Rt192rLW6/TgwFg57wCTBZGZ1qu
	Zcw9PlbSsmweN3G8eZGuzk0w39D04sagxX2garv11YSH9WK1sIL33xoTEeVcwVvYcObX9zBz2J9
	MpC5Gp3NQMQoQsvNtpfnCWMXzc4PFda6WzFbsdcLNdreJuOEaqAceRSasAiMhVhty5Xqx6ftb5v
	C7Hxj6V/0RzyvUT6XEcw==
X-Gm-Gg: AZFdTZfmE0byeccgBFGVLz/9FIfe/t1sGH1SAlUyh1FT6hLR+ZBZzxcglV2VcWzVbep
	x5V4l6fcz3/s/vT4EZVHOb/zkkibAUAjo9fh7AB8TuCmZ7TeJ7MC85H2yL0PGB5t7lQF+1+ueaI
	1wnuPFiVsOeWHx4gh2nj4kUMD2fBdZd+xoVs2tctBR51SWUMRi4+ReAo6mWTiXJjpp6TPWDlSpT
	Nf/7PdCeXS56NBvfnaadeKeyGI9/3DiwiTUrkJDZjrnijAtvtkGyDbofNozosiiRjLZ26D1eJL0
	NjpGFrlO84IhlXgdIUMwPxU2dr79Iewj6i8BKMYf7mjbm3fIuxWE3vTEQvGgPgiCgSdE8pjd8RK
	plMoNAFG8QknmlY3I1a/2Vs/AVOB557GyMQxf4NF9fTCqOiWmE5wUkLS/9g==
X-Received: by 2002:a05:6102:6447:b0:7d6:48c4:ed56 with SMTP id ada2fe7eead31-7daec7857c4mr8608995137.6.1796656353489;
        Mon, 07 Dec 2026 07:12:33 -0800 (PST)
X-Received: by 2002:a05:6102:6447:b0:7d6:48c4:ed56 with SMTP id ada2fe7eead31-7daec7857c4mr8608962137.6.1796656352863;
        Mon, 07 Dec 2026 07:12:32 -0800 (PST)
Received: from toster ([185.228.163.109])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm25590271f8f.59.2026.12.07.07.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:12:32 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Otavio Salvador <otavio@ossystems.com.br>,
        Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
        Paul Barker <paul@pbarker.dev>,
        Richard Purdie <richard.purdie@linuxfoundation.org>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [blacksail][PATCH 4/4] checklayer: Share each world signature dump between the tests needing it
Date: Mon,  7 Dec 2026 15:11:58 +0000
Message-ID: <20261207151158.1782-4-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207151158.1782-1-jose.quaresma@oss.qualcomm.com>
References: <20261207151158.1782-1-jose.quaresma@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX3KdJWx/sT4Lz
 M7uSMXiXgb+o1MgpHdMsKui7NxrbvduQAqZAr194ZzFHA9/SK2bkjQznA102RN8tSgza2Tcsudc
 P4P9eIzIT/pB+x10XGVLRcakSMjkshO2GbL3KbQn7KfMufO3yEvLy75y1w/3HMZOKS6J5nBeYCH
 yW6mfH8XChE8bkjjn2sSKYnuJ2SU3rOKeREbzRiGGYq1FjLwIBcYSTI2FWYuZIwtDd1bFn2aK5a
 4JLkR37Z0PveWfjzL9nmczenJCN9pFcHC2R02dx/qaRxIGj7JZqlK7uH4TKZnR6y6RwBTJIBL8G
 g/AaNGHSe47EGrSql2xjYxLFpC0YWtp1khGYwxQAXl16W1Ry1wJZa4eH7KmVRAt+hLkdcNT1zK3
 QYnSE8P2gvA+7WlZBm9TdQuEKkzxnXzDcJg5RhKWGAC/Fwd3uWTy4G3piV8koAfJxNN5nodRNrW
 CZIFybwPDKFxICLsK/w==
X-Proofpoint-ORIG-GUID: 6N1sqoQe-6_fa0WWN-MLrLFLc5q4YJ46
X-Proofpoint-GUID: 6N1sqoQe-6_fa0WWN-MLrLFLc5q4YJ46
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16cce2 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=lO8KYtsoqCWSPU7+mq+7nA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=alK4_DS-AAAA:8
 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=2V6DY6BgAAAA:8 a=TaT9bM_6USgai8DJsUMA:9
 a=gYDTvv6II1OnSo0itH1n:22 a=rOCknGvZllDBBwZ8Yz5I:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=ldqKKs2zR4t-S6fqr-1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfXyr5DclLexL31
 zC3jUTDctWoOi0bXumaCSzrhdBQDSyMG4nmkC3yuuCIkXXxzSIT6iQ1S/D3IgTnc30NfbWJz7Kv
 lOMpc+pCabhxz9Lxmlep+6oDgtpONhY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:12:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252211
Content-Type: text/plain; charset="utf-8"

From: Otavio Salvador <otavio@ossystems.com.br>

test_signatures and test_world dump the same world signatures, with and
without -k, and so do test_machine_signatures and test_machine_world for
each machine; when the dump succeeds, the second only repeats a world
parse. Make get_signatures() always run bitbake with -k and return the
error along with the signatures, and dump once in setUpClass(): for the
common tests, and per machine for the BSP ones. test_world and
test_machine_world check the stored error, the signature tests use the
stored signatures.

Tested on meta-freescale with two machines: 5 world dumps instead of 8,
same results; a recipe breaking world on one machine fails
test_machine_world for that machine only, now listing all its errors.

Suggested-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
Suggested-by: Paul Barker <paul@pbarker.dev>
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 530be0c29e906a312a61322e73e20309731c4569)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
---
 scripts/lib/checklayer/__init__.py     | 28 +++++++++++++-------------
 scripts/lib/checklayer/cases/bsp.py    | 15 +++++++++-----
 scripts/lib/checklayer/cases/common.py | 20 +++++++++++-------
 scripts/yocto-check-layer              |  4 +++-
 4 files changed, 40 insertions(+), 27 deletions(-)

diff --git a/scripts/lib/checklayer/__init__.py b/scripts/lib/checklayer/__init__.py
index aa19a8e2ae..9d79ae9cd0 100644
--- a/scripts/lib/checklayer/__init__.py
+++ b/scripts/lib/checklayer/__init__.py
@@ -287,7 +287,12 @@ def check_command(error_msg, cmd, cwd=None):
         raise RuntimeError(msg)
     return output
 
-def get_signatures(builddir, failsafe=False, machine=None, extravars=None):
+def get_signatures(builddir, machine=None, extravars=None):
+    '''
+    Returns the world signatures, the tasks of each tune and None, or the
+    error when some recipes failed, with the signatures of the others
+    (None when none were written).
+    '''
     import re
 
     # some recipes needs to be excluded like meta-world-pkgdata
@@ -304,25 +309,20 @@ def get_signatures(builddir, failsafe=False, machine=None, extravars=None):
         cmd += ' '
     if machine:
         cmd += 'MACHINE=%s ' % machine
-    cmd += 'bitbake '
-    if failsafe:
-        cmd += '-k '
-    cmd += '-S lockedsigs world'
+    cmd += 'bitbake -k -S lockedsigs world'
     sigs_file = os.path.join(builddir, 'locked-sigs.inc')
     if os.path.exists(sigs_file):
         os.unlink(sigs_file)
+    error = None
     try:
         check_command('Generating signatures failed. This might be due to some parse error and/or general layer incompatibilities.',
                       cmd, builddir)
     except RuntimeError as ex:
-        if failsafe and os.path.exists(sigs_file):
-            # Ignore the error here. Most likely some recipes active
-            # in a world build lack some dependencies. There is a
-            # separate test_machine_world_build which exposes the
-            # failure.
-            pass
-        else:
-            raise
+        # Most likely some recipes active in a world build lack some
+        # dependencies: the caller decides whether that is fatal.
+        error = str(ex)
+        if not os.path.exists(sigs_file):
+            return (None, None, error)
 
     sig_regex = re.compile(r"^(?P<task>[^:]*:[^:]*):(?P<hash>[^:]*) .$")
     assignment_regex = re.compile(r"^\s*(?P<var>\S+)\s*\+?=")
@@ -362,7 +362,7 @@ def get_signatures(builddir, failsafe=False, machine=None, extravars=None):
     if not sigs:
         raise RuntimeError('Can\'t load signatures from %s' % sigs_file)
 
-    return (sigs, tune2tasks)
+    return (sigs, tune2tasks, error)
 
 def get_depgraph(targets=['world'], failsafe=False):
     '''
diff --git a/scripts/lib/checklayer/cases/bsp.py b/scripts/lib/checklayer/cases/bsp.py
index b76163fb56..6bf04b5b00 100644
--- a/scripts/lib/checklayer/cases/bsp.py
+++ b/scripts/lib/checklayer/cases/bsp.py
@@ -14,6 +14,10 @@ class BSPCheckLayer(OECheckLayerTestCase):
         if self.tc.layer['type'] not in (LayerType.BSP, LayerType.CORE):
             raise unittest.SkipTest("BSPCheckLayer: Layer %s isn't BSP one." %\
                 self.tc.layer['name'])
+        # test_machine_world and test_machine_signatures share one world
+        # dump per machine
+        self.machine_sigs = {machine: get_signatures(self.td['builddir'], machine=machine)
+                             for machine in self.td['machines'] or []}
 
     def test_bsp_defines_machines(self):
         self.assertTrue(self.tc.layer['conf']['machines'], 
@@ -45,10 +49,9 @@ class BSPCheckLayer(OECheckLayerTestCase):
         msg = []
         for machine in self.td['machines']:
             # In contrast to test_machine_signatures() below, errors are fatal here.
-            try:
-                get_signatures(self.td['builddir'], failsafe=False, machine=machine)
-            except RuntimeError as ex:
-                msg.append(str(ex))
+            error = self.machine_sigs[machine][2]
+            if error:
+                msg.append(error)
         if msg:
             msg.insert(0, 'The following machines broke a world build:')
             self.fail('\n'.join(msg))
@@ -80,7 +83,9 @@ class BSPCheckLayer(OECheckLayerTestCase):
         tunes = {}
         # Preserve ordering of machines as chosen by the user.
         for machine in self.td['machines']:
-            curr_sigs, tune2tasks = get_signatures(self.td['builddir'], failsafe=True, machine=machine)
+            curr_sigs, tune2tasks, error = self.machine_sigs[machine]
+            if curr_sigs is None:
+                raise RuntimeError(error)
             # Invert the tune -> [tasks] mapping.
             tasks2tune = {}
             for tune, tasks in tune2tasks.items():
diff --git a/scripts/lib/checklayer/cases/common.py b/scripts/lib/checklayer/cases/common.py
index d20559e163..812bb6e637 100644
--- a/scripts/lib/checklayer/cases/common.py
+++ b/scripts/lib/checklayer/cases/common.py
@@ -11,6 +11,11 @@ from checklayer import get_signatures, LayerType, check_command, compare_signatu
 from checklayer.case import OECheckLayerTestCase
 
 class CommonCheckLayer(OECheckLayerTestCase):
+    @classmethod
+    def setUpClass(cls):
+        # test_world and test_signatures share one world dump
+        cls.world_sigs, _, cls.world_error = get_signatures(cls.td['builddir'])
+
     def test_readme(self):
         """
         Test that the layer contains a valid README file and that is meets
@@ -98,7 +103,8 @@ class CommonCheckLayer(OECheckLayerTestCase):
         are not actually buildable, so here we fail when "bitbake -S none world"
         fails.
         '''
-        get_signatures(self.td['builddir'], failsafe=False)
+        if self.world_error:
+            raise RuntimeError(self.world_error)
 
     def test_world_inherit_class(self):
         '''
@@ -106,10 +112,9 @@ class CommonCheckLayer(OECheckLayerTestCase):
         class, which can do additional per-recipe test cases.
         '''
         msg = []
-        try:
-            get_signatures(self.td['builddir'], failsafe=False, machine=None, extravars='BB_ENV_PASSTHROUGH_ADDITIONS="$BB_ENV_PASSTHROUGH_ADDITIONS INHERIT" INHERIT="yocto-check-layer"')
-        except RuntimeError as ex:
-            msg.append(str(ex))
+        _, _, error = get_signatures(self.td['builddir'], machine=None, extravars='BB_ENV_PASSTHROUGH_ADDITIONS="$BB_ENV_PASSTHROUGH_ADDITIONS INHERIT" INHERIT="yocto-check-layer"')
+        if error:
+            msg.append(error)
         if msg:
             msg.insert(0, 'Layer %s failed additional checks from yocto-check-layer.bbclass\nSee below log for specific recipe parsing errors:\n' % \
                 self.tc.layer['name'])
@@ -135,8 +140,9 @@ class CommonCheckLayer(OECheckLayerTestCase):
             raise unittest.SkipTest("Not testing for signature changes in a software layer %s." \
                      % self.tc.layer['name'])
 
-        curr_sigs, _ = get_signatures(self.td['builddir'], failsafe=True)
-        msg = compare_signatures(self.td['sigs'], curr_sigs)
+        if self.world_sigs is None:
+            raise RuntimeError(self.world_error)
+        msg = compare_signatures(self.td['sigs'], self.world_sigs)
         if msg is not None:
             self.fail('Adding layer %s changed signatures.\n%s' % (self.tc.layer['name'], msg))
 
diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 4017b3a251..9b00bf5b8f 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -223,7 +223,9 @@ def main():
         try:
             # Only test_signatures, a common test, compares against them
             if not args.run_tests or 'common' in [t.split('.')[0] for t in args.run_tests]:
-                td['sigs'], td['tunetasks'] = get_signatures(td['builddir'])
+                td['sigs'], td['tunetasks'], error = get_signatures(td['builddir'])
+                if error:
+                    raise RuntimeError(error)
         except RuntimeError as e:
             logger.info(str(e))
             results[layer['name']] = None
-- 
2.56.1

