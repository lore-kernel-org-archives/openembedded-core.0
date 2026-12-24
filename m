Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11358.1798128012567838960
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 08:00:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=STs5hcGN;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=bcA+atWY;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: zijun.hu@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3la2673218
	for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 16:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GRMh9lWs3sK
	r6RJzuf7cTk9n/4jZDNeffsm9YB83qKs=; b=STs5hcGNZfx1+JZVPsgmPbVV2r3
	f4HNF6WCmRfj6EsZAhvlkc0F71cjuxydaequSBsVMkayyA5ueKW+nWb70FfuGbyv
	bPa9pPf4t4vCdhjtUCSiCVb8bYYakc5ZOQpNHrk59YqZ6gHA9thARRUcTEw+NQKR
	uAK56T7Ugi9JqJ1JM6/ockQ90sFwbdD35Ng3ZK+mz/gBLw9pjQqJl63g1kr5Iife
	yveYYiyeZLuU7rrPyxPREN8ScpcJ97JOuO6AFYx604Jhg91b+IBbn4SQXcLcL5qI
	m+FDxeQgN34NfBYBX1wu0W0dcjANMDjW/7z7ikYfXCnp1PDH7N2muxaFvkw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2k9k8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 16:00:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38ac81c0a84so283709eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 08:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798128010; x=1798732810; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRMh9lWs3sKr6RJzuf7cTk9n/4jZDNeffsm9YB83qKs=;
        b=bcA+atWYQtt01fNappFdNkyGBz67DtID/5PVnXMDhgPgh/Hm53oAm+Vfy5x3bQoqFO
         ljfjP0H7Xi0YmLVboLfwrXzOoW8X8KvoHRxTNeipAJxRPiz/otECXx6p2fv6wwvXYOGJ
         6hAn16HpCpxnZIGan8mzy0BNwRmExBJZdjpFCbjszv1tuDQX9SSl2mE7zG4wAXFaDqI1
         G7ChRDRdh1dLEIuZWeRr7mHxDh/ThHAFmY7Yeuw99Z9uP7PrXAi6HZ/+DcWkf3WQqW7Y
         +reo3XgqwknAJHU+nVvcnkF3hPC9iLMHylLZUo3a/sLT/KaA2NrcJldapbScc7kfsiSj
         RVlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128010; x=1798732810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GRMh9lWs3sKr6RJzuf7cTk9n/4jZDNeffsm9YB83qKs=;
        b=wGcuyE6OWOSqTbp7zSO5U6CT95F0xgY6BK9yjdr6HA16tzVOcrpvRxnWzhdCi3c8NR
         lxSgFpgGZxriLnOPao+0gf3mGDrbPjSatiSryQ0ecH0q08JpRUz/IdkvWKgcVr0duGOQ
         Lf2+qy0pAxTvewYZd0adTD2VfDEW3diJwWtsY/AHMYy3QM+UOox7K5shIZMoOrZVgtIX
         MP/WuNt/xuwgVPojcud1y/d8gqBK5RaqtlDpDeEvJNmhgQ3YPj3zDyf4ZjalRwa5l1Ol
         wb3Nsac3TzfmsoaWrh0Zp8slWaX1HQ9R7Cxhs9zytOcuM8PfKWlVtUZe6Whgn+8ms1da
         IxqA==
X-Gm-Message-State: AB4q+uE2KMuj1sgXZK92brbg6BMHA2CrUk5/ALNxACsO0h5P/wrrcDiO
	E2Ym5rRVTcOzO2POB6E9P2QDpMOfiy80Nsdzl3Z/1cS4qjhNKGWg5aV1rBfM8mcqz2FFFxqmAzj
	XAzeycHugkaKNOaSv70IXHff6+6ZIzISH1LhspX+fUIsT4uA5i+4AKkXfCyP6Pp8dgu0L2LyHXK
	yS80CHGoc=
X-Gm-Gg: AZFdTZf407WFu1bG+/0py2m1oKnAPro+RxUlzy+rZVXGfvPD7UdxpQS/DiV148+VM6J
	T2zD8h/Pi6bP2Qe7k4pc6yyftDpdWskdX/xyJ+AogRtmEIliGCMW6LxkuXs9e81unz8YTHllA4/
	Flh3g62d0Vm01sxez6wMTLjnYXVxQ8jOLeAmLcp2xJK+B8KxHROYbDmG7qLPtEVe8DaoFbmfcsd
	0EHmeOkSZpuaOkDctakIf0hMIRyzMkze/3kyokDJXAG0kUKpVPupolqci8bFAjftyw6dJWUZ887
	o0uIN0DJiWQVeCn+8Stug/FGMDz2TmhQ2xtZv3T8mlppeNUkBCeXkP+R0q5T4XKVuNveblbKf7l
	NXyFBWgCYe37YHFend1pQXjArmSsc5DfWm69QO+thwehjZE05jFXjSrweOoRkmRVd4Xczw7iupH
	WXr0G3E+8IxgsRwBHcYW/U17BaHxaybCM=
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr11318091eec.2.1798128010085;
        Thu, 24 Dec 2026 08:00:10 -0800 (PST)
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr11318017eec.2.1798128009244;
        Thu, 24 Dec 2026 08:00:09 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm5780943eec.27.2026.12.24.08.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:00:08 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
To: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
Cc: openembedded-core@lists.openembedded.org, yoann.congal@smile.fr,
        dmitry.baryshkov@oss.qualcomm.com, Zijun Hu <zijun_hu@icloud.com>
Subject: Re: [OE-core] [PATCH] bluez5: backport test-runner arm64 support
Date: Thu, 24 Dec 2026 07:59:51 -0800
Message-Id: <20261224155951.4032360-1-zijun.hu@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <DNS3K6DC3UH8.100CFG0AMN1U1@bootlin.com>
References: <DNS3K6DC3UH8.100CFG0AMN1U1@bootlin.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2MyBTYWx0ZWRfX4LRQg9ORm9rW
 oQPle8H5C9mqDpcOD7XfwqDkdFZzzAH4AVkm8byiTeI4nl43sPhrtKWJaJBo4/Pd7grECRmXSJq
 M6+ysLC+RaFnBfuDF8JOz/py3tgx2lwfp2iSO/6vFvowuSq4qTjqLQWp562lRjnDc4V1EnE3oyR
 hi7eN9HTgX5ZJC+9GQLxlBuZUR6gBpwJqXY0VR/rDUmF8hUDp1rRoDEJ5Rs7ZlefaDfCd0dbxAF
 i/qCxC8igKnSy4ShNQfZH+Cw5XjJgC3XdM+NeW+4hUG/VVK6fqwi7+r6QC8SkSXJib+LY83Jw44
 uhOVrr8Lqv3z6FvHOEov9ezVxrISzMJEznJg5ZbKqR2IJj3ZCdFSxLqDqwQCHWF813h4DGg6WzN
 kOCe3qVPNWFux8oRseouO7kxlZr8VoetpARJf8PmRWVPK2CICbtIul1CqoRVxha4OofPJ6SCWXH
 /5yMgEStlvPN4g78gfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2MyBTYWx0ZWRfX9e2jbHsHzXmr
 u6Kbo3WPz685JLcls/kBCDw1kweqJfvRy2YdZnlTFtl1Az1EJUowwISfNlwAEf3ZM6sZ94T24aU
 7z2djqloopAzKeHQz0PVgBnYLcbjTmc=
X-Proofpoint-GUID: 4HNjpRs5_-vrFsY2-DYs3ra-g8H8EfNx
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2d418b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=_Uo8raTVAzUZ1nJILJMA:9
 a=zZCYzV9kfG8A:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 4HNjpRs5_-vrFsY2-DYs3ra-g8H8EfNx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240063
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 16:00:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253656
Content-Type: text/plain; charset="utf-8"

Hi Mathieu,

On Wed Dec 23, 2026 at 1:05 PM CET, Mathieu Dubois-Briand wrote:
> Sorry, there was probably a bit of confusion, because we have several
> patches on the list, without much details about the differences.
...
> But I confirm your patch is still in my branch, pending for an in depth
> review.

Thanks for confirming, and sorry for the confusion.

The two earlier patches were the same patch, sent twice because the
first one was held for moderation. This one was sent as a new thread
to avoid confusion, and replaces them, with only the subject and
commit message changed.

Thanks,
Zijun
