Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2249.1796767667871511443
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 14:07:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=cq5xNEAY;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=UrZR6cXg;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkIgE3467504
	for <openembedded-core@lists.openembedded.org>; Tue, 8 Dec 2026 22:07:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=pFazfPb11mV
	3DkwaFN7d7X2hExujJl8Jn/i0yThdfpE=; b=cq5xNEAYmvwVGOmvKNZ9Na8b7FS
	WOCGXQv5E5ZbxznQ4Nb3ZFzHIbCQvlv6/+ObwLau+d/uxJUYgq5SmUln+nJMlNzd
	pyfn8c3vyosszLGGA06VEwxD0U89p3lTTM5SlEuJ8txYFn/X14uVss6OQfPeb10h
	IMkoUf9r6+687GewHNJVgBe83zXx856I3tGmSUL5YQnO2RhNI9QoulxSpwM2kM9N
	xQMJ4UODUYqtDhs9UFo82BXvDWkchJL2NkC5Sy7NOITLtLRt57S0z+qMq59yvXl2
	Pd4/rYtfqaK0IUBdUkUHR/VBf6766G2kjK0qnJcnoGfKQwyjWXQF9cN0dmA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh90d38-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:07:46 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e4825e0729so300354b3a.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 14:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796767666; x=1797372466; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFazfPb11mV3DkwaFN7d7X2hExujJl8Jn/i0yThdfpE=;
        b=UrZR6cXgexGL52WsfToDeV0tCKKx2ErVnC1QKvQeVIzNCHH3kKS7TsK8IWY4abu0Fk
         R0FozgOJRQ19J4VIR9CjPAkke1B57eU7aW9D3wB3D4VR+SrK0KdgLFtAeewjRmy2zdsT
         M7m/GMgPnAquMIqg+LAx8wJJcAuBP7ywQqpRa41MUosd0IkTRTkx2hK4nadZFzD1mhUd
         MR+AxJ5692/3exp+/PxBTobEtCJz1e0MZ+Au+IoFEGX/4fP9pEJlRF2TpdWeshgJKbMj
         7IW4nN1vEl6datBA3wy4w/4GuZEJvZiT/0ic5wsiXZImpgoQePQe2uH47FiNSsn/9sr4
         owZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796767666; x=1797372466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFazfPb11mV3DkwaFN7d7X2hExujJl8Jn/i0yThdfpE=;
        b=kLrggrfmGQyCr7CCbcDIElx2QyUOUfldXiRzTvm1dLWke3/QXPUq+zivth8L9NxKvV
         jfwHkJnN/jES1eobVKkqRGLES3N0OvYLxpNLMB/tpkAGowM3qxqLVTMOg42aQ3SVy/D6
         OcubSzrH7e6cl3QzxPc6/J4Cd5uiyyMfQFK8Bk2u7on+RCYsSsVFg3B51Sgl1EcYFe14
         nPXyMcXJOmrEgbIZMK8/OTQKTTO0J8VgQtOq2HMhPbujIzh7GhCS+R8DhTYmUqL48LWc
         QnDSjC/edPg3fo0qSU1mKWZ0b5IO3xF8gDYj4FSLOD1pGT0YKUtWxUm0j1LzZVR/dvd3
         U3mw==
X-Gm-Message-State: AB4q+uEruzMmT5vxZpdHbnOWYT5iCXXYzNwKrwIxSylVoU20SFckxTML
	uuuP9uLrwOYC5/IBL3r0wmB/vSDSGSO3yyw7L+EFWrk5Ddu0xay+n3HNjG+jM5CJc6MulsDEzGV
	u7cdYOw71Sbba+3oZCYG6ya5EAXTzh1+sbBFWt2pViNc85NhSq+qxJ2iayk7aoqEmProtlKVQL7
	J+pT+J0OStMGAzvTy2LQ==
X-Gm-Gg: AZFdTZcpPkQOMazJSABNAP/yGfGsGQwWGs23i8Rvu1owyh0T9A5jdmmaZ2HSfXQ/oSY
	CiItrN5hgTprhmZDyEdcG/mrX0X3kY8wG6pLwNhqZWQO5HzoEwc24R4V+1PIWSj1qGNE4zQJfF0
	W/45r4Ycn0nJEpa/iGITpC9lNonSiLDPDlke3nsT1zIEsUUxRCfatH0EtXYqTxQX+uNNrCQsaYw
	nzApUZxBCznk/N/Twog98nnsMb0gcB8AT9WVWo4XRXkx7XLuhroaK/qe6jHilx5bfZjk5yDDqnb
	nIJQGiBFfn3MAuFxxIeLxDUEXYPEdCx3ZozvEYBa+aEIcqQvKsPqbZz5/WPaPNr9P4spQdrsd4y
	AC69oCvHJsfAUKz8lwAEKDRmWJRABL3UsZhM2KRFMMjy19J0Mx+GcUtOxEz2ttsTYkYbhEzBiii
	e/sYCxc8KUw9Xbf5w/MKamTk9vJwW7sCxfTM6MEgM+BfzY1fsfry9iFnMaKcPDGIufbdBFcxnh7
	awGmxkp3/cthS4=
X-Received: by 2002:a17:903:1aed:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f42c34aafemr7033625ad.1.1796767665746;
        Tue, 08 Dec 2026 14:07:45 -0800 (PST)
X-Received: by 2002:a17:903:1aed:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f42c34aafemr7033335ad.1.1796767665264;
        Tue, 08 Dec 2026 14:07:45 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c26b4c5sm3036495ad.0.2026.12.08.14.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:07:43 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [PATCH 3/4] oe-selftest: uki: test the optional inputs and the ukify options
Date: Tue,  8 Dec 2026 22:07:29 +0000
Message-ID: <20261208220730.536438-4-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208220730.536438-1-ricardo.salveti@oss.qualcomm.com>
References: <20261208220730.536438-1-ricardo.salveti@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b187fb2 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=LO5vBbWfkhJYj0NGwRMA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX/+LTWQlwbR2t
 vFjISj8B1HARiIrkeLQJoJy5ydKpcIiyjcprQd3zAEfdUECTrQ7GOcAxdMxqMhG0jdpDBmT6kiU
 1tHIT0DvUkgVlSZkhnPZaoU6wAaNyqRSTI1az0kdn1HzQE0oYcrzGYYQEY0JTc4hATwVQaVZxqv
 66KvygTe8RVRpQRK5P+jzRv8GpMsCjlt3WbMZBIIws+bGOi6LSKfTWh2f+2MFwgeX5mjZF497Ab
 ObXVsAZBqiTbJHiuf2d8+dKQc3TLGX/+f55XV2/TgXbGaS6dZMZ6vfHyC7AHQtnkGrDYQITLfTF
 MzmeoEgBGJGzaRfF0fd7KtQiXubAyaGTyU6BkmUp/bCWxhwTHgM0h6+2HIvc2qoI1S1OG9KrMWp
 FN8AmUIBKKH/j5W+YokVzjDgtmcdoZnbhFh2PPaJmgORf3QpWW1TnJE7klTVGLP/HPnL6bnD3Ow
 KVDTkmC6d8OQ2R5r15Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfXxmFrFkaXtcGV
 LNBOgpOYsX8tPNXNg8NANQwZPrdSWQ8C/ZcIcisu4Df68iPa580pxLqpm9YsRJ4BbnusnyX/V1U
 Z9TNgW99kCJoKrQxbQ+e9/sHrP6+MHo=
X-Proofpoint-ORIG-GUID: XwYOF0RdIPArbmcWpSsa24moV_8q3xO-
X-Proofpoint-GUID: XwYOF0RdIPArbmcWpSsa24moV_8q3xO-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080081
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:07:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252312
Content-Type: text/plain; charset="utf-8"

Check a UKI without initramfs and command line, that the first of
several INITRAMFS_FSTYPES is embedded, and that KERNEL_VERSION sets the
kernel release. Check that Cmdline= and DeviceTree= of UKI_CONFIG_FILE
apply where the class passes no such option, that HWIDs= does not as
the class always passes the hwids, and that UKIFY_CMD can add options.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/lib/oeqa/selftest/cases/uki.py | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/uki.py b/meta/lib/oeqa/selftest/cases/uki.py
index 8174129dda..cd51d9eab5 100644
--- a/meta/lib/oeqa/selftest/cases/uki.py
+++ b/meta/lib/oeqa/selftest/cases/uki.py
@@ -275,3 +275,52 @@ UKI_FILENAME = "uki-selftest-%s.efi"
         self.assertIn(uuid.UUID(device['hwids'][0]).bytes_le, hwids)
         self.assertIn(device['name'].encode() + b'\0', hwids)
         self.assertIn(device['compatible'].encode() + b'\0', hwids)
+
+    @skipIfNotArch(['x86_64', 'aarch64'])
+    def test_uki_without_initramfs_and_cmdline(self):
+        """The initramfs and the command line are optional"""
+        sections, _ = self.build_uki('minimal',
+                                     'INITRAMFS_IMAGE:pn-core-image-minimal = ""\n'
+                                     'UKI_CMDLINE = ""\n')
+        self.assertNotIn('.initrd', sections)
+        self.assertNotIn('.cmdline', sections)
+
+    @skipIfNotArch(['x86_64', 'aarch64'])
+    def test_uki_initramfs_fstypes(self):
+        """With several INITRAMFS_FSTYPES, the UKI holds the first one"""
+        fstypes = 'INITRAMFS_FSTYPES:pn-%s = "cpio.xz cpio.gz"\n'
+        sections, bb_vars = self.build_uki('initramfs-fstypes',
+                                           fstypes % 'core-image-minimal' +
+                                           fstypes % 'core-image-initramfs-boot')
+        initramfs = os.path.join(bb_vars['DEPLOY_DIR_IMAGE'],
+                                 'core-image-initramfs-boot-%s.cpio.xz' % bb_vars['MACHINE'])
+        self.assertEqual(sections['.initrd']['sha256'], self.sha256(initramfs))
+
+    @skipIfNotArch(['x86_64', 'aarch64'])
+    def test_uki_kernel_version(self):
+        """KERNEL_VERSION sets the kernel release of the UKI"""
+        sections, _ = self.build_uki('kernel-version',
+                                     'KERNEL_VERSION:pn-core-image-minimal = "0.0.0-uki-selftest"\n')
+        self.assertEqual(sections['.uname']['text'], '0.0.0-uki-selftest')
+
+    @skipIfNotArch(['x86_64', 'aarch64'])
+    def test_uki_ukify_config(self):
+        """UKI_CONFIG_FILE settings apply where uki.bbclass passes no such option, UKIFY_CMD can add options"""
+        dtb_a, dtb_b, _ = self.devicetree_fixtures()
+        fallback_dtb = self.fixture('fallback.dtb', 'fallback devicetree placeholder\n')
+        hwids_dir, _ = self.hwids_fixture()
+        config = self.fixture('uki.conf', '[UKI]\nCmdline=uki-selftest\nDeviceTree=%s\nHWIDs=%s\n'
+                              % (fallback_dtb, hwids_dir))
+        sections, _ = self.build_uki('ukify-config',
+                                     'UKI_CONFIG_FILE = "%s"\n' % config +
+                                     'UKI_CMDLINE = ""\n'
+                                     'UKI_DEVICETREE = "uki-selftest-a.dtb uki-selftest-b.dtb"\n'
+                                     'UKIFY_CMD = "ukify build --section=.oetest:uki-selftest"\n')
+        self.assertEqual(sections['.cmdline']['text'], 'uki-selftest')
+        # with several devicetrees, the one of the configuration is the fallback
+        self.assertEqual(sections['.dtb']['sha256'], self.sha256(fallback_dtb))
+        self.assertEqual([dtb['sha256'] for dtb in sections.get('.dtbauto', [])],
+                         [self.sha256(dtb_a), self.sha256(dtb_b)])
+        # HWIDs= does not apply: uki.bbclass always passes UKI_HWIDS, empty here
+        self.assertNotIn('.hwids', sections)
+        self.assertEqual(sections['.oetest']['sha256'], hashlib.sha256(b'uki-selftest').hexdigest())
-- 
2.43.0

