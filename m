Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2065.1798527360409158868
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 22:56:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=XMdd1h1P;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.168.131, mailfrom: bkosuri@qti.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mMaQ1885718;
	Tue, 29 Dec 2026 06:17:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=tdPxuXnP90Q
	XVChp4AOv/CTswB2cvNfgVWwwYmwEZjE=; b=XMdd1h1PJ8PYE1FdflRA5LcmGnm
	zjsJosK0vyJk9Tp6aU+LDFX69jK8M0H41Ii/U+n1Q0gYmz6bEPZRxzYWuq9aicBz
	GMJzdoRHGTwVtu1L+dFIdD3HqMVvfm1Iw67ilLh609sryoYDzDUiqE2y3fLUHJT/
	hePXifXofo2laCZpUlL6Xl85Natpn7y4w/+0zYPYw9WhAnoK1RHqJBlG0aQmMAOJ
	D0gjaxOPxnDM5BCzIETojMN0HEkVFx37d4h4vkehkzr+fMMlaR2hkz+AHZiss0/N
	YOt+8JMM6nmUDrE8WR91a+vMarag7NbpIfFZD4SZfxa7n3dVbQ8U8t0bQCA==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qha8j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 06:17:47 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT6HiWA4005607;
	Tue, 29 Dec 2026 06:17:44 GMT
Received: from hu-bkosuri-hyd.qualcomm.com (hu-bkosuri-hyd.qualcomm.com [10.147.255.80])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTP id 6BT6Hilm4005590;
	Tue, 29 Dec 2026 06:17:44 +0000 (GMT)
From: Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
        Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
Subject: [PATCH v2 2/3] packagegroups: add gobject-introspection to the standard SDK
Date: Tue, 29 Dec 2026 11:47:43 +0530
Message-Id: <20261229061744.2507846-3-bkosuri@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229061744.2507846-1-bkosuri@qti.qualcomm.com>
References: <20261216071735.90164-1-bkosuri@qti.qualcomm.com>
 <20261229061744.2507846-1-bkosuri@qti.qualcomm.com>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33508b cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=OLg0VGc6uqfhp0d7wXgA:9
X-Proofpoint-ORIG-GUID: 7Debil8Rk8xu3h9-S2z4h5LhvEyXyCLz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfX09Loj+EPoSyf
 woBlCxGgGrFpvbwIGPzC91gh71YxXs+AD9fuGTAujlyJDbTkpk06uv6X5jlBKoSsWkN9ePfScKT
 V5yY2vJJhN0MLde1xrK3kWcUVQ4LNeNSc4yCPqyfJaplTVPdhaN6Zt1aDsYOrbUDfNf9PY9x0wI
 zu/41yVgF1VYK33AYnrTLIb1jnu1nGW9eHmrqoSN2ww+S5V1/IaymTpnOWgkSUrJwKhoJGPL4rW
 zLmqpM25p/qFn5zxVZr4ZERw8LjaZ2dVcKIguxUpw7fDMYmj2lZGx6ZfhnjOAQeiiW6gzj9lPWW
 QGBcGQhp5LNwY86G7Irz7vMoQYSiLafHbRSR/y7LSKnomIZPBvJYmI0ytbj+WyuRbBkuEUFHuyq
 nXCRPOROtlnDRZW1M9XzZYtVtStbvY0rfkBG2VzDHRAXjjOwJqqAYdjWherg8NzVHYnIHCaUBEC
 aEBfdj2iJMYaaK0ySBg==
X-Proofpoint-GUID: 7Debil8Rk8xu3h9-S2z4h5LhvEyXyCLz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfXzM3eyBhFABhf
 zWeMioqfujR5cQJGt3i90piwiaGkF5/K0BwcOWdMGaVNVr2Kv7uAP59QEINvYdIMx1hzl56nN0M
 hWhOQ2372PVPiLh+dEgtWkTGQd35nw8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290024
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 06:56:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253782
Content-Type: text/plain; charset="utf-8"

Pull the gobject-introspection host tooling into the SDK host
(nativesdk-gobject-introspection-tools, plus -dev which provides
the gdump.c the scanner needs) and gobject-introspection-tools
into the SDK target, so SDKs can run g-ir-scanner/g-ir-compiler
against target libraries.

nativesdk-packagegroup-sdk-host can no longer be allarch, as the
debian class dynamically renames the gobject-introspection packages.

This builds and exercises the gobject-introspection nativesdk variant
for every SDK, and lets the oeqa SDK gobject-introspection test run
instead of skipping.

AI-Generated: Uses Claude Code
Signed-off-by: Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
---
 .../packagegroups/nativesdk-packagegroup-sdk-host.bb       | 7 ++++++-
 .../packagegroup-core-standalone-sdk-target.bb             | 1 +
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-core/packagegroups/nativesdk-packagegroup-sdk-host.bb b/meta/recipes-core/packagegroups/nativesdk-packagegroup-sdk-host.bb
index d0dffb5815..466359d9d6 100644
--- a/meta/recipes-core/packagegroups/nativesdk-packagegroup-sdk-host.bb
+++ b/meta/recipes-core/packagegroups/nativesdk-packagegroup-sdk-host.bb
@@ -4,6 +4,11 @@
 
 SUMMARY = "Host packages for the standalone SDK or external toolchain"
 
+# Not allarch: this depends on nativesdk-gobject-introspection-tools, which is
+# dynamically renamed (to nativesdk-libgirepository-1.0-tools) by the debian
+# class, and an allarch packagegroup may not depend on renamed packages.
+PACKAGE_ARCH = "${TUNE_PKGARCH}"
+
 inherit packagegroup
 inherit_defer nativesdk
 
@@ -13,7 +18,7 @@ PACKAGEGROUP_DISABLE_COMPLEMENTARY = "1"
 # build some recent linux kernels (5.14+) for arm
 RDEPENDS:${PN} = "\
     nativesdk-pkgconfig \
-    ${@'nativesdk-qemu nativesdk-qemu-helper' if d.getVar('SDK_ARCH') in ['x86_64', 'aarch64', 'ppc64', 'ppc64le', 'riscv64', 'loongarch64', 'mips64', 's390x', 'sparc64'] else ''} \
+    ${@'nativesdk-qemu nativesdk-qemu-helper nativesdk-gobject-introspection-tools nativesdk-gobject-introspection-dev' if d.getVar('SDK_ARCH') in ['x86_64', 'aarch64', 'ppc64', 'ppc64le', 'riscv64', 'loongarch64', 'mips64', 's390x', 'sparc64'] else ''} \
     nativesdk-pseudo \
     nativesdk-unfs3 \
     nativesdk-opkg \
diff --git a/meta/recipes-core/packagegroups/packagegroup-core-standalone-sdk-target.bb b/meta/recipes-core/packagegroups/packagegroup-core-standalone-sdk-target.bb
index dbe9cc0449..61796f0e77 100644
--- a/meta/recipes-core/packagegroups/packagegroup-core-standalone-sdk-target.bb
+++ b/meta/recipes-core/packagegroups/packagegroup-core-standalone-sdk-target.bb
@@ -17,6 +17,7 @@ RDEPENDS:${PN} = "\
     compiler-rt-dev \
     compiler-rt-staticdev \
     ', '', d)} \
+    ${@'gobject-introspection-tools' if d.getVar('SDK_ARCH') in ['x86_64', 'aarch64', 'ppc64', 'ppc64le', 'riscv64', 'loongarch64', 'mips64', 's390x', 'sparc64'] else ''} \
     "
 
 RRECOMMENDS:${PN}:mingw32 = "\
-- 
2.34.1

