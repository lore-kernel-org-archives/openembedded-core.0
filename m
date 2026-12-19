Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13775.1797679926289779125
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 03:32:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=LRufYe1F;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so27423635e9.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 03:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797679925; x=1798284725; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cSlMTQgCXgklOp4qsc80KYzcStRquWZSFNTWXRS83Vg=;
        b=LRufYe1FPyZbR/MGEY97jrzWN56VmDlG2EfCNYQDrfMeXPKQdFo++lmaKdAiKEInPu
         W3OT92X823fOhaVusMSfOi5sehk8IMw+dSUA/sdj9bbSX5IzJzWGL5SmCsqpW6ILHLsN
         iiqaDzyqweORRcq3E5M0xhBIKTx0sdUrifqr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679925; x=1798284725;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSlMTQgCXgklOp4qsc80KYzcStRquWZSFNTWXRS83Vg=;
        b=x58N3cIqk1HI3+f6Md7k6Ztqb0ROTNPA0pWt5JxuGv2N9vJ+y05Z0yYflzJvYNJUsn
         edJmOejBg1o5DmgAcs+bpajr3oW79uyxD93cDE4hQ2dj9XCd+o28qeDVeavQew+b/W2Y
         GG2OTVBjeP7cb5X40o4cWHSAYL8YTqT0pi6Q6bPvz6EhJzq6cvfZcZO4+xDY8eaIDerf
         l5pPVPzee3HRRDiwMNxlfMUZCo9Fq+9Xs+cvz0HiZdGi24iSdRZy30Qs0zTA9IrEnURG
         6IjTF0oXPAGZsnlUjYt02pkm1Cj4yt5kiaEMEfGKTmtWazgphSZ39NbtpKj7bAnpMwrO
         6/tw==
X-Forwarded-Encrypted: i=1; AL+hErFIXOOgymvL5kTOp/x38f4xZ/JKgibH9ZsLLFG84MVpSSucb1HJEmbwEOWUa3y9QoRJSFYwMniVOtLClct9B+F3BA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFh2wXk4uf6x5uaPQsCs8T3s7BIe16LEBSgd1bbsKyiCsuNapH7
	8vuAFBhoTr/vaDXG5d6KzRwXl6v9OxWfoLbFpNKWM8FSws506A0/zMM9IPZEQ2e8za0=
X-Gm-Gg: AZFdTZeMl/DNk3BW9U6WILH26SO8dwCyd51GHgBpuwGw1qE3sfXCT90ExHPRNNlfsZu
	LBl7OhTdHUS+Im/Q7AsMUxOdlpRV4uHtOv4Mce01WEWpkNpQdR73YguRcZkfnATQG0noBdDkJHK
	y8RePfcDZgUSWPFlEfVPzapklpbq9PED+7e/v3/u/qRWe4+dlwtGW/AA5B0dFDHy6mP0gL3AmCe
	w3qzQQmmSwWgAqB1j78l6jg4Lu2nLTj0lVEIXYunFZmNzfeJvT2Lffd4HL78upnTi8LbwkGAkWb
	W4mMoPvX5H0qJ9RuF0NysZbYRGT/7774KPR38lxUZy/NsIkG+MLUdQVoKllH+9cd84mQggwFhrZ
	4IJCGot9KUzGUB4vtxyj2Jg7DUEfsZ0TJydGV+RR4Ck0qNFXGP/0PZ2bSmVygLA41gIJAmKp+99
	ZeT2RsUnF3zm2vv5xNtD4WQERlVmEb8GW0LNEXm/1DozoXL+4EiR5jB5gmI88X36NcyX/pBm11o
	J2OxtXKO/LlM7IVkNkzhoaOkXNk7JExaNJolMZACw+nhZTmPmIqrf6O4RPomZmgzvG29DjRgtCJ
	kEoGnki1bU+ve1bQYPHOdu3hFGzFOk0M91sTtcUCPH312S4xRatgg6aja9gqyB24V0TffiToXRm
	UBlu0w9bz+CTYS5ugeCb//hs2Cikj6rh3Ws9vBPE=
X-Received: by 2002:a05:600c:4ec7:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdb28c1f52mr20894925e9.17.1797679924575;
        Sat, 19 Dec 2026 03:32:04 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:aa24:2824:70de:decf? ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm3243720f8f.41.2026.12.19.03.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:32:03 -0800 (PST)
Message-ID: <c5ee7838448bc1ed082c9e176a6061d6a3ec8e97.camel@linuxfoundation.org>
Subject: Re: [OE-core] [RFC PATCH 0/3] kernel: define the kernel toolchain
 assignments once
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bruce.ashfield@gmail.com, openembedded-core@lists.openembedded.org
Cc: mengcc@amazon.com, raj.khem@gmail.com
Date: Sat, 19 Dec 2026 11:32:03 +0000
In-Reply-To: <20261219022607.3045537-1-bruce.ashfield@gmail.com>
References: <20261219022607.3045537-1-bruce.ashfield@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 11:32:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253367

On Fri, 2026-12-18 at 21:26 -0500, Bruce Ashfield via openembedded-core wro=
te:
> From: Bruce Ashfield <bruce.ashfield@gmail.com>
>=20
> This is the RFC I promised in the "[PATCH] kernel: pass the kernel's
> AR and NM when building with clang" thread.
>=20
> We pass CC/LD/AR/OBJCOPY/STRIP to kbuild by hand at every place we
> call it: the kernel's EXTRA_OEMAKE, module.bbclass, make-mod-scripts,
> kernel-devicetree, merge_config.sh, do_config_analysis,
> do_kernel_configcheck and oe.kernel_module. The copies have drifted,
> and adding NM for clang LTO meant finding all of them again.
>=20
> Patch 2 defines KERNEL_TOOLCHAIN_ARGS once in kernel-arch.bbclass
> (inherited by the kernel, module-base and make-mod-scripts) and uses it
> everywhere, with a kernel_toolchain_env() helper for the python
> callers. It includes KERNEL_NM, so a clang kernel uses llvm-ar and
> llvm-nm throughout. Adding a tool later is a one-line change.
>=20
> Patch 1 bumps kern-tools for merge_config.sh passing AR, NM and
> OBJCOPY to make (Mengchi's patch, plus OBJCOPY, which X86_X32_ABI
> checks). Without it, kbuild's own assignments win and clang LTO is
> dropped at configme time.
>=20
> Patch 3 normalizes the LLVM tools that kernel-devsrc records in
> auto.conf.cmd, so on-target 'make LLVM=3D1' doesn't re-run syncconfig.
>=20
> Passing the tools explicitly changes the signatures of every kernel
> and module task. With gcc, the tools are the same ones kbuild picks
> itself.
>=20
> This applies on top of the "kernel-yocto: kern-tools error reporting"
> series. So the kern-tools part of it can't merge before it.
>=20
> If anyone knows of a callsite that needs these, but doesn't inherit
> kernel-arch, let me know. Or if there's a value I've gotten
> wrong, or a callsite doesn't need the consistent set of options
> (I'd definitely like to discuss that further if there is one!) ..

I'm in favour of the cleanup FWIW. I suspect we should go one step
further and create a similar variable for the HOST* pieces too...

The one piece I was less keen on was the magic environment function but
I can see why you've done it. Needing to make the extra flags addition
to the CC command was annoying too but probably for more investigation
to see if we can find a cleaner way.

Cheers,

Richard
