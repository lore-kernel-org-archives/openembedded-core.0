Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3015.1797361262074345354
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 11:01:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=jf5MrQnR;
 spf=none, err=permanent DNS error (domain: oak-lpgbuild13.wrs.com, ip: 205.220.178.238, mailfrom: prvs=6809e3408a=vgarigan@oak-lpgbuild13.wrs.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0DpX281248
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 19:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=104dalw9c
	2McvoWqP6J292X3IhDm8EhIRLCYzGxR+Rg=; b=jf5MrQnRLssvAuTNZ7b0giLKK
	CZsjlrAZymTBY+jZIgoDVTOgN6V1SPDoe6ftVFsgoORiswZ1MGrh63/St3nGSUZ7
	DWg1qXIQc4acvywPrbqK/hV2B0VPTVG6PQXiNx3Nj6swcUS7C5FLqfVnsD5bbv3s
	zzslUGK0q/1IVLXCw9mORUQhDLgZunuwfopxgJGInZqxwIaIGlcmzU9yyBuZYZwH
	Bjj3bFPEyfeGzF+YksjCWNWPuPcc78shbczXSaY6b0mNfsQ22DuyB5069S4OXLW8
	7riiErxjnSdFngtBgn/+QlE+g3HGRmNq3nuiGyGGeNJNnGTYKa3WSb//umz1w==
Received: from ala-exchng02.corp.ad.wrs.com (ala-exchng02.wrs.com [128.224.246.37])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat458y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 19:01:00 +0000 (GMT)
Received: from ala-p2exch01.corp.ad.wrs.com (10.11.226.101) by
 ALA-EXCHNG02.corp.ad.wrs.com (10.11.224.122) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Tue, 15 Dec 2026 11:00:59 -0800
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-p2exch01.corp.ad.wrs.com (10.11.226.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.46; Tue, 15 Dec 2026 11:00:59 -0800
Received: from oak-lpgbuild13.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Tue, 15 Dec 2026 11:00:58 -0800
Received: by oak-lpgbuild13.wrs.com (Postfix, from userid 1762445478)
	id 099B44BC04D7; Tue, 15 Dec 2026 19:00:59 +0000 (UTC)
From: Venkata Gariganti <venkata.gariganti@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: Venkata Gariganti <venkata.gariganti@windriver.com>
Subject: [blacksail][PATCH] libfontenc: patch CVE-2026-109908
Date: Tue, 15 Dec 2026 19:00:57 +0000
Message-ID: <20261215190057.4161347-1-venkata.gariganti@windriver.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX/r3dbMG8dBgi
 zNp/fFlStyqoIvoahD4FdQCyCqbvgmlfypoO7ZKfWQojeJHhAQEJsb+MxpLMEfEbke1JmdeBN+k
 lnkkgNt1Q/nsUiySnz5/kcjiJugnYXbb/47owdtOgSVsR0x8vHFj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX8V0oSgK9mbwj
 NnUMgYwtSceqPNRT87MXcn7lyEtwl9CNo7h4HpoYJkbjmnE1KjCvKDj4SLseI6fQNtmq0HstqfY
 CufkjkYRglnt9fpZNHtAjHfFt9tK2zThUuKv3ZLCQd+rRnvdpsH/vq1k63UDr7GUQuO8BpG0Omu
 oeQxMzZ/75nL+QHQP0zZvznAStIGzBX26P4uM2QjJEsvDwg2+wj1ZyN2GAUeHGrU4jm6y1/Z+4k
 vWYercVJuW43WGtMi6rpVIWJAG0yWZgBNxTmPSBWlBYWljXxN5MImnfs6YSfCMUKt4xXpADtCSf
 aPdIZ8NzC/0bRn2IV9qYAAbVIr3OohA8neYa/DtpNSi/aGTdf0e9WIHIoQn352ggzN4/0LDbtiV
 sLlO589eF8CiGE+HLUNkCOxcGSvDEa6QB0IZZbKMwKvAJ2hDBuJuyCASiU1ZPwZjbAJ+p9a1EXu
 sujxGMUOztFoOMiwhhA==
X-Proofpoint-ORIG-GUID: BAJWatMHM-ysnYn5hTN4Drz1k5GMk9US
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b218e6c cx=c_pps
 a=Lg6ja3A245NiLSnFpY5YKQ==:117 a=Lg6ja3A245NiLSnFpY5YKQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=fTW__CHxibyLmBMfj2wP:22 a=xNf9USuDAAAA:8 a=PYnjg3YJAAAA:8 a=aR16PxjQAAAA:8
 a=e5mUnYsNAAAA:8 a=t7CeM3EgAAAA:8 a=D31QgfloAAAA:8 a=rfdWysSoURDlw0jm_nkA:9
 a=zbFvvTOBjyH4ze5LlUjX:22 a=Vxmtnl_E_bksehYqCbjh:22 a=FdTzh2GWekK77mhwV6Dw:22
 a=I6paTPn9_Px6ARgSWtWf:22
X-Proofpoint-GUID: BAJWatMHM-ysnYn5hTN4Drz1k5GMk9US
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 19:01:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252942
Content-Type: text/plain; charset="utf-8"

Pick the patch per [1]. It is the fix referenced by NVD [2] and the
X.Org advisory [3], explicitly mentions CVE-2026-109908, and is part of
libfontenc 1.1.10. Master is fixed by the upgrade to 1.1.10 (commit
598a06889d in openembedded-core).

Tested by building libfontenc, libfontenc-native and mkfontscale.

[1] https://security-tracker.debian.org/tracker/CVE-2026-109908
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-109908
[3] https://lists.x.org/archives/xorg-announce/2026-November/003765.html

Signed-off-by: Venkata Gariganti <venkata.gariganti@windriver.com>
---
 .../xorg-lib/libfontenc/CVE-2026-109908.patch | 62 +++++++++++++++++++
 .../xorg-lib/libfontenc_1.1.9.bb              |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 meta/recipes-graphics/xorg-lib/libfontenc/CVE-2026-109908.patch

diff --git a/meta/recipes-graphics/xorg-lib/libfontenc/CVE-2026-109908.patch b/meta/recipes-graphics/xorg-lib/libfontenc/CVE-2026-109908.patch
new file mode 100644
index 0000000000..0931f39d5f
--- /dev/null
+++ b/meta/recipes-graphics/xorg-lib/libfontenc/CVE-2026-109908.patch
@@ -0,0 +1,62 @@
+From 5920c6ee144fffff84b62f5b479171f734f15316 Mon Sep 17 00:00:00 2001
+From: Peter Hutterer <peter.hutterer@who-t.net>
+Date: Wed, 16 Sep 2026 15:24:17 +1000
+Subject: [PATCH] encparse: fix heap out-of-bounds write in setCode()
+
+setCode() computes a destination index from two attacker-controlled
+values taken from the .enc encoding file:
+
+    index = (from >> 8) * row_size + (from & 0xFF);
+
+The "from" parameter is <= 0xFFFF (see the check a few lines above), so
+from >> 8 can reach 0xFF. row_size comes straight from the SIZE line of
+the encoding file.
+
+The destination buffer is allocated with a size capped at 0x10000
+entries. At row_size > 256, the index exceeds the allocation, causing a
+heap out-of-bounds write.
+
+For example, SIZE 256 258 and mapping 0xff00 -> 0 gives:
+  index = 255 * 258 + 0 = 65790, allocation = 65536 entries
+
+Additionally, the column bounds check incorrectly tested the global
+variable "value1" instead of the function parameter "from".  For
+CODE_LINE this happens to be the same value, but for CODE_RANGE_LINE
+and CODE_UNDEFINE_LINE the loop calls setCode() with different values
+of "from" while value1 remains unchanged.
+
+This vulnerability was discovered by:
+  Adam Bedard working with TrendAI Zero Day Initiative
+
+CVE-2026-109908, ZDI-CAN-31888
+
+Assisted-by: AI
+Part-of: <https://gitlab.freedesktop.org/xorg/lib/libfontenc/-/merge_requests/20>
+
+CVE: CVE-2026-109908
+Upstream-Status: Backport [https://gitlab.freedesktop.org/xorg/lib/libfontenc/-/commit/5920c6ee144fffff84b62f5b479171f734f15316]
+Signed-off-by: Venkata Gariganti <venkata.gariganti@windriver.com>
+---
+ src/encparse.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/src/encparse.c b/src/encparse.c
+index 39dbc89..8949fd4 100644
+--- a/src/encparse.c
++++ b/src/encparse.c
+@@ -455,9 +455,11 @@ setCode(unsigned from, unsigned to, unsigned row_size,
+     if (row_size == 0)
+         index = from;
+     else {
+-        if ((value1 & 0xFF) >= row_size)
++        if ((from & 0xFF) >= row_size)
+             return 0;           /* ignore out of range mappings */
+         index = (from >> 8) * row_size + (from & 0xFF);
++        if (index > 0xFFFF)
++            return 0;           /* ignore mappings that exceed the encoding size */
+     }
+ 
+     /* Optimize away useless identity mappings.  This is only expected
+-- 
+GitLab
+
diff --git a/meta/recipes-graphics/xorg-lib/libfontenc_1.1.9.bb b/meta/recipes-graphics/xorg-lib/libfontenc_1.1.9.bb
index d5c1ed54eb..86b2ec1e8f 100644
--- a/meta/recipes-graphics/xorg-lib/libfontenc_1.1.9.bb
+++ b/meta/recipes-graphics/xorg-lib/libfontenc_1.1.9.bb
@@ -14,6 +14,8 @@ XORGBUILDCLASS = "meson"
 
 PE = "1"
 
+SRC_URI += "file://CVE-2026-109908.patch"
+
 SRC_URI[sha256sum] = "9d8392705cb10803d5fe1d27d236cbab3f664e26841ce01916bbbe430cf273e2"
 
 BBCLASSEXTEND = "native"
