Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10553.1796397482810970243
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 07:18:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=c1Ikp1r6;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: wenwfu@qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQjKH3534278
	for <openembedded-core@lists.openembedded.org>; Fri, 4 Dec 2026 14:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=2Xh8PluWuNDEEKL8RdZ8OXsRsG7zcXpuf0W
	fE3bRZI0=; b=c1Ikp1r6WH2NuGPqpge3n6BXenxmCD19ar1ZvDj6O6+rSaW7VcR
	e+dObKNah/n8AVW40XGSG4P93TX9SxUTYlomAcPPY2xkh2ABXNHIc9BOB72z6mfq
	fPn1xuCQ0yIOPLKlhuUKop/HhYW8G4Y83CpWkvv4WlauR3jgn3BJ30wlZFaZWUiw
	meFnZpzjST7RHceQTgbCgdr/SgSHYgO386ZhFmDHzbjcAdns3JDN+FqxEqfjp3rf
	B1R7lOlBh1mHQD+Lka9y7YFssoIwGp6x1MUNtBnFT/KW6r8J2pfu8b0YVgKEDFrZ
	6lE+sSGJ18dmtbCnXZ+FunXEyubIy02IMTA==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uhny0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 14:45:50 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EjmAN1110090;
	Fri, 4 Dec 2026 14:45:48 GMT
Received: from wenwfu2-gv.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B4EjmQJ1110033
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:45:48 +0000 (GMT)
Received: by wenwfu2-gv.qualcomm.com (Postfix, from userid 3975139)
	id DEBCA3F2; Fri,  4 Dec 2026 22:45:47 +0800 (CST)
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>
Subject: [PATCH 1/2] initramfs-framework: add hooks before udev settle
Date: Fri,  4 Dec 2026 22:45:44 +0800
Message-ID: <20261204144545.1877630-1-wenwfu@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: YuCPIg-2AhEvKyEBZ0owCA9-GhMRUXKE
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12d21e cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=pbqA-fOK4d2IgLAsxc4A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfXyROm54zUobis
 1zlyq5B3jzoaGCojUxFvC9i42bJ9YC2w4MU0Az38haCoBW9dPLedAqNn5uy0rYtbt3qJH6wJH/h
 +MJngfsGfADlCThBv70G6ZrVb+hCcKckZESi+rVExKofmOOQAUVHnVASovcTbeFzpydzp9L5JKm
 0mmGzak3G+AWOdzCmlbhT9eLDZv6mNaRWNgHS8axEOdRIzK8EMcGkm+MXvRYfeKgV2F5KOTd/AE
 /RWrO2OKAmncUhJv8tM1BAuzd/XSzVS1jpooVL9mRhps3Yb7wCmzK/xIg/vqSTtAmM0tyx6tUqZ
 rCh7guoCuAlf3QpnUKvZZYQwaWQxWCz9E9qToR9qbYhyMon1pIq3We8FaS8jWV6rN5YhjbusZ2r
 F58R4uPmPlc2WQNTGZiBtxl/k0N7JIPbb0bnG3yXjUZM0GvdI+g8oyABqP3ljVItHWhqnYGEL2E
 zvsxro1B/PGvIdAwKgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX6BOoyWeYBlyI
 Rq3QAlfG6O/dsCsfYmY7d0+KKv2LgxPZmZEApueC5akCtxOyb3TtPNvJaR1yts1ZU4icd2wENOm
 D+P4djfo354dKwG0A6e6vnmSHGhVsFA=
X-Proofpoint-GUID: YuCPIg-2AhEvKyEBZ0owCA9-GhMRUXKE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040058
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 15:20:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251999
Content-Type: text/plain; charset="utf-8"

Modules cannot enqueue additional devices between the initial udev
trigger and its queue wait. Add a registration helper and run the hooks
before settle so modules can share that wait.

AI-Generated: OpenAI Codex (GPT-6)
Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---
 meta/recipes-core/initrdscripts/initramfs-framework/init | 6 ++++++
 meta/recipes-core/initrdscripts/initramfs-framework/udev | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/meta/recipes-core/initrdscripts/initramfs-framework/init b/meta/recipes-core/initrdscripts/initramfs-framework/init
index 5dbf32a12d..27ae8ab40c 100755
--- a/meta/recipes-core/initrdscripts/initramfs-framework/init
+++ b/meta/recipes-core/initrdscripts/initramfs-framework/init
@@ -29,6 +29,11 @@ add_module_post_hook() {
 	MODULE_POST_HOOKS="$MODULE_POST_HOOKS $1"
 }
 
+# Register a function to enqueue devices before the udev coldplug wait.
+add_udev_trigger_hook() {
+	UDEV_TRIGGER_HOOKS="$UDEV_TRIGGER_HOOKS $1"
+}
+
 # Load kernel module
 load_kernel_module() {
 	if modprobe $1 >/dev/null 2>&1; then
@@ -74,6 +79,7 @@ fatal() {
 ROOTFS_DIR="/rootfs" # where to do the switch root
 MODULE_PRE_HOOKS=""  # functions to call before running each module
 MODULE_POST_HOOKS="" # functions to call after running each module
+UDEV_TRIGGER_HOOKS="" # functions to enqueue devices before udev settle
 MODULES_DIR=/init.d  # place to look for modules
 EFI_DIR=/sys/firmware/efi  # place to store device firmware information
 
diff --git a/meta/recipes-core/initrdscripts/initramfs-framework/udev b/meta/recipes-core/initrdscripts/initramfs-framework/udev
index 85c5ba1178..f39af12e08 100644
--- a/meta/recipes-core/initrdscripts/initramfs-framework/udev
+++ b/meta/recipes-core/initrdscripts/initramfs-framework/udev
@@ -88,5 +88,9 @@ udev_run() {
 	else
 		udevadm trigger --action=add
 	fi
+	# Let modules enqueue additional devices before waiting for coldplug.
+	for udev_trigger_hook in ${UDEV_TRIGGER_HOOKS:-}; do
+		"$udev_trigger_hook"
+	done
 	udevadm settle
 }

base-commit: 09ba457b9f2bcbf4e44bb9d262c0e1b7f4b8a707
-- 
2.43.0

