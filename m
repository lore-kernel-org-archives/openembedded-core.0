Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.958.1798570917620980478
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 11:01:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=J4mYx6Uc;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.180.131, mailfrom: vpuar@qti.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTJ1ubr4012671
	for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 19:01:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=G8q5uhYuEgvf+CvfIeawKr
	+dvEOMgYsxWKGv8p9luTs=; b=J4mYx6UcX7u9jQNBLTqNGNLdNO7M8PuwBUppey
	NMC2ixL9apJ2YB0MFj1Yg7RhEz2zIa18GiT4Xln/AFGVj4PqwTu7113U0gHWR/H1
	DZy06d1CsuPt/pIxWrBAY8fjI3ink37k3veOA9dIayCGZVJ3jtrQfIvhBk7OxDc0
	/nITrEH9CggAnTonwT38WKk8EpPGCQnbyxWRrSC86PUpKx3hd+mVe5O90J+WIyS2
	RIoCVYpLzCwg9hV7P239nr5bRH0lVd5uR1AQ4yW0FYsb9M1vDR0rEFtKWZpppi4r
	bRCzRM+vfaQRkErSI2dcXZgjtj+8CKFaSVEB+lXj3ctz4ccA==
Received: from nalasppmta04.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm0016-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 19:01:56 +0000 (GMT)
Received: from nalasex01a.na.qualcomm.com (nalasex01a.na.qualcomm.com [10.47.209.196])
	by NALASPPMTA04.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6BTJ1twn2573268
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 19:01:55 GMT
Received: from hyd-e160-a01-2-03.qualcomm.com (10.80.81.91) by
 nalasex01a.na.qualcomm.com (10.47.209.196) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 11:01:54 -0800
From: Vivek Puar <vpuar@qti.qualcomm.com>
To: <openembedded-core@lists.openembedded.org>
CC: Vivek Puar <vpuar@qti.qualcomm.com>,
        Dmitry Baryshkov
	<dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 1/2] linux-firmware: fix licenses of qca6390 and qca6698 BT packages
Date: Wed, 30 Dec 2026 00:31:34 +0530
Message-ID: <20261229190135.1234452-1-vpuar@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: [10.80.81.91]
X-ClientProxiedBy: nasanex01b.na.qualcomm.com (10.46.141.250) To
 nalasex01a.na.qualcomm.com (10.47.209.196)
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX6kOCNQEsQo1K
 I1m0Csn8KGG3ofXt4VQcC3TItWw4v73CFpmgWbXO2le8T7eBB7i3QAm54z5VjmxsNBGkyNm+Mcl
 FlzdfyX6KO4xiPTlfB9Z2mwtpsNVBLU=
X-Proofpoint-ORIG-GUID: kF5vruamNMP4-QduRfv2QsoSMspCRdMO
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b3403a4 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=KqM8su6xhIYA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=IrG-Bm4hmqrfhG0YIoYA:9
X-Proofpoint-GUID: kF5vruamNMP4-QduRfv2QsoSMspCRdMO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX57rAS80lSM+f
 UX0wBnXv/HuBjU7tlHI3/ETLp8KNs/19aNpFDsGRTZ3Im33D8TN6RCADa8tZqTXVjHPa9rTei0I
 Ov1ldhAYm9H/1zoU5QAIz67uJhVhjydUWYB+hJDA9WI7p41JRr32LuCG1c9L/pvtrb1WZJfRYwA
 CpT1C5A89zSf+IDhPnIUtVj/0Xznm8yxKV75F0ccbpErYznK9maUK3gKsp3QrHOEQXYDgACNHES
 lC98ZMrbzPe+tUjPy+9iIEjPGP3WmkjhjD6M+pbu+bV4I6RD2T8pcSXhhGKaSel00fuPSURgzxZ
 87tqYfPQOZgMjSa0BWuRg+S/p/JAMnvNQiP7AG99ShJkXq/tK2C/rk6X9VDs9sG5yq5Omawfi9J
 xnFlJNo03XMIiGx4VrGXCGm5LyEoWoxEYVumpr8HDWuhIOQcMtBpEZxax+nAH1s+ROeEjc9S4NB
 o8ogf/mpa4hxyax2Dqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 19:02:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253802
Content-Type: text/plain; charset="utf-8"

WHENCE lists the QCA6390 and QCA6698AQ Bluetooth firmware under
LICENSE.qcom, not LICENSE.QualcommAtheros-ath10k. Update LICENSE
and the corresponding license package RDEPENDS for ${PN}-qca-qca6390
and ${PN}-qca-qca6698 accordingly.

AI-Generated: Uses Claude Code (claude-sonnet-5-5)
Signed-off-by: Vivek Puar <vpuar@qti.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../linux-firmware/linux-firmware_20261124.bb             | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
index 1a45da7f9a..1de663a106 100644
--- a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
+++ b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
@@ -975,8 +975,8 @@ LICENSE:${PN}-aic-aic8800d80n = "LicenseRef-Firmware-aic"
 LICENSE:${PN}-qca-qca2066 = "LicenseRef-Firmware-qualcommAthos-ath10k"
 LICENSE:${PN}-qca-qca61x4-serial = "LicenseRef-Firmware-qualcommAthos-ath10k"
 LICENSE:${PN}-qca-qca61x4-usb = "LicenseRef-Firmware-qualcommAthos-ath10k"
-LICENSE:${PN}-qca-qca6390 = "LicenseRef-Firmware-qualcommAthos-ath10k"
-LICENSE:${PN}-qca-qca6698 = "LicenseRef-Firmware-qualcommAthos-ath10k"
+LICENSE:${PN}-qca-qca6390 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qca-qca6698 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qca-qcc2072 = "LicenseRef-Firmware-qualcommAthos-ath10k AND LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qca-wcn3950 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qca-wcn3988 = "LicenseRef-Firmware-qcom"
@@ -1175,8 +1175,8 @@ RDEPENDS:${PN}-qca += "${PN}-ath10k-license ${PN}-qcom-license"
 RDEPENDS:${PN}-qca-qca2066 += "${PN}-ath10k-license"
 RDEPENDS:${PN}-qca-qca61x4-serial += "${PN}-ath10k-license"
 RDEPENDS:${PN}-qca-qca61x4-usb += "${PN}-ath10k-license"
-RDEPENDS:${PN}-qca-qca6390 += "${PN}-ath10k-license"
-RDEPENDS:${PN}-qca-qca6698 += "${PN}-ath10k-license"
+RDEPENDS:${PN}-qca-qca6390 += "${PN}-qcom-license"
+RDEPENDS:${PN}-qca-qca6698 += "${PN}-qcom-license"
 RDEPENDS:${PN}-qca-qcc2072 += "${PN}-ath10k-license ${PN}-qcom-license"
 RDEPENDS:${PN}-qca-wcn3950 += "${PN}-qcom-license"
 RDEPENDS:${PN}-qca-wcn3988 += "${PN}-qcom-license"
-- 
2.34.1

