Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15179.1796883858242772108
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 22:24:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=nkbBjIGW;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: kumaranu@qualcomm.com)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA60c0L235149;
	Thu, 10 Dec 2026 06:12:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ROXEf04ktBb38e/ZaGzLhHEGeWpQ/EoOZfJ
	/al2I4hA=; b=nkbBjIGWRuFOPwSU5Wl3dKI16JgjlnUQkGdhkMr9HH1akbhvYOo
	SC0agWQytpQjx6zHBKyLjyrkT4qxTd21yZxobH+H5t6kZpIPw+miC09PGh7M4Ms8
	OwyZF8196sUWd7jwewx6E9i65Tk61sPZlMEKhu20zqdJCVa7btDABqCpPrwMjuxP
	8PUvxt1huLBQqxUw6UF7FqGwRAI+2ksLo64guXDvfZzU6Yp/1GdIJLTh61AkOht3
	C2DkMgF6E9YGKpiHFb0nGcInN8kXUrM7520DssxIZCg6g7UTQij4k1rhAhBQcNwk
	giE6YpmzzDp9iD2XCnuohNKDV3A6kO7dVbw==
Received: from nalasppmta04.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkah6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:12:03 +0000 (GMT)
Received: from pps.filterd (nalasppmta04.qualcomm.com [127.0.0.1])
	by NALASPPMTA04.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6C2lQ373753;
	Thu, 10 Dec 2026 06:12:02 GMT
Received: from hu-devc-lv-u22-c.qualcomm.com (hu-kumaranu-lv.qualcomm.com [10.81.89.194])
	by NALASPPMTA04.qualcomm.com (PPS) with ESMTPS id 6BA6C2Qt373743
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 06:12:02 +0000 (GMT)
Received: by hu-devc-lv-u22-c.qualcomm.com (Postfix, from userid 4187942)
	id 1939E6B7; Wed,  9 Dec 2026 22:12:02 -0800 (PST)
From: Kumar Anurag Singh <kumaranu@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: khem.raj@oss.qualcomm.com, richard.purdie@linuxfoundation.org,
        Kumar Anurag <kumar.singh@oss.qualcomm.com>
Subject: [PATCH] pipewire: enable bluez-lc3 codec PACKAGECONFIG
Date: Wed,  9 Dec 2026 22:11:59 -0800
Message-Id: <20261210061159.467692-1-kumaranu@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a42b3 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=nO8PVpYzLHfggZRiyw0A:9
X-Proofpoint-GUID: 81_AUZ76-Rx_w0bTCQ2ZkWG9DkT38BiC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNCBTYWx0ZWRfX6CM7Mx2Q6ANn
 4OdaZLxExumCsfIxMjgrf7qjN306oKF7rEnn0S4dzoT0AGPAa5Bl0a8Ep0d5McRYfcoucNaHaf1
 8Lg68N+1CYUZx43UE7BPD3qZf6VNxNk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNCBTYWx0ZWRfX8u9CTaeoOZtQ
 n1iYgjKsbHQkqnHR3o5wOWyH6loKvuntmJhTZNlQyC8efmB+7NRn9ZS/m1Z22oVHQBOHZ6BynI5
 a5a6XVtCxDWc0fm2fzyvS7lPRjV8Nnw+qV/OKMa0Vawaq5NGVCe1YNhjAh/I6wpUUzRhs8nwzAc
 rutlIYaOegV6hKu422tKOxejQkWVtiQ9KY8ezJ39FFWhVVyJPF0DHvULM4TK0cal+8GBzZS1Iq/
 C+mRpnF/fTF+1909qisvjpe9rUCk2tC6xIw50xKS7Lb1lq9le5VDpNbmzUpmJSiJbPyITscGcSw
 92pElosYATH7oMM99ro+Jkzy0DgW3HHM08yQoCYpReKrD8kitgEzcN5a6Y6CDEbVGLrEFTVAsj5
 7ONMuLgqEQc7bSouAo77oxJihiyeSrOEgCI6RSsb5KVpRIg9deyKKDdW65MZVM/Xns+hUTL7meM
 UPAG5ckJp4Emk1GuZ0A==
X-Proofpoint-ORIG-GUID: 81_AUZ76-Rx_w0bTCQ2ZkWG9DkT38BiC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1011 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100024
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 07:25:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252494
Content-Type: text/plain; charset="utf-8"

From: Kumar Anurag <kumar.singh@oss.qualcomm.com>

The bluez-lc3 PACKAGECONFIG flag is already defined in this recipe
(mapping to -Dbluez5-codec-lc3) but is never turned on, so the LC3
Bluetooth codec is never built even when 'bluetooth' is in
DISTRO_FEATURES.

Add bluez-lc3 alongside bluez when bluetooth is enabled, so LC3 is
available out of the box for Bluetooth audio devices that support it,
the same way it previously was in meta-openembedded before the
pipewire recipe moved here.

Signed-off-by: Kumar Anurag <kumar.singh@oss.qualcomm.com>
---
 meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
index 0000000..0000000 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -93,7 +93,7 @@ FFMPEG_AVAILABLE = "${@bb.utils.contains('LICENSE_FLAGS_ACCEPTED', 'commercial'

 PACKAGECONFIG:class-target ??= " \
     ${@bb.utils.contains('DISTRO_FEATURES', 'zeroconf', 'avahi', '', d)} \
-    ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', 'bluez', '', d)} \
+    ${@bb.utils.contains('DISTRO_FEATURES', 'bluetooth', 'bluez bluez-lc3', '', d)} \
     ${@bb.utils.contains('DISTRO_FEATURES', 'systemd', 'systemd systemd-system-service systemd-user-service', '', d)} \
     ${@bb.utils.filter('DISTRO_FEATURES', 'alsa vulkan pulseaudio', d)} \
     ${PIPEWIRE_SESSION_MANAGER} \
--
2.43.0
