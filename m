Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27103.1798449307092316476
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 01:15:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Xl3by7yu;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=GeVCFyKl;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: zijun.hu@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pR8M633265
	for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:15:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4k0DedwOfsy
	otJ2eYI3R5cOccZLrM40Kdi/8Vw3/aYg=; b=Xl3by7yuP4wjUnA0BQeH0VRWbaY
	uO2gERC05KWUBbgmO7o++X9Tqavft0UbKIdPe6/7snIGSF6XejA26CQvG1gQm9vc
	0bJHbL8oHcG7LZb0hOneUDSPHDFmA+YNKKudHoK5RypXZ146daCF28g+xo4StThz
	4nWghZyoT4wm4VijWd2lCJSo64r4+IlH0wTvPRkvQYtxFXMj9f+V3/U80Ax29onv
	suayDilsi4jV2ta7pNyDRuFYYxeG95mVfhLiR8f8XuIe71g2MOZfe7UnIDUp50Lv
	G7LH7kpin2B/NIAwt4rf1ZMh4YVvEpCcS9z095i7viqnFyjkkNUx0o/LLjA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp4wpa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:15:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38d0c68a2ddso403908eec.3
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 01:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798449305; x=1799054105; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k0DedwOfsyotJ2eYI3R5cOccZLrM40Kdi/8Vw3/aYg=;
        b=GeVCFyKl3LcVCdAdLTdopaow2BRsDZR6mgNE+kc4kQqyG4syDMAMNvBNDQPs36Q05L
         zQUnfrMQdDq7BjRR3FXl6WlbM0UmX/UZgMBHJcIxTPBgEWtlf4Z3usAZzwycU5DXH9w5
         cqWXHngZZUvfZcsKE0a0QI0hAW9Tt+eyyFsM2A5adl7Ep2hERrWLrWE8VjgMi3Q8KXVY
         6JRLMiv01GHZSfAF0VBUBQmXAKzgpBWwhUIvfyU76l66HPqZnTCRzzSv9zIVOJQDone2
         epErhzEyfYDEmFDCJsUbPMX8hXLO5JFH/L6rRZjF345KhFQ4Oa6sCaeohoVYO41HliEx
         C3bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798449305; x=1799054105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4k0DedwOfsyotJ2eYI3R5cOccZLrM40Kdi/8Vw3/aYg=;
        b=yhXgQ54069Gl7qeAINawf21Ck4OkTFjhP621ln7y3MWLum12DH1ksCLsPUo62cHNRn
         8GV2cW0owUAYsVMyLkcRPmvs308VDk07mturQHLtyENgDtiz8t/jSOTW7Vzzl3hq3/An
         PC8Nnr5anHq/DN3JKt/64ofOoEDld+YUvYSpwTeyQja5T2+ImaTZQnDA1bO6SppBZJLd
         85R4fdguO6QjJgtc4opHqJ+5aH0/2rv9M86CVOo9qob0QEgF/vg/17csuKICrpmK3r8A
         +WunJJERTk2ER151+dOP1qbFLtBlA04I4452P1RK2Kmnh3khUkw3gyOdEFfKiwgSVu5L
         soSw==
X-Gm-Message-State: AB4q+uEirrfqGzLHiwfv/UjY3sFREF1HhmBBQXT5mf5E4OTbLhsHH/Hi
	8oIbrEk+xthi7Tbhh7qKZy4Xkj2rcG0naFV8XjywK74ruG61bTC6cj3pUlRZTglSHGNTG6rzRm6
	Wxr3Vz82+GsCQkTh+2G2FvL7LkorSh5INdhVrnvGD5slE0Gg5bpOUxazWp1QPU5qFPzrRwPVaLB
	HhDYwQlak=
X-Gm-Gg: AZFdTZfD5n4eaS3Oh+ufcxrVA46yLkW/A1o5l2dMT14DS1cptsZV0jtLAnO1ws9zU7g
	Bo8+sSSVKS9X2WI0ljzr9NtXNsA3N8DxzgA1Hy9TNwHT5wEJuqFRb5+1rgZL+/8zedZ2ldwliWc
	4kwHY9pyrLRrGPpbElKngJGrxoyVW7fUZwHIehfP2d8g/lJTSbGFimrpE9kVj6neQHT7HD1mcpu
	Z+PheX7e8Xl8oPUgYa8W8txb5MHxh5JnbLW+/fFByYyvTrqeHuPVZCskc/tRBtoIJEly1xOE9HZ
	cFkB2zHc0BG2ivjYLIV1Vq9tEk+U+CA65dRy8Qd6IGhKc9+biCyTBIyd2CKggsr396euKLar3Bx
	if1IKxnfa18CuXR0YJEixZ1OBSa/eQDru8DEnFVE/89QE6sEfFCeuAZyluuGZ7yZ74kdKHFznun
	gvZ60u73MaCZaKs01zU2hWwKERee3D+Q==
X-Received: by 2002:a05:7023:c9d9:10b0:1c6:e976:edb0 with SMTP id a92af1059eb24-1c9b590f6f7mr26928423c88.2.1798449304924;
        Mon, 28 Dec 2026 01:15:04 -0800 (PST)
X-Received: by 2002:a05:7023:c9d9:10b0:1c6:e976:edb0 with SMTP id a92af1059eb24-1c9b590f6f7mr26928387c88.2.1798449304408;
        Mon, 28 Dec 2026 01:15:04 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm71204751c88.4.2026.12.28.01.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:15:03 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org,
        Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
        dmitry.baryshkov@oss.qualcomm.com, Zijun Hu <zijun_hu@icloud.com>
Subject: Re: [OE-core] [PATCH] bluez5: backport test-runner arm64 support
Date: Mon, 28 Dec 2026 01:15:00 -0800
Message-Id: <20261228091500.3659995-1-zijun.hu@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CANNYZj8Rn-xeqTSpT1UVw13DkV-cQc5VMYpuG+-=cNVsUBdSEg@mail.gmail.com>
References: <CANNYZj8Rn-xeqTSpT1UVw13DkV-cQc5VMYpuG+-=cNVsUBdSEg@mail.gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: W7VZWKyEMkLG9cciEwWOSPw4Ag8-ClTj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNSBTYWx0ZWRfX61d/VKVaPt5H
 48dpxT8BqiBwIXARxGKV9hNtkmiUFzVH+e84gwEABG/UKfs8t9JSlmRnzRguF8TOe33sT9fZ64J
 uoi4Rjjv/YHspsOQwFuSsc3jiLqynVCwkpyY0UMVFWU7rMsL+H4azXb230V70HOzUe+EdzxQ6KM
 f7QUrfgIBe6tFkcS9mDwWyGaxNnfkzSzcDAovKb+4byBdajcF+djBXOn0IBa7vl6Cz/WUYUJjGn
 +fuPgUytA8PJqv+/s7UOSiFg7UMeWGi+ABMKs24tgrywHoyGbezyv13PrH3+V69cHfofsXCHrVY
 xvm8XJhooNv0rrWZOYuQO6p3bE3i0vRokYrHaSrSF4gSd8qx0Dz6m2LZRkz+IyDB3RbwNgUCjWh
 Jl875bexOLbr4eWPS1t34Zy51bC1icHZY/x2PM++MKdR1OOLDzLY5KG0ZahDEdOFzjvfNCfDJF1
 14YVWzV5G6TEcUni25g==
X-Proofpoint-GUID: W7VZWKyEMkLG9cciEwWOSPw4Ag8-ClTj
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b322899 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=_ydmDbplm0U76HVqZXEA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNSBTYWx0ZWRfX8OstWYIa2ZvB
 ee1wJ+/w6MtxqIVHw5BORE0sYW3pELGAeOQctfQCgP0+sxrL3iOU56caeM07pj9xG7KH7vLvpcE
 imfhXIsrdNULphWJayobycpcRlZaE9Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280035
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:15:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253740
Content-Type: text/plain; charset="utf-8"

Hi Alex,

On Fri, 25 Dec 2026 at 20:04, Alexander Kanavin <alex.kanavin@gmail.com> wrote:
> ... for the purposes
> of your CI, you can carry backports in your private (or BSP) layer until
> bluez makes a new upstream release (which they do regularly).

Thanks for the explanation. That makes sense, we'll wait for the
next BlueZ release.

Regards,
Zijun
