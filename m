Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.78129.1797955864823987109
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 08:11:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=naJ1PTTm;
 spf=pass (domain: gmail.com, ip: 74.125.224.51, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681e5bf3614so960543d50.2
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 08:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955864; cv=none;
        d=google.com; s=arc-20260327;
        b=Gm9Pl9E0QNJu5DgE1oLXDF/QgxdUZ2Tj4TsYAfLmvUSDvBuoH+KRRF8+jS1xKG4Pmn
         L41nVRpsLrodqfJASdGjaEP7prMIDDlDD1yxgHuRKmyiqfJ9j3kRLdw8PYiBZU8apP6K
         5nkmDyn1Ox4mrYjmwSneDacy429Oy2XqLD2ZCYpP8RMEv4VYGxWjZANHONvvI2XxY9kP
         zT2S+GS9dj8GLJJ4bH7vraeZBUF28zi9HjA7gMmnFQIAGtCxEh7gEh9bY3YPW/15l1u/
         A383iK6jAxArDteduJZr4MxfviJ3ojZS27bE23I7lQ1owyAaiM04QuwQ7EsSEMTHuK+5
         YxsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h+H3dLSAaRxEypt2fxcjZcavGl+jICDugOlchUNUgPs=;
        fh=JL5EAMwTeesSmNns0negqNlMMs67QGrCPLMPC8OHJUk=;
        b=Q83RrylpsyW/TtiFbevA8BkvA4gj6LzSQhMDJDwmuRdsuSzc3gbSqeQfTDe+UWg/il
         rcdW0J+8clfDvmvh6gm0DK+Hnra0dO7ygwHvpuSW2UffZIM++fSpMERCrKfN9KdhCFU2
         CICkD5tAS0Ixeal86lJxGcqKFw0wJpCtDF4pRlSQ6DXeskWX0/p7UWx4rLF2O0boDFAf
         ywnF/At3PHfsLwprU/VfblOR9hTnedEGV3KBRhOZulVxdkKjP3s28FOb7KmIuLKR0N7Z
         S9KmGxJYiPfHraxE8vPcGxW5wPI7zRrEVzBrCM9kzeUAAZUykuFHwBLCmBqsK+6Kqej5
         i2dw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955864; x=1798560664; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h+H3dLSAaRxEypt2fxcjZcavGl+jICDugOlchUNUgPs=;
        b=naJ1PTTm5t9lALbv3UAyHHjPDqfHFgeqm7l3YdwDPS2rmr01eOItzmBx/0h0SBha/R
         nHqL3TxSQm2ykTNj2CcUNicu5B4JKOnL7QWXRRPecLqlbGBxERRHXUB9Kz6uRxgyvEik
         8rFcaz4DCgeIFz+inKMJFO/XqE6rDQQSmVoYwwLPeKNzhP/wJakgaFAKZp+WnFLC+Olj
         s7tjag+WcHI/y/Izu/zjfmp7J+onFJHzDu1ThP/lBvHMBBlywauwQ+ETou3hkESBoKOC
         LeWxupjBhg7M7Wi2aQTlLRnfzYo+kmLqZXCtrmjEFnqHsk7YFXfDlDiLJWeEUqeMmmPw
         r0rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955864; x=1798560664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h+H3dLSAaRxEypt2fxcjZcavGl+jICDugOlchUNUgPs=;
        b=ZGuEYNWc+ueI5bhgCb/JnXthFzPDuRQX/A2w1+vsmeim2l5yW3low8LbNok1E7FebD
         mpS76OZOxJejhp7Z2s/P2C51G4jkA8oWKrpKemvQ5I/XYQhGk+svjN1Qb8La6YCmJ7se
         dh+WraY7/WGQo75YraTV+heEryRrlc2btxxH/8fkt86duTBQhmaj4lgWN3SN+nz9SxEL
         KTl7A3jsKQ4PrpicJ2EVL22UHzc3mt3FyxGtxSmp2uTAl4F5K4SGSJ9KDdfoZnAk6OuW
         pk/KAOh3ZA4bBDNHul4EznLApjiwVHUKK8p9HJms3ZxuIVqhnDyl/5j5DiRWlUYGPkhz
         L6UQ==
X-Gm-Message-State: AB4q+uHkZAlfDzpOXFIugNYHkyUcFJ8ge8Q5bHWkTem3lcxFzvh4Q3hv
	LZfN8+ULoHV+zWncSr1mOqcsWTHdkIE6L2UUxpDnXZXOMm/Kxu88Wj3H6CRNPwTQR53EDfGz9SH
	LunumwEcOImUgv7+SLUm8bhCU8j78Q+M=
X-Gm-Gg: AZFdTZf7InERRbiizOGkE77wu8FSwUNqR4ul/PKTgVpBS4Yji8tiFJLdZeDuWHoPVh0
	Rt0GIzslZ6UgH8qE1n1AD/7QF/KwaEoGAUidBrUCFkbDLDSQLaYRZjk94+EemCU8cgOYEAgDHIe
	t+joqXPK9x0NFUxfj6oxOYANsDA2OcnFI2C3scO7/F1oGGr5IbxOof7n8t/Rxar7GR2poPHm4C4
	Ux2HOwoJoVyPE0aCH/Aqz9gxFyD5gziLQqVJdW0ixBbQYLky/rMlvuVgE4XHwdA8cLBy1XvWsLW
	T15OfHQ9sV7tiK73j+R4ExGf8AKefM9KdK8Ch4Ih/5KZ6v3Ubi9iFR75MfDnJMa1DKAgsAOwSY1
	IrFL44hTNkFPgGfgY+sykjPeq7dH0ZwkV8OChjAEQaUdS/ybOUev9du73r8t5HFXNJpNeZ0xolP
	bAMvbI+UIywEckAefSUgWJGMnr4RG5qK3nf6KeVNL1P29LzcYpOsmndM9e0ZiLrP23p7e+j4fCK
	YRHl/F7rWfimC4rMPu5wEpST8aXo1HXUnvE7l0+09wOS6ZZFuIJvAfK7anFx3wbMUWcYm+SorvE
	LwFa2nr8sbfJdQoSwklvSvOBwq8o/4YIJSPkiQ+HBV1fjsB2Jx7iJh8Hebj0Lj+0qNJDxfnbPAZ
	H+et26qC/9g==
X-Received: by 2002:a05:690e:4084:b0:681:e3ba:e9d6 with SMTP id
 956f58d0204a3-6820eb5ff65mr770993d50.74.1797955863929; Tue, 22 Dec 2026
 08:11:03 -0800 (PST)
MIME-Version: 1.0
References: <20261221225423.3863921-1-bruce.ashfield@gmail.com>
In-Reply-To: <20261221225423.3863921-1-bruce.ashfield@gmail.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Wed, 23 Dec 2026 00:10:52 +0800
X-Gm-Features: Aa3M54qKxTbVQ8QVceUK_K4T7W1pKdLnIm7Y9eS9Wg7Eym70usyeG56zPIxmnw4
Message-ID: <CAMKF1sp9-fOUXh+2P7ESzSgBdTZSY3b6QRE88_W9OSfTEx1q+Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/2] kernel: define the kernel toolchain
 assignments once
To: Bruce Ashfield <bruce.ashfield@gmail.com>
Cc: Patches and discussions about the oe-core layer <openembedded-core@lists.openembedded.org>, 
	Mengchi Cheng <mengcc@amazon.com>, Richard Purdie <richard.purdie@linuxfoundation.org>
Content-Type: multipart/alternative; boundary="000000000000976a9d06633b38ba"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 16:11:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253569

--000000000000976a9d06633b38ba
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Lgtm

On Tue, Dec 22, 2026, 6:54=E2=80=AFAM <bruce.ashfield@gmail.com> wrote:

> From: Bruce Ashfield <bruce.ashfield@gmail.com>
>
> v2 of the RFC from the "[PATCH] kernel: pass the kernel's AR and NM
> when building with clang" thread.
>
> We pass CC/LD/AR/OBJCOPY/STRIP to kbuild by hand at every place we
> call it: the kernel's EXTRA_OEMAKE, module.bbclass, make-mod-scripts,
> kernel-devicetree, merge_config.sh, do_config_analysis,
> do_kernel_configcheck and oe.kernel_module. The copies have drifted,
> and adding NM for clang LTO meant finding all of them again.
>
> Patch 2 defines KERNEL_TOOLCHAIN_ARGS once in kernel-arch.bbclass
> (inherited by the kernel, module-base and make-mod-scripts) and uses it
> everywhere, with a kernel_toolchain_env() helper for the python
> callers. It includes KERNEL_NM, so a clang kernel uses llvm-ar and
> llvm-nm throughout. Adding a tool later is a one-line change.
>
> Patch 1 bumps kern-tools for merge_config.sh passing AR, NM and
> OBJCOPY to make (Mengchi's patch, plus OBJCOPY, which X86_X32_ABI
> checks). Without it, kbuild's own assignments win and clang LTO is
> dropped at configme time.
>
> The rest of the "kernel-yocto: kern-tools error reporting" series has
> merged. This applies on top of the one patch from it that didn't,
> "[PATCH RESEND] kernel-yocto: report scc and merge_config.sh failures
> in do_kernel_configme", since both change the merge_config.sh line.
>
> v2:
>
>  - Pass --synthetic in KERNEL_NM for gcc on powerpc, which
>    arch/powerpc/Makefile adds and a command line NM overrides (Khem).
>
>  - Drop the vardeps on do_config_analysis and do_kernel_configcheck.
>    oe.kernel_module is in BBIMPORTS, so bitbake already sees it (Khem).
>
>  - Drop kernel-devicetree's leftover CC=3D"${KERNEL_CC} $cc_extra "
>    override. Nothing has set $cc_extra since get_cc_option() was
>    removed, so the DTB make now just uses the list (Richard).
>
>  - Drop the kernel-devsrc LLVM normalization patch. Making devsrc
>    match an on-target LLVM=3D1 build needs more than that (HOSTCC,
>    HOSTCXX, ld.bfd vs ld.lld), and I'll leave it for someone who
>    builds with clang.
>
> The do_kernel_configme merge_config.sh line is still long. It has
> been over 300 characters for years, this series doesn't make it
> longer (it ends up 55 shorter), and I don't want to reformat it in
> the same patch that changes it, since that hides the change. It can
> be split in a separate cleanup, which I can do after this merges.
> I'd like to stay completely focused on technical issues.
>
> kernel_toolchain_env() is still there: the python callers need the
> tools as a dict, and deriving it from KERNEL_TOOLCHAIN_ARGS keeps one
> list. A similar variable for the HOST* tools makes sense as a
> follow-up.
>
> Bruce
>
> Bruce Ashfield (2):
>   kern-tools: bump SRCREV for merge_config.sh AR, NM and OBJCOPY
>   kernel-arch: define the kernel tool assignments once
>
>  meta/classes-recipe/kernel-arch.bbclass              | 11 +++++++++++
>  meta/classes-recipe/kernel-devicetree.bbclass        |  2 +-
>  meta/classes-recipe/kernel-yocto.bbclass             | 12 +++---------
>  meta/classes-recipe/kernel.bbclass                   |  2 +-
>  meta/classes-recipe/module.bbclass                   |  7 ++-----
>  meta/lib/oe/kernel_module.py                         | 11 ++++++-----
>  .../kern-tools/kern-tools-native_git.bb              |  2 +-
>  .../make-mod-scripts/make-mod-scripts_1.0.bb         |  4 +---
>  8 files changed, 26 insertions(+), 25 deletions(-)
>
> --
> 2.43.0
>
>

--000000000000976a9d06633b38ba
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Lgtm</div><br><div class=3D"gmail_quote gmail_quote_conta=
iner"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Dec 22, 2026, 6:54=E2=
=80=AFAM  &lt;<a href=3D"mailto:bruce.ashfield@gmail.com">bruce.ashfield@gm=
ail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">From: Bruce Ashfield &lt;<a href=3D"mailto:bruce.ashfield@gmail.com"=
 target=3D"_blank" rel=3D"noreferrer">bruce.ashfield@gmail.com</a>&gt;<br>
<br>
v2 of the RFC from the &quot;[PATCH] kernel: pass the kernel&#39;s AR and N=
M<br>
when building with clang&quot; thread.<br>
<br>
We pass CC/LD/AR/OBJCOPY/STRIP to kbuild by hand at every place we<br>
call it: the kernel&#39;s EXTRA_OEMAKE, module.bbclass, make-mod-scripts,<b=
r>
kernel-devicetree, merge_config.sh, do_config_analysis,<br>
do_kernel_configcheck and oe.kernel_module. The copies have drifted,<br>
and adding NM for clang LTO meant finding all of them again.<br>
<br>
Patch 2 defines KERNEL_TOOLCHAIN_ARGS once in kernel-arch.bbclass<br>
(inherited by the kernel, module-base and make-mod-scripts) and uses it<br>
everywhere, with a kernel_toolchain_env() helper for the python<br>
callers. It includes KERNEL_NM, so a clang kernel uses llvm-ar and<br>
llvm-nm throughout. Adding a tool later is a one-line change.<br>
<br>
Patch 1 bumps kern-tools for merge_config.sh passing AR, NM and<br>
OBJCOPY to make (Mengchi&#39;s patch, plus OBJCOPY, which X86_X32_ABI<br>
checks). Without it, kbuild&#39;s own assignments win and clang LTO is<br>
dropped at configme time.<br>
<br>
The rest of the &quot;kernel-yocto: kern-tools error reporting&quot; series=
 has<br>
merged. This applies on top of the one patch from it that didn&#39;t,<br>
&quot;[PATCH RESEND] kernel-yocto: report scc and merge_config.sh failures<=
br>
in do_kernel_configme&quot;, since both change the merge_config.sh line.<br=
>
<br>
v2:<br>
<br>
=C2=A0- Pass --synthetic in KERNEL_NM for gcc on powerpc, which<br>
=C2=A0 =C2=A0arch/powerpc/Makefile adds and a command line NM overrides (Kh=
em).<br>
<br>
=C2=A0- Drop the vardeps on do_config_analysis and do_kernel_configcheck.<b=
r>
=C2=A0 =C2=A0oe.kernel_module is in BBIMPORTS, so bitbake already sees it (=
Khem).<br>
<br>
=C2=A0- Drop kernel-devicetree&#39;s leftover CC=3D&quot;${KERNEL_CC} $cc_e=
xtra &quot;<br>
=C2=A0 =C2=A0override. Nothing has set $cc_extra since get_cc_option() was<=
br>
=C2=A0 =C2=A0removed, so the DTB make now just uses the list (Richard).<br>
<br>
=C2=A0- Drop the kernel-devsrc LLVM normalization patch. Making devsrc<br>
=C2=A0 =C2=A0match an on-target LLVM=3D1 build needs more than that (HOSTCC=
,<br>
=C2=A0 =C2=A0HOSTCXX, ld.bfd vs ld.lld), and I&#39;ll leave it for someone =
who<br>
=C2=A0 =C2=A0builds with clang.<br>
<br>
The do_kernel_configme merge_config.sh line is still long. It has<br>
been over 300 characters for years, this series doesn&#39;t make it<br>
longer (it ends up 55 shorter), and I don&#39;t want to reformat it in<br>
the same patch that changes it, since that hides the change. It can<br>
be split in a separate cleanup, which I can do after this merges.<br>
I&#39;d like to stay completely focused on technical issues.<br>
<br>
kernel_toolchain_env() is still there: the python callers need the<br>
tools as a dict, and deriving it from KERNEL_TOOLCHAIN_ARGS keeps one<br>
list. A similar variable for the HOST* tools makes sense as a<br>
follow-up.<br>
<br>
Bruce<br>
<br>
Bruce Ashfield (2):<br>
=C2=A0 kern-tools: bump SRCREV for merge_config.sh AR, NM and OBJCOPY<br>
=C2=A0 kernel-arch: define the kernel tool assignments once<br>
<br>
=C2=A0meta/classes-recipe/kernel-arch.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 | 11 +++++++++++<br>
=C2=A0meta/classes-recipe/kernel-devicetree.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 2 +-<br>
=C2=A0meta/classes-recipe/kernel-yocto.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0| 12 +++---------<br>
=C2=A0meta/classes-recipe/kernel.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 2 +-<br>
=C2=A0meta/classes-recipe/module.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 7 ++-----<br>
=C2=A0meta/lib/oe/kernel_module.py=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 11 ++++++-----<br>
=C2=A0.../kern-tools/<a href=3D"http://kern-tools-native_git.bb" rel=3D"nor=
eferrer noreferrer" target=3D"_blank">kern-tools-native_git.bb</a>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 2 +-<br>
=C2=A0.../make-mod-scripts/<a href=3D"http://make-mod-scripts_1.0.bb" rel=
=3D"noreferrer noreferrer" target=3D"_blank">make-mod-scripts_1.0.bb</a>=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 4 +---<br>
=C2=A08 files changed, 26 insertions(+), 25 deletions(-)<br>
<br>
-- <br>
2.43.0<br>
<br>
</blockquote></div>

--000000000000976a9d06633b38ba--
