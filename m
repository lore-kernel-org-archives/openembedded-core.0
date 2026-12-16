Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3396.1797447028191935854
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 10:50:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=qC7Ylg7d;
 spf=none, err=permanent DNS error (domain: oak-lpgbuild13.wrs.com, ip: 205.220.166.238, mailfrom: prvs=681051a573=aparupud@oak-lpgbuild13.wrs.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFmwoe3297678
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:50:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=STYAMQjgV
	6/NtrOp8ET8y75eOW8M4dvRGF17fZq0kCI=; b=qC7Ylg7dmBidtZfXz5gkGBnH1
	RQIF25f+UCocn+MXbZNObgU8m0G+2VJK61UPcziCq8GMiL6ILSC240wkHN4fl/w0
	Mk2fyZhs8mTlHC4QhRyNQT2phZtUAci6QTM+4flgQnsKS7V2JAYGeCwEdwFCimif
	ITWcxkWDQPsvqNJkqYDjOdfLbXhSaxY71dKo3eQITFNUyPcThOaY1IBn0+148ZPV
	Ngv3j7aFifPejkFly6BG4j7xGidFpwS1xKhEQrEX4FpBnhUWrutdGRL8gcaYq2Lp
	FORf/WAqJGl53RO25azRj/Be5g05xbE+29yn92WBLKWonDnkMEGDLNpgl0k2w==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh6nhnnxa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:50:27 -0800 (PST)
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Wed, 16 Dec 2026 10:50:26 -0800
Received: from oak-lpgbuild13.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Wed, 16 Dec 2026 10:50:26 -0800
Received: by oak-lpgbuild13.wrs.com (Postfix, from userid 1762445442)
	id D9E564BC039E; Wed, 16 Dec 2026 18:50:26 +0000 (UTC)
From: Abinav Parupudi <abinav.parupudi@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <Randy.MacLeod@windriver.com>, <sumanth.gavini@windriver.com>,
        "Abinav
 Parupudi" <abinav.parupudi@windriver.com>
Subject: [PATCH] cdrtools-native: ignore alpha releases in the upstream version check
Date: Wed, 16 Dec 2026 18:50:24 +0000
Message-ID: <20261216185024.1754686-1-abinav.parupudi@windriver.com>
X-Mailer: git-send-email 2.52.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NCBTYWx0ZWRfX4PB+kbyJiDRv
 dlBTIMozcAkZgI6MjXuWYK8gy+MWkdeX5IkUqkwWnOB9jJqyHinn1puWp0il6DlFpHgSR4I42FT
 o7PrFjTPZQvFOYIksfauUwlNTy0OUUrkbv3tHRfmoJbPh2XVd7eY
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b22dd73 cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8 a=7LH3LDlmm6k38Nak-isA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: azguPZ1bvGJ-gzb90xTSa1UcAuJQmCXf
X-Proofpoint-GUID: azguPZ1bvGJ-gzb90xTSa1UcAuJQmCXf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NCBTYWx0ZWRfXx1LHmZEJ7RMy
 cVuOCkRaxpNZz6cXYgCUgx1BgYUZuQsBDkYyk9aSvN+3b7RUd51g/YOXtIkPiaOdBpGuhHgEUP9
 o81iJCyCNGf+dzvhZ6zCjhmPFPq5I/33NmQCs3kSSIjPbosRN1wFXTjEhpQ50n2Ueao63G9SzYN
 doLt+Z/K0Oi2ExvLJ6AvEebx+XzIVJKrlOI5lxpT0L9tB9GndZdEUmTvz6xQCyjoChUOOM0oboN
 G+xmc1pWnmH2Jy6fLXFD7NaysuwXIFAbegycIKiXe04VBADGClZJmVyk2paLkhDbBYDIQVrGdTI
 4KTmFQjYhcXK4DiYRRHy8fjfR7BzNsgqWEu3bci8BeeL/VYWkh/DbvUOQMenlzAxLh3w/G66Pmn
 OCbgbpRwBhO/GFwbDrR8NpsoUqVxeAxcjg+qrRxPT2zTdfOnGHu/pgu5q2oRpTamMSUI+Gb2Fqi
 Oa1q01yfzHrcgcLLL0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160074
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 18:50:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253115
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
