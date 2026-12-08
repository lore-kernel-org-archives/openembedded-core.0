Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6864.1796712885168662538
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 22:54:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=W9LZC+6Y;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: wenwfu@qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B869O7n345164
	for <openembedded-core@lists.openembedded.org>; Tue, 8 Dec 2026 06:54:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=mi5qTTr9fwkWb7KlTnhI9G1DyMJJmAsDiwn
	aAcwnQpI=; b=W9LZC+6YBvHN6RkcCcYwR18uDutwQNAK9lGuYxVR68QaIykTKYL
	N5v1AoS//Ddspkkg6W6N7Pfrr2WUybXcUaNQrSYHbV6iKx49ritPev5Vh1/PdBfJ
	JZAZzc/rQQg7ZJSzOfj/YEnCFM38psVXlrwCqbuUg89Ap+QlybUbjYUgOI4uHvxi
	X/BNLwVdGLQ1irli+sIr5vMMQ/LFzqUwhh3b9mmZQfKXdCp5p7ttJkOzMWDmYLC3
	P5b+KrvZThHe6BhORaQiseQT5dQy69I7qGaP/v2U84N8gL0M9nnc7MCR/q69gRbj
	IJPhANQFqXEbdRggBdDq10J15gleuTuYF1A==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf44fyf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 06:54:44 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86sgk42995676;
	Tue, 8 Dec 2026 06:54:42 GMT
Received: from wenwfu2-gv.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B86sgiQ2995664
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 06:54:42 +0000 (GMT)
Received: by wenwfu2-gv.qualcomm.com (Postfix, from userid 3975139)
	id D81CF3EA; Tue,  8 Dec 2026 14:54:41 +0800 (CST)
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>
Subject: [PATCH v3] initramfs-framework: process extra partitions with root-only udev
Date: Tue,  8 Dec 2026 14:54:40 +0800
Message-ID: <20261208065440.3923312-1-wenwfu@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: N2ZGXp_qT7pIFsNkD2kddWUXPEBfZbxl
X-Proofpoint-GUID: N2ZGXp_qT7pIFsNkD2kddWUXPEBfZbxl
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b17a9b4 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=iGHA9ds3AAAA:8 a=EUspDBNiAAAA:8
 a=G25efucfgGmJzNb3-JAA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX25E/nEXOyOV8
 xxSqRgxtY49oYrg/vrgKbdJNQFL2hZY7bph7s7uh9k6UT9xXLW5Z3JGde9VpGPFX3Qxw3473oyF
 DrpwWi2k1YVtbKDK5hhfNPZ2lO4lJy8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX/+QsIzod8y/I
 w1P7Kn4yqjKSBU7VCE0Ms/jKbUalUq6G6rsdG4+9Ap3FPyG2cx39jMbsjqwZylZNpkeRmMcaM6f
 iWEM1m4fyRvazWM8h1zC8M9xLfCydX5iPCHPQG5PxGfIUsfEgPbL4vJE0q5ysw7sLJ128XSFTRx
 r0OLPFslgMnRaTBrtHCT9iFnpDm1lAZxRPvDzrhl4BuZC66UMee8ob5u68GWYOLYSUAzYsbavxl
 G9e7ENHg/7oNKtiQq7IgGqiGd8m1n6+h8DBV8jEKu8diB5pjVrTGZGtxWkgMTcgci8cCnWsxBWb
 S/SYaXHPHZITov3Wt8iiwAJ0jAH0aNPW6weMP3Hb6zhO0EYXugGjJGzIJsAku4YfL6DHPU8u+qx
 1AH6zP4pQEVfDcOH1XXXnxFLh6dm5RZWgeSX3AF5ukEgC0fAYxHIQBnoAg++SFifhmamDHXmYEm
 NEDYyoXMQR5oWQ1vRdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080025
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 07:22:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252241
Content-Type: text/plain; charset="utf-8"

With initramfs.udev-root-only=1 only the root partition is processed in
the initramfs, so other partitions needed early after switch_root, such
as the ESP, wait for the coldplug of the real root.

Add initramfs.udev-root-only-extra=<entry>[,<entry>...], where an entry
is PARTLABEL=<label> or PARTUUID=<uuid>. The listed partitions are added
to the root trigger, so they are processed in parallel with root without
another udevadm call or wait. A missing extra partition does not cause
the full coldplug fallback.

The initramfs has no systemd udev rules, so with
initramfs.udev-root-only=1 also write a rule to /etc/udev/rules.d in the
initramfs that tags the processed partitions for systemd. The udev
database in /run is kept across switch_root, so systemd sees them as
ready as soon as it starts, while the rule file is discarded with the
initramfs. Whole dm and md devices are left to the rules of the real
root.

Enable it on the kernel command line, for example:
initramfs.udev-root-only=1 initramfs.udev-root-only-extra=PARTLABEL=efi

Tested on rb3gen2-core-kit (systemd 259, UFS) with root=LABEL=otaroot
and initramfs.udev-root-only=1, with and without
initramfs.udev-root-only-extra=PARTLABEL=efi (average of 3-4 boots;
"userspace start" is the time from kernel start to switch_root, the
other rows are relative to it):

                      without extra   with extra   delta
  userspace start         1.20s          1.23s     +0.03s
  ESP device ready        3.46s          0.77s     -2.69s
  local-fs.target         3.69s          2.18s     -1.51s
  sysinit.target          3.94s          2.65s     -1.29s

AI-Generated: Uses Claude Code
Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---
Changes in v3:
- Drop the udev trigger hook API and the earlyesp module of v2.
- Add initramfs.udev-root-only-extra, handled in the root trigger itself.
- Write the tag rule from the udev module whenever
  initramfs.udev-root-only=1 is set, and tag all processed partitions
  rather than only vfat ones.

v2: https://patchwork.yoctoproject.org/project/oe-core/list/?series=54586

 .../initrdscripts/initramfs-framework/udev    | 41 ++++++++++++++++++-
 1 file changed, 39 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/initrdscripts/initramfs-framework/udev b/meta/recipes-core/initrdscripts/initramfs-framework/udev
index 85c5ba1178..8eeee1ec40 100644
--- a/meta/recipes-core/initrdscripts/initramfs-framework/udev
+++ b/meta/recipes-core/initrdscripts/initramfs-framework/udev
@@ -66,8 +66,35 @@ udev_trigger_root_device() {
 	# udevadm succeeds even when no devices match, so check its dry-run output.
 	[ -n "$root_devices" ] || return 1
 
-	udevadm trigger --subsystem-match=block \
-		"--property-match=$root_match" --action=add || return 1
+	# Repeated --property-match options are ORed, so the partitions listed
+	# in initramfs.udev-root-only-extra are triggered together with root.
+	# They are not part of the dry-run above, so a missing one does not
+	# cause the full coldplug fallback.
+	set -- "--property-match=$root_match"
+	extra=${bootparam_initramfs_udev_root_only_extra:-}
+	while [ -n "$extra" ]; do
+		item=${extra%%,*}
+		if [ "$item" = "$extra" ]; then
+			extra=
+		else
+			extra=${extra#*,}
+		fi
+		case "$item" in
+			PARTLABEL=?*)
+				set -- "$@" "--property-match=PARTNAME=${item#PARTLABEL=}"
+				;;
+			PARTUUID=?*)
+				set -- "$@" "--property-match=PARTUUID=${item#PARTUUID=}"
+				;;
+			"")
+				;;
+			*)
+				msg "WARNING: Ignoring unsupported initramfs.udev-root-only-extra entry '$item'"
+				;;
+		esac
+	done
+
+	udevadm trigger --subsystem-match=block "$@" --action=add || return 1
 
 	return 0
 }
@@ -81,6 +108,16 @@ udev_run() {
 	# Workaround if console=null, systemd-udevd needs valid stdin, stdout and stderr to work
 	sh -c "exec 4< /dev/console" || { exec 0> /dev/null; exec 1> /dev/null; exec 2> /dev/null; }
 
+	if [ "${bootparam_initramfs_udev_root_only:-}" = "1" ]; then
+		# systemd's udev rules are not in the initramfs, so tag the
+		# partitions processed here for systemd. The udev database is kept
+		# across switch_root, so systemd plugs their device units as soon as
+		# it starts instead of after the coldplug of the real root.
+		mkdir -p /etc/udev/rules.d
+		echo 'SUBSYSTEM=="block", ACTION=="add|change", ENV{DEVTYPE}=="partition", TAG+="systemd"' \
+			> /etc/udev/rules.d/99-initramfs-udev-root-only.rules
+	fi
+
 	$_UDEV_DAEMON --daemon
 	if [ "${bootparam_initramfs_udev_root_only:-}" = "1" ] &&
 	   udev_trigger_root_device; then
-- 
2.43.0

