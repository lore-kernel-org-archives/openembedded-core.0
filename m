Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.591.1796444309684638755
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 20:18:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=RgNWgLqA;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=SnIdS8CH;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B54C2aq184149
	for <openembedded-core@lists.openembedded.org>; Sat, 5 Dec 2026 04:18:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=fa86K0MGyqnYinJC5iyWjffUHZxfgYnG883
	FuR17GvM=; b=RgNWgLqA8hiizLxglJO/0kogmJEMNpqKHizW957/58iuC6zcg5A
	FdMEGiJGKIrz9MEXNToBLs1vE2MGwAUbnpQlI210FZkSm2y4KVC5KU1gUe+9aI+z
	Bfe/lhtOkPOG+1Uz7/DOVVTVw8qO39CfbQqZc4C4AAjjcOkUXR7EkgfOhJhXrVer
	trTHZ/CKLCj1pS8EdeeJHOn1GYS50dW5cg0uc3rs63mRQTDw++ZX9x3hpyFqnLF0
	Qwbgv7lwCE6Xm0ryFebFibiXyZuD1SkJYIFB8f9zxFcPzEdMZeaHVKkVlFCaGKqH
	V7bXM9irtoYaP/Sb79XvEbFM87djH8PQkKw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbce00gd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 04:18:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so2432007a91.2
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 20:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796444308; x=1797049108; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fa86K0MGyqnYinJC5iyWjffUHZxfgYnG883FuR17GvM=;
        b=SnIdS8CHW8Hx0aDmvEr9q9uOulKMd4pmvJ6gTQAU+vPYqpDsK0S3PdDxecFDFwvfg8
         akAzW+yy+iWG2HtWNQBcoqpj5ASDIYSG6EWItv0EKc1TxC9iZL/tWWx4yQYo8YbIObi0
         tB6+zrBtXU2q7GoZ4/Nm1GIYM+ks+sSIW57FcaPiSLQrVsa2yRnidK0VVYjgctJRD/Vn
         9q/jlXin2RqApMy6m7Hdg1aC3bc9a3ELZ0gMkG7B4czkpng8Dqs1+HukXBUC93eOONBh
         J1O4BJolWPCR8u7mJEtPEZ1iGjEXXoJj7bYoWkzNOwdLZWs6rwj/3HATKOmtQJ4gY1Kj
         H07w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796444308; x=1797049108;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fa86K0MGyqnYinJC5iyWjffUHZxfgYnG883FuR17GvM=;
        b=PaGL3RWwVQh77WzFZ/SjITOIVEM1ZaYmU5eRjdZi/ozYda+0bE8aKX8Fnlwqj2NkSW
         WZH4QoLTm8r21bXLi6M8wCw0AK5BvTlRlB7cM0LiBYWNCZ2hVl0nFm35wYTgm2LRF0rb
         mxQBPo8Nvy/doRdhio74F5mndsYBZMog6JN8SPGmfTbjI5bhFmoy1yOqIwYEXJq54r7v
         7TDcrJ/LVh1V2Vnjsc5PPejMGIhhExwtsJ+guvNyrx6kx2HtHJPf5fa5ukHw5rnp55vF
         JZPES1qjBB2M9iLrj1OqmzmGXjUxxKZSsj91Lntkcx3wLZjQ633T7pFgkKnB6OT+pENF
         4zVQ==
X-Gm-Message-State: AB4q+uGCtUP3Tz/Qun1DzuihtfDTO/R4K2T2pglDeme0bVOpHeNTa1Fi
	XZ1hrzJEwmdZ0REFMS6Tepopm/80llTF9lQPWgp+o6GpvEpOWoPLK4OfrNyqImV+kLUwTjf2hIU
	BvqlcWjGXtK65yGtgNAiNrhFufQPvgo7TuF6X9fOMA9g0zEkCsAsBRmJG33W97CRNGT9ScWeyQ/
	uN61FC/c1+kMkcXsI=
X-Gm-Gg: AZFdTZcmsb40FtvOldH7YNT3fcn1blg1N7B+KmhthJvomXMTf9rjK5JHvOAmAMalboB
	cCNZjPoiz4M3tVHuIk1wb7NLGri5ry85yRBzv0wJvOX6ZXEkeV69NPV/D2CkGZmnXVTrCM9qK+c
	PndB5jXT8El++5Mo28pUoCbw8/Tehm9hA4xupsw88/v6iRcyVtYY1TdA+J8xjhdIiI9QhoHJn1R
	nSur4lEz5fWcysswPrrXW3mRKbsvUySci5fjMmpXpgipPsQ5ETIY6uQQWhHOe63gSNSgY9DEAYr
	/PLhXemTWY/LZkQNBy5/A0hJZ4UySK6O3rAWMNxdXq152DKaim42EjlE2ixqO7YQUUZyToDooQl
	uCZ4KLtIlFJbMcmApmmDnnO80P90uMIF5X/kYtzKSxA8QGny8C6Ro6aI19XdGDOS4IcvlaHtPoo
	QuXUHv4dQzkUVxHpnQcpdRj9pknTYJLqZDLHxQE+XcbrO2wvJ1A1tqGV8SfyztaQf6PjAqpHjFC
	bn40fzmgRG6Z3QR
X-Received: by 2002:a17:90b:4f42:b0:3b5:dd3e:91d4 with SMTP id 98e67ed59e1d1-3b5e0656d0amr3461748a91.30.1796444308057;
        Fri, 04 Dec 2026 20:18:28 -0800 (PST)
X-Received: by 2002:a17:90b:4f42:b0:3b5:dd3e:91d4 with SMTP id 98e67ed59e1d1-3b5e0656d0amr3461734a91.30.1796444307416;
        Fri, 04 Dec 2026 20:18:27 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d47c4fsm12850416a91.8.2026.12.04.20.18.26
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 20:18:27 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] insane: fix the layer override of the OE-Core metadata checks
Date: Sat,  5 Dec 2026 04:18:04 +0000
Message-ID: <20261205041804.4107836-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxNiBTYWx0ZWRfX+WmQzumcYVkU
 sCRfcCI2e+qEiPaq4eHFV9i0BRd2aUGX/XN3n7JP3s2unJhlIP7nDdjoDDyQ4GMqEeXFyHox7Uh
 FQui9RyZm60SD3iBW31SGhCf0CiJjVg=
X-Proofpoint-ORIG-GUID: IXtsbxfbtE_NaR5NUWSGmCyiDq6ORlAi
X-Authority-Analysis: v=2.4 cv=JYcpPkKV c=1 sm=1 tr=0 ts=6b139094 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=WwAXShesPKM5VTr1iqMA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: IXtsbxfbtE_NaR5NUWSGmCyiDq6ORlAi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxNiBTYWx0ZWRfXzz+uISp5dSzd
 GNPvNMu0XZ+QN377CsHNhb/tzQ+I4VJODfgIPtrciZXlGYHdbzkABf9UHrMQrnoIE51Ukf26sFC
 jvCzQCyQo7wJQ5Yi0d1NMA0P++lwf9o1AUx93nlvof74+nf1CKGbYcrOJbsVhvmcTW22tToe5/J
 K0PajVKIfImOTrrjpa8qiMyJJPpqS5FTM31NykKxriFUlD1mStSTQyxcQYy2GX53ghQTv/q83Yk
 x4mggmpJ+R29laaQz754WEeZICURG1qw8Qi3LpKJSas4VJH6bO2BErRzMk8JVGmp8k+w9tbWzOF
 qVY7+xNnrwpWFz/s+X/aVelKTxU0HFyuBDN8eNvqv5vz29Gmo10Q+Efg8T6rZ9VZbgtpo6ZaoNZ
 2IAPI/Dhqew8b6r10CRmydU30IW8RUrDWRMfocaW9QTevQhDVyKrDpExkhJMwkVjAm3B8AGB1VS
 igNRnFnRPQ4NhJauDxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 adultscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050016
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 04:18:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252111
Content-Type: text/plain; charset="utf-8"

OE-Core's layer is named oe-core since the move to the new layer format,
so its recipes get the layer-oe-core override and
WARN_QA:append:layer-core no longer applies to them. Their
missing-metadata and missing-maintainer issues have only been logged as
notes since; use the new override name so they warn again.

Fixes: b45a643af881 ("core: Migrate to new layer format")
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
---
 meta/classes-global/insane.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/insane.bbclass
index 4e8774719b..fc349083c4 100644
--- a/meta/classes-global/insane.bbclass
+++ b/meta/classes-global/insane.bbclass
@@ -47,7 +47,7 @@ ERROR_QA ?= "\
 
 # Add usrmerge QA check based on distro feature
 ERROR_QA:append = " ${@bb.utils.filter('DISTRO_FEATURES', 'usrmerge', d)}"
-WARN_QA:append:layer-core = " missing-metadata missing-maintainer"
+WARN_QA:append:layer-oe-core = " missing-metadata missing-maintainer"
 
 FAKEROOT_QA = "host-user-contaminated"
 FAKEROOT_QA[doc] = "QA tests which need to run under fakeroot. If any \
-- 
2.43.0

