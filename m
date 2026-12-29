Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1969.1798526766375061165
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 22:46:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=m1BN0Lfb;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.168.131, mailfrom: bkosuri@qti.qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mRF63159732;
	Tue, 29 Dec 2026 06:17:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=pK3QY4ESWIW
	ykAjKMKGvh3I25qg7pEN4Ksjw0LeodNk=; b=m1BN0LfbN8jjVWMtKdWBCo+DnnL
	85JHleBJdq5hOk6BfUULf+lXJzLjRC91vtdc8vXhZqOhbjnKZ3pnBf6+8RAu5W3N
	oDl4p7UKszi0WAw+k7AyTdeVadw2h7XxMR9bwTe/qWCaRAI+Gm/G2J3z72LcHDTh
	AqG0/8LVAbqydgStPU4/duRUUX/tj7NxfipYn0kU0FB9euUoOlL/0ey6KdlGZ6Ib
	fjPVpx8Z9VfCgjeIrVgtXtS2cJxQKX3JxuRMHNxLhf8qebbHdpSpGHYHKx8P8Bid
	x3Z14wQW33c3GIx+Bjs+dL3RAGO6uGbwe/eC4GCv9VdFkA7nQ0wGg5cAPbQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jutvqa3up-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 06:17:46 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT6HiG94005599;
	Tue, 29 Dec 2026 06:17:44 GMT
Received: from hu-bkosuri-hyd.qualcomm.com (hu-bkosuri-hyd.qualcomm.com [10.147.255.80])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTP id 6BT6Hilk4005590;
	Tue, 29 Dec 2026 06:17:44 +0000 (GMT)
From: Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
        Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
Subject: [PATCH v2 0/3] gobject-introspection: add SDK support for GIR/typelib generation
Date: Tue, 29 Dec 2026 11:47:41 +0530
Message-Id: <20261229061744.2507846-1-bkosuri@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216071735.90164-1-bkosuri@qti.qualcomm.com>
References: <20261216071735.90164-1-bkosuri@qti.qualcomm.com>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfX3RUM11aQzvkz
 hIz+oz3WWpFZRCKyHvVCZGoLmdN0Yruo1FKa4TMvGL9aek0XBdC8Cz1MxGdGG02LrmfHMz6gGHP
 qT/C0waEh+kKx0AnpgDeIa6tetwNNhZYa63TfzQAwTlZfkSDiQhc34TOk2KEj7yp1frgW01hNru
 Gbx3Qva8ScOceEXiewC3cpUxUvo0iOt62MAhCMEdvCbJG7/2IqUqBXK8bDOZJ9xVu29e+lqobRy
 5G7HxhCsJgLIZPTgGDc1/k2DHD5hobXPY7TiuUaZtTMaJ6kZfIOYG55gX7zdnQKEu8S2QvHuduH
 Mor0QqG4elUpPkWkm6iLGBo4KTarjJVEjSiW7S5mOFMpjnpvlqsVveSGPaLfaWnlfcnWqbur47B
 A8uaV5uAvL7k41UeHZD0StEnkgTGMvPGFLykBUpMizudY0fLPCXSYKbYDhDvsXnoJyKnW4/3Pnj
 f7dOdUWQOvT5rbhFULw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfX1HYM4KnEyPn8
 VVzKUBTbI5Gk3X/h+ZJS4Sgk7/EN7qRTtZzi+4GFXXvmsDcn8zZ81NhlenY1Z6LHREswtD/Rxck
 GI8p9rUIM3PaqRNbGWPiXY9oU8PnSig=
X-Proofpoint-ORIG-GUID: 9M9bWIxEMlCzqCwSllMj-kQv_mMBEFX9
X-Authority-Analysis: v=2.4 cv=G6iJgNk5 c=1 sm=1 tr=0 ts=6b33508b cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=rqjwQaBdaUjAlTIG2EUA:9
X-Proofpoint-GUID: 9M9bWIxEMlCzqCwSllMj-kQv_mMBEFX9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1011 suspectscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290024
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 06:50:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253779
Content-Type: text/plain; charset="utf-8"

This series makes the gobject-introspection tooling available in the SDK so
that SDK users can generate GIR and typelib data for target libraries, wires
it into the standard SDK, and adds a test to prevent regressions.

Patch 1 adds a nativesdk variant of gobject-introspection, providing the
host-side g-ir-scanner and the SDK wrappers that run target helper binaries
through qemu.

Patch 2 pulls the host tooling (nativesdk-gobject-introspection-tools and
-dev, which provides the gdump.c the scanner needs) into the SDK host
packagegroup, and gobject-introspection-tools into the SDK target
packagegroup, so every standard SDK ships the tools.

Patch 3 adds an oeqa SDK test that builds a small GObject library inside the
SDK and generates GIR and typelib data from it through the wrappers.

Changes since v1:
- v1 contained only the recipe change (the nativesdk variant). Per review
  feedback, the tooling is now pulled into the standard SDK via the
  packagegroups (patch 2) and covered by an oeqa SDK test (patch 3), so the
  behaviour is built and exercised for every SDK rather than relying on an
  external image.
- nativesdk-packagegroup-sdk-host can no longer be allarch, because the
  debian class dynamically renames the gobject-introspection packages;
  patch 2 sets PACKAGE_ARCH accordingly.

Bala Sai Kosuri (3):
  gobject-introspection: add nativesdk support
  packagegroups: add gobject-introspection to the standard SDK
  oeqa/sdk: add a gobject-introspection test

 .../oeqa/sdk/cases/gobject_introspection.py   | 79 +++++++++++++++++++
 .../sdk/files/gobject-introspection/tester.c  | 40 ++++++++++
 .../sdk/files/gobject-introspection/tester.h  | 21 +++++
 .../nativesdk-packagegroup-sdk-host.bb        |  7 +-
 ...packagegroup-core-standalone-sdk-target.bb |  1 +
 .../gobject-introspection_1.86.0.bb           | 71 ++++++++++++++++-
 6 files changed, 216 insertions(+), 3 deletions(-)
 create mode 100644 meta/lib/oeqa/sdk/cases/gobject_introspection.py
 create mode 100644 meta/lib/oeqa/sdk/files/gobject-introspection/tester.c
 create mode 100644 meta/lib/oeqa/sdk/files/gobject-introspection/tester.h

-- 
2.34.1

