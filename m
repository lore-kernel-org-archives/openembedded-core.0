Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9306.1797423821154719997
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:23:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=TjgG0uFI;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=OMVR4UIn;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: dmitry.baryshkov@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb8rV2935588
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:23:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=mHh8B5hiNLzRxX9ISvnuSxDcUkwJDLB7gzc
	kux7ffl4=; b=TjgG0uFIuofXcqKGA+4+Z3cDptxdwZjrnGdkaEB9BftLWIhVN0W
	U8iQXQKne/mafh/bq/7XfQa9WVi7uq5dGf/Ys3dkHe/UQV6R6QOAl1Z5IXdPlKlW
	wlqRClV5xzsg4fb4oelDy2syIxcnvSxiHWZRrdVVEqcniS3BMSVUlbXBweZ87boc
	vkEwaMHh++wFpPtks20eiO/R4O0OthlEHVS2Q8cntQnqygCZDQKULypj+eijRltQ
	m7a9w+GM53YZo1qGfJXCCqKhMJBe/f7A3r/Ed7uUvcZJ888RgpL1sLJknUkJAwvB
	Ppox5+6wH96er8OcEuzP2rkSL1s/8B4KPxg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gu2p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:23:40 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536778a8137so34703861cf.2
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 04:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423819; x=1798028619; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mHh8B5hiNLzRxX9ISvnuSxDcUkwJDLB7gzckux7ffl4=;
        b=OMVR4UInQb6CnweUMj3JMQUGhCLCTrD+PfURV42js4sRoZLYshGt8em4zrjCvhaFbU
         Jv7jMkkx65+Q4v7FA7B1+iJqSwhJTAIVlEHwBXK18Z8ysHwK/Roc6c0Rczmy7U2VN9Pd
         to7L3OZ5qzAxSicUmFN9k3k1qUtKhB07E2WK0SIezYMKNB1CHq3cL5/naKT65nfIL8LB
         97tBDs7cGPf/qmFWUOi7suMAvw4dnGU+nhfYlT8pAl/Nw/BXnu7nUrukl1/uhPB0Gv6R
         uOBBPMYqHgTGZ1eCZKdd8fxvxeTyeoJr/cQifMEGnflSSKgIBSkvihywkMpoIg4tE6y1
         /giw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423819; x=1798028619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mHh8B5hiNLzRxX9ISvnuSxDcUkwJDLB7gzckux7ffl4=;
        b=l1Ky3bIG7oqtuloo5xOmwHcOEZJdLc7rTVxsMczx/Xeuu4+BFMtCTcNfAMYVwCwh+A
         yt6PtoNkjbLSHfUAr20I/AQGHrX+RRB3h+zlga81kmz2EG3ipW15OJ4sCS0xUAcdb+Uh
         dsEXuJRmjANAogJWj+h4ISI2v1kl+k6BQw3PdVsslJ/SZ1gNu7bh+Z+WPfV4upX2ea3q
         iUfAiLrFUrK8YVGdTXjCNm9Ph4RYeVEi+Tunp1I7KW5zrpUeEBWX9VDaIHyoId8EHRwb
         eC9mQtGWCk+17iP2/JDanhtTx9ZkwH8St8C1jKlmMPc8a71KBJCkcYqtNuucMmavE9i+
         EQWw==
X-Gm-Message-State: AB4q+uHLl3tiadGg2kGVS8eiz85xWhufqUTPeg7g5ap8MXQU3yYMj6Li
	YdQQNhUcyVml2IRrClQFNbYiI03iVrxuCJhYU41+RxZYKqLxcu86WI0iMzp/duBciBodNvI31je
	WNWool400Km8uxrFLmVduBtaooxTdoWacDEENihQK1TAAke9k5AXEmjo/7Xcy68RQg1DUK/xnNB
	8BQO5ckCXlhKH1Ju4=
X-Gm-Gg: AZFdTZee5e/QBoH/8pyCzwSCmNbR37YWkhdAYHcQnMzqvj8u2BjKQjT8/kREp30w9R5
	+PGek5ZOOB2RD+xSe/dL45KBhOa5VAYJw8i4u4WRy9d/tA7EsHxkWWf4OHjYbHv6d0rPhNGdYQS
	3nbqzYwII4cvdU9YLMOCNTER5wR/rKT+SkjyKBEtlKDQJWSh8GEggYgOX+UQu5MNBjCR3WBJx7k
	7CGCyIyey1H2JnMl2ePPqTojcTKaxxo7MnPUf9JAsdtzHtx2YjxwYVWvGBsNQeVp7ZEM4Jg38de
	qL9rtJ9L3PLcysZtaaGu32321rHx188YtCVdYxW2zqLLr2POF5Wg+E6wsR3G5XhWIwbJ0PnFOcL
	m6B7E3XHYOjTysC2Hfqj5qnn3qG8fCS7hdHNJH3cNQ/8NANRnZdkcWL+9hSysBt1a/vYWgM61vN
	/QDP+tQJ6qg1hlkGmSL0j86DSoGinj69hPK5ApExNj5YkUyG5XBMAsG+e/Oxb1UF7j+ie4YFol
X-Received: by 2002:a05:622a:1a8b:b0:55f:4ae0:e069 with SMTP id d75a77b69052e-5603fe3aa86mr30996451cf.19.1797423819225;
        Wed, 16 Dec 2026 04:23:39 -0800 (PST)
X-Received: by 2002:a05:622a:1a8b:b0:55f:4ae0:e069 with SMTP id d75a77b69052e-5603fe3aa86mr30995971cf.19.1797423818557;
        Wed, 16 Dec 2026 04:23:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272419sm1193976e87.8.2026.12.16.04.23.36
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:23:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] buildhistory: handle images without packages
Date: Wed, 16 Dec 2026 14:23:34 +0200
Message-ID: <20261216122334.802910-1-dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2282cc cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=varjLVW4GY6quNpQZ-kA:9
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 9EtTcT7tBuvw0fwt3w1LX9TVszFo0077
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX12sUPoFKOWBA
 PuJiTckM2Bd2hyJVnHBBAxCQorRWgIhGR37GUCX3PLF6wo4JJwfenkJ549u9XclODfo6QkHNFtO
 XQuKN4ageISAnQKAKEZxJSJ3+Nyqx7k=
X-Proofpoint-ORIG-GUID: 9EtTcT7tBuvw0fwt3w1LX9TVszFo0077
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX7vTp6jd2FG/a
 gGKUMhJjggfrmB7IyZGzjgFJetOl3mXwWGNslj6oaJWRXjqOtkjbEmSBxBrrgC+2J/uUIvIzaai
 s2mzOJVaBbjpOs1MbIBQWRc/Yc5uzk31Tq/2yTLI+YsNGxXPv+GmwUJ13M75dul1J/axci1ju/i
 iSdRIWAbPV+69ZbM6FCSvRgx8DmxYkpIt8V1ak6vlIbFbMLdHlAlhQ5I6RBo5EJ71X4366I1e1R
 2UDZ7IsoKDpSqhRK1UxTXDuOzq+dw/Lo+VSsm7hPVvMZ7DjdJTxB8oPf87c/DOnPo0HskzJ1u1s
 Cv+6E9ozzBtHdPjGkRCTrPoTXCzBT8FD/H8VLy6736n64nDGEw/SyIaWunSjFyDNrWw/X0YGvVN
 HmYP2EWc0ylbhmFmjsiTrTvGnXee9HctxHBtjSQEWpHuwjxztPABAcb+zkZ48GFDaOHnTa91VWF
 g4LEZvUpoYLsCBaD40Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1011 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160049
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:23:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253090
Content-Type: text/plain; charset="utf-8"

An image installing no packages, such as one containing only an EFI
System Partition, fails in do_rootfs when its machine has no pkgdata
directory yet, which happens when nothing else has been built for the
machine:

  ERROR: Unable to find pkgdata directory .../pkgdata/<machine>

buildhistory_get_installed calls oe-pkgdata-util to read the package
sizes and info even for an empty package list, and oe-pkgdata-util
fails if the pkgdata directory does not exist.

Skip the lookups and write empty files when no packages are installed,
as is already done for installed-packages.txt.

Fixes: 51c24904cc1b ("classes/buildhistory: optimise getting package size list")
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 meta/classes/buildhistory.bbclass | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/meta/classes/buildhistory.bbclass b/meta/classes/buildhistory.bbclass
index ce6ef8971a9e..dddebe0bd6b2 100644
--- a/meta/classes/buildhistory.bbclass
+++ b/meta/classes/buildhistory.bbclass
@@ -486,15 +486,20 @@ buildhistory_get_installed() {
 		pkgdatadir="${PKGDATA_DIR_SDK}"
 	fi
 
-	# Produce installed package sizes list
-	oe-pkgdata-util -p $pkgdatadir read-value "PKGSIZE" -n -f $pkgcache > $1/installed-package-sizes.tmp
-	cat $1/installed-package-sizes.tmp | awk '{print $2 "\tKiB\t" $1}' | sort -n -r > $1/installed-package-sizes.txt
-	rm $1/installed-package-sizes.tmp
-
-	# Produce package info: runtime_name, buildtime_name, recipe, version, size
-	oe-pkgdata-util -p $pkgdatadir read-value "PACKAGE,PN,PV,PKGSIZE" -n -f $pkgcache > $1/installed-package-info.tmp
-	cat $1/installed-package-info.tmp | sort -n -r -k 5 > $1/installed-package-info.txt
-	rm $1/installed-package-info.tmp
+	if [ -s $pkgcache ] ; then
+		# Produce installed package sizes list
+		oe-pkgdata-util -p $pkgdatadir read-value "PKGSIZE" -n -f $pkgcache > $1/installed-package-sizes.tmp
+		cat $1/installed-package-sizes.tmp | awk '{print $2 "\tKiB\t" $1}' | sort -n -r > $1/installed-package-sizes.txt
+		rm $1/installed-package-sizes.tmp
+
+		# Produce package info: runtime_name, buildtime_name, recipe, version, size
+		oe-pkgdata-util -p $pkgdatadir read-value "PACKAGE,PN,PV,PKGSIZE" -n -f $pkgcache > $1/installed-package-info.tmp
+		cat $1/installed-package-info.tmp | sort -n -r -k 5 > $1/installed-package-info.txt
+		rm $1/installed-package-info.tmp
+	else
+		printf "" > $1/installed-package-sizes.txt
+		printf "" > $1/installed-package-info.txt
+	fi
 
 	# We're now done with the cache, delete it
 	rm $pkgcache
-- 
2.47.3

