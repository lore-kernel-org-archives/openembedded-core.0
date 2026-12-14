Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77677.1797261974898036683
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:26:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=a5z9OnlF;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=UDjjzMeM;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjuFb2297322
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=p6qSq0b//wK
	5UUTRMSLfUuz6EkM1BGOEkezNedaaTY0=; b=a5z9OnlFu4y6QE3QFEavT4C+4yr
	hQg7oosI1whFRWi4kV8fuuo91kSWRFZrdpSswXwdOINbxhH6aVVuRnNTLxhLVNYr
	alC05DxZEFfxeTNNL4eV0SREZ0MXzwQINge1KVaMVpVOUYoZjraDWkUPu1+v3fG4
	OgNzy2myWHGHKrc+vYLT3IW47HT6uUFweMicgLY0YH7JIn4IkL+Kwvu6WcJHVlzq
	DoXe0A7yoVyIG366OSQmoh0NiANHMbydqFk1w2ASxYwNMv9PuBGTEjvFYTqAmbWT
	pUrP77YRGTxHlia5nvu6543Z7R+DSp+bP4XjU5YKYrZA+NEx9ObOiqBGT6Q==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9db2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:13 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99c47fe8cacso2851705241.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261973; x=1797866773; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6qSq0b//wK5UUTRMSLfUuz6EkM1BGOEkezNedaaTY0=;
        b=UDjjzMeM8p99EEWSKQu4v4/xbvZ6GNBSSZbs5//ME5tCC/g83ZQtNi+ZqGUVlK+Nqf
         CZU2wF67kPN/UyO2eOG5Ox9u3UXRhAxqiS7Z+6Koya75yLo8ff1dwDlqHalD5dDryWlj
         8ykKekJe+7iJpIpApKI1mb/v3/IVX5CD2HPp0XlS1As7Wp3Z7JK05sVXhgv17tBtYbsl
         YDZqnKSKyUi7smzuHpzhh/tw3GhEccNXJHnT9VLzDnY/ItTI91HbCoiNWE6FjidJySMj
         itOBaPkvfafDgWYrvF0MkpzWFHK5BWl+1hj/EAhK/KRPfxpraHBmPrtEIfkV3VmHtpQ8
         Fz2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261973; x=1797866773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6qSq0b//wK5UUTRMSLfUuz6EkM1BGOEkezNedaaTY0=;
        b=lk/mKz0FY1j7rka21jC0htFzP0zFx4paOfR91RbdAQdQD3+Za4atYu65k2tY63LXsu
         UtIYnY7rwjvWggoxQsDXnFlSlDsQ+khzs+17ApMWqsfM9H1hymVyJ2UTlT3ZQ5RTjiO0
         aPSkUQir9FWf5/oAishUMibIuZn92q7SUydI4cczYfdtVpyVrdJ51WfvhqXpCJUMaM4z
         Y+OZCLFr+J6GwI8jcn2YPleIJ6BDZsFvoODRq7PbWqkXy0yddXc15gQJaUaicmatQww4
         grLjrL30jNHX+h7wAyHG8jEiym9GzagJ+j7ICRVqOkjzaRcMdEk866rUxXkkfl8cIv4F
         YhQQ==
X-Gm-Message-State: AB4q+uHzsXlTXYxvJFnN64hfgQ6tlqgkuIQ+sOX96WkfH4/iP5SHyLXi
	sFhKXD76zd8O2JHAiQ/OfK0zjK7Wj5V7g7mmWSXKyQmAkW2ok/AaMMQWVqFV0XP5RX2W2gZ5kfv
	glSoVn/p4cEeZ3MEQz+2pxxYISOm9CyBo0toEEU/xpQNYibZ41wNkK5hd71E4bqModK154+Q4zv
	k8nMU2M6Hr/JB2sXe8Isbb
X-Gm-Gg: AZFdTZfJZzzD8bmixIoOYcSB52hGt4VBBkTi+RnJP7BRJpoLqbOSLbFZ2AtYvSsezb4
	cWz0g8OaUZ+V8hPHXoRoqpVNZRkw4Mf5u908tCafq2bKkknSbsEnJMkpbarZpT3CN28Dsvporhz
	cQShlUmxwBbDtKgGADDrPWSTRmYcivtTH5V98JqDt4zYssMnWLm0vaYSHpeLi/a+8VSwGsxgMj0
	C+s3qh7lEZyRxlqVX2K3A/GdoAKBXpmg77nWPeG5sJRoyktds4ejrKLhn8g2vQ5hIR2JPW8VJ98
	oV95XeB4sgGXvlIvUwhQGpLgmZtz7uT/e1QAVAD6Hh/Q/bTaRcCylJ4+xK8VMjAaDMW2MvQ4aas
	E9TrhWFQ6k19dQN7wa34IU9EfTJtm7FsuDaIDgwzhXVwBlHowdQydNyu7gCHvYca5v71UPHPS
X-Received: by 2002:a05:6122:1d8f:b0:5f0:452a:79ef with SMTP id 71dfb90a1353d-5f17ea8ec89mr4206248e0c.7.1797261971481;
        Mon, 14 Dec 2026 07:26:11 -0800 (PST)
X-Received: by 2002:a05:6122:1d8f:b0:5f0:452a:79ef with SMTP id 71dfb90a1353d-5f17ea8ec89mr4206211e0c.7.1797261970732;
        Mon, 14 Dec 2026 07:26:10 -0800 (PST)
Received: from toster.lan ([185.228.162.89])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm10975627f8f.27.2026.12.14.07.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:26:09 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Otavio Salvador <otavio@ossystems.com.br>,
        Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
        Paul Barker <paul@pbarker.dev>,
        Richard Purdie <richard.purdie@linuxfoundation.org>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [wrynose][PATCH 5/5] checklayer: Share each world signature dump between the tests needing it
Date: Mon, 14 Dec 2026 15:26:00 +0000
Message-ID: <20261214152600.2536-5-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152600.2536-1-jose.quaresma@oss.qualcomm.com>
References: <20261214152600.2536-1-jose.quaresma@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX7S5xcJYE2yfo
 vJcgchHtCRTHZCeyNjgsNNh2xOiNLlCpQoDp3scoSJV/bC3Seu1BjfU0oBSfQmsMwH+KzvoOvH3
 sqB8ksbayullrGzje0ca+WnbwZX3M8OMJCEl5yRuBbMAkqzJERUbZS8zB2WEQLqwxUOeK8/JAfl
 01Os7OHj8w+MhegB8RD+ktteWk86okJLX1ccQJrVRVW3fmlI2H2V0l7GDD4cvlFmhb4UUrwOMcg
 a37NaN7o6ZFdEDkFe7NHtmoDhQyDbn1nCGyCIIGWetm8Gg6GR/X0f+ecwg2mJs8HYT+IhtWl6Ng
 EpoMT2fSZXWfWldFipf+HDZC/i8k9NU3wur9HDLAerDGV+KzTScXSl3WVpj369gwwrjbh/vTjBK
 sC9bMX5iAEulrMltruQF7tSnDJ3yhYkXLZgyE1ZCpEksMoCk6/kSgYYILo+0kYRO30vMk68bFql
 7NslMras1jDBw8UAUjg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b200a95 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=lcQ8hDyUdvDxvO85RFQ6JQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=alK4_DS-AAAA:8
 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=2V6DY6BgAAAA:8 a=TaT9bM_6USgai8DJsUMA:9
 a=TOPH6uDL9cOC6tEoww4z:22 a=rOCknGvZllDBBwZ8Yz5I:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=ldqKKs2zR4t-S6fqr-1n:22
X-Proofpoint-ORIG-GUID: e1DDhvDNU3dakfvAx9qgbxKqjJ4zGAPt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX6rbtEyhoSo6I
 Lb86pnhz6XMdow/4Hl1ldXp4fT6gYbkafNiR6spu/Pcux6xn2ON++Usy0pZlsJBgaYK1JpvCWoe
 IyLjLoqH88QKekqmuDWLW+38gm7Wh4A=
X-Proofpoint-GUID: e1DDhvDNU3dakfvAx9qgbxKqjJ4zGAPt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140061
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252845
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

