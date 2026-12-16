Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9196.1797423851895667777
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:24:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=nVBanFyN;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=LggsXaBQ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: dmitry.baryshkov@oss.qualcomm.com)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDf0088753
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:24:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4bnjKUk6syv
	K/G1wAOSd4j+Z8LqEJKH8ln4w+t/ZE+s=; b=nVBanFyNX0bgsRGg+/vkQgk6ysT
	s8sL+ZHxFJ4tlrHjnssND8zRIo2CGEUNq3O1TXReHPhSz3U1EkYMft2Od+W3jQpL
	/6jBlqZRTPok8vg2Vq7a8Dn/ejZP3H8rF2O/u53eCOONV0cc6aAacJEN+Gi63QyH
	KaEzJ8dEprbVvmnxKPSLvQM28D322kogVrBSVS5l129oLpTqTj5vH9fbSvuRkEgL
	/b0nbvcLhvdJB966qNgR9uFb9R1K3lcbQp7QuDrtQQnfJGsVwA5rDshOZeB3ckQm
	qFsRfu4xJMYgVPhpyUTs/L/7k12Yr/2a3BynZiXeqGZtD4qU0M+f0vmB/zQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2km9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:24:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eae7c48b3so26143241cf.3
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 04:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423850; x=1798028650; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4bnjKUk6syvK/G1wAOSd4j+Z8LqEJKH8ln4w+t/ZE+s=;
        b=LggsXaBQPrNhpUQMv1dymDUSylb5LgCgsjRhj9me677VWAy440uVaPfFZyrFaOxTCd
         6zcd2hLYoHvg1WzDvWDMIxhnfOy4/m+TOFL1jby+F9nkqn5wnKCAVR/O7gcGrP1jNQpw
         YtnRJR/775odqtYXWGfALFRLpwtlVhJ6nVwQgfpvLs5dyXa7q5imrNkfoTxpEx173hGK
         gjAfyEPO78qBmnNykXuf9T3ZmJOvHPYsHOy1xhmOubxILv0HBE1b6En8CsXUYH6T3+l7
         ro8+YO/PcOt6crL2syR12lDAsARJypx5oXA+SIZ1PfwCEd105dPRbeR4HZNH2z07Iqzg
         H7rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423850; x=1798028650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4bnjKUk6syvK/G1wAOSd4j+Z8LqEJKH8ln4w+t/ZE+s=;
        b=vq94YiY5gRJdQ4OuLRWgkMC6sBaapv2da2RpZgi3yCL2wuBDxpwKl0H5KrxUiV6r0e
         iLWadR0wrGYe9s/LdAYd7EeeV/eUIi+ZOomGpFsae6pSoQTssoVT99WZKEmhPgaFaktw
         aU+BfBMl1JS3e1StjcNCBf6fn4sgVis69LbtycSE70vbfhgO0yS5ucAAtqOlfS0m//up
         koeJjS0JScUIgN0qflDC1MEHlYlaHwnpmSLeGddCLf88eTf5KA5EyzEOMMnnjO6fpeuH
         HTJGRPhfJ3ipQGs/rV44HCHSHCEJ2JuWzL62b3Uto5bIk1ZEuJ51R4UI5oASHnii9eqr
         UNog==
X-Gm-Message-State: AB4q+uG3sOs/hmGVZyF3tWMCAiLuyp17PjjuwLO8/iETXnjLI7h8EoTK
	k7EbY2EQ44oqEUzcjYMzY5BTp7KueCzi+uRe6vo2Sgl3THip6K6aDA/8eEYa+ZOlYRlZrVcg8Hk
	HBKWHUsZ2uk7qP64PA84t9RQuJG6+BvlMpZxQZkVTSWj9vyfxdLcliG9GPAC07i8e+W2yE24jwj
	z3GOMql/0o3Verdv8=
X-Gm-Gg: AZFdTZd86eUXXxMziXekHJWZPc2hnQjq70D0SZ7qQEyoarFSAyQ/rqllvtaYq9kd1Jt
	vqDbh+Hhthp9JBX2wUf/D2TNJ4akMS1o14Y9t84OYFC5oloyg1WAvdDoqlUuF7/DRbA7gqwQtLk
	2qJO+XQfMBexuD9alm+1AwKwmAc9asev5MBycidPfzLCiDpBUlw1T55f/hrZUp8pmegBCq7UEAy
	OirCb4TS13oLcvmMlqyOa0ALqyRqjecjy+cXmGFBLhZ7CQKDYiSjvPSdCWKE7yUHNUaGMYiDFTh
	Rt5ospTcYErXYIbgvwztZ9iMiBzei6rYQhM4tJmyPhpat4Agj3Snt2k6EftivkHhjp3ObN7wf04
	un/x8FN61RzVjmr4VIIz32hxk0XPy6cZA9fOxVtPV1iTDmPYmobsyXIgN3a6PrRcGsmlxRv/KS7
	UFOJf9idpqeqw+7ZnLisy16qbgxAGGgv9njRVKnIo2L2bK48CEELnn6lV/9qV8uBxTvcj1ENj2
X-Received: by 2002:a05:622a:2292:b0:55f:b356:3c6e with SMTP id d75a77b69052e-5603ff5f42fmr30689951cf.36.1797423849899;
        Wed, 16 Dec 2026 04:24:09 -0800 (PST)
X-Received: by 2002:a05:622a:2292:b0:55f:b356:3c6e with SMTP id d75a77b69052e-5603ff5f42fmr30689061cf.36.1797423849135;
        Wed, 16 Dec 2026 04:24:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bac45b13e1sm1141851fa.32.2026.12.16.04.24.07
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:24:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/3] linux-firmware: split qcom-vpu package
Date: Wed, 16 Dec 2026 14:24:04 +0200
Message-ID: <20261216122404.803839-3-dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216122404.803839-1-dmitry.baryshkov@oss.qualcomm.com>
References: <20261216122404.803839-1-dmitry.baryshkov@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2282ea cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=_BxqEZo7eb9yHsI1WQcA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: LVb4zEHYtS07B4-4L-22hRzkTIBN63Q_
X-Proofpoint-GUID: LVb4zEHYtS07B4-4L-22hRzkTIBN63Q_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX+RCTGtXF2iyf
 hDbVRiiyOTy1CHxt0ZrdS+SVAlabnevtkZhgw3TFf+Klq4n+5rnpuKttdYeO8m3zA6TAGAAf6wr
 QjtLSYgt5f12BldQPZOl3KWgZV2d49k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX3oHe0RzNCEGH
 Du2XgpTVmidDw41q/rKyJB0iOg4KqP7vlpLfayVuRFBza4W3tN1LyGGGn9RCOk3QJmysmlU+E0G
 asO1+zY0JSYsQ2ew4HCG6aO+DpqBSTjnMxrLElM54GAZShxmgY/W49JMrJMTRMnyLfidGriLIE9
 FKH1C7AmNveCulCvYQSBAZ2IOD5BINhtPwuIom5ZNVDbLi0vG959sEK3eZHCbW3ltO2isIhdPbo
 YtyT6N0tq/GFceu7NlGHLF88rkxe1+brZyjIEHXuWuucwFFAAw6DWhoctH+DqKTTZg1xL/GO8u4
 TbjwzhlOIwMdDNdaTanaNvoZe9dOMQII4XIO+gltjLnbjcCupjGfBQRy2d+mFkaNXNCrdzJz6pT
 OEh6jHMIJ3Ytv8wSUBVbdHmj7OIyuM1GqYOZbRZHc0WVeCbbJF5XyEgmbfm47gOdmpc6HwePIXQ
 2JC7ecTStizkHMVGuBg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:24:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253093
Content-Type: text/plain; charset="utf-8"

The qcom-vpu package contains firmware for all the recent Qualcomm video
cores, 17 images taking 37 MiB, while a device needs only the images for
the core it has, 2 to 7 MiB. The firmware for the older cores is already
split into the qcom-venus packages.

Split the package by the core version and the number of pipes, following
the firmware file names. Keep the variants of the firmware for the same
core together: which one is used depends on the platform and the driver.

Keep qcom-vpu as a virtual package recommending all of the split ones,
like ath11k and qca, so that the existing images do not change unless
they disable the recommendations.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../linux-firmware/linux-firmware_20261124.bb | 54 +++++++++++++++++--
 1 file changed, 49 insertions(+), 5 deletions(-)

diff --git a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
index 2f47e0748c05..1a45da7f9a82 100644
--- a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
+++ b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
@@ -702,6 +702,13 @@ PACKAGES =+ "${PN}-amphion-vpu-license ${PN}-amphion-vpu \
              ${PN}-qcom-aic100 ${PN}-qcom-qdu100 \
              ${PN}-qcom-venus-1.8 ${PN}-qcom-venus-4.2 ${PN}-qcom-venus-5.2 ${PN}-qcom-venus-5.4 ${PN}-qcom-venus-6.0 \
              ${PN}-qcom-vpu \
+             ${PN}-qcom-vpu-ar50lt-p1 \
+             ${PN}-qcom-vpu-20-p1 ${PN}-qcom-vpu-20-p4 \
+             ${PN}-qcom-vpu-30-p1 ${PN}-qcom-vpu-30-p4 \
+             ${PN}-qcom-vpu-33-p2 ${PN}-qcom-vpu-33-p4 \
+             ${PN}-qcom-vpu-35-p4 ${PN}-qcom-vpu-36-p4 \
+             ${PN}-qcom-vpu-40-p1 ${PN}-qcom-vpu-40-p2 \
+             ${PN}-qcom-vpu-50-p2 \
              ${PN}-qcom-adreno-a2xx ${PN}-qcom-adreno-a3xx ${PN}-qcom-adreno-a4xx ${PN}-qcom-adreno-a530 \
              ${PN}-qcom-adreno-a612 ${PN}-qcom-adreno-a623 ${PN}-qcom-adreno-a630 ${PN}-qcom-adreno-a640 \
              ${PN}-qcom-adreno-a650 ${PN}-qcom-adreno-a660 ${PN}-qcom-adreno-a663 \
@@ -2439,6 +2446,18 @@ LICENSE:${PN}-qcom-venus-5.2 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-venus-5.4 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-venus-6.0 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-vpu = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-ar50lt-p1 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-20-p1 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-20-p4 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-30-p1 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-30-p4 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-33-p2 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-33-p4 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-35-p4 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-36-p4 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-40-p1 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-40-p2 = "LicenseRef-Firmware-qcom"
+LICENSE:${PN}-qcom-vpu-50-p2 = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-adreno-a2xx = "LicenseRef-Firmware-qcom AND LicenseRef-Firmware-qcom-yamato"
 LICENSE:${PN}-qcom-adreno-a3xx = "LicenseRef-Firmware-qcom"
 LICENSE:${PN}-qcom-adreno-a4xx = "LicenseRef-Firmware-qcom"
@@ -2600,11 +2619,20 @@ FILES:${PN}-qcom-venus-4.2 = "${firmwaredir}/qcom/venus-4.2/*"
 FILES:${PN}-qcom-venus-5.2 = "${firmwaredir}/qcom/venus-5.2/*"
 FILES:${PN}-qcom-venus-5.4 = "${firmwaredir}/qcom/venus-5.4/*"
 FILES:${PN}-qcom-venus-6.0 = "${firmwaredir}/qcom/venus-6.0/*"
-FILES:${PN}-qcom-vpu = " \
-    ${firmwaredir}/qcom/vpu/* \
-    ${firmwaredir}/qcom/vpu-1.0/* \
-    ${firmwaredir}/qcom/vpu-2.0/* \
-"
+FILES:${PN}-qcom-vpu-ar50lt-p1 = "${firmwaredir}/qcom/vpu/ar50lt_p1*"
+FILES:${PN}-qcom-vpu-20-p1 = "${firmwaredir}/qcom/vpu/vpu20_p1* ${firmwaredir}/qcom/vpu-2.0/*"
+FILES:${PN}-qcom-vpu-20-p4 = "${firmwaredir}/qcom/vpu/vpu20_p4* ${firmwaredir}/qcom/vpu-1.0/*"
+FILES:${PN}-qcom-vpu-30-p1 = "${firmwaredir}/qcom/vpu/vpu30_p1*"
+FILES:${PN}-qcom-vpu-30-p4 = "${firmwaredir}/qcom/vpu/vpu30_p4*"
+FILES:${PN}-qcom-vpu-33-p2 = "${firmwaredir}/qcom/vpu/vpu33_p2*"
+FILES:${PN}-qcom-vpu-33-p4 = "${firmwaredir}/qcom/vpu/vpu33_p4*"
+FILES:${PN}-qcom-vpu-35-p4 = "${firmwaredir}/qcom/vpu/vpu35_p4*"
+FILES:${PN}-qcom-vpu-36-p4 = "${firmwaredir}/qcom/vpu/vpu36_p4*"
+FILES:${PN}-qcom-vpu-40-p1 = "${firmwaredir}/qcom/vpu/vpu40_p1*"
+FILES:${PN}-qcom-vpu-40-p2 = "${firmwaredir}/qcom/vpu/vpu40_p2*"
+FILES:${PN}-qcom-vpu-50-p2 = "${firmwaredir}/qcom/vpu/vpu50_p2*"
+# -qcom-vpu is a virtual package that depends upon all qcom-vpu packages.
+ALLOW_EMPTY:${PN}-qcom-vpu = "1"
 FILES:${PN}-qcom-adreno-a2xx = "${firmwaredir}/qcom/leia_*.fw* ${firmwaredir}/qcom/yamato_*.fw* ${firmwaredir}/qcom/a2*_*.fw*"
 FILES:${PN}-qcom-adreno-a3xx = "${firmwaredir}/qcom/a3*_*.fw* ${firmwaredir}/a300_*.fw*"
 FILES:${PN}-qcom-adreno-a4xx = "${firmwaredir}/qcom/a4*_*.fw*"
@@ -2870,6 +2898,18 @@ RDEPENDS:${PN}-qcom-venus-5.2 = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-venus-5.4 = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-venus-6.0 = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-vpu = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-ar50lt-p1 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-20-p1 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-20-p4 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-30-p1 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-30-p4 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-33-p2 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-33-p4 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-35-p4 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-36-p4 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-40-p1 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-40-p2 = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-vpu-50-p2 = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-adreno-a2xx = "${PN}-qcom-license ${PN}-qcom-yamato-license"
 RDEPENDS:${PN}-qcom-adreno-a3xx = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-adreno-a4xx = "${PN}-qcom-license"
@@ -3945,6 +3985,7 @@ RDEPENDS:${PN} += "${PN}-whence-license"
 # Make linux-firmware-ath11k depend on all of the split-out ath11k packages.
 # Make linux-firmware-ath12k depend on all of the split-out ath12k packages.
 # Make linux-firmware-qca depend on all of the split-out qca packages.
+# Make linux-firmware-qcom-vpu depend on all of the split-out qcom-vpu packages.
 # Make linux-firmware-amdgpu depend on all of the split-out amdgpu packages.
 python populate_packages:prepend () {
     firmware_pkgs = oe.utils.packages_filter_out_system(d)
@@ -3968,6 +4009,9 @@ python populate_packages:prepend () {
     qca_pkgs = filter(lambda x: x.find('-qca-') != -1, firmware_pkgs)
     d.appendVar('RRECOMMENDS:linux-firmware-qca', ' ' + ' '.join(qca_pkgs))
 
+    vpu_pkgs = filter(lambda x: x.find('-qcom-vpu-') != -1, firmware_pkgs)
+    d.appendVar('RRECOMMENDS:linux-firmware-qcom-vpu', ' ' + ' '.join(vpu_pkgs))
+
     amdgpu_pkgs = filter(lambda x: x.find('-amdgpu-') != -1, firmware_pkgs)
     d.appendVar('RRECOMMENDS:linux-firmware-amdgpu', ' ' + ' '.join(amdgpu_pkgs))
 }
-- 
2.47.3

