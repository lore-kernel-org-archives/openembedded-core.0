Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71230.1797238634826517661
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 00:57:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Fi2NNvMx;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=EN9zBXAQ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jinwang.li@oss.qualcomm.com)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8Q7w3410382
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:57:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jW+pvaioBVO6NwXEQG0lxHeC0GZFuAW7ge+GeJ9Sic0=; b=Fi2NNvMxN7fP51kE
	0D4N0ryR1y2fdVtz8Cd3g7vTbnc2wEMYgBnyb7RjIcxRcFlLxC2/YFxJSBw+ruSw
	tmQHmhX3zysWKcaQpx/M7tekVh3v9Xupeds38AcM86LP8Oh7ZdwgemwDE3CO86RY
	XmwdkrnD2XjXwIw0D9JFHfysWcmhCUZoqCkG1jAaXmDcMM7bFdTCNpsNUvV8pjUS
	IDKdKXbCcXZMqfbvDw1Vd85EO221lonzjqzGZHE9fYFUyqN8k01SpbFFPB8g9mCt
	agFJtKIBddsxrwvCN49D4POJwVINmK1Lr96/VR0t414rz7skZbnOe9HRGWcB2IyZ
	KnerXg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpg3e4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:57:13 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so6114334eec.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 00:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238633; x=1797843433; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jW+pvaioBVO6NwXEQG0lxHeC0GZFuAW7ge+GeJ9Sic0=;
        b=EN9zBXAQoIyUQfb94KkiXWB/aGmsXrtckTVc/zAA7qXGjNwsAC1fARskBPiBLziZAg
         r57t6fspuBXnwsCPvl7XV7jIkkBdw35Ll6SkMmjVxk46tXkgnVsK1GmK1x3ydoMjrPvF
         CpfTWZgfGWjLdrKy1LOVYcJKWgDBTBjiF1yT40/dmLhgF7y/N2j7bd7VsDFpZ2NBUxR3
         316AnVXXRLP5oNBvqAqJudJzikca9X3J4AdrQFBZudLl7lMEoOiCG1sPvWozaeuIdAEf
         fWdy59hPQE2SPjY3fhQZZtEunxDRFVS5TMKArKYc0TSNC94xkbL0rG/i2+uEz5pEfvZy
         ovHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238633; x=1797843433;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jW+pvaioBVO6NwXEQG0lxHeC0GZFuAW7ge+GeJ9Sic0=;
        b=VKxpc5yo4UbLKrHFsdkexOEMBXqSF+L06OjJqY7P9FhVKSxdDbOLVSoUyeBRRvubLh
         qQuMpRTB7yHBaXg1EbMXpVDY2sayyvaN4l5COhToxObSos1JRHVDNxPnvKqYGYbI5hNH
         KAR5qhkl/5TesEtM31szq1ZXmA2hw/IgzJ0jo3Q6bTVL9kqQKVjn9S6ffu/THGGBdO0S
         B5RJmvJHTHMbNXzvXUCzYIp8ognCT5EQFrwt5pkZ+CaKFrusG9TtCjn4nYl2hYvHnjcK
         eMvH4/nK1anjQ9w4pQwWPJL40Lba2sKk09XAu2+IG625yqEmp9pEO/5IU0B5M1+baS6x
         oUsA==
X-Forwarded-Encrypted: i=1; AL+hErEsBk70UNKrEevt0Imqpd0qtvBjYh0BYJCAU9HVGY/b2/+XDjU8j3wZmLqhvn0U4KHdkQFMiUGJQD5giq2Cs9n7NA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGpo2RC+wAle5UMJjutLBS3dzQYw2h2W1RHdpZVKmEwSeK/4zFB
	xscXxo5jxd9Kibte1t4zD4G/0prNV14fE3GX32vpx9VXapCSIPpMJrdJ7CLNGuNBqUmQFG4A7Sx
	sgMJQ+HJjgNJB+iFyc9YSbVXWgKz5RlKun1u3wgxCwkFS9X8bZwW2VITtxLuvn7Z4tRQ90Nx69U
	noy+mqOLk=
X-Gm-Gg: AZFdTZe+hfrTJH2T2Szla1iPWoAmlJdF43n8txZcQS88045iYoDrb8IS86Om0STsI0F
	wsH/21AdJhgU+BNdfJmd1i4WB2vSLsd9CQLAeSaRJrtymDpxl3kGu40X3DsPaIjqDEbFzwQ9WdR
	ehNB95cK2icCjzlVTMRQgUn9Aef2LQhmVzurCg/F7QBrCUGgHZIn5mwiRyS9J+wz3GjXOatduSz
	/+kME/F802M1KOpT8Tr7wQiLmkoeREEhw4sECkqJvkWOwSOb/IGBqoUrna5UxpimU0EoFbtMQFJ
	WTpVEUyEKlyhb9Io9YT9RgNigdAM+zoHUGUQ2u6hcF5oUsiCvmzIZRz8zN8Wp1Ox+ss3egi+1Ub
	HYjUEM6GVIi7zOpVUaLEOdVvePN/NEwm42b05EIxqKkqpPr57AIMfQz771V6WSp9omihTCxvftd
	rmv+GzkRA9CfnERVWVfAR5ipI=
X-Received: by 2002:a05:7300:730c:b0:386:b894:f6dc with SMTP id 5a478bee46e88-389f61e47c8mr8317874eec.2.1797238632654;
        Mon, 14 Dec 2026 00:57:12 -0800 (PST)
X-Received: by 2002:a05:7300:730c:b0:386:b894:f6dc with SMTP id 5a478bee46e88-389f61e47c8mr8317845eec.2.1797238632145;
        Mon, 14 Dec 2026 00:57:12 -0800 (PST)
Received: from [10.110.35.161] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm29356917eec.4.2026.12.14.00.57.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:57:11 -0800 (PST)
Message-ID: <b96816ef-f190-4aec-85a5-920f46a64f57@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:57:08 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [wrynose][PATCH] bluez5: backport obexd phonebook-dummy
 and NewMissedCalls fixes
To: Bastien Jauny <bastien.jauny@smile.fr>,
        openembedded-core@lists.openembedded.org, yoann.congal@smile.fr
Cc: cheng.jiang@oss.qualcomm.com, wei.deng@oss.qualcomm.com,
        shuai.zhang@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com
References: <20261124032429.3477445-1-jinwang.li@oss.qualcomm.com>
 <DNFDHWTBS4IY.2IQQAWIWMMZGD@smile.fr>
Content-Language: en-US
From: Jinwang Li <jinwang.li@oss.qualcomm.com>
In-Reply-To: <DNFDHWTBS4IY.2IQQAWIWMMZGD@smile.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX7tdCHcyQ9XRw
 t/LVCJdf0JwhvlNIvSSZP1nN2ciHqbWghgRqme31zf2KQCuwR8KhE4nVMiv03xDLHT8tlmNe+Bz
 U5a/fCQ/wxqVGZ/ZPECzu+hQGoPdE5urTO0tQPxAOyIsf7TzpvUFg+YK9+VchBLYNMMrXsLo8v5
 6H11MC7EKLtwj/2Y81pgYCqD0/ugDVPDqMMSLajybp7U+YoQ0oHBw8tdkcnajqhyMkDTWIywIIC
 ufk3Se7RtoXQYDneMeeD55iZbBask0ahG/Fk7r49JpBG0Zq3xgSXcTQaCERhIVE5UGGNnhwhXwR
 5f3qZjoAvGznt1uA/PDih8iTx+CzGrlmD3dZrvhDo9oU8hWy5wLeG3rJLASGMAOEbS6n7O2NIiw
 fE3JPbaqnpDwOjdYfKBXrchPPP3sN6WDfiOwVyS7y0CXSXPm4t4R+gbwh3d5p0M0WmHD/x2L9Pq
 4RGGAORRF5CcLqulryw==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b1faf69 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=9Gx8U6y38PG2uOAhycoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: NI5DQ9j9khrfCr_ObC3b1Op928O5ykv-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX5k9116rLX4o+
 S7VxzhWX0+gsExV+47tYDZhlx98MtYTnhsACaDGnGnO1s8Avhx+uwvr2xMrR+YIwEZS3vkXfdPG
 9jhc0jbaqdHmV8sLqJkgbAFxRjUFZps=
X-Proofpoint-GUID: NI5DQ9j9khrfCr_ObC3b1Op928O5ykv-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:57:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252748

Hi Bastien,

On 12/8/2026 9:07 PM, Bastien Jauny wrote:
> On Tue Nov 24, 2026 at 4:24 AM CET, Jinwang Li via openembedded-core wrote:
>> Backport three obexd fixes from upstream:
>> - Fix FILE* leak in phonebook-dummy
>> - Fix the size of the PBAP NewMissedCalls parameter (uint8, not uint16)
>> - Report NewMissedCalls for the mch folder in the dummy backend
>>
>> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
>> ---
>>   meta/recipes-connectivity/bluez5/bluez5.inc   |   3 +
>>   ...exd-Fix-FILE-leak-in-phonebook-dummy.patch |  47 ++++++++
>>   ...ap-Fix-NewMissedCalls-parameter-size.patch | 110 ++++++++++++++++++
>>   ...d-pbap-Report-NewMissedCalls-for-mch.patch |  74 ++++++++++++
>>   4 files changed, 234 insertions(+)
>>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
>>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
>>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch
> 
> Hi,
> 
> This patch will need the same treatment as the precedent, could you
> please:
> - state the backported commits
I've referenced the original commit in
meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch

> - check the applicability to the wrynose version
I found this issue in the wrynose/master branch and reproduced it in a 
PTS test case. The PBAP NewMissedCalls parameter size does not match the 
specification.

> - submit an adjacent blacksail patch if needed
This patch was previously merged into the master branch but was later 
reverted when BlueZ was upgraded to version 5.88. And I can sent it to 
blacksail.
https://github.com/openembedded/openembedded-core/commit/75d7c3a71f6e8b446006345a956e8344e138b8b2
> 
> Thank you,

