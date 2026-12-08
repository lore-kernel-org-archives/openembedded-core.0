Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2371.1796767663914427070
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 14:07:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Gk4STnbH;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=gLowUinw;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkEJf3868423
	for <openembedded-core@lists.openembedded.org>; Tue, 8 Dec 2026 22:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UYm9ZHzn/pbuQiBdrQ3jMhKSUq2jY0D/js8
	iWotx8e8=; b=Gk4STnbHpVM32SuEqtHG/un4pHEBMspvU0LUDsBxECrklbRuKA7
	F/iMEXOs3vwO0z7QHStrD7X3l+FX286V90dXn4xS9PL6Z7mQ+RcOtaQUmPbRgh5X
	0v7ZQOUaVr/gsC5cF0Vd3alPsa2cvpZ6lMTmTTKt6Xyzbd3ByL795uKZ8ficKf17
	0He1nUXJPeUMMcB2jSvcNVDiIvFHv5JsnKjpAuaz7BLh9mIzjoHd5Y1ZZDvzLOMo
	J7SXdikX6H5wPPPJelrLY7HqAaN+MX/YvtPO+KYOcckJfIUOVFBnGb6fZhvkhJ/G
	yWzdj8XElJtW4h0Yei/lgbn+CoxIwy7MTRQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh18n5s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:07:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20dc236b7so2757285ad.1
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 14:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796767662; x=1797372462; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UYm9ZHzn/pbuQiBdrQ3jMhKSUq2jY0D/js8iWotx8e8=;
        b=gLowUinw5Kr3+uzjcCp2YERNLd11umjvJ5vZmYiO/OnLRKvdS2tbCmpgQ5nkx8eXSR
         egjE/4XmoTR8ttgsdMMyGJ1J6+R4V8x5SwWkzLSSVV5u564i/nyR0UVHZv33UVSdtrOg
         kF9mvMd5jhX9OoVkWikM2MA+yeJu/y9wxKzo2NaPqVRHJcoBWoQRnnERtEijcmSCIPVI
         Hrf3ieWX+YypVChpjaq1rENAvCOWHEVRifmZ3noKl1hKWbFfrpuBWEAu2W4mGx8fKGrT
         nkamo4yHUH8KKxbXjf1gnRLqnrQfbivyCqZW1xSRlUAp14HCJb/DqQd05WyPLYYU8rv5
         XN/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796767662; x=1797372462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYm9ZHzn/pbuQiBdrQ3jMhKSUq2jY0D/js8iWotx8e8=;
        b=OjZ08Y0DA2tZMKZomWAjUomilvLmVw452GrSH+/41lTgR/C9Q+D91PnzpGaqFDnRL7
         RNFArd6zSeqkAnfGgusZgUDZ8ZQdI2jc932IYvx7xrbnoy2E8f2QlOh+r9IffBKqhXwK
         C2PAkp8jHoqwQ/rtvBrLxDvv2S4JcU6m7XYqjt8b63ZfhvuOVhgeMudtrUsLjxogZAnr
         +0ILKsm3wH9Wqdm/0b/3wZXkV4kEIMwy9dNC5+GoDif+7LkdWgDNl4Ci0rK5NuzzX5Gh
         PbhXFNoDwUNKZl2UCa5kE8VLorb/XjZIDPs1VnHA4at39cpOFflWnkkcDpLlhKetCz+L
         qbeA==
X-Gm-Message-State: AB4q+uGEiie/CsMuNB2y1MTyXO9Vg5Uj2uts1fypAviq5CZB7FgbBx9J
	nSMFYclyYl6k03LIAVSa7mzkGIatvqdhXH8IqrmlBtoa5pPP+bgFqs2JY37Jp+rSrooc6AXEwz7
	hBz731GNgRznSg2UqoyedEyiEjRoN5SbamUWb0T113Igu8+E7zMX/fsnD8QKrburPGFeGtZkz//
	SxgfqSJt8tESfRGdw=
X-Gm-Gg: AZFdTZfkU34KLpZAiQ+jmud+JakejII9QUxrwb7N+kgy8jx032S60zpSnNMc13MMSRr
	Us5SHHSxCP2iFbb1kA0U+KMuwx9uHeUBSjn+oQGmovP2mBnthaFL28b5Kq4ml2CnN9fJSCENcZc
	ni7DEl+5i2Xqz7xHMnUYqzo/Qgml33oblHxKkH8XLSWDpRW52V7rS7l44s4hm4jVKxwGwipo5ZF
	32aaJ2i1RZe22/dcU2+x3b6YdK9UI+ftCATUAzwuQ9fq9OLezsiKnRUbp/+b8AR9IRgElwiDKN7
	ghjepUApFrnDb0oOoKgXX4m66LHX/3yS/5jl5OKmMLkh1tmaW5XIrSFFJCLwFO4fdySpSpqu99Y
	3p/X7p1Q13iioI4XVtaUckaZact2sPqGTMXMH5yXjvU4KMN6jera/WcIRPlQ+4gmVx3svhdPbBt
	6dt4gY0IBjiRI92sdoQIVvXxYU27tm53mnNAx9FvYDPSKTaE//JJVbnQ+PV94XYwkmDbTw1xYHE
	/m+oq97zyhhBbw=
X-Received: by 2002:a17:902:ea10:b0:2e2:e3aa:7a35 with SMTP id d9443c01a7336-2f42c5487c4mr6308955ad.36.1796767661746;
        Tue, 08 Dec 2026 14:07:41 -0800 (PST)
X-Received: by 2002:a17:902:ea10:b0:2e2:e3aa:7a35 with SMTP id d9443c01a7336-2f42c5487c4mr6308705ad.36.1796767661172;
        Tue, 08 Dec 2026 14:07:41 -0800 (PST)
Received: from ip-172-31-25-255.us-west-2.compute.internal (ec2-35-83-207-173.us-west-2.compute.amazonaws.com. [35.83.207.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c26b4c5sm3036495ad.0.2026.12.08.14.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:07:40 -0800 (PST)
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [PATCH 0/4] oe-selftest: uki: check the UKI contents without booting it
Date: Tue,  8 Dec 2026 22:07:26 +0000
Message-ID: <20261208220730.536438-1-ricardo.salveti@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: NLmRprZzkrNV-s0n3FHhJ9cetWcmnz_S
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b187fae cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=P2/bgbqRawb6I1+7fxbs5g==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=tKaQPWXMAGzDsQCkMpAA:9
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX4EAvaQlA2nCr
 9Bg4XuuTaBURS6vt7LxqfLVm3teb4zHwnbnaN8/5HlxHUMJJoeipH1Ut89A7RvFCYPIfEHY+j6/
 UjuEEW3gql/UZ7IPWbxdtXDeImJUNTm600TwkAhr+V/6KE7xJ+MHAXV5g6FPIJTuzLxYUE5bWeR
 r6b0sow8uSeWX1C/JepUwO5qBKmtWsesKySk3izo8WxJXXk8KVE9V2IpSXxyrsAUneiFZ1pZwLK
 YK9IfOgEoWVxOElu9+J+A3Dh0935zb77VyYM393ayAHo/GUFFLBcEvmrHULWivlPo3dTO+ndKQS
 M2HrApfvUL4GbNIjIxiYWsMqtzuuCjXGABG99nsZWD2F/4nSn4UBV1cgeJ2OYsG6fKPa/dGit6V
 3jkMjmzc5ZPgX59/+38AmN2tjXZ2koqSZq6Pqz+zGeeXwXuRWzdGQ2b3ZKs8adaHFm8zm/B2F+c
 0ddE6exhUuzfSy8pJPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX3pzFQbPyNfRB
 0Y3me+K6ynGoIhJx5dbLkHgzg3FrupMeTXX2RLMa8vbVc4hu7BHzlydAgZj/tGf6f2D5941Y7Pf
 tebOB6HBYToZpgjJlaTdHdAO81DHjis=
X-Proofpoint-GUID: NLmRprZzkrNV-s0n3FHhJ9cetWcmnz_S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080081
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:07:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252309
Content-Type: text/plain; charset="utf-8"

As asked on the UKI_OS_RELEASE patch, these add build-only tests for
uki.bbclass. Each builds the UKI with "bitbake core-image-minimal -c uki"
and reads its sections back with the ukify of the native sysroot
("ukify inspect --json"), so no firmware or qemu is involved.

They cover the three recent uki.bbclass changes (UKI_OS_RELEASE,
UKI_HWIDS, and several devicetrees through --devicetree-auto) and the
other inputs of the class: kernel, initramfs, command line,
INITRAMFS_FSTYPES, KERNEL_VERSION, UKI_CONFIG_FILE, UKIFY_CMD, and its
errors for missing inputs. The secure boot signing (UKI_SB_KEY and
UKI_SB_CERT) is not covered, as it needs sbsign from meta-secure-core.

They run on x86-64 and aarch64 and are not tagged "machine". With a
warm sstate cache the nine tests take about six minutes on qemux86-64.

Ricardo Salveti (4):
  oe-selftest: uki: check the UKI contents without booting it
  oe-selftest: uki: test UKI_DEVICETREE and UKI_HWIDS
  oe-selftest: uki: test the optional inputs and the ukify options
  oe-selftest: uki: test that missing inputs fail the build

 meta/lib/oeqa/selftest/cases/uki.py | 201 +++++++++++++++++++++++++++-
 1 file changed, 200 insertions(+), 1 deletion(-)

-- 
2.43.0

