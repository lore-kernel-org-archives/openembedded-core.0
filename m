Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2250.1796767668365713805
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 14:07:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=dV4MJPL7;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=e7KRyzD9;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk0FD3466512
	for <openembedded-core@lists.openembedded.org>; Tue, 8 Dec 2026 22:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+mIX1vV3Xep
	uBucO0XG5BB02YHou/MNlQA3U3afzU8U=; b=dV4MJPL7nI9jcn+qlaelT6JJug3
	bCbKVVI2tVRmSvwA8vYqaPq69st2/vX7CXqlFLqm+XgLQDdpdjVodpMCMEeHMMWF
	q7cXdPMFSmMKpoCb0Swop+vzT+njbfAnKMXF/FcwPaSrdHjChwe1WHqXoXLmT4Nj
	xJ6uuDtINAnJTZtQiwyj0KjapKVfzheext2fGp6kRzwWwEr4sko6dFh7WzMlVE93
	cFulq0qPC5TiY2IfCjRG3s9+RYsStg5WNnsa3MIoEeZjHQLDQehKza5G3AwcXdle
	/bypqbSuGrMFdf2GIqdy7CCC25j25vVBlJsmi1PLU2QNE9q9fFwKw7Zkazg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh90d3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:07:47 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so2355985ad.0
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 14:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796767666; x=1797372466; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mIX1vV3XepuBucO0XG5BB02YHou/MNlQA3U3afzU8U=;
        b=e7KRyzD925Ssu1eY7F5SbwpWmIACRZTT9ztBZOUkMxgeIS6fnR7Vul0LwTE7WjY6xf
         EWxIR5HMdz7khC1YCMdrlPo/I14kmOGtpqDWiyRrNowLFVw+TfKv9qV0/Rud02sA9Z5D
         WWAoz2/r40q5CLeb9tcbrmUDGm3AujU4BORQCi/cuq+DzNdC8qLT8mi8Hbi9ximP8rW6
         Pc3AuybuZjulrzRoJz9G4Y+cMs0e8oN/ZUpM4+hTqansKm9lmmWfyR7KeLWcn7xFc4Wf
         jcsqb+0SSBQHiG8YI0kShXWEup/Oqn6eAgWo0zMh4jo3aHW2CnG9LHfaUk3enB8hVk9A
         HGog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796767666; x=1797372466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mIX1vV3XepuBucO0XG5BB02YHou/MNlQA3U3afzU8U=;
        b=UJszhNJbQ/xdvm3uHmalNDUvjPRXTRSmaSiGWNhXiSrarqOOeNYjvxuUM38rKAesZn
         /Py3LD69v1jYtOL2cyH1tvbSdEHMzEJEeKhchCUwO+nEw9TxMfCvLQPMXmx86MJ2HdZ7
         /jPvAY9xUQtiEiwBTGQMgHqlxEmEhK4bOypXSr7eeL8ZRQ/V2RWlTY6oVReooYy57alR
         2REn0XO6v6SJvuUUWlMm/mtTRwazjxjP329Vu12es98V0xF9YPrqFdJb6YthoAuJOjZU
         tWz4PFhiRa5bSs90PbYPsCOTKoIHiuthqXcQaQp2uthDuedCRMUqSp0LshckpmYX7wOc
         b72Q==
X-Gm-Message-State: AB4q+uHGKfD8sRTU9AMSVo20Mdd5i0JFqLIUTl9eOvuS19jph+/kpj2B
	RJ7y+0CKvJf3ueh/LhwEfxqf6SAKkVfIdxIK2QpCNmURxBdRJiNsUInMhAaoBM25BB+056eGIPw
	Mqtwh8X2rSgNyBWSGmi5rLny1gsTOsBvMk6j6TSI1i4sTPgWvRx6YhYVn57Z2n5tIY4O58WxBOv
	XuhXf5Ey1rC+72RdBsAA==
X-Gm-Gg: AZFdTZfxGl9FeMZ7XQTl8esVlXxQN9oFlH0WD3GhBYMWaNM9quQ258eAOVZZnkj1wZh
	vMHqjwJB3U40wFolEitl04W5CL3EfO7Kuhl4zgktAncbxnarHWilVekMUTSP6Sa/TgBLVmtcZu7
	X8iYpe44IYqz30T6H7JIDQemHqMrEIc3ejl4SLD9Q0xTgAKvzXyDLaX1MHluKkVxLsZWI5uBcVp
	Dc9eQEbM9qyFvxpJ6qB7Z4+7dSnAjQX/xLXMSH3FUdF3NyxI5MmeSOS9f077UsGYAilCdmSCmBY
	EqM1BnOtKH/T4wX19Z7uaLQIVKrThrgWvM/L3CUqgnngraZiJXtxrN6HMWJKcJ9Knly7Zyq3M7E
	/Tx+jOu7YyIVeXQZ5rVQM5YZcReXjtTPYtjh8y8xDV9Xu9yzjciR+Bf4TtHWaXeCg4iPXbH9iK0
	gNmlKpM81nXcExu+8vIEAoHPLNPTW9I6EWa/9sRZ0V3Fad2S8P+aF5cs5f9VLNhV3snfgoM/pa8
	ZT/gjHSHKloa9U=
X-Received: by 2002:a17:903:1746:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f42c5493bfmr5018065ad.14.1796767666386;
        Tue, 08 Dec 2026 14:07:46 -0800 (PST)
X-Received: by 2002:a17:903:1746:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f42c5493bfmr5017915ad.14.1796767665866;
        Tue, 08 Dec 2026 14:07:45 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c26b4c5sm3036495ad.0.2026.12.08.14.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:07:45 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [PATCH 4/4] oe-selftest: uki: test that missing inputs fail the build
Date: Tue,  8 Dec 2026 22:07:30 +0000
Message-ID: <20261208220730.536438-5-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208220730.536438-1-ricardo.salveti@oss.qualcomm.com>
References: <20261208220730.536438-1-ricardo.salveti@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b187fb3 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Se_3cVJTkC70SPpAOAkA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX8FVIp6Wq5E0M
 7h6sBenyiJFnq5MValErwBZhgvoSRiP/FpeTL1EAejOnsyw2CYGrdELJCWHjCuTx59OQ0WaAdG0
 4SsNp6UommNNbegZADOqGTnkwjo8s4dvh7jvtd7hiTxToZFBbuhO9tjRedg7HYi7srVzWgNlMRJ
 BLpcNAZDOfshXsdMl3nhPkSM8OrKM+hGOhc7bW/dOVk/h+3xFxiR7LjRJl437oTH/lFSUCfPNSz
 z/zO55j8WIaUTB5O4lITx8Uk9hHBHMHUzSm//jLnQ7sUK1Uclgu18KLZSkkBa62wPRE6IWVJTNB
 NCiba+oxCVs/w4x2QX9VhPlT3z4o3WrA+ZecvmuSEsxdgMzeUJr49IPD3Dk4dMeiEJIUwLY9fHt
 hCTQ38dxvqwC9iGdPm/y3UsoV4LfvCz+kIb8FmlAkemhGWU0VWBVN3jaTZZ1XsSwp1itbDIxAAA
 yaz3plq54YmLITstbXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX8lnYB0wRq9Hy
 UN5Oecme8kiRvNnAEN29zCz891ss1ArYnT8UChlyU8N4PayQoekVLpP7hGHY3RE4TdcDZ22P37O
 WjWghaGGRMHArQ5NbB462T6Ch05pa1k=
X-Proofpoint-ORIG-GUID: hwtiuVB2g_MHKsc-qVPIfHW2w4YJVhKP
X-Proofpoint-GUID: hwtiuVB2g_MHKsc-qVPIfHW2w4YJVhKP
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
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252313
Content-Type: text/plain; charset="utf-8"

uki.bbclass checks its inputs before it runs ukify, and nothing tests
these checks. Check that a missing os-release file, devicetree,
UKI_HWIDS directory or kernel, or an empty UKI_KERNEL_FILENAME, fails
do_uki with the error message of the class.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/lib/oeqa/selftest/cases/uki.py | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/uki.py b/meta/lib/oeqa/selftest/cases/uki.py
index cd51d9eab5..45f34e73a7 100644
--- a/meta/lib/oeqa/selftest/cases/uki.py
+++ b/meta/lib/oeqa/selftest/cases/uki.py
@@ -324,3 +324,20 @@ UKI_FILENAME = "uki-selftest-%s.efi"
         # HWIDs= does not apply: uki.bbclass always passes UKI_HWIDS, empty here
         self.assertNotIn('.hwids', sections)
         self.assertEqual(sections['.oetest']['sha256'], hashlib.sha256(b'uki-selftest').hexdigest())
+
+    @skipIfNotArch(['x86_64', 'aarch64'])
+    def test_uki_missing_inputs(self):
+        """A missing input fails do_uki with an error that names it"""
+        cases = [
+            ('UKI_OS_RELEASE = "/nonexistent/os-release"', r'cannot find os-release /nonexistent/os-release'),
+            ('UKI_HWIDS = "/nonexistent/hwids"', r'cannot find UKI_HWIDS directory /nonexistent/hwids'),
+            ('UKI_DEVICETREE = "uki-selftest-missing.dtb"', r'cannot find \S+/uki-selftest-missing\.dtb'),
+            ('UKI_KERNEL_FILENAME = "uki-selftest-missing-kernel"', r'cannot find \S+/uki-selftest-missing-kernel'),
+            ('UKI_KERNEL_FILENAME = ""', r'UKI_KERNEL_FILENAME not set'),
+        ]
+        for config, error in cases:
+            with self.subTest(config=config):
+                self.write_config(self.uki_config('missing', config + '\n'))
+                result = bitbake('core-image-minimal -c uki', ignore_status=True)
+                self.assertNotEqual(result.status, 0, result.output)
+                self.assertRegex(result.output, error)
-- 
2.43.0

