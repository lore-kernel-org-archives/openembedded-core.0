Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5909.1798010985691971282
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:29:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=iAxI/rYT;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=MgLXt9j9;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: zijun.hu@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41KWY3597359
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 07:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ip/vrZ61t5XMrDhBjEpeWEs6cHQNnDTGDG8Rrp+aEoc=; b=iAxI/rYTYSNJwtfu
	ljZw7STUXJQNEP3S0hReVlxivd7FWqaG6bOPax/VfF0c0g8rG72T1zyEVNvvXpUf
	TE3C7hHdkYcOQ+g0/6T66OcVWcRwg/8Rg+SYA9R2bpGXY/l1aEwzQOlVQ0R9VNWS
	rfEVDm5aBHYHE/qJdcQeXi9YWbVVgGGZ7tkwLzYZYald1S2FyJZ4ou/OtmDT8fE7
	nsIWmiwEmBZmGa3J0r2jvo31udiKcNxldBsVK3aKOLy0hwTUfh8/MXcF7oznsXI2
	7L8YLwIdTBHpFYwYQZWyHmYu4OVGxvyzuQWavsItuH8uIM4VseZvznhIN+FhKhai
	3q6IIg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqu92r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 07:29:44 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7178418f2so4690715ad.2
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 23:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798010984; x=1798615784; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ip/vrZ61t5XMrDhBjEpeWEs6cHQNnDTGDG8Rrp+aEoc=;
        b=MgLXt9j9Ew9uiksXFdBjNYekxpgwk56N3JZtO3faMCv2reazSAdkCJ0EsbiKKjt9pZ
         lN7vS2mykL5D80awC/ORrb67oNU0tpskaPR44d5BEMEZgrkNeUyJte3tpS+6XmtYajrB
         zfoO79tkiKik2XMOnBkUIl3/I6zkS8zJWfgcnroCa7+kKkcnEQ6pwg0LeFhNZYyRoUvR
         Sdo3FFrhLvcE2F/k4qtmXOtTcgUCr5d+OaJQJ+qfoeVoimakDkoGdJB6iRTIAdFi2kUJ
         K98hLDIpy8GyLxySItDOYOzuJCaHcw5kiLh59BxaSQwfjRCzvoL8Y2BjEVJIiYt9+Pup
         LCLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010984; x=1798615784;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ip/vrZ61t5XMrDhBjEpeWEs6cHQNnDTGDG8Rrp+aEoc=;
        b=T1saPRqwZUh41ZDasjydZqSwVsUOV2rGNwU2lRj7YJx28VZGgjKYapZzoAlBwoT9z3
         rXv/JabJu0kpYF+JvUpB3UVzQ1PvguU4i9NNx+QaMIVjI9djvZ1xp/tN2sSjtwGmowy6
         HeJBKDVp9+AutT0h5x/FLNe692jVnihl+70hpmzUhcaJaQJ8+dqysgT/Sk8Gea2PM+cC
         hwLNHTU7XOzVo7WIl56/xJCrdK+V66xSxQWLYyFBKRROB7vwqQYwzCWWG7yYsRjeFtCb
         xSHagSA7tKeI2elM9J6BEJtW2tiDKVdSgC0EjVuhMd91OoJjLBmkIdUbg9WJO9sOII1P
         olNw==
X-Gm-Message-State: AB4q+uGWE5y/iPg9tKu1fjcKiBXvyAwvfCyIToBWrWnkT9b/kcxuj+3z
	6ITpBlGw0cTW0g4UYu0H1PHYgEkgyXYMoeGleZymi3W6xXdwRbSOmzUSoBZBzElmt2+3igg2t5f
	wI2V0twFzC9xtqH2nGuOKph5Zdey5Jn+KS2taeK6kfDRLTO/Ukgm98iMYG4IkABe9YgaeNwMXjI
	jP+51p/y9JnHG7fGw=
X-Gm-Gg: AZFdTZfWFRsdIlnMXVOJIurp1mGPanBI026hVqSg94x088seiM+ahGahDIf+ColF0bN
	1fBRSHmwZul/xo6UdeGGKWmOgtzzSBPibXl3JIQMGx3m5nXA0MkpHDhXnUCOHW8M9M1lZOMh5Q4
	H0NlvecD+zcZ0pBv0YxHUdjQyluGIuyjCFg9/QB9nWlDOoqlSEpQphIMd9RAIK9f+fiGZRvHvgh
	y73oz15Plc7WW8wd0DIfYMi5jn7p2C8DrZSitp57W13+KDiH659Y/+Bhk58uKmbBIMhUSN4cQox
	Up7C/3oJ4jJpuAtzy45tgvLDeCgPfqzpNnw9k+NJKJZqaS8ySf4dR3ee/5b22WbqbhkaWd6JamX
	D/RnCwuM6nJZfWDjKAAd11ulZXTY7muSFjwXSMB0M/ZIdTcNM20GrMyuYa7jLLinUu1GPOm086f
	Gg8Uc3kqB/MvS9pFpk/GlxI2jHuPwDaMCh2BdIXdey98aGljdl
X-Received: by 2002:a17:90b:2787:b0:3b9:5ceb:28e0 with SMTP id 98e67ed59e1d1-3bbbaf8e423mr6440000a91.1.1798010983932;
        Tue, 22 Dec 2026 23:29:43 -0800 (PST)
X-Received: by 2002:a17:90b:2787:b0:3b9:5ceb:28e0 with SMTP id 98e67ed59e1d1-3bbbaf8e423mr6439973a91.1.1798010983476;
        Tue, 22 Dec 2026 23:29:43 -0800 (PST)
Received: from [10.249.21.28] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm19584615a91.12.2026.12.22.23.29.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 23:29:43 -0800 (PST)
Message-ID: <363b6901-ec6d-46d2-af66-c9eb83aad168@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 15:29:40 +0800
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH] bluez5: backport test-runner arm64 support
To: openembedded-core@lists.openembedded.org, yoann.congal@smile.fr
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>
References: <18F37000756CF29B.1170286@lists.openembedded.org>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <18F37000756CF29B.1170286@lists.openembedded.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YnQwr7iJgmzPHU1hLNAfucqVw9YdIDwD
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b7868 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=BmJZE3hPewhYdbPBh4AA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=zY0JdQc1-4EAyPf5TuXT:22
X-Proofpoint-ORIG-GUID: YnQwr7iJgmzPHU1hLNAfucqVw9YdIDwD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNyBTYWx0ZWRfX4XfBfMYDz0O2
 eFNev61bikfVi99M4kvQW6Vzhu7UwP00FaWhAgT6j1mLEHCGD5YlgI4dHB/krqdSSRD0DD7L7hz
 sFgJmM0GkzdNKGbWKCPoER94cwkSdXc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNyBTYWx0ZWRfX78As34wZTcUM
 4b6M7zzvRRkcOyOUnxdOHsXLz+buUJqxCnLlZIZAods/TS1J7f2IVQnX04nQosRFEOfnYPGOxIk
 BiO8tL7TZXRuKnyWYvUv6yMAnGSUPIwvWqb49naGD8fBYA/4iAK1O6KVsUfmw8etDnZG8ZGS7tB
 66f3tsz3MAbKGwc7mXH/oIxQPLkkC/2LFJISPhxu4Tys6eshFZ7qECNfLKN1IicwuXDwPybajG5
 r7Qn0ykzATKI+fAunvUycoFwFBlt+Qxcgk6HvqHJ/ybvQ+h/OaadzCDey5m/ijzjm/ANzC6Q14P
 U+HgpDntiZAF0GE8Fz9W678qkwlYXWxciKFbb8wnzgi2yMbcZaZPrl8CiGCHZIJoJtE7QoLmQ63
 qGXyAeuOjUo5PQ6AwaX0ExXt1163u+4RjYy7xOP6kIfgOYGBDo17wOcYbdKXO5ji4McrbotTCoO
 zYy0/qRFFZ6zWoUKUQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230027
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 07:29:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253582

On 12/22/2026 9:43 AM, Zijun Hu via openembedded-core wrote:
> To test BT in KVM on arm64 host with a clearer console, for example:
> 
>   btproxy -u
>   test-runner -u -d/dev/null -k /path/to/Image -- /usr/bin/bluetoothctl
> 
> backport the following changes from the BlueZ repository:
> 
> commit 8615375f6eed ("tools/test-runner: Add arm64 support with QEMU")
> commit 6cb0ee8817aa ("tools/test-runner: Add optional log path to -d for QEMU")

Hi,

I noticed that Patchwork shows this patch as "Superseded", although I
haven't sent a newer version.

May I ask why it was marked that way, and whether there is anything I
should change or resend?

Thank you for your time and guidance.

