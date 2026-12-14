Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77660.1797261966918678526
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:26:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=SHAbWDrY;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=X4dOEWD8;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk80D3114128
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=qtNS0tDbEQlFakWdzDdCfGFjw0ed4G5hkRN
	oarp8OdQ=; b=SHAbWDrYZzYrtnSyxGCxtIXWGiLTUbOMsYMn3sNMuSRpGd9ctvh
	RIiApBISWHfOP+LOkdELGfxyP8ZngXx0y5o3/dIVvlq3tnrcpBRvCeNYb7KgBdFs
	Kmn1wcgSR3/iQM9qETVom+lrOBILbFtzOvBUldeh3m7lkZhHC63At3kFp1KBKY4w
	pDNgAlymNxpexEpb15Sasa/Rf3dQiRNQscV9FFg9ysCgB1rrpIjscBfkvs7HFxe5
	i5Bte4XVUZUqC8z+x1wT0CUnajeWZkK42B6P1xg+tQ+Tg2QeJagNVaQfD/x4Lahx
	acgbNRzTneHTY6jOmn0rmp3AY1hVT2yxLTA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgkqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:05 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0e774882so2635580241.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261965; x=1797866765; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qtNS0tDbEQlFakWdzDdCfGFjw0ed4G5hkRNoarp8OdQ=;
        b=X4dOEWD8fmgbNNzdSZcHE2hiLkan0LOHOVNsgMJ97B+/8p2Xrra/XX/a+/67zwAZun
         exsejzZbIL74HsNX3Vkf9o/6DG0HSeknd8+Ksnywy6dSUl33jY/ehw79GcYJi3alsmEg
         pqnv6nNqx/RJ/abO8PqtAPNFN0oog03RFYiuv6pA3XTV26JrcFTusICKmsrCDwL4AG9n
         p68wIevYb2lsLlLRS+ZhvfqsjBuWjJWzR6ytO3cE+Kma35npN9TNv7pn3cJZHOIYlqSS
         oO3gCQlMbRQ7n6KMJ4bZsi/Wo318VqlmkZJeoxxwwQjyG9uA/zZcnUqln7FjxIii8J0L
         FmwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261965; x=1797866765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtNS0tDbEQlFakWdzDdCfGFjw0ed4G5hkRNoarp8OdQ=;
        b=hU8av4kok4jhZx8SA8Rd2RGHdayfVeDu/HwtOr5NChbO5UV8KluQiGNaGfaULAeJd8
         c/526+eDmLQV5grXcVEdntvA0gsO8jexQmAhW5kfXSpjXxKNpcq+DVuiDAPT1QS17c8t
         mE25lLzlsjvVJH3+H4Bi7kshclpZfp6BaDzK0mxvgoTIc0fwrfIQ/Ika2yDeSYz8cRtB
         hlQrXK6DN88eAYib88lZn3V0nKgvcwbvo/a1PIEQs2O/XY1nsiVR64DbK5FvWHIgywz4
         O0KLYvEt2rs59WTvuHC4dyjSqWYLahbyr8C6riYdtN9s5GS3ucPQWtGuBOYwsseoW2AY
         ZvWg==
X-Gm-Message-State: AB4q+uEBWKrnQixvd+rH9bdSamexB7dHR57A60sP7Sxc+C+a8zpWnCyP
	vKhfCUQULrW2GQAC7A+15rIxTqgrCUxg7t6bsO9CwtYKTRj8nRNFniy4SbMM6OIyzxyw1beX8Xl
	UYFxGpVSaM0fVncddqcDz4YwFlNxrWJ+yK/W7JcFby8JQWwQCC/GN6FETNAUCgnBdt4+YEaNP49
	9lM8sNpdi+OwkWtbMTzNaB
X-Gm-Gg: AZFdTZcecbTr30DU2qwxayqtCA8lb+Fwe/XWM1O0xgWxXetuLa1LM65U+zW4vcPBxR2
	sO90jhm8rbqdYw9tFhCvsbtMfZ+SVMCqumw4q93kWdgD3LD4gN3UPJyVT977ZWpY4X8W0oMlddS
	uiTjOp9vs0ARBpFq44uG5kPtGMT62wWEX4m6CsOCA8LlVmHdMG9UgM/gcZzU6olvfYiCm3ZQiF3
	CJ+6xx9Q0qZqPPnUBEix4G7RMuzeA/SrBHmYJgth2Tc9dCWaUCuhQdFaEKDzmYhiegzWK/YKrvQ
	KJGV5XZysUgBgfvQCUGj9l6D4yABSmeeHSwa9/4SLBTvFNf1uqimT+wNVH9yhyVvUV7b8vc6/lS
	T22jcfqSZc6Y2u7bVeVeL/ymErCBZYemD1swLfYwrvYcOpVZ7uRTa8Td+S+yPlNk7NMGWZbk6
X-Received: by 2002:a05:6102:644e:b0:7db:dd6:36d7 with SMTP id ada2fe7eead31-7db88d1fb71mr4086080137.23.1797261965109;
        Mon, 14 Dec 2026 07:26:05 -0800 (PST)
X-Received: by 2002:a05:6102:644e:b0:7db:dd6:36d7 with SMTP id ada2fe7eead31-7db88d1fb71mr4086061137.23.1797261964551;
        Mon, 14 Dec 2026 07:26:04 -0800 (PST)
Received: from toster.lan ([185.228.162.89])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm10975627f8f.27.2026.12.14.07.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:26:03 -0800 (PST)
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>,
        Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Subject: [wrynose][PATCH 1/5] checklayer: Improve debug output
Date: Mon, 14 Dec 2026 15:25:56 +0000
Message-ID: <20261214152600.2536-1-jose.quaresma@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: BISAq6WjCApUmPMNrwt3UiaRjiGVP4u5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX5wI8kknFiiRh
 Zu6aEmjW8FydHoDycSF3XCcNfltFVOPVLBDarstubA81zow9Ak+BB/BR7Db8LBWWhhuuummpp/i
 j6OIml/jwiLcstDKQOexUF7t7fOibK17llKzFnAiT1sjEHVc/ZvL5ttN+y3j8vuSOp4WN7kspm1
 aD+djj3MeZ5DBRgek5yjVvzOYGKk63xHWgIMZ1V1G3gVfvdC7HNFTo27H4wkX3QsI1alnJwmeDQ
 sw+7GGAEhq2V4StDSfJlVGd4OlWxyd3w6IymgFsDZdy64OGO/99FfLGlJumJjlvoSHWuZyTaRz9
 80Fir7RTfZCXf8HYc5+r959Z7K0vXT5QjeZoARKKtnzpihOQmc2pZ+7mDYA1DGsKgc+yuDIAJEi
 u0c1FcbkFVS5qs8J1jltBJ3Lt37M3a/3kXNLry5lWtGUn92kBcIAwW81Uy8rAA0gMYspZvPtaHe
 wO7dpsUQc7I70BCccQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX4FeAyX3IpC9B
 jbGfOGjLLwqKQGEmm2S+Im4u9LYQzGjyYuIuqXvAm58ezj0iDI2bbaGNk1IjXQ//sC2a/asmyio
 vnhCesxcxmzzGK5t/MznHC8K0xLQEF8=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b200a8d cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=lcQ8hDyUdvDxvO85RFQ6JQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=ag1SF4gXAAAA:8
 a=EUspDBNiAAAA:8 a=EPGeQEHa4kSpGNn_6JcA:9 a=o1xkdb1NAhiiM49bd1HK:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-ORIG-GUID: BISAq6WjCApUmPMNrwt3UiaRjiGVP4u5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140061
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:26:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252841
Content-Type: text/plain; charset="utf-8"

From: Richard Purdie <richard.purdie@linuxfoundation.org>

When tasks don't match, the printdiff output alone can be misleading about
which tasks didn't match. Print the mismatches explicitly to aid debugging.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit a2e37fab7c7f8aac4a5b1bcfb696a3fe263326bc)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
---
 scripts/lib/checklayer/__init__.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/scripts/lib/checklayer/__init__.py b/scripts/lib/checklayer/__init__.py
index 274dc7578f..aa19a8e2ae 100644
--- a/scripts/lib/checklayer/__init__.py
+++ b/scripts/lib/checklayer/__init__.py
@@ -422,6 +422,9 @@ def compare_signatures(old_sigs, curr_sigs):
     if not sig_diff:
         return None
 
+    for task in sig_diff:
+        print("%s changed %s -> %s" % (task, sig_diff[task][0], sig_diff[task][1]))
+
     # Beware, depgraph uses task=<pn>.<taskname> whereas get_signatures()
     # uses <pn>:<taskname>. Need to convert sometimes. The output follows
     # the convention from get_signatures() because that seems closer to
-- 
2.56.1

