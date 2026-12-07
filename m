Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1311.1796667459360161264
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 10:17:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=plm4MQsk;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=C6GpPfKp;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: daiane.angolini@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVcKc3645701
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 18:17:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=jakHKhnQ11jS19XCbok04V2YWrUDSjtyGoM
	fy5a7508=; b=plm4MQskWm4FjqCAXZT8uoHEQxrzCUsfQGQ9DJAq8njiRuBxPns
	7Ov+kVtGac5kLTlvSEFK3kDo/4pFTs+2h/mWrW5XO1LjYvmB8Qui6v1ElVbG2cwx
	WQG3jJ+Lq6752xqw7MBFN1po4XGuGonOaRxi722nzxj/AZ+lj8hrI2fTHbpJAXsW
	OajN1V6wA9dyqSwcfff4d1Z48CddZwNk99qkptzRT1az6XZYcKgxQYzJOEZQ7AI8
	CGGmJAcHzPlZrDQ6DCVbzyUA9k7rdzOMG2GG7CQqdT1o0GHfMgSZTD3F3NyXT/fg
	n8I9+y0/cGKt/lwJC1Ud3RdKs7Y8hBR7wMg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf41w7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 18:17:38 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso52572845ad.1
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796667458; x=1797272258; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jakHKhnQ11jS19XCbok04V2YWrUDSjtyGoMfy5a7508=;
        b=C6GpPfKpd+iL3RZ/a7hdaFxI+WuOh5LLRtIiu3UaS2HWxzaEF9Qz0pI8nbA7XcGZf7
         FfGVa9s7d4+CkudzUq6LbrpZ2Z6Ur07eU89u/Fk9KPQp77P4VqNSiCiQ3ApDnOcS3gMI
         JVW92NvR6lZ72KEy/OjrPoRJYBcDtuHKXXeJberGgCycOTcSqItdZPtYyKE5E1oLXCD/
         kLu5D05yon0xGqtSbojjOEW3IxlVJDK+gTdgodQkSjnR9z81d0UJTVfqrmcqs8UjSg//
         xgQF8NR5gZY8IYqua8VTwTQAoaIsN318TRsqThcg0/9GRnpYoxjm9ZCSCOk9b9eLyeoy
         rluw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667458; x=1797272258;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jakHKhnQ11jS19XCbok04V2YWrUDSjtyGoMfy5a7508=;
        b=D3zIu/cfafo1iumRGCWXuD3C9JgoktS1Xu1ac1AkluqStgWLJPht1Tt85b3aTs2bP+
         b/FemLMWm2SYiZU89mBJDLcRkrZEYYh6SKh2CyWKeF771dbpFCQ1CLmEkcz3larP+leN
         roRpr8XvnR9V/ehGby7fW8+bnzdlvkIy6Wrf6NaDwBdzf6Syi+XEOQ/ES92gRnaNVXkx
         Sjb7di/ytJpMrH8AhpHqrt2sx/QpPEgc8F7F43PfFxddWzATy4Tmqa+YRx9nPvWE4LgG
         VWHvuLweuEDbmq0hib8eBVo2GTZRztQXodSQrV6JEXCAt4ixE96PYzBlGkG8K3CJDRW0
         JJZA==
X-Gm-Message-State: AB4q+uEtKe4xWIzqUMfVZQenllsgIh+NatgaA2/IXOmqqa8hGXPKxeGu
	TF+jh22JbPxreG47fsF22GHTTIzY0QBzc6sTzUJvPCNpX7EQBBiwymab2onyruE6CAO1FuWVZJu
	lVJ+WA7Rrn1yxu92L9gajT1xFVdTs2rGK5ZmFdpz1BDOXGxg3gcus9Afe90HRTPKATI1npzf9JT
	iL51o7/JACsrc+NnhkKg==
X-Gm-Gg: AZFdTZewAL3IZpTponLfi1JgaJVYyAZoxPytOl3/+rHL20EG2AzIwyiKJ3M8UWJFUAy
	EZlZ1q+RGYfqorYz/pXDXbPXshQTcJ6T87IJzKbwJPXRYgNeVuNkgk4WS+u09vHS/nffaJAE58R
	QICtJHv3a+8EOR+wuNkrO2httS8tTaMWocyoGyFxeul3EQjSMyMmF70VMpUfA7YCkdKGT2bhM41
	DxzjcOCLSvY9yaWzePmFJZ8MQNOM/8zeqAlCf7BKK+xWq4qtyEHK6QTNgQx3yMoDLfCvR91it9P
	M8g6ZKxl32I1zVZvzTjnkgechK9qZFKOXsGLMax4NSGOuFjCXD0FpYJsmN+UDjWP8Sw60oD6E7e
	sAxEXwXhb30dIIiOxk4XAZ9fgu3TfcLXTzUzINysQWOLhxE6EA1WWrMYql6AsEEvGub9PYiRDtV
	50dglo5D/KxYsbOAnIeSbmn9c=
X-Received: by 2002:a17:902:e74e:b0:2dd:ad74:ac1d with SMTP id d9443c01a7336-2f1ba166107mr110291145ad.24.1796667457906;
        Mon, 07 Dec 2026 10:17:37 -0800 (PST)
X-Received: by 2002:a17:902:e74e:b0:2dd:ad74:ac1d with SMTP id d9443c01a7336-2f1ba166107mr110290985ad.24.1796667457452;
        Mon, 07 Dec 2026 10:17:37 -0800 (PST)
Received: from duda.lan ([187.183.48.203])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e40sm53123185ad.23.2026.12.07.10.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:17:36 -0800 (PST)
From: Daiane Angolini <daiane.angolini@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Daiane Angolini <daiane.angolini@oss.qualcomm.com>
Subject: [PATCH v2] meta/conf/fragments/rm-work.conf: add fragment
Date: Mon,  7 Dec 2026 15:17:10 -0300
Message-ID: <20261207181710.4071004-1-daiane.angolini@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: T0qOXxW2pVNJp7uRCTELnLIDFCLCHl5C
X-Proofpoint-GUID: T0qOXxW2pVNJp7uRCTELnLIDFCLCHl5C
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16f842 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=XAuqcxNhqWdpT/c4fHa+Hw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=Q4-j1AaZAAAA:8
 a=EUspDBNiAAAA:8 a=eOFwdvGiUY5CkF_VzuwA:9 a=GvdueXVYPmCkWapjIL-Q:22
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MiBTYWx0ZWRfXy2eBE65qBS5s
 ioE+9LeHA8Di6AwFyD0g0BKq2PfAs+xEl858upPvu2EMfu9UwTpsnx48thGA2TJy7H+DjQke+BM
 81gE3r2qVt13GJDURiS4HnECXa0ICj0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MiBTYWx0ZWRfX2IbZVnxBTnGx
 BFMf3hywjWYyO0L71g6S+QxFESUAHhzHBQ2JTN12YBo8g+IvGlHicu6BOZvnRubDa0xL08fG32X
 thKMQcVR7nNwwJn0G3PELdNJXBwIsJZy3t6zTOyJ3yazJxS5rYJ/2xpzeGU/UoLMFw64hK9iSwp
 NdGAaCzKdPT9eMF2GK0TK75REvB7CN8sjJ4Jm7lwF8/Y3iJUaHbmw18rXYHNUAxEtaRTI43KhZI
 uc4JhtZ+6Mp5phXhYa5uWyNUHoUjGNJXQrQ8rwpNrZbWugZAr5VrIUxHRDVNikV7W4nLhikOUEc
 IAo9zBzXnewf+9Ve16ultLl03Ns8NyfOeJgj6tt91S62wqJs9/eueKcAFo5ByL/Kqj0p3QW1pXy
 7W/daDJiooLW2UhLNk5zA0NHZYFy9nnT40fAdx2kwDwg5glK+Qr0hYJOdTxszW2vwt43Udm70tu
 BKWnmkAxKs0TWBdLlSQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070062
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 18:17:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252220
Content-Type: text/plain; charset="utf-8"

Add a fragment to enable rm_work with bitbake-config-build instead of
adding it to INHERIT in the conf/local.conf.

Tested by enabling and disabling the fragment.

AI-Generated: Uses Claude Code
Signed-off-by: Daiane Angolini <daiane.angolini@oss.qualcomm.com>
---
Changes in v2:
  - Move the fragment from fragments/yocto/ to fragments/, since it is not Yocto specific (same as monitor-disk-space)
  - Link to v1: https://lists.openembedded.org/g/openembedded-core/message/251400

 meta/conf/fragments/rm-work.conf | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 meta/conf/fragments/rm-work.conf

diff --git a/meta/conf/fragments/rm-work.conf b/meta/conf/fragments/rm-work.conf
new file mode 100644
index 0000000000..068223f643
--- /dev/null
+++ b/meta/conf/fragments/rm-work.conf
@@ -0,0 +1,6 @@
+BB_CONF_FRAGMENT_SUMMARY = "Remove recipe work directories after the build to save disk space"
+BB_CONF_FRAGMENT_DESCRIPTION = "Remove the work directory of each recipe once its tasks \
+complete, keeping only the logs in temp, to reduce disk usage. Use RM_WORK_EXCLUDE to keep \
+the work directory of recipes you need to inspect or debug."
+
+INHERIT += "rm_work"
-- 
2.53.0

