Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.91946.1797301721948077248
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 18:28:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Fh+oiImP;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: jinwli@qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6XX43178394;
	Tue, 15 Dec 2026 02:28:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=nFHDUDctqs8vFRfjQgjbmcoWaF69FK+i2Wk
	ZuZPjAek=; b=Fh+oiImPMv2oQHgEtaVs8ebNoZKQ3dyOsD4cOeLbnuc6cZEfYNg
	l/+ci4+Y44mwM1YuMBtB6FgTrrXSfTtDIIrZduylMOdKD/zaRHopum8vB7IFZOPi
	phSbBkFdWCLV3naZvYvMjKFLwlhmIjZjxnx67j7tNt0uXO0W+dTgAA/2nfvGVwCG
	IW9amGHAiR1MQ/2Nm7EbDQTaY9z3pyvXcWPSAut5u/e3zxsps7ukxdzNqokP1fc7
	MyEytHsgRfpKONcymDIyfMaLkABzsp6MYkJJzgAPxIroiva1af9xdP74t5STINBA
	JIvhjgJmpS+DgYglBpNc0B25lPA6DgsEaFA==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98bm2h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 02:28:40 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF2ScGj1739196;
	Tue, 15 Dec 2026 02:28:38 GMT
Received: from bt-iot-sh02-lnx.ap.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BF2SbWU1739190
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 02:28:38 +0000 (GMT)
Received: by bt-iot-sh02-lnx.ap.qualcomm.com (Postfix, from userid 4467392)
	id C34F02458E; Tue, 15 Dec 2026 10:28:37 +0800 (CST)
From: Jinwang Li <jinwang.li@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org, yoann.congal@smile.fr,
        bastien.jauny@smile.fr
Cc: cheng.jiang@oss.qualcomm.com, wei.deng@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com
Subject: [OE-core][wrynose][PATCH v2] bluez5: Fix use-after-free in connection_lost
Date: Tue, 15 Dec 2026 10:28:23 +0800
Message-Id: <20261215022823.3537859-1-jinwang.li@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20a5d9 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8
 a=1n5PlS_wyuPoyRF2LgEA:9
X-Proofpoint-GUID: NdMRPSSGkFQjx5lZdfc9-3AWB_PIEU0c
X-Proofpoint-ORIG-GUID: NdMRPSSGkFQjx5lZdfc9-3AWB_PIEU0c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwOSBTYWx0ZWRfX3BKLKQISCnkU
 XbevPFetKzdKmXiMuxE5v4xLU9bYOPYq+QojQkMjZnjiHjy48HnzsC95enVY0DZL8s6yxw/Wnxb
 xayE7nf+Idku1tE5SQJ3jUf3EgJE9FZoX0574zgYjkJPmHi/Tmei9RTVaJz5JzpP2VGYq1iOjI2
 gNi3u48ILdxxCuxvjWB2tlumE34qNvR+lYqJ07H8ljOsaa21HBVOUnUnwwv9BhTcIsJ5yZ7nt1v
 Ha5TBpLxo0B5ZIkYtkyzMFyYxCjY2qKlab4M3mJZyWO6BfOz3RyG4qJtWPV5eUI2nFEW6J4xAWa
 0zmRpDYXljfKV5kqMusQ337dbwJsEPVyxuIBcXGT7vtzaFh2uUC6CIkNZVj8kvCt7z/XKYk9V0y
 3mDti2zQqq1z6+CPcz36OOFxGpESdmwLDY8eiCyrZ3xCbZS2YDw4TE+V9R5aoM9ba1G4TPEq3s1
 GdH1NTu18BQp6XUjrjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwOSBTYWx0ZWRfX3o7Kipi8vl2N
 dnAAPgiQ7keRiG5B8ORPfamFuJp6bDkemipaD6UthWYJwUC/0VLnMIPR32JlC0xEEs45CNuqcoB
 /zZQrxCvro5zWxJNpBZd4wcImZEsHOo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150009
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 02:28:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252855
Content-Type: text/plain; charset="utf-8"

Backport a bug fix for a bluetoothd crash that occurs if the devices
disconnect before the discovery response is received.

Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
---
 meta/recipes-connectivity/bluez5/bluez5.inc   |  1 +
 ...ix-use-after-free-in-connection_lost.patch | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch

diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc b/meta/recipes-connectivity/bluez5/bluez5.inc
index 7583b34fa6..8d44193fa2 100644
--- a/meta/recipes-connectivity/bluez5/bluez5.inc
+++ b/meta/recipes-connectivity/bluez5/bluez5.inc
@@ -84,6 +84,7 @@ SRC_URI = "${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar.xz \
            file://CVE-2026-19774_p1.patch \
            file://CVE-2026-19774_p2.patch \
            file://0001-avrcp-Abort-continuing-response-on-fragmented-CT-rep.patch \
+           file://0001-avdtp-Fix-use-after-free-in-connection_lost.patch \
            "
 S = "${UNPACKDIR}/bluez-${PV}"
 
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
new file mode 100644
index 0000000000..1b1c0adc1b
--- /dev/null
+++ b/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
@@ -0,0 +1,43 @@
+From 7f097a4c0867a0dc2a8e8a2e3d567c09f0cbd98d Mon Sep 17 00:00:00 2001
+From: Jinwang Li <jinwang.li@oss.qualcomm.com>
+Date: Mon, 16 Nov 2026 17:07:19 +0800
+Subject: [PATCH] avdtp: Fix use-after-free in connection_lost
+
+A sink may start reverse discovery when processing a remote stream
+configuration. If the signaling channel disconnects after the stream is
+configured and discovery holds the last setup reference, stream cleanup
+frees that setup before the pending discovery callback runs, causing a
+use-after-free.
+
+Complete discovery with the disconnect error before releasing streams
+so the callback runs while its setup is still valid.
+
+Fixes: 02877c5e98b8 ("a2dp: Add reverse discovery")
+Assisted-by: Claude:claude-sonnet-5
+Upstream-Status: Backport [https://github.com/bluez/bluez/commit/43de1efcb453ec401c2f2ae09682486b4f3e1ff3]
+Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
+---
+ profiles/audio/avdtp.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/profiles/audio/avdtp.c b/profiles/audio/avdtp.c
+index 56d27b973..b8d9b8e94 100644
+--- a/profiles/audio/avdtp.c
++++ b/profiles/audio/avdtp.c
+@@ -1158,11 +1158,11 @@ static void connection_lost(struct avdtp *session, int err)
+ 	ba2str(device_get_address(session->device), address);
+ 	DBG("Disconnected from %s", address);
+ 
++	finalize_discovery(session, err);
++
+ 	g_slist_foreach(session->streams, (GFunc) release_stream, session);
+ 	session->streams = NULL;
+ 
+-	finalize_discovery(session, err);
+-
+ 	avdtp_set_state(session, AVDTP_SESSION_STATE_DISCONNECTED);
+ 
+ 	avdtp_unref(session);
+-- 
+2.34.1
+
-- 
2.34.1

