Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21434.1795991835811383386
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 14:37:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=payhvTCs;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=KgMSfxUU;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKLJ6Y707679
	for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Okti4GPDoTX
	LrCSU7Bt6RmLvhVmE3SKfJPIzAhrfhRE=; b=payhvTCsUVtxuEBJoqAgzAq+aFz
	HvddmFyVx9IsMkSZM3zO/Os/n1oUANKmu+p3T/rIU2QFy90cpae/xXtqcgygHoAa
	mbDRoakV+GYOsE2NMVViagTW92qXiZQOyoyaoFnfd1/fKR2D+mQxOPRGdM/u9AHN
	IOx72CtJbmPH1y/C0lzvUS1wj6GuHAtfpzjp6g8amvdBUKEddJEzAB0VBSSEgv+k
	X9YUXzJoUj6cMOtKxf7YLpnCr29Oxh85F02EoHfGZ+0gA/bG0SpCJgXbmqh0goiM
	JyCkO2ogwy/Mxzf436UbDKkQ61LjGH4p6CPmVvLqIfyh2jIJmbyFib79qaA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u3vgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:37:14 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b08aee6b3eso8303658a91.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 14:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795991834; x=1796596634; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Okti4GPDoTXLrCSU7Bt6RmLvhVmE3SKfJPIzAhrfhRE=;
        b=KgMSfxUUiyTs+b8xEADDI6yc/7xjFazy0zT0V7EAvVMkaisiLhCoibmDivkpO8sIuP
         4P9zfiNYQVKKjLYWMc3nIp4uE/y+7WFqxIJISsWqyhxcNOgWAHOxAvp/mMVgNiZTbUfZ
         gkrQXhA+RVetDakLodLNkmpVSjkQAafexXDs0oYBTbV4+O4DXseRs7yzzTN6s+5UQ37E
         Pb6dbfUKAoWFxIf5qMjaphlyPlTfntaZ0WXkVerWZPnaD6JoW8N6T3kp2ilNzqBrG/M1
         OyAjTgg4XcYzurM+3p1PvEGNhWpn72aflDcBqkZiz1MGoJl7pvAFnOHuOEFcEP3zaEM1
         Eycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991834; x=1796596634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Okti4GPDoTXLrCSU7Bt6RmLvhVmE3SKfJPIzAhrfhRE=;
        b=POO2Bfqx9A/X0hMcrY66Hjkp9ADqxfjSfo3cNBGwTlapT5RsJRo2o+BgZvJkbnMvqC
         E1ivqsjIt2uTZlWf3KXgNOqmzmoSGkYNxZf94SO0X7Rkqk1LnfHI21XO4cTPgn0Hhtt+
         eCr4b95d9bLQNsCqvCB6TmCkKmSOjkLsW8US/TRomGkOpVI0ghwwB8JRB3DL0VFpAesE
         PEItHxIeCvLv1u/z5V7dbRuhmrTyETozMe9SqGnSPTqDlYCjbY04dKrsg+3YYm+Jmh/8
         g8zt9G4xCzuEU/zxP0iRYPMOFO5oDtJTcQ9aKWzKcww8e9gHYp/rEbX4Tyti9SIQLVAB
         ZBug==
X-Gm-Message-State: APuU4Z8dEG6uMmP1JJ3Ub9e3dXJ1AXILpU7vgflLTVVTnu82neFIMUvD
	dNrH456g5RUlXqiX0UXQ4o6lhc4O70vPGtZ7244Af1CTJPobQ8smB39cL1T5qRK84kqsEgDsO3T
	OD3dyenBnHLmJU8q8ZQEdBFj0ngN6Wje45zf4FGYTZFoQw8Fxk6BeF5mojATLbAKAGvQanjD4Ju
	yL/dib9z7S8mn3s+k=
X-Gm-Gg: AZFdTZdKircoln/XYt16a4lNL4f4KNfUL+dr7/RBuwLZAdElhVxDhvtN2qoxy+d0Vzw
	OWCxvtyIIAjZqP8BkhDv0TQ6MqFfCOgW7QJUy8sbBIoXG2xkjRbPDJIZDonHC/JbR2QMsjiubrV
	hGU6ia3xAXQtUupftagaIxQONx8if/5vBV+ctUGcszLQ7Qqf5VxJxAEZJAAVujanaMK3Z9ghElV
	nok6o76S2jwBPu8xFuryroPtsW9JmyMiJ5knEKsIyTEbHptaVVleyKrW23BNAW31RQuaOG0XJHf
	x6bVqmHHvb1TCmhjfLlHmPBX0V+JihwY9ExFm0TAXs2QQjqYtyLjwNCjktSOjwLevIO5E8jJrcB
	zS7hAjYmcCQW+dVug8NG1hqD8A7xRlo5JBZk0bgMwG2jhwJdZEEnhcA3Ymiynm+krTQ0CNqfgqk
	d1Qx/2GMIGQmybLoHGoZfPvAVpFcOtwfoSyaVwj/iK3AnQ23zqr6NOuqh1oYkPPuo4yg44Eo4de
	oIMtJVE+9SG/TM=
X-Received: by 2002:a17:90b:3d8d:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3b41c7b56c9mr32425584a91.8.1795991833510;
        Sun, 29 Nov 2026 14:37:13 -0800 (PST)
X-Received: by 2002:a17:90b:3d8d:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3b41c7b56c9mr32425567a91.8.1795991833006;
        Sun, 29 Nov 2026 14:37:13 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b53479b149sm15458700a91.6.2026.11.29.14.37.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:37:12 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Mikko Rapeli <mikko.rapeli@linaro.org>,
        Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
Subject: [OE-core][PATCH 3/3] uki.bbclass: do not take hwids from the build host
Date: Sun, 29 Nov 2026 22:37:04 +0000
Message-ID: <20261129223704.2168814-3-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129223704.2168814-1-ricardo.salveti@oss.qualcomm.com>
References: <20261129223704.2168814-1-ricardo.salveti@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA5MCBTYWx0ZWRfXzppwlOd200T4
 PFyxf+lfVQWCcbh8bvAqSOAoInyeZo+yUk2Bpi6AW6ZemomCcjdm58hw7K+Kg/pYq/1dVtS9ZIL
 ASvn9W0VjNYe4cSb7TdCZcplfNNDk311W8bJk77c9Lkymwqa/ngZNPYwh01IGdLVhYMQ/WXVH3x
 5DrBTtWySh46xN6HBH+E5Tq25fAS9PFRmPJm51vW9uSkvRTx9ArMyoj+Pw89j0p0TMgCv7Po3Mu
 CSCUYMQB5cHxuiRlL8QITaJy2zfvoARY/ZEnFsvSZITJVOwzGwlJPD4AS7eCxcg9z4da1abWmTL
 k/9ZOnIXYFDJ+SnTWGJrnatdhmCJssb2BApKtqNYcjUUNbs6sE5E6TzdC8i3YlCqY45gJ+8o/hg
 xpTu3KmPr8t7sz2wO+bXj/vDhvP1OK8EalSiMFVfXHLRod8IV29Tdo9FbC3LflnMzGrHavgi5L5
 rf+Yo9wI1lWov+MnRhA==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0ca91a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=ctH2iNBwsksiHyeb65QA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA5MCBTYWx0ZWRfX4bFhuYu3Ha3q
 NRd2maw/pYcPKZ9sa9dSL5Y+Vey5lKJmqytuUUGXaxnvublKZrqImzrwjkz4e3S82N+LLoUPBMx
 +e92bEqv88B4wiM+r4DUgttB+6PfGRc=
X-Proofpoint-GUID: sjY0_NUx_j_oYS-taxQCwW8XJ3H61PYx
X-Proofpoint-ORIG-GUID: sjY0_NUx_j_oYS-taxQCwW8XJ3H61PYx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290090
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:37:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251558
Content-Type: text/plain; charset="utf-8"

Since systemd 260, ukify adds a .hwids section from the build host's
/usr/lib/systemd/boot/hwids/<efi-arch> when --hwids is not given, so
the UKI depends on what the host has installed. Always pass --hwids,
from the new UKI_HWIDS, empty by default for no .hwids section.
systemd-stub reads that section for .efifw sections, and for .dtbauto
ones when the firmware provides no devicetree; the tables from systemd,
only for aa64 for now, are in the native sysroot for UKI_HWIDS to point
at. HWIDs= in UKI_CONFIG_FILE and a --hwids in UKIFY_CMD no longer
apply.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/classes-recipe/uki.bbclass | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/meta/classes-recipe/uki.bbclass b/meta/classes-recipe/uki.bbclass
index ea8aaa5e6b..c666444021 100644
--- a/meta/classes-recipe/uki.bbclass
+++ b/meta/classes-recipe/uki.bbclass
@@ -82,6 +82,9 @@ UKI_KERNEL_FILENAME ?= "${KERNEL_IMAGETYPE}"
 UKI_CMDLINE ?= "rootwait root=LABEL=root"
 KERNEL_DEVICETREE ??= ""
 UKI_DEVICETREE ?= "${KERNEL_DEVICETREE}"
+# .hwids directory, empty for none. systemd's tables (only aa64 for now):
+# ${STAGING_LIBDIR_NATIVE}/systemd/boot/hwids/${EFI_ARCH}
+UKI_HWIDS ?= ""
 # secure boot keys and cert, needs sbsign-tools-native (meta-secure-core)
 #UKI_SB_KEY ?= ""
 #UKI_SB_CERT ?= ""
@@ -164,6 +167,13 @@ python do_uki() {
             bb.fatal(f"ERROR: cannot find {dtb_path}.")
         ukify_cmd += " %s %s" % (dtb_option, dtb_path)
 
+    # hwids, always set as ukify otherwise takes the build host's. This
+    # overrides HWIDs= in UKI_CONFIG_FILE and --hwids in UKIFY_CMD.
+    hwids = (d.getVar('UKI_HWIDS') or "").strip()
+    if hwids and not os.path.isdir(hwids):
+        bb.fatal(f"ERROR: cannot find UKI_HWIDS directory {hwids}.")
+    ukify_cmd += " --hwids='%s'" % (hwids)
+
     # custom config for ukify
     if os.path.exists(d.getVar('UKI_CONFIG_FILE')):
         ukify_cmd += " --config=%s" % (d.getVar('UKI_CONFIG_FILE'))
-- 
2.43.0

