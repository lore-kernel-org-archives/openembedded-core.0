Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13526.1796639174423217569
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 02:26:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=pjvdwG3E;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: wenwfu@qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jt183274712
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 10:10:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=A8BEdHgpCmDGztnD8z2k+U0DcjReHCpRW5o
	Cq7gzzpQ=; b=pjvdwG3ErGaleF9drgHh1JHC0NH+dnPHJiCfoEc4+eaFtY3/hnn
	JppppFXsNGlrv5miDJXyOYD6itKVO5hXxd0TmdJN4LRla7+W2YXd0y+b0PkdhtRa
	WuQuVenyAbS4t1ZVKOVQ5JxVv90baGthphhrY0WvgJzsXZwmIX3UVKEOjZmTmkAo
	6fHp7KDz6CPrUpImxhVAxPXyNiEKXa6K6CQxz1grINM2I1RXLbU7SToKV1sSPlaC
	URu8/IpbAYKuuv1Cawx3inTa44+wgrrl6Vz7p8KFewxh0m6Ue+0iHpqr2nZJOYKR
	CsMM52SaOwy9JyU8xn1elHFKVrGfqUxm4Mg==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4y1uj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:10:55 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AArWv1573852
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 10:10:53 GMT
Received: from wenwfu2-gv.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B7AAq5a1573844
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:10:52 +0000 (GMT)
Received: by wenwfu2-gv.qualcomm.com (Postfix, from userid 3975139)
	id 845533F2; Mon,  7 Dec 2026 18:10:52 +0800 (CST)
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>
Subject: [PATCH v2 1/2] initramfs-framework: add hooks before udev settle
Date: Mon,  7 Dec 2026 18:10:49 +0800
Message-ID: <20261207101050.857125-1-wenwfu@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: hOkRKwDflaLochvpcZlWrFH-0y1IFZkd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX0lgG8RgZ+ji/
 RFmNPOQQNBdcQgg4wH6OU8NCaSTKBwIrRD/R9KfbBObEsPhT01V9acd9hhYoIihPyyC+XolCRBT
 TcxYGp9xjIG36Z3XU73HGSM3+kOhthg=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b16862f cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=iGHA9ds3AAAA:8 a=EUspDBNiAAAA:8
 a=UKQgUysgzwGjF-R7t64A:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: hOkRKwDflaLochvpcZlWrFH-0y1IFZkd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX2lHnUqOncOdZ
 tV0WP3FkTL/SDBpGNV4bjYg8VA4oocvIWWM6xOUDuffD/nLswqMVlJQ+OBCOn7+6glfyi0LxMTE
 mBcGbEn7A72/PxbTzxHdleEl7j24EbfhYgfjdw2ud29mbsMjIaz0bKSDD6owhgsy33cOQVlnwQc
 WcTptBVYShk1rbdkasKaBYur3TE4xGLJF+zrcZpq/yv4+kF9UgCy1DwwGyHHqPkcHQ0nV1kCONR
 Jj4rDMqizKChb12EUto7xf/AbcrGREfOD5mAjXsQ9Kp0jIUgXJwkRM62htGDbs+jdZkhiWzSMVA
 eAivDGY+j1DO/h/jH3l3T3iwHok4MOZL+evtMuhwiKF+NLulhY+s9U4sGrkmBM4iew1UpEfYkf6
 jK75TL3pI7SsmJ2Lq5M3rJZWMzGDmXPoXZqjoREBwGhLz+fngennfLD5YFhLrEYtaF6EMzJSgCK
 q1tnJtebNTkA58X3xng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:28:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252185
Content-Type: text/plain; charset="utf-8"

Modules cannot enqueue additional devices between the initial udev
trigger and the wait for the udev queue. Add add_udev_trigger_hook() and
run the registered functions before udevadm settle, so that modules can
share that wait instead of each triggering and settling separately.

Hook failures are only logged, so they cannot stop the boot.

AI-Generated: Uses Claude Code (Claude Sonnet 5.5)
Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---

Notes:
    v1: https://patchwork.yoctoproject.org/project/oe-core/list/?series=54417
    
    v2:
    - Log a failing hook instead of ignoring it
    - Document the hook API in the init script

 .../initrdscripts/initramfs-framework/init             | 10 ++++++++++
 .../initrdscripts/initramfs-framework/udev             |  4 ++++
 2 files changed, 14 insertions(+)

diff --git a/meta/recipes-core/initrdscripts/initramfs-framework/init b/meta/recipes-core/initrdscripts/initramfs-framework/init
index 5dbf32a12d..183bdf4abb 100755
--- a/meta/recipes-core/initrdscripts/initramfs-framework/init
+++ b/meta/recipes-core/initrdscripts/initramfs-framework/init
@@ -29,6 +29,15 @@ add_module_post_hook() {
 	MODULE_POST_HOOKS="$MODULE_POST_HOOKS $1"
 }
 
+# Register a function to be called by the udev module after the initial
+# coldplug trigger and before it waits for the udev queue to settle.
+# Use it to enqueue extra devices so that they share that single wait.
+# The module registering it must run before the udev module (01-udev).
+# The function is called without arguments; its return value is ignored.
+add_udev_trigger_hook() {
+	UDEV_TRIGGER_HOOKS="$UDEV_TRIGGER_HOOKS $1"
+}
+
 # Load kernel module
 load_kernel_module() {
 	if modprobe $1 >/dev/null 2>&1; then
@@ -74,6 +83,7 @@ fatal() {
 ROOTFS_DIR="/rootfs" # where to do the switch root
 MODULE_PRE_HOOKS=""  # functions to call before running each module
 MODULE_POST_HOOKS="" # functions to call after running each module
+UDEV_TRIGGER_HOOKS="" # functions to call before the udev module settles
 MODULES_DIR=/init.d  # place to look for modules
 EFI_DIR=/sys/firmware/efi  # place to store device firmware information
 
diff --git a/meta/recipes-core/initrdscripts/initramfs-framework/udev b/meta/recipes-core/initrdscripts/initramfs-framework/udev
index 85c5ba1178..224b74e05b 100644
--- a/meta/recipes-core/initrdscripts/initramfs-framework/udev
+++ b/meta/recipes-core/initrdscripts/initramfs-framework/udev
@@ -88,5 +88,9 @@ udev_run() {
 	else
 		udevadm trigger --action=add
 	fi
+	for h in $UDEV_TRIGGER_HOOKS; do
+		debug "Calling udev trigger hook: $h"
+		"$h" || debug "udev trigger hook failed: $h"
+	done
 	udevadm settle
 }
-- 
2.43.0

