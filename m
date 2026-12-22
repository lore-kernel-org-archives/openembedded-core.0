Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70479.1797927302557571608
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 00:15:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=BkYEgndR;
 spf=pass (domain: smile.fr, ip: 209.85.221.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed488691d9so278883f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797927301; x=1798532101; darn=lists.openembedded.org;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HnYfJS57cYAii3ujP9A6x1hz6hPlxWBuQ5EYhuB7A5g=;
        b=BkYEgndR8wjotK/TUYmBOYriJQzcfywhEvdwvxWewJ27IiT1JbKoRlZmqU0oAADxon
         LwMga3xPheUdDGw8v9eXnCN6DyAfKh9BKCujbmpDMjl3EV+xbKuP6Ot4t0J50GLfeaQZ
         idj3mDgMR4Hc1DsfHm91KBjRQwOxYvABShmObDAMaA2soQAC/c+zxFCra1MRug2JyVIu
         ngEC0L9F2CyOQSGvR2ML09tZ8J+2UYxDS5FPJuMJn5aX0F0iSM3jP7RR2RK2SS32SJs3
         NxKWhhkgaQb2mLf6o9aK8V885G+xc7R4XoXFbckKL2qDpghUZXKGFYbue9iwPOMGfi1z
         KrNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927301; x=1798532101;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HnYfJS57cYAii3ujP9A6x1hz6hPlxWBuQ5EYhuB7A5g=;
        b=S/oZAX0YEHNXjtpkkO7ngW7SSjw2EEdeTb1675zzZs6+eTD3Dw41ANyuapyN8U1j+h
         a7mhihgrL9tFQVhkd53J8/9H+WbPE8yJSIUHdfVhFyYHl6zqnfHVJXnkYhz7fNDSKbAM
         1xgfBw4vRMKye/SBU8AOcNkGy/RidbTRIc4XNtl58ruik+umfs3M5rHuQ0lizglK/s5Y
         TNSi9b139m19QaWoxjrDs/28ByQhxF/rCPpnUygCiffBVxKU0mON29Zt2RiBmmth5rrX
         HszG+sW/PAU6VDor8ED+qI/371lxJdaVwbYv3nXlemGJkoVwQvj6jGReEhprshqkH0gW
         jOQQ==
X-Forwarded-Encrypted: i=1; AL+hErEfr2Frt5fiRxq4AO+Y0g+JtCY96tjWUg26MvIqOnkzRav46qdVKHZebrUMeDKqEFyJ96aa0SimahtobJ+S5TD7wg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGozd/AcVTA0ylVRFEBdooKaeWBnbzfQdJQE+Knua9c1xDufZcq
	iGf7nqoWqi8dovXy6T1JrbkXoj2TMM31ylCGXqxDQXWci3jH7qGRm7RxVVxWvPpW0sw=
X-Gm-Gg: AZFdTZfnWOA1Yk9j13YS9nIz8MpTjFRXlgDe6T+BVnOZBjKExNMbimAbrQzAkRl54RX
	oiW7yG9cftDnT1GoZeCPmlTdbieBG4uiWEiqLo0MPTbRBtrkDY69H/QP6Ysden4swBkCfA/XJ0G
	raTRwdMweiOWBiCLj4imcWvRF0o/ouWT5dWt995i7/NbYLW9oqX9zRIZ26A+jLIl8E/trP/fCj0
	M7fVsZrHeTpe67A3UE1Y7BbEVSK59JI1l+bDtctn1e1eC03Cj6XmG34CtUrIE7ye9XmcKYWOqXT
	Ba46rlmoI0MLEb2BbAiM6aG9lwzOrOjgjsOkGMIGmEoxo21cvm9aI7IVKrKdq7pzVbrN1wwIkGe
	/3M68Y6t6nHD8Cwhby+gTcvHHRE+y1FmrkBmhtfv+vhMtickROkECbtDxt7k9hI0bsYSGQ41yCo
	Xt+Ci/oL/EAhlw500+D9rS6M3jePo+TGSzKZEmU5GO1Zp3Sw0GJ9pyl4OHi8cqjiiaOiG89p3Kv
	qhYAsdWJ5gnYnsnMgXzVa2URS7/mJhcFNGBOjU0H/NUot797QnMy+3E7g9mOYllJOXqZDN7VCyO
	FFtIzQTExwc3OeGMog1Ys36RHUsUev9eFktFzzzt/qSacwg5bs3DLBVOuQ5SiyBMqycqtDG2jOh
	IacWfQ9Lw94X46NbvRfOIXyL6sulqnyCzkM9prg==
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id ffacd0b85a97d-4effe7bd73cmr2030628f8f.28.1797927300952;
        Tue, 22 Dec 2026 00:15:00 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm21582273f8f.44.2026.12.22.00.15.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 00:15:00 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 09:15:00 +0100
Message-Id: <DNR41B7YJDVM.UI0EIOZLCSMD@smile.fr>
To: "Jinwang Li" <jinwang.li@oss.qualcomm.com>,
 <openembedded-core@lists.openembedded.org>, <bastien.jauny@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH] bluez5: backport obexd
 phonebook-dummy and NewMissedCalls fixes
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <cheng.jiang@oss.qualcomm.com>, <wei.deng@oss.qualcomm.com>,
 <shuai.zhang@oss.qualcomm.com>, <xiuzhuo.shang@oss.qualcomm.com>
X-Mailer: aerc 0.20.0
References: <20261215025744.3578898-1-jinwang.li@oss.qualcomm.com>
 <b2c1a5c3-5c8c-4623-a922-1b49172c78e2@oss.qualcomm.com>
In-Reply-To: <b2c1a5c3-5c8c-4623-a922-1b49172c78e2@oss.qualcomm.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 08:15:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253553

On Tue Dec 22, 2026 at 3:23 AM CET, Jinwang Li wrote:
> Hi maintainer,
>
> On 12/15/2026 10:57 AM, Jinwang Li wrote:
>> obexd sends the wrong size for the NewMissedCalls field of the
>> Bluetooth phone book (PBAP) protocol, and always reports 0 for it in
>> the dummy backend. This fails the Bluetooth qualification test (PTS)
>> PBAP/PSE/PBD/BV-05-C. The dummy backend also leaks memory on every
>> contact it reads.
>>
>> Backport the fixes:
>>
>> - obexd/pbap: Fix NewMissedCalls parameter size
>> - obexd/pbap: Report NewMissedCalls for mch
>> - obexd: Fix FILE* leak in phonebook-dummy
>>
>> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
>
>
> just following up to see if there are any updates on this.

It was part of my review series sent 2 hours earlier. I expect it to
merge tomorrow.

As a rule of thumb, please wait 2 weeks before pinging a patch. Before
that, the most likely is that I've not reached it yet during my review
cycles.
Also, you can follow patch state on patchwork:
e.g. https://patchwork.yoctoproject.org/project/oe-core/patch/2026121502574=
4.3578898-1-jinwang.li@oss.qualcomm.com/

Regards,

> thanks,
>
> Jinwang
>
>> ---
>>   meta/recipes-connectivity/bluez5/bluez5.inc   |   3 +
>>   ...exd-Fix-FILE-leak-in-phonebook-dummy.patch |  47 ++++++++
>>   ...ap-Fix-NewMissedCalls-parameter-size.patch | 110 ++++++++++++++++++
>>   ...d-pbap-Report-NewMissedCalls-for-mch.patch |  74 ++++++++++++
>>   4 files changed, 234 insertions(+)
>>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-=
Fix-FILE-leak-in-phonebook-dummy.patch
>>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-=
pbap-Fix-NewMissedCalls-parameter-size.patch
>>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-=
pbap-Report-NewMissedCalls-for-mch.patch
--=20
Yoann Congal
Smile ECS

