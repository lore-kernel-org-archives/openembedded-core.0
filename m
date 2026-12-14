Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71458.1797240021755574355
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 01:20:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ds2py0F6;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so31553555e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 01:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797240020; x=1797844820; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qg/2K2/BAGOHqJrlW3LyKAz6N18NjxfTRhQA2GM3v7Y=;
        b=ds2py0F6qXpMaoePeguX4s+WaBEtni+pk9F0rA8OPlH3mnnYv5ECjHlX5Tr9I9eQk1
         SlfZeUCgxvDff18/cGwrMUKY/6/zyhvquHfI9GWz07Yjg2MRWITdHTx+/f3XoswGkxLW
         LY+7vPVj/hrHk6A7sfCTtSbHSqBRkSuipFJwwAbJiKEUH9IpHPlhIaJjcdbJlm7xEzgp
         t6OC4m77dPlvm4CBqr36VLawG306bm0hdhnaFL/EG+O/2mL8XhVWJ8iZgLrvmW62cEub
         aPUelUB1RVBilts8TyvQrnzHGS3u4zGGrejnfyGu2oVjpRkg5v9DIyjgnLfvgiFd6Mlh
         dEYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240020; x=1797844820;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qg/2K2/BAGOHqJrlW3LyKAz6N18NjxfTRhQA2GM3v7Y=;
        b=d8V2uwMLAeZlxl9RnTmCPjEpCfhGpOyugJISOhffBVYt1ceiC1iVAqOLiPrm4X56NQ
         vEuwCI51D6GO9jiRME5EhlB1gzvPypb0b4vXUb/Kbc7ciF2OzzAdUfMUmB9vJ/UGI2p8
         UH9NdP9CAE0gtrquIpGPZrVXm38EXW8yTRUvfVUT1guZq8akm0pUz98z67RlZCPdksRf
         fxcudZux9DGctnXmZJLdcHFmPUFHqIyzpDlxm47Z8K9rBRpytMkthckSwRXBiKL7Hoat
         vi25f+wsnKOS0tq1lQ/0HC8ueHSJkfGXPg7kOQMEIbclnrsQuCZn0pQS/pd71MpA9PMu
         +cIQ==
X-Forwarded-Encrypted: i=1; AL+hErEgKLPLdu5wmsojyX72V9EWCM5PiTccBOYFq6k1rw99Mh1I9g/kcCJWW49GprHBbuYQCxEPSdsXXZyT+5G63d2Iig==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8/Z4MmGzfYqAzzKSrCf99tB/H6qxFqe1vPU2S6+BSUxP1AEuAr
	/NJLJvkJD95pN0YfQlSUHviAU7wGaO1FWw1yjiiJUS9Ycp9Edx+xVR+t4QZ0D/1Ftbk=
X-Gm-Gg: AZFdTZdKxEDTlUcmGaz+eAcZIDw+JBVp4QqCZ7xyuEl1V/DG6VWcEFSduB6ObN2YFHi
	4kmqW7OF71ytfe3v0aQFjo2haF+rwwr7BCEuI+QZMH1OWsjuH3HqrpCAKlagGeqeQB5gxRl7ev6
	wEjcFSKpi8ejbMpk3nI60aMRKYqSVli0Rb7oVWe3/p+e9ujaxVNDqmWNBm/+lhF4LWVrF4aIyxF
	X98bSp+k/pRmFXUlysOTuXamwiT58KbtaUuWl2KWaIlNQdrJwAW8WeFT3+UOj4SkH8phrRmvGfG
	2No6LPeSWiEElUx107adz2tBB8j/X/tc4f4L6FlUY9g4dFXSwdzb5WHAtHY5xhxEDsW6L3O4gJf
	/qY2Ay3uU/dlNAmx3ObyYAlTZlCH4djsrAp9fYjsfHG7HaIcLn9TKVXIb7jJUg5CdSkeKIbcIae
	xxCLqwfukCCT+y7ElF1+S0uc+L9EMSMwi+Ze5C2YXOzVo18FSamn+D+6BjGgy/+igrTWO0am1E0
	6BIG4krhrENKh+d6WPOCBoII3b9fENVrRl47mwepgkw1PsHIMm7uv+yt89YthjxGgLQ7rpPi3Vo
	BlYbIV4piU1leQYaFKHfnh0RmjdG9w65RFX8pyEjZ8js4naa/Ou3pOvyXU80RRoaVK2dFoMvcP+
	YI/BZiVRerM8NpwbK2s7Ma+flEdsH+utr/unrOtl440zKL4MqD6wpU6WKOyOq/rK40LAdbw==
X-Received: by 2002:a05:600c:1d9c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd7f346a6cmr55196535e9.25.1797240020165;
        Mon, 14 Dec 2026 01:20:20 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (2a02-8434-bfe9-7501-cdd7-1f5e-0fa2-9d0f.rev.sfr.net. [2a02:8434:bfe9:7501:cdd7:1f5e:fa2:9d0f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm225567745e9.15.2026.12.14.01.20.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:20:19 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:20:18 +0100
Message-Id: <DNKCEY95TBEQ.2Y3XJURV1CS7C@smile.fr>
Cc: <cheng.jiang@oss.qualcomm.com>, <wei.deng@oss.qualcomm.com>,
 <shuai.zhang@oss.qualcomm.com>, <xiuzhuo.shang@oss.qualcomm.com>
Subject: Re: [OE-core] [wrynose][PATCH] bluez5: Fix use-after-free in
 connection_lost
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: "Jinwang Li" <jinwang.li@oss.qualcomm.com>,
 <openembedded-core@lists.openembedded.org>, <yoann.congal@smile.fr>
X-Mailer: aerc 0.17.0
References: <20261124021709.3368726-1-jinwang.li@oss.qualcomm.com>
 <DNFBACLUPXAN.15Y6IYJUI3XNJ@smile.fr>
 <5f63e872-fa94-4f29-ac60-c8129edc2173@oss.qualcomm.com>
In-Reply-To: <5f63e872-fa94-4f29-ac60-c8129edc2173@oss.qualcomm.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 09:20:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252751

On Mon Dec 14, 2026 at 9:57 AM CET, Jinwang Li wrote:
> Hi Bastien,
>
> On 12/8/2026 7:23 PM, Bastien Jauny wrote:
> > On Tue Nov 24, 2026 at 3:17 AM CET, Jinwang Li via openembedded-core wr=
ote:
> >> A sink may start reverse discovery when processing a remote stream
> >> configuration. If the signaling channel disconnects after the stream i=
s
> >> configured and discovery holds the last setup reference, stream cleanu=
p
> >> frees that setup before the pending discovery callback runs, causing a
> >> use-after-free.
> >>
> >> Complete discovery with the disconnect error before releasing streams
> >> so the callback runs while its setup is still valid.
> >>
> >> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
> >> ---
> >>   meta/recipes-connectivity/bluez5/bluez5.inc   |  1 +
> >>   ...ix-use-after-free-in-connection_lost.patch | 43 +++++++++++++++++=
++
> >>   2 files changed, 44 insertions(+)
> >>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-avdt=
p-Fix-use-after-free-in-connection_lost.patch
> >=20
> > Hi Jinwang,
> >=20
> > A few remarks:
> > - could you reference the commit it's backported from? You can look at
> >    other submissions to see how it's usually formatted.
> I've referenced the original commit in=20
> meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-=
connection_lost.patch.
>
> > - is wrynose really affected by this? The original bug seems to indicat=
e
> >    that it depends on certain features to be relevant.
> I found this issue in the wrynose/master branch and reproduced it in a=20
> PTS test case. If the devices disconnect before the discovery response=20
> is received, the crash occurs.
>
> > - we have an "upstream first" rule that would block this if blacksail i=
s
> >    also affected. Can you please check if this is the case? And submit =
a
> >    blacksail patch if need be?
> This patch has already been merged into the master branch. And I can=20
> sent it to blacksail.
> https://github.com/openembedded/openembedded-core/commit/7ba11107098869f1=
41890305e88d95559c424bd2
>
> >=20
> > Thanks,

Hi Jinwang,

Thanks for the clarifications. I will just ask to rewrite the commit
message a bit. I would like to see more of "why the backport is needed"
and less of "how the (original) commit fixes the bug" if you see what I
mean. What's important for traceability is the integration process more=20
than the bugfix (that already has been justified upstream).

Blacksail would be needed indeed.

Thanks,
--=20
Bastien Jauny
Smile

