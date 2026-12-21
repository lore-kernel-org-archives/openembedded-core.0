Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.46271.1797842317493961672
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 00:38:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=Q10Vhgu6;
 spf=pass (domain: sifive.com, ip: 209.85.222.49, mailfrom: nylon.chen@sifive.com)
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-9a362aac46aso1192155241.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 00:38:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842316; cv=none;
        d=google.com; s=arc-20260327;
        b=AdV9CjoFZvkTbXl27gbAXZGkdpt2jLXxhvRxdv+2GwjQrOx+thy16QDsVoktWzQdtc
         CQcQICuFkb4EzjW0X9bCcPPSKluJNWCevmfplf8ayUw/Tsq2T99l+nD66VlGQS1gip3a
         FDnFttGuMeJbEnCUyqc6EPTJSRiE3Q7BqfyaQQuopktGPiweogQiKIjMEMwZPdJkiJR/
         SJLSlPNhJYvpkIDfahQ5hrIJONfWP97+LwZOomNhlp1lgJSeoZheHmaDJ/Wc7WGopZSO
         iO4uOg6Qm/sEaS2YIuPs9RJqbtoYlz2QManuypFHtIkQsQaHtvrEqNwq66P7HeAFeX2n
         WO+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xr24AkTg0rzL1obFXubybiIgl10v9hAAlDiq9o/Io3Y=;
        fh=ddIJbGMARmbvFVemB+Tu9RAhDrv0rSpFaLHOeBqK4lA=;
        b=T4HdTqqW5Xic8dJuporJ2uLzgpdnmJ+rHYo4JFywsgi1qpVYNQR4fQTNkSEJFA7+65
         szWl6bCOsF21VeAKwH39wcjuV24eOHIs7FoctNP6IqxblJoAamPENhutPEUARBgB9KLE
         wSx8WrzzO52q6vBVKyMNYzccE36Tlf95w0lhFKXQBK6ykU7qmjpqIyIqILZWX/cmET3X
         YZh+02eTsKjHnvRfjmEDBUkEeJXvuPwiRELe1BkOL85v7FkyCFz8yat3Znnng5ZNoMjE
         FAjtg+D/IvJKNon9GiMNexsNkwdIAXl1FvhoRTIlaEbn+0LnBl1UGT73731Lb7oujk22
         aRtA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797842316; x=1798447116; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xr24AkTg0rzL1obFXubybiIgl10v9hAAlDiq9o/Io3Y=;
        b=Q10Vhgu6rM2nOrssWNRY/z7eSPAh+5uSbChnoqP0v2jAcJ6/tsCwc16cKON0OChY7v
         NvO/iTrpc64Ms8nEjjPnnvezRVWrxLVg6zutewAMW9ak30Wh1wrGvxnTXpLbkM+LiRhG
         Jp2JU5etbLsc1CQ4++SOTq9FL74/aEREzxdUMLOOlngK2krfhQct8b5922D0l/TAsA0J
         Ne9aZ5Yg5QOvmlZVqsIBFlMHXhFZNpEudB8t+jl8vx3qTDhpZ2A+O0ep9Zx7MkVy+wDV
         BnFCH9d6kObCF+am4GW3/pZs5T2upmWjenKcChGxR4uH7Z/WjR9zGefuyXNCiPBgXDH/
         tj/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842316; x=1798447116;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xr24AkTg0rzL1obFXubybiIgl10v9hAAlDiq9o/Io3Y=;
        b=jV1VzWgbiDNklRQlD6HI4h5qHOJ9haMDqCNZx3AxRE89qZJt4mC8GD0ktZFuQpjJTB
         mVFIjy6KPageVWSGc4Rk8z9I/4eRYDUCzBP9yjkc8LCFygkq55jA7C1dA4AWepfy0Qwh
         PqG4YjYpq/ICSu7OYOjycg+hajir8u05FzxGKIpxvzxjICebMLzCNofRqe/2qYqWw57r
         lGeWiwKn1WLP1OrIKgOz365WGcr8LUARcE6z1wo45lWFxvNqh8Ke/zxF8qFSLuUN3Ym6
         lmlDgjdMsuP5etUrMb83tPZmKNF7keKF8DqM2i/JbQlDFGxOZsifi7lfm1BTzLZPAsFM
         ECoA==
X-Forwarded-Encrypted: i=1; AL+hErGiKkAAUkZdb76Rc37iOyODKsNZd+E4DHDLOCdGnsnTqD5C2IOEmfAZjYvClPqZVFMa2O/8qD1lriRwiOD5O2DSVQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHs+smcOp47sw0CdCq1ORiiNnh4eC2OV8N4AN+w4tVoLYnmHFUE
	WRDdzT/O+wg7BmR/2ewknKKr/184NNBaJIpv/6qawHqnbFXHzP9vYDsHRHr9Grh59KOp+04qSC+
	t2P7oyHXwdgEDI+uZZ5U+fZB8IJcic5wNi/Ta1cgabA==
X-Gm-Gg: AZFdTZdo6TE61Jsju2zzeqJVQcWTacLjkFw/JZ2G+z55SLuJQVGO1Wg4z0ozou6LXKi
	GvSeEgGBmNRUJul3FOIbV9OJsaKWPSxL6YEg8la5TUWzuB3Mze8HKRng0ZMRdzUTIeg9e/glncM
	SFErQuh7PkdN8/gQ8AU+fyz8U4APfkIj9AJxa7CHjfGFz9lPoo04y/jvi3cKposXOkpBzgwg+w8
	ei5Lh2NBCardB4tPpj+xXWMgcF6ndhj106uS9tBW29K1hW6kG+qQ0Eyv5fHJffekEH8mfFO7dh5
	cbCr7zbgeUuDTEBiOwg9s9c3W+kYX/bVE2qSLFFoD/dO8bjJ9+0rddUe9vQY8+ZQ3ahfCnaEpFi
	2k+pHlRhUsl5t6KY6shAJ8TDW+BtKUTAU2DB/AF/cPES7nM//8L1eXpFntBQA+w==
X-Received: by 2002:a05:6102:2924:b0:7db:383a:a9ae with SMTP id
 ada2fe7eead31-7dd8afac286mr1603840137.15.1797842316377; Mon, 21 Dec 2026
 00:38:36 -0800 (PST)
MIME-Version: 1.0
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
 <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com> <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
 <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com> <91AE2100-1352-4A32-A223-27B3774785BF@arm.com>
In-Reply-To: <91AE2100-1352-4A32-A223-27B3774785BF@arm.com>
From: "Nylon Chen" <nylon.chen@sifive.com>
Date: Mon, 21 Dec 2026 16:38:25 +0800
X-Gm-Features: Aa3M54rMm0SBNZnx8Pfat7dJTvpOCF1kxBoCfVHyaOGdXPcxf8R6aRQpLP4I78U
Message-ID: <CAHh=Yk_kkiQgaL=KPzr-ahusUOdCMddymXz8-r=JxMbomsoPbg@mail.gmail.com>
Subject: Re: [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI firmware support in oe-core
To: Ross Burton <Ross.Burton@arm.com>
Cc: Alexander Kanavin <alex.kanavin@gmail.com>, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>, 
	Greentime Hu <greentime.hu@sifive.com>, 
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>, 
	Michelangelo De Simone <michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>, 
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 08:45:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253447

Hi Jon, Ross, and Alex,

Thanks everyone for the feedback. I hear broad agreement on avoiding
duplicate EDK2 recipe implementations in oe-core and meta-arm, while
some implementation choices remain open. Here is how I propose to
proceed.

1. Maintainer
Yes, I am willing to volunteer as maintainer for the EDK2 recipe(s) in
oe-core, including the corresponding RECIPE_MAINTAINER entry. My
initial focus would be the shared recipe and the qemuarm64/qemuriscv64
targets, working with platform maintainers as support expands.

2. Recipe and collaboration
I propose a new shared edk2 recipe, drawing from both oe-core's ovmf
and meta-arm's edk2-firmware, preserving existing OVMF use cases and
tests, and keeping the existing output file names unchanged so
switching is mainly a DEPENDS update. Following Ross's and Alex's
feedback, I will skip adding a deprecation/compatibility layer and
instead rely on clear error messages and a migration guide note. I
would be glad to take Jon up on his offer to validate the series in
meta-arm CI; this should help us assess the migration to the shared
recipe across the relevant Arm platforms.

3. edk2-platforms
I agree that edk2-platforms should be included in the series if the
aim is to replace the current meta-arm support. Given the lack of
tagged releases and platform-specific revisions, I propose pinning a
default SRCREV validated for the initial supported targets while
allowing individual platforms to override it with revisions they have
validated. Jon, could you share the current board/configuration matrix
and the edk2-platforms SHAs used for the relevant meta-arm platforms?
That will help define which configurations we can validate and claim
as supported in the initial series.

4. BaseTools
My current preference is to keep edk2-basetools-native as a separate
recipe. It aligns with meta-arm's existing setup, keeps native build
logic and BaseTools-only patches scoped separately, and provides a
clear place to share BaseTools across firmware targets. I understand
this differs from Alex's preference for one recipe per upstream
codebase with a native extension; I will check current consumers and
compare the trade-offs in the series.

5. Runtime testing
Thanks for the pointers to efibootpartition.py, uki.py, and wic.py,
Alex. I will review those OEQA selftests and include appropriate
regression coverage alongside the QEMU checks.

I will start preparing a revised patch series now and work with Jon to
validate the platform matrix in meta-arm CI.

Best regards,
Nylon

Ross Burton <Ross.Burton@arm.com> =E6=96=BC 2026=E5=B9=B412=E6=9C=8818=E6=
=97=A5=E9=80=B1=E4=BA=94 =E4=B8=8B=E5=8D=889:32=E5=AF=AB=E9=81=93=EF=BC=9A
>
> On 18 Dec 2026, at 03:38, Nylon Chen <nylon.chen@sifive.com> wrote:
> >
> > My current preference is to generalize and rename oe-core's existing
> > ovmf recipe into a shared EDK2 firmware recipe, with OVMF as one of
> > its firmware targets. To avoid disrupting existing users of ovmf,
> > would it make sense for v1 to include a migration path that preserves
> > existing OVMF use cases, with any compatibility mechanism clearly
> > marked for later deprecation?
>
> The ovmf recipe is specifically just ovmf, where as the edk2-firmware rec=
ipe is slightly more complex.
>
> Personally, I=E2=80=99d create a new recipe with a new name (maybe just e=
dk2) and pick pieces as needed from each.
>
> Migration paths are for wimps :) , and it=E2=80=99s not like there are lo=
ts of users that are customising the ovmf recipe.  Assuming the output file=
s have the same name, switching will just involve changing a depends.
>
> Ross
