Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3125.1797446220231136712
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 10:37:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=dqw8em4j;
 spf=none, err=permanent DNS error (domain: oak-lpgbuild13.wrs.com, ip: 205.220.178.238, mailfrom: prvs=681051a573=aparupud@oak-lpgbuild13.wrs.com)
Received: from pps.filterd (m0250812.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnBGo2681172
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 18:36:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=STYAMQjgV
	6/NtrOp8ET8y75eOW8M4dvRGF17fZq0kCI=; b=dqw8em4jSQolhH7/J7Z/kPpib
	yAs6T1QUMSD5nEnwNID1FdUqPKEcv3/yZPeW4/PyE8tZTDyxzbAXglpKjuUo6beK
	7q+n7ljls4oWyHHnx1WtQA/HGapAHKUOplMQeJuzyj2l0ljEuxwAJnRwBHu1izXN
	T1oLUPWA9YBPesf+HjGjg3Xo3dlj/7AGPpcrXza5zQCIDhE8MqkxKGUQDpSwnnag
	0Qixo3MAc2ggB+iBuHtr7bBG3WUxYfU3d3i4r5b656ZhXP93vZvaRiofF9rVdeQs
	yu2YG+0sra+Ol6zC7Y5GQIggJTF+50hZiffdaNR6K9QdpxmsFZCgbS2dP+4ZQ==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jgyat63r1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 18:36:59 +0000 (GMT)
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Wed, 16 Dec 2026 10:36:57 -0800
Received: from oak-lpgbuild13.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Wed, 16 Dec 2026 10:36:57 -0800
Received: by oak-lpgbuild13.wrs.com (Postfix, from userid 1762445442)
	id BF0704BC039E; Wed, 16 Dec 2026 18:36:57 +0000 (UTC)
From: Abinav.Parupudi@windriver.com
To: <openembedded-core@lists.openembedded.org>
CC: <Randy.MacLeod@windriver.com>, <sumanth.gavini@windriver.com>,
        "Abinav
 Parupudi" <abinav.parupudi@windriver.com>
Subject: [PATCH] cdrtools-native: ignore alpha releases in the upstream version check
Date: Wed, 16 Dec 2026 18:36:51 +0000
Message-ID: <20261216183651.1753840-1-abinav.parupudi@windriver.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NCBTYWx0ZWRfX8jq/dw6VzhQT
 VWZ185eKGp9jD3Cr3GGfH7qS1aGiExNuEddJl9LMSCwCFzRzp+bqa8mQn42y/8Gsen+m6+FzFoW
 r58TbwyXHWAKKEjB00ZYOQ+KrYcLO2C3QgXGPDGdpjDXUDicTJ+0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NCBTYWx0ZWRfX4Pxb2Is9iPeN
 1aj9x5vzvhd4DlNMyHoKbRoZPe96ZOo89b+0DsgvJEmoejTFpuGgdmH5sySNgzrRe9Fv4kGC9K0
 /Zh43vzJs8wVdGJHIsFrfyJB9hLEiFhEpVVFfY1afVk+TKHSNk/cOKFLSsupmwkPihy+RLi235y
 0esO8KEZXBtd6PD6VtzuCJry7POHWu+ie4cxJNvjCadUZz7KJmD3ZCTCOQVotEZVoD87RpOppKp
 pFCi9AMxOYIFSYv6Ytc+pBEfOFmh06esJZR/U/cwySKDEfmtKs4UMUq7IiB6sst+lJoKyLfN1fK
 o6vI9THiNiNm8z112z89E5aOBlIT6yd5tXg89voPjeJgur5gX40CSV5ZSVlNtaqaJ6TP/CIoAP4
 L3BsYjhOfvLaLdPgH1C+Sj1ondr6E7zmrO9sPeol1k/eCSsGMsFpx77UEgFJhLJpOF5UYWXo60g
 Pri2oP5rhf4WQtAof8A==
X-Proofpoint-ORIG-GUID: ajVYjlGA_QwZmGnjINHjluXaMeDL9eJP
X-Authority-Analysis: v=2.4 cv=MJ31C8Zl c=1 sm=1 tr=0 ts=6b22da4b cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=fTW__CHxibyLmBMfj2wP:22 a=t7CeM3EgAAAA:8 a=7LH3LDlmm6k38Nak-isA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-GUID: ajVYjlGA_QwZmGnjINHjluXaMeDL9eJP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160074
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 21:10:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253119
Content-Type: text/plain; charset="utf-8"

The SourceForge files page for cdrtools mentions cdrtools-3.02a09, an
alpha from 2017, in its download banner. The version check picks it up
and reports it as the latest release, so AUH proposes an upgrade from
3.01 to 3.02a09. The proposed upgrade fails to fetch, because the
tarball lives under alpha/ and not in the path used by SRC_URI.

Upstream has stopped developing cdrtools. Its README says to use
schilytools instead, and 3.02a09 is the last alpha. Restrict the version
check to plain numeric versions so alpha releases are not reported.

Tested with devtool latest-version cdrtools-native:
  before: Latest version: 3.02a09
  after:  Latest version: 3.01

Signed-off-by: Abinav Parupudi <abinav.parupudi@windriver.com>
---
 meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb b/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
index 231f5cdd28..d716c18968 100644
--- a/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
+++ b/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
@@ -20,6 +20,9 @@ SRC_URI = " \
 
 SRC_URI[sha256sum] = "ed282eb6276c4154ce6a0b5dee0bdb81940d0cbbfc7d03f769c4735ef5f5860f"
 
+# Upstream is abandoned; ignore the 3.02a* alpha releases listed on SourceForge
+UPSTREAM_CHECK_REGEX = "cdrtools-(?P<pver>\d+(\.\d+)+)\.tar"
+
 EXTRA_OEMAKE = "-e MAKEFLAGS= CPPOPTX='${CPPFLAGS}' COPTX='${CFLAGS}' C++OPTX='${CXXFLAGS}' LDOPTX='${LDFLAGS}' GMAKE_NOWARN='true'"
 
 # Stop failures when 'cc' can't be found
