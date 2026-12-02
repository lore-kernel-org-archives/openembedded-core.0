Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35163.1796215713194058374
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 04:48:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=JZPJNHNh;
 spf=pass (domain: smile.fr, ip: 209.85.221.45, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8394324f8f.2
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 04:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796215711; x=1796820511; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WbfdxQXMeN7ydq9w8+c84qn282rShEWDmCPJKnO4vPU=;
        b=JZPJNHNh0wQ+KSXkFleQUgy5caMOkbyZYNee753+wNk2BpsCwP0RPxY1gsGaHasi0R
         QbebNcEpZEJyfkg+olFgxd8yoPYB9+LYu8YaCpNKqxB3mg3eZu5ui3OkPsTVf2Jk9mDF
         TrVQdKvJmHzVQYQb0nM+gvD4suCoLU4dFxOd4KyUflDt1/2DkC560dzEzwQ1DDrXWml/
         Xtpv7hAJEu2Jdn4JmFPLfF7fRIKe0xMJ/zUZmFYejzmuh0QCDMpJrwhYSk5hKlK/M3IH
         meNoXnRhHwmbR3wwLDXrxe6QkryAYNwltttnLcVXLNHR2qGsQ6BduXIQXE6PPWn3I5e7
         U29A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215711; x=1796820511;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbfdxQXMeN7ydq9w8+c84qn282rShEWDmCPJKnO4vPU=;
        b=GoGXeK+0iWPdf0J3vMq4yQdjI5NowVFI+m/F+Pn5Ts6lCfRSsJE0tUhAGuxVbQ7N6p
         arDW/2lmbka8LfRXWvdamR7+rPGcvFEumy4adN9GRHHuNmBPK52U+L1ZIJ/Hp2o0NQ7d
         bGDqKmjhgpw1k9XqScNywT0n8z6exoJ0nb/QGAXTWUvO3DNtt6g8ED+6tj6Cyew3PDCE
         /ZavPScuIpmVkuQQo5Cn8miVoBGy5SXtgxWoqEldFxfZw0vq7Rnlx26l1RuY6ilz0SM/
         HLubre1/O1YXd3wm0BnK9O31K+2axL7wr6FDbUpAiMmon7coemhkbFxfWDcUrKbznu7u
         WdAg==
X-Forwarded-Encrypted: i=1; AL+hErH+hHqQmRyHGa1JuUEOUUdG7VJSBRaopXFHz2QTyiQT+YDNSRXyGoPQhPNaeOHlretyu1hxhHTOAe9cIpxEmDPV8A==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+YleC7oe2Oa1TdATJgr3CGxgWlAT9Md7bzSbaqKqGV/gM9h53Z
	JkvHJKeAUho2e061lGNPXaQMMqVEo1eclX4Am2L9jNk+FWja1M4hOu+c0Nuts9nzvCM=
X-Gm-Gg: AZFdTZccAwGH8yLlq46UkUm+TlrXmZmg9FtzgA4vmHIvlZKmq48TBH7Ln+GCgbXqEpu
	DXnOGsqJuatjlxaM2W2A3aSbwUYUsGcCDCRBhU8PuTY7M66vq/WYPbQnwGnUo371GpOhmhpwQqR
	biOu8wweJ9QC/Jhb4cWpnEBV47Pwqb3X7St/xcbYHt2zB6UO5eB0w4Iyyqchthe4jSuD3OcwoK0
	jFSG/Jf+zB4V1/1ncH+9g1xu23db+3cFfvgb5RrW9pmW2WY4ClkJfi1QsHumWnf27UlbNDp8G7F
	90y+m4rjjiDsfF+0Dp2h28Wy2zJ3EnbyCwy09y1ykyGlPzZRGg6gmTtsmmYMIxkN4EULJ1gCyNs
	+tkuUHtx8mmgW1ajGS+hzr8U5X/3oK5b/jMVy3SJMXn2jVdS4tUHvpxFVXmqQEHkHRtH7kmzj5d
	tRByeFybcWqfRO64MHV4gGJexoQyGns3mT7rwmG7fv1kDvqko9T0dPpJoX9nvRiwAv69BcfeApz
	K7+5zHbqubzINLMszRDi+LKlubmgcm3q0aLP5gvD8ul+lSoxR70plBmYMYay9Vk6vJO6WxEod2v
	P5RvbVgknr4sS+5FVjcJMBZOlfPPrxqKPVTrdHXAxtWrb8qcnp0NJ2UnlTS7KfwB9/VbI13R73N
	BMIT1FRVIhVEtk20=
X-Received: by 2002:adf:e014:0:20b0:4a4:ee9f:a3d9 with SMTP id ffacd0b85a97d-4abb3d2c028mr57772171f8f.16.1796215711428;
        Wed, 02 Dec 2026 04:48:31 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b3415763f7sm46888305f8f.9.2026.12.02.04.48.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:48:31 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 13:48:30 +0100
Message-Id: <DNA9BTNV9LF4.2S273CUE0OJBB@smile.fr>
Cc: <xe-linux-external@cisco.com>
Subject: Re: [OE-Core][wrynose][PATCH 8/8] cups: Fix CVE-2026-107885
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <asparmar@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.17.0
References: <20261120105720.2197092-1-asparmar@cisco.com>
 <20261120105720.2197092-9-asparmar@cisco.com>
In-Reply-To: <20261120105720.2197092-9-asparmar@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 12:48:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251826

On Fri Nov 20, 2026 at 11:57 AM CET, Ashishkumar Parmar X (asparmar - E INF=
OCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> This patch applies the upstream fix referenced in [2], using the commit
> shown in [1].
>
> [1] https://github.com/OpenPrinting/cups/commit/6c61d23f5523055ec4374465e=
85d1dec9396994f
> [2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-hhw5-qq=
mc-p6rg
>
> Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
>

Hi,

The CVE mentioned here is also affecting the version of cups present
upstream (2.4.20) so I will hold on this one for the moment.

Could you submit this patch to blacksail? I see it has also been
submitted for scarthgap, so this will allow us to unlock downstream too.

Thanks,
--=20
Bastien Jauny
Smile

