Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36959.1796220887438040824
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:14:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jcgN1fsP;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso11727284f8f.2
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 06:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796220886; x=1796825686; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaUkmSzYtNfWAJyyc3fPGm8Wq2F0PZl+D3siGSsuOnM=;
        b=jcgN1fsPpTiXY+F2rxmuOCPMzM54356MTlqbBZgtvY3A650o2ib0vDBTdExLMATgsm
         XBHBqV2koXOjgK/p6NxO3y9dQhzccMYdBQ/aBdhMWcf/NdHtN7879cmbK4nvrijIh0G7
         hI2VLokJ24B7Ib+VuxmkbaOTCI1T/dpjk5GC3PxN1w4aCXY2EVQ9cn5ZLeC9iJDk0/il
         WBg1dktBjpefWwIhOOoSVn6MvoSj0etP5+OwRAJ399gZ5JTgIZvRho7mY918yTQsyxVP
         TjkNG91Sj878MbYaH4ia291H6PShG/VzOae1NE5SmW+8An3OruSBgFDhB/ydlu2i5r00
         +h2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220886; x=1796825686;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaUkmSzYtNfWAJyyc3fPGm8Wq2F0PZl+D3siGSsuOnM=;
        b=rZAsHf9HtqTsYWRU4QpS9ZNXhTrK7UWH9jmwUbcUlANv2D4obzzj9vfesx05j6TAtX
         4akjDB7akGHW3Hakns+9T/OIUBitigHp6EnjqJnaN9xF61mzUF5Q1+KujN1hYLQgaXQm
         W07ptY33AurzwX2g3FDScFomQ6uQ5ZqRSSaJz8DmmwWX/U2dF6XEFjCvxQPQjioSOep+
         CnVxxQuA/XkhqvAOIM+UZWyMEzjse8LyRhccy4AL+D9z/O5JspNvGwN4fFDSfP9Zn6HV
         weWP8yyLos0DdzUe4a7qUGhcSj8C5CPI03r5LPiEr41WQg3dTG2lC32Bmf7e2/OPTyms
         kuJg==
X-Forwarded-Encrypted: i=1; AL+hErHJXsZ/N7P4eQYHwDsaqHlxiJbeKk5xinvltH+0/pb3ShcdE995goNoQ8qvISnU2oXBiEsEEgvcOCXWuPBjT5UHew==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8Sv70w24eBaDlBz/Nl/RV4RhO+gV9XVrN9qZleH+Jt/TDalN/4
	4WixhZt4EV8uNUUJmuo9h1g8upUYeA/9xNE8yQ6b1hnv3aokDRGLNiSIWowJRCnwkgc=
X-Gm-Gg: AZFdTZcKat0mI7lxBKbktLN0Wq306/GXuT1yRXRswlMYGcXIgb9R80+WZIjsuDgOAXw
	VkU0Q8RZc7hXj57JpXyUrscxG4aaWXtynfclzcHwkwXw8i7Q811jgby+Dl5Si2SumA5Ztrbc8GT
	yostKnTrOhwjFrZYDRxhsGu3djCNjAYSHeAX59e5RybP0UuOR6AX8L55aTkMT1wE4/izsijgBdW
	vWqx3KriY6MgQxhcVpkFqw2zsST3GPuMN5iAlY8Ov6h6O9/FVY1B//R4i6MBv0SoXB5ZNx1cAaA
	SgSg3FLRgj7HO0ubu4E+UUiCEXx/tesFcWY7GgfXKnTXl0opsY2ctVe9i5jA7l2gzqNdKOX2wSD
	eh+yeaR7VESAIdksI04qatf8gjhkJdqF3uLaxG2PEXX/0/L5+XIbDtm9ErqBg2r0QH5vPSiNmQH
	NLoU7s6dD02pJqUWdfgxmdp8nRXjyMRmMxiLtNaOjUFI+nSIf7ph3zyhM0ZwhuY25ph8eRnlWDL
	rTJGX8EWlZ3W9xmrPpnSThfYNicN2ba98zvqCQ9gz0IOXbqphK6VI74KX2++hBbFpBFx1j7ifMX
	9NpH7kMRNGC2QyxjeiluVyrF+rStjxZOlnGwZK1NFSBKuSl/+3FJsoI5bt5eeu1/dGgDq9JLruQ
	Rfq4NEPgAwluWj3KcDw==
X-Received: by 2002:a05:600c:3d05:b0:4b8:d17e:da27 with SMTP id 5b1f17b1804b1-4bb88930872mr843674105e9.27.1796220885719;
        Wed, 02 Dec 2026 06:14:45 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00f9b2b638fc091846.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:f9b2:b638:fc09:1846])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm715579545e9.2.2026.12.02.06.14.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:14:45 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 15:14:44 +0100
Message-Id: <DNAB5UQL9ZCC.KS3BQ6R1K89W@smile.fr>
To: "Yoann Congal" <yoann.congal@smile.fr>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][scarthgap 04/37] sqlite3: fix CVE-2026-119373
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <cover.1795798718.git.yoann.congal@smile.fr>
 <107ffa6bb98cbb394bb881f60ebafdffee797922.1795798718.git.yoann.congal@smile.fr> <DNA9FH3ONJDV.3HW22GGBPLKM5@smile.fr>
In-Reply-To: <DNA9FH3ONJDV.3HW22GGBPLKM5@smile.fr>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 14:14:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251837

On Wed Dec 2, 2026 at 1:53 PM CET, Yoann Congal wrote:
> On Fri Nov 27, 2026 at 6:48 PM CET, Yoann Congal wrote:
>> From: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.costa@boot=
lin.com>
>>
>> This vulnerability, marked as High [1], was fixed upstream [2] since
>> 3.54.0.
>>
>> Backport the fix to sqlite v3.45.3.
>>
>> [1] https://nvd.nist.gov/vuln/detail/cve-2026-119373
>> [2] https://github.com/sqlite/sqlite/commit/e1c9934f9f11a499029abb020ea7=
15a08970da80
>>
>> Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.c=
osta@bootlin.com>
>> Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
>> Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
>> ---
>>  .../sqlite/sqlite3/CVE-2026-119373.patch      | 48 +++++++++++++++++++
>>  meta/recipes-support/sqlite/sqlite3_3.45.3.bb |  3 +-
>>  2 files changed, 50 insertions(+), 1 deletion(-)
>>  create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119373.=
patch
>
> For my own tracking, there was review on this patch:
> https://lore.kernel.org/openembedded-core/PH0PR11MB7616D086D123CA668099DA=
27D3422@PH0PR11MB7616.namprd11.prod.outlook.com/#t
> and a new version sent here:
> https://lore.kernel.org/openembedded-core/20261201135422.739530-2-joaomar=
cos.costa@bootlin.com/
Ultimately, I took v3 for Joao's patches in my branch.

Regards,
--=20
Yoann Congal
Smile ECS

