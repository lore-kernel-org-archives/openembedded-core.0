Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2372.1796767664970414909
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 14:07:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=lKxV3PO7;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=LCFeCp6y;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkORu1262950
	for <openembedded-core@lists.openembedded.org>; Tue, 8 Dec 2026 22:07:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=i9P7RjrNgao
	6CiBmJ+L2HHDtMD9VraAAc74El9lNQoA=; b=lKxV3PO7YumHkk+rEg4s6YgNkzS
	6MKhMFEexlIA5xy36M3JUEOhqUfS/2IUCF00iqA/bXQCdt8J2h8wbzaRlMP9gGRs
	jrLQNXIk8OcxlRvMQ1HHsnAwNhMLg7UyrD65g3j2ZRQYofl0hIIvFNvFKfqnQeSS
	Ar2GBSxJRVM1Mi3wi9ochk5wLYH8tjb0SQiaX0c/CUf5Tqg+SKriWSd5zqqDEFl3
	wkRmby10PWn6kRB0MZDmDNBTGsGAAmazEYYSQQ+FWYDJNCWEgcd/oRS9hRKv5Tq/
	MIkwe+dFks7eNCoC1jkxamNJlpXSOuC0Z95kKLziB5UcS6f3OoamfdMmfcg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekava0py-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:07:43 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040056fd0so8754565ad.1
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 14:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796767663; x=1797372463; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9P7RjrNgao6CiBmJ+L2HHDtMD9VraAAc74El9lNQoA=;
        b=LCFeCp6yb0+U7JMlXJbD9yeG3dhWHo3fukCidgOH5N7QH0CKvnZ1EQeUGdL9RVk+LP
         ZjdrDyAlAhIXbvLOXKfLOWp8ijXKm6+8c/B4LckvlKFTQEfPR/qondEW4/yWVseYDbSh
         ZWzZMEi64sFqVz40A8cvotIKuHlFKMJFHiVvmD4b6/bM6yud3rEm0f5y3W16IdUHqtN2
         XuVUBwxIBsxZ+veFi4gVPkgnndhxVlNnMr5h2cOOtUC2EALthskjxGzHSOIcZUjZ2Bqz
         17zJVyXjIYf/cRNYL68AnYutmY9slXxBqPH7URN8buYOregs86LCnkcamI5icSX5lp9c
         74Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796767663; x=1797372463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i9P7RjrNgao6CiBmJ+L2HHDtMD9VraAAc74El9lNQoA=;
        b=rBQzaEhOmwJTshmliSDOzm2e1AP1PgCkIPG+UWYOCXYk1zxdX0x3aIUnK6KCLOZkjO
         28PMNIfC+gWqXWAiXZpivAdzHWonlrJv9DXPfNT3rPnlj/2QCRidbnPL5W2Vnh5Huygm
         HW/yZhKQB+aJSp0HTNQk3WJ3QjMwh2Rg+hUkv6qgcxhjHsyIQigtAylIZEzSj1IJfnIe
         FIWeIJc6Lpul9YUu3NWtjikFqtB7iJQbb9Oq3EOEX3dh3U3vl+uvczEZUJew7UGEyv0c
         2GBVcT7J6/BJNMduHZ6g1zJFv91P1/tJGftGSQAod4ty0CXYnPnXBVexnYjInB9VF3E1
         NZCg==
X-Gm-Message-State: AB4q+uEQZGK2s1gVtIgOGBrxK1NvVap40Kfo4hqEmOlbFGF0wEZDjRtb
	UmZHk/P2YZKFDx6CoqD0qtkILJCrkEp4oXOpNGPc24v6m6igoNqoI1Opp759Y+Rzhx1wddZje0h
	lkQIAgIjJVmUZiPaJUgPLyZ61l2G89HXpGdGJDLhbtMOs/90LWHsWW53V9P9NTwu0s2+0YQolRt
	HrVZdbd25Rc8WV/QviVg==
X-Gm-Gg: AZFdTZdfHxqM+l+yRr+VaMvOo5OnxTsxDxBb8x665WDiCqX+iiEWPdqQBKH2que00JN
	McmUTisp8MPK0POg1NzLzzpgF3wDlmhcocPJLXpNdhky/ssIhB9soA9OIAycEtpsZo2OovkbGfg
	desy/FUqnrnQPS+sA+68Hg2vKtFuz3OJANZCQGVyyJTIclFGwVy5E3OEfz+YzSELzxwDamj92Fq
	O4XpRWvhqa2GvJT3VWiNBQgNW1TK0g2Jdc2HEMZMS2C2nuzjMYbsuStRLlhXVBjC4gdVwQmb6+F
	f7j+uEsJaDfDj7HO8wZVrSexqMubPU6EqV1mjJXsQT5nLw9cy+M0kyuSFkVtckfn/hMDHOxc2uA
	FmBK0VnaclGLs6IOJ5Z/x46VhPi+9raasG8KNLqaZ2ZnX3RrhaXj/olKnpyYZ5GNDJnsayafDoC
	rv1LXm5GE4iXLqip5jqB6nogbCtaFGBzTjKwEJV4iTOgeOa/etSemw44HJxGSwiW9vYf8PLk/pw
	/LM0zyhIuxjwRY=
X-Received: by 2002:a17:902:ecc5:b0:2f1:e4fa:6383 with SMTP id d9443c01a7336-2f42c575bf4mr4376015ad.28.1796767662659;
        Tue, 08 Dec 2026 14:07:42 -0800 (PST)
X-Received: by 2002:a17:902:ecc5:b0:2f1:e4fa:6383 with SMTP id d9443c01a7336-2f42c575bf4mr4375845ad.28.1796767662086;
        Tue, 08 Dec 2026 14:07:42 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c26b4c5sm3036495ad.0.2026.12.08.14.07.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:07:41 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [PATCH 1/4] oe-selftest: uki: check the UKI contents without booting it
Date: Tue,  8 Dec 2026 22:07:27 +0000
Message-ID: <20261208220730.536438-2-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208220730.536438-1-ricardo.salveti@oss.qualcomm.com>
References: <20261208220730.536438-1-ricardo.salveti@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX4WbwGVPR3bZK
 Bfeev4NIyHh0rsE1MFxT1MJh0llj6R+mOAt1fWeP+azbSzwJgks6rewEbXHQ0xjomwwjAFOSfL9
 PawRv/oSopimXxsmZNBxcJOLBUNKDAPh4X8BwrJHa5crhOYRDqrhWx9M/vucUJPpHWbO9+8Zfj7
 c/nG+MDSrE43cg9l037VzL9iGFJ7Nkzzq+5MFNnCq0EKQJP4jjHg1INXW9enXkUyO3HHkBjUL7k
 BC4WlyeN2Ua55NhAt4MQuguijsMUmXXutUp8iQw/Yt8XpqMiZK48GPzCqdOIT7CcjK7n4C/FT3g
 JMK1LgIb/5H4hJkipDqc0PtQnDifiKwLcqL8TMyndkwX/aIA3oMaHEMtMVdnyMbmkwuiCdEItoE
 F1AvDXMmFSJh0oouLPLB/XoNt0Jyg0QysbQ3rdHY9j8SBL8KpI3x/h4GhQx4nWiOR69oR0CpN6v
 nCQFNzrv4k+xwYsaLoQ==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b187faf cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=FcRX4AeM-4mboY7DlNsA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: Vj1kpDT8rYNDApBemnzzIbrmlIF-TCrh
X-Proofpoint-ORIG-GUID: Vj1kpDT8rYNDApBemnzzIbrmlIF-TCrh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX3lkxhrv+cDJB
 ua2mDPvDKn7LbjUXpHINTW1Unw0E0YUrhKW4py0fVuP5KqRPT4AG44+jpKpi32QiAxq5MOF+dI7
 0nT13QL5zoEWlj7kUyIkVSpxJSW8qV4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080081
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:07:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252310
Content-Type: text/plain; charset="utf-8"

The uki selftests boot the UKI in qemu, on x86 targets only, and check
how it booted rather than what uki.bbclass put in it.

Add tests that build only the UKI and read its sections back with
"ukify inspect": by default the kernel, initramfs, command line and
os-release of the build, and the file set in UKI_OS_RELEASE when it is
set. They run on x86-64 and aarch64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/lib/oeqa/selftest/cases/uki.py | 77 ++++++++++++++++++++++++++++-
 1 file changed, 76 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/selftest/cases/uki.py b/meta/lib/oeqa/selftest/cases/uki.py
index 47ca26a948..ff0e694ddc 100644
--- a/meta/lib/oeqa/selftest/cases/uki.py
+++ b/meta/lib/oeqa/selftest/cases/uki.py
@@ -5,8 +5,13 @@
 # SPDX-License-Identifier: MIT
 #
 
+import hashlib
+import json
+import os
+import subprocess
+
 from oeqa.selftest.case import OESelftestTestCase
-from oeqa.utils.commands import bitbake, runqemu, get_bb_var
+from oeqa.utils.commands import bitbake, runqemu, get_bb_var, get_bb_vars, runCmd
 from oeqa.core.decorator.data import skipIfNotArch
 from oeqa.core.decorator import OETestTag
 import oe.qemu
@@ -142,3 +147,73 @@ IMAGE_CLASSES:remove = 'testimage'
             cmd = "echo $( cat /sys/firmware/efi/efivars/LoaderEntrySelected-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f ) | grep '%s'" % (uki_filename)
             status, output = qemu.run_serial(cmd)
             self.assertEqual(1, status, 'Failed to run command "%s": %s' % (cmd, output))
+
+class UkiContentTest(OESelftestTestCase):
+    """Check what uki.bbclass puts in the UKI, without booting it"""
+
+    def setUpLocal(self):
+        super().setUpLocal()
+        self.fixtures = os.path.join(self.builddir, 'uki-selftest')
+        self.track_for_cleanup(self.fixtures)
+
+    def uki_config(self, name, config=""):
+        return """
+EFI_PROVIDER = "systemd-boot"
+MACHINE_FEATURES:append = " efi"
+IMAGE_CLASSES:append:pn-core-image-minimal = " uki"
+INITRAMFS_IMAGE:pn-core-image-minimal = "core-image-initramfs-boot"
+# one file per build: do_uki writes to the deploy directory and only reruns
+# when its variables change
+UKI_FILENAME = "uki-selftest-%s.efi"
+""" % name + config
+
+    def build_uki(self, name, config=""):
+        """Build the UKI with config and return its sections and the image variables"""
+        self.write_config(self.uki_config(name, config))
+        bitbake('core-image-minimal -c uki')
+        bb_vars = get_bb_vars(['DEPLOY_DIR_IMAGE', 'INITRAMFS_FSTYPES', 'MACHINE',
+                               'STAGING_BINDIR_NATIVE', 'UKI_CMDLINE', 'UKI_FILENAME',
+                               'UKI_KERNEL_FILENAME', 'UKI_OS_RELEASE'], 'core-image-minimal')
+        uki = os.path.join(bb_vars['DEPLOY_DIR_IMAGE'], bb_vars['UKI_FILENAME'])
+        bindir = bb_vars['STAGING_BINDIR_NATIVE']
+        # ukify needs pefile, from the native python
+        result = runCmd([os.path.join(bindir, 'nativepython3'), os.path.join(bindir, 'ukify'),
+                         'inspect', uki, '--all', '--json=short'],
+                        stderr=subprocess.PIPE)
+        return json.loads(result.output), bb_vars
+
+    def fixture(self, name, content):
+        """Write a test input file in the build directory"""
+        path = os.path.join(self.fixtures, name)
+        os.makedirs(os.path.dirname(path), exist_ok=True)
+        with open(path, 'w') as f:
+            f.write(content)
+        return path
+
+    @staticmethod
+    def sha256(path):
+        with open(path, 'rb') as f:
+            return hashlib.sha256(f.read()).hexdigest()
+
+    @skipIfNotArch(['x86_64', 'aarch64'])
+    def test_uki_sections(self):
+        """The UKI holds the kernel, initramfs, command line and os-release of the build"""
+        sections, bb_vars = self.build_uki('sections')
+        deploy_dir = bb_vars['DEPLOY_DIR_IMAGE']
+        kernel = os.path.join(deploy_dir, bb_vars['UKI_KERNEL_FILENAME'])
+        initramfs = os.path.join(deploy_dir, 'core-image-initramfs-boot-%s.%s'
+                                 % (bb_vars['MACHINE'], bb_vars['INITRAMFS_FSTYPES'].split()[0]))
+        # ukify embeds a PE kernel as is, but decompresses a compressed one that is not
+        self.assertEqual(sections['.linux']['sha256'], self.sha256(kernel))
+        self.assertEqual(sections['.initrd']['sha256'], self.sha256(initramfs))
+        self.assertEqual(sections['.cmdline']['text'], bb_vars['UKI_CMDLINE'])
+        with open(bb_vars['UKI_OS_RELEASE']) as f:
+            self.assertEqual(sections['.osrel']['text'], f.read())
+
+    @skipIfNotArch(['x86_64', 'aarch64'])
+    def test_uki_os_release(self):
+        """UKI_OS_RELEASE replaces the os-release embedded in the UKI"""
+        content = 'ID=uki-selftest\nNAME="UKI selftest"\n'
+        os_release = self.fixture('os-release', content)
+        sections, _ = self.build_uki('os-release', 'UKI_OS_RELEASE = "%s"\n' % os_release)
+        self.assertEqual(sections['.osrel']['text'], content)
-- 
2.43.0

