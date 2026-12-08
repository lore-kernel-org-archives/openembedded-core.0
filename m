Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8967.1796722369027332872
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 01:32:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YVbpL806;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso6572636eec.1
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 01:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796722368; x=1797327168; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IK/FQ1y+bqJxmk7x8gAB6VaZ5+FKMjLOUNw7sw7DbN4=;
        b=YVbpL806bIg0fSvmr2ghyzPI55zb0X57E/JhSY/A8Qt+Xv9Ee4punpJjPk4smKBfHp
         QDMSAg2Lm6/dIhWjAjgi9HmrG4VMF+WuNqr/bDmtG/j1HxFzqfh0g7XbRHcA1z1vs3Qv
         L/y1HElBVtAdg0+SbGauzsRQnSSxHQi5qmFESM18vpAiIaXChHpC2wR0esv5snbxDO68
         IVkZ95qwmViHTREZudhz7rHYQzRhK5/t3uJXziqEgalfz+UT19YrP0WLQOG55aqC0o0S
         0Ahd4wx6hp5jiJM+DtEgImZyDfBvFyqfyEaHshY0Qtp8aSmYOzuHSbibK8ZLv48ppWmz
         ROLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722368; x=1797327168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IK/FQ1y+bqJxmk7x8gAB6VaZ5+FKMjLOUNw7sw7DbN4=;
        b=lMM8RkNpgmWpB8ihli21aqkMhYWrIrJ5/Ujzvg+OAdkB16S+J9V3m+Cy4h10+X8mzy
         i35vgAMnVDgRfhSuywixSFOpPmIXzrAMCs2vRYwIS5W/5fDi0zTyvau6vB7rMDyRJ18P
         jaHL3UJSsnnf6OwNO/RQqEmfKfHOHdfKvFPPBBJxuvGE6YWPHZEtzDNWbvcxXpdjtU8M
         rBWQnV6GvFGnKdtZAQep26SxCvyCU/NfomyKrJFNtHrwBsKURaxg4orIaHBSMB0UqOl8
         +W0IuQRfewvDZWOghCB7QKBwq3PZmIHARNsNI9ea3cLK6MYqUs8OovQaGYzPsHL58VeT
         2K2A==
X-Gm-Message-State: AB4q+uGl34tKRoXhMZ+YmCZQzrv3bVtvMFflmeeSB1Ylw9gtzxzjD8F3
	TP9bepJkb539CaXZTXUcBH4N7C3o+6ekWWdWTfxBQakDyi2eM8XG2MIQ
X-Gm-Gg: AZFdTZfmC/GgR4S7IPgFGr79gF7Q13xgcwvyjmv3mEEudkEtgKMmLrHKOlu5oE4Q01G
	b1xEDUjnVwIo7rPqcFuW+p0XmTuUXeNqrXpvtEWQN22iayVFvUCaXTDX5u8mKm3Z2qoDe6uRnWN
	MMmT7Cwkc7LkfROZ9Hq4+mgWQEQkC+409J7/V4ZwLCQA/omOi0y9p2O5qhjrWIayon/b3FcaF9E
	2oxs+e5ZmeiWj52OGnnjSlGPX7ITj5Hsl9FaXjeemALS8y0zal6SKi4hSMW5cuZTjG0vZ28ZT3x
	MpCOk29Dg2ShkVSONc7pO60X67cynnNMDsZs1t8foUDRPDz/0ZRaI32Pu+Ua0z2B6PComnb5do3
	gvn7l9MLXtWP5RNIm7Cxd3FyZURr2z84MuvGUHZHGYucdgbRI4rGhoJnkvCcgELeOwg2blwYFcf
	7k1RUoKgvMuwnWTI1mmS3qBQS3f/t9ToT3Hbdy8/9dBNg/5nOzIEeCcoovlMvLrrtBdv6XbXYxC
	S8XRWqkz3XJXJT0Poqh7hy9izXwNNFZDVwbnK6ov3/2wwRVM1EjgbpKBUOl2QNhedfZlbuqG9CE
	DWxSqXyzM8aKqfMP6+7w7qLJQ0mrO2YGikxAMD73IaI8eH6SJvJxPMcru2G14s6sUputyWf0F2U
	r52jTfCN3iQCNZVCGT9YNcPTfHM4qGHIuw9AeX+cN1+T3KcquQ/oX7Qw8C6tGuKMLOSPVGMPFV1
	Rb6ar94qA8Sk+P6FtJikg0YpC3B707rGWsnRhlJqiBkOiF7J8tTqY+vpQFr/MrisDg1i1uaC3fR
	HfuZxLFvcR3garE+RHzaAULuNt69Onk+3mXNu7bFnS3WYjaHdOZZsTP2CcoEKK0jtb5kMlB/G5v
	lXM10lIqhsIOOB71QD+p6G7X8g==
X-Received: by 2002:a05:693c:20ce:20b0:389:abd8:9f87 with SMTP id 5a478bee46e88-389abd8bae9mr2220000eec.29.1796722367943;
        Tue, 08 Dec 2026 01:32:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56986050eec.19.2026.12.08.01.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:32:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Paul Barker <paul@pbarker.dev>
Cc: openembedded-core@lists.openembedded.org
Subject: Re: [OE-core] [PATCH v2 1/2] compiler-rt: Add option to provide libatomic instead of gcc-runtime
Date: Tue,  8 Dec 2026 01:32:46 -0800
Message-ID: <20261208093246.3094554-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DNC009ROOQC8.EQB2STUKOBR0@pbarker.dev>
References: <20261126165819.1624670-1-khem.raj@oss.qualcomm.com> <CAMKF1sr6XZJyuqiUw9aoRjxGdH3cPtMrNkSC8nLpzF75BBjCqg@mail.gmail.com> <DNC009ROOQC8.EQB2STUKOBR0@pbarker.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 09:32:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252247
Content-Type: text/plain; charset="utf-8"

On Fri, Dec 4, 2026 at 5:55 AM Paul Barker <paul@pbarker.dev> wrote:
> The question is, do we want to provide this option? Why would someone
> choose a different libatomic provider? What benefit does it provide?

Hi Paul,

Thanks for looking. Here are the reasons, most important first.

1. It completes the LLVM runtime option we already have.

   With TC_CXX_RUNTIME = "llvm", compiler-rt replaces libgcc,
   libunwind replaces the libgcc_s unwinder, and libc++ replaces
   libstdc++. libatomic is the only target runtime library that
   still has to come from GCC. Any recipe that links -latomic, or
   uses atomics the target can't do lock-free (64-bit atomics on
   riscv32, armv5 or mips32, or 16-byte atomics anywhere), pulls
   gcc-runtime's libatomic into an otherwise all-LLVM image. This
   option closes that gap.

2. It is the setup LLVM upstream intends.

   compiler-rt leaves atomic.c out of libclang_rt.builtins by
   default. The COMPILER_RT_EXCLUDE_ATOMIC_BUILTIN help text says
   these "should normally be provided by a shared library".
   COMPILER_RT_BUILD_STANDALONE_LIBATOMIC is how LLVM builds that
   shared library. This patch just turns it on and installs it with
   gcc-runtime's file names and soname.

3. Without it, the workaround is a correctness problem.

   The way to avoid GCC's libatomic today is to put the atomic
   builtins into the static builtins archive. Then every executable
   and every shared library gets its own copy of the lock table
   used for atomics that aren't lock-free. Two DSOs updating the
   same 64-bit object on riscv32 take different locks. Updates are
   lost silently, with no build or runtime error. A single shared
   libatomic.so.1 keeps one lock table per process, as GCC's
   libatomic does. The option gives people the right setup, so they
   don't each roll the broken one in their own layer.

4. It is opt-in and changes nothing by default.

   LIBATOMIC_PROVIDER defaults to "gcc-runtime", so gcc-runtime,
   its packages and sstate stay exactly as they are. With
   "compiler-rt", the package names (libatomic, libatomic-dev,
   libatomic-staticdev), the soname and the libatomic_asneeded
   files are kept. Existing RDEPENDS and gcc 16's default
   -latomic_asneeded links keep working unchanged.

No worries about the delay, I know review time is limited.

Thanks,
-Khem
