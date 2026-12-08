Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3407.1796771120197144382
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 15:05:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=T20FajlV;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491971ac844so259491f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 15:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796771119; x=1797375919; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TPx6DCmTx7Lznct1LfpwOZdeS7mSMEWMaSGLQwFepcQ=;
        b=T20FajlVwnOsHg72aao2AOtA+WSls1nJTwnZtx8+2zS+7wSfGmIka9eK49LVxIEA6P
         hPEvzDZ/tOsYOgy1NqvxdCpRN+FK+A7bgtIMiT+CZGL5WFqpypgnnUJH+tVmAcL31L8i
         0Uy78B2kp2EP8Go//uHNpq02GCdhMOkMNLKHeHvEibnIN0SPn2MCfW0tUO1GCPDuUqt1
         oYDCUx3bsk03BHdUb8Js19rCR3RoE7p/vfcu11vQGzYFD0B9ydLJl9XSTuxME0y3lac2
         8gAIx0M3Lom/3qfdq8/s2v9g/3f6h/d2hsm3BYcBXYuEScxxwIEBbdZBDAsQwwodhK0O
         iCNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771119; x=1797375919;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TPx6DCmTx7Lznct1LfpwOZdeS7mSMEWMaSGLQwFepcQ=;
        b=J8o56FJ0VrfvxZDQylR6ahoGaMR9NPMyGP5XnCNXpbxlTKHQvkn7frRLo2zQVWgyrq
         n5LBjmtHps+7hvepEY+zR4yC1QCAFi2iWAtE222xv0vmCPQkAgr9uGW/nOpU4i3pHwnj
         9Jl5D73yWXFEXfd+ecG+m4Dsm4DqGeAy9kf+3wOCDgbiSt8CqX0mSURWM0eYuGJK6le8
         qkyVuMnxT6ypRTWjuSZY8IRYHGm3ws+SC8kAOE7lTcfsDvwo6OqkVL8dtldRldbZTiO7
         NfHHGt0puKXH8ZkBv002NC0wHYjsiXmkqFtbZtVEqdTth2AizXzYAPglazZ+NZDSCaaX
         yLtQ==
X-Forwarded-Encrypted: i=1; AL+hErFb2Fezxry4X7UXL4/A93R42/+2MVaVSebgWocW6EPDEs0H0bCa2JiTRgZoGHMFkl9jKpOh5PiR6pLSkMivS+YaoA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uE6Nj/1TCWRwBbonUh3G97HP6VuEfptNv2zGo2JGLw6vTPqxQBv
	VUTx/3/9IIo07+yWhiH+dERELA0/tKkqe2ZwiNEf60E8T55caxVaavsH59jzknZQFrUQWDGZJ6W
	XXEAWGbU=
X-Gm-Gg: AZFdTZeyl8EPnP02FbrzdVGq0Mi0eIPlzqpl3fH7Vyie3HSOW1ZyXYMI5aTRu76A1jB
	pPL2iCUK5f7xYuxWc1ber7k06uXCw+kK+kB4OjA8Rfv7Id4rgElzFpOvjipoMTvrFlzurSGuT8h
	H3pmdWK6DV14xQgP3PmEO/XSjqY3IrJrKPl/t642pto8xAr4IFHSTOFFFRLdXPS76/UyZme6NSq
	Q44Q9QG3MTh9gYiPXjpTyivWRmNrc4peokfwnCTQzXdUopQixwG3uFgmkLThHPqX2WU+FKS1rQQ
	Z4sp1Czb1+upl0S6UffVrXMvXYwcVSP0G4Lg9756ReTfE64ExqpVrab7E/UixpQjsLelmCA8Xqz
	PAMIZ79ZrkAr3HtJi0d2F1GDb2YoXnK1VwD7TNcL/3F0g+DFXz6PJKjZ+MdhRX3teUUWvpgxGa2
	ei51mmbwZ8cYoWV2bWckZWq+RBhcyaGn4sITcEcnnWGj9weRWLUI4NNybpL2c93mihLAW/xdMUy
	WoyFsLl0vH2+9T8MCNnENAnchf9/2RDpJCAG+qwnHRmKcr7kor3+IUyKz/9utmiwj8OCfM0Lzsv
	OYG77tv01yiUREOE96xxInKbhjZpR9KO0PmsokhI1jZRdZ+1wgppaZ9l5E7Sr2P02ErR0NaPQXw
	sk37S1EWC77XQJwQPqOtl27BCXCs+6J4bRa0c/u0=
X-Received: by 2002:a05:6000:3106:b0:4a6:a5f0:be41 with SMTP id ffacd0b85a97d-4e04a82cc13mr1296823f8f.54.1796771118615;
        Tue, 08 Dec 2026 15:05:18 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa0093cd17dbd152016f.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:93cd:17db:d152:16f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm1836789f8f.25.2026.12.08.15.05.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:05:18 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 00:05:18 +0100
Message-Id: <DNFQ7CIZEG1H.1WWPOQ5M27ZW0@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH] gcc: Fix for CVE-2026-115456
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <Sundeep.Kokkonda@windriver.com>
To: <Harish.Sadineni@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261124082639.4060759-1-Harish.Sadineni@windriver.com>
In-Reply-To: <20261124082639.4060759-1-Harish.Sadineni@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 23:05:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252315

On Tue Nov 24, 2026 at 9:26 AM CET, Harish via openembedded-core Sadineni w=
rote:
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
>  create mode 100644 meta/recipes-devtools/gcc/gcc/0030-CVE-2026-115456.pa=
tch
>
> diff --git a/meta/recipes-devtools/gcc/gcc-15.3.inc b/meta/recipes-devtoo=
ls/gcc/gcc-15.3.inc
> index ed719197bc..c6695b4a1e 100644
> --- a/meta/recipes-devtools/gcc/gcc-15.3.inc
> +++ b/meta/recipes-devtools/gcc/gcc-15.3.inc
> @@ -76,6 +76,7 @@ SRC_URI =3D "${BASEURI} \
>  	    file://0025-gcc-testsuite-tweaks-for-mips-OE.patch \
>             file://0001-mapper-localhost-might-not-be-known.patch \
>  	   file://0029-CVE-2026-102010.patch \
> +	   file://0030-CVE-2026-115456.patch \
>  "
> =20
>  UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
> diff --git a/meta/recipes-devtools/gcc/gcc/0030-CVE-2026-115456.patch b/m=
eta/recipes-devtools/gcc/gcc/0030-CVE-2026-115456.patch
> new file mode 100644
> index 0000000000..4a5800bb39
> --- /dev/null
> +++ b/meta/recipes-devtools/gcc/gcc/0030-CVE-2026-115456.patch
> @@ -0,0 +1,141 @@
> +From 816c1a39ca9b656ba2d001c7b6fa421ebe44b3a0 Mon Sep 17 00:00:00 2001
> +From: Jonathan Wakely <jwakely@redhat.com>
> +Date: Thu, 1 Oct 2026 17:39:33 +0100
> +Subject: [PATCH] libstdc++: Fix std::from_chars to not read past end of =
input
> + [PR127666]
> +
> +The bug report points out one out-of-bounds read and the second was
> +found by an LLM. The testcase was generated by an LLM. The code fixes
> +are artisanal handwritten code.
> +
> +Assisted-by: LLM
> +
> +libstdc++-v3/ChangeLog:
> +
> +	PR libstdc++/127666
> +	* src/c++17/floating_from_chars.cc (pattern): Avoid reading past
> +	the end of the input. Remove unused variable.
> +	* testsuite/20_util/from_chars/127666.cc: New test.
> +
> +CVE: CVE-2026-115456
> +Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/commit/?id=3D816=
c1a39ca9b656ba2d001c7b6fa421ebe44b3a0]
> +
> +Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
> +(cherry picked from commit 524847fec983eaedca147840ce46fcbb0cd38952)

Hello,

Same issue as the blacksail patch:
https://patchwork.yoctoproject.org/project/oe-core/patch/20261124060835.212=
7766-1-Harish.Sadineni@windriver.com/#44097

Regards,
--=20
Yoann Congal
Smile ECS

