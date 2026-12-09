Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.357.1796836143624386262
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 09:09:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Ozl/GRj4;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e3b22e971so680802f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796836142; x=1797440942; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhPlJBOfTUMWKj51BFUJTQb0GxYDSDGnUiSot/S3OSU=;
        b=Ozl/GRj4T2kODNAPg2nRGqJ32YwAyff2oo4Hvo2MroZIPduW4+5qTgu5SZ4BYc3tqY
         jgiTjLr59VhVTSCuDTdjz6JVj2Jif25rw0LHZHAiZ5ZrDrVGwbp/F/qUcjL4v8YPB3qY
         cCxJXVk99aERCJMbPTThID1z56jTvlGwUCO2RGI4+1LWWrGuhiPv8UV9UhrvyMKJJNfF
         wGifnkDu6qnbh7FIPZebgrL/GZqMMndwmFYlfZKGxAIkqX/6dDFv9XzRjHMU0QhkGJE0
         9z6k6bROVm2jBJf/jnEKifmAzpsJtkgjyeAr4sh97UJv+dwsGGk4URy8Tu6ATVN2+oIp
         oPNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836142; x=1797440942;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KhPlJBOfTUMWKj51BFUJTQb0GxYDSDGnUiSot/S3OSU=;
        b=p4Wvk0Vu4NAYoyY+IVpl8S2ahvxAPQRbteqqd37j5nkbR7/gA8hDwl7UlXC8lIx+rI
         /b2e7aZoTZfjtO0DdTpSLe2X84+l4zpxJsEN6K4qJdJJgxiCirRc2+UIvQokzPlrXanT
         SssrXUPfXJGIU8hUbX/jk3vf2Iex0eSiapQ/Qrv1NPK2iAOzfa+PjdkfoJ5mI936L9qz
         cxNpzXe4VqWXr2fyFNUXzdpp45aka+0S6ieCOlOs214Ec0qE7Vb0BXgq2IlsG66cjCMY
         nzdkaBFZ5vcNOdxIkSUyEnKpLsEex0nZVtCxTW03b8402j/j1iEZ93EuYtgcSjecxyoa
         Wj9A==
X-Forwarded-Encrypted: i=1; AL+hErEfh+Vxq4VtNXjXJGD3fx7TNxLJ3zJw5UD7ftU4FrnHubE3FERuqwiy8U4XCEgurE04uMQVfvE4o7mKdUtaGKDWPQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGvWOmqBJNpnqbM9BYu1NN1fANGja3tG7n4EQ70AAPVEDwvaQTQ
	AQHJBOJT8IVN86hr5kG5SazsFdyxCxN8cKltp+bFktpSpN94nAHKyXpbM9U2LqtI5yo=
X-Gm-Gg: AZFdTZcc2cX5yL2NWi4WqEZvTtlAHIhWN4aJ3I4Cr85eAeY7w7ebCgkimLeuCEujAMD
	OSS8jhdoL1gShBEKtRQg5KpWxNFy0CZFCbPsMWWdhm4oKK3hhCDcfqP/4H73+YSy0JjqxHYewAz
	XcHim/pbljSRy1lGOzbRH3vkpROswiAXK+UJGrxlIYoboc8IeKWfDhjOxic2vFPqOVWYVkqWswK
	lzeA8wsvd7HY+nYrI0vj9gizuzHDUXbljBGwuV7PZxl8nswsOcEqA1pEFKSgpw+d3NZeUag5qwc
	ffjECxG11cI9L/3Njr5kCtVcoOgKoCLjQfgE6XkY31fOD853HkQ3aALcRlSCnp7NlLiwc8NVVYA
	vPOu9zrS9tBWAR3W3LMNphcYvY1RFkqHThx++ci4gcALwyLDpFc7LhJXa9JrNfKfhht/GHcU3Y5
	pFJGeNtNzJElTkTYCENbFh9Kjij+1W51x2mhvbHzj0az/ecG8Fe7KxtlsvVYtJgd8W71IFqrFq3
	JccNEH/stCYzJD7SRky3iMw9TwUzipQTXFzzcRh2uptILdEsMH3My6n5uXqjYkc4z5bd92nIxfg
	14ZvlBKmCWYEUUg9UC8WfVUIXQdADHcCw/Tgyyef0901qnw1dNYjSDpTdQevm6HEzzkaQO0OvJR
	YFNj4UOlwY7l1mA==
X-Received: by 2002:a5d:5955:0:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e0453c7307mr3905568f8f.15.1796836142150;
        Wed, 09 Dec 2026 09:09:02 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a02-8440-b507-4b4b-373a-d9dc-7fd6-059c.rev.sfr.net. [2a02:8440:b507:4b4b:373a:d9dc:7fd6:59c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm7987622f8f.16.2026.12.09.09.09.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 09:09:01 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 18:09:00 +0100
Message-Id: <DNGD93IE6XCE.2W6AVKBMOUCPH@smile.fr>
To: <mark.hatle@kernel.crashing.org>, <peter.marko@siemens.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [wrynose][PATCH 2/9] gstreamer1.0*: upgrade 1.28.5 ->
 1.28.9
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261115213944.1653468-1-peter.marko@siemens.com>
 <20261115213944.1653468-2-peter.marko@siemens.com>
 <3adfa669-218a-4871-be9b-72ec115b5458@kernel.crashing.org>
In-Reply-To: <3adfa669-218a-4871-be9b-72ec115b5458@kernel.crashing.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 17:09:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252396

On Wed Dec 9, 2026 at 5:59 PM CET, Mark Hatle via openembedded-core wrote:
> I see wrynose is still on 1.28.5, but I don't see any follow up to this.
>
> Is there a reason we've not updated yet, or is this in progress somewhere=
?

Progress somewhere: I had to review the blacksail equivalent first. It shou=
ld
be part of the review series I'll send shortly.

After that, I expect this wrynose upgrade to merge next week.

Regards,

>
> --Mark
>
> On 11/15/26 3:39 PM, Peter Marko via openembedded-core wrote:
>> From: Peter Marko <peter.marko@siemens.com>
>>=20
>> Copy current master state to wrynose (only update hashes and refresh
>> patches).
>> Reason is that for some AUH updates each recipe alone instead of doing a
>> single commit for all parts. That would be 42 commits to pick.
>>=20
>> Release notes:
>> * https://gstreamer.freedesktop.org/releases/1.28/#1.28.6
>>    * CVE-2026-73433, CVE-2026-73434, CVE-2026-73471, CVE-2026-73472,
>>      CVE-2026-73473, CVE-2026-17072, CVE-2026-19389, CVE-2026-18649,
>>      CVE-2026-19387
>> * https://gstreamer.freedesktop.org/releases/1.28/#1.28.7
>>    * CVE-2026-88914, CVE-2026-85150
>> * https://gstreamer.freedesktop.org/releases/1.28/#1.28.8
>>    * CVE-2026-86476, CVE-2026-112214, CVE-2026-111183, CVE-2026-116612
>> * https://gstreamer.freedesktop.org/releases/1.28/#1.28.9
>>    * CVE-2026-121601, CVE-2026-121611, CVE-2026-119610, CVE-2026-116611,
>>      CVE-2026-121629, CVE-2026-100231 and 3 pending CVE requests
>>=20
>> Signed-off-by: Peter Marko <peter.marko@siemens.com>


--=20
Yoann Congal
Smile ECS

