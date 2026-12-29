Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1632.1798524537668972485
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 22:08:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=bcvLK+QB;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.168.131, mailfrom: vpuar@qti.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mArY1644375
	for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 06:08:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6o+kuGqDV934c50/9Dy3Qx
	PSR8Jbi2abvzSUK3Jt23Y=; b=bcvLK+QBeUFpvqAt7rRaA8XgkoUOd/HaNQctey
	H+L9tamGbC3bQsZR+HpoTU/c3W7zHmpW9vavM6+YJY+U35IOzu6EyZSHs+v8x2nn
	w6r/3q9HPSZcs0al12tG9ITwAnIjKpTTADxmE7x9iSaUWSH9/aaGlaiP6kKG4zP/
	1j+CK46kaS+K7YcHUYHg2yh/0G2cCD4T0xCrb+QR7uVcQwEJRtDUz5a1z7VESHuo
	wk/zTs3Ngvkn1Dysf6DMVizhTEK97bPG2myNyZZPvlJtACNyRhsLstEtd4GGCPXu
	AbmcDiOBKUFijtu2txeEyzJ073HqynSQMwrifM3BcgVTtOrw==
Received: from nalasppmta01.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw3s9mp7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 06:08:56 +0000 (GMT)
Received: from nalasex01a.na.qualcomm.com (nalasex01a.na.qualcomm.com [10.47.209.196])
	by NALASPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTPS id 6BT68ujO1460596
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 06:08:56 GMT
Received: from hyd-e160-a01-2-03.qualcomm.com (10.80.81.91) by
 nalasex01a.na.qualcomm.com (10.47.209.196) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:08:53 -0800
From: Vivek Puar <vpuar@qti.qualcomm.com>
To: <openembedded-core@lists.openembedded.org>
CC: Vivek Puar <vpuar@qti.qualcomm.com>,
        Dmitry Baryshkov
	<dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH] linux-firmware: upgrade 20261124 -> 20261224
Date: Tue, 29 Dec 2026 11:38:38 +0530
Message-ID: <20261229060838.1038203-1-vpuar@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: [10.80.81.91]
X-ClientProxiedBy: nasanex01b.na.qualcomm.com (10.46.141.250) To
 nalasex01a.na.qualcomm.com (10.47.209.196)
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfX23qogeiCpISD
 jJbuDyYRn2GKh/JPJfO5D3a+7zEFdis+21RCs6ggBeKwZv2pzhOFC5MsksajS61hu7NPJS6il95
 t3OduU/YfhNWW+FQYoYt3JTQqkrV7IE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfX3QFrDaVh4Aif
 ZhUnBwYdcPUxpzvCWgGkxH0DGk96zDaFr977UJtKUF+XqvwQrghX1y9IpNKjWTvmBPR/LeHM30K
 cbTJO0zLgvbCxwM5w/HrGenYtBPZ64xWDE+G1cadTwvxFYeGnP9AI2L+KOtkjEf37dhYHk8J6OX
 M64434ThsO5G+9DgXFSzwFiI3YZueHXOajX7S4a9wAiDj/VoeH1zcT0NAZH165a8lwkb3Uz0lXu
 jvAdXV09vIHuTP6MP6lwYVyW9NHdWxd67uncRSrDlesd9t2R6y39bXfWzJaF+O4POYUr0KeaNX1
 ywG6EYCvPLtS57+DU3YeME5I5v88Wah6cAS6hmxDAaoX0zOXT0fcjyBKOU+gwH3k8pUQPSqh2SH
 0+/ZOaXr7GwBk2OUiZWBPZNsgurBsaxOtF2DB/VeFIrCiby7CMqS266hAuxf0+/d6SAMqOMila5
 9tFgRDUPGIgY7WlHZ6g==
X-Authority-Analysis: v=2.4 cv=NLVAaE6g c=1 sm=1 tr=0 ts=6b334e78 cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=KqM8su6xhIYA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZnMxDyWT_eZx8A_RdNQA:9
X-Proofpoint-GUID: T-GKWFB3JQz8CNrCK3JYmw4e-SG3chBT
X-Proofpoint-ORIG-GUID: T-GKWFB3JQz8CNrCK3JYmw4e-SG3chBT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290024
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 06:09:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253778
Content-Type: text/plain; charset="utf-8"

Upgrade the firmware package to latest release. Add Lenovo ISH firmware
for ThinkPad T14s 2-in-1 Gen 2, update HP ISH firmware for Panther Lake
(file name no longer carries the version number), add firmware for RTL8723D
BT UART, add firmware files for tac5572, add Amlogic S4 video decoder
firmware, add initial firmware for Architecture 15.x Arm Mali GPU, add H.264
decoder firmware for Arm Mali V76 VPU, and rename LICENCE.mali_csffw to
LICENCE.mali_csffw_vpu to cover both CSF and VPU firmware. Use
rtlwifi/rtl8188eufw.bin for the rtw88 RTL8189E driver. Add audioreach tplg
firmwares for various Qualcomm boards, add Glymur and X1E80100 USB4 router
firmware, and link firmware for the X1E001DE Devkit to the generic X1E80100
firmware files. Add LICENSE.qcom-3 and relicense selected Qualcomm firmware.

Upstream renamed 26 license files under LICENSES/ and the matching
LicenseRef identifiers, replacing "_" with "-", since SPDX allows only
letters, digits, "-" and "." after "LicenseRef-". Update LICENSE,
LIC_FILES_CHKSUM and the per-package LICENSE entries in the recipe to
follow the new names.

Signed-off-by: Vivek Puar <vpuar@qti.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 ...20261124.bb => linux-firmware_20261224.bb} | 565 ++++++++++--------
 1 file changed, 325 insertions(+), 240 deletions(-)
 rename meta/recipes-kernel/linux-firmware/{linux-firmware_20261124.bb => linux-firmware_20261224.bb} (91%)

diff --git a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb b/meta/recipes-kernel/linux-firmware/linux-firmware_20261224.bb
similarity index 91%
rename from meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
rename to meta/recipes-kernel/linux-firmware/linux-firmware_20261224.bb
index 1a45da7f9a..bc2e345958 100644
--- a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
+++ b/meta/recipes-kernel/linux-firmware/linux-firmware_20261224.bb
@@ -85,7 +85,7 @@ LICENSE = "\
     AND LicenseRef-Firmware-lenovo \
     AND LicenseRef-Firmware-linaro \
     AND LicenseRef-Firmware-Lontium \
-    AND LicenseRef-Firmware-mali-csffw \
+    AND LicenseRef-Firmware-mali-csffw-vpu \
     AND LicenseRef-Firmware-Marvell \
     AND LicenseRef-Firmware-mediatek \
     AND LicenseRef-Firmware-mellanox \
@@ -106,6 +106,7 @@ LICENSE = "\
     AND LicenseRef-Firmware-qat \
     AND LicenseRef-Firmware-qcom \
     AND LicenseRef-Firmware-qcom-2 \
+    AND LicenseRef-Firmware-qcom-3 \
     AND LicenseRef-Firmware-qcom-yamato \
     AND LicenseRef-Firmware-qed \
     AND LicenseRef-Firmware-qla1280 \
@@ -154,7 +155,7 @@ LICENSE = "\
 "
 
 LIC_FILES_CHKSUM = "file://LICENSES/LICENCE.Abilis;md5=b5ee3f410780e56711ad48eadc22b8bc \
-                    file://LICENSES/LICENCE.adsp_sst;md5=615c45b91a5a4a9fe046d6ab9a2df728 \
+                    file://LICENSES/LICENCE.adsp-sst;md5=615c45b91a5a4a9fe046d6ab9a2df728 \
                     file://LICENSES/LICENCE.advansys;md5=bca735476602a7bcb187c7f8bf4a31d5 \
                     file://LICENSES/LICENSE.aeonsemi;md5=521c00bae0077c90d6ffb9ccf66905ae \
                     file://LICENSES/LICENCE.agere;md5=af0133de6b4a9b2522defd5f188afd31 \
@@ -164,25 +165,25 @@ LIC_FILES_CHKSUM = "file://LICENSES/LICENCE.Abilis;md5=b5ee3f410780e56711ad48ead
                     file://LICENSES/LICENSE.amdgpu;md5=1433dfea38c97a2e563a248a863dcb94 \
                     file://LICENSES/LICENSE.amdisp;md5=f040a36bf52c9643edb7c009d6f1b141 \
                     file://LICENSES/LICENSE.amdnpu;md5=ea42c0f38f2d42aad08bd50c822460dc \
-                    file://LICENSES/LICENSE.amd_pmf;md5=a2589a05ea5b6bd2b7f4f623c7e7a649 \
+                    file://LICENSES/LICENSE.amd-pmf;md5=a2589a05ea5b6bd2b7f4f623c7e7a649 \
                     file://LICENSES/LICENSE.amd-sev;md5=e750538791a8be0b7249c579edefb035 \
                     file://LICENSES/LICENSE.amdsof;md5=010b784dc3bc824bdf66ed74b6bbdb17 \
                     file://LICENSES/LICENSE.amd-ucode;md5=450f217aadc787514165e9568652d700 \
                     file://LICENSES/LICENSE.amlogic;md5=80e4e3f27def8bc4b232009c3a587c07 \
-                    file://LICENSES/LICENSE.amlogic_vdec;md5=dc44f59bf64a81643e500ad3f39a468a \
-                    file://LICENSES/LICENSE.amphion_vpu;md5=2bcdc00527b2d0542bd92b52aaec2b60 \
-                    file://LICENSES/LICENCE.atheros_firmware;md5=30a14c7823beedac9fa39c64fdd01a13 \
+                    file://LICENSES/LICENSE.amlogic-vdec;md5=dc44f59bf64a81643e500ad3f39a468a \
+                    file://LICENSES/LICENSE.amphion-vpu;md5=2bcdc00527b2d0542bd92b52aaec2b60 \
+                    file://LICENSES/LICENCE.atheros-firmware;md5=30a14c7823beedac9fa39c64fdd01a13 \
                     file://LICENSES/LICENSE.atmel;md5=aa74ac0c60595dee4d4e239107ea77a3 \
                     file://LICENSES/LICENSE.awinic;md5=2542c2dbd2a6da3cc2cf85387088555f \
                     file://LICENSES/LICENSE.bfa;md5=ff822aa5edf56d0159acfe5a49a5be2c \
                     file://LICENSES/LICENSE.bmi260;md5=0008c039ec4281e382bd0cb41b66866c \
                     file://LICENSES/LICENCE.bnx2;md5=d156fb810e162c4b0065ec8316efcd38 \
                     file://LICENSES/LICENCE.bnx2x;md5=9494ec1462e461dec5322d1a1f0adf81 \
-                    file://LICENSES/LICENCE.broadcom_bcm43xx;md5=3160c14df7228891b868060e1951dfbc \
+                    file://LICENSES/LICENCE.broadcom-bcm43xx;md5=3160c14df7228891b868060e1951dfbc \
                     file://LICENSES/LICENCE.ca0132;md5=209b33e66ee5be0461f13d31da392198 \
                     file://LICENSES/LICENCE.cadence;md5=009f46816f6956cfb75ede13d3e1cee0 \
                     file://LICENSES/LICENCE.cavium;md5=c37aaffb1ebe5939b2580d073a95daea \
-                    file://LICENSES/LICENCE.chelsio_firmware;md5=819aa8c3fa453f1b258ed8d168a9d903 \
+                    file://LICENSES/LICENCE.chelsio-firmware;md5=819aa8c3fa453f1b258ed8d168a9d903 \
                     file://LICENSES/LICENSE.cirrus;md5=662ea2c1a8888f7d79ed7f27c27472e1 \
                     file://LICENSES/LICENCE.cnm;md5=df3992006621b797e36de43f36336e36 \
                     file://LICENSES/LICENSE.conexant;md5=768b10e3fc2bbc0725174a7d9e164c26 \
@@ -197,30 +198,30 @@ LIC_FILES_CHKSUM = "file://LICENSES/LICENCE.Abilis;md5=b5ee3f410780e56711ad48ead
                     file://LICENSES/LICENCE.e100;md5=ec0f84136766df159a3ae6d02acdf5a8 \
                     file://LICENSES/LICENCE.emi26;md5=2d1cd6e732b81824fe2f0fbf595b1413 \
                     file://LICENSES/LICENCE.ene_firmware;md5=ed67f0f62f8f798130c296720b7d3921 \
-                    file://LICENSES/LICENCE.fw_sst_0f28;md5=6353931c988ad52818ae733ac61cd293 \
+                    file://LICENSES/LICENCE.fw-sst-0f28;md5=6353931c988ad52818ae733ac61cd293 \
                     file://LICENSES/LICENCE.go7007;md5=c0bb9f6aaaba55b0529ee9b30aa66beb \
-                    file://LICENSES/LICENSE.hfi1_firmware;md5=5e7b6e586ce7339d12689e49931ad444 \
+                    file://LICENSES/LICENSE.hfi1-firmware;md5=5e7b6e586ce7339d12689e49931ad444 \
                     file://LICENSES/LICENCE.HP;md5=3506ce9cd4bedeaa4afb2d8fe24e0688 \
                     file://LICENSES/LICENSE.i915;md5=2b0b2e0d20984affd4490ba2cba02570 \
-                    file://LICENSES/LICENSE.ib_qib;md5=b909c90fca84c507766601ecb6f3b9d9 \
-                    file://LICENSES/LICENCE.ibt_firmware;md5=fdbee1ddfe0fb7ab0b2fcd6b454a366b \
+                    file://LICENSES/LICENSE.ib-qib;md5=b909c90fca84c507766601ecb6f3b9d9 \
+                    file://LICENSES/LICENCE.ibt-firmware;md5=fdbee1ddfe0fb7ab0b2fcd6b454a366b \
                     file://LICENSES/LICENSE.ice;md5=742ab4850f2670792940e6d15c974b2f \
-                    file://LICENSES/LICENSE.ice_enhanced;md5=f305cfc31b64f95f774f9edd9df0224d \
+                    file://LICENSES/LICENSE.ice-enhanced;md5=f305cfc31b64f95f774f9edd9df0224d \
                     file://LICENSES/LICENCE.inside-secure;md5=71f2eb7c1d10ccbd198e2459adef6afa \
                     file://LICENSES/LICENCE.IntcSST2;md5=9e7d8bea77612d7cc7d9e9b54b623062 \
                     file://LICENSES/LICENSE.intel;md5=5c22a4ab607349c89ffcbb1595e493f8 \
-                    file://LICENSES/LICENSE.intel_vpu;md5=1e231b7287d5a5018740041c352eb58e \
-                    file://LICENSES/LICENSE.ipu3_firmware;md5=38fe8238c06bf7dcfd0eedbebf452c3b \
+                    file://LICENSES/LICENSE.intel-vpu;md5=1e231b7287d5a5018740041c352eb58e \
+                    file://LICENSES/LICENSE.ipu3-firmware;md5=38fe8238c06bf7dcfd0eedbebf452c3b \
                     file://LICENSES/LICENCE.it913x;md5=1fbf727bfb6a949810c4dbfa7e6ce4f8 \
                     file://LICENSES/LICENSE.ivsc;md5=4f1f696a12c18dd058d3cc51006c640d \
-                    file://LICENSES/LICENCE.iwlwifi_firmware;md5=2ce6786e0fc11ac6e36b54bb9b799f1b \
+                    file://LICENSES/LICENCE.iwlwifi-firmware;md5=2ce6786e0fc11ac6e36b54bb9b799f1b \
                     file://LICENSES/LICENSE.ixp4xx;md5=ddc5cd6cbc6745343926fe7ecc2cdeb2 \
                     file://LICENSES/LICENCE.kaweth;md5=b1d876e562f4b3b8d391ad8395dfe03f \
                     file://LICENSES/LICENCE.keyspan;md5=676af26017c45772c972ce4a75d467d9 \
                     file://LICENSES/LICENCE.lenovo;md5=7f25420b5c27211f7bf33bebb3042ce4 \
                     file://LICENSES/LICENCE.linaro;md5=936d91e71cf9cd30e733db4bf11661cc \
                     file://LICENSES/LICENSE.Lontium;md5=4ec8dc582ff7295f39e2ca6a7b0be2b6 \
-                    file://LICENSES/LICENCE.mali_csffw;md5=e064aaec4d21ef856e1b76a6f5dc435f \
+                    file://LICENSES/LICENCE.mali-csffw-vpu;md5=e064aaec4d21ef856e1b76a6f5dc435f \
                     file://LICENSES/LICENCE.Marvell;md5=28b6ed8bd04ba105af6e4dcd6e997772 \
                     file://LICENSES/LICENCE.mediatek;md5=7c1976b63217d76ce47d0a11d8a79cf2 \
                     file://LICENSES/LICENSE.mellanox;md5=646741eee66a7925edc538650895b80c \
@@ -234,33 +235,34 @@ LIC_FILES_CHKSUM = "file://LICENSES/LICENCE.Abilis;md5=b5ee3f410780e56711ad48ead
                     file://LICENSES/LICENCE.nvidia;md5=4428a922ed3ba2ceec95f076a488ce07 \
                     file://LICENSES/LICENCE.NXP;md5=58bb8ba632cd729b9ba6183bc6aed36f \
                     file://LICENSES/LICENSE.nxp;md5=cca321ca1524d6a1e4fed87486cd82dc \
-                    file://LICENSES/LICENSE.nxp_mc_firmware;md5=9dc97e4b279b3858cae8879ae2fe5dd7 \
+                    file://LICENSES/LICENSE.nxp-mc-firmware;md5=9dc97e4b279b3858cae8879ae2fe5dd7 \
                     file://LICENSES/LICENCE.OLPC;md5=5b917f9d8c061991be4f6f5f108719cd \
                     file://LICENSES/LICENCE.open-ath9k-htc-firmware;md5=1b33c9f4d17bc4d457bdb23727046837 \
                     file://LICENSES/LICENCE.phanfw;md5=954dcec0e051f9409812b561ea743bfa \
                     file://LICENSES/LICENSE.powervr;md5=83045ed2a2cda15b4eaff682c98c9533 \
-                    file://LICENSES/LICENCE.qat_firmware;md5=72de83dfd9b87be7685ed099a39fbea4 \
+                    file://LICENSES/LICENCE.qat-firmware;md5=72de83dfd9b87be7685ed099a39fbea4 \
                     file://LICENSES/LICENSE.qcom;md5=164e3362a538eb11d3ac51e8e134294b \
                     file://LICENSES/LICENSE.qcom-2;md5=165287851294f2fb8ac8cbc5e24b02b0 \
+                    file://LICENSES/LICENSE.qcom-3;md5=a85b855604358941c204ab243cedbfd1 \
                     file://LICENSES/LICENSE.qcom_yamato;md5=d0de0eeccaf1843a850bf7a6777eec5c \
                     file://LICENSES/LICENSE.qed;md5=939ee0945e6efa0ce21f6d8a21c6564c \
                     file://LICENSES/LICENCE.qla1280;md5=d6895732e622d950609093223a2c4f5d \
                     file://LICENSES/LICENCE.qla2xxx;md5=505855e921b75f1be4a437ad9b79dff0 \
-                    file://LICENSES/LICENSE.QualcommAtheros_ar3k;md5=b5fe244fb2b532311de1472a3bc06da5 \
-                    file://LICENSES/LICENSE.QualcommAtheros_ath10k;md5=cb42b686ee5f5cb890275e4321db60a8 \
+                    file://LICENSES/LICENSE.QualcommAtheros-ar3k;md5=b5fe244fb2b532311de1472a3bc06da5 \
+                    file://LICENSES/LICENSE.QualcommAtheros-ath10k;md5=cb42b686ee5f5cb890275e4321db60a8 \
                     file://LICENSES/LICENSE.r8169;md5=a9909160e6bd81b8770711918b418ef2 \
-                    file://LICENSES/LICENCE.r8a779x_usb3;md5=4c1671656153025d7076105a5da7e498 \
+                    file://LICENSES/LICENCE.r8a779x-usb3;md5=4c1671656153025d7076105a5da7e498 \
                     file://LICENSES/LICENSE.radeon;md5=68ec28bacb3613200bca44f404c69b16 \
-                    file://LICENSES/LICENCE.ralink_a_mediatek_company_firmware;md5=728f1a85fd53fd67fa8d7afb080bc435 \
+                    file://LICENSES/LICENCE.ralink-a-mediatek-company-firmware;md5=728f1a85fd53fd67fa8d7afb080bc435 \
                     file://LICENSES/LICENCE.ralink-firmware.txt;md5=ab2c269277c45476fb449673911a2dfd \
                     file://LICENSES/LICENCE.rockchip;md5=5fd70190c5ed39734baceada8ecced26 \
-                    file://LICENSES/LICENCE.r8a779g_pcie_phy;md5=0b20e76a9a004b83c4a1c87e2153bbad \
+                    file://LICENSES/LICENCE.r8a779g-pcie-phy;md5=0b20e76a9a004b83c4a1c87e2153bbad \
                     file://LICENSES/LICENSE.rp2;md5=de5109226a643a1cdf706a633e993514 \
                     file://LICENSES/LICENSE.rsi;md5=a560f4b285f0733de1a3986ae847675d \
                     file://LICENSES/LICENSE.rt1320;md5=b44dab4314655e8f015009548dc4f962 \
-                    file://LICENSES/LICENCE.rtlwifi_firmware.txt;md5=00d06cfd3eddd5a2698948ead2ad54a5 \
+                    file://LICENSES/LICENCE.rtlwifi-firmware.txt;md5=00d06cfd3eddd5a2698948ead2ad54a5 \
                     file://LICENSES/LICENSE.s5p-mfc;md5=5bdad20069b5c0268245609045374639 \
-                    file://LICENSES/LICENSE.sdma_firmware;md5=51e8c19ecc2270f4b8ea30341ad63ce9 \
+                    file://LICENSES/LICENSE.sdma-firmware;md5=51e8c19ecc2270f4b8ea30341ad63ce9 \
                     file://LICENSES/LICENCE.sensoray;md5=2273a7fed8223f6d3ef3e65f508f22eb \
                     file://LICENSES/LICENCE.siano;md5=4556c1bf830067f12ca151ad953ec2a5 \
                     file://LICENSES/LICENSE.tehuti;md5=2b0ebf8cdc4a1c4a49b8ad18c7cb2492 \
@@ -283,12 +285,12 @@ LIC_FILES_CHKSUM = "file://LICENSES/LICENCE.Abilis;md5=b5ee3f410780e56711ad48ead
                     "
 # WHENCE checksum is defined separately to ease overriding it if
 # class-devupstream is selected.
-WHENCE_CHKSUM  = "5fdc74405b5d6ee112d4f482ccdae43b"
+WHENCE_CHKSUM  = "7860f94f9bacebe665176db87e1c1145"
 
 # These are not common licenses, set NO_GENERIC_LICENSE for them
 # so that the license files will be copied from fetched source
 NO_GENERIC_LICENSE[Firmware-Abilis] = "LICENSES/LICENCE.Abilis"
-NO_GENERIC_LICENSE[Firmware-adsp-sst] = "LICENSES/LICENCE.adsp_sst"
+NO_GENERIC_LICENSE[Firmware-adsp-sst] = "LICENSES/LICENCE.adsp-sst"
 NO_GENERIC_LICENSE[Firmware-advansys] = "LICENSES/LICENCE.advansys"
 NO_GENERIC_LICENSE[Firmware-aeonsemi] = "LICENSES/LICENSE.aeonsemi"
 NO_GENERIC_LICENSE[Firmware-agere] = "LICENSES/LICENCE.agere"
@@ -298,25 +300,25 @@ NO_GENERIC_LICENSE[Firmware-alacritech] = "LICENSES/LICENCE.alacritech"
 NO_GENERIC_LICENSE[Firmware-amdgpu] = "LICENSES/LICENSE.amdgpu"
 NO_GENERIC_LICENSE[Firmware-amdisp] = "LICENSES/LICENSE.amdisp"
 NO_GENERIC_LICENSE[Firmware-amdnpu] = "LICENSES/LICENSE.amdnpu"
-NO_GENERIC_LICENSE[Firmware-amd-pmf] = "LICENSES/LICENSE.amd_pmf"
+NO_GENERIC_LICENSE[Firmware-amd-pmf] = "LICENSES/LICENSE.amd-pmf"
 NO_GENERIC_LICENSE[Firmware-amd-sev] = "LICENSES/LICENSE.amd-sev"
 NO_GENERIC_LICENSE[Firmware-amdsof] = "LICENSES/LICENSE.amdsof"
 NO_GENERIC_LICENSE[Firmware-amd-ucode] = "LICENSES/LICENSE.amd-ucode"
 NO_GENERIC_LICENSE[Firmware-amlogic] = "LICENSES/LICENSE.amlogic"
-NO_GENERIC_LICENSE[Firmware-amlogic-vdec] = "LICENSES/LICENSE.amlogic_vdec"
-NO_GENERIC_LICENSE[Firmware-amphion-vpu] = "LICENSES/LICENSE.amphion_vpu"
-NO_GENERIC_LICENSE[Firmware-atheros-firmware] = "LICENSES/LICENCE.atheros_firmware"
+NO_GENERIC_LICENSE[Firmware-amlogic-vdec] = "LICENSES/LICENSE.amlogic-vdec"
+NO_GENERIC_LICENSE[Firmware-amphion-vpu] = "LICENSES/LICENSE.amphion-vpu"
+NO_GENERIC_LICENSE[Firmware-atheros-firmware] = "LICENSES/LICENCE.atheros-firmware"
 NO_GENERIC_LICENSE[Firmware-atmel] = "LICENSES/LICENSE.atmel"
 NO_GENERIC_LICENSE[Firmware-awinic] = "LICENSES/LICENSE.awinic"
 NO_GENERIC_LICENSE[Firmware-bfa] = "LICENSES/LICENSE.bfa"
 NO_GENERIC_LICENSE[Firmware-bmi260] = "LICENSES/LICENSE.bmi260"
 NO_GENERIC_LICENSE[Firmware-bnx2] = "LICENSES/LICENCE.bnx2"
 NO_GENERIC_LICENSE[Firmware-bnx2x] = "LICENSES/LICENCE.bnx2x"
-NO_GENERIC_LICENSE[Firmware-broadcom-bcm43xx] = "LICENSES/LICENCE.broadcom_bcm43xx"
+NO_GENERIC_LICENSE[Firmware-broadcom-bcm43xx] = "LICENSES/LICENCE.broadcom-bcm43xx"
 NO_GENERIC_LICENSE[Firmware-ca0132] = "LICENSES/LICENCE.ca0132"
 NO_GENERIC_LICENSE[Firmware-cadence] = "LICENSES/LICENCE.cadence"
 NO_GENERIC_LICENSE[Firmware-cavium] = "LICENSES/LICENCE.cavium"
-NO_GENERIC_LICENSE[Firmware-chelsio-firmware] = "LICENSES/LICENCE.chelsio_firmware"
+NO_GENERIC_LICENSE[Firmware-chelsio-firmware] = "LICENSES/LICENCE.chelsio-firmware"
 NO_GENERIC_LICENSE[Firmware-cirrus] = "LICENSES/LICENSE.cirrus"
 NO_GENERIC_LICENSE[Firmware-cnm] = "LICENSES/LICENCE.cnm"
 NO_GENERIC_LICENSE[Firmware-conexant] = "LICENSES/LICENSE.conexant"
@@ -331,30 +333,30 @@ NO_GENERIC_LICENSE[Firmware-drxk] = "LICENSES/LICENSE.drxk"
 NO_GENERIC_LICENSE[Firmware-e100] = "LICENSES/LICENCE.e100"
 NO_GENERIC_LICENSE[Firmware-emi26] = "LICENSES/LICENCE.emi26"
 NO_GENERIC_LICENSE[Firmware-ene-firmware] = "LICENSES/LICENCE.ene_firmware"
-NO_GENERIC_LICENSE[Firmware-fw-sst-0f28] = "LICENSES/LICENCE.fw_sst_0f28"
+NO_GENERIC_LICENSE[Firmware-fw-sst-0f28] = "LICENSES/LICENCE.fw-sst-0f28"
 NO_GENERIC_LICENSE[Firmware-go7007] = "LICENSES/LICENCE.go7007"
-NO_GENERIC_LICENSE[Firmware-hfi1-firmware] = "LICENSES/LICENSE.hfi1_firmware"
+NO_GENERIC_LICENSE[Firmware-hfi1-firmware] = "LICENSES/LICENSE.hfi1-firmware"
 NO_GENERIC_LICENSE[Firmware-HP] = "LICENSES/LICENCE.HP"
 NO_GENERIC_LICENSE[Firmware-i915] = "LICENSES/LICENSE.i915"
-NO_GENERIC_LICENSE[Firmware-ib-qib] = "LICENSES/LICENSE.ib_qib"
-NO_GENERIC_LICENSE[Firmware-ibt-firmware] = "LICENSES/LICENCE.ibt_firmware"
+NO_GENERIC_LICENSE[Firmware-ib-qib] = "LICENSES/LICENSE.ib-qib"
+NO_GENERIC_LICENSE[Firmware-ibt-firmware] = "LICENSES/LICENCE.ibt-firmware"
 NO_GENERIC_LICENSE[Firmware-ice] = "LICENSES/LICENSE.ice"
-NO_GENERIC_LICENSE[Firmware-ice-enhanced] = "LICENSES/LICENSE.ice_enhanced"
+NO_GENERIC_LICENSE[Firmware-ice-enhanced] = "LICENSES/LICENSE.ice-enhanced"
 NO_GENERIC_LICENSE[Firmware-inside-secure] = "LICENSES/LICENCE.inside-secure"
 NO_GENERIC_LICENSE[Firmware-IntcSST2] = "LICENSES/LICENCE.IntcSST2"
 NO_GENERIC_LICENSE[Firmware-intel] = "LICENSES/LICENSE.intel"
-NO_GENERIC_LICENSE[Firmware-intel-vpu] = "LICENSES/LICENSE.intel_vpu"
-NO_GENERIC_LICENSE[Firmware-ipu3-firmware] = "LICENSES/LICENSE.ipu3_firmware"
+NO_GENERIC_LICENSE[Firmware-intel-vpu] = "LICENSES/LICENSE.intel-vpu"
+NO_GENERIC_LICENSE[Firmware-ipu3-firmware] = "LICENSES/LICENSE.ipu3-firmware"
 NO_GENERIC_LICENSE[Firmware-it913x] = "LICENSES/LICENCE.it913x"
 NO_GENERIC_LICENSE[Firmware-ivsc] = "LICENSES/LICENSE.ivsc"
-NO_GENERIC_LICENSE[Firmware-iwlwifi-firmware] = "LICENSES/LICENCE.iwlwifi_firmware"
+NO_GENERIC_LICENSE[Firmware-iwlwifi-firmware] = "LICENSES/LICENCE.iwlwifi-firmware"
 NO_GENERIC_LICENSE[Firmware-ixp4xx] = "LICENSES/LICENSE.ixp4xx"
 NO_GENERIC_LICENSE[Firmware-kaweth] = "LICENSES/LICENCE.kaweth"
 NO_GENERIC_LICENSE[Firmware-keyspan] = "LICENSES/LICENCE.keyspan"
 NO_GENERIC_LICENSE[Firmware-lenovo] = "LICENSES/LICENCE.lenovo"
 NO_GENERIC_LICENSE[Firmware-linaro] = "LICENSES/LICENCE.linaro"
 NO_GENERIC_LICENSE[Firmware-Lontium] = "LICENSES/LICENSE.Lontium"
-NO_GENERIC_LICENSE[Firmware-mali-csffw] = "LICENSES/LICENCE.mali_csffw"
+NO_GENERIC_LICENSE[Firmware-mali-csffw-vpu] = "LICENSES/LICENCE.mali-csffw-vpu"
 NO_GENERIC_LICENSE[Firmware-Marvell] = "LICENSES/LICENCE.Marvell"
 NO_GENERIC_LICENSE[Firmware-mediatek] = "LICENSES/LICENCE.mediatek"
 NO_GENERIC_LICENSE[Firmware-mellanox] = "LICENSES/LICENSE.mellanox"
@@ -367,35 +369,36 @@ NO_GENERIC_LICENSE[Firmware-myri10ge-firmware] = "LICENSES/LICENCE.myri10ge_firm
 NO_GENERIC_LICENSE[Firmware-netronome] = "LICENSES/LICENCE.Netronome"
 NO_GENERIC_LICENSE[Firmware-nvidia] = "LICENSES/LICENCE.nvidia"
 NO_GENERIC_LICENSE[Firmware-nxp] = "LICENSES/LICENSE.nxp"
-NO_GENERIC_LICENSE[Firmware-nxp-mc-firmware] = "LICENSES/LICENSE.nxp_mc_firmware"
+NO_GENERIC_LICENSE[Firmware-nxp-mc-firmware] = "LICENSES/LICENSE.nxp-mc-firmware"
 NO_GENERIC_LICENSE[Firmware-OLPC] = "LICENSES/LICENCE.OLPC"
 NO_GENERIC_LICENSE[Firmware-ath9k-htc] = "LICENSES/LICENCE.open-ath9k-htc-firmware"
 NO_GENERIC_LICENSE[Firmware-phanfw] = "LICENSES/LICENCE.phanfw"
 NO_GENERIC_LICENSE[Firmware-powervr] = "LICENSES/LICENSE.powervr"
-NO_GENERIC_LICENSE[Firmware-qat] = "LICENSES/LICENCE.qat_firmware"
+NO_GENERIC_LICENSE[Firmware-qat] = "LICENSES/LICENCE.qat-firmware"
 NO_GENERIC_LICENSE[Firmware-qcom] = "LICENSES/LICENSE.qcom"
 NO_GENERIC_LICENSE[Firmware-qcom-2] = "LICENSES/LICENSE.qcom-2"
+NO_GENERIC_LICENSE[Firmware-qcom-3] = "LICENSES/LICENSE.qcom-3"
 NO_GENERIC_LICENSE[Firmware-qcom-yamato] = "LICENSES/LICENSE.qcom_yamato"
 NO_GENERIC_LICENSE[Firmware-qed] = "LICENSES/LICENSE.qed"
 NO_GENERIC_LICENSE[Firmware-qla1280] = "LICENSES/LICENCE.qla1280"
 NO_GENERIC_LICENSE[Firmware-qla2xxx] = "LICENSES/LICENCE.qla2xxx"
-NO_GENERIC_LICENSE[Firmware-qualcommAthos-ar3k] = "LICENSES/LICENSE.QualcommAtheros_ar3k"
-NO_GENERIC_LICENSE[Firmware-qualcommAthos-ath10k] = "LICENSES/LICENSE.QualcommAtheros_ath10k"
+NO_GENERIC_LICENSE[Firmware-qualcommAthos-ar3k] = "LICENSES/LICENSE.QualcommAtheros-ar3k"
+NO_GENERIC_LICENSE[Firmware-qualcommAthos-ath10k] = "LICENSES/LICENSE.QualcommAtheros-ath10k"
 NO_GENERIC_LICENSE[Firmware-r8169] = "LICENSES/LICENSE.r8169"
-NO_GENERIC_LICENSE[Firmware-r8a779x-usb3] = "LICENSES/LICENCE.r8a779x_usb3"
+NO_GENERIC_LICENSE[Firmware-r8a779x-usb3] = "LICENSES/LICENCE.r8a779x-usb3"
 NO_GENERIC_LICENSE[Firmware-radeon] = "LICENSES/LICENSE.radeon"
-NO_GENERIC_LICENSE[Firmware-ralink-a-mediatek-company-firmware] = "LICENSES/LICENCE.ralink_a_mediatek_company_firmware"
+NO_GENERIC_LICENSE[Firmware-ralink-a-mediatek-company-firmware] = "LICENSES/LICENCE.ralink-a-mediatek-company-firmware"
 NO_GENERIC_LICENSE[Firmware-ralink-firmware] = "LICENSES/LICENCE.ralink-firmware.txt"
-NO_GENERIC_LICENSE[Firmware-r8a779g-pcie-phy] = "LICENSES/LICENCE.r8a779g_pcie_phy"
+NO_GENERIC_LICENSE[Firmware-r8a779g-pcie-phy] = "LICENSES/LICENCE.r8a779g-pcie-phy"
 NO_GENERIC_LICENSE[Firmware-rockchip] = "LICENSES/LICENCE.rockchip"
 NO_GENERIC_LICENSE[Firmware-rp2] = "LICENSES/LICENSE.rp2"
 NO_GENERIC_LICENSE[Firmware-rsi] = "LICENSES/LICENSE.rsi"
 NO_GENERIC_LICENSE[Firmware-rt1320] = "LICENSES/LICENSE.rt1320"
-NO_GENERIC_LICENSE[Firmware-rtlwifi-firmware] = "LICENSES/LICENCE.rtlwifi_firmware.txt"
+NO_GENERIC_LICENSE[Firmware-rtlwifi-firmware] = "LICENSES/LICENCE.rtlwifi-firmware.txt"
 NO_GENERIC_LICENSE[Firmware-s5p-mfc] = "LICENSES/LICENSE.s5p-mfc"
 NO_GENERIC_LICENSE[Firmware-sensoray] = "LICENSES/LICENCE.sensoray"
 NO_GENERIC_LICENSE[Firmware-siano] = "LICENSES/LICENCE.siano"
-NO_GENERIC_LICENSE[Firmware-imx-sdma-firmware] = "LICENSES/LICENSE.sdma_firmware"
+NO_GENERIC_LICENSE[Firmware-imx-sdma-firmware] = "LICENSES/LICENSE.sdma-firmware"
 NO_GENERIC_LICENSE[Firmware-tehuti] = "LICENSES/LICENSE.tehuti"
 NO_GENERIC_LICENSE[Firmware-ti-connectivity] = "LICENSES/LICENCE.ti-connectivity"
 NO_GENERIC_LICENSE[Firmware-ti-keystone] = "LICENSES/LICENCE.ti-keystone"
@@ -425,7 +428,7 @@ SRC_URI:class-devupstream = "git://git.kernel.org/pub/scm/linux/kernel/git/firmw
 # Pin this to the 20220509 release, override this in local.conf
 SRCREV:class-devupstream ?= "b19cbdca78ab2adfd210c91be15a22568e8b8cae"
 
-SRC_URI[sha256sum] = "2cabe10253005f55bf4bbc0ebb25c0964d66f7c4121ffa47853ff1e70ea1aa54"
+SRC_URI[sha256sum] = "c87e3991a53c78308c1eaa96d2ccf546980593eb09831fdba0a100acde37500c"
 
 inherit allarch
 
@@ -537,12 +540,13 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-ti-connectivity-license ${PN}-wl1251-license ${PN}-wlcommon ${PN}-wl1251 ${PN}-wl12xx ${PN}-wl18xx ${PN}-cc33xx \
              ${PN}-ti-keystone-license ${PN}-ti-keystone \
              ${PN}-ti-tspa-license ${PN}-ti-pcm6240 \
-             ${PN}-ti-tas2563 ${PN}-ti-tas257x ${PN}-ti-tas2781 ${PN}-ti-tas2783 ${PN}-ti-vpe \
+             ${PN}-ti-tac5xx2 ${PN}-ti-tas2563 ${PN}-ti-tas257x \
+             ${PN}-ti-tas2781 ${PN}-ti-tas2783 ${PN}-ti-vpe \
              ${PN}-ti-usb-3410-5052 \
              ${PN}-vt6656-license ${PN}-vt6656 \
              ${PN}-rs9113 ${PN}-rs9116 ${PN}-rsi-91x \
-             ${PN}-rtl-license ${PN}-rtl8188 ${PN}-rtl8192cu ${PN}-rtl8192ce ${PN}-rtl8192su \
-             ${PN}-rtl8261c ${PN}-rtl8261d ${PN}-rtl8723 ${PN}-rtl8821 \
+             ${PN}-rtl-license ${PN}-rtl8188 ${PN}-rtl8189e ${PN}-rtl8192cu ${PN}-rtl8192ce ${PN}-rtl8192su \
+             ${PN}-rtl8261c ${PN}-rtl8261d ${PN}-rtl8723 ${PN}-rtl8723d ${PN}-rtl8821 \
              ${PN}-rtl8761 \
              ${PN}-rtl8125 \
              ${PN}-rtl8168 \
@@ -671,7 +675,8 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-linaro-license \
              ${PN}-mali-csffw-arch108 ${PN}-mali-csffw-arch1010 ${PN}-mali-csffw-arch1012 \
              ${PN}-mali-csffw-arch118 ${PN}-mali-csffw-arch128 ${PN}-mali-csffw-arch138 \
-             ${PN}-mali-csffw-arch148 ${PN}-mali-csffw-license \
+             ${PN}-mali-csffw-arch148 ${PN}-mali-csffw-arch158 ${PN}-mali-csffw-arch1514 \
+             ${PN}-mali-vpu ${PN}-mali-csffw-vpu-license \
              ${PN}-mellanox \
              ${PN}-mm8108 \
              ${PN}-nvidia-license \
@@ -698,7 +703,7 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-prestera \
              ${PN}-qat ${PN}-qat-license \
              ${PN}-qed \
-             ${PN}-qcom-license ${PN}-qcom-2-license ${PN}-qcom-yamato-license \
+             ${PN}-qcom-license ${PN}-qcom-2-license ${PN}-qcom-3-license ${PN}-qcom-yamato-license \
              ${PN}-qcom-aic100 ${PN}-qcom-qdu100 \
              ${PN}-qcom-venus-1.8 ${PN}-qcom-venus-4.2 ${PN}-qcom-venus-5.2 ${PN}-qcom-venus-5.4 ${PN}-qcom-venus-6.0 \
              ${PN}-qcom-vpu \
@@ -722,11 +727,11 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-qcom-eliza-adreno ${PN}-qcom-eliza-audio ${PN}-qcom-eliza-compute ${PN}-qcom-eliza-qupv3fw \
              ${PN}-qcom-glymur-adreno ${PN}-qcom-glymur-asus-zenbook-a14-audio-tplg \
              ${PN}-qcom-glymur-asus-zenbook-a16-audio-tplg  ${PN}-qcom-glymur-audio ${PN}-qcom-glymur-compute \
-             ${PN}-qcom-glymur-lenovo-t14s-g7-audio-tplg  ${PN}-qcom-glymur-soccp \
+             ${PN}-qcom-glymur-lenovo-t14s-g7-audio-tplg  ${PN}-qcom-glymur-soccp ${PN}-qcom-glymur-usb4 \
              ${PN}-qcom-hawi-adreno ${PN}-qcom-hawi-audio ${PN}-qcom-hawi-compute \
              ${PN}-qcom-kaanapali-adreno ${PN}-qcom-kaanapali-audio \
              ${PN}-qcom-kaanapali-compute ${PN}-qcom-kaanapali-soccp \
-             ${PN}-qcom-maili-adreno ${PN}-qcom-maili-audio \
+             ${PN}-qcom-maili-adreno ${PN}-qcom-maili-audio ${PN}-qcom-molokai-audio-tplg \
              ${PN}-qcom-nord-adreno ${PN}-qcom-nord-audio ${PN}-qcom-nord-compute \
              ${PN}-qcom-nord-qupv3fw ${PN}-qcom-nord-soccp \
              ${PN}-qcom-qcm2290-adreno ${PN}-qcom-qcm2290-audio ${PN}-qcom-qcm2290-modem \
@@ -748,6 +753,7 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-qcom-sc8280xp-lenovo-x13s-compute \
              ${PN}-qcom-sc8280xp-lenovo-x13s-sensors \
              ${PN}-qcom-sc8280xp-lenovo-x13s-vpu \
+             ${PN}-qcom-sc8280xp-microsoft-blackrock-audio-tplg \
              ${PN}-qcom-sc8280xp-radxa-dragon-q8b-audio \
              ${PN}-qcom-sdm845-adreno ${PN}-qcom-sdm845-audio ${PN}-qcom-sdm845-compute \
              ${PN}-qcom-sdm845-shift6mq-adreno ${PN}-qcom-sdm845-shift6mq-modem ${PN}-qcom-sdm845-shift6mq-wifi \
@@ -778,11 +784,15 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-qcom-x1e80100-lenovo-t14s-g6-compute ${PN}-qcom-x1e80100-lenovo-t14s-g6-vpu \
              ${PN}-qcom-x1e80100-lenovo-yoga-slim7x-adreno ${PN}-qcom-x1e80100-lenovo-yoga-slim7x-audio \
              ${PN}-qcom-x1e80100-lenovo-yoga-slim7x-compute ${PN}-qcom-x1e80100-lenovo-yoga-slim7x-vpu \
+             ${PN}-qcom-x1e80100-thundercomm-devkit-adreno \
+             ${PN}-qcom-x1e80100-thundercomm-devkit-audio \
+             ${PN}-qcom-x1e80100-thundercomm-devkit-compute \
              ${PN}-qcom-x1e80100-qupv3fw \
+             ${PN}-qcom-x1e80100-usb4 \
              ${PN}-qcom-x1p42100-adreno \
              ${PN}-qla2xxx ${PN}-qla2xxx-license \
              ${PN}-rockchip-license ${PN}-rockchip-dptx ${PN}-rockchip-pcie \
-             ${PN}-amlogic-vdec-license ${PN}-amlogic-vdec \
+             ${PN}-amlogic-s4 ${PN}-amlogic-vdec-license ${PN}-amlogic-vdec \
              ${PN}-lt7911exc ${PN}-lt8713sx ${PN}-lt9611c ${PN}-lt9611uxc ${PN}-lontium-license \
              ${PN}-wfx-license ${PN}-wfx \
              ${PN}-whence-license \
@@ -880,7 +890,7 @@ LICENSE:${PN}-amphion-vpu-license = "LicenseRef-Firmware-amphion-vpu"
 
 FILES:${PN}-amphion-vpu = "${firmwaredir}/amphion/*"
 FILES:${PN}-amphion-vpu-license = " \
-  ${firmwaredir}/LICENSE.amphion_vpu \
+  ${firmwaredir}/LICENSE.amphion-vpu \
 "
 RDEPENDS:${PN}-amphion-vpu += "${PN}-amphion-vpu-license"
 
@@ -904,7 +914,7 @@ LICENSE:${PN}-ath6k = "LicenseRef-Firmware-atheros-firmware"
 LICENSE:${PN}-ath9k = "LicenseRef-Firmware-atheros-firmware"
 LICENSE:${PN}-atheros-license = "LicenseRef-Firmware-atheros-firmware"
 
-FILES:${PN}-atheros-license = "${firmwaredir}/LICENCE.atheros_firmware"
+FILES:${PN}-atheros-license = "${firmwaredir}/LICENCE.atheros-firmware"
 FILES:${PN}-ar5523 = " \
   ${firmwaredir}/ar5523.bin* \
 "
@@ -975,8 +985,8 @@ LICENSE:${PN}-aic-aic8800d80n = "LicenseRef-Firmware-aic"
 LICENSE:${PN}-qca-qca2066 = "LicenseRef-Firmware-qualcommAthos-ath10k"
 LICENSE:${PN}-qca-qca61x4-serial = "LicenseRef-Firmware-qualcommAthos-ath10k"
 LICENSE:${PN}-qca-qca61x4-usb = "LicenseRef-Firmware-qualcommAthos-ath10k"
-LICENSE:${PN}-qca-qca6390 = "LicenseRef-Firmware-qualcommAthos-ath10k"
-LICENSE:${PN}-qca-qca6698 = "LicenseRef-Firmware-qualcommAthos-ath10k"
+LICENSE:${PN}-qca-qca6390 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qca-qca6698 = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qca-qcc2072 = "LicenseRef-Firmware-qualcommAthos-ath10k AND LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qca-wcn3950 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qca-wcn3988 = "LicenseRef-Firmware-qcom"
@@ -985,12 +995,12 @@ LICENSE:${PN}-qca-wcn6750 = "LicenseRef-Firmware-qualcommAthos-ath10k"
 LICENSE:${PN}-qca-wcn685x = "LicenseRef-Firmware-qualcommAthos-ath10k"
 LICENSE:${PN}-qca-wcn7850 = "LicenseRef-Firmware-qcom"
 
-FILES:${PN}-ar3k-license = "${firmwaredir}/LICENSE.QualcommAtheros_ar3k"
+FILES:${PN}-ar3k-license = "${firmwaredir}/LICENSE.QualcommAtheros-ar3k"
 FILES:${PN}-ar3k = " \
   ${firmwaredir}/ar3k \
 "
 
-FILES:${PN}-ath10k-license = "${firmwaredir}/LICENSE.QualcommAtheros_ath10k"
+FILES:${PN}-ath10k-license = "${firmwaredir}/LICENSE.QualcommAtheros-ath10k"
 FILES:${PN}-ath10k-qca4019 = "${firmwaredir}/ath10k/QCA4019"
 FILES:${PN}-ath10k-qca6174 = "${firmwaredir}/ath10k/QCA6174"
 FILES:${PN}-ath10k-qca9377 = "${firmwaredir}/ath10k/QCA9377"
@@ -1175,8 +1185,8 @@ RDEPENDS:${PN}-qca += "${PN}-ath10k-license ${PN}-qcom-license"
 RDEPENDS:${PN}-qca-qca2066 += "${PN}-ath10k-license"
 RDEPENDS:${PN}-qca-qca61x4-serial += "${PN}-ath10k-license"
 RDEPENDS:${PN}-qca-qca61x4-usb += "${PN}-ath10k-license"
-RDEPENDS:${PN}-qca-qca6390 += "${PN}-ath10k-license"
-RDEPENDS:${PN}-qca-qca6698 += "${PN}-ath10k-license"
+RDEPENDS:${PN}-qca-qca6390 += "${PN}-qcom-license"
+RDEPENDS:${PN}-qca-qca6698 += "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qca-qcc2072 += "${PN}-ath10k-license ${PN}-qcom-license"
 RDEPENDS:${PN}-qca-wcn3950 += "${PN}-qcom-license"
 RDEPENDS:${PN}-qca-wcn3988 += "${PN}-qcom-license"
@@ -1197,7 +1207,7 @@ RDEPENDS:${PN}-ralink += "${PN}-ralink-license"
 
 # For mediatek MT7601U
 LICENSE:${PN}-mt76x-license = "LicenseRef-Firmware-ralink-a-mediatek-company-firmware"
-FILES:${PN}-mt76x-license = "${firmwaredir}/LICENCE.ralink_a_mediatek_company_firmware"
+FILES:${PN}-mt76x-license = "${firmwaredir}/LICENCE.ralink-a-mediatek-company-firmware"
 
 LICENSE:${PN}-mt7601u = "LicenseRef-Firmware-ralink-a-mediatek-company-firmware"
 
@@ -1398,35 +1408,47 @@ FILES:${PN}-lt9611c = "${firmwaredir}/Lontium/lt9611c_fw.bin*"
 FILES:${PN}-lt9611uxc = "${firmwaredir}/lt9611uxc_fw.bin* ${firmwaredir}/Lontium/lt9611uxc_fw.bin*"
 
 # For Arm Mali
-FILES:${PN}-mali-csffw-license = "${firmwaredir}/LICENCE.mali_csffw"
+FILES:${PN}-mali-csffw-vpu-license = "${firmwaredir}/LICENCE.mali-csffw-vpu"
 
-LICENSE:${PN}-mali-csffw-arch108 = "LicenseRef-Firmware-mali-csffw"
+LICENSE:${PN}-mali-csffw-arch108 = "LicenseRef-Firmware-mali-csffw-vpu"
 FILES:${PN}-mali-csffw-arch108 = "${firmwaredir}/arm/mali/arch10.8/mali_csffw.bin*"
-RDEPENDS:${PN}-mali-csffw-arch108 += "${PN}-mali-csffw-license"
+RDEPENDS:${PN}-mali-csffw-arch108 += "${PN}-mali-csffw-vpu-license"
 
-LICENSE:${PN}-mali-csffw-arch1010 = "LicenseRef-Firmware-mali-csffw"
+LICENSE:${PN}-mali-csffw-arch1010 = "LicenseRef-Firmware-mali-csffw-vpu"
 FILES:${PN}-mali-csffw-arch1010 = "${firmwaredir}/arm/mali/arch10.10/mali_csffw.bin*"
-RDEPENDS:${PN}-mali-csffw-arch1010 += "${PN}-mali-csffw-license"
+RDEPENDS:${PN}-mali-csffw-arch1010 += "${PN}-mali-csffw-vpu-license"
 
-LICENSE:${PN}-mali-csffw-arch1012 = "LicenseRef-Firmware-mali-csffw"
+LICENSE:${PN}-mali-csffw-arch1012 = "LicenseRef-Firmware-mali-csffw-vpu"
 FILES:${PN}-mali-csffw-arch1012 = "${firmwaredir}/arm/mali/arch10.12/mali_csffw.bin*"
-RDEPENDS:${PN}-mali-csffw-arch1012 += "${PN}-mali-csffw-license"
+RDEPENDS:${PN}-mali-csffw-arch1012 += "${PN}-mali-csffw-vpu-license"
 
-LICENSE:${PN}-mali-csffw-arch118 = "LicenseRef-Firmware-mali-csffw"
+LICENSE:${PN}-mali-csffw-arch118 = "LicenseRef-Firmware-mali-csffw-vpu"
 FILES:${PN}-mali-csffw-arch118 = "${firmwaredir}/arm/mali/arch11.8/mali_csffw.bin*"
-RDEPENDS:${PN}-mali-csffw-arch118 += "${PN}-mali-csffw-license"
+RDEPENDS:${PN}-mali-csffw-arch118 += "${PN}-mali-csffw-vpu-license"
 
-LICENSE:${PN}-mali-csffw-arch128 = "LicenseRef-Firmware-mali-csffw"
+LICENSE:${PN}-mali-csffw-arch128 = "LicenseRef-Firmware-mali-csffw-vpu"
 FILES:${PN}-mali-csffw-arch128 = "${firmwaredir}/arm/mali/arch12.8/mali_csffw.bin*"
-RDEPENDS:${PN}-mali-csffw-arch128 += "${PN}-mali-csffw-license"
+RDEPENDS:${PN}-mali-csffw-arch128 += "${PN}-mali-csffw-vpu-license"
 
-LICENSE:${PN}-mali-csffw-arch138 = "LicenseRef-Firmware-mali-csffw"
+LICENSE:${PN}-mali-csffw-arch138 = "LicenseRef-Firmware-mali-csffw-vpu"
 FILES:${PN}-mali-csffw-arch138 = "${firmwaredir}/arm/mali/arch13.8/mali_csffw.bin*"
-RDEPENDS:${PN}-mali-csffw-arch138 += "${PN}-mali-csffw-license"
+RDEPENDS:${PN}-mali-csffw-arch138 += "${PN}-mali-csffw-vpu-license"
 
-LICENSE:${PN}-mali-csffw-arch148 = "LicenseRef-Firmware-mali-csffw"
+LICENSE:${PN}-mali-csffw-arch148 = "LicenseRef-Firmware-mali-csffw-vpu"
 FILES:${PN}-mali-csffw-arch148 = "${firmwaredir}/arm/mali/arch14.8/mali_csffw.bin*"
-RDEPENDS:${PN}-mali-csffw-arch148 += "${PN}-mali-csffw-license"
+RDEPENDS:${PN}-mali-csffw-arch148 += "${PN}-mali-csffw-vpu-license"
+
+LICENSE:${PN}-mali-csffw-arch158 = "LicenseRef-Firmware-mali-csffw-vpu"
+FILES:${PN}-mali-csffw-arch158 = "${firmwaredir}/arm/mali/arch15.8/mali_csffw.bin*"
+RDEPENDS:${PN}-mali-csffw-arch158 += "${PN}-mali-csffw-vpu-license"
+
+LICENSE:${PN}-mali-csffw-arch1514 = "LicenseRef-Firmware-mali-csffw-vpu"
+FILES:${PN}-mali-csffw-arch1514 = "${firmwaredir}/arm/mali/arch15.14/mali_csffw.bin*"
+RDEPENDS:${PN}-mali-csffw-arch1514 += "${PN}-mali-csffw-vpu-license"
+
+LICENSE:${PN}-mali-vpu = "LicenseRef-Firmware-mali-csffw-vpu"
+FILES:${PN}-mali-vpu = "${firmwaredir}/arm/mali-vpu/V76/h264dec.fwb*"
+RDEPENDS:${PN}-mali-vpu += "${PN}-mali-csffw-vpu-license"
 
 # For marvell
 LICENSE:${PN}-pcie8897 = "LicenseRef-Firmware-Marvell"
@@ -1623,7 +1645,7 @@ LICENSE:${PN}-nxp-mc-license = "LicenseRef-Firmware-nxp-mc-firmware"
 
 FILES:${PN}-nxp-mc = "${firmwaredir}/dpaa2/mc/*"
 FILES:${PN}-nxp-mc-license = " \
-  ${firmwaredir}/LICENSE.nxp_mc_firmware \
+  ${firmwaredir}/LICENSE.nxp-mc-firmware \
 "
 RDEPENDS:${PN}-nxp-mc += "${PN}-nxp-mc-license"
 
@@ -1704,12 +1726,14 @@ RDEPENDS:${PN}-rsi-91x += "${PN}-whence-license"
 
 # For rtl
 LICENSE:${PN}-rtl8188 = "LicenseRef-Firmware-rtlwifi-firmware"
+LICENSE:${PN}-rtl8189e = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8192cu = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8192ce = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8192su = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8261c = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8261d = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8723 = "LicenseRef-Firmware-rtlwifi-firmware"
+LICENSE:${PN}-rtl8723d = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8761 = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8821 = "LicenseRef-Firmware-rtlwifi-firmware"
 LICENSE:${PN}-rtl8822 = "LicenseRef-Firmware-rtlwifi-firmware"
@@ -1727,11 +1751,15 @@ LICENSE:${PN}-rtl8125 = "LicenseRef-Firmware-WHENCE"
 LICENSE:${PN}-rtl8168 = "LicenseRef-Firmware-WHENCE"
 
 FILES:${PN}-rtl-license = " \
-  ${firmwaredir}/LICENCE.rtlwifi_firmware.txt \
+  ${firmwaredir}/LICENCE.rtlwifi-firmware.txt \
 "
 FILES:${PN}-rtl8188 = " \
   ${firmwaredir}/rtlwifi/rtl8188*.bin* \
 "
+FILES:${PN}-rtl8189e = " \
+  ${firmwaredir}/rtlwifi/rtl8188*.bin* \
+  ${firmwaredir}/rtw88/rtw8189e_fw.bin* \
+"
 FILES:${PN}-rtl8192cu = " \
   ${firmwaredir}/rtlwifi/rtl8192cufw*.bin* \
 "
@@ -1752,6 +1780,9 @@ FILES:${PN}-rtl8723 = " \
   ${firmwaredir}/rtw88/rtw8723*.bin* \
   ${firmwaredir}/rtl_bt/rtl8723*.bin* \
 "
+FILES:${PN}-rtl8723d = " \
+  ${firmwaredir}/rtl_bt/rtl8723ds*.bin* \
+"
 FILES:${PN}-rtl8821 = " \
   ${firmwaredir}/rtlwifi/rtl8821*.bin* \
   ${firmwaredir}/rtw88/README* \
@@ -1802,12 +1833,14 @@ FILES:${PN}-rtl8703 = "${firmwaredir}/rtw88/rtw8703*"
 FILES:${PN}-rtl8814 = "${firmwaredir}/rtw88/rtw8814*"
 
 RDEPENDS:${PN}-rtl8188 += "${PN}-rtl-license"
+RDEPENDS:${PN}-rtl8189e += "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8192ce += "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8192cu += "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8192su = "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8261c = "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8261d = "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8723 += "${PN}-rtl-license"
+RDEPENDS:${PN}-rtl8723d += "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8821 += "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8761 += "${PN}-rtl-license"
 RDEPENDS:${PN}-rtl8822 += "${PN}-rtl-license"
@@ -1896,6 +1929,13 @@ RDEPENDS:${PN}-ti-keystone += "${PN}-ti-keystone-license"
 LICENSE:${PN}-ti-tspa-license = "LicenseRef-Firmware-ti-tspa"
 FILES:${PN}-ti-tspa-license = "${firmwaredir}/LICENCE.ti-tspa"
 
+# For ti-tac5xx2 - tac5572 firmware
+LICENSE:${PN}-ti-tac5xx2 = "LicenseRef-Firmware-ti-tspa"
+FILES:${PN}-ti-tac5xx2 = "\
+    ${firmwaredir}/ti/audio/tac5572/* \
+"
+RDEPENDS:${PN}-ti-tac5xx2 = "${PN}-ti-tspa-license"
+
 # For ti-tas2563 - tas2563 firmware
 LICENSE:${PN}-ti-tas2563 = "LicenseRef-Firmware-ti-tspa"
 FILES:${PN}-ti-tas2563 = "\
@@ -2015,7 +2055,7 @@ RDEPENDS:${PN}-xc5000c += "${PN}-xc5000c-license"
 # for i in `grep brcm WHENCE  | grep ^File | sed 's/File: brcm.//g'`; do pkg=`echo $i | sed 's/-[sp40].*//g; s/\.bin//g; s/brcmfmac/bcm/g; s/_hdr/-hdr/g; s/BCM/bcm-0bb4-0306/g'`; echo -e "             \${PN}-$pkg \\"; done  | sort -u
 
 LICENSE:${PN}-broadcom-license = "LicenseRef-Firmware-broadcom-bcm43xx"
-FILES:${PN}-broadcom-license = "${firmwaredir}/LICENCE.broadcom_bcm43xx"
+FILES:${PN}-broadcom-license = "${firmwaredir}/LICENCE.broadcom-bcm43xx"
 
 # for i in `grep brcm WHENCE  | grep ^File | sed 's/File: brcm.//g'`; do pkg=`echo $i | sed 's/-[sp40].*//g; s/\.bin//g; s/brcmfmac/bcm/g; s/_hdr/-hdr/g; s/BCM/bcm-0bb4-0306/g'`; echo "$i - $pkg"; echo -e "FILES:\${PN}-$pkg = \"\${firmwaredir}/brcm/$i\""; done | grep ^FILES
 
@@ -2233,7 +2273,7 @@ RCONFLICTS:${PN}-imx-sdma-imx6q = "firmware-imx-sdma-imx6q"
 
 FILES:${PN}-imx-sdma-imx7d = "${firmwaredir}/imx/sdma/sdma-imx7d.bin*"
 
-FILES:${PN}-imx-sdma-license = "${firmwaredir}/LICENSE.sdma_firmware"
+FILES:${PN}-imx-sdma-license = "${firmwaredir}/LICENSE.sdma-firmware"
 
 RDEPENDS:${PN}-imx-sdma-imx6q += "${PN}-imx-sdma-license"
 RDEPENDS:${PN}-imx-sdma-imx7d += "${PN}-imx-sdma-license"
@@ -2268,7 +2308,7 @@ LICENSE:${PN}-iwlwifi-ty        = "LicenseRef-Firmware-iwlwifi-firmware"
 LICENSE:${PN}-iwlwifi-misc      = "LicenseRef-Firmware-iwlwifi-firmware"
 LICENSE:${PN}-iwlwifi-license   = "LicenseRef-Firmware-iwlwifi-firmware"
 
-FILES:${PN}-iwlwifi-license = "${firmwaredir}/LICENCE.iwlwifi_firmware"
+FILES:${PN}-iwlwifi-license = "${firmwaredir}/LICENCE.iwlwifi-firmware"
 FILES:${PN}-iwlwifi-135-6 = "${firmwaredir}/iwlwifi-135-6.ucode* ${firmwaredir}/intel/iwlwifi/iwlwifi-135-6.ucode*"
 FILES:${PN}-iwlwifi-3160-7 = "${firmwaredir}/iwlwifi-3160-7.ucode* ${firmwaredir}/intel/iwlwifi/iwlwifi-3160-7.ucode*"
 FILES:${PN}-iwlwifi-3160-8 = "${firmwaredir}/iwlwifi-3160-8.ucode* ${firmwaredir}/intel/iwlwifi/iwlwifi-3160-8.ucode*"
@@ -2357,7 +2397,7 @@ LICENSE:${PN}-ibt-18    = "LicenseRef-Firmware-ibt-firmware"
 LICENSE:${PN}-ibt-20 = "LicenseRef-Firmware-ibt-firmware"
 LICENSE:${PN}-ibt-misc    = "LicenseRef-Firmware-ibt-firmware"
 
-FILES:${PN}-ibt-license = "${firmwaredir}/LICENCE.ibt_firmware"
+FILES:${PN}-ibt-license = "${firmwaredir}/LICENCE.ibt-firmware"
 FILES:${PN}-ibt-hw-37-7 = "${firmwaredir}/intel/ibt-hw-37.7*.bseq*"
 FILES:${PN}-ibt-hw-37-8 = "${firmwaredir}/intel/ibt-hw-37.8*.bseq*"
 FILES:${PN}-ibt-11-5    = "${firmwaredir}/intel/ibt-11-5.sfi* ${firmwaredir}/intel/ibt-11-5.ddc*"
@@ -2394,7 +2434,7 @@ FILES:${PN}-ice-enhanced           = " \
   ${firmwaredir}/intel/ice/ddp-wireless_edge/* \
 "
 FILES:${PN}-ice-enhanced-license   = " \
-  ${firmwaredir}/LICENSE.ice_enhanced \
+  ${firmwaredir}/LICENSE.ice-enhanced \
 "
 RDEPENDS:${PN}-ice-enhanced        = "${PN}-ice-enhanced-license"
 
@@ -2407,7 +2447,7 @@ FILES:${PN}-ice         = " \
 "
 RDEPENDS:${PN}-ice      = "${PN}-ice-license"
 
-FILES:${PN}-adsp-sst-license      = "${firmwaredir}/LICENCE.adsp_sst"
+FILES:${PN}-adsp-sst-license      = "${firmwaredir}/LICENCE.adsp-sst"
 LICENSE:${PN}-adsp-sst            = "LicenseRef-Firmware-adsp-sst"
 LICENSE:${PN}-adsp-sst-license    = "LicenseRef-Firmware-adsp-sst"
 FILES:${PN}-adsp-sst              = "\
@@ -2424,7 +2464,7 @@ FILES:${PN}-snd-soc-avs = "${firmwaredir}/intel/avs/*"
 # For QAT
 LICENSE:${PN}-qat         = "LicenseRef-Firmware-qat"
 LICENSE:${PN}-qat-license = "LicenseRef-Firmware-qat"
-FILES:${PN}-qat-license   = "${firmwaredir}/LICENCE.qat_firmware"
+FILES:${PN}-qat-license   = "${firmwaredir}/LICENCE.qat-firmware"
 FILES:${PN}-qat           = "${firmwaredir}/qat*.bin* ${firmwaredir}/intel/qat/qat*.bin*"
 RDEPENDS:${PN}-qat        = "${PN}-qat-license"
 
@@ -2437,61 +2477,62 @@ FILES:${PN}-linaro-license   = "${firmwaredir}/LICENCE.linaro"
 # For QCOM VPU/GPU and SDM845
 LICENSE:${PN}-qcom-license = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-2-license = "LicenseRef-Firmware-qcom-2"
+LICENSE:${PN}-qcom-3-license = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-yamato-license = "LicenseRef-Firmware-qcom-yamato"
 LICENSE:${PN}-qcom-aic100 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qdu100 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-venus-1.8 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-venus-4.2 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-venus-5.2 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-venus-5.4 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-venus-6.0 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-venus-5.4 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-venus-6.0 = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-vpu = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-vpu-ar50lt-p1 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-vpu-20-p1 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-20-p4 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-30-p1 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-30-p4 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-33-p2 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-33-p4 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-35-p4 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-36-p4 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-40-p1 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-40-p2 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-vpu-50-p2 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-20-p4 = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-vpu-30-p1 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-vpu-30-p4 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-vpu-33-p2 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-vpu-33-p4 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-vpu-35-p4 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-vpu-36-p4 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-vpu-40-p1 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-vpu-40-p2 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-vpu-50-p2 = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-adreno-a2xx = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-qcom-yamato"
 LICENSE:${PN}-qcom-adreno-a3xx = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-adreno-a4xx = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-adreno-a530 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-a612 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-a623 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-adreno-a612 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-a623 = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-adreno-a630 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-a640 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-a650 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-adreno-a640 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-a650 = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-adreno-a660 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-adreno-a663 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-a702 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-a730 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-a740 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-adreno-a702 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-a730 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-a740 = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-adreno-g705 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g709 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g713 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g715 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g716 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g717 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g800 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g801 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g802 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g811 = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-adreno-g814 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-adreno-g709 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-g713 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-g715 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-g716 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-g717 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-g800 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-g801 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-g802 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-g811 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-adreno-g814 = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-apq8016-modem = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-apq8016-wifi = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-apq8096-audio = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-apq8096-adreno = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-apq8096-modem = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-eliza-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-eliza-adreno = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-eliza-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-eliza-compute = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-eliza-qupv3fw = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-eliza-qupv3fw = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-glymur-adreno = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-glymur-asus-zenbook-a14-audio-tplg = "LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-glymur-asus-zenbook-a16-audio-tplg = "LicenseRef-Firmware-linaro"
@@ -2499,58 +2540,61 @@ LICENSE:${PN}-qcom-glymur-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Fir
 LICENSE:${PN}-qcom-glymur-compute = "LicenseRef-Firmware-qcom-2"
 LICENSE:${PN}-qcom-glymur-lenovo-t14s-g7-audio-tplg = "LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-glymur-soccp = "LicenseRef-Firmware-qcom-2"
+LICENSE:${PN}-qcom-glymur-usb4 = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-hawi-adreno = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-hawi-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-hawi-compute = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-kaanapali-adreno = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-kaanapali-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Firmware-linaro"
-LICENSE:${PN}-qcom-kaanapali-compute = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-kaanapali-soccp = "LicenseRef-Firmware-qcom-2"
+LICENSE:${PN}-qcom-kaanapali-adreno = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-kaanapali-audio = "LicenseRef-Firmware-qcom-3 AND LicenseRef-Firmware-linaro"
+LICENSE:${PN}-qcom-kaanapali-compute = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-kaanapali-soccp = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-maili-adreno = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-maili-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Firmware-linaro"
-LICENSE:${PN}-qcom-nord-adreno = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-nord-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Firmware-linaro"
-LICENSE:${PN}-qcom-nord-compute = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-nord-qupv3fw = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-nord-soccp = "LicenseRef-Firmware-qcom-2"
+LICENSE:${PN}-qcom-maili-audio = "LicenseRef-Firmware-qcom-3 AND LicenseRef-Firmware-linaro"
+LICENSE:${PN}-qcom-molokai-audio-tplg = "LicenseRef-Firmware-linaro"
+LICENSE:${PN}-qcom-nord-adreno = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-nord-audio = "LicenseRef-Firmware-qcom-3 AND LicenseRef-Firmware-linaro"
+LICENSE:${PN}-qcom-nord-compute = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-nord-qupv3fw = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-nord-soccp = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-qcm2290-adreno = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qcm2290-audio = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qcm2290-modem = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qcm2290-wifi = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qcm6490-adreno = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-qcm6490-audio = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-linaro"
-LICENSE:${PN}-qcom-qcm6490-compute  = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-qcm6490-audio = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-linaro AND LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-qcm6490-compute  = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-qcm6490-ipa  = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qcm6490-wifi  = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-qcm6490-qupv3fw = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-qcs615-adreno = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-qcs615-audio = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-linaro"
-LICENSE:${PN}-qcom-qcs615-compute = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-qcs615-qupv3fw = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-qcm6490-qupv3fw = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-qcs615-adreno = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-qcs615-audio = "LicenseRef-Firmware-qcom-3 AND LicenseRef-Firmware-linaro"
+LICENSE:${PN}-qcom-qcs615-compute = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-qcs615-qupv3fw = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-qcs6490-radxa-dragon-q6a-audio = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-qcs6490-radxa-dragon-q6a-compute = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qcs6490-thundercomm-rubikpi3-audio = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-linaro"
-LICENSE:${PN}-qcom-qcs8300-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-qcs8300-adreno = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-qcs8300-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-qcs8300-compute = "LicenseRef-Firmware-qcom-2"
 LICENSE:${PN}-qcom-qcs8300-generalpurpose = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-qcs8300-qupv3fw = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-qcs8300-qupv3fw = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-qrb4210-adreno = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qrb4210-audio = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qrb4210-compute  = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qrb4210-modem = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-qrb4210-wifi = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-sa8775p-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-sa8775p-adreno = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-sa8775p-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-sa8775p-compute = "LicenseRef-Firmware-qcom-2"
 LICENSE:${PN}-qcom-sa8775p-generalpurpose = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-sa8775p-qupv3fw = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-sa8775p-qupv3fw = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-sc7280-wifi = "LicenseRef-Firmware-qualcommAthos-ath10k"
 LICENSE:${PN}-qcom-sc8280xp-lenovo-x13s-audio = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-sc8280xp-lenovo-x13s-adreno = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sc8280xp-lenovo-x13s-compute = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sc8280xp-lenovo-x13s-sensors = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sc8280xp-lenovo-x13s-vpu = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-sc8280xp-microsoft-blackrock-audio-tplg = "LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-sc8280xp-radxa-dragon-q8b-audio = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-sdm845-audio = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sdm845-adreno = "LicenseRef-Firmware-qcom"
@@ -2562,28 +2606,28 @@ LICENSE:${PN}-qcom-sdm845-shift6mq-wifi = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sdm845-thundercomm-db845c-sensors = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sdx35-foxconn-firehose = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sdx61-foxconn-firehose = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-shikra-adreno = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-shikra-compute = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-shikra-audio = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-shikra-modem = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-shikra-qupv3fw = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-shikra-adreno = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-shikra-compute = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-shikra-audio = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-shikra-modem = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-shikra-qupv3fw = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-shikra-wifi = "LicenseRef-Firmware-qualcommAthos-ath10k"
-LICENSE:${PN}-qcom-sm8150-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-sm8150-adreno = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-sm8250-adreno = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sm8250-audio = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sm8250-compute = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sm8250-thundercomm-rb5-sensors = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sm8350-adreno = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-sm8450-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-sm8450-adreno = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-sm8450-audio-tplg = "LicenseRef-Firmware-linaro"
-LICENSE:${PN}-qcom-sm8550-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-sm8550-adreno = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-sm8550-audio-tplg = "LicenseRef-Firmware-linaro"
-LICENSE:${PN}-qcom-sm8650-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-sm8650-adreno = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-sm8650-audio-tplg = "LicenseRef-Firmware-linaro"
-LICENSE:${PN}-qcom-sm8750-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-sm8750-adreno = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-sm8750-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-sm8750-compute = "LicenseRef-Firmware-qcom-2"
-LICENSE:${PN}-qcom-x1e80100-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-x1e80100-adreno = "LicenseRef-Firmware-qcom-3"
 LICENSE:${PN}-qcom-x1e80100-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-x1e80100-compute = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-x1e80100-asus-vivobook-16-audio-tplg = "LicenseRef-Firmware-linaro"
@@ -2604,11 +2648,16 @@ LICENSE:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-adreno = "LicenseRef-Firmware-qco
 LICENSE:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-audio = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-compute = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-vpu = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-x1e80100-qupv3fw = "LicenseRef-Firmware-qcom"
-LICENSE:${PN}-qcom-x1p42100-adreno = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-x1e80100-thundercomm-devkit-adreno = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-x1e80100-thundercomm-devkit-audio = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-x1e80100-thundercomm-devkit-compute = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-x1e80100-qupv3fw = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-x1e80100-usb4 = "LicenseRef-Firmware-qcom-3"
+LICENSE:${PN}-qcom-x1p42100-adreno = "LicenseRef-Firmware-qcom-3"
 
 FILES:${PN}-qcom-license   = "${firmwaredir}/LICENSE.qcom ${firmwaredir}/qcom/NOTICE.txt"
 FILES:${PN}-qcom-2-license   = "${firmwaredir}/LICENSE.qcom-2"
+FILES:${PN}-qcom-3-license   = "${firmwaredir}/LICENSE.qcom-3"
 FILES:${PN}-qcom-yamato-license = "${firmwaredir}/LICENSE.qcom_yamato"
 
 FILES:${PN}-qcom-aic100 = "${firmwaredir}/qcom/aic100/*"
@@ -2689,6 +2738,7 @@ FILES:${PN}-qcom-glymur-lenovo-t14s-g7-audio-tplg = " \
     ${firmwaredir}/qcom/glymur/LENOVO/22A8/Lenovo-ThinkPad-T14s-Gen-7-tplg.bin* \
 "
 FILES:${PN}-qcom-glymur-soccp = "${firmwaredir}/qcom/glymur/soccp*.*"
+FILES:${PN}-qcom-glymur-usb4 = "${firmwaredir}/qcom/glymur/usb4.bin* ${firmwaredir}/qcom/glymur/usb4_v2.bin*"
 FILES:${PN}-qcom-hawi-adreno = "${firmwaredir}/qcom/hawi/gen81100_zap.mbn*"
 FILES:${PN}-qcom-hawi-audio = " \
     ${firmwaredir}/qcom/hawi/adsp*.* \
@@ -2707,6 +2757,7 @@ FILES:${PN}-qcom-maili-audio = " \
     ${firmwaredir}/qcom/maili/adsp*.* \
     ${firmwaredir}/qcom/maili/MAILI-MTP-tplg.bin* \
 "
+FILES:${PN}-qcom-molokai-audio-tplg = "${firmwaredir}/qcom/molokai/Motorola-Vantage-tplg.bin*"
 FILES:${PN}-qcom-nord-adreno = "${firmwaredir}/qcom/nord/gen71300_zap.mbn* ${firmwaredir}/qcom/nord/gen71600_zap.mbn*"
 FILES:${PN}-qcom-nord-audio = " \
     ${firmwaredir}/qcom/nord/adsp*.* \
@@ -2766,6 +2817,7 @@ FILES:${PN}-qcom-qrb4210-wifi = "${firmwaredir}/qcom/qrb4210/wlanmdsp.mbn* ${fir
 FILES:${PN}-qcom-sa8775p-adreno = "${firmwaredir}/qcom/sa8775p/a663_zap.mbn*"
 FILES:${PN}-qcom-sa8775p-audio = "\
     ${firmwaredir}/qcom/sa8775p/adsp*.* \
+    ${firmwaredir}/qcom/sa8775p/LEMANS-AXON-PRO-tplg.bin* \
     ${firmwaredir}/qcom/sa8775p/LEMANS-EVK-tplg.bin* \
     ${firmwaredir}/qcom/qcs9100/LEMANS-EVK-tplg.bin* \
 "
@@ -2774,11 +2826,20 @@ FILES:${PN}-qcom-sa8775p-generalpurpose = "${firmwaredir}/qcom/sa8775p/gpdsp*.*"
 FILES:${PN}-qcom-sa8775p-qupv3fw = "${firmwaredir}/qcom/sa8775p/qupv3fw.elf*"
 FILES:${PN}-qcom-sc7280-wifi = "${firmwaredir}/ath11k/WCN6750/hw1.0/sc7280/* ${firmwaredir}/ath11k/WCN6750/hw1.0/wpss.mdt*"
 FILES:${PN}-qcom-sc8280xp-lenovo-x13s-compat = "${firmwaredir}/qcom/LENOVO/21BX"
-FILES:${PN}-qcom-sc8280xp-lenovo-x13s-audio = "${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/*adsp*.* ${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/battmgr.jsn* ${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/audioreach-tplg.bin* ${firmwaredir}/qcom/sc8280xp/SC8280XP-LENOVO-X13S-tplg.bin*"
+FILES:${PN}-qcom-sc8280xp-lenovo-x13s-audio = "\
+    ${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/*adsp*.* \
+    ${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/battmgr.jsn* \
+    ${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/audioreach-tplg.bin* \
+    ${firmwaredir}/qcom/sc8280xp/SC8280XP-LENOVO-X13S-tplg.bin* \
+"
 FILES:${PN}-qcom-sc8280xp-lenovo-x13s-adreno = "${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/qcdxkmsuc8280.mbn*"
 FILES:${PN}-qcom-sc8280xp-lenovo-x13s-compute = "${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/*cdsp*.*"
 FILES:${PN}-qcom-sc8280xp-lenovo-x13s-sensors = "${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/*slpi*.*"
 FILES:${PN}-qcom-sc8280xp-lenovo-x13s-vpu = "${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/qcvss8280.mbn*"
+FILES:${PN}-qcom-sc8280xp-microsoft-blackrock-audio-tplg = "\
+    ${firmwaredir}/qcom/sc8280xp/SC8280XP-MICROSOFT-BLACKROCK-tplg.bin* \
+    ${firmwaredir}/qcom/sc8280xp/microsoft/blackrock/SC8280XP-MICROSOFT-BLACKROCK-tplg.bin* \
+"
 FILES:${PN}-qcom-sc8280xp-radxa-dragon-q8b-audio = " \
     ${firmwaredir}/qcom/sc8280xp/radxa/dragon-q8b/qcadsp8280.mbn* \
     ${firmwaredir}/qcom/sc8280xp/radxa/dragon-q8b/SC8280XP-Radxa-Dragon-Q8B-tplg.bin* \
@@ -2786,8 +2847,14 @@ FILES:${PN}-qcom-sc8280xp-radxa-dragon-q8b-audio = " \
 FILES:${PN}-qcom-sdm845-adreno = "${firmwaredir}/qcom/sdm845/a630*.*"
 FILES:${PN}-qcom-sdm845-audio = "${firmwaredir}/qcom/sdm845/adsp*.*"
 FILES:${PN}-qcom-sdm845-compute = "${firmwaredir}/qcom/sdm845/cdsp*.*"
-FILES:${PN}-qcom-sdm845-modem = "${firmwaredir}/qcom/sdm845/mba.mbn* ${firmwaredir}/qcom/sdm845/modem*.* ${firmwaredir}/qcom/sdm845/wlanmdsp.mbn* ${firmwaredir}/qcom/sdm845/notice.txt_wlanmdsp* \
-                                 ${firmwaredir}/ath10k/WCN3990/hw1.0/wlanmdsp.mbn* ${firmwaredir}/ath10k/WCN3990/hw1.0/notice.txt_wlanmdsp"
+FILES:${PN}-qcom-sdm845-modem = " \
+    ${firmwaredir}/qcom/sdm845/mba.mbn* \
+    ${firmwaredir}/qcom/sdm845/modem*.* \
+    ${firmwaredir}/qcom/sdm845/wlanmdsp.mbn* \
+    ${firmwaredir}/qcom/sdm845/notice.txt_wlanmdsp* \
+    ${firmwaredir}/ath10k/WCN3990/hw1.0/wlanmdsp.mbn* \
+    ${firmwaredir}/ath10k/WCN3990/hw1.0/notice.txt_wlanmdsp \
+"
 FILES:${PN}-qcom-sdm845-shift6mq-adreno = "${firmwaredir}/qcom/sdm845/SHIFT/axolotl/a630_zap.mbn*"
 FILES:${PN}-qcom-sdm845-shift6mq-modem = "${firmwaredir}/qcom/sdm845/SHIFT/axolotl/mba.mbn*"
 FILES:${PN}-qcom-sdm845-shift6mq-wifi = "${firmwaredir}/qcom/sdm845/SHIFT/axolotl/wlanmdsp.mbn*"
@@ -2886,7 +2953,11 @@ FILES:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-adreno = "${firmwaredir}/qcom/x1e80
 FILES:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-audio = "${firmwaredir}/qcom/x1e80100/LENOVO/83ED/*adsp*.* ${firmwaredir}/qcom/x1e80100/LENOVO/83ED/battmgr.jsn* ${firmwaredir}/qcom/x1e80100/LENOVO/83ED/X1E80100-LENOVO-Yoga-Slim7x-tplg.bin* ${firmwaredir}/qcom/x1e80100/X1E80100-LENOVO-Yoga-Slim7x-tplg.bin*"
 FILES:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-compute = "${firmwaredir}/qcom/x1e80100/LENOVO/83ED/*cdsp*.*"
 FILES:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-vpu = "${firmwaredir}/qcom/x1e80100/LENOVO/83ED/qcvss8380.mbn* ${firmwaredir}/qcom/x1e80100/LENOVO/83ED/qcav1e8380.mbn*"
+FILES:${PN}-qcom-x1e80100-thundercomm-devkit-adreno = "${firmwaredir}/qcom/x1e80100/Thundercomm/DEVKIT/qcdxkmsuc8380.mbn*"
+FILES:${PN}-qcom-x1e80100-thundercomm-devkit-audio = "${firmwaredir}/qcom/x1e80100/Thundercomm/DEVKIT/adsp_dtbs.el* ${firmwaredir}/qcom/x1e80100/Thundercomm/DEVKIT/qcadsp8380.mbn*"
+FILES:${PN}-qcom-x1e80100-thundercomm-devkit-compute = "${firmwaredir}/qcom/x1e80100/Thundercomm/DEVKIT/cdsp_dtbs.elf* ${firmwaredir}/qcom/x1e80100/Thundercomm/DEVKIT/qccdsp8380.mbn*"
 FILES:${PN}-qcom-x1e80100-qupv3fw = "${firmwaredir}/qcom/x1e80100/qupv3fw.elf*"
+FILES:${PN}-qcom-x1e80100-usb4 = "${firmwaredir}/qcom/x1e80100/usb4.bin*"
 FILES:${PN}-qcom-x1p42100-adreno = "${firmwaredir}/qcom/x1p42100/gen71500_zap.mbn*"
 
 RDEPENDS:${PN}-qcom-aic100 = "${PN}-qcom-license"
@@ -2895,55 +2966,55 @@ RDEPENDS:${PN}-qcom-qdu100 = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-venus-1.8 = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-venus-4.2 = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-venus-5.2 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-venus-5.4 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-venus-6.0 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-venus-5.4 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-venus-6.0 = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-vpu = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-vpu-ar50lt-p1 = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-vpu-20-p1 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-20-p4 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-30-p1 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-30-p4 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-33-p2 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-33-p4 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-35-p4 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-36-p4 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-40-p1 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-40-p2 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-vpu-50-p2 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-20-p4 = "${PN}-qcom-license ${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-vpu-30-p1 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-vpu-30-p4 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-vpu-33-p2 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-vpu-33-p4 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-vpu-35-p4 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-vpu-36-p4 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-vpu-40-p1 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-vpu-40-p2 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-vpu-50-p2 = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-adreno-a2xx = "${PN}-qcom-license ${PN}-qcom-yamato-license"
 RDEPENDS:${PN}-qcom-adreno-a3xx = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-adreno-a4xx = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-adreno-a530 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-a612 = "${PN}-qcom-license ${PN}-qcom-adreno-a630"
-RDEPENDS:${PN}-qcom-adreno-a623 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-adreno-a612 = "${PN}-qcom-3-license ${PN}-qcom-adreno-a630"
+RDEPENDS:${PN}-qcom-adreno-a623 = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-adreno-a630 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-a640 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-a650 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-adreno-a640 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-a650 = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-adreno-a660 = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-adreno-a663 = "${PN}-qcom-license ${PN}-qcom-adreno-a660"
-RDEPENDS:${PN}-qcom-adreno-a702 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-a730 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-a740 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-adreno-a702 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-a730 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-a740 = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-adreno-g705 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g709 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g713 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g715 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g716 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g717 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g800 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g801 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g802 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g811 = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-adreno-g814 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-adreno-g709 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-g713 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-g715 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-g716 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-g717 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-g800 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-g801 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-g802 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-g811 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-adreno-g814 = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-apq8016-modem = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-apq8016-wifi = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-apq8096-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-apq8096-audio = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-apq8096-modem = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-eliza-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-eliza-adreno = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-eliza-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-eliza-compute = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-eliza-qupv3fw = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-eliza-qupv3fw = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-glymur-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-glymur-asus-zenbook-a14-audio-tplg = "${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-glymur-asus-zenbook-a16-audio-tplg = "${PN}-linaro-license"
@@ -2951,46 +3022,48 @@ RDEPENDS:${PN}-qcom-glymur-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-glymur-compute = "${PN}-qcom-2-license"
 RDEPENDS:${PN}-qcom-glymur-lenovo-t14s-g7-audio-tplg = "${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-glymur-soccp = "${PN}-qcom-2-license"
+RDEPENDS:${PN}-qcom-glymur-usb4 = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-hawi-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-hawi-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-hawi-compute = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-kaanapali-adreno = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-kaanapali-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
-RDEPENDS:${PN}-qcom-kaanapali-compute = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-kaanapali-soccp = "${PN}-qcom-2-license"
+RDEPENDS:${PN}-qcom-kaanapali-adreno = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-kaanapali-audio = "${PN}-qcom-3-license ${PN}-linaro-license"
+RDEPENDS:${PN}-qcom-kaanapali-compute = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-kaanapali-soccp = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-maili-adreno = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-maili-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
-RDEPENDS:${PN}-qcom-nord-adreno = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-nord-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
-RDEPENDS:${PN}-qcom-nord-compute = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-nord-qupv3fw = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-nord-soccp = "${PN}-qcom-2-license"
+RDEPENDS:${PN}-qcom-maili-audio = "${PN}-qcom-3-license ${PN}-linaro-license"
+RDEPENDS:${PN}-qcom-molokai-audio-tplg = "${PN}-linaro-license"
+RDEPENDS:${PN}-qcom-nord-adreno = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-nord-audio = "${PN}-qcom-3-license ${PN}-linaro-license"
+RDEPENDS:${PN}-qcom-nord-compute = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-nord-qupv3fw = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-nord-soccp = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-qcm2290-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-qcm2290-audio = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-qcm2290-modem = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-qcm2290-wifi = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-qcm6490-adreno = "${PN}-qcom-license"
 RPROVIDES:${PN}-qcom-qcm6490-adreno = "${PN}-qcom-qcs6490-adreno"
-RDEPENDS:${PN}-qcom-qcm6490-audio = "${PN}-qcom-license ${PN}-linaro-license"
+RDEPENDS:${PN}-qcom-qcm6490-audio = "${PN}-qcom-license ${PN}-linaro-license ${PN}-qcom-3-license"
 RPROVIDES:${PN}-qcom-qcm6490-audio = "${PN}-qcom-qcs6490-audio"
-RDEPENDS:${PN}-qcom-qcm6490-compute = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-qcm6490-compute = "${PN}-qcom-license ${PN}-qcom-3-license"
 RPROVIDES:${PN}-qcom-qcm6490-compute = "${PN}-qcom-qcs6490-compute"
 RDEPENDS:${PN}-qcom-qcm6490-ipa = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-qcm6490-wifi = "${PN}-qcom-license ${PN}-ath11k-wcn6750"
 RPROVIDES:${PN}-qcom-qcm6490-wifi = "${PN}-qcom-qcs6490-wifi"
-RDEPENDS:${PN}-qcom-qcm6490-qupv3fw = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-qcs615-adreno = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-qcs615-audio = "${PN}-qcom-license ${PN}-linaro-license"
-RDEPENDS:${PN}-qcom-qcs615-compute = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-qcs615-qupv3fw = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-qcm6490-qupv3fw = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-qcs615-adreno = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-qcs615-audio = "${PN}-qcom-3-license ${PN}-linaro-license"
+RDEPENDS:${PN}-qcom-qcs615-compute = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-qcs615-qupv3fw = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-qcs6490-radxa-dragon-q6a-audio = "${PN}-qcom-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-qcs6490-radxa-dragon-q6a-compute = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-qcs6490-thundercomm-rubikpi3-audio = "${PN}-qcom-license ${PN}-linaro-license"
-RDEPENDS:${PN}-qcom-qcs8300-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-qcs8300-adreno = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-qcs8300-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-qcs8300-compute = "${PN}-qcom-2-license"
 RDEPENDS:${PN}-qcom-qcs8300-generalpurpose = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-qcs8300-qupv3fw = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-qcs8300-qupv3fw = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-qrb4210-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-qrb4210-audio = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-qrb4210-compute = "${PN}-qcom-license"
@@ -2998,17 +3071,18 @@ RDEPENDS:${PN}-qcom-qrb4210-modem = "${PN}-qcom-license"
 # Only symlinks in qcom-qrb4210-wifi, firmware is in qcom-qcm2290-wifi
 # c.f. https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=650e88378e76d5fad3997a5398f1ade47a74d924
 RDEPENDS:${PN}-qcom-qrb4210-wifi = "${PN}-qcom-license ${PN}-qcom-qcm2290-wifi"
-RDEPENDS:${PN}-qcom-sa8775p-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-sa8775p-adreno = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-sa8775p-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-sa8775p-compute = "${PN}-qcom-2-license"
 RDEPENDS:${PN}-qcom-sa8775p-generalpurpose = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-sa8775p-qupv3fw = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-sa8775p-qupv3fw = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-sc7280-wifi = "${PN}-ath10k-license ${PN}-ath11k-wcn6750"
 RDEPENDS:${PN}-qcom-sc8280xp-lenovo-x13s-audio = "${PN}-qcom-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-sc8280xp-lenovo-x13s-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sc8280xp-lenovo-x13s-compute = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sc8280xp-lenovo-x13s-sensors = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sc8280xp-lenovo-x13s-vpu = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-sc8280xp-microsoft-blackrock-audio-tplg = "${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-sc8280xp-radxa-dragon-q8b-audio = "${PN}-qcom-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-sdm845-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sdm845-audio = "${PN}-qcom-license"
@@ -3020,28 +3094,28 @@ RDEPENDS:${PN}-qcom-sdm845-shift6mq-wifi = "${PN}-qcom-license ${PN}-qcom-sdm845
 RDEPENDS:${PN}-qcom-sdm845-thundercomm-db845c-sensors = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sdx35-foxconn-firehose = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sdx61-foxconn-firehose = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-shikra-adreno = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-shikra-compute = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-shikra-audio = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-shikra-modem = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-shikra-qupv3fw = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-shikra-adreno = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-shikra-compute = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-shikra-audio = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-shikra-modem = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-shikra-qupv3fw = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-shikra-wifi = "${PN}-ath10k-license"
-RDEPENDS:${PN}-qcom-sm8150-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-sm8150-adreno = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-sm8250-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sm8250-audio = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sm8250-compute = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sm8250-thundercomm-rb5-sensors = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sm8350-adreno = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-sm8450-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-sm8450-adreno = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-sm8450-audio-tplg = "${PN}-linaro-license"
-RDEPENDS:${PN}-qcom-sm8550-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-sm8550-adreno = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-sm8550-audio-tplg = "${PN}-linaro-license"
-RDEPENDS:${PN}-qcom-sm8650-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-sm8650-adreno = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-sm8650-audio-tplg = "${PN}-linaro-license"
-RDEPENDS:${PN}-qcom-sm8750-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-sm8750-adreno = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-sm8750-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-sm8750-compute = "${PN}-qcom-2-license"
-RDEPENDS:${PN}-qcom-x1e80100-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-x1e80100-adreno = "${PN}-qcom-3-license"
 RDEPENDS:${PN}-qcom-x1e80100-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-x1e80100-compute = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-x1e80100-asus-vivobook-16-audio-tplg = "${PN}-linaro-license"
@@ -3061,8 +3135,12 @@ RDEPENDS:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-audio = "${PN}-qcom-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-compute = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-x1e80100-lenovo-yoga-slim7x-vpu = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-x1e80100-qupv3fw = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-x1p42100-adreno = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-x1e80100-thundercomm-devkit-adreno = "${PN}-qcom-3-license ${PN}-qcom-x1e80100-adreno"
+RDEPENDS:${PN}-qcom-x1e80100-thundercomm-devkit-audio = "${PN}-qcom-2-license ${PN}-qcom-x1e80100-audio"
+RDEPENDS:${PN}-qcom-x1e80100-thundercomm-devkit-compute = "${PN}-qcom-license ${PN}-qcom-x1e80100-compute"
+RDEPENDS:${PN}-qcom-x1e80100-qupv3fw = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-x1e80100-usb4 = "${PN}-qcom-3-license"
+RDEPENDS:${PN}-qcom-x1p42100-adreno = "${PN}-qcom-3-license"
 
 RRECOMMENDS:${PN}-qcom-sc8280xp-lenovo-x13s-audio = "${PN}-qcom-sc8280xp-lenovo-x13s-compat"
 RRECOMMENDS:${PN}-qcom-sc8280xp-lenovo-x13s-adreno = "${PN}-qcom-sc8280xp-lenovo-x13s-compat"
@@ -3098,10 +3176,15 @@ RDEPENDS:${PN}-rockchip-pcie = "${PN}-rockchip-license"
 
 # For Amlogic VDEC
 LICENSE:${PN}-amlogic-vdec = "LicenseRef-Firmware-amlogic-vdec"
-FILES:${PN}-amlogic-vdec-license = "${firmwaredir}/LICENSE.amlogic_vdec"
+FILES:${PN}-amlogic-vdec-license = "${firmwaredir}/LICENSE.amlogic-vdec"
 FILES:${PN}-amlogic-vdec = "${firmwaredir}/meson/vdec/*"
 RDEPENDS:${PN}-amlogic-vdec = "${PN}-amlogic-vdec-license"
 
+# For Amlogic S4
+LICENSE:${PN}-amlogic-s4 = "LicenseRef-Firmware-amlogic-vdec"
+FILES:${PN}-amlogic-s4 = "${firmwaredir}/amlogic/s4/video_ucode.bin*"
+RDEPENDS:${PN}-amlogic-s4 = "${PN}-amlogic-vdec-license"
+
 # For 3com typhoon
 LICENSE:${PN}-typhoon-license = "LicenseRef-Firmware-typhoon"
 LICENSE:${PN}-typhoon = "LicenseRef-Firmware-typhoon"
@@ -3163,8 +3246,8 @@ RDEPENDS:${PN}-ish-lnlm-12128606 = "${PN}-hp-license"
 
 LICENSE:${PN}-ish-ptl-12128606 = "LicenseRef-Firmware-HP"
 FILES:${PN}-ish-ptl-12128606 = " \
-    ${firmwaredir}/intel/ish/ish_ptl_12128606_*.bin* \
-    ${firmwaredir}/HP/ish/ish_ptl_12128606_*.bin* \
+    ${firmwaredir}/intel/ish/ish_ptl_12128606.bin* \
+    ${firmwaredir}/HP/ish/ish_ptl_12128606.bin* \
 "
 RDEPENDS:${PN}-ish-ptl-12128606 = "${PN}-hp-license"
 
@@ -3189,6 +3272,7 @@ LICENSE:${PN}-ish-ptl-53c4ffad = "LicenseRef-Firmware-lenovo"
 FILES:${PN}-ish-ptl-53c4ffad = "\
     ${firmwaredir}/intel/ish/ish_ptl_53c4ffad_*.bin* \
     ${firmwaredir}/LENOVO/ish/ish_ptl_lenovo_X1_2026_5.8.1.7782.bin* \
+    ${firmwaredir}/LENOVO/ish/ish_ptl_t14s-2-in-1_gen2_5.8.1.7782.bin* \
 "
 RDEPENDS:${PN}-ish-ptl-53c4ffad = "${PN}-lenovo-license"
 
@@ -3247,6 +3331,7 @@ FILES:${PN}-amd-sev-license = "${firmwaredir}/LICENSE.amd-sev"
 
 LICENSE:${PN}-ccp = "LicenseRef-Firmware-amd-sev"
 FILES:${PN}-ccp = " \
+    ${firmwaredir}/amd_sev* \
     ${firmwaredir}/amd/amd_sev* \
     ${firmwaredir}/amd/README* \
 "
@@ -3280,7 +3365,7 @@ RDEPENDS:${PN}-amdxdna = "${PN}-amdnpu-license"
 
 # For amd_pmf - AMD Platform Management Framework TA
 LICENSE:${PN}-amd-pmf-license = "LicenseRef-Firmware-amd-pmf"
-FILES:${PN}-amd-pmf-license = "${firmwaredir}/LICENSE.amd_pmf"
+FILES:${PN}-amd-pmf-license = "${firmwaredir}/LICENSE.amd-pmf"
 
 LICENSE:${PN}-amd-pmf = "LicenseRef-Firmware-amd-pmf"
 FILES:${PN}-amd-pmf = "${firmwaredir}/amdtee/*"
@@ -3316,7 +3401,7 @@ RDEPENDS:${PN}-as102 = "${PN}-abilis-license"
 
 # For awinic - awinic SmartK AMP driver
 LICENSE:${PN}-awinic = "LicenseRef-Firmware-awinic"
-FILES:${PN}-awinic = "${firmwaredir}/LICENCE.awinic"
+FILES:${PN}-awinic = "${firmwaredir}/LICENSE.awinic"
 
 ${PN}-awinic-aw88399 = "LicenseRef-Firmware-awinic"
 FILES:${PN}-awinic-aw88399 = "${firmwaredir}/awinic/aw88399_acf_*bin*"
@@ -3466,7 +3551,7 @@ RDEPENDS:${PN}-cxgb3 = "${PN}-cxgb3-license"
 
 # For cxgb4 - Chelsio Terminator 4/5/6 1/10/25/40/100G Ethernet adapter
 LICENSE:${PN}-chelsio-firmware-license = "LicenseRef-Firmware-chelsio-firmware"
-FILES:${PN}-chelsio-firmware-license = "${firmwaredir}/LICENCE.chelsio_firmware"
+FILES:${PN}-chelsio-firmware-license = "${firmwaredir}/LICENCE.chelsio-firmware"
 
 LICENSE:${PN}-cxgb4 = "LicenseRef-Firmware-chelsio-firmware"
 FILES:${PN}-cxgb4 = "${firmwaredir}/cxgb4/*"
@@ -3561,7 +3646,7 @@ RDEPENDS:${PN}-go7007 = "${PN}-go7007-license"
 
 # For hfi1 - Intel OPA Gen 1 adapter
 LICENSE:${PN}-hfi1-license = "LicenseRef-Firmware-hfi1-firmware"
-FILES:${PN}-hfi1-license = "${firmwaredir}/LICENSE.hfi1_firmware"
+FILES:${PN}-hfi1-license = "${firmwaredir}/LICENSE.hfi1-firmware"
 
 LICENSE:${PN}-hfi1 = "LicenseRef-Firmware-hfi1-firmware"
 FILES:${PN}-hfi1 = "${firmwaredir}/hfi1_*"
@@ -3588,7 +3673,7 @@ RDEPENDS:${PN}-snd-soc-catpt = "${PN}-intcsst2-license"
 
 # For snd_intel_sst_core
 LICENSE:${PN}-fw-sst-0f28-license = "LicenseRef-Firmware-fw-sst-0f28"
-FILES:${PN}-fw-sst-0f28-license = "${firmwaredir}/LICENCE.fw_sst_0f28"
+FILES:${PN}-fw-sst-0f28-license = "${firmwaredir}/LICENCE.fw-sst-0f28"
 
 LICENSE:${PN}-snd-intel-sst-core = "LicenseRef-Firmware-fw-sst-0f28"
 FILES:${PN}-snd-intel-sst-core = "${firmwaredir}/intel/fw_sst_*"
@@ -3609,7 +3694,7 @@ RDEPENDS:${PN}-mei-vsc-hw = "${PN}-ivsc-license"
 
 # For ipu3-imgu - Intel IPU3 (3rd Gen Image Processing Unit) driver
 LICENSE:${PN}-ipu3-firmware-license = "LicenseRef-Firmware-ipu3-firmware"
-FILES:${PN}-ipu3-firmware-license = "${firmwaredir}/LICENSE.ipu3_firmware"
+FILES:${PN}-ipu3-firmware-license = "${firmwaredir}/LICENSE.ipu3-firmware"
 
 LICENSE:${PN}-ipu3-imgu = "LicenseRef-Firmware-ipu3-firmware"
 FILES:${PN}-ipu3-imgu = " \
@@ -3636,7 +3721,7 @@ RDEPENDS:${PN}-intel-ipu8-isys = "${PN}-intel-license"
 
 # For intel_vpu - Intel NPU driver
 LICENSE:${PN}-intel-vpu-license = "LicenseRef-Firmware-intel-vpu"
-FILES:${PN}-intel-vpu-license = "${firmwaredir}/LICENSE.intel_vpu"
+FILES:${PN}-intel-vpu-license = "${firmwaredir}/LICENSE.intel-vpu"
 
 LICENSE:${PN}-intel-vpu = "LicenseRef-Firmware-intel-vpu"
 FILES:${PN}-intel-vpu = "${firmwaredir}/intel/vpu/*"
@@ -3708,7 +3793,7 @@ RDEPENDS:${PN}-qla1280 = "${PN}-qla1280-license"
 
 # For ib_qib - QLogic Infiniband
 LICENSE:${PN}-ib-qib-license = "LicenseRef-Firmware-ib-qib"
-FILES:${PN}-ib-qib-license = "${firmwaredir}/LICENSE.ib_qib"
+FILES:${PN}-ib-qib-license = "${firmwaredir}/LICENSE.ib-qib"
 
 LICENSE:${PN}-ib-qib = "LicenseRef-Firmware-ib-qib"
 FILES:${PN}-ib-qib = "${firmwaredir}/qlogic/sd7220.fw*"
@@ -3716,7 +3801,7 @@ RDEPENDS:${PN}-ib-qib = "${PN}-ib-qib-license"
 
 # For xhci-rcar - Renesas R-Car Gen2/3 USB 3.0 host controller driver
 LICENSE:${PN}-r8a779x-usb3-license = "LicenseRef-Firmware-r8a779x-usb3"
-FILES:${PN}-r8a779x-usb3-license = "${firmwaredir}/LICENCE.r8a779x_usb3"
+FILES:${PN}-r8a779x-usb3-license = "${firmwaredir}/LICENCE.r8a779x-usb3"
 
 LICENSE:${PN}-xhci-rcar = "LicenseRef-Firmware-r8a779x-usb3"
 FILES:${PN}-xhci-rcar = "${firmwaredir}/r8a779x_usb3_*"
@@ -3724,7 +3809,7 @@ RDEPENDS:${PN}-xhci-rcar = "${PN}-r8a779x-usb3-license"
 
 # For pcie-rcar-gen4 - Renesas R-Car Gen4 PCIe driver
 LICENSE:${PN}-r8a779g-pcie-phy-license = "LicenseRef-Firmware-r8a779g-pcie-phy"
-FILES:${PN}-r8a779g-pcie-phy-license = "${firmwaredir}/LICENCE.r8a779g_pcie_phy"
+FILES:${PN}-r8a779g-pcie-phy-license = "${firmwaredir}/LICENCE.r8a779g-pcie-phy"
 
 LICENSE:${PN}-pcie-rcar = "LicenseRef-Firmware-r8a779g-pcie-phy"
 FILES:${PN}-pcie-rcar = "${firmwaredir}/rcar_gen4_pcie.bin*"
-- 
2.34.1

