Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71339.1797238638969646665
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 00:57:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Re5rsdbc;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=d2qvcdIC;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jinwang.li@oss.qualcomm.com)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VF0Y2832277
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:57:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zWXlk6L6Qt5dvYouiafHefE02/zjHM2tvqy2STRg9jQ=; b=Re5rsdbcaK/hLofn
	n1A8SenbZdNlVw+I9g4J5xUpw2WFEE3Aj1UaigJSLHCS3HDzmdLDDaXPHLRgMNFL
	t4hclIuPHYiicpKm5SyfdtgwZOwrv5jvjk9ELbZJeIUepFas3ftrefaR+TOltIi+
	3DKqZ82FofFRykxV06w4o2l/HEmS12QbnpaZUUn5f2utEb++2nD1we0h5AUXqoPc
	/5kwkeI6L90pyj6gEKSi3qejIDMT/goJX8TNxtdReMytZs2frxnvWymsbdNS0pqR
	63EIoDr8zsCqgXuVWGTSF8392tD6hkpAmrrRthQTcipWx08aKcL0Dp/w/0J8VU9+
	n1CNMg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrn5vv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:57:17 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so9768901eec.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 00:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238637; x=1797843437; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zWXlk6L6Qt5dvYouiafHefE02/zjHM2tvqy2STRg9jQ=;
        b=d2qvcdICe2HXbXa4Yp3JRjh1kt+QYOtqRA4V6V1T24Pf0C80IUDnHIrwItsg/qdXgi
         uvL5cBImuK1lDLQAh14RpyD5I2PrDCwrw2bvH46ZaQ7vBKeogL2ySQP10KuejW0lnwhb
         YH+6XK/wUo+SeWQtaKqK51WYluEfs+ln63/HPeEGFxVA5z8cIE50sKJPCljAiLsuXzls
         AbCnzsfcFztO4Hec5F7s6MwASgj1LQ0I89Rmng1zVP6UrVIzcE3rsy2JyzPkHhax15xW
         egimeBuWSodRtnBJezm/w4zNp/tCO6aR2o60BkI1cboUk8+5MKW/V3fr7hEUhpdFGPSD
         jzWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238637; x=1797843437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zWXlk6L6Qt5dvYouiafHefE02/zjHM2tvqy2STRg9jQ=;
        b=Ouo4pl9EVUK+/MOsAVsFNZehZolQib4Lz2BJQMwPOVoPqv2c+oYyifk7nL+Oa1U4+R
         0jY+/8Oy1RAK8i8MMhx3NrG93asgCdKjtn9xvR0yIwbvGeF5YEaQ03MCXcswzq6c+D01
         SOiTObiMgNeccQ/3vcqdt+liEySF2P27ltF0XcnhbUOXwhoeVq8jORY7wGwu24WghSDh
         rdF54XLXm4GlYIwjniu3DGYEBBy+5q0dhw8l9fMujt2qHEna5+Agftp5EzIceXjtTC+E
         q3FRbJOp40Iouwt9I4xTR7oPrVdURDeVip++q1dyuEuRnwXyKD/z6zqa7V7SXdnhI7WG
         uPqQ==
X-Forwarded-Encrypted: i=1; AL+hErFLgq9X/3Gy7T+8W01K0f4JTtPH5JAgvEXFh3OkvCV8cZwm+qWXHZZnwhCicoVCYR8Qi7kPjij1i66UPBXralFTlg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uErt2XiqFaZRRmlkTSD4m3Lgm1wTrbtdUWnL+8OLn3MtCwW5+xH
	mMXSCAobFtpitPHoxHgZ/jVTLOJdmqfIsOffoLf4HnnB+yBJEwhPA63m9j3/hWqLI+77DGN/WcG
	H4zLAC18UaMsEJYua68SNr0hHKeIS3RJhnrHiUp57eVFQ2XuF1tD7WFZepFxYaqJHGO0gtY5abD
	lT9ZGLnRQ=
X-Gm-Gg: AZFdTZfOBE8P71nbDsWuDMfDcVapwiniInIYZtHru6xCAlsXHEojdmBxkIXxuS6RYUZ
	ZdLslTUBQAepMvRkPv6ixP8FnPucfMLggrIFqawmkLC51SNABxaUF9Gu9qMoth9oM07MvxqYA5e
	6VIC31V+7vcKHU4N5PIT0os3lqyXrS9Fdc/iET3G2Xo4pDp1aJt/WwMqfaAjCaWJ94KUfbk3olH
	nYkqh/+aKbzvmCP+F6H2Wb5UaSQmdtmKCldbWqs+TgJZ+8UUHmdvQv4ZHf1QCTMu9p0bv5Z/cMx
	LZy8K0batKj4uR9KuwHNJxEa7JpyfFQxPivhdJjHQIRlSFhbW4yguLv7AfHlzafAkmPxVuVKpSh
	ZfpiplXLd4eHTlV9N08buzn/nkUgiUDmF1yj0pnSbz1P1WWQTZf/pf3GwU0/zvhHQd23zeNWJY8
	aicV+ZEY567xXM29pTjFbA024=
X-Received: by 2002:a05:7300:80d6:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389fc9372a7mr8056223eec.17.1797238636749;
        Mon, 14 Dec 2026 00:57:16 -0800 (PST)
X-Received: by 2002:a05:7300:80d6:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389fc9372a7mr8056197eec.17.1797238636225;
        Mon, 14 Dec 2026 00:57:16 -0800 (PST)
Received: from [10.110.35.161] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm29356917eec.4.2026.12.14.00.57.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:57:15 -0800 (PST)
Message-ID: <5f63e872-fa94-4f29-ac60-c8129edc2173@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:57:13 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [wrynose][PATCH] bluez5: Fix use-after-free in
 connection_lost
To: Bastien Jauny <bastien.jauny@smile.fr>,
        openembedded-core@lists.openembedded.org, yoann.congal@smile.fr
Cc: cheng.jiang@oss.qualcomm.com, wei.deng@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com
References: <20261124021709.3368726-1-jinwang.li@oss.qualcomm.com>
 <DNFBACLUPXAN.15Y6IYJUI3XNJ@smile.fr>
Content-Language: en-US
From: Jinwang Li <jinwang.li@oss.qualcomm.com>
In-Reply-To: <DNFBACLUPXAN.15Y6IYJUI3XNJ@smile.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX3HUxIkv1oYr9
 D9bCzIYVl1IcJD81NgNdiVzrcza9iv7tta121WDWsa8rhCgXrd8cOGnVMzn5GRYc18ukZZIkNn1
 x8cx/lBLkiPxJuNl71gLZ2CQaTf9WuPAyqagZbHAWTBFjW/SvI1rlzJYu7GtQp5V+aC+zlEVK4+
 lPsc65p/G74Uf98S88ubGQaciO4OSlayo5VNZenLszg8Rh5VBAnUwVUD2RJXQ86JYxhQkGDMFjP
 NHfIQ6dV5M+r/Ql8vY52KMrN6b8kvYMlejh00LgS+LJl2CTIEBpRp+4l0MXIaiI0lgv3Z9flLHa
 rW3B9tilBHp3v0fWypJmiCSKTXZClpTxqkfw+a4W8Drw4RmiF9wwOdVsNk4OMf/S8/7xBrXYOuq
 1zXuABtRMRcJ2TivSRLfXc4/4G6FMryUgQUW3quTFib2+AeKEi32t97RNy6sDJ7Abglm0Oc2Gvr
 wxiCd2IIY3AYrRSRH2w==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1faf6d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=-NAauumhDx0lL629BfYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 7sPvNMb8ow2bcIqg2cZ2eElbY9iu0uPE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX/3GnAdY3e9I6
 7YFHfntR5OLQWdY6p078M5oioUr3JTKJcL0rX/sd0gb25nX0NK6r8pvCsUejVl7wQ3RsGTyJ9HM
 yTJvyp37gx/k62tRtOPFw1w3uSWWBtk=
X-Proofpoint-ORIG-GUID: 7sPvNMb8ow2bcIqg2cZ2eElbY9iu0uPE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:57:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252749

Hi Bastien,

On 12/8/2026 7:23 PM, Bastien Jauny wrote:
> On Tue Nov 24, 2026 at 3:17 AM CET, Jinwang Li via openembedded-core wrote:
>> A sink may start reverse discovery when processing a remote stream
>> configuration. If the signaling channel disconnects after the stream is
>> configured and discovery holds the last setup reference, stream cleanup
>> frees that setup before the pending discovery callback runs, causing a
>> use-after-free.
>>
>> Complete discovery with the disconnect error before releasing streams
>> so the callback runs while its setup is still valid.
>>
>> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
>> ---
>>   meta/recipes-connectivity/bluez5/bluez5.inc   |  1 +
>>   ...ix-use-after-free-in-connection_lost.patch | 43 +++++++++++++++++++
>>   2 files changed, 44 insertions(+)
>>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
> 
> Hi Jinwang,
> 
> A few remarks:
> - could you reference the commit it's backported from? You can look at
>    other submissions to see how it's usually formatted.
I've referenced the original commit in 
meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch.

> - is wrynose really affected by this? The original bug seems to indicate
>    that it depends on certain features to be relevant.
I found this issue in the wrynose/master branch and reproduced it in a 
PTS test case. If the devices disconnect before the discovery response 
is received, the crash occurs.

> - we have an "upstream first" rule that would block this if blacksail is
>    also affected. Can you please check if this is the case? And submit a
>    blacksail patch if need be?
This patch has already been merged into the master branch. And I can 
sent it to blacksail.
https://github.com/openembedded/openembedded-core/commit/7ba11107098869f141890305e88d95559c424bd2

> 
> Thanks,

