Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21117.1797515642725016238
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:54:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bnNYKFXF;
 spf=pass (domain: gmail.com, ip: 209.85.221.178, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f19b562441so411905e0c.2
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:54:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515642; cv=none;
        d=google.com; s=arc-20260327;
        b=WCRvjECcFhS0dafbYKysBNn9mNHKY/vpZPaCkgBK8IHEIZi1mvhj1jeSjsJYN04Kst
         HFpnsjmtncZWcigW5uZCVPMQurzVR0clqe/fSrFVAIw/wMjDG4a/5uz8UB+8nQhqPjvN
         ZJ2D+GncTEVrE4cX0KjXruuWoiGrLdYeI0kCXJDlWxpDqR594e4DKbycMPa5rFwsiOCZ
         unNiqtFzsS8J7U7wCegJOzyO1LlBy0cC6DW75W6Nvgh+PRAOmce9+uiicX2mPNTGFGre
         zfIP309bp/JPYxEZlCN0e90+633VakwzB8bNbSEhzvxnM5yaTvJwQh9BpVjQ3hC0mnKa
         hDRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jHtVbRueYRzdiCRq0CNqiAAtnHTCsAUoIbaVoDfG/zo=;
        fh=qnx57syPcZiM53tuv5bYDVwb2UZ4rV0Ov8u/AHyOWIg=;
        b=sX5zAsVmADsFOyJs0NoFa4T/aJ7K18P/U3oT3gU0Tf3bNjfI92eXZjEMPsTpEqsu0k
         2uQR5b0XKMxR2T2dhsqVr35OAs8RYvEdclxRlwyuTggAaCrBSAsvw49dsZPeesMZYsVS
         ftMbO5q0b2uLE/mEDqEJ+TrAxBexP7+lB1qD2hCGCujYA5Bf6cx8UrBklgvg5nM+nzj3
         w68JdIFJDufGoIfO/YNwYZcjSWDd3NkUnZ0t0un/Ix4Qv8mTufYZUA1RDGoUAqQ8UMXa
         Qk/+Nho2ZW2LZP8RLVh3OIv3ZKcMu1Md0F13NRNs9kgJXPOwXSNrwKJ+ro10qrzx6LCX
         zktg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515642; x=1798120442; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHtVbRueYRzdiCRq0CNqiAAtnHTCsAUoIbaVoDfG/zo=;
        b=bnNYKFXFSbzYs3V4m84Fq7AsIcaDcro2GycxL2ynIx4h/MC/Hh1ZAwIDxG6NVG7N0Z
         I26q9v9QXbYbn1QCZY09GluiCU+n7TY4jX/9wkI5UVFe8EruGCFUExA8n4Wfjvmur0Fj
         bOXl/a+x+g+J+x573zjCRedizFXbNxm4Faml0ITTIzzB39mECowQ/5FJReB8HVcMQ5WV
         ZtjeuEaLpguOM+oJTSGmuItsZ4BsjKdcBnDhoEI9b0QhhBkFZeuyR8pQ5XcW7QlWy/6M
         OlADfYfcsGo7gwjH+ryjUdiN7og/HxI0GQotQB7A8hfmWHrAv6kk557UXci0dIKYAflU
         4MeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515642; x=1798120442;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jHtVbRueYRzdiCRq0CNqiAAtnHTCsAUoIbaVoDfG/zo=;
        b=OuVlp0ar45t1MB/RK/wT1Q6gbQhEGP3r7DEylxyDluHRk8MfC00/OW5lzQuODXwpJq
         NirgbbL/H8beGF2uksiFBIkl2/jewgCDfQK5bC6vzSRn2nr5anAg9gFP5UQFeBxbsm4Y
         VKEdmkXmE992GJwLk8e3av069lh9Hfz7GExFpC2mbAG+tQs0Do977ds0se8qPVToNkhq
         XXl6RNMhiU+/sxsaRK9K/+SrBBxj35TI8dWKfhtFrx9fWjCSiYTXhyH5MS406jeCatJA
         /6HS/Zaf2SfL0lshxqHlrQ+mgrNPJXVWJluyx6LA4G41DASMqquliEA573luq8mAoOey
         g7TA==
X-Forwarded-Encrypted: i=1; AL+hErFGqjddN/5B738cqsA2kfuBXODN0bK0WGAb9fzEE95q5mu97QZMtLgQVhNhYVMtL+OZLzJypwy+9EufzjCgWvJLuQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHHfhzlGYdA6TGhL7mlfJQ2LamTtJDFCFaKTRWDk/f3absG2qoM
	3V7oCoZpgIvfKfK9Xj+CsZQ+Lv2slM7j9WG1dG+oMjUbmOLoOBNFfdUUdzKEp1vzS57w+7tdBqH
	EleCPkpagf6daUiQUhJbuItEtog61HHQ=
X-Gm-Gg: AZFdTZe9tWakIR5U5fqM+qSehud+JxwRmHKkNa2jLdHKXiuX+CvVlSW55E2RAEELB+p
	21/GnK8+8RdKvKhm8Koti1+gtmBe7DGQ6ZoyyuEZejEKrYLpP+bcHQ3A44fpFAwnL81sPj8Z/Vn
	yCCldyRz10elFviLZQEoS55bMLawrakVU9vTT/azGNKLxn3rUG7+JgriUQjdjO7NCCM3ZEqd9gd
	AHv1cpaqMqddPPF8/72txfFx75dQkoRT4XVo67SJs4hdVRUtVF5mz89wMWP0JYGob/4Me8nZN8W
	wDlk6fqL1GS27NOYwQTgevG4QcfXi6yJ92aypZZuSqR1RmK9s8yeUHdJYKfWhyKGBEj8/uLWt2t
	lK/Ua2LXskT0xWLS/idJW6S3oMPRSeZ93OxEqPiPHHk6eUcA1mWkjDtq8altC6PGjiLp0SY/HGd
	1pdIOEL2Td0RHUnKAI8W0JDSCAlx6yw2nSgMoIF2RM5IOjqTDOTDWRPXQAjOaKpylTqVbDSRH7g
	QIg3CpDJVhQNN54iPg/XuJ5
X-Received: by 2002:a05:6122:8f0d:b0:5f0:3964:5bf6 with SMTP id
 71dfb90a1353d-5f1bfb6a96dmr726827e0c.14.1797515641501; Thu, 17 Dec 2026
 05:54:01 -0800 (PST)
MIME-Version: 1.0
References: <20261217014925.2167347-1-mengcc@amazon.com> <CAMKF1sopq=iZYYrS6Em=JZn817a-dD8Rid9FMOrhOLq2FkripQ@mail.gmail.com>
In-Reply-To: <CAMKF1sopq=iZYYrS6Em=JZn817a-dD8Rid9FMOrhOLq2FkripQ@mail.gmail.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Thu, 17 Dec 2026 08:53:50 -0500
X-Gm-Features: Aa3M54pdRP9Xy7bqOSwHLryQv067ItEaH4p7L7Hu6r0Wnn49JH4ce4Oe3UypWHE
Message-ID: <CADkTA4M82BGXQKJcHSG44GW4MVb=EowMAH7PU1+5zjgao1=CkA@mail.gmail.com>
Subject: Re: [PATCH] kernel: pass the kernel's AR and NM when building with clang
To: Khem Raj <raj.khem@gmail.com>
Cc: Mengchi Cheng <mengcc@amazon.com>, openembedded-core@lists.openembedded.org, 
	Olof Johansson <olofj@amazon.com>
Content-Type: multipart/alternative; boundary="0000000000004a3c700662d4b9ba"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:54:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253204

--0000000000004a3c700662d4b9ba
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 4:20=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrote=
:

> Hi Mengchi,
>
> Thanks, this is needed for kernel compile with clang+lto . A few things:
>
> module.bbclass is missed. Its do_compile already passes AR but not NM, an=
d
> its do_install passes neither, so out-of-tree modules built against an LT=
O
> kernel still end up with GNU nm on bitcode objects. Please add NM there,
> and AR and NM to the do_install make call as well.
>
> The do_kernel_configme part does nothing until the merge_config.sh change
> and a kern-tools-native SRCREV bump are in, because kbuild's own AR/NM
> assignments win over the environment. Could you send the SRCREV bump
> together with this as a series, so it lands as one working change?
>

I'll be the one that sends that bump.

cheers,

Bruce



>
> For the gcc case this now passes AR and NM explicitly where kbuild used t=
o
> pick ${CROSS_COMPILE}ar and nm itself. They are the same tools, but it do=
es
> change the task signatures for every kernel, which is fine, just worth a
> line in the commit message.
>
> Thanks,
> -Khem
>
> On Wed, Dec 16, 2026 at 5:49=E2=80=AFPM Mengchi Cheng <mengcc@amazon.com>=
 wrote:
>
>> With KERNEL_TOOLCHAIN =3D "clang", the kernel make, make-mod-scripts and
>> do_kernel_configme do not get AR and NM, so kbuild uses GNU ar and nm.
>> HAS_LTO_CLANG requires the LLVM tools, so LTO and CFI cannot be enabled.
>>
>> Add KERNEL_NM and pass AR and NM to every task that runs Kconfig on the
>> kernel tree: the kernel make, make-mod-scripts, do_kernel_configme and
>> do_kernel_configcheck.
>>
>> Signed-off-by: Mengchi Cheng <mengcc@amazon.com>
>> ---
>>
>> Notes:
>>     Depends on the yocto-kernel-tools patch "merge_config.sh: pass AR an=
d
>> NM
>>     to make when they are set":
>>
>> https://lists.yoctoproject.org/g/linux-yocto/topic/yocto_kernel_tools_pa=
tch/122802349
>>     and on a kern-tools-native SRCREV bump that includes it.
>>
>>     Tested on qemuarm64 (gcc; clang; clang + ld-is-lld +
>>     CONFIG_LTO_CLANG_THIN=3Dy, booted) and qemux86-64.
>>
>>  meta/classes-recipe/kernel-arch.bbclass                      | 2 ++
>>  meta/classes-recipe/kernel-yocto.bbclass                     | 4 +++-
>>  meta/classes-recipe/kernel.bbclass                           | 1 +
>>  meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb | 2 +-
>>  4 files changed, 7 insertions(+), 2 deletions(-)
>>
>> diff --git a/meta/classes-recipe/kernel-arch.bbclass
>> b/meta/classes-recipe/kernel-arch.bbclass
>> index 91cceb8dc1..8128a3bf2c 100644
>> --- a/meta/classes-recipe/kernel-arch.bbclass
>> +++ b/meta/classes-recipe/kernel-arch.bbclass
>> @@ -19,6 +19,7 @@ KERNEL_CC:toolchain-gcc =3D "${CCACHE}${HOST_PREFIX}gc=
c
>> ${TARGET_CC_KERNEL_ARCH} \
>>  "
>>  KERNEL_LD:toolchain-gcc =3D "${HOST_PREFIX}ld.bfd ${TARGET_LD_KERNEL_AR=
CH}"
>>  KERNEL_AR:toolchain-gcc =3D "${HOST_PREFIX}ar ${TARGET_AR_KERNEL_ARCH}"
>> +KERNEL_NM:toolchain-gcc =3D "${HOST_PREFIX}nm"
>>  KERNEL_OBJCOPY:toolchain-gcc =3D "${HOST_PREFIX}objcopy
>> ${TARGET_OBJCOPY_KERNEL_ARCH}"
>>  # Code in package.py can't handle options on KERNEL_STRIP
>>  KERNEL_STRIP:toolchain-gcc =3D "${HOST_PREFIX}strip"
>> @@ -31,6 +32,7 @@ KERNEL_CC:toolchain-clang =3D "${CCACHE}clang
>> ${TARGET_CC_KERNEL_ARCH} \
>>  "
>>  KERNEL_LD:toolchain-clang =3D "${@bb.utils.contains('DISTRO_FEATURES',
>> 'ld-is-lld', 'ld.lld', '${HOST_PREFIX}ld.bfd', d)} ${TARGET_LD_KERNEL_AR=
CH}"
>>  KERNEL_AR:toolchain-clang =3D "llvm-ar ${TARGET_AR_KERNEL_ARCH}"
>> +KERNEL_NM:toolchain-clang =3D "llvm-nm"
>>  KERNEL_OBJCOPY:toolchain-clang =3D "llvm-objcopy
>> ${TARGET_OBJCOPY_KERNEL_ARCH}"
>>  KERNEL_STRIP:toolchain-clang =3D "llvm-strip"
>>  KERNEL_TOOLCHAIN ?=3D "gcc"
>> diff --git a/meta/classes-recipe/kernel-yocto.bbclass
>> b/meta/classes-recipe/kernel-yocto.bbclass
>> index 86fa2a9954..8151162cd8 100644
>> --- a/meta/classes-recipe/kernel-yocto.bbclass
>> +++ b/meta/classes-recipe/kernel-yocto.bbclass
>> @@ -497,7 +497,7 @@ do_kernel_configme() {
>>                 bbfatal_log "Could not find configuration queue
>> (${meta_dir}/config.queue)"
>>         fi
>>
>> -       CFLAGS=3D"${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC=3D"${BUILD_CC}
>> ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP=3D"${BUILD_CPP}" CC=3D"${KERNE=
L_CC}"
>> LD=3D"${KERNEL_LD}" OBJCOPY=3D"${KERNEL_OBJCOPY}" STRIP=3D"${KERNEL_STRI=
P}"
>> ARCH=3D${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} >
>> ${meta_dir}/cfg/merge_config_build.log 2>&1
>> +       CFLAGS=3D"${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC=3D"${BUILD_CC}
>> ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP=3D"${BUILD_CPP}" CC=3D"${KERNE=
L_CC}"
>> LD=3D"${KERNEL_LD}" AR=3D"${KERNEL_AR}" NM=3D"${KERNEL_NM}"
>> OBJCOPY=3D"${KERNEL_OBJCOPY}" STRIP=3D"${KERNEL_STRIP}" ARCH=3D${ARCH}
>> merge_config.sh -O ${B} ${config_flags} ${configs} >
>> ${meta_dir}/cfg/merge_config_build.log 2>&1
>>         if [ $? -ne 0 -o ! -f ${B}/.config ]; then
>>                 bberror "Could not generate a .config for
>> ${KMACHINE}-${LINUX_KERNEL_TYPE}"
>>                 if [ ${KCONF_AUDIT_LEVEL} -gt 1 ]; then
>> @@ -602,6 +602,8 @@ python do_kernel_configcheck() {
>>      env['PATH'] =3D "%s:%s%s" % (d.getVar('PATH'), s, "/scripts/util/")
>>      env['LD'] =3D d.getVar('KERNEL_LD')
>>      env['CC'] =3D d.getVar('KERNEL_CC')
>> +    env['AR'] =3D d.getVar('KERNEL_AR')
>> +    env['NM'] =3D d.getVar('KERNEL_NM')
>>      env['OBJCOPY'] =3D d.getVar('KERNEL_OBJCOPY')
>>      env['STRIP'] =3D d.getVar('KERNEL_STRIP')
>>      env['ARCH'] =3D d.getVar('ARCH')
>> diff --git a/meta/classes-recipe/kernel.bbclass
>> b/meta/classes-recipe/kernel.bbclass
>> index 46da867a63..3fa157c969 100644
>> --- a/meta/classes-recipe/kernel.bbclass
>> +++ b/meta/classes-recipe/kernel.bbclass
>> @@ -251,6 +251,7 @@ EXTRA_OEMAKE +=3D ' CC=3D"${KERNEL_CC}" LD=3D"${KERN=
EL_LD}"
>> OBJCOPY=3D"${KERNEL_OBJCOPY}
>>  EXTRA_OEMAKE +=3D ' HOSTCC=3D"${BUILD_CC}" HOSTCFLAGS=3D"${BUILD_CFLAGS=
}"
>> HOSTLDFLAGS=3D"${BUILD_LDFLAGS}" HOSTCPP=3D"${BUILD_CPP}"'
>>  EXTRA_OEMAKE +=3D ' HOSTCXX=3D"${BUILD_CXX}"
>> HOSTCXXFLAGS=3D"${BUILD_CXXFLAGS}"'
>>  EXTRA_OEMAKE +=3D ' HOSTPKG_CONFIG=3D"pkg-config-native"'
>> +EXTRA_OEMAKE +=3D ' AR=3D"${KERNEL_AR}" NM=3D"${KERNEL_NM}"'
>>
>>  KERNEL_ALT_IMAGETYPE ??=3D ""
>>
>> diff --git a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.b=
b
>> b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
>> index 18768c1ec4..f55a0d9995 100644
>> --- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
>> +++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
>> @@ -34,7 +34,7 @@ do_configure() {
>>         unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
>>         for t in prepare scripts_basic scripts; do
>>                 oe_runmake CC=3D"${KERNEL_CC}" LD=3D"${KERNEL_LD}" \
>> -               AR=3D"${KERNEL_AR}" OBJCOPY=3D"${KERNEL_OBJCOPY}" \
>> +               AR=3D"${KERNEL_AR}" NM=3D"${KERNEL_NM}"
>> OBJCOPY=3D"${KERNEL_OBJCOPY}" \
>>                 STRIP=3D"${KERNEL_STRIP}" \
>>                 -C ${STAGING_KERNEL_DIR} O=3D${STAGING_KERNEL_BUILDDIR} =
$t
>>         done
>>
>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--0000000000004a3c700662d4b9ba
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 17, 2026 at 4:20=
=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com">raj.khem@gma=
il.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex"><div dir=3D"ltr">Hi Mengchi,<br><br>Thanks, this is needed for kernel=
 compile with clang+lto . A few things:<br><br>module.bbclass is missed. It=
s do_compile already passes AR but not NM, and its do_install passes neithe=
r, so out-of-tree modules built against an LTO kernel still end up with GNU=
 nm on bitcode objects. Please add NM there, and AR and NM to the do_instal=
l make call as well.<br><br>The do_kernel_configme part does nothing until =
the merge_config.sh change and a kern-tools-native SRCREV bump are in, beca=
use kbuild&#39;s own AR/NM assignments win over the environment. Could you =
send the SRCREV bump together with this as a series, so it lands as one wor=
king change?<br></div></blockquote><div><br></div><div><div class=3D"gmail_=
default" style=3D"font-size:small">I&#39;ll be the one that sends that bump=
.</div><div class=3D"gmail_default" style=3D"font-size:small"><br></div><di=
v class=3D"gmail_default" style=3D"font-size:small">cheers,</div><div class=
=3D"gmail_default" style=3D"font-size:small"><br></div><div class=3D"gmail_=
default" style=3D"font-size:small">Bruce</div><br></div><div>=C2=A0</div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><br>For th=
e gcc case this now passes AR and NM explicitly where kbuild used to pick $=
{CROSS_COMPILE}ar and nm itself. They are the same tools, but it does chang=
e the task signatures for every kernel, which is fine, just worth a line in=
 the commit message.<br><br>Thanks,<br>-Khem</div><br><div class=3D"gmail_q=
uote"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, Dec 16, 2026 at 5:49=E2=
=80=AFPM Mengchi Cheng &lt;<a href=3D"mailto:mengcc@amazon.com" target=3D"_=
blank">mengcc@amazon.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex">With KERNEL_TOOLCHAIN =3D &quot;clang&quot;, the ke=
rnel make, make-mod-scripts and<br>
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

--0000000000004a3c700662d4b9ba--
