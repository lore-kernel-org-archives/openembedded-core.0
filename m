Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.65008.1797906279222810049
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 18:24:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=PMu729GD;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=Fn76cheD;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jinwang.li@oss.qualcomm.com)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kGXi1880195
	for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 02:24:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s0ck38ZDBkHAd3Bn+k4/2RKIn0SexuwN7LuurBT2DVI=; b=PMu729GDjGdks0TP
	JMNrc2R5EwdI2FtsKF5WkVZwtQvcZ/oMbLvVjU4fiUCOF6SZKZk0sUszUk5cc20S
	fzvEp4YgZZRuOH5m+/jCsaMBqFu0EOLGeNMtA93xTyCMHio3Ca8vIyw7Bjzj6A/5
	WdBroA+yv05NOo3Jr9sHmXOnLMBqMcpDgCmMy6Eybklpo4hGVvOgGy44AlLzhZsQ
	2Ik/z7fZ6cHB/3bvUzj0DD1io2ClKSom/fqvl8ciHE4kGXYb02xLlq5FB9B4pcUW
	BWDho/cGMz86E6UT/U+sX3MihLpoyNY/v/c9kl9XzETvwngiCP6fdGcaI39HI9Gp
	JJ4zxQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aky1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 02:24:38 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so193252a12.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 18:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797906277; x=1798511077; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s0ck38ZDBkHAd3Bn+k4/2RKIn0SexuwN7LuurBT2DVI=;
        b=Fn76cheDr7c0hG97VpF0eaoIJ5dtQW5b2jtHEOLpDop13A5KJzxUcAZLj8BYgwAKdS
         4iqzuUBxHj9jmbwY9DjoviVC++XI02d0EzIQnuC+lqTBUB2u/OTiL7/I9zJwgKLOd2ew
         kW8/xjM4qx3cjOHmAhpHh1vyB1p2qsa6AleqKyJ9q/K9YSifNf+FbjUm0k2IBLl55udV
         70xrkC7PppVHcVoHYrutx1gCE9OySIXm7uTJtZqkE8lVP6txwQSqrKRoekV2hE4/G5xX
         yONawFCry3r+22KBSnWlmUvTIqOgrRK7lwQ2wIgIY/kU93aWyDdkdqT/6wmu8wjVGzbx
         Duqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906277; x=1798511077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0ck38ZDBkHAd3Bn+k4/2RKIn0SexuwN7LuurBT2DVI=;
        b=kysnDm08vCvMCrrSNkEU/vaDmAV6q+Q8yaByN4lPa3PJwyhBkaqhBXicm1678lVx3B
         PKXanlQwrNEZR2mSfsnT5cb4i/Cn5ObkPd60ndJkvAiFFfpRKZCeNwPANo6iCsEoryzx
         0jT0WrbXEeGn+p8HcXVwXxL2nKbw7dLRUuZNVqCCHYO8/nU3h6+FQoG14O/uTC31F1qV
         Pd8dw/ZB+UeHzpGgj69UbSpGHXg7QV//Gw0jbCN9r1pwvKBxuNfl2w8nYRpFrpaYO6zI
         kUMb/CTzYtP9vUlCsRPo7RvkXmfvw2stC2pEIiv/WTo3Dzr5ZO5LcyqcsiKIp4FJyyGO
         ov4g==
X-Gm-Message-State: AB4q+uFw+bn59lyQfjr3k3jyzlebIAW9A41i+RJ4TyW+vnDb6p6W5Foe
	px+ZcDJyYTiS4jQ2wuo+exYAbcvdfGIyv5gj5OnKqBKwVZW29Tc2rAMMajipHNU4e1ujOwYNYqx
	wn/GXnIW+9L5IQAoL6Hnd7mXYTDLzwx5ETN7BUbJFJ4YCZlT9N6dNgl3iZZcCGyfXiSPwZSGUZR
	/RwDdLqsAE7ADujiU=
X-Gm-Gg: AZFdTZd04eGMNhtC6bQfiSOlkxgMVhAbDSHP+iAXvhYjRbXhtt3VXlZvUO2a3tcuG0V
	C2Y+SgB1avJFVgcf4pBXB2aVbAEiUxsMrnB0Fz7Edy2PFYXtnME5cOWMHpVf+J1v2xj9rJa3trU
	XV+JjyowJvPCsrNxgQStVl4waV8My1RZGYX+o2D0Z7lAaaHCffmbadbrVoA8WOuT9h8wSPNiUoC
	35rNgUEBaku10vukdSxnfutV57GNa7l/hz4A7lnHZeAMvoS/KEuMg970fZeotBO73/8Ybw90J7k
	ghPKJC7fXn42KHWBd+zfbjmw0DXXwtEO3DNC4Zffrg05SBbd5CjJwJBQ06BuzYxJ0Wrtv41Af6Q
	Qsj5XlYImsUQk2ZQM5nBNtrCo58zSZo+nollaJKtzc9frpE0z11roQaFxhxLDyoGxEzHzebO9x+
	QxLxkSqTIxKg==
X-Received: by 2002:a05:6a20:3c9f:b0:3ee:afb6:c3c2 with SMTP id adf61e73a8af0-430dde037afmr500439637.71.1797906277139;
        Mon, 21 Dec 2026 18:24:37 -0800 (PST)
X-Received: by 2002:a05:6a20:3c9f:b0:3ee:afb6:c3c2 with SMTP id adf61e73a8af0-430dde037afmr500431637.71.1797906276625;
        Mon, 21 Dec 2026 18:24:36 -0800 (PST)
Received: from [10.239.96.184] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm7071043a12.1.2026.12.21.18.24.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:24:36 -0800 (PST)
Message-ID: <db460b53-a8dd-49ac-b9e6-f7f640d6aaf4@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:24:32 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core][wrynose][PATCH v2] bluez5: Fix use-after-free in
 connection_lost
To: openembedded-core@lists.openembedded.org, yoann.congal@smile.fr,
        bastien.jauny@smile.fr
Cc: cheng.jiang@oss.qualcomm.com, wei.deng@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com
References: <20261215022823.3537859-1-jinwang.li@oss.qualcomm.com>
Content-Language: en-US
From: Jinwang Li <jinwang.li@oss.qualcomm.com>
In-Reply-To: <20261215022823.3537859-1-jinwang.li@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNyBTYWx0ZWRfX7YOx9LusmckX
 +v18HH0C1I05Kxhhc4iNODiTNGYGBrEY9cdXpZWDAdElH7guPvnDOvAg0DJ66QDJjqMHuTUA6aN
 1gdVWS6o3jeI7ZJgS7WYXR/toVlzh9k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNyBTYWx0ZWRfX10s6ZjlVzyWz
 0xJmglwX31vAB5xam5ispwXABxztnJ3DQPlvlA/9Ug6WSIeenJcOk/J9Xxlt+khOvQLSit8R2LB
 0SrfwKL/Ew6vd2Z8AGJy9Q41c7COrX3mBG4iY8cshrj22oeVWPtMrp/uAdngS5oClW016tdhBQ+
 tXn3xlFKS+GxBqLur7M/BhP+mK3x59pO5AOE8dIRHN7PA+wyKVQBiZyQsZehiPhAWtRtYtpwKt8
 CVs9Xaa2ZLciW7Jh/SSj7bC2t5N/5UpjTtbVYNR89KXlQGN/umsCJW5JgEyf83rI7Dd+Vi+SCIg
 6i7IzRBsbY2w8D11ft57Ppc8G038sJyTFCjrybxPzieBWCjAVc2D/dUJhFerx3AKaetkKgdaIlX
 JGsGO28uCzvxR5ex7jSy4BIlxHk7UmGoKlbYQQhZ4Z6SWDdUpY2zXufpwgMwW4v7gXKgoEDKayY
 F1+jtLtnRnsg4EbFehg==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29df66 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=uDYDEORQuV7uMt_PVgsA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: LQU9nLpEReVfzA3Sxms4oNYIYhBZTr-Y
X-Proofpoint-ORIG-GUID: LQU9nLpEReVfzA3Sxms4oNYIYhBZTr-Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220007
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 02:24:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253546

Hi maintainer,

On 12/15/2026 10:28 AM, Jinwang Li wrote:
> Backport a bug fix for a bluetoothd crash that occurs if the devices
> disconnect before the discovery response is received.
>
> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>


just following up to see if there are any updates on this.

thanks,

Jinwang

> ---
>   meta/recipes-connectivity/bluez5/bluez5.inc   |  1 +
>   ...ix-use-after-free-in-connection_lost.patch | 43 +++++++++++++++++++
>   2 files changed, 44 insertions(+)
>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
>
> diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc b/meta/recipes-connectivity/bluez5/bluez5.inc
> index 7583b34fa6..8d44193fa2 100644
> --- a/meta/recipes-connectivity/bluez5/bluez5.inc
> +++ b/meta/recipes-connectivity/bluez5/bluez5.inc
> @@ -84,6 +84,7 @@ SRC_URI = "${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar.xz \
>              file://CVE-2026-19774_p1.patch \
>              file://CVE-2026-19774_p2.patch \
>              file://0001-avrcp-Abort-continuing-response-on-fragmented-CT-rep.patch \
> +           file://0001-avdtp-Fix-use-after-free-in-connection_lost.patch \
>              "
>   S = "${UNPACKDIR}/bluez-${PV}"
>   
> diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
> new file mode 100644
> index 0000000000..1b1c0adc1b
> --- /dev/null
> +++ b/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
> @@ -0,0 +1,43 @@
> +From 7f097a4c0867a0dc2a8e8a2e3d567c09f0cbd98d Mon Sep 17 00:00:00 2001
> +From: Jinwang Li <jinwang.li@oss.qualcomm.com>
> +Date: Mon, 16 Nov 2026 17:07:19 +0800
> +Subject: [PATCH] avdtp: Fix use-after-free in connection_lost
> +
> +A sink may start reverse discovery when processing a remote stream
> +configuration. If the signaling channel disconnects after the stream is
> +configured and discovery holds the last setup reference, stream cleanup
> +frees that setup before the pending discovery callback runs, causing a
> +use-after-free.
> +
> +Complete discovery with the disconnect error before releasing streams
> +so the callback runs while its setup is still valid.
> +
> +Fixes: 02877c5e98b8 ("a2dp: Add reverse discovery")
> +Assisted-by: Claude:claude-sonnet-5
> +Upstream-Status: Backport [https://github.com/bluez/bluez/commit/43de1efcb453ec401c2f2ae09682486b4f3e1ff3]
> +Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
> +---
> + profiles/audio/avdtp.c | 4 ++--
> + 1 file changed, 2 insertions(+), 2 deletions(-)
> +
> +diff --git a/profiles/audio/avdtp.c b/profiles/audio/avdtp.c
> +index 56d27b973..b8d9b8e94 100644
> +--- a/profiles/audio/avdtp.c
> ++++ b/profiles/audio/avdtp.c
> +@@ -1158,11 +1158,11 @@ static void connection_lost(struct avdtp *session, int err)
> + 	ba2str(device_get_address(session->device), address);
> + 	DBG("Disconnected from %s", address);
> +
> ++	finalize_discovery(session, err);
> ++
> + 	g_slist_foreach(session->streams, (GFunc) release_stream, session);
> + 	session->streams = NULL;
> +
> +-	finalize_discovery(session, err);
> +-
> + 	avdtp_set_state(session, AVDTP_SESSION_STATE_DISCONNECTED);
> +
> + 	avdtp_unref(session);
> +--
> +2.34.1
> +
