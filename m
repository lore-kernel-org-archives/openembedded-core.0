Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22540.1797519655605372950
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 07:00:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C0d0FOlP;
 spf=pass (domain: gmail.com, ip: 209.85.222.41, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso178577241.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 07:00:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519654; cv=none;
        d=google.com; s=arc-20260327;
        b=PXoulrBU15UbhSI55gJZrjvhlq6CKTrqOYUEu0PRo96a0Vo8pUMdmVUan0r5KC+vbm
         2ujbowK3ufcGaBOc0ppQHuM42yZ93tq5v2hX8dblwYVpKol8GZZlv1Oe2HvpIXlIKTWW
         0JAq9eilYl00W0KK65KClwfQbcmzrhC+U8ni+0csouRMvjJ8cZJ4GWu+6f7aVu+xGvRk
         //50DYIEB6k3lIFeYR/Q/D3HBmVlGWZCZccLRpZ/RQ9x2l+77Z0CMX4VvXtcsb9qs2tZ
         e23HpnswtF/zZUpW6Zh2a4xHRxbUaM8MICXo/hGakDvimShohWTj/lLWGgoOpKtlyv3t
         Ye8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=m3qapxgVTlpzoai6ngXurka3IHlzW7nx5HyCKLVTvZ4=;
        fh=+8wumwlvTP1dFOpd1lAQCMRKVDBPsEchxLUNIPqPuEA=;
        b=jRDfyghyV6JaM/IaFo47G7RcOxhh2tHdGX01muKwUJ6jDVERYNs9rvRJa1cf7c0eCC
         LxCtRWUbCI/c+g6ZNqUV4eK68UCLZ+91Q8+RCpJG+XPb56K4zaZJNYdl636AMKwoy4QG
         6/W8veOhW29pF/exQ5BqhytQFU2VIWsxoVE6qVPvnoYyeqds1NU/YzHwiV90H7Stfw90
         M+wjD8bsK1r2Z884lmS9hsTDUGxnaJrVBc/SSXbZjya74P52ifDajvV4LLMgaKTMmBfs
         qePRdxZoNLa4mLNobECkh5O5oQARavDnzGdskKe/vIbs89rZQKSOkmBl8HpjHgOGiR/0
         dE0Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519654; x=1798124454; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m3qapxgVTlpzoai6ngXurka3IHlzW7nx5HyCKLVTvZ4=;
        b=C0d0FOlPtG0ccpS82rg6tqxg8m6ac37HVPnOxXJnP0jWBMK9RS1N4ewnf36GvHauFA
         UgV9m9z4+VqT3Vpq+jGbeZg6Z9mVtx/PHMuINVUvdgwymgEgpgXVD7oVoWIwdAVgw35y
         PN9bV0ykOnr0uthUBTmaIbFikRS0E5NJe3bv7m+p0+jy4p/+jahBp2DfPgh0+XXSD1PB
         5UaAZ7bj7ukcTPX6+XX7nLsg/0D0xVPPYYrT/db9lMjopiVCAsCSEOVrfi5BEzgWY4l5
         PmmnDI3/s9ppxMWX/cul+4u49kks9IfA5JrUMJF8iZDGFx97j5qhzmwj6w1KGpSaLKAi
         NuQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519654; x=1798124454;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m3qapxgVTlpzoai6ngXurka3IHlzW7nx5HyCKLVTvZ4=;
        b=RoPNpesZK0BEZmNt9sCuJW+bOOt1J5/eHmPYqKfenqrTCDPTY847iLl7RTpbC2sivl
         Dv4LmvTObDjBDKsFSudrmzQhkcCOlTpZwIYWYz+Gu03IWjU/vyDVSenhZWhfXacAPO2X
         0In5d3GfiUXcgXbHPiIYRWm4Bfb1g4dRNSICed9DtcbOAHC8qJ4BjrShm6XMmhLtXUI3
         FcZ2CiFdFdMCYDFeK0yt9NVl7mpvaLqP8XyCV4Z2PdVk5NsKanR4WhzscE76ITaS+8ej
         FpBMGAw+mRWvbYNxK3WtPvJ0wLQCh8oTF5RId+WOT1BvVak4NUUEEXwBkpvX52eOKaCU
         R5ZA==
X-Forwarded-Encrypted: i=1; AL+hErEcXz4wnRc0lcjTxgryG8CDPsjwsbYlIXfVJBeIAaR1oejPjgFdayWB6SCQOI13NpUIldlxYcSHtIptj3WELsGXng==@lists.openembedded.org
X-Gm-Message-State: AB4q+uH0c+BJ+FCquhQmmXIknOsv+ZW5Fp0nCTkWs0YsELgaMR5ioqH7
	CUibwChzcEYiUrkXik2dd0+T39rRCE1IPn/loCiQ4X4N3cUqkHfcHaARMf/KGLt1XBwFogNBTHw
	VPuMOVtjjTy+SA6m0yGi88qQIFSNKBco=
X-Gm-Gg: AZFdTZc+RGLBhR0Ro15LMb8sshO2NYzCMlrmofJIEvWHAEq8QBabaRvfDn1BJLbtViB
	+OTkf6vkW5f/nO0a0gqnSdizxxN0psH3lvarixbLQ6fFg3522LfbwlGWOp9EAgHi55NsUZBMftg
	le4v0L+wnXguLKPbwetT7LmCIOiV4pXxT6fk0+5CG78zwcp5A2gelYCj6pbmSeoyq2OzDk5TCsV
	UHxLSnyEqeRu5JdU70RP2xfm7/GQmvEk3h3LgEnLy4XppmtsNwnlU8kwC3pEcRuSPjHjIRiuZGU
	uocCptjEQbIUS57zxnSUVfR19M/7ZO7YCRWSLYtlzoYi1iBJQMhxsJBVQTMvFqsLeVpm2uXhhUD
	ETHTxjQjpzxqZe2XOIhoBquQJqfyeZhD32TDiLu/T/AU7Kx/1E/opoGHlAqZj6Ygq/Ega2OI6cW
	W2hDHMkhW7FORfRqRF8rCMJt5NVMQyy9W3fvQZaWy9pRjBkZ4G3KjeXOSly6b5
X-Received: by 2002:a05:6102:3ec3:b0:7db:2005:4c14 with SMTP id
 ada2fe7eead31-7dd6c343c7fmr660974137.33.1797519654093; Thu, 17 Dec 2026
 07:00:54 -0800 (PST)
MIME-Version: 1.0
References: <20261217014925.2167347-1-mengcc@amazon.com> <CAMKF1sopq=iZYYrS6Em=JZn817a-dD8Rid9FMOrhOLq2FkripQ@mail.gmail.com>
 <18F20EF423153566.1004286@lists.openembedded.org>
In-Reply-To: <18F20EF423153566.1004286@lists.openembedded.org>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Thu, 17 Dec 2026 10:00:43 -0500
X-Gm-Features: Aa3M54pCbazqRehUC1ZFKYNDB5IIbiHnN3m8ffj1KmqkKE051mMrDi_NDI6OTf4
Message-ID: <CADkTA4MJ1Sf8ebK4kEUoHVcB=5+ejkgqtsWeCxuDMTE4GjtJug@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] kernel: pass the kernel's AR and NM when
 building with clang
To: bruce.ashfield@gmail.com, 
	Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: Khem Raj <raj.khem@gmail.com>, Mengchi Cheng <mengcc@amazon.com>, 
	openembedded-core@lists.openembedded.org, Olof Johansson <olofj@amazon.com>
Content-Type: multipart/alternative; boundary="00000000000075943e0662d5a82b"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 15:00:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253210

--00000000000075943e0662d5a82b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:54=E2=80=AFAM Bruce Ashfield via openembedded-cor=
e
<bruce.ashfield=3Dgmail.com@lists.openembedded.org> wrote:

>
>
> On Thu, Dec 17, 2026 at 4:20=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wro=
te:
>
>> Hi Mengchi,
>>
>> Thanks, this is needed for kernel compile with clang+lto . A few things:
>>
>> module.bbclass is missed. Its do_compile already passes AR but not NM,
>> and its do_install passes neither, so out-of-tree modules built against =
an
>> LTO kernel still end up with GNU nm on bitcode objects. Please add NM
>> there, and AR and NM to the do_install make call as well.
>>
>> The do_kernel_configme part does nothing until the merge_config.sh chang=
e
>> and a kern-tools-native SRCREV bump are in, because kbuild's own AR/NM
>> assignments win over the environment. Could you send the SRCREV bump
>> together with this as a series, so it lands as one working change?
>>
>
> I'll be the one that sends that bump.
>

I can elaborate. I have a series that is doing kernel tool cleanups, and
with it are a bunch of tools changes for error handling, etc. This change
will have to be stacked on top of that, and needs the rest of my series. So
the SRCREV bump will be in that series.

We've looked at this a few times, and with the better tools now (read:
agents to to do the research), we should stop hunting up all these call
sites and figure out a way to unify the flags if possible. I've started
doing that, and will follow up if there's an option that would help us not
need to coordinate so many of these in the future.

Bruce



>
> cheers,
>
> Bruce
>
>
>
>>
>> For the gcc case this now passes AR and NM explicitly where kbuild used
>> to pick ${CROSS_COMPILE}ar and nm itself. They are the same tools, but i=
t
>> does change the task signatures for every kernel, which is fine, just wo=
rth
>> a line in the commit message.
>>
>> Thanks,
>> -Khem
>>
>> On Wed, Dec 16, 2026 at 5:49=E2=80=AFPM Mengchi Cheng <mengcc@amazon.com=
> wrote:
>>
>>> With KERNEL_TOOLCHAIN =3D "clang", the kernel make, make-mod-scripts an=
d
>>> do_kernel_configme do not get AR and NM, so kbuild uses GNU ar and nm.
>>> HAS_LTO_CLANG requires the LLVM tools, so LTO and CFI cannot be enabled=
.
>>>
>>> Add KERNEL_NM and pass AR and NM to every task that runs Kconfig on the
>>> kernel tree: the kernel make, make-mod-scripts, do_kernel_configme and
>>> do_kernel_configcheck.
>>>
>>> Signed-off-by: Mengchi Cheng <mengcc@amazon.com>
>>> ---
>>>
>>> Notes:
>>>     Depends on the yocto-kernel-tools patch "merge_config.sh: pass AR
>>> and NM
>>>     to make when they are set":
>>>
>>> https://lists.yoctoproject.org/g/linux-yocto/topic/yocto_kernel_tools_p=
atch/122802349
>>>     and on a kern-tools-native SRCREV bump that includes it.
>>>
>>>     Tested on qemuarm64 (gcc; clang; clang + ld-is-lld +
>>>     CONFIG_LTO_CLANG_THIN=3Dy, booted) and qemux86-64.
>>>
>>>  meta/classes-recipe/kernel-arch.bbclass                      | 2 ++
>>>  meta/classes-recipe/kernel-yocto.bbclass                     | 4 +++-
>>>  meta/classes-recipe/kernel.bbclass                           | 1 +
>>>  meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb | 2 +-
>>>  4 files changed, 7 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/meta/classes-recipe/kernel-arch.bbclass
>>> b/meta/classes-recipe/kernel-arch.bbclass
>>> index 91cceb8dc1..8128a3bf2c 100644
>>> --- a/meta/classes-recipe/kernel-arch.bbclass
>>> +++ b/meta/classes-recipe/kernel-arch.bbclass
>>> @@ -19,6 +19,7 @@ KERNEL_CC:toolchain-gcc =3D "${CCACHE}${HOST_PREFIX}g=
cc
>>> ${TARGET_CC_KERNEL_ARCH} \
>>>  "
>>>  KERNEL_LD:toolchain-gcc =3D "${HOST_PREFIX}ld.bfd
>>> ${TARGET_LD_KERNEL_ARCH}"
>>>  KERNEL_AR:toolchain-gcc =3D "${HOST_PREFIX}ar ${TARGET_AR_KERNEL_ARCH}=
"
>>> +KERNEL_NM:toolchain-gcc =3D "${HOST_PREFIX}nm"
>>>  KERNEL_OBJCOPY:toolchain-gcc =3D "${HOST_PREFIX}objcopy
>>> ${TARGET_OBJCOPY_KERNEL_ARCH}"
>>>  # Code in package.py can't handle options on KERNEL_STRIP
>>>  KERNEL_STRIP:toolchain-gcc =3D "${HOST_PREFIX}strip"
>>> @@ -31,6 +32,7 @@ KERNEL_CC:toolchain-clang =3D "${CCACHE}clang
>>> ${TARGET_CC_KERNEL_ARCH} \
>>>  "
>>>  KERNEL_LD:toolchain-clang =3D "${@bb.utils.contains('DISTRO_FEATURES',
>>> 'ld-is-lld', 'ld.lld', '${HOST_PREFIX}ld.bfd', d)} ${TARGET_LD_KERNEL_A=
RCH}"
>>>  KERNEL_AR:toolchain-clang =3D "llvm-ar ${TARGET_AR_KERNEL_ARCH}"
>>> +KERNEL_NM:toolchain-clang =3D "llvm-nm"
>>>  KERNEL_OBJCOPY:toolchain-clang =3D "llvm-objcopy
>>> ${TARGET_OBJCOPY_KERNEL_ARCH}"
>>>  KERNEL_STRIP:toolchain-clang =3D "llvm-strip"
>>>  KERNEL_TOOLCHAIN ?=3D "gcc"
>>> diff --git a/meta/classes-recipe/kernel-yocto.bbclass
>>> b/meta/classes-recipe/kernel-yocto.bbclass
>>> index 86fa2a9954..8151162cd8 100644
>>> --- a/meta/classes-recipe/kernel-yocto.bbclass
>>> +++ b/meta/classes-recipe/kernel-yocto.bbclass
>>> @@ -497,7 +497,7 @@ do_kernel_configme() {
>>>                 bbfatal_log "Could not find configuration queue
>>> (${meta_dir}/config.queue)"
>>>         fi
>>>
>>> -       CFLAGS=3D"${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC=3D"${BUILD_CC}
>>> ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP=3D"${BUILD_CPP}" CC=3D"${KERN=
EL_CC}"
>>> LD=3D"${KERNEL_LD}" OBJCOPY=3D"${KERNEL_OBJCOPY}" STRIP=3D"${KERNEL_STR=
IP}"
>>> ARCH=3D${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} >
>>> ${meta_dir}/cfg/merge_config_build.log 2>&1
>>> +       CFLAGS=3D"${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC=3D"${BUILD_CC}
>>> ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP=3D"${BUILD_CPP}" CC=3D"${KERN=
EL_CC}"
>>> LD=3D"${KERNEL_LD}" AR=3D"${KERNEL_AR}" NM=3D"${KERNEL_NM}"
>>> OBJCOPY=3D"${KERNEL_OBJCOPY}" STRIP=3D"${KERNEL_STRIP}" ARCH=3D${ARCH}
>>> merge_config.sh -O ${B} ${config_flags} ${configs} >
>>> ${meta_dir}/cfg/merge_config_build.log 2>&1
>>>         if [ $? -ne 0 -o ! -f ${B}/.config ]; then
>>>                 bberror "Could not generate a .config for
>>> ${KMACHINE}-${LINUX_KERNEL_TYPE}"
>>>                 if [ ${KCONF_AUDIT_LEVEL} -gt 1 ]; then
>>> @@ -602,6 +602,8 @@ python do_kernel_configcheck() {
>>>      env['PATH'] =3D "%s:%s%s" % (d.getVar('PATH'), s, "/scripts/util/"=
)
>>>      env['LD'] =3D d.getVar('KERNEL_LD')
>>>      env['CC'] =3D d.getVar('KERNEL_CC')
>>> +    env['AR'] =3D d.getVar('KERNEL_AR')
>>> +    env['NM'] =3D d.getVar('KERNEL_NM')
>>>      env['OBJCOPY'] =3D d.getVar('KERNEL_OBJCOPY')
>>>      env['STRIP'] =3D d.getVar('KERNEL_STRIP')
>>>      env['ARCH'] =3D d.getVar('ARCH')
>>> diff --git a/meta/classes-recipe/kernel.bbclass
>>> b/meta/classes-recipe/kernel.bbclass
>>> index 46da867a63..3fa157c969 100644
>>> --- a/meta/classes-recipe/kernel.bbclass
>>> +++ b/meta/classes-recipe/kernel.bbclass
>>> @@ -251,6 +251,7 @@ EXTRA_OEMAKE +=3D ' CC=3D"${KERNEL_CC}"
>>> LD=3D"${KERNEL_LD}" OBJCOPY=3D"${KERNEL_OBJCOPY}
>>>  EXTRA_OEMAKE +=3D ' HOSTCC=3D"${BUILD_CC}" HOSTCFLAGS=3D"${BUILD_CFLAG=
S}"
>>> HOSTLDFLAGS=3D"${BUILD_LDFLAGS}" HOSTCPP=3D"${BUILD_CPP}"'
>>>  EXTRA_OEMAKE +=3D ' HOSTCXX=3D"${BUILD_CXX}"
>>> HOSTCXXFLAGS=3D"${BUILD_CXXFLAGS}"'
>>>  EXTRA_OEMAKE +=3D ' HOSTPKG_CONFIG=3D"pkg-config-native"'
>>> +EXTRA_OEMAKE +=3D ' AR=3D"${KERNEL_AR}" NM=3D"${KERNEL_NM}"'
>>>
>>>  KERNEL_ALT_IMAGETYPE ??=3D ""
>>>
>>> diff --git a/meta/recipes-kernel/make-mod-scripts/
>>> make-mod-scripts_1.0.bb b/meta/recipes-kernel/make-mod-scripts/
>>> make-mod-scripts_1.0.bb
>>> index 18768c1ec4..f55a0d9995 100644
>>> --- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
>>> +++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
>>> @@ -34,7 +34,7 @@ do_configure() {
>>>         unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
>>>         for t in prepare scripts_basic scripts; do
>>>                 oe_runmake CC=3D"${KERNEL_CC}" LD=3D"${KERNEL_LD}" \
>>> -               AR=3D"${KERNEL_AR}" OBJCOPY=3D"${KERNEL_OBJCOPY}" \
>>> +               AR=3D"${KERNEL_AR}" NM=3D"${KERNEL_NM}"
>>> OBJCOPY=3D"${KERNEL_OBJCOPY}" \
>>>                 STRIP=3D"${KERNEL_STRIP}" \
>>>                 -C ${STAGING_KERNEL_DIR} O=3D${STAGING_KERNEL_BUILDDIR}=
 $t
>>>         done
>>>
>>
>
> --
> - Thou shalt not follow the NULL pointer, for chaos and madness await the=
e
> at its end
> - "Use the force Harry" - Gandalf, Star Trek II
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253204):
> https://lists.openembedded.org/g/openembedded-core/message/253204
> Mute This Topic: https://lists.openembedded.org/mt/122802546/1050810
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> bruce.ashfield@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--00000000000075943e0662d5a82b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 17, 2026 at 8:54=
=E2=80=AFAM Bruce Ashfield via openembedded-core &lt;bruce.ashfield=3D<a hr=
ef=3D"mailto:gmail.com@lists.openembedded.org">gmail.com@lists.openembedded=
.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex"><div dir=3D"ltr"><div dir=3D"ltr"><div style=3D"font-size:small"><br></=
div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_at=
tr">On Thu, Dec 17, 2026 at 4:20=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:=
raj.khem@gmail.com" target=3D"_blank">raj.khem@gmail.com</a>&gt; wrote:<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr">Hi=
 Mengchi,<br><br>Thanks, this is needed for kernel compile with clang+lto .=
 A few things:<br><br>module.bbclass is missed. Its do_compile already pass=
es AR but not NM, and its do_install passes neither, so out-of-tree modules=
 built against an LTO kernel still end up with GNU nm on bitcode objects. P=
lease add NM there, and AR and NM to the do_install make call as well.<br><=
br>The do_kernel_configme part does nothing until the merge_config.sh chang=
e and a kern-tools-native SRCREV bump are in, because kbuild&#39;s own AR/N=
M assignments win over the environment. Could you send the SRCREV bump toge=
ther with this as a series, so it lands as one working change?<br></div></b=
lockquote><div><br></div><div><div style=3D"font-size:small">I&#39;ll be th=
e one that sends that bump.</div></div></div></div></blockquote><div><br></=
div><div><div class=3D"gmail_default" style=3D"font-size:small">I can elabo=
rate. I have a series that is doing kernel tool cleanups, and with it are a=
 bunch of tools changes for error handling, etc. This change will have to b=
e stacked on top of that, and needs the rest of my series. So the SRCREV bu=
mp will be in that series.</div><div class=3D"gmail_default" style=3D"font-=
size:small"><br></div><div class=3D"gmail_default" style=3D"font-size:small=
">We&#39;ve looked at this a few times, and with the better tools now (read=
: agents to to do the research), we should stop hunting up all these call s=
ites and figure out a way to unify the flags if possible. I&#39;ve started =
doing that, and will follow up if there&#39;s an option that would help us =
not need to coordinate so many of these in the future.<br></div><div class=
=3D"gmail_default" style=3D"font-size:small"><br></div><div class=3D"gmail_=
default" style=3D"font-size:small">Bruce</div><br></div><div>=C2=A0</div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=
=3D"gmail_quote"><div><div style=3D"font-size:small"><br></div><div style=
=3D"font-size:small">cheers,</div><div style=3D"font-size:small"><br></div>=
<div style=3D"font-size:small">Bruce</div><br></div><div>=C2=A0</div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><br>For the gc=
c case this now passes AR and NM explicitly where kbuild used to pick ${CRO=
SS_COMPILE}ar and nm itself. They are the same tools, but it does change th=
e task signatures for every kernel, which is fine, just worth a line in the=
 commit message.<br><br>Thanks,<br>-Khem</div><br><div class=3D"gmail_quote=
"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 16, 2026 at 5:49=E2=80=
=AFPM Mengchi Cheng &lt;<a href=3D"mailto:mengcc@amazon.com" target=3D"_bla=
nk">mengcc@amazon.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,20=
4);padding-left:1ex">With KERNEL_TOOLCHAIN =3D &quot;clang&quot;, the kerne=
l make, make-mod-scripts and<br>
do_kernel_configme do not get AR and NM, so kbuild uses GNU ar and nm.<br>
HAS_LTO_CLANG requires the LLVM tools, so LTO and CFI cannot be enabled.<br=
>
<br>
Add KERNEL_NM and pass AR and NM to every task that runs Kconfig on the<br>
kernel tree: the kernel make, make-mod-scripts, do_kernel_configme and<br>
do_kernel_configcheck.<br>
<br>
Signed-off-by: Mengchi Cheng &lt;<a href=3D"mailto:mengcc@amazon.com" targe=
t=3D"_blank">mengcc@amazon.com</a>&gt;<br>
---<br>
<br>
Notes:<br>
=C2=A0 =C2=A0 Depends on the yocto-kernel-tools patch &quot;merge_config.sh=
: pass AR and NM<br>
=C2=A0 =C2=A0 to make when they are set&quot;:<br>
=C2=A0 =C2=A0 <a href=3D"https://lists.yoctoproject.org/g/linux-yocto/topic=
/yocto_kernel_tools_patch/122802349" rel=3D"noreferrer" target=3D"_blank">h=
ttps://lists.yoctoproject.org/g/linux-yocto/topic/yocto_kernel_tools_patch/=
122802349</a><br>
=C2=A0 =C2=A0 and on a kern-tools-native SRCREV bump that includes it.<br>
<br>
=C2=A0 =C2=A0 Tested on qemuarm64 (gcc; clang; clang + ld-is-lld +<br>
=C2=A0 =C2=A0 CONFIG_LTO_CLANG_THIN=3Dy, booted) and qemux86-64.<br>
<br>
=C2=A0meta/classes-recipe/kernel-arch.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 ++<br>
=C2=A0meta/classes-recipe/kernel-yocto.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 4 +++-<br>
=C2=A0meta/classes-recipe/kernel.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 1 +<br>
=C2=A0meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mod-scrip=
ts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0.bb</a>=
 | 2 +-<br>
=C2=A04 files changed, 7 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/meta/classes-recipe/kernel-arch.bbclass b/meta/classes-recipe/=
kernel-arch.bbclass<br>
index 91cceb8dc1..8128a3bf2c 100644<br>
--- a/meta/classes-recipe/kernel-arch.bbclass<br>
+++ b/meta/classes-recipe/kernel-arch.bbclass<br>
@@ -19,6 +19,7 @@ KERNEL_CC:toolchain-gcc =3D &quot;${CCACHE}${HOST_PREFIX}=
gcc ${TARGET_CC_KERNEL_ARCH} \<br>
=C2=A0&quot;<br>
=C2=A0KERNEL_LD:toolchain-gcc =3D &quot;${HOST_PREFIX}ld.bfd ${TARGET_LD_KE=
RNEL_ARCH}&quot;<br>
=C2=A0KERNEL_AR:toolchain-gcc =3D &quot;${HOST_PREFIX}ar ${TARGET_AR_KERNEL=
_ARCH}&quot;<br>
+KERNEL_NM:toolchain-gcc =3D &quot;${HOST_PREFIX}nm&quot;<br>
=C2=A0KERNEL_OBJCOPY:toolchain-gcc =3D &quot;${HOST_PREFIX}objcopy ${TARGET=
_OBJCOPY_KERNEL_ARCH}&quot;<br>
=C2=A0# Code in package.py can&#39;t handle options on KERNEL_STRIP<br>
=C2=A0KERNEL_STRIP:toolchain-gcc =3D &quot;${HOST_PREFIX}strip&quot;<br>
@@ -31,6 +32,7 @@ KERNEL_CC:toolchain-clang =3D &quot;${CCACHE}clang ${TARG=
ET_CC_KERNEL_ARCH} \<br>
=C2=A0&quot;<br>
=C2=A0KERNEL_LD:toolchain-clang =3D &quot;${@bb.utils.contains(&#39;DISTRO_=
FEATURES&#39;, &#39;ld-is-lld&#39;, &#39;ld.lld&#39;, &#39;${HOST_PREFIX}ld=
.bfd&#39;, d)} ${TARGET_LD_KERNEL_ARCH}&quot;<br>
=C2=A0KERNEL_AR:toolchain-clang =3D &quot;llvm-ar ${TARGET_AR_KERNEL_ARCH}&=
quot;<br>
+KERNEL_NM:toolchain-clang =3D &quot;llvm-nm&quot;<br>
=C2=A0KERNEL_OBJCOPY:toolchain-clang =3D &quot;llvm-objcopy ${TARGET_OBJCOP=
Y_KERNEL_ARCH}&quot;<br>
=C2=A0KERNEL_STRIP:toolchain-clang =3D &quot;llvm-strip&quot;<br>
=C2=A0KERNEL_TOOLCHAIN ?=3D &quot;gcc&quot;<br>
diff --git a/meta/classes-recipe/kernel-yocto.bbclass b/meta/classes-recipe=
/kernel-yocto.bbclass<br>
index 86fa2a9954..8151162cd8 100644<br>
--- a/meta/classes-recipe/kernel-yocto.bbclass<br>
+++ b/meta/classes-recipe/kernel-yocto.bbclass<br>
@@ -497,7 +497,7 @@ do_kernel_configme() {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bbfatal_log &quot;C=
ould not find configuration queue (${meta_dir}/config.queue)&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0CFLAGS=3D&quot;${CFLAGS} ${TOOLCHAIN_OPTIONS}&q=
uot; HOSTCC=3D&quot;${BUILD_CC} ${BUILD_CFLAGS} ${BUILD_LDFLAGS}&quot; HOST=
CPP=3D&quot;${BUILD_CPP}&quot; CC=3D&quot;${KERNEL_CC}&quot; LD=3D&quot;${K=
ERNEL_LD}&quot; OBJCOPY=3D&quot;${KERNEL_OBJCOPY}&quot; STRIP=3D&quot;${KER=
NEL_STRIP}&quot; ARCH=3D${ARCH} merge_config.sh -O ${B} ${config_flags} ${c=
onfigs} &gt; ${meta_dir}/cfg/merge_config_build.log 2&gt;&amp;1<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0CFLAGS=3D&quot;${CFLAGS} ${TOOLCHAIN_OPTIONS}&q=
uot; HOSTCC=3D&quot;${BUILD_CC} ${BUILD_CFLAGS} ${BUILD_LDFLAGS}&quot; HOST=
CPP=3D&quot;${BUILD_CPP}&quot; CC=3D&quot;${KERNEL_CC}&quot; LD=3D&quot;${K=
ERNEL_LD}&quot; AR=3D&quot;${KERNEL_AR}&quot; NM=3D&quot;${KERNEL_NM}&quot;=
 OBJCOPY=3D&quot;${KERNEL_OBJCOPY}&quot; STRIP=3D&quot;${KERNEL_STRIP}&quot=
; ARCH=3D${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} &gt; ${=
meta_dir}/cfg/merge_config_build.log 2&gt;&amp;1<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ $? -ne 0 -o ! -f ${B}/.config ]; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bberror &quot;Could=
 not generate a .config for ${KMACHINE}-${LINUX_KERNEL_TYPE}&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ ${KCONF_AUDIT_=
LEVEL} -gt 1 ]; then<br>
@@ -602,6 +602,8 @@ python do_kernel_configcheck() {<br>
=C2=A0 =C2=A0 =C2=A0env[&#39;PATH&#39;] =3D &quot;%s:%s%s&quot; % (d.getVar=
(&#39;PATH&#39;), s, &quot;/scripts/util/&quot;)<br>
=C2=A0 =C2=A0 =C2=A0env[&#39;LD&#39;] =3D d.getVar(&#39;KERNEL_LD&#39;)<br>
=C2=A0 =C2=A0 =C2=A0env[&#39;CC&#39;] =3D d.getVar(&#39;KERNEL_CC&#39;)<br>
+=C2=A0 =C2=A0 env[&#39;AR&#39;] =3D d.getVar(&#39;KERNEL_AR&#39;)<br>
+=C2=A0 =C2=A0 env[&#39;NM&#39;] =3D d.getVar(&#39;KERNEL_NM&#39;)<br>
=C2=A0 =C2=A0 =C2=A0env[&#39;OBJCOPY&#39;] =3D d.getVar(&#39;KERNEL_OBJCOPY=
&#39;)<br>
=C2=A0 =C2=A0 =C2=A0env[&#39;STRIP&#39;] =3D d.getVar(&#39;KERNEL_STRIP&#39=
;)<br>
=C2=A0 =C2=A0 =C2=A0env[&#39;ARCH&#39;] =3D d.getVar(&#39;ARCH&#39;)<br>
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kerne=
l.bbclass<br>
index 46da867a63..3fa157c969 100644<br>
--- a/meta/classes-recipe/kernel.bbclass<br>
+++ b/meta/classes-recipe/kernel.bbclass<br>
@@ -251,6 +251,7 @@ EXTRA_OEMAKE +=3D &#39; CC=3D&quot;${KERNEL_CC}&quot; L=
D=3D&quot;${KERNEL_LD}&quot; OBJCOPY=3D&quot;${KERNEL_OBJCOPY}<br>
=C2=A0EXTRA_OEMAKE +=3D &#39; HOSTCC=3D&quot;${BUILD_CC}&quot; HOSTCFLAGS=
=3D&quot;${BUILD_CFLAGS}&quot; HOSTLDFLAGS=3D&quot;${BUILD_LDFLAGS}&quot; H=
OSTCPP=3D&quot;${BUILD_CPP}&quot;&#39;<br>
=C2=A0EXTRA_OEMAKE +=3D &#39; HOSTCXX=3D&quot;${BUILD_CXX}&quot; HOSTCXXFLA=
GS=3D&quot;${BUILD_CXXFLAGS}&quot;&#39;<br>
=C2=A0EXTRA_OEMAKE +=3D &#39; HOSTPKG_CONFIG=3D&quot;pkg-config-native&quot=
;&#39;<br>
+EXTRA_OEMAKE +=3D &#39; AR=3D&quot;${KERNEL_AR}&quot; NM=3D&quot;${KERNEL_=
NM}&quot;&#39;<br>
<br>
=C2=A0KERNEL_ALT_IMAGETYPE ??=3D &quot;&quot;<br>
<br>
diff --git a/meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mo=
d-scripts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0=
.bb</a> b/meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mod-s=
cripts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0.bb=
</a><br>
index 18768c1ec4..f55a0d9995 100644<br>
--- a/meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mod-scrip=
ts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0.bb</a>=
<br>
+++ b/meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mod-scrip=
ts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0.bb</a>=
<br>
@@ -34,7 +34,7 @@ do_configure() {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 for t in prepare scripts_basic scripts; do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 oe_runmake CC=3D&qu=
ot;${KERNEL_CC}&quot; LD=3D&quot;${KERNEL_LD}&quot; \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0AR=3D&quot;${KERNEL=
_AR}&quot; OBJCOPY=3D&quot;${KERNEL_OBJCOPY}&quot; \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0AR=3D&quot;${KERNEL=
_AR}&quot; NM=3D&quot;${KERNEL_NM}&quot; OBJCOPY=3D&quot;${KERNEL_OBJCOPY}&=
quot; \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 STRIP=3D&quot;${KER=
NEL_STRIP}&quot; \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -C ${STAGING_KERNEL=
_DIR} O=3D${STAGING_KERNEL_BUILDDIR} $t<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 done<br>
</blockquote></div>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253204): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253204" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253204</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122802546/105=
0810" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122802546/1050810</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:bruce.ashfield@gmail.com" =
target=3D"_blank">bruce.ashfield@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--00000000000075943e0662d5a82b--
