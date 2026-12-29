Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8092.1798557030037110327
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 07:10:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=aK0nymV1;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=KztoAtbl;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: dmitry.baryshkov@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkxlc3196745
	for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 15:10:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j+4KfL45kZegLbtscehX2Gyf
	RtfNgnNLTNBl35M0/e8=; b=aK0nymV1Fuzxgr1/qBsT/d8YlKbgthJWmwhhFNc4
	73s5c55C6OOTL8QmUxVvw1ObhSb7tEB4Fu/T47iZRqHNS2b4pib7DT7dTfCUWY+R
	Y7VZX4MC5omYZoAP7iQCFllk8IIkYFqI2Gju7mo5wenuTJBIX7VcQ9l2e+mDEz+4
	sl9J6x/Ex0eW60/XvBiMfxA2oRlhOonskNXU7AJHfT3QTFVGdtb7k0lBepUIkiUR
	hlf7H/YL1AJB//OpgSVaP5sMrBGRPKJ5pdBfVOBZ1prSgvszQ1ar8eqerNsliDPU
	2OkUbPyHutmwxryp857jc98ETJHCZXfZyh7dK8K8GtxUOg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7kcbj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 15:10:28 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd935e6ed4so3686583137.2
        for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 07:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798557028; x=1799161828; darn=lists.openembedded.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j+4KfL45kZegLbtscehX2GyfRtfNgnNLTNBl35M0/e8=;
        b=KztoAtblrA8MFtzpFZqqmfnJ7rRffi3iJi1POut5CZOdbrDOjWBhci4DsupGu0qefy
         NH9MiBQo0Imw9aPqjwUr8RRKJvEkY1EMId7Jwu3w/UinwKXmPxzyWvm2ustkynv2bu+4
         uz2IpDRvWrG38Gtsv97dhuWHckw/79S0VnQwuq0Zt6pYSb0RtWgj8/yOFtlXUgqFd9w4
         iuoX9OuyqRb3C8Q6DJ+UPAikfi9lW2QM8gOs2OMbFQi17TQYN1ub1tmwnOBEbrNeWoHl
         jgNrhlQKw0Y4I5J/aPGnY70iqsnSJhekqx9sfHu5EKZYpctRCA691l6iKVRkRrLI1ZyH
         bvNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557028; x=1799161828;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j+4KfL45kZegLbtscehX2GyfRtfNgnNLTNBl35M0/e8=;
        b=dOzflRPCOGIinoQVIGCBfx+DyNVkWuOmLDCVz1f+5JKgam7/wYY3ZXK31rClWB/CgS
         By3yuBulrE+2qt2mSC/oWgdfPPcmakltrNj1HSQeNcQ1rheGhZQNfRDA+4ckRd/pU4Q8
         22y8rTrN4yfJbKtQNh67zq9b+VUWRr8sPZ/8qfowLx49TqCrx1TwsHSeHuq8PUstmQV8
         qgYkRMV/yLICYHtGiX3Xxu+/pkAtzb6H0moSSJ4xx2GmSq2PO1sxL9VsmUWb2NKaQW2+
         pYYndidBL0P2JRNo4x2/+jbvZIZpqda5Lri+ETWyvRcp24Hohqelei0mND9bZTHemvqi
         o1gA==
X-Gm-Message-State: AB4q+uHErtx6PO5SdJbYkCrb5dupoKN5eqPBC0oJ0HJVC3xMXOjKcBVO
	3+/AwLOe6khu/Px4dPlqKQKo9LJ4bZTjdICOgpnCyL/h5dUj6mwqa29wkDXhrduCcTkjnyCz1as
	uW/YmZD85jszj+WNwiiyVP2ktAKrZ8JlNgUEZCj+mhlTKXRrfz5fQSe5ksaw3S4hqhPQdqqykD5
	SQNQ5RxnQ=
X-Gm-Gg: AZFdTZfNEsu8HawI+lXYQXG6vLOwc8IzIbeEunGuNZsBDfHeFP9arBast85d7Xi54/a
	8RtNSiqh7PoLGK5dXX9DkrMhEmorovNAYn0FtAlzTv9O4g9ReWN3jV6quKO/pZEKu/uHSedv6qj
	bXCVXeWF5v3GHuma3aJA/XJdCj82etUIhWk76Y3QPz+F/wiPvRrkNrPVETR23ShsDmN+HGuQnoo
	sxrKRVGEM8ymsZlcNRwa19gyMAna+ruuW/71GJxlkSMgHpXJ9jh+mQbgWLmKxUpAk6SY9ZCtAqi
	guxuOhNNBF45T+lUeSzYBNrrrykl/uqcQ+25/ns6ZnJEVpWluPeknjiplBBMGFuMD7FK7kbIJp3
	98HVKsDGivVtUCiEZw7BLxffkMPxOqzsfRQbfbp/1qJC+MN5i6Sxsm/kvmlncA5Sdk1jxB7YGBK
	nLHLJ/661euXbT+EPghNKQxDswmxE9cNVXJHraL1KYt73DcalKND4OJtRFy+3V4xy+W9ixt3h7
X-Received: by 2002:a05:6102:5688:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7ddc00abe8bmr7844703137.34.1798557026588;
        Tue, 29 Dec 2026 07:10:26 -0800 (PST)
X-Received: by 2002:a05:6102:5688:b0:7db:27ad:6ce4 with SMTP id ada2fe7eead31-7ddc00abe8bmr7844659137.34.1798557025867;
        Tue, 29 Dec 2026 07:10:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5dd1325e0sm2652043e87.53.2026.12.29.07.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:10:24 -0800 (PST)
Date: Tue, 29 Dec 2026 17:10:22 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vivek Puar <vpuar@qti.qualcomm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: Re: [PATCH] linux-firmware: upgrade 20261124 -> 20261224
Message-ID: <kwlk5t2rlzmbylvljlub4n5uiyaw4pq34e7ximydv4m7o5t6cq@cv5434fjzrvv>
References: <20261229060838.1038203-1-vpuar@qti.qualcomm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229060838.1038203-1-vpuar@qti.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MCBTYWx0ZWRfX5/WvK4R4xpxm
 ouYwIL3ai0/AYaOCnnfanR4OwcQkJ2gmpi3hWqx2OJirP/15TiphY/6noqimHkuYSUIZSLhJNN2
 rBQ+vAUwHrxdBExQBCGgWVbbPhWdkRE=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b33cd64 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=hU-lRjrhLp6WMbkR3pgA:9 a=CjuIK1q_8ugA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: 7GhFjxlnTR8Uu9-rlr6KosYKXQDw-fOA
X-Proofpoint-GUID: 7GhFjxlnTR8Uu9-rlr6KosYKXQDw-fOA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MCBTYWx0ZWRfXwsnNATutbNQv
 +whxkRrtpWD1Sv6bdzgUrGAki3SyuPWpue0NFUOsjrJ/5r9byLojqanDXihkEbDNuV4vcOhmOtO
 9Z35M7UsZ7iGHRwGbprvpieuZ/qxLpefpk+pE1jAWHnhUFGxtHfs3efIQWu1rTV1xF7kn6yk2jL
 X60rnXhb+xwyKltch8ae4du80KxalU8lIDmVe0sEm9MWmoU1zCZsIEC8xL+b0mG3zVV6RZzkf7C
 tVCFADCcbs8L3sy8TjaVTtqRAjTi2bGIuiZDR/cuSWHzs0TcFJmmBeHIkQQ/Dl/DkHNVgLBfZsq
 LCO4ZCnrNZH/NONb9tiFpKjPVsxLwwim7MnSoKcTagMCcCVtM8o2WYm4gxSxiqfsJddn/TGSGyu
 VouagKBczhM+YnwR5VKKnFYd4mesfLbxvLMDo/3ZZX5sk2OsqfTaR6kXrA55YKNyD8Ecaeg+BJ/
 LW1tDU3wnY4ewZzsukw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290060
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 15:10:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253798

On Tue, Dec 29, 2026 at 11:38:38AM +0530, Vivek Puar wrote:
> Upgrade the firmware package to latest release. Add Lenovo ISH firmware
> for ThinkPad T14s 2-in-1 Gen 2, update HP ISH firmware for Panther Lake
> (file name no longer carries the version number), add firmware for RTL8723D
> BT UART, add firmware files for tac5572, add Amlogic S4 video decoder
> firmware, add initial firmware for Architecture 15.x Arm Mali GPU, add H.264
> decoder firmware for Arm Mali V76 VPU, and rename LICENCE.mali_csffw to
> LICENCE.mali_csffw_vpu to cover both CSF and VPU firmware. Use
> rtlwifi/rtl8188eufw.bin for the rtw88 RTL8189E driver. Add audioreach tplg
> firmwares for various Qualcomm boards, add Glymur and X1E80100 USB4 router
> firmware, and link firmware for the X1E001DE Devkit to the generic X1E80100
> firmware files. Add LICENSE.qcom-3 and relicense selected Qualcomm firmware.
> 
> Upstream renamed 26 license files under LICENSES/ and the matching
> LicenseRef identifiers, replacing "_" with "-", since SPDX allows only
> letters, digits, "-" and "." after "LicenseRef-". Update LICENSE,
> LIC_FILES_CHKSUM and the per-package LICENSE entries in the recipe to
> follow the new names.
> 
> Signed-off-by: Vivek Puar <vpuar@qti.qualcomm.com>
> Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  ...20261124.bb => linux-firmware_20261224.bb} | 565 ++++++++++--------
>  1 file changed, 325 insertions(+), 240 deletions(-)
>  rename meta/recipes-kernel/linux-firmware/{linux-firmware_20261124.bb => linux-firmware_20261224.bb} (91%)
> 
> @@ -975,8 +985,8 @@ LICENSE:${PN}-aic-aic8800d80n = "LicenseRef-Firmware-aic"
>  LICENSE:${PN}-qca-qca2066 = "LicenseRef-Firmware-qualcommAthos-ath10k"
>  LICENSE:${PN}-qca-qca61x4-serial = "LicenseRef-Firmware-qualcommAthos-ath10k"
>  LICENSE:${PN}-qca-qca61x4-usb = "LicenseRef-Firmware-qualcommAthos-ath10k"
> -LICENSE:${PN}-qca-qca6390 = "LicenseRef-Firmware-qualcommAthos-ath10k"
> -LICENSE:${PN}-qca-qca6698 = "LicenseRef-Firmware-qualcommAthos-ath10k"
> +LICENSE:${PN}-qca-qca6390 = "LicenseRef-Firmware-qcom"

I stumbled upon this change (sorry). It is a separate fix fixing the
issue in the recipe, which was wrong beforehand (there might be more, I
didn't check). Could you please separate those into a separate commit
since that commit should be backproted to the LTS branches.

> +LICENSE:${PN}-qca-qca6698 = "LicenseRef-Firmware-qcom-3"
>  LICENSE:${PN}-qca-qcc2072 = "LicenseRef-Firmware-qualcommAthos-ath10k AND LicenseRef-Firmware-qcom"
>  LICENSE:${PN}-qca-wcn3950 = "LicenseRef-Firmware-qcom"
>  LICENSE:${PN}-qca-wcn3988 = "LicenseRef-Firmware-qcom"

-- 
With best wishes
Dmitry
