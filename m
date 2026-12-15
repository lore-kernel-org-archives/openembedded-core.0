Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.92266.1797303030916971259
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 18:50:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=ZsrdKPwg;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.180.131, mailfrom: jinwli@qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6SJu2788003;
	Tue, 15 Dec 2026 02:50:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=VJ4y/vbhAJnfsiwdRXkgbaRQR5Xb5chkkB1
	OZ0+N9Oo=; b=ZsrdKPwgP6eprRNOA4v/PZwHVxb3gzVgA/zYii++Sdv9DsdkHP5
	HjfiQtPhSi5PwTVOULZFHYPzX4LxW6EeLRUZ6wS72RVvH/W9sZyGJA2zEP8fZ5KI
	Gb5xI7WK1VcpOLB3UtOQJqNuZYK3jwEbz2FfNe4tA2w6vbzDElebMlMmvrecghYz
	Zg0hkqSctXbk3A1epTR/zyFTqZKMHe8xj1q5/DDEgiZyMTJ6gu6zmN5Y+DihToFS
	2Uqf/h6Or7dZZQOAJ29bySvblXZQzsydAFwaouQxpDe/FubfWbnLOVqRJese9uLa
	NSCu6Jsj4H/olS+7v2k4rFULxQCsuhknLgA==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fbg09-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 02:50:29 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF2oQuZ1763647;
	Tue, 15 Dec 2026 02:50:26 GMT
Received: from bt-iot-sh02-lnx.ap.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BF2oQ821763640
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 02:50:26 +0000 (GMT)
Received: by bt-iot-sh02-lnx.ap.qualcomm.com (Postfix, from userid 4467392)
	id 23D6124569; Tue, 15 Dec 2026 10:50:26 +0800 (CST)
From: Jinwang Li <jinwang.li@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org, yoann.congal@smile.fr,
        bastien.jauny@smile.fr
Cc: cheng.jiang@oss.qualcomm.com, wei.deng@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com,
        xiuzhuo.shang@oss.qualcomm.com
Subject: [OE-core][blacksail][PATCH] bluez5: Fix use-after-free in connection_lost
Date: Tue, 15 Dec 2026 10:50:24 +0800
Message-Id: <20261215025024.3567879-1-jinwang.li@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfX199cx+RFaLKT
 iU5QVc0Wkxu8XiBwh6ZHeo5tYVPrwOczCeslvfrJS+dBIF6WDoiD+Evdg130CqUM4g8eNwOJbXc
 sKsPpeKs1XIcWWO3sG+MitgSEpVcDkKqWedNSQlCyCUaGrPKH7knKf2hmdsRVAFqLuqRaXu6MBP
 twVn7Zu/1DF1PXi3AE1B2Ntl/ZK6Vcn/0Mo8JoVUL4koDrcVSPiaWzOPikdjNdpGzp219tB7Kse
 aPDa1jw9agD6MgzHDLoSCu18qycr70nDZ1V0qg6wNB+qvNYjBfuNxZqulpUJC+54PGdBz77RMBs
 knIwHCcv0MQ4s0HTt5tpDCD2aaIf0Egj6XN6QbUSHt+8I/vqzeKrpSuXC0fz/W7J+YA2G++aQDs
 ZLZZrp+NJ4n4UBT3GZSSU8zLxz+XrgzHLWfYoCK/yNggcW6oyypi3LiovRSCHVb6d/vS2ujuZkp
 mhfST95ZOFJtDpmuBWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMCBTYWx0ZWRfX8eehxmte0V3L
 fMSEeTO9NRcm2iURY4G/jQslGy2wHPq3avXnh+6uttwneNKx941Zn//5c0gohhFa+noCw0Ts3pO
 vAYi9u/iLcrIV7k8GhipHuztzOFP5sE=
X-Proofpoint-ORIG-GUID: SRaFaGrAEgbTsB5jRvLqlX2VYJVO8fTO
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20aaf5 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8
 a=1n5PlS_wyuPoyRF2LgEA:9
X-Proofpoint-GUID: SRaFaGrAEgbTsB5jRvLqlX2VYJVO8fTO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150010
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 02:50:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252857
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
index 22d50bc23f..a4dfb3fb69 100644
--- a/meta/recipes-connectivity/bluez5/bluez5.inc
+++ b/meta/recipes-connectivity/bluez5/bluez5.inc
@@ -69,6 +69,7 @@ SRC_URI = "${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar.xz \
            file://0001-adapter-restrict-delta-0-RSSI-to-proximity-filters.patch \
            file://0001-gobex-Fix-ABORT-response-being-discarded.patch \
            file://0001-obexd-pbap-Fix-u128_to_string-skipping-data-4.patch \
+           file://0001-avdtp-Fix-use-after-free-in-connection_lost.patch \
            "
 S = "${UNPACKDIR}/bluez-${PV}"
 
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
new file mode 100644
index 0000000000..4ef4728722
--- /dev/null
+++ b/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
@@ -0,0 +1,43 @@
+From 04fbd4a4e4987f811f733d7602a6697634577161 Mon Sep 17 00:00:00 2001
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

