Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13361.1796639289470162951
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 02:28:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=iFXuBL4P;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: wenwfu@qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsxM1900636
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 10:10:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xnxrJONUOdV
	DUcJ/QjYJ3tV0eM52tzD54uxjWolyorA=; b=iFXuBL4PcZBqQa17gOx0nes7wwj
	L09cd+R8AO9MtYV+iWjj31b45glonl48i3Gq+jEI2TMhcQUA3nVW4kiYckCQxqTq
	q99LdgnQNnqMt5iRPT2pYUIZMKeZLsnWxnrNrKb+rBL/4r0fMeF50w93BDraYzDb
	AMmYTP5jnkwmahhTJcvPhaefBL2y3ryiyVVc5I+ndT+yjoCY826I1uIdgQJcOkKp
	k8UvPprk4760y4XQPsWOD3Leb5N1tV5sLIx2heCE9mPruuqra/zcxjakYzt9EWwp
	2sRRalcpjtSCr9cOo49elDcMQIH5FArb+UWNHarvohYp4Kx2RFY49iBa4YA==
Received: from aptaippmta02.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0s77d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:10:57 +0000 (GMT)
Received: from pps.filterd (aptaippmta02.qualcomm.com [127.0.0.1])
	by APTAIPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AAtQ21573902;
	Mon, 7 Dec 2026 10:10:55 GMT
Received: from wenwfu2-gv.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B7AAsgK1573895
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 10:10:55 +0000 (GMT)
Received: by wenwfu2-gv.qualcomm.com (Postfix, from userid 3975139)
	id A98063F2; Mon,  7 Dec 2026 18:10:54 +0800 (CST)
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>
Subject: [PATCH v2 2/2] initramfs-framework: add optional earlyesp module
Date: Mon,  7 Dec 2026 18:10:50 +0800
Message-ID: <20261207101050.857125-2-wenwfu@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207101050.857125-1-wenwfu@qti.qualcomm.com>
References: <20261207101050.857125-1-wenwfu@qti.qualcomm.com>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX49f/SNnL3vTv
 vNwLdX04u9NxC2ze/jL5DP4tlhQU/0/bMISodXIzpGYLnY3xpkEN5VSsRnn/kfLHEnPeVaxDbeM
 Jl8vlb0bmO1F7VjhypLdLYxDrasOvXbgxRn/erWaWntpnSUlQv9WRK0pKpmEO8liEr6zhZyIuTV
 Rzo7GWMsT+tSpTPFoczp2SaQI7XJQdwhF3BwcNf5n5WA3GyXUFv+s7QWo0M4ImjXcEbXxqDIdST
 uIuO6DOTYWrHXfI4d5jxy9sZpT40gPXNyHwQ5nJwVvbiVrh68bq2FnYnOcm4rt7VH0vwJNuL0Oi
 r6x/4BhGQ6/mS0m7lDWoCR1iD4ncGWsR7aX7lC2hs5es2OS/whhC5I7vb2Ypd2wcorYNOKdiIWh
 xStUaDuh2Mk7W0HpUWYhaRMAaifYiXpJyhJYdfvxlEfeCfdj8Qs7WoMpWTCto8zshJA2RzBGyZt
 rnLiEQ3zo/zVbKmBSxw==
X-Proofpoint-ORIG-GUID: 2aUAhX9WVZqb8iGWH3K7otnGTknVDYMF
X-Proofpoint-GUID: 2aUAhX9WVZqb8iGWH3K7otnGTknVDYMF
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b168631 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=iGHA9ds3AAAA:8 a=EUspDBNiAAAA:8
 a=Z1_VuxGfIFo5DTsI-moA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX81LE389YycwA
 +vGUsbHJZ/rozpX8B6sP6xoxnjzNoWCrDiagwCz3PhDSKds5cIEkKfbA1/6sgQBKSL7bZiV/vvE
 gPbxBXQaUVBknyzDAD0t2E/QF3aBTTc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070030
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:29:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252186
Content-Type: text/plain; charset="utf-8"

With initramfs.udev-root-only=1 only the root device is coldplugged, so
the ESP stays unprocessed until the real root's coldplug and units that
depend on it start late. Add an optional module, selected by
initramfs.esp-partlabel, that tags a vfat ESP-type partition with that
PARTNAME for systemd and enqueues it through the new udev trigger hook,
sharing the existing udev queue wait. It does not require root-only
coldplug; without it the extra trigger is merely redundant.

Install initramfs-module-earlyesp and pass
initramfs.esp-partlabel=<GPT partition label> on the kernel command line
to enable it.

AI-Generated: Uses Claude Code (Claude Sonnet 5.5)
Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---

Notes:
    v1: https://patchwork.yoctoproject.org/project/oe-core/list/?series=54417
    
    v2:
    - Package the module from initramfs-framework instead of a new recipe,
      so it always matches the hook API; drop the maintainers.inc entry and
      the systemd distro feature requirement
    - Drop the util-linux-libblkid dependency, depend on initramfs-module-udev
    - Warn on duplicate partition labels and log when the partition is missing
    - Enable on initramfs.esp-partlabel alone; it no longer requires
      initramfs.udev-root-only=1 (it is mainly useful with it)

 .../initramfs-framework/earlyesp              | 62 +++++++++++++++++++
 .../initrdscripts/initramfs-framework_1.0.bb  |  9 +++
 2 files changed, 71 insertions(+)
 create mode 100644 meta/recipes-core/initrdscripts/initramfs-framework/earlyesp

diff --git a/meta/recipes-core/initrdscripts/initramfs-framework/earlyesp b/meta/recipes-core/initrdscripts/initramfs-framework/earlyesp
new file mode 100644
index 0000000000..0867226fc3
--- /dev/null
+++ b/meta/recipes-core/initrdscripts/initramfs-framework/earlyesp
@@ -0,0 +1,62 @@
+#!/bin/sh
+# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+# SPDX-License-Identifier: MIT
+#
+# Coldplug the EFI System Partition together with the root device, mainly
+# for initramfs.udev-root-only=1 where it is otherwise left unprocessed.
+# Enable with initramfs.esp-partlabel=<GPT partition label>.
+
+earlyesp_enabled() {
+	earlyesp_label=${bootparam_initramfs_esp_partlabel:-off}
+	# Keep the label safe to embed literally in a udev rule.
+	case "$earlyesp_label" in
+		""|off|*[!A-Za-z0-9_.-]*) return 1 ;;
+	esac
+	[ "${#earlyesp_label}" -le 36 ]
+}
+
+earlyesp_trigger() {
+	udevadm trigger --type=devices --action=add "$earlyesp_path" ||
+		msg "WARNING: Could not trigger early ESP processing; continuing normal boot."
+	return 0
+}
+
+earlyesp_run() {
+	earlyesp_path=
+	# Read the kernel PARTNAME, which needs no udev database, filesystem
+	# scan or fixed disk name.
+	for earlyesp_candidate in /sys/class/block/*; do
+		[ -r "$earlyesp_candidate/partition" ] || continue
+		[ -r "$earlyesp_candidate/uevent" ] || continue
+		earlyesp_candidate_label=
+		while IFS='=' read -r earlyesp_key earlyesp_value; do
+			[ "$earlyesp_key" = "PARTNAME" ] && earlyesp_candidate_label=$earlyesp_value
+		done < "$earlyesp_candidate/uevent"
+		[ "$earlyesp_candidate_label" = "$earlyesp_label" ] || continue
+		# Never choose an arbitrary disk when partition labels are duplicated.
+		if [ -n "$earlyesp_path" ]; then
+			msg "WARNING: Several partitions are labelled '$earlyesp_label'; not processing the ESP early."
+			return 0
+		fi
+		earlyesp_path=$earlyesp_candidate
+	done
+	if [ -z "$earlyesp_path" ]; then
+		debug "No partition labelled '$earlyesp_label' found for early ESP processing"
+		return 0
+	fi
+
+	# Install before udevd starts so no rule reload is needed. /etc here
+	# belongs to the initramfs; only the resulting /run/udev state survives
+	# switch_root. Let blkid validate both the GPT type and filesystem.
+	mkdir -p /etc/udev/rules.d || return 0
+	if ! printf '%s\n' \
+		'ACTION=="add|change", SUBSYSTEM=="block", ENV{DEVTYPE}=="partition", \' \
+		"ENV{PARTNAME}==\"$earlyesp_label\", \\" \
+		'ENV{ID_PART_ENTRY_TYPE}=="c12a7328-f81f-11d2-ba4b-00a0c93ec93b", \' \
+		'ENV{ID_FS_TYPE}=="vfat", TAG+="systemd"' \
+		> /etc/udev/rules.d/99-early-esp.rules; then
+		return 0
+	fi
+	# Enqueue the ESP before the udev module's coldplug wait.
+	add_udev_trigger_hook earlyesp_trigger
+}
diff --git a/meta/recipes-core/initrdscripts/initramfs-framework_1.0.bb b/meta/recipes-core/initrdscripts/initramfs-framework_1.0.bb
index 864ef5feca..349a9553fc 100644
--- a/meta/recipes-core/initrdscripts/initramfs-framework_1.0.bb
+++ b/meta/recipes-core/initrdscripts/initramfs-framework_1.0.bb
@@ -13,6 +13,7 @@ SRC_URI = "file://init \
            file://debug \
            file://lvm \
            file://overlayroot \
+           file://earlyesp \
           "
 
 S = "${UNPACKDIR}"
@@ -41,6 +42,9 @@ do_install() {
     # debug
     install -m 0755 ${S}/debug ${D}/init.d/00-debug
 
+    # earlyesp registers a udev hook, so it has to run before 01-udev
+    install -m 0755 ${S}/earlyesp ${D}/init.d/00-earlyesp
+
     # lvm
     install -m 0755 ${S}/lvm ${D}/init.d/09-lvm
 
@@ -61,6 +65,7 @@ PACKAGES = "${PN}-base \
             initramfs-module-nfsrootfs \
             initramfs-module-rootfs \
             initramfs-module-debug \
+            initramfs-module-earlyesp \
             initramfs-module-lvm \
             initramfs-module-overlayroot \
            "
@@ -112,3 +117,7 @@ FILES:initramfs-module-lvm = "/init.d/09-lvm"
 SUMMARY:initramfs-module-overlayroot = "initramfs support for mounting a RW overlay on top of a RO root filesystem"
 RDEPENDS:initramfs-module-overlayroot = "${PN}-base initramfs-module-rootfs"
 FILES:initramfs-module-overlayroot = "/init.d/91-overlayroot"
+
+SUMMARY:initramfs-module-earlyesp = "initramfs support for coldplugging the EFI System Partition"
+RDEPENDS:initramfs-module-earlyesp = "${PN}-base initramfs-module-udev"
+FILES:initramfs-module-earlyesp = "/init.d/00-earlyesp"
-- 
2.43.0

