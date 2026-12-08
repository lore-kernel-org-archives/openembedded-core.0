Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14464.1796743000257447848
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 07:16:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=UFiDI2gE;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2897147f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 07:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796742999; x=1797347799; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3EmNWB/2mAnH815V1+1bShPuPf3hVRtzNQPC6Ub3xns=;
        b=UFiDI2gE5R6fUwaSSqA7THNAwKjiXyROp/d2lqxnJYMt7wQOmL08tpcZG3ouyBsnlN
         G1AszOXc63GKgV0/DyH9ClOBgJ/0MXlD90zo/xlZpD7ZNDUKWzfkVGMT+mVr/VKoGLXH
         KrkFsiHLu1LawUic1TBTTadHh0qXQ1zq9ij5dgg8JE/2BWVkpTkJ8g1A1MUWu7db55h4
         7854VoFY8XKLplFyJPJbUuJMFd5R5o16ZQu3H3yNf1fSCaf/bhmo3IcTi9VyvMug/MXI
         kTEnLWNEh15k6/LcSaPJK3i6N+IfRcY4iKaGp07p6wbhsAgscW9QmAh8mC9NvZcSBflc
         su0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742999; x=1797347799;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3EmNWB/2mAnH815V1+1bShPuPf3hVRtzNQPC6Ub3xns=;
        b=Z3KLW2yzXDgKnTUAM6YgWk3Apo5dgWHA6tJDlZWq9a7db20eCc8082sFSNG2hhYSAF
         jbVaZFnHMIHonfjbH6A71PIwv20+j1hYwRlr+mMV8RYlSGZ40dEIskTdWEeT2aA+1ZiI
         M3/a5lMGoZqMFDsce6zc0m3YeH2BQrBWWmWvk+eb6SxpZi5mudlvvDLqPu50P0pi/Xqu
         akJO2DYsY8+8ssxab8ki14BrMWfkGIZvOyJqnNYIVqE4IL6Ono54Z96hcci60q//X2aW
         fQgY2x80sIPYle1N9UfuVJJ3o85MTNmhAOzGsar7u7W3FQVtk8zDrjnGzbhSlNUTsjox
         82Dw==
X-Forwarded-Encrypted: i=1; AL+hErGwJbJpeNhYALC2qylxFuj8nkqb/FjBKEb3Rrm4JoEPU5UHc6HMvPusf9fih4iAddYsguw286+/HbFJXGlMu/QhTQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uH5LMVjSaSHg3Yfjv02BSlDkEr9ga3RUq2Xijml3sWd3BhgWDAb
	ovOzSBBmN+FT2YJK8N52LPROaRuNvwbOmNcYZ+9TrYr73NQarqeJ4mSApwqdjp3ADAE=
X-Gm-Gg: AZFdTZfEzSDIKVE1io0Tg1c0nmn/pEMDTIbZqrq6k7Ay5PBUEw/sYwLopQpfQSpsYhh
	XsHgJnFEBZIf8k2RBRcU6vebwY+8kM8WabYr73QfN83M/cd+ECrYb/A3Qo0O6cdDVI68CRAZ+NY
	56XTqbd2U++LriOiT6ChFKqNS5j8Gzb8IpcXsFNnXxh8dFNwdJQ8FDJXv2zo8oGk8a2o1MvKE1k
	aPj/ifp7mPYwec6zTf3D9aJavT2wkqVKIxg7Pmabayr3uZWseijW9y7QLvKRB5kCAQsI/nvYKBs
	xW7r9elrJtlBb7dNIjM1pQlCB0qkMpNH7pdhhJ1Gey4CO4qxu6Xqz529RwGMbVaagsCrIJG+CfP
	xFkIv9Va36hWvZ5WrYK56rGDFSJLP2kaYiFN6BTRpGrZT6iB0ZQspI8eKFUxYhAgyQRx+7Wg/Z7
	rUL7TWEjd8PVavtpxBkMlC8PCQzmn81v/f9MNgDEFokrmfe92Jh8W64HPQe3PzxaX3cHTd0eGV+
	5OwCITMBShG1RWJ7q9yLY//e2n8TV+sVv3aHoLgNO9CGhMyPji9DZJN4POFHOKjnBob/I5eNnrY
	qoEOluG1vvGDkEGuLLxN1T76lFDMTU/VAy6AzdpSJDRRus3EmAyBqV/1FQwSg6SdQrX5Dm/JfNZ
	EadTM+tRg8XRX+pzcMPtB8sQSYDYdN+v+2bj2pIn+GN/He0Q=
X-Received: by 2002:a05:6000:4613:b0:4c4:64b0:9379 with SMTP id ffacd0b85a97d-4d1ed1b7032mr27306236f8f.57.1796742998418;
        Tue, 08 Dec 2026 07:16:38 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c8csm31856643f8f.2.2026.12.08.07.16.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 07:16:38 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 16:16:37 +0100
Message-Id: <DNFG8I407IB8.16T9S3XE231CO@smile.fr>
Cc: <Sundeep.Kokkonda@windriver.com>
Subject: Re: [OE-core] [wrynose][PATCH] gcc: Fix for CVE-2026-115456
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <Harish.Sadineni@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.17.0
References: <20261124082639.4060759-1-Harish.Sadineni@windriver.com>
In-Reply-To: <20261124082639.4060759-1-Harish.Sadineni@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 15:16:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252294

Hi Harish,

On Tue Nov 24, 2026 at 9:26 AM CET, Sadineni, Harish via openembedded-core =
wrote:
> From: Harish Sadineni <Harish.Sadineni@windriver.com>
>
> libstdc++: Fix std::from_chars to not read past end of input [PR127666]
>
> The bug report points out one out-of-bounds read and the second was
> found by an LLM. The testcase was generated by an LLM. The code fixes
> are artisanal handwritten code.
>
> References:
> https://nvd.nist.gov/vuln/detail/cve-2026-115456
> https://bugzilla.redhat.com/show_bug.cgi?id=3D2563044
> https://gcc.gnu.org/cgit/gcc/commit/?id=3D816c1a39ca9b656ba2d001c7b6fa421=
ebe44b3a0
>
> Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
> ---
>  meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
>  .../gcc/gcc/0030-CVE-2026-115456.patch        | 141 ++++++++++++++++++
>  2 files changed, 142 insertions(+)

From what I can see on the NVD report, wrynose version of gcc (15.3.0) is n=
ot
affected by this CVE (versions up to 15.2.1 are though). Can you double che=
ck?

Thanks,
--=20
Bastien Jauny
Smile

