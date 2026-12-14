Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72595.1797245894375626261
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 02:58:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=Rf89ulIW;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=g/d7md4M;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.180.131, mailfrom: jinwang.li@oss.qualcomm.com)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhC512707047
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 10:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	swd55VWsvDEQWIEgI7DJ6scmJ4D6fmm/jQ9ukvpsqKI=; b=Rf89ulIW0PLEe9J0
	c8v6jH9qn5YAKJaJ6FnNpSs8Op/uy1LbwhdMA86q9iZbbJMSAKpUJwWyNZeWPouC
	Th2oi7jPX+mc28nyyCsuv7wPH062wKPVw3xr7JvsIPN/ijxmr9u4GTTg/2S0vd77
	sNNE4qKr2t7Mxwe+GH43GRRUiaOay4Kd694c80LN+dK+0SzzS+iqLgIjjmUX9hMC
	sZ27KFvpy/VvynYUr4Zg7iNNjAEuzZ5npbUqDEHubJg6swm1gF6lxczborUfghpE
	zFfGZS8s7Q3NBE5oFTwZbwfHWjPulK23fP+by/h/cwbDhl5eHFhBNoksOxgPDkcd
	u1nCfQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs6gg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 10:58:13 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b8b92e8480so1639838a91.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 02:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245892; x=1797850692; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swd55VWsvDEQWIEgI7DJ6scmJ4D6fmm/jQ9ukvpsqKI=;
        b=g/d7md4Me8/htjaDtwtKeOhmWHBLnLkeForNIaOQ9dF988OGThgCz0mNCxZ5g1Yf4O
         ZFt8KFiWLgxVPL5lhZT2PiVWKrlNt2aKQQyxfu8JZbf8pR7jr7tVmLT/gt4HG8baUjfX
         SrYxDkrO+tjXpk1bIIc9Y1Jplsw0+1BWX0wgnnT5nHiF/g0RHe90vfoeUZLFUcDnzuR3
         e9Ry95A4Z2wv8G6l4PLdE8BioYNk6Fw3xVbaz8H9t12aU4cUqcWeuIYrEBHnCUsUsiTS
         4TtAUf91raETx8b1Y8NNvfRyoB2RJf8FtFgbI7Vl46cnLOBBJL0koJpR5uTSCFP0kIbI
         6dPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245892; x=1797850692;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swd55VWsvDEQWIEgI7DJ6scmJ4D6fmm/jQ9ukvpsqKI=;
        b=qHJIWCGnexyK51KmGCpQMDxa1ChCy3Q7NFCUzJNbaqRT/e6JQxapbaZjziOGmVdevO
         Om0glhqRfwcy1xmSAUiUD5T8KLKUnCjIOYElSYfeKLkEDspz/SEIBOWUM9BeF8oPMa6R
         7GsiC5Nc61QhVjHxxOlT4I6AxdNoRlw4ALYj9AFHL8zUyWYpakPfkdjFB3mFQsDHraRX
         xaztD/HfdS6HlFktCIWHd/UUSkQbMxoN1ucM+EWZOROKtrN3IT9V1f3Wo4rZYwGpRFGO
         Ee5QhbR0HoOvma+aqiMrk/hefgYVxmddKU7eiCPyZ5LiLAo08ZO3JykJy05riWeVGnPT
         VQdg==
X-Forwarded-Encrypted: i=1; AL+hErFW/eTEvkbpv8rRkNcXqBsKL3XGByGHTa/jlY1qO68TJ1sJpp4xgTKVHfse9BwPcG0+04T/OSK1SDWA8VaUSSeSQw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGBznNwzc4ymDAIN39Plvu9EHatq6nTH9KHdnbyAGvJkSU5ZXvV
	4LYVXwKpYytu4gwXAINeY234h9ZFXjkELfGIdqrsdQCZB6hh2yWKRpKQSD6D9pzyedAsPfJLSGd
	r/+taLFLyXWegFGDNWBBhDNcY2tPQZjwsgdDpyAgcq4vNEtZ4Q4xaGp0X3LgYp7vI+KaXjfsrvg
	Pj49z8ZYc=
X-Gm-Gg: AZFdTZegzOFVbeSohPENj8DCFEj4DIGbM0OAkRv+UY7HigUifEJcbggKvKklIaYWRdG
	/2oCInEu2qzMLFASZCVyIDBX77wq3jCVEaxvIeinnLcMzggqywxV1TKcegBba2a99bCYw4TDz/3
	CENTwRN1i101Tpds1V5GsCXJONYmBb9RqOsEr8L1EfnbSgaoJMcnlTXu0CO3K1URQEweuHCPURO
	HwIfsh6ylaNjVt7qMEKWRff22rxWUVPZ4dnu/46wlzW4IrzlhHDThsmFY8bKUx2k3mIf9+1KW0Q
	kGBrS76jOZEC7e8VNDj5iS5TOrhbvoHDfLuchus33VmzZjtzbVABPxuYJErcC74yrIFyrLCm4F+
	mEDYiMZbuRv7c1RUCki975VmShl3fuFXsqYzeDvk3zpgsPUdIRA+mALqR7evS/xFX+EBgLikZ
X-Received: by 2002:a17:90b:57c6:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b8e05bf154mr5362788a91.10.1797245891803;
        Mon, 14 Dec 2026 02:58:11 -0800 (PST)
X-Received: by 2002:a17:90b:57c6:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b8e05bf154mr5362775a91.10.1797245891095;
        Mon, 14 Dec 2026 02:58:11 -0800 (PST)
Received: from [172.20.10.2] ([101.82.224.105])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm11014056a91.0.2026.12.14.02.58.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:58:10 -0800 (PST)
Message-ID: <bd08c54d-4868-41fe-8749-d76c77e314ed@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:58:05 +0800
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
 <b96816ef-f190-4aec-85a5-920f46a64f57@oss.qualcomm.com>
 <DNKCGBUEXLCE.3USBJYX7RWU65@smile.fr>
Content-Language: en-US
From: Jinwang Li <jinwang.li@oss.qualcomm.com>
In-Reply-To: <DNKCGBUEXLCE.3USBJYX7RWU65@smile.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX72CMr3CVWQkQ
 wl5A5pdy08yFoGvnDsaFD9+7i7Jlb7Pr11RoTzV9ZpoENExDX9vkV97dTsoelFw9yRIOoVCo2jj
 +4jnlxohX1GgSz0qXwDDvvEW/7strANY9e5Tq6ktyRuGJPvpcMzr+uWBZbKekZ+6ztc+G4yd1z0
 kG3nvXxWNvZxglzE8uUSq39N6mH4VfjlVcgyym1XRSDB/1tnqDZLv7IC8SQ0ndiTAS/kzc25Dyk
 NrSxstPDOClEn623p4sxLqoF73cdklAq0vnVQ7AsqiaaNy/+1x//gbMZhyix+5fc9ZjMKWgDgZs
 S0Q7wjELbuYrwVH+uTqAafW74uW2dfwffw4/sOw3WtMc+KFFeI08iZ6XG6TP82OVxQA15Y1e2Sx
 gZH0VjnpmL1ch9jtFEv+tbLQsl5oHxFlCZme9sW2F5nxXZKHixsw53QSiH+I15ecqnrdaYlOSXa
 DuziTXCdLOgS4sIr77Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX4vbxAK6/TdNo
 ySNpeTFzyPHnpbj6NLqNp+vDPaA42z/u4uZvbGZLqZUXnIqC2m4R3VXf36DOTtOSkSbmgFbiqjJ
 kbCxrj5VB6SVw+RqnBEUj61pIOPBdDk=
X-Proofpoint-ORIG-GUID: mtBLlcyUecRajWSSlgdpMUO3K-eVAWFj
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fcbc5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=+czezqn+8g8mFOvJ8xRvng==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=iG3Omwg4B-J_4Gj4Xc4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: mtBLlcyUecRajWSSlgdpMUO3K-eVAWFj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 10:58:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252757

Hi Bastien,

On 12/14/2026 5:22 PM, Bastien Jauny wrote:
> On Mon Dec 14, 2026 at 9:57 AM CET, Jinwang Li wrote:
>> Hi Bastien,
>>
>> On 12/8/2026 9:07 PM, Bastien Jauny wrote:
>>> On Tue Nov 24, 2026 at 4:24 AM CET, Jinwang Li via openembedded-core wrote:
>>>> Backport three obexd fixes from upstream:
>>>> - Fix FILE* leak in phonebook-dummy
>>>> - Fix the size of the PBAP NewMissedCalls parameter (uint8, not uint16)
>>>> - Report NewMissedCalls for the mch folder in the dummy backend
>>>>
>>>> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
>>>> ---
>>>>    meta/recipes-connectivity/bluez5/bluez5.inc   |   3 +
>>>>    ...exd-Fix-FILE-leak-in-phonebook-dummy.patch |  47 ++++++++
>>>>    ...ap-Fix-NewMissedCalls-parameter-size.patch | 110 ++++++++++++++++++
>>>>    ...d-pbap-Report-NewMissedCalls-for-mch.patch |  74 ++++++++++++
>>>>    4 files changed, 234 insertions(+)
>>>>    create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
>>>>    create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
>>>>    create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch
>>>
>>> Hi,
>>>
>>> This patch will need the same treatment as the precedent, could you
>>> please:
>>> - state the backported commits
>> I've referenced the original commit in
>> meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
>> meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
>> meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch
>>
>>> - check the applicability to the wrynose version
>> I found this issue in the wrynose/master branch and reproduced it in a
>> PTS test case. The PBAP NewMissedCalls parameter size does not match the
>> specification.
>>
>>> - submit an adjacent blacksail patch if needed
>> This patch was previously merged into the master branch but was later
>> reverted when BlueZ was upgraded to version 5.88. And I can sent it to
>> blacksail.
>> https://github.com/openembedded/openembedded-core/commit/75d7c3a71f6e8b446006345a956e8344e138b8b2
>>>
>>> Thank you,
> 
> Hi,
> 
> As with the other bluez5 patch, please reword the commit message with an
> integrator point of view.
OK, I'll revise the commit messages and resubmit the patches for both 
Wrynose and Blacksail.

thanks
> 
> Blacksail would be needed too.
> 
> Thanks,

