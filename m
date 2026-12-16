Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9313.1797423848726758949
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:24:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=bR/pq7vP;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=QaaBE49P;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: dmitry.baryshkov@oss.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbE5I3506334
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:24:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ifDp8tQfWUOLnZ4LK1sNikh1cGchWS0yiHr
	MYqAqBrU=; b=bR/pq7vPpUh/wKO2XsQdOSgTBV7nZPiyoCvLkLDtRfe36OlHHcH
	2oq61G0JJCgT1qOow+JojiKatDOppEYcJ3noPc0WWzbwZ/YNBRPOckazrKLiLRwy
	EQURnZICDTSzHyM1GeacbzbOfISpKm0snLJxrl5iSK4DBDLAgxUQnA7uvNGkyXpB
	fGyue9tipq5OTvEWE2Zyui4zKFHCOY7VG0D1DWSF0ugcsvbOn/eNLI7JriwPU5y9
	bFgWHk/uysxywsc4Lwh5kqqtVxeT/r/MLHebp0r+Jk5Yd+1NrAvi3oLAxHF1dRJy
	M3iFioqZINtdYt0w8GUqsWMRHECydqg7j0A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7twh7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:24:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ed4f0a7b0so2261381cf.0
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 04:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423847; x=1798028647; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ifDp8tQfWUOLnZ4LK1sNikh1cGchWS0yiHrMYqAqBrU=;
        b=QaaBE49PdhjJhRIJJS//FXpNisSH/aItgmZcdOe++ZCmsFaCBznm21LpOY86CkWcso
         Aal1KFPgwEzeQBzMQVHNLFv3gRJ55skREf+qyZT83/0DbjJLn0pl1d3F4DZ/xigwygFn
         0h44pRbHYvQQNduadc6s80OuP4fhgGovYNDr4+djXm1DI5mZ9oUI2zfzmhaFEeeQmPWM
         k28YzJ4GSMlMMX2VF6iGFXnmjYDk2SKPRqsT9CjOFldeZZSZMlZXsa4+wDn+1pz5GdC9
         HHeIvQ04QWzKD2xuWnSLu08pfAUp8ugN4wqLVVeeDedTyRbbxvo8Eopx6qTQqNpD1ubG
         1M0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423847; x=1798028647;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ifDp8tQfWUOLnZ4LK1sNikh1cGchWS0yiHrMYqAqBrU=;
        b=uM0jHchrewlF1Pd0HiTh8ibZ6jMO/+ugmLJsSouQiDF8nItD7NsA4qR5PtQ7ttUv5g
         bRaIE6ZzGs2gPf8y70lBBoWtjvv1tNajZuF9qlQOTVIf9U9+uHuww1XZ7BdTPsV3tZHo
         GYth0RkSbmQmzNwRHSnBpEPZwfdsS+Yvn3rhgmAgA+oI2GBSC4CHPJ0YubnjgtEVEUGS
         B+XsgCuNDryOX3OGD5m9wMauMwu2AhEpHfhaWsspJoZ3KAZhNEyANHzrxxqvCL9N2koU
         MPsRRtn9cyE/EJlYS4QC08Br2zpFa8dRixEvWnyadyFd1sp05wVUk00uRBfNIo+lGITf
         Djtg==
X-Gm-Message-State: AB4q+uEAcX634IB8Q4P7A8fUx7DnroF3WGXN+t4GgbYgIVi0giRGVOdA
	A1Ta9KZEgacAaAZsx+Sr0WLj4+4T+Bz6ye5RNMVsop41wWXaJSZr8+ZHB4VBBsfoOmCXsxqmGOR
	rH4M1h3l/n0kenbot3QZ4fGEAek0G05N7orzNbUo6PIuHSSxIOqTwQX46pIvHTLaGz9HnIXOm3p
	Z5q+p2kxcjNU0hX3Q=
X-Gm-Gg: AZFdTZeOZo/66ycoVAjn6qkTZC1wE0c7ztW8GpjreQ7k+5CGM98QoC1+YsJE57xYeaE
	/0mNCec9jrSoplp4+VHbOr7FB8twex0cLmd0+VokwN9nQsC3aDeC+U2dwO4ol0R1LU99yZ9SM0R
	YwVY4vL5GKLDaUl920b1apNThVeAVfpnh5+Z9BrJchOeIhtFbsqcE3Yo53T5d816gC/0FcB90kp
	ADiM8nq5t2MnTS90FbKCoVGZTzPh8hfAXjmD2ZbrTJr8JnHoE3+clZeARpRj41lGfIDLEG1mkwV
	lDgiVs/76CWeZVmK7PpsCTFhZhhQ4ersubxRLsbPxpAY5r9jafc/onC7xcyx5HJXWIBRzQfgy5D
	rBc4bPkx6+h2Ye2I+8Uc4Ox79p1vnYVlMei0AtACIwg4zg5N4MIdrYcz4KQT31ff7JePo5SOkat
	qf07FaJQLAE7hF5CkgTvwZhoRUAvo2Rhw/65Bm2WOFrrZ0Gxfh/rGoHcw41GEbemI5+cZbfb3t
X-Received: by 2002:a05:622a:7a8c:b0:533:2c5b:d668 with SMTP id d75a77b69052e-5603fe272f6mr25033881cf.30.1797423846776;
        Wed, 16 Dec 2026 04:24:06 -0800 (PST)
X-Received: by 2002:a05:622a:7a8c:b0:533:2c5b:d668 with SMTP id d75a77b69052e-5603fe272f6mr25033561cf.30.1797423846299;
        Wed, 16 Dec 2026 04:24:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bac45b13e1sm1141851fa.32.2026.12.16.04.24.05
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:24:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/3] linux-firmware: add missing dependency to qcom-qcm6490-wifi
Date: Wed, 16 Dec 2026 14:24:02 +0200
Message-ID: <20261216122404.803839-1-dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX4vLxcKQrmJ2B
 eG+vx9k9YLVN9Iv3cvPk3Rs+hQ9/mdDED4JDFnjtQ4TKQ2Zav4QKNp2Uicypo1dmxbAhqUEPXqj
 xRm3JUAZ4mdrU7ng5ZKerx+lP0eVY1cb+v1YxySLv3WwvEF0QeL6XqIHjrUh9WQxpyFflEdrM1M
 Fj0Fw6jeHVqrdgnENaerhwNp36XDWBMZamdTrRK4lM0kaqhzvZMZfUvGyiTctkFc/uMHyptd15p
 Ja309nIkDyQYcEzarN9kQ7Q35g2kxeKfvk5iA3g6qq8hUpA7AZ/gLBZuaaGEWui2kX3VNDNonZo
 qB32wXnDP4OdyDXxX9bYUfw8Lq50GjSN28DtwTczGUXgwG0TyrVDMLuGZerhkQgEteNHKxwDQ15
 Li4PJFRGgaAfstkPciKqRy5a9ve6w3f5HziJbNz3s/lJ9AGE6goj8FM8fN1fUxvT7nwEKBBh09K
 DbbMEWZ0PYcMar4dijg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2282e7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=ZI7sJTHduUb1RJgc1uwA:9
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX+CGVW/HiKy3F
 S0MRzLxhZgQTozSuUNZ1OT+nZILyxx6dXzJzWY8nGjOQye8zNeLG0rE6hA0Rl5RRrGI9ncUrfNW
 I88eBXbvggcZS7bhXY4NE2OdJjvCMrw=
X-Proofpoint-ORIG-GUID: QbuG9WZ5hFYYs4mM6_jHN4zxscN3tQUH
X-Proofpoint-GUID: QbuG9WZ5hFYYs4mM6_jHN4zxscN3tQUH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:24:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253091
Content-Type: text/plain; charset="utf-8"

The WiFi firmware for QCM6490 needs the board files, which are a part of
the ath11k-wcn6750 package. Also, the qcom-qcm6490-wifi package itself
has only symlinks to the WPSS firmware from ath11k-wcn6750. However it
doesn't depend on that package, so installing only qcom-qcm6490-wifi
results in dangling symlinks and no board files, leaving WiFi unusable.

Make qcom-qcm6490-wifi depend on ath11k-wcn6750.

Fixes: 6148a2825091 ("linux-firmware: upgrade 20250109 -> 20250211")
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
index 3840af482f66..76f708317cc6 100644
--- a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
+++ b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
@@ -2933,7 +2933,7 @@ RPROVIDES:${PN}-qcom-qcm6490-audio = "${PN}-qcom-qcs6490-audio"
 RDEPENDS:${PN}-qcom-qcm6490-compute = "${PN}-qcom-license"
 RPROVIDES:${PN}-qcom-qcm6490-compute = "${PN}-qcom-qcs6490-compute"
 RDEPENDS:${PN}-qcom-qcm6490-ipa = "${PN}-qcom-license"
-RDEPENDS:${PN}-qcom-qcm6490-wifi = "${PN}-qcom-license"
+RDEPENDS:${PN}-qcom-qcm6490-wifi = "${PN}-qcom-license ${PN}-ath11k-wcn6750"
 RPROVIDES:${PN}-qcom-qcm6490-wifi = "${PN}-qcom-qcs6490-wifi"
 RDEPENDS:${PN}-qcom-qcm6490-qupv3fw = "${PN}-qcom-license"
 RDEPENDS:${PN}-qcom-qcs615-adreno = "${PN}-qcom-license"
-- 
2.47.3

