Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2374.1796767665215812709
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 14:07:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Tu5+nMCC;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=gsGTYie1;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkD123255927
	for <openembedded-core@lists.openembedded.org>; Tue, 8 Dec 2026 22:07:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qY7CF7zslhY
	xfJSgVou6cljwZy+/B3iGGgQIXK9Kbpc=; b=Tu5+nMCCOLFfrmRjC3zXxw70/Gq
	eR2O+wM4NTkjQuDM1o4HjX89OKBKCJpPTNpnnAczJVGzWu5jYPZBpisaazRfp1uQ
	gDyHjvoj0b5cNIDV4P0+LUJ9Zx7OX/xSSgHWnqyqZ0hWe4yuu9s/6z9VWGcOu6jn
	XuzJfSTs4I7ivvp7XIMM37V91xZa3kRb6WjNR+wbQ1xenACY4IY2KGoTTH3DRBxN
	elWeaMQTmGUrJjrKW9RDV0srmm3VD85fNqmW9dlnGIYQvBvD3OeM2/UhY29Bf3jl
	bEWrXFiahC8mil8nnMKf/jC7fW5AKFp24Vb5FveJZYc3eMNpQit6y1JK5Gw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfpb98s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:07:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f022026e60so2355595ad.0
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 14:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796767663; x=1797372463; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qY7CF7zslhYxfJSgVou6cljwZy+/B3iGGgQIXK9Kbpc=;
        b=gsGTYie1MwNSBzvCJFiC8gaecG0x7nVfAsSLK/gcrc9tocaDTcALoKECD8Zo6jy3rU
         gujVdqg6ilfrcYOUwA16KvX1Md6zbXD92Pu0h9Ek1SZ6ubCaPblxLSUFz4Z6jmo+CrH9
         zJmtPtvRLb8YwTpkd+jEZrIrznzEpTgnsj/IA2vIF0QIFR2BdWs2kqnUpuZUyHVhKYjh
         TKsL4TFzrLIjysYF9WjYD3sSO7iFsnzjeEboLixQtkh6c8qi+5Weo8Jb935Np2vhhJRs
         lj5Hw/eFOOnAhBem/p68dM5j3bbuFMxCDaAhzXEVcvUtno8KACVTiUoiY1oQN+eT3Ojt
         danQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796767663; x=1797372463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qY7CF7zslhYxfJSgVou6cljwZy+/B3iGGgQIXK9Kbpc=;
        b=RDKur8WOzV2eTp6/+PB+dYC9XcdvXbpLc9dv5YX5aWBkuocSVJC7MnAXD6L1Os9zLv
         TAuQ/6PmzT23eyluSF5ZGr57ufCfGkkFlYimv6cY0vR/5mLYZpHIEeHkGQ791S8sVxze
         QM+QWxTIC63YiRHllGXZJs4q4oa0YV1yP/XG03OkQgCE7HQVkmIHal4GyZ7AX1VPNs4O
         eY0uxN0zhZM+5S2Q47hQXPKXdb2nwB3vc2/F7nloCr4OrdSX4VRHVukDKPKtFaRrlFpk
         bw84Weyy+tdZXo429FGzyRYOSt6iUvuERUvMQP6hzxQuuK58Pem5J0u5qha+pMCeZOeu
         Q9Rw==
X-Gm-Message-State: AB4q+uFYMtb1FQJ4AZzjSqGkpTU2Ki7AzKvMJEBF2ojtufBR75H4MKpT
	i3x7yc/m/5aXAGIoe8T5pT5fgjeGv6hvIg/oJpUT1Z9L71NNkja8sPZrrlLX1/eduQRMhUisaiZ
	8vgIE9+A/zT3ckTyl03EIoeF4GSlHUfrBttu63rJtDWT04GvMO8RMQSFms+yd1q+em4xSEyszBX
	jRnv12bbI/9Gho8B1ZPQ==
X-Gm-Gg: AZFdTZdslI5esKL98pzXAd1L8v6TUUshlwEOgPo1QPnKeSFQQ/QMUD2BuOBa1kUiNsv
	MkkyOavh8XDW63m/Fpcu00UyxSYgoa6DIFPTS/q+O7KEjiDk1RoRJSm4cIZ9TD7IikvQOnZbFEh
	76aFV6Q2YAZrbUGjSrmnaOf6RdKj0rP1fWhRcdrxJ5T2EUMP+sbbPeetvmT9qAIH7aHIcBHcGJ2
	sDtr3zC+fM8rMB4wSTNKUSpBHPkVLQCxF5BCchZI2JCEMnQDLIu+onNhx2mK0woWNs3WINBO6uO
	s4GjD2gJ64OAGSAQFWFZ2i8omPflMrT9Z9lsH1/SeDSa2brUg80Uz58xMgZIE0uNmZNEZoGYLZm
	Af0lbssGO1D9mVCP8Qtb8OIjEnqqe6hz3J6oNz8MCIJCbXuNsX4kDqERHJshL214PJnAubllRhH
	NXQbFhTyKlXOMWeQwVBrIAFPQgr+Ft70R/cpttLvl8IeIRrwTLzCBovzwTFCm8HxtDgJ085QSP/
	jAnc1oaLwNOu4Q=
X-Received: by 2002:a17:902:e88b:b0:2ea:238c:4cfd with SMTP id d9443c01a7336-2f3fe7f9636mr34114835ad.25.1796767663352;
        Tue, 08 Dec 2026 14:07:43 -0800 (PST)
X-Received: by 2002:a17:902:e88b:b0:2ea:238c:4cfd with SMTP id d9443c01a7336-2f3fe7f9636mr34114575ad.25.1796767662798;
        Tue, 08 Dec 2026 14:07:42 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c26b4c5sm3036495ad.0.2026.12.08.14.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:07:42 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [PATCH 2/4] oe-selftest: uki: test UKI_DEVICETREE and UKI_HWIDS
Date: Tue,  8 Dec 2026 22:07:28 +0000
Message-ID: <20261208220730.536438-3-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208220730.536438-1-ricardo.salveti@oss.qualcomm.com>
References: <20261208220730.536438-1-ricardo.salveti@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX+4pECbuRtoxF
 xhY/6Aqd0Fec30Yd8TF4uNixS2t53ef62hUXtlwgUbPqooisQd03yvKlmpOGh/MuHXILDRlkzuD
 N0e11KaOgWzlbzV8y7JE00nrKDJw4vo=
X-Proofpoint-GUID: 5OpJkSkQIfppHGc_4udP4oQZn-XFW_v7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfXye/KN8hZrA6a
 rXTBftxjaLNnAmMkdgC8C+6EBoGWHCDSvYYU7YjRlb7t1lDwbF3Ltjuj6RT7S8QMJgzqwJKHq3j
 CM0l6rq4mZDkgmKe0JQjF2Y+jwrooFN/QG5TufFhXVe/ED1we1GkYxrKEcMKMZ1IqzcTR1jp27O
 Wi5K0FdRQKlUPlGOl9VJApeY0Cuo50GGyBFJ1f2JtqF+qdIQ2nY5F+GB/j6QvIH8FRFOfxGgPtp
 ynLh1dm+GfTi1PQj/QNKmyDdpR+Rc0Xk2zPQXfalYF0yDR4OP2NB5u4DvHdBZG08reBiqrW4Cji
 qgrpoiX5YQ5ip656Al//JEjNzegMcMx7p2DtNrI2/HXkS2FFPwSWXr34dXIY05DPh/8IoGZvxfX
 dXT9vZtk2y34BLGP5cjLYEEyZucPzqcKhfFv03Yv7O5K0iCWe3gWnZ2k5zfgddSr7hRlRBsuPk5
 0+R0c3t4OH5vAtcLSpg==
X-Proofpoint-ORIG-GUID: 5OpJkSkQIfppHGc_4udP4oQZn-XFW_v7
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b187fb0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=48l7fj9Vl2tzY56jT1gA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080081
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:07:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252311
Content-Type: text/plain; charset="utf-8"

Check that a single devicetree is embedded as .dtb and that several,
here from the KERNEL_DEVICETREE default, are embedded as .dtbauto in
their order, with the overlays left out in both cases. Check that
UKI_HWIDS embeds the hardware IDs of its directory.

The devicetrees are placeholder files in the deploy directory, where
the class looks for them; ukify does not parse them.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/lib/oeqa/selftest/cases/uki.py | 62 ++++++++++++++++++++++++++++-
 1 file changed, 60 insertions(+), 2 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/uki.py b/meta/lib/oeqa/selftest/cases/uki.py
index ff0e694ddc..8174129dda 100644
--- a/meta/lib/oeqa/selftest/cases/uki.py
+++ b/meta/lib/oeqa/selftest/cases/uki.py
@@ -9,6 +9,7 @@ import hashlib
 import json
 import os
 import subprocess
+import uuid
 
 from oeqa.selftest.case import OESelftestTestCase
 from oeqa.utils.commands import bitbake, runqemu, get_bb_var, get_bb_vars, runCmd
@@ -167,7 +168,7 @@ INITRAMFS_IMAGE:pn-core-image-minimal = "core-image-initramfs-boot"
 UKI_FILENAME = "uki-selftest-%s.efi"
 """ % name + config
 
-    def build_uki(self, name, config=""):
+    def build_uki(self, name, config="", inspect_args=()):
         """Build the UKI with config and return its sections and the image variables"""
         self.write_config(self.uki_config(name, config))
         bitbake('core-image-minimal -c uki')
@@ -178,7 +179,7 @@ UKI_FILENAME = "uki-selftest-%s.efi"
         bindir = bb_vars['STAGING_BINDIR_NATIVE']
         # ukify needs pefile, from the native python
         result = runCmd([os.path.join(bindir, 'nativepython3'), os.path.join(bindir, 'ukify'),
-                         'inspect', uki, '--all', '--json=short'],
+                         'inspect', uki, '--all', '--json=short', *inspect_args],
                         stderr=subprocess.PIPE)
         return json.loads(result.output), bb_vars
 
@@ -190,6 +191,30 @@ UKI_FILENAME = "uki-selftest-%s.efi"
             f.write(content)
         return path
 
+    def devicetree_fixtures(self):
+        """Write two devicetrees and an overlay in the deploy directory, where uki.bbclass looks for them"""
+        deploy_dir = get_bb_var('DEPLOY_DIR_IMAGE')
+        os.makedirs(deploy_dir, exist_ok=True)
+        paths = []
+        for name in ('uki-selftest-a.dtb', 'uki-selftest-b.dtb', 'uki-selftest-c.dtbo'):
+            path = os.path.join(deploy_dir, name)
+            with open(path, 'w') as f:
+                f.write('%s placeholder\n' % name)
+            self.track_for_cleanup(path)
+            paths.append(path)
+        return paths
+
+    def hwids_fixture(self):
+        """Write a directory for UKI_HWIDS and return it with the device it describes"""
+        device = {
+            'type': 'devicetree',
+            'name': 'UKI selftest board',
+            'compatible': 'oe,uki-selftest',
+            'hwids': ['5ef2d13c-6c84-4a91-9a8e-3a3c6e5d1f20'],
+        }
+        self.fixture('hwids/board.json', json.dumps(device))
+        return os.path.join(self.fixtures, 'hwids'), device
+
     @staticmethod
     def sha256(path):
         with open(path, 'rb') as f:
@@ -217,3 +242,36 @@ UKI_FILENAME = "uki-selftest-%s.efi"
         os_release = self.fixture('os-release', content)
         sections, _ = self.build_uki('os-release', 'UKI_OS_RELEASE = "%s"\n' % os_release)
         self.assertEqual(sections['.osrel']['text'], content)
+
+    @skipIfNotArch(['x86_64', 'aarch64'])
+    def test_uki_devicetree(self):
+        """A single devicetree is embedded as .dtb and several as .dtbauto, overlays are left out"""
+        dtb_a, dtb_b, _ = self.devicetree_fixtures()
+
+        # devicetrees are looked up by their base name
+        sections, _ = self.build_uki('devicetree',
+                                     'UKI_DEVICETREE = "vendor/uki-selftest-a.dtb vendor/uki-selftest-c.dtbo"\n')
+        self.assertEqual(sections['.dtb']['sha256'], self.sha256(dtb_a))
+        self.assertNotIn('.dtbauto', sections)
+
+        # UKI_DEVICETREE defaults to KERNEL_DEVICETREE, which can list overlays
+        sections, _ = self.build_uki('devicetree-auto',
+                                     'KERNEL_DEVICETREE:pn-core-image-minimal = "vendor/uki-selftest-a.dtb '
+                                     'vendor/uki-selftest-b.dtb vendor/uki-selftest-c.dtbo"\n')
+        self.assertEqual([dtb['sha256'] for dtb in sections.get('.dtbauto', [])],
+                         [self.sha256(dtb_a), self.sha256(dtb_b)])
+        self.assertNotIn('.dtb', sections)
+
+    @skipIfNotArch(['x86_64', 'aarch64'])
+    def test_uki_hwids(self):
+        """UKI_HWIDS adds the hardware IDs of its directory to the UKI"""
+        hwids_dir, device = self.hwids_fixture()
+        dump = os.path.join(self.fixtures, 'hwids.bin')
+        sections, _ = self.build_uki('hwids', 'UKI_HWIDS = "%s"\n' % hwids_dir,
+                                     ['--section', '.hwids:binary@%s' % dump])
+        self.assertIn('.hwids', sections)
+        with open(dump, 'rb') as f:
+            hwids = f.read()
+        self.assertIn(uuid.UUID(device['hwids'][0]).bytes_le, hwids)
+        self.assertIn(device['name'].encode() + b'\0', hwids)
+        self.assertIn(device['compatible'].encode() + b'\0', hwids)
-- 
2.43.0

