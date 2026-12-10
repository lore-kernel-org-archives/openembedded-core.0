Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18492.1796900650106747624
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:04:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=mtait5/f;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso4780075e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 03:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796900648; x=1797505448; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pt1QQ2lXug9R7dE13M3N1FBTBG0nLa2wWZg8tAwbrwo=;
        b=mtait5/fJQNpDm/L1FyHZPj5eIuruYvyKcnwV9uAaM9XFOtrPXFupxwgAImEj4tlON
         RsCJzqU00oWKZPcXLF3hUKobldbCByWyisweueoujIDmh1iuOaCT4uh+M4BEg5VdzsWC
         MuZyJ00Y8nMRKKkpYM458nJ3/LPPFYvY/ruekMoQENpiZFAueme+pT3A2jx8cewFqSOk
         Fkx+mMwP1tjNNKdK5jBQB8tbTW/PNm3uMCqImgpAzzCG5Wh3jLpx0wvzjXLWpToQQU2M
         h4hxU0ZuG/OXMFs+xev8dUfGxTpxyH+lDcBsgdb09E9jdm4NVOIpPpw1JzAswDtvVUFk
         2kcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900648; x=1797505448;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pt1QQ2lXug9R7dE13M3N1FBTBG0nLa2wWZg8tAwbrwo=;
        b=mIAPAOHc+vTvh+dNCp0BqDWwPb9VoutPkFxoF//6zJ8L+OQazHD3SgWXcFI9cKpB+N
         LcUQlvvshf/FYjmOIJQKtelifVPAReL11AjnibL4BD/6NZvcpBjgEMfTcZ9EO3odq9F6
         +PfF13ZHGeuNzrDFvj8OxFfY72PfiUhXejd3jxwyEiScVG7LvBbxMjITPFfmlJb1Th5/
         1Oz5TEcwKTgvYJAZ6OzLaB7ESdcNN5lrKALSuZ892HzAV/KJkjmOBNs4lLrIVQ7mT80d
         eY6taBuxP5pHono06BlWgFc2j4epPLMBNpmHOYXI77x1/WDNdR3IFomrWA5ngGJPLhRO
         Macw==
X-Forwarded-Encrypted: i=1; AL+hErGzR/Y4/E79eQP7lHriYfGkrtCmIVFvaWZ1q0eu/AjsiCpXXSxjlSmQrYmjgarEUu1v7u43HMRrlf0TVrz5O5ScXw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+bRuJ88TOHkOr18JtqtF/L9pwS/TJwaFarI/naWEeq/Eop/9vi
	bik7Zsf0l2Qhe5SVE6NzhTapdJRc6lz2jXF78+01k8cpXc87kBy4Mtz6XHp5q90PsSA=
X-Gm-Gg: AZFdTZcl/Hncc5TWLh/OLJZfRnGK7pORafPqoO1BGMzvbc44TPhcO8S/W+SiO5YqFLb
	BgMzX/5FAwfM6IBBY1mKXkRNPKy2Pac/5Qmwxp1FNZral0TLiAZl8ai1GRqRlkQCOyNEZsZCj3d
	BV+0G7WbecTMNzJypN5+5tCt5+MrQYrBE9bU/YWAOiKM0cSndG9wPUjaiJKBJPke6URUJUQ6g9A
	faaK41+fNZ+sBcynMLA96bkn22wmQbdLvcfKl+mI23plcrHgmovmVW00YqjaPP9X+NiEfyza72Y
	cHpePjPjCAxOpTxqOvkNil2NIt4OoiZYTzXQduWoQy9AFoyLvfG3vkRMzKVbyn6TcQvVCSZS/Up
	VYXCQQCzxGw7hmw/504mcbJ7e3pAcBiDWSP1ULG+VEMQ+rVk5LoXZeYHz0lt2JGcMQ3fpfdfhjW
	T7YfI6Njshn76gGSMRERtHzrR25NMNTnuqD9e62rjtGxtIDhEL6heSgtKcLw9LLQQvQwMVC1A+k
	8Bx/jvXbil3TLi6P9GoqGPSwTMv1DBGuJSZraCyYj2Szb7exHHJVUkRDU1GYcs6WZk+8NUyscYK
	zpxZbFesVZ91m2z3hv8bmAKkB7Bm2d8rTCAkU5zp/bKgGm6NBd1Z79VNrzzYPQpM7WuJ9fiM93C
	clax9UJVGmuv/EXju
X-Received: by 2002:a05:600c:1daa:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bc1aec999cmr34487225e9.20.1796900648314;
        Thu, 10 Dec 2026 03:04:08 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm47737325e9.10.2026.12.10.03.04.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:04:07 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:04:07 +0100
Message-Id: <DNH049K0HGLW.24YG7ZUTLKA1R@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH 00/12] curl: Security fixes
From: "Yoann Congal" <yoann.congal@smile.fr>
To: "Yoann Congal" <yoann.congal@smile.fr>, <dkelaiya@cisco.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261104073627.302002-1-dkelaiya@cisco.com>
 <DMW79VTU7UZH.9OJQQU5DBTZL@smile.fr>
In-Reply-To: <DMW79VTU7UZH.9OJQQU5DBTZL@smile.fr>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:04:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252501

On Mon Nov 16, 2026 at 1:14 AM CET, Yoann Congal wrote:
> On Wed Nov 4, 2026 at 8:36 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHI=
PS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>
>> Backport eleven security fixes to curl 8.19.0 on Wrynose and add
>> a configuration-dependent status for CVE-2026-19931.
>>
>> This series applies on top of my submitted five-patch curl v2
>> series, "curl: backport security fixes" [1]. Apply all five patches
>> from that series first.
>>
>> The source fixes address proxy authentication, AWS SigV4 reset,
>> HSTS imports, control-response processing, cookie-jar loading,
>> GnuTLS sends, IMAP APPEND, TFTP direction checks, hashed known_hosts
>> matching and HTTP/2 push-handle share ownership.
>>
>> The CVE-2026-92386 backport includes the upstream correction for
>> serialized cookie-jar record limits. The CVE-2026-87865 backport
>> includes the follow-up that avoids repeated known_hosts scans.
>>
>> The CVE-2026-18924 fix replaces the earlier Wrynose submission [2]
>> that failed compilation in the pull review [3]. It uses the available
>> curl_easy_setopt() share setter with a CURLSH * cast instead of
>> Curl_share_easy_link().
>>
>> For CVE-2026-19931, record not-applicable-config if either krb5 or
>> negotiate-auth is absent from PACKAGECONFIG. Builds enabling both
>> options retain unpatched status pending a source backport.
>>
>> [1] https://lists.openembedded.org/g/openembedded-core/message/248493
>> [2] https://lists.openembedded.org/g/openembedded-core/message/245495
>> [3] https://lists.openembedded.org/g/openembedded-core/message/246648
>>
>> Darsh Kelaiya (12):
>>   curl: fix CVE-2026-86414
>>   curl: fix CVE-2026-86409
>>   curl: fix CVE-2026-87862
>>   curl: fix CVE-2026-92387
>>   curl: fix CVE-2026-86412
>>   curl: fix CVE-2026-92386
>>   curl: fix CVE-2026-107928
>>   curl: fix CVE-2026-87864
>>   curl: fix CVE-2026-92389
>>   curl: fix CVE-2026-87865
>>   curl: set CVE_STATUS for CVE-2026-19931
>>   curl: fix CVE-2026-18924
>>
>>  .../curl/curl/CVE-2026-107928.patch           |  40 ++++
>>  .../curl/curl/CVE-2026-18924.patch            |  57 +++++
>>  .../curl/curl/CVE-2026-86409.patch            |  88 +++++++
>>  .../curl/curl/CVE-2026-86412.patch            |  34 +++
>>  .../curl/curl/CVE-2026-86414.patch            | 155 ++++++++++++
>>  .../curl/curl/CVE-2026-87862.patch            | 147 ++++++++++++
>>  .../curl/curl/CVE-2026-87864.patch            |  55 +++++
>>  .../curl/curl/CVE-2026-87865_p1.patch         | 225 ++++++++++++++++++
>>  .../curl/curl/CVE-2026-87865_p2.patch         |  89 +++++++
>>  .../curl/curl/CVE-2026-92386_p1.patch         |  33 +++
>>  .../curl/curl/CVE-2026-92386_p2.patch         | 146 ++++++++++++
>>  .../curl/curl/CVE-2026-92387.patch            |  43 ++++
>>  .../curl/curl/CVE-2026-92389.patch            |  56 +++++
>>  meta/recipes-support/curl/curl_8.19.0.bb      |  16 ++
>>  14 files changed, 1184 insertions(+)
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-107928.patch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-18924.patch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-86409.patch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-86412.patch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-86414.patch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-87862.patch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-87864.patch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-87865_p1.pat=
ch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-87865_p2.pat=
ch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92386_p1.pat=
ch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92386_p2.pat=
ch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92387.patch
>>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92389.patch
>
> Hello,
>
> I think there are a few issues with this series:
> - patches 01, 03-07, 10/12 are needed for blacksail but no backport was
>   sent for them (I don't think the curl upgrade master did is OK for
>   stable)
> - 8/12 is a duplicate of an earlier patch=20
>   https://patchwork.yoctoproject.org/project/oe-core/patch/20261030085350=
.13089-1-adarsh.jagadish.kamini@est.tech/
> - 9/12 is a duplicate of an earlier patch=20
>   https://patchwork.yoctoproject.org/project/oe-core/patch/20261030095124=
.32916-1-adarsh.jagadish.kamini@est.tech/
> - for both I plan to continue with the earlier patch, please
>   review/compare it with yours to spot issues.
> - I took 02, 11, 12/12 patches into my review series.
>
> Please shout if you disagree with the above
>
> For reference, patch number <-> CVE:
>  [wrynose,01/12] curl: fix CVE-2026-86414
>  [wrynose,02/12] curl: fix CVE-2026-86409
>  [wrynose,03/12] curl: fix CVE-2026-87862
>  [wrynose,04/12] curl: fix CVE-2026-92387
>  [wrynose,05/12] curl: fix CVE-2026-86412
>  [wrynose,06/12] curl: fix CVE-2026-92386
>  [wrynose,07/12] curl: fix CVE-2026-107928
>  [wrynose,08/12] curl: fix CVE-2026-87864
>  [wrynose,09/12] curl: fix CVE-2026-92389
>  [wrynose,10/12] curl: fix CVE-2026-87865
>  [wrynose,11/12] curl: set CVE_STATUS for CVE-2026-19931
>  [wrynose,12/12] curl: fix CVE-2026-18924=20

Hello,

I will now drop the unmerged part of this series. Please send a new
*rebased* submission if the above situation changes.

Regards,
--=20
Yoann Congal
Smile ECS

