Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4944.1797572391097160004
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 21:39:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ikhjofv6;
 spf=pass (domain: gmail.com, ip: 209.85.218.49, mailfrom: alistair23@gmail.com)
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c52748f6330so223711566b.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:39:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797572389; cv=none;
        d=google.com; s=arc-20260327;
        b=cVSNrDzppqj159KRM6/45aCqEd9+pmo4WNTlyPdCixMzhJlU+HnVFFMWyku7SOoeUM
         iI8/nlrb4BeA69sjMM2Dla+Zypo5cnI0q4MpIi+LcqgE3dhyoumZLZCQgOoetz49sXCJ
         QSEfHwgJKa0SD8Jpt3KypeoQmd2ma/4wI1+gmYE+Klo6U+SYix/PpoG6mQ9Tl39Vx+Dh
         W073GLH+EmBRvRdQcX8Un+d9G2XpDJyhvOXSsiuZRXWjlw/hpWBgFus9H4HxTDeLIU6R
         5DbEgYrNNbqLnGlXwnEXct107uO2m34Z73OeLliTfxYvS84NjiIedcxgG+wcdUM5soek
         2iDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xRp5xcPxWqER4dWREsoq2+bF2ye81SQJFlpTvDGoMC0=;
        fh=NzK/SL0y5AhsavZPBztRZF0fDXceLGiFH0tn97apWrI=;
        b=LxPo4i3ew1UwJ6gcSL3/YojWcc/V94RZc7kR8uQO8wRVt2NuCy/aaUOfZQiR+pFTH6
         FB4B6f9jCCANHbmpyy4MsqRuQrbzQOu+tFlr6At//G79XOmIhRKfKaycptKwptVjVCXa
         rASlv31VCmGGeqt6pjSmqaxdY6IOTnsstoNHqlK8+dZhKhvQKksLjTPRFrQHhNRlGHwN
         07M9IDUKaYK9Ux6qmXmIA8pkMQe23wkHRjcmrmYmocSTqhiBCcWzdWK2Qvbjyv7CQb9T
         2WX/cxs88+qY22/P7S8EV6Q3S+C5UIGdDa7V6pRxxNdFwZgCgxHhBq26MoQE31TIUWZx
         bxcQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572389; x=1798177189; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xRp5xcPxWqER4dWREsoq2+bF2ye81SQJFlpTvDGoMC0=;
        b=ikhjofv6k8vN9YVDw9hORIpUH/4qtp919fLeUUJmkSS1dZkDSq2eoz0p9+wWhoqd7Z
         Dc3dvUzo7MX/T/2XihADgy1sLSR23BfUl6WjGYb5Mhdk+OuvD5IVnWMoDHAFK1+AXzaG
         ziuOz3hLDR2x1yzjvrvd9UMU2zxY6EkNb8bg/PzCiLOvzC+XnOYB2UaVQFQWBLw3sUii
         sRrob671QPr7jNUdNSYNZPDmuvDk3F8RGCyip3SJ9pLW6NiucZ3juaY+8/umyPKyFSUt
         1hYuuDLr/7HUvP7FBEsZKmkPTZLkgmK/WQSyzqit/sErMTfJB+KiDxoG5/ZZFnsP2rt5
         Dw2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572389; x=1798177189;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRp5xcPxWqER4dWREsoq2+bF2ye81SQJFlpTvDGoMC0=;
        b=hSUZ26d01fqbTBBxlOl6n0kZjNsND9ukirexcsLE4GEqbmX0GPfirO0MS4fxI2bARu
         5bQQdWA+RnV0Ra2HrdFQ2uc2kJx/sjFyTOlh8uc8UQK1461SCRs1Bt0scRU6yycyaJtr
         lAzFflAgDidLorNN1Gqd3y2xOQ39p5HraDjqE4Dod/LnXRSG08FhlcQdlKPIZN64CPqJ
         HerjUDgzdZDYHdZ2G18RYrIDAmuWtICk/GJkeEUJ3EqZcIn5/Rhh8eBDoBMwEfAe+Yqg
         V6N42qfoWmydG7vHkJSF+RePfwhwaF7ulYEl2VcbcGVg+ggPFb+0H9ZfpbO5QlYcl6WW
         X3gQ==
X-Gm-Message-State: AB4q+uH9bdfr2875XSsjKgO84e2DVo1IOcA/yYpYAM5xGmQZFXiXK5hA
	7TzRiyeP5+tqAnDwB/oOvalumasbt5i/661LUA0XINwCyfbiSwd9rwW2J1nehbZtQkljShqgVKW
	0O92p35z9qysgJDfdAR+n0LerMN4Y8H0=
X-Gm-Gg: AZFdTZfYtJDU2o+KQOlQ6V+lCU034giy3fNUfNc3aIDolVfFQP2EzFKC2s5KrfXKRWe
	8k1X6LYwpYC1C6i7bLO7t+xr8PDPLBt9UIMVrIuxwjbNm5G2VNyj4Q/Vjtuks3QwJ10R1H/irPV
	INKRXqcmGXnceDVjD87J0Ka3fO/ue6l7L55/TFyrMPjwtpQTWdIOCrqEn6pU6T5aI+LPfM4Qw39
	Z2c3P6EzUcRBCXwlyYR0Yml46CSdTsUkDYnDknfeRHpQL1iSNf1zWrYA6E4v/x/YUDa85wvSIli
	NMCFoP0xWIONQzIrAeXicq5TwTTIwPj8SKlzM/iXdajNO0Gc3D/UHlOmLpp8H8HUVFtMuM5lEvX
	lKgsQT/86BaesAWbpG4NUYQnVzPcaSGRrxBSqtamTVrpAmw62UmTF0sxVjr4=
X-Received: by 2002:a17:907:1a91:b0:c52:7251:15ed with SMTP id
 a640c23a62f3a-c56a36fe8a6mr302427666b.32.1797572389351; Thu, 17 Dec 2026
 21:39:49 -0800 (PST)
MIME-Version: 1.0
References: <20261217-opensbi-virtual-sbi-v1-0-f032fb6d8551@processmission.com>
 <20261217-opensbi-virtual-sbi-v1-1-f032fb6d8551@processmission.com>
In-Reply-To: <20261217-opensbi-virtual-sbi-v1-1-f032fb6d8551@processmission.com>
From: Alistair Francis <alistair23@gmail.com>
Date: Fri, 18 Dec 2026 15:39:22 +1000
X-Gm-Features: Aa3M54p-FHJy6eVSOpz8tD0ri6hYTtsz8e4hH48yz9L3SV4QDO3g27ZqySlG4LQ
Message-ID: <CAKmqyKPBoRhYL1gH_2z4u_gdqJgEwC4D1cW+quY3Hv6JJOt1qw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 1/2] opensbi: provide virtual/sbi
To: kai.liu@processmission.com
Cc: openembedded-core@lists.openembedded.org, 
	Alistair Francis <alistair.francis@wdc.com>, Thomas Perrot <thomas.perrot@bootlin.com>, 
	Khem Raj <raj.khem@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 05:39:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253247

On Thu, Dec 17, 2026 at 11:45=E2=80=AFPM Kai Liu via openembedded-core
<kai.liu=3Dprocessmission.com@lists.openembedded.org> wrote:
>
> Add virtual/sbi to PROVIDES so RISC-V BSP layers can select between
> OpenSBI and alternative SBI implementations (such as RustSBI) via
> PREFERRED_PROVIDER_virtual/sbi, avoiding the need to carry this in a
> layer bbappend [1][2].
>
> [1] https://github.com/riscv/meta-riscv/pull/774
> [2] https://github.com/riscv/meta-riscv/pull/775
>
> Signed-off-by: Kai Liu <kai.liu@processmission.com>

Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Alistair

> ---
>  meta/recipes-bsp/opensbi/opensbi_1.9.bb | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/meta/recipes-bsp/opensbi/opensbi_1.9.bb b/meta/recipes-bsp/o=
pensbi/opensbi_1.9.bb
> index 96167f7c73..05d94d0bc3 100644
> --- a/meta/recipes-bsp/opensbi/opensbi_1.9.bb
> +++ b/meta/recipes-bsp/opensbi/opensbi_1.9.bb
> @@ -8,6 +8,8 @@ require opensbi-payloads.inc
>
>  inherit deploy
>
> +PROVIDES +=3D "virtual/sbi"
> +
>  SRCREV =3D "cbf9f6734dd85a982c63e3cb5db7ffe09da839ca"
>  SRC_URI =3D " \
>              git://github.com/riscv/opensbi.git;branch=3Dmaster;protocol=
=3Dhttps;tag=3Dv${PV} \
>
> --
> 2.56.1
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253202): https://lists.openembedded.org/g/openembedde=
d-core/message/253202
> Mute This Topic: https://lists.openembedded.org/mt/122808132/3619028
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [al=
istair23@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
