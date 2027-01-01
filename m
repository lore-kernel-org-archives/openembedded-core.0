Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21.1798785600419634794
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 22:40:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=YsTcAIsQ;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=dI5RM9Eg;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: viswanath.kraleti@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7013725W2997135
	for <openembedded-core@lists.openembedded.org>; Fri, 1 Jan 2027 06:39:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=mDXV2mMmzq3BbUq4VP5hOfPQHHOZ9axVwqQ
	NpeWDJ/E=; b=YsTcAIsQ7iq2fjolggWVhUaBOxrxWFaICMgFgeCIz6igqUF8+Pi
	qa26EqkXBMpOca0z+BIlNL3MbP6k2gIUyABFDI5JNquJ0qATMl4ECJ2hd1HMedCd
	ez/2N4wal8XiFZH1WM/qT7SNV2xr3R3Bt7bq1Vhegq5veclBVEi77pZSjVDJq0jD
	pzCaOO/fMInUaq/MKpEFX9O9IOqdSYUcJLNQPpB0aXt6YZtt5XdWLtoMxGH7ut9i
	PrkgtJxm0AyHZ9gu89THyJvtYWT3v+PKSXTXts/WBsAqov6cR2OunGIj7UE0WT9k
	7K6ht4DDwW3L0lZTubqkd0GtF4Ww3i4MTfQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwpkf1ws6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 06:39:59 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso5910312a91.2
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 22:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798785598; x=1799390398; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDXV2mMmzq3BbUq4VP5hOfPQHHOZ9axVwqQNpeWDJ/E=;
        b=dI5RM9EgNVFawjyIztkrhTeaT/KkL7s/adW5M4RGyNUbzfC6dLdFX8DJPLyd0ZK4nS
         edkI/5bfPWFVs8iGugUvcF6JNMdnuLl0wKqjAoMQJfKPxukd0LTBjPA+ulWBaRxddPtw
         lVJxzwPt/gs2cFRMJcA98FV2u0eQmd/rqMTiziYPpbjxEKEqG9yzviM3U2C61fAmvLr5
         oV3AVzjfca9DEXlYzeojY42JMu3k/WbYLMcD81BWAuNVP4PlLSPuK2LAcTRzNw88QO/J
         d3vi91SX6DI166Djz0kCtzikOfjncHSeyzeijleSTtwjaiK1Ar7e46vmUY+V3OH2FRd0
         gFDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798785598; x=1799390398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDXV2mMmzq3BbUq4VP5hOfPQHHOZ9axVwqQNpeWDJ/E=;
        b=YwecrwZBnzXABIMYg7KKklLlIFJtRx9Ch6ml4mBmIjcq7dwa05lzik7w1iA7k7Me6X
         yDFy/FSokdeWI31CBDXa9DxwWRJlnkClYzOK/ihS9znaBxheqVqWxqChakq+rVw3iMug
         fljF4Y4cMRbNexGqeVKetyb0zCiyBqhLKVX0xnHaHl34AGvYwydFMC7a89B2w/8HnsmB
         A/QfGzDjSXnQQf/oWacBop9ckJ2q2Yzy13FIbneBm/p7JXmJbts5WJDXuflcl9m2O7c+
         Q/WYA7nMzOPVNb4wUTxpXd+yKE5D3rmf8W6uIn346FH+HUQ1TY12+G8AxdRTyw3OCLOD
         Kryw==
X-Gm-Message-State: AB4q+uExj+0ooY+FIJ8vApJK6wm2L1PMQAM06cG4e1US7b979VBtsI9F
	A64ErmAhU6pmRx27AXVVsBKvhu1lmeWik2YA4Elc+7wRxrEIBsyBn2nkEzqkUnLIcOUDwEzxO5z
	Ppt0HszCNFomKyG2fxeG56AS63QLKRGo8+Cu8vYMjvRIBoNF7jTmweeYps2Zp94aUWQF7AGhAVF
	loUtgQ4SOS9OufOSM=
X-Gm-Gg: AZFdTZe0wuo3/2rL0fzqYO0KhTdm50bT5OcoK1+s4RmtTajfJ32yR0v+IQ4OlG+1tBX
	uoqHwKermxxQAuXKX+Pl31ZHdAWUH7aQC9YBFljEvhgvYY20XYRumSHWSJ7mmVDFi6uL0xQyx5U
	li62EdQkEOtWocAjCVPyKZhQLrtWmqMMxThWSTt5UjuwIIWOT0Q59vy7AL1oeE7fxLAo09i/5WM
	LsfD5Mh7B3nEj/S+QFlskfsvJOLDqEGD0UoRD/JzregQxEylkHfqZOfnGOhSctcO9h+f3lNY3xG
	vmeo53uC86CVt9Mz8Nptg0HqPKmsYDkhIhr1RDYFeGA2Ku/noB8KVEwE0zz2vrMCL1NLUx/mnra
	T2lHC9d8kBv+y3pnW8zByvXbT/FfKY+jT4WF1pQp2uMaOz7jJCnqS+AX+Jg3sh2ZiZI+VedPmX3
	kBZZKjhUzOw2Nn8ssTEZyi2qz4IJWH9DgaoMjRqWl5NnhihHZn8Gii8Mo=
X-Received: by 2002:a17:90a:281:b0:3bb:f0e9:7b70 with SMTP id 98e67ed59e1d1-3bbf0e97f6amr15054483a91.25.1798785598097;
        Thu, 31 Dec 2026 22:39:58 -0800 (PST)
X-Received: by 2002:a17:90a:281:b0:3bb:f0e9:7b70 with SMTP id 98e67ed59e1d1-3bbf0e97f6amr15054477a91.25.1798785597611;
        Thu, 31 Dec 2026 22:39:57 -0800 (PST)
Received: from hyd-e160-a52-10.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm59650901a91.3.2026.12.31.22.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:39:57 -0800 (PST)
From: Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>, Bruce Ashfield <bruce.ashfield@gmail.com>,
        Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
Subject: [OE-core][PATCH] kernel.bbclass: accept ~rc in PV for release candidates
Date: Fri,  1 Jan 2027 12:09:50 +0530
Message-ID: <20270101063951.2723244-1-viswanath.kraleti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Sm2nUlD7bh6i1TeEAQU6qg0mVrlg8nPG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAyNiBTYWx0ZWRfX/px5E6bYTiPi
 /2NuRJ2PaAjJBkeZcCC6GJbMRLcj8tG8dhLcX0SLTWkBnlFWdS8HKaR7jOjPSSOirVGDzW8prl/
 orD4kNGw1LKl3qWHuDrTtg31DMHTLF0tWGhYWZn1BWLAZOUXt3bO+jkNdbD1n+DYN3HHIp3j9R9
 aeYmMYeToeGdld21iThdAe09j6AIK4OrMXco2fUxLP+w6SSYBtkoaKuoIXVAkQE3538Sz8mH59J
 g1FaNjKuUe5Z+05sgr1kQLLsY19vSfWjGC6rPS6JHghTQF7KJb7FYPlpiMRJ+bnjneu2Iti3EmF
 l9Il63KfJcNuK4jcXGYCGdldRwWESBlXtNOBKf9l4WfkmTiBSFZMhlKrHZagxZ90XRIt9TXvEBk
 YC+okgkkjrNGyjrFvXMZONtDTQCK5xb9Qyl08GOeO/Y/YNRi0mvGbuU1nLjvQhEwSsZ4ngFWi9h
 YuaElWHVvHX5iL82Vgg==
X-Authority-Analysis: v=2.4 cv=Nc5zRGD4 c=1 sm=1 tr=0 ts=6b374a3f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=g4xWmOgs_2LpSWhlapUA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: Sm2nUlD7bh6i1TeEAQU6qg0mVrlg8nPG
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAyNiBTYWx0ZWRfXwmnaC1qHQmGt
 OX1y7Rlt3KCuIS3Ex8r+dNIXvAOx9JNZ6pI5ju/EbaIoVkKANtuM9eA07+mE2sm+lEKaVedKPXP
 99MLjO3Hu8OwQlJ67j85WbPNdPQfmBY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701010026
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 06:40:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253906
Content-Type: text/plain; charset="utf-8"

do_kernel_version_sanity_check requires PV to contain the version from
the kernel Makefile, including EXTRAVERSION. For a release candidate
that is e.g. "7.4-rc6", but bitbake orders "7.4-rc6" after "7.4", so
moving from the last release candidate to the release looks like a
downgrade to buildhistory and package feeds.

Recipes can use "7.4~rc6" instead, which sorts before "7.4", but then
the check fails and they have to set KERNEL_VERSION_SANITY_SKIP. Accept
"~rc" in PV wherever EXTRAVERSION starts with "-rc", so the check keeps
working for them.

Signed-off-by: Viswanath Kraleti <viswanath.kraleti@oss.qualcomm.com>
---
 meta/classes-recipe/kernel.bbclass | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 28a595a973..b15e6b0dde 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -511,7 +511,8 @@ do_kernel_version_sanity_check() {
 		fi
 	fi
 	vers="${vers}${EXTRAVERSION}"
-	reg="${reg}${EXTRAVERSION}"
+	# Accept "~rcN" in PV for "-rcN", as "~" sorts release candidates first
+	reg="${reg}$(echo "${EXTRAVERSION}" | sed 's/^-rc/[-~]rc/')"
 
 	if [ -z `echo ${PV} | grep -E "${reg}"` ]; then
 		bbfatal "Package Version (${PV}) does not match of kernel being built (${vers}). Please update the PV variable to match the kernel source or set KERNEL_VERSION_SANITY_SKIP = True in your recipe."
