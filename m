Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18338.1796899962225687742
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 02:52:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=K/X7aKTZ;
 spf=pass (domain: smile.fr, ip: 209.85.221.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491971ac844so325399f8f.2
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 02:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796899960; x=1797504760; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BacU+iPpNglGU/1M11icYvfAA0QM2FTAy6VBXzNSod4=;
        b=K/X7aKTZCFoFo/1EPHj2/4+05WHmdgS500MKlLTVhkC7vVVQ8a9KCR+PaROYg5/Cs7
         q4SxbZdwTVe+PV30FAeA3F9ec+jesiDQnJGlj+kxD8Fwpdgktfw4uFOWDerk/0Z7npke
         iKRDbKIw+Ikz3e/zvzAUg1/fWE91p9DWsa1IxhTncQHEpaRRuQRbqrw5AVFICn1gZfUL
         4bG0GdJJwwbDgJaMQAkFIu1R4QfeP7cwFzD4x9nxnWnqnHs7nuVLK9H17M8ojvtv5xlR
         mSJHeUr0k+5icwvPPBFWjQHgIoGJsFonADp7aZWspkxdbZ8i/kl2INQ+W1sQ+i5FWs6j
         O3Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899960; x=1797504760;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BacU+iPpNglGU/1M11icYvfAA0QM2FTAy6VBXzNSod4=;
        b=YSh+Tvg61ZR0NK7dhdG5FgsmnmmZoDcj0NzZTTl7NxaTTBK9Pz1YH3BTufdf/GZvZO
         PPxLM0MivR0CcLs8Jv40b/T/dxVemNyzVyCYXrlPFhQQhhjgW8FyhS4GI6XG9zURgEXZ
         D2sAHmykQmLsoYTj3vEQx8YIsgovj0s+tWcl2lTo4mPsaKBRddrtl8E6FSqUnJQ0AOSJ
         kZ4GRW4Yv84rvMygb+ld6IZhAGaAd8NjPqfgORu3xePntDzRED9pM9BsUUvXlkeTBuqr
         2VLEbI3Ej+jRJRPdDAsT4fn/9xzr2LGDfltv/5O/14E0TWhe9ovgDs9wZZ2ol2KGUICu
         k93Q==
X-Forwarded-Encrypted: i=1; AL+hErEwhxg2r967JC0QGmz+FVhpbzvx7Bc+taWywcXdiC7sS2xRN1Ts4FmbBYbZ5D1KkXCD/rUIoc/MrL0ROn3Sk7hSoQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uF9VP/5l1EgUOlsX/DrOsg8Ac8l9fp7+xYMj95H/AGcFJhlNby7
	feNH1/83G4GZVkLOCYigFO+Eu3WADAKwgsVWBWO+xJVB7OAGHSNzBvK5MB+Gi2oik2Y=
X-Gm-Gg: AZFdTZehKyKR8XPYk3ysGNFIjCyoUGG6qtnNidpZ28C1Rgfo5r0hImEJL78FXi5ociZ
	RKIQeldqwBQHo41f0FHeOjAHV/rFKz/E4UBjh04GAPJt4o4eFHltjHU2Xv5DIdvZnoz/gSc1xrZ
	JeHEb+yBNZoEc9gqiCgSpcn3YPVfqhW8VP5UAPYUE/Oen3bTneg5CcCRs64xMJGPSoQPPl9JHgm
	6gh293HBTNg8COadhCkskttW6iWkWga4YcuewC9VVCD2MP7xe1OLIO2wmMmyXrT2iEBNgyQw7pt
	o4B3YSxLMuRoZOIW3cMTAL6SYEOxvVaI0CvkS79s/Gy0YBRyKZ3L4ZHB5CXM69rFq/GIGfFOlXx
	mXDTtyFrL2Bi3IpVabrLVif1CQ5tQGU8FccrcrcY57JzGgdezIXtFKqM17x6L7OeMLw7pEckuok
	yWJoKBkntGlWJbN0H5nju/xXDdPae3xWXSX2/1szIHsYH/Ilpjz/dnVPm7czxa3RfPJCurpc82i
	C8cUB7pZ3Ieo/6UHirJ7yLIU/8hgYxBrFvuoXPwcNEaL9JvWLJ81WMwccbbV8yH3OI3+CYvsdwz
	+ADVF50rAn7x0il0iwkDtk0VurQajazLkn8qn79BK+PE4JtrVgOW+XOjo61ErJVA4q5NVpG5qEe
	VmHJz04aGnLDU+bly
X-Received: by 2002:a5d:5d89:0:b0:488:7dc6:4e9 with SMTP id ffacd0b85a97d-4e04737de41mr10579919f8f.10.1796899960552;
        Thu, 10 Dec 2026 02:52:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm12553245f8f.40.2026.12.10.02.52.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:52:40 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 11:52:39 +0100
Message-Id: <DNGZVHL0IX4V.Q3ZBLV0433A3@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH 1/3] busybox: fix CVE-2026-38752
From: "Yoann Congal" <yoann.congal@smile.fr>
To: "Yoann Congal" <yoann.congal@smile.fr>, <dkelaiya@cisco.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261016065314.3923094-1-dkelaiya@cisco.com>
 <DM8WCGGVI4ZL.3I5WIFP214YLF@smile.fr>
In-Reply-To: <DM8WCGGVI4ZL.3I5WIFP214YLF@smile.fr>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 10:52:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252499

On Mon Oct 19, 2026 at 4:49 PM CEST, Yoann Congal wrote:
> On Fri Oct 16, 2026 at 8:53 AM CEST, Darsh Kelaiya -X (dkelaiya - E INFOC=
HIPS PRIVATE LIMITED at Cisco) via lists.openembedded.org wrote:
>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>
>> This patch applies the upstream fix shown in [1].
>> The advisory identifying the fix is referenced in [2].
>>
>> [1] https://lists.busybox.net/pipermail/busybox/2026-June/092351.html
>> [2] https://nvd.nist.gov/vuln/detail/cve-2026-38752
>>
>> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>> ---
>>  .../busybox/busybox/CVE-2026-38752.patch      | 83 +++++++++++++++++++
>>  meta/recipes-core/busybox/busybox_1.37.0.bb   |  1 +
>>  2 files changed, 84 insertions(+)
>>  create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.pat=
ch
>>
>> diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-38752.patch b/me=
ta/recipes-core/busybox/busybox/CVE-2026-38752.patch
>> new file mode 100644
>> index 00000000000..52cba2417e7
>> --- /dev/null
>> +++ b/meta/recipes-core/busybox/busybox/CVE-2026-38752.patch
>> @@ -0,0 +1,83 @@
>> +From e886726a2f0ad397666687a5fc65c4e80240f964 Mon Sep 17 00:00:00 2001
>> +From: Sanghyun Park <sanghyun.park.cnu@gmail.com>
>> +Date: Tue, 16 Jun 2026 12:16:05 +0900
>> +Subject: [PATCH] awk: fix stack overflow in evaluate()
>> +
>> +Recursive awk functions can keep re-entering evaluate() until the
>> +process stack is exhausted. Track active function-call depth and report=
 a
>> +normal awk error once the limit is reached instead of overflowing the
>> +stack.
>> +
>> +CVE: CVE-2026-38752
>> +Upstream-Status: Submitted [https://lists.busybox.net/pipermail/busybox=
/2026-June/092351.html]
>> +
>> +Signed-off-by: Sanghyun Park <sanghyun.park.cnu@gmail.com>
>> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Hello,
>
> For the whole series:
> Those patches are needed for master and blacksail.
>
> Also, I don't like using new "Submitted" patches in stable for maintained
> project. I know busybox maintenance is not ideal right now but maybe we
> should ping/help upstream to get these fixes merged?

Hello,

I will now drop this series. Please send a new submission if the above
situation changes.

Regards,
--=20
Yoann Congal
Smile ECS

