Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9195.1797423850319174406
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:24:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=HKIWwFo1;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=JDXsjOYj;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: dmitry.baryshkov@oss.qualcomm.com)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb75A2935566
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:24:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Ntd4865piSa
	U2HxDdIMjBi2UWarYraBWyTvP4OhUwyE=; b=HKIWwFo1TpIeBPE+hZEUct5a41i
	dJYXm7x1/yXwcHvfwGjirhB7EVgofgxzlgK5y9TmpyswlTlmufwQwZ0T/4wHndIr
	Df8nKrxnFT+nVNBzBtZ5A9g0o9AAykdVtVvA5/P4ewj4lmbv4YmqSn1OQ36nquVZ
	ugynXlnggZbMNBLBKkky2/A4jqLHgS/WPcuZj3SLbTf2CZHMY+2Ci3vkEQ9GMzHw
	n8YsF1U9UfyB4mhvKuzzkrBWq2oJCcC16/0V+HbzvgY1O1QbwYLWqhoLGvB/bREv
	KkoXvmXixvUGzn+QWr2BKT+2gaqfwWUVgMK/oF2iiIh0IRQhybl1k3/726Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gu4n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:24:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so36270441cf.0
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 04:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423849; x=1798028649; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ntd4865piSaU2HxDdIMjBi2UWarYraBWyTvP4OhUwyE=;
        b=JDXsjOYjakI2gchSYCurPjbkJi+Tlh+wGoyUdG9dJmc/4oepx3PQMTKwmNc3f2NZvt
         lgBWx6tPaoh1WExoVWJhi8/KRuAjeAlDUkp0LLVRne410lJJfUG3ZOXN9GyGHaJT/UC9
         43Otl9f/1FDSBKpPWd3SABDMS0O2QghIEM7M8WfutPK/n/tFOh2c9EKElRryQrJUdu7R
         ZiM149t4VRS3fuy0lc1QYfK2BxU0ZeiuMTbJJCCkrXMC+uM2rivQLall7afnRyhoBxu4
         ELSEcCVA4a5lXX3uk/DtE9DEfjuvuxzTROp+xYhMNH0Ijc4NDXy04jEfAGeF0CklnmUf
         2Nsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423849; x=1798028649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ntd4865piSaU2HxDdIMjBi2UWarYraBWyTvP4OhUwyE=;
        b=0fJ7lQ1dTaNEsUOz2eFtF/oshy12PDmhEdGYuDs5YebO9SLHrAqD7CXtRY6fE8vVLz
         Ophz/aRggPVw4fRzp/nuVlxM/6pCf9w+JXwx0cfiw2126OBEzNGJ6Sz8qDpx5MMnMTl9
         8LyKGWVSCyaqAj/xsi8mwflYH9uSAgEUyQ82qtr0kacRPza+1kEQfdZ/DQ+1MRezwUPE
         yAlfRZru8jqRAjA7Df2CwQyKOf46wcuks6QeyXw+bboT37OfSoa/5LFpytdEq9f1L4f7
         NerOZphNoWf+7zbD0Z3PzdgoztLGtKR0DJoBJ2l9YfyOQq+1SXXC/VmPXtKGscNdAzna
         9QjA==
X-Gm-Message-State: AB4q+uFAo0uM0U+bNe2oKUFI2kc13g7NgcNODpzBSJ2w8HHeh7hyNfT2
	P5JvWk99fae4D12TTNJUphjCzmztcGuABHg3SAdRjUZtXmlvdaqSZbNWlVV5x9romyXR0XXVAV3
	KMxW5s89SNfyaBF8bgwhkxBDFwdA8kXmEZbqxrFWn4E+CzzMU7K95YG4Ki6J6PBE3DLF+mnV/Pw
	aHSFnK9k3eiH4Zldk=
X-Gm-Gg: AZFdTZfvT0Pc9bL0GeorC4Ohx1aKDey4p4EJgHC55O5gCPmICn8nXcJYNLELEqfj7ZU
	hCw29obht+BfOJuXa3I8AuWj8VSo32zaYe8Zot1keY5FqEBt3DwWd6MwOSF0KelOxiLojwnahqE
	WCgAY6bqh8kUyjflb7POvsc4pplAJySzCcS05Du9JWf3jKKi4ZC3bc0sGk2QY2GLiyIuRNjhjA9
	E51HRMAwfNamxGmJ4n3uvxDPjn0O6wFuieE9vGJL7lz8cqym2ZSKPhI3a58pDD9HDa7IQHqGyBh
	rMJs/MKSO1AwW9dfmfrNKx6eCTqfq0NY8iFBjSbKYuaaspw31hFVtirRCUNC+RjFR+rMWK/76YC
	2yE7wD5LJm9UN7xA5pYWq6sWN7z/rzuhquRk9weITFxX8sZcxbvzHc+uGfTkpmQpRMyPfMmneZ0
	UNWRlK+8XgEWKo3TIDTkYIa4F1kjLi/fUuJ+Zkn5z5h3jSR5wUJlq7Gzjh7TLNiYaY27dNdFSw
X-Received: by 2002:a05:622a:30c:b0:560:1fe9:3fc5 with SMTP id d75a77b69052e-5603fdc6105mr27238061cf.11.1797423848287;
        Wed, 16 Dec 2026 04:24:08 -0800 (PST)
X-Received: by 2002:a05:622a:30c:b0:560:1fe9:3fc5 with SMTP id d75a77b69052e-5603fdc6105mr27237601cf.11.1797423847685;
        Wed, 16 Dec 2026 04:24:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bac45b13e1sm1141851fa.32.2026.12.16.04.24.06
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:24:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/3] linux-firmware: split SoC-specific WiFi firmware from ath11k-wcn6750
Date: Wed, 16 Dec 2026 14:24:03 +0200
Message-ID: <20261216122404.803839-2-dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216122404.803839-1-dmitry.baryshkov@oss.qualcomm.com>
References: <20261216122404.803839-1-dmitry.baryshkov@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2282e9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=g_DdZ4RwylrrkIlq3S8A:9
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: z_96rvlJTjD1AaYZPtS4ky_-9kEqOjDa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX2cMINDJDD1mU
 /S1lB+r9FfxDzSug/0Qp0vjfKaA/eqCuNswQc8EZfG97MTapMbNw0qzIly/tZ9l3A6Ic81xVM+q
 ojFLMvsvSG1gGHJ76Md5oKktCsD7/6Y=
X-Proofpoint-ORIG-GUID: z_96rvlJTjD1AaYZPtS4ky_-9kEqOjDa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX5t1wOdtjEBld
 SZjETuPTXg30BvsaeiVvte5RCgHu2bBAUGKB3OqH9hzq8OcMvGeWP6j1nzg0sFevMPlVOeuPjU6
 203T60x7cr01JdX6nQmUX7mgB7dOOT4yFOfzTPSQ6SdTCmeQdesASOEkJic9UKbIWcb39ZVHgY6
 P7xxYi+JWXbiKLlHkLlASXin+mtjneRwNDAdjsC7fzeOLtnerNNIa0d5d2WmQMYnjPiIHMHLpor
 JZsxnDgbJXZvIGeHkyWfSf/bs2BKhJigdDXxombY6MCLKl64s/F5/0EtB4JepsN15ZCB9TmBJla
 vw6xudty65bV6ci3LiRV8UFHYLz6ZagKMfk0r1dPZ/NPJkKNar5gYUJfaacOp38pyLKKhhIHK9A
 pW5FA+QYt/nnjfpZwzyc2jFPusvhTedl41J2yV8FlsUAFDwPluofG6LNRYej37NWOw9AtdgBF5x
 Kc99/ybGMGn5jObs9UQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160049
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:24:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253092
Content-Type: text/plain; charset="utf-8"

The ath11k-wcn6750 package contains the WPSS firmware for both SC7280
and QCM6490, 7 MiB each, while a device needs only one of them. The
QCM6490 firmware is also covered by LICENSE.qcom rather than by the
ath10k licence set for ath11k-wcn6750.

Move the QCM6490 firmware to qcom-qcm6490-wifi and the SC7280 one to the
new qcom-sc7280-wifi package, as it is done for the WCN3990 firmware.
The wpss.mdt compatibility symlink points to the SC7280 firmware, so it
goes to the latter package.

ath11k-wcn6750 now has only the board data, which is required by both
SoC packages. Images for SC7280 devices which install ath11k-wcn6750 or
the ath11k virtual package need to install qcom-sc7280-wifi too.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../linux-firmware/linux-firmware_20261124.bb             | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
index 76f708317cc6..2f47e0748c05 100644
--- a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
+++ b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
@@ -595,6 +595,7 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-carl9170 \
              ${PN}-qcom-qcm2290-wifi ${PN}-qcom-qrb4210-wifi ${PN}-qcom-sdm845-modem \
              ${PN}-qcom-shikra-wifi \
+             ${PN}-qcom-qcm6490-wifi ${PN}-qcom-sc7280-wifi \
              ${PN}-ar3k-license ${PN}-ar3k \
              ${PN}-ath10k-license ${PN}-ath10k \
              ${PN}-ath10k-qca4019 \
@@ -723,7 +724,7 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-qcom-nord-qupv3fw ${PN}-qcom-nord-soccp \
              ${PN}-qcom-qcm2290-adreno ${PN}-qcom-qcm2290-audio ${PN}-qcom-qcm2290-modem \
              ${PN}-qcom-qcm6490-adreno ${PN}-qcom-qcm6490-audio ${PN}-qcom-qcm6490-compute \
-             ${PN}-qcom-qcm6490-ipa ${PN}-qcom-qcm6490-wifi ${PN}-qcom-qcm6490-qupv3fw \
+             ${PN}-qcom-qcm6490-ipa ${PN}-qcom-qcm6490-qupv3fw \
              ${PN}-qcom-qcs615-adreno ${PN}-qcom-qcs615-audio \
              ${PN}-qcom-qcs615-compute ${PN}-qcom-qcs615-qupv3fw \
              ${PN}-qcom-qcs6490-radxa-dragon-q6a-audio ${PN}-qcom-qcs6490-radxa-dragon-q6a-compute \
@@ -2525,6 +2526,7 @@ LICENSE:${PN}-qcom-sa8775p-audio = "LicenseRef-Firmware-qcom-2 AND LicenseRef-Fi
 LICENSE:${PN}-qcom-sa8775p-compute = "LicenseRef-Firmware-qcom-2"
 LICENSE:${PN}-qcom-sa8775p-generalpurpose = "LicenseRef-Firmware-qcom-2"
 LICENSE:${PN}-qcom-sa8775p-qupv3fw = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-sc7280-wifi = "LicenseRef-Firmware-qualcommAthos-ath10k"
 LICENSE:${PN}-qcom-sc8280xp-lenovo-x13s-audio = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-linaro"
 LICENSE:${PN}-qcom-sc8280xp-lenovo-x13s-adreno = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-sc8280xp-lenovo-x13s-compute = "LicenseRef-Firmware-qcom"
@@ -2700,7 +2702,7 @@ FILES:${PN}-qcom-qcm6490-audio = " \
 "
 FILES:${PN}-qcom-qcm6490-compute = "${firmwaredir}/qcom/qc[ms]6490/cdsp*.*"
 FILES:${PN}-qcom-qcm6490-ipa = "${firmwaredir}/qcom/qcm6490/ipa_fws.mbn*"
-FILES:${PN}-qcom-qcm6490-wifi = "${firmwaredir}/qcom/qc[ms]6490/wpss.mbn*"
+FILES:${PN}-qcom-qcm6490-wifi = "${firmwaredir}/qcom/qc[ms]6490/wpss.mbn* ${firmwaredir}/ath11k/WCN6750/hw1.0/qcm6490/*"
 FILES:${PN}-qcom-qcm6490-qupv3fw = "${firmwaredir}/qcom/qc[ms]6490/qupv3fw.elf*"
 FILES:${PN}-qcom-qcs615-adreno = "${firmwaredir}/qcom/qcs615/a612_zap.mbn*"
 FILES:${PN}-qcom-qcs615-audio = "${firmwaredir}/qcom/qcs615/adsp*.* ${firmwaredir}/qcom/qcs615/TALOS-EVK-tplg.bin*"
@@ -2742,6 +2744,7 @@ FILES:${PN}-qcom-sa8775p-audio = "\
 FILES:${PN}-qcom-sa8775p-compute = "${firmwaredir}/qcom/sa8775p/cdsp*.*"
 FILES:${PN}-qcom-sa8775p-generalpurpose = "${firmwaredir}/qcom/sa8775p/gpdsp*.*"
 FILES:${PN}-qcom-sa8775p-qupv3fw = "${firmwaredir}/qcom/sa8775p/qupv3fw.elf*"
+FILES:${PN}-qcom-sc7280-wifi = "${firmwaredir}/ath11k/WCN6750/hw1.0/sc7280/* ${firmwaredir}/ath11k/WCN6750/hw1.0/wpss.mdt*"
 FILES:${PN}-qcom-sc8280xp-lenovo-x13s-compat = "${firmwaredir}/qcom/LENOVO/21BX"
 FILES:${PN}-qcom-sc8280xp-lenovo-x13s-audio = "${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/*adsp*.* ${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/battmgr.jsn* ${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/audioreach-tplg.bin* ${firmwaredir}/qcom/sc8280xp/SC8280XP-LENOVO-X13S-tplg.bin*"
 FILES:${PN}-qcom-sc8280xp-lenovo-x13s-adreno = "${firmwaredir}/qcom/sc8280xp/LENOVO/21BX/qcdxkmsuc8280.mbn*"
@@ -2960,6 +2963,7 @@ RDEPENDS:${PN}-qcom-sa8775p-audio = "${PN}-qcom-2-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-sa8775p-compute = "${PN}-qcom-2-license"
 RDEPENDS:${PN}-qcom-sa8775p-generalpurpose = "${PN}-qcom-2-license"
 RDEPENDS:${PN}-qcom-sa8775p-qupv3fw = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-sc7280-wifi = "${PN}-ath10k-license ${PN}-ath11k-wcn6750"
 RDEPENDS:${PN}-qcom-sc8280xp-lenovo-x13s-audio = "${PN}-qcom-license ${PN}-linaro-license"
 RDEPENDS:${PN}-qcom-sc8280xp-lenovo-x13s-adreno = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-sc8280xp-lenovo-x13s-compute = "${PN}-qcom-license"
-- 
2.47.3

