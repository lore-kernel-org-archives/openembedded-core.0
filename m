Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16784.1797499259457376458
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:20:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ihDTKna0;
 spf=pass (domain: gmail.com, ip: 209.85.128.179, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so3674697b3.0
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:20:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797499258; cv=none;
        d=google.com; s=arc-20260327;
        b=HNG/UiNu9Lmg+ZvG6NCkhP7khvSZd3AbRYiKLYNYYsjPJL/Ke9txHvI7+zVAAQvsV0
         4TBcxJ3uPYkMM9yPQRTm99k3mEMLvm51Pu/ZVF6nb2LI+3HR1WlFNxBinRrYOG00Fz7g
         Zm72BU8x1zWs7gdE7N9Pcb4d0OpzfAu0CuvL5Vl9codN3Tdn08xdjYeQ7e/NQSDZRi/Q
         dzecQUzyc7voxcYmCzHtNarQ2iLVcc14K7Berd/zqgaN0TafpwrTicnTQEhs47C4Y5wW
         ofMCg1GNzDNSF8n4J55I1xqslPfxdnUycQyedMwDkXuAUJi12KIAYfm5FcdhS2nLG62I
         hXYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h15vEEVc9og3xYIqEzZFp+o3pVWXAX0fe1tHqVrKecI=;
        fh=HM0YSXTUCtRfXYJLdeb7Rs+ej1NTcyX0SG2pMoz2IvM=;
        b=eIRTbx/Ym31sOsMsFvyh8A4XdwS2JT4qLxOgrXRkavpzeA8mo75YqFPQ+Adoqj43Pv
         k5RhF1gx4wljllMNf0hewm2NcUI3ZuGLFczTJFKe09eDKuK5ZEvzXDlVSEdX9GPLXby0
         LvbeSST/8OrKuhfHZsYW0Hvagzic4Lu9bxub0NQWecPS5s+Rw0zM99GtxbJTYGPur34g
         UbT/17TfOVghTbgm71XLO8+lP9HhcNjkWK8BrwXajmGMSVu5yAmY5T97nIoKdn6Sa3EI
         d2+JWG98QBNR/BqAyMkJxQoutm8OzlgbQDrYCm4QE5SnERLb35Z3fow0J8K26So6B9C4
         z28w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499258; x=1798104058; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h15vEEVc9og3xYIqEzZFp+o3pVWXAX0fe1tHqVrKecI=;
        b=ihDTKna0ufbfDMM3g4kbIWltvmA9vyBd4/+SA8VOCrwLmmWf3g1cmqOd3JvuBR2y1I
         WpM5oH5JQQDqWsQrDQJNHdGdOttmClAD0gkHZYwxCna3dbr2Vizf+T8/BUYpbseOAqph
         HqPTeK+tZJc/xKujVER7l0+cQEJt7S/z+wHNGyDYV/X8LxBRfyvOu998K3TiBPT4XEOy
         beDmLfbMxWtHsn5AG7e+0aqMkOUNWACl7xaCzEoHGT4mZo/MWts4IX+HOZ5flf5HlthX
         v3BcKnPIGQLj80nlPzk99NFj865YpUrXByC6O3uSukKiBOS6tM0yylnLAkfgW39zYo0x
         WDCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499258; x=1798104058;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h15vEEVc9og3xYIqEzZFp+o3pVWXAX0fe1tHqVrKecI=;
        b=v2h2VVhflFw82oWNpozoZY3AkHCJCfRGyTCTMIjwzdLjoZuBRR0B4azBQM01peMHrY
         D6a2A1Fewe9okrwmP9JuZZ91QHb+VuwGzhfae/NO1Haw5Tn0DMps/Q9B0ueXCH/HGUJg
         kSe3/zd+yqWhPfIt4VFbc7m6fDBpuzBWW6JzwccO0osDLOWNlS0nJA+1jLnpVcCbEqJ3
         L28U2R1tkPpHdnSUzjOr9Zp6jXgfwTZUcMV2RPFFaGAFGbBaXNoUJp4/UIa0S1/O/+Jw
         tdkDCsngKfHKyVWBTUf1JQR2ZbguptKxi428B0W59/IVxO/RUYWeYF9Ekw/frLO0JMep
         fBUQ==
X-Gm-Message-State: AB4q+uHT4/ZeqslAO4jeIzhtGeDZcSXkR8O1eatlKA+sokI4lSfekwdP
	Ojg5Fr7WOpdR2sE3I8DlL5+yfcvpTSdFyeRhN2GXCqP70PuQJTzQWwkGqlMsGPZE9IpeKBmuUNz
	xcNYR7cAGp7rmeMrP9NwrEXbho7mIbYo=
X-Gm-Gg: AZFdTZfs6cWGoC2FaHi4dIiZj63znLKoGMLX/9VmmaGG9lye1dmrb4m734+UC957P8+
	yNDnVi+iG7GXU3rRfQTAJnVbU1EcZROmTbvsXbePiErVyWgSFdc3rZNLuRo936+fnx79vLPALWT
	9TN50opYrx6pPsB3U7bBOCakeZaxujExxTAgfxVuNt6s/VXr79UE9vBxiS8/McIgQkFfPDFirCn
	dTdzuyMK8Svw8yyVJbHDfPRJPW8zN9VnSmRpq25Pv2+LeiwveQg1Lzjvor+RzI6b3P7JqEvYcLd
	8aRQjJmZnXUC+VdWPTOSbefUF3anZvfYpPZXQLAIU4Gdf/eYIPcBRdaezin2RsoP+8xc0HDrouF
	oyzhhaR3Zr3xZP2XScBLwInexuMrd1Xofrz346qmpdSsvv05uPfv3llnsyiJPG8zpYdIqJqLqe/
	tXGAlydntXK6eQuqPK8cLTbK0YwM9IVSI9Ta3yR5lV9/w8iClWaUBhG/TrNYBteXhxgvXibddDF
	qzt6QeKmTSujtvhWXK6omNLsnoND8QIIRML036Q8YAvhXW8lllLvIhuOkjBu+iQ5aRNpcY7hbDn
	UpVwM9IJnCjCaI2S8BjK7Iy0H+x9ULb0/cDPWTOcpmA0qrqQPNaSOJF8ZSJQsnl401Rt8sL5/qa
	Kj7v0TCnHqjaAfLw+1j4LRv8jRlfiCEv+Y+AUv+gBv5XM+8NTzeqyD8U9Q7o2+gw=
X-Received: by 2002:a53:d043:0:20b0:680:4d9f:a209 with SMTP id
 956f58d0204a3-680bd5aecaemr294605d50.41.1797499258235; Thu, 17 Dec 2026
 01:20:58 -0800 (PST)
MIME-Version: 1.0
References: <20261217014925.2167347-1-mengcc@amazon.com>
In-Reply-To: <20261217014925.2167347-1-mengcc@amazon.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Thu, 17 Dec 2026 01:20:31 -0800
X-Gm-Features: Aa3M54pztdB4qs8iYmwYSS1oNwoiowmUmqgv2N1fsb13M_SmONx7h_mskSu2wCI
Message-ID: <CAMKF1sopq=iZYYrS6Em=JZn817a-dD8Rid9FMOrhOLq2FkripQ@mail.gmail.com>
Subject: Re: [PATCH] kernel: pass the kernel's AR and NM when building with clang
To: Mengchi Cheng <mengcc@amazon.com>
Cc: openembedded-core@lists.openembedded.org, 
	Bruce Ashfield <bruce.ashfield@gmail.com>, Olof Johansson <olofj@amazon.com>
Content-Type: multipart/alternative; boundary="000000000000c571630662d0e83a"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:21:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253164

--000000000000c571630662d0e83a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mengchi,

Thanks, this is needed for kernel compile with clang+lto . A few things:

module.bbclass is missed. Its do_compile already passes AR but not NM, and
its do_install passes neither, so out-of-tree modules built against an LTO
kernel still end up with GNU nm on bitcode objects. Please add NM there,
and AR and NM to the do_install make call as well.

The do_kernel_configme part does nothing until the merge_config.sh change
and a kern-tools-native SRCREV bump are in, because kbuild's own AR/NM
assignments win over the environment. Could you send the SRCREV bump
together with this as a series, so it lands as one working change?

For the gcc case this now passes AR and NM explicitly where kbuild used to
pick ${CROSS_COMPILE}ar and nm itself. They are the same tools, but it does
change the task signatures for every kernel, which is fine, just worth a
line in the commit message.

Thanks,
-Khem

On Wed, Dec 16, 2026 at 5:49=E2=80=AFPM Mengchi Cheng <mengcc@amazon.com> w=
rote:

> With KERNEL_TOOLCHAIN =3D "clang", the kernel make, make-mod-scripts and
> do_kernel_configme do not get AR and NM, so kbuild uses GNU ar and nm.
> HAS_LTO_CLANG requires the LLVM tools, so LTO and CFI cannot be enabled.
>
> Add KERNEL_NM and pass AR and NM to every task that runs Kconfig on the
> kernel tree: the kernel make, make-mod-scripts, do_kernel_configme and
> do_kernel_configcheck.
>
> Signed-off-by: Mengchi Cheng <mengcc@amazon.com>
> ---
>
> Notes:
>     Depends on the yocto-kernel-tools patch "merge_config.sh: pass AR and
> NM
>     to make when they are set":
>
> https://lists.yoctoproject.org/g/linux-yocto/topic/yocto_kernel_tools_pat=
ch/122802349
>     and on a kern-tools-native SRCREV bump that includes it.
>
>     Tested on qemuarm64 (gcc; clang; clang + ld-is-lld +
>     CONFIG_LTO_CLANG_THIN=3Dy, booted) and qemux86-64.
>
>  meta/classes-recipe/kernel-arch.bbclass                      | 2 ++
>  meta/classes-recipe/kernel-yocto.bbclass                     | 4 +++-
>  meta/classes-recipe/kernel.bbclass                           | 1 +
>  meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb | 2 +-
>  4 files changed, 7 insertions(+), 2 deletions(-)
>
> diff --git a/meta/classes-recipe/kernel-arch.bbclass
> b/meta/classes-recipe/kernel-arch.bbclass
> index 91cceb8dc1..8128a3bf2c 100644
> --- a/meta/classes-recipe/kernel-arch.bbclass
> +++ b/meta/classes-recipe/kernel-arch.bbclass
> @@ -19,6 +19,7 @@ KERNEL_CC:toolchain-gcc =3D "${CCACHE}${HOST_PREFIX}gcc
> ${TARGET_CC_KERNEL_ARCH} \
>  "
>  KERNEL_LD:toolchain-gcc =3D "${HOST_PREFIX}ld.bfd ${TARGET_LD_KERNEL_ARC=
H}"
>  KERNEL_AR:toolchain-gcc =3D "${HOST_PREFIX}ar ${TARGET_AR_KERNEL_ARCH}"
> +KERNEL_NM:toolchain-gcc =3D "${HOST_PREFIX}nm"
>  KERNEL_OBJCOPY:toolchain-gcc =3D "${HOST_PREFIX}objcopy
> ${TARGET_OBJCOPY_KERNEL_ARCH}"
>  # Code in package.py can't handle options on KERNEL_STRIP
>  KERNEL_STRIP:toolchain-gcc =3D "${HOST_PREFIX}strip"
> @@ -31,6 +32,7 @@ KERNEL_CC:toolchain-clang =3D "${CCACHE}clang
> ${TARGET_CC_KERNEL_ARCH} \
>  "
>  KERNEL_LD:toolchain-clang =3D "${@bb.utils.contains('DISTRO_FEATURES',
> 'ld-is-lld', 'ld.lld', '${HOST_PREFIX}ld.bfd', d)} ${TARGET_LD_KERNEL_ARC=
H}"
>  KERNEL_AR:toolchain-clang =3D "llvm-ar ${TARGET_AR_KERNEL_ARCH}"
> +KERNEL_NM:toolchain-clang =3D "llvm-nm"
>  KERNEL_OBJCOPY:toolchain-clang =3D "llvm-objcopy
> ${TARGET_OBJCOPY_KERNEL_ARCH}"
>  KERNEL_STRIP:toolchain-clang =3D "llvm-strip"
>  KERNEL_TOOLCHAIN ?=3D "gcc"
> diff --git a/meta/classes-recipe/kernel-yocto.bbclass
> b/meta/classes-recipe/kernel-yocto.bbclass
> index 86fa2a9954..8151162cd8 100644
> --- a/meta/classes-recipe/kernel-yocto.bbclass
> +++ b/meta/classes-recipe/kernel-yocto.bbclass
> @@ -497,7 +497,7 @@ do_kernel_configme() {
>                 bbfatal_log "Could not find configuration queue
> (${meta_dir}/config.queue)"
>         fi
>
> -       CFLAGS=3D"${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC=3D"${BUILD_CC}
> ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP=3D"${BUILD_CPP}" CC=3D"${KERNEL=
_CC}"
> LD=3D"${KERNEL_LD}" OBJCOPY=3D"${KERNEL_OBJCOPY}" STRIP=3D"${KERNEL_STRIP=
}"
> ARCH=3D${ARCH} merge_config.sh -O ${B} ${config_flags} ${configs} >
> ${meta_dir}/cfg/merge_config_build.log 2>&1
> +       CFLAGS=3D"${CFLAGS} ${TOOLCHAIN_OPTIONS}" HOSTCC=3D"${BUILD_CC}
> ${BUILD_CFLAGS} ${BUILD_LDFLAGS}" HOSTCPP=3D"${BUILD_CPP}" CC=3D"${KERNEL=
_CC}"
> LD=3D"${KERNEL_LD}" AR=3D"${KERNEL_AR}" NM=3D"${KERNEL_NM}"
> OBJCOPY=3D"${KERNEL_OBJCOPY}" STRIP=3D"${KERNEL_STRIP}" ARCH=3D${ARCH}
> merge_config.sh -O ${B} ${config_flags} ${configs} >
> ${meta_dir}/cfg/merge_config_build.log 2>&1
>         if [ $? -ne 0 -o ! -f ${B}/.config ]; then
>                 bberror "Could not generate a .config for
> ${KMACHINE}-${LINUX_KERNEL_TYPE}"
>                 if [ ${KCONF_AUDIT_LEVEL} -gt 1 ]; then
> @@ -602,6 +602,8 @@ python do_kernel_configcheck() {
>      env['PATH'] =3D "%s:%s%s" % (d.getVar('PATH'), s, "/scripts/util/")
>      env['LD'] =3D d.getVar('KERNEL_LD')
>      env['CC'] =3D d.getVar('KERNEL_CC')
> +    env['AR'] =3D d.getVar('KERNEL_AR')
> +    env['NM'] =3D d.getVar('KERNEL_NM')
>      env['OBJCOPY'] =3D d.getVar('KERNEL_OBJCOPY')
>      env['STRIP'] =3D d.getVar('KERNEL_STRIP')
>      env['ARCH'] =3D d.getVar('ARCH')
> diff --git a/meta/classes-recipe/kernel.bbclass
> b/meta/classes-recipe/kernel.bbclass
> index 46da867a63..3fa157c969 100644
> --- a/meta/classes-recipe/kernel.bbclass
> +++ b/meta/classes-recipe/kernel.bbclass
> @@ -251,6 +251,7 @@ EXTRA_OEMAKE +=3D ' CC=3D"${KERNEL_CC}" LD=3D"${KERNE=
L_LD}"
> OBJCOPY=3D"${KERNEL_OBJCOPY}
>  EXTRA_OEMAKE +=3D ' HOSTCC=3D"${BUILD_CC}" HOSTCFLAGS=3D"${BUILD_CFLAGS}=
"
> HOSTLDFLAGS=3D"${BUILD_LDFLAGS}" HOSTCPP=3D"${BUILD_CPP}"'
>  EXTRA_OEMAKE +=3D ' HOSTCXX=3D"${BUILD_CXX}" HOSTCXXFLAGS=3D"${BUILD_CXX=
FLAGS}"'
>  EXTRA_OEMAKE +=3D ' HOSTPKG_CONFIG=3D"pkg-config-native"'
> +EXTRA_OEMAKE +=3D ' AR=3D"${KERNEL_AR}" NM=3D"${KERNEL_NM}"'
>
>  KERNEL_ALT_IMAGETYPE ??=3D ""
>
> diff --git a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
> b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
> index 18768c1ec4..f55a0d9995 100644
> --- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
> +++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
> @@ -34,7 +34,7 @@ do_configure() {
>         unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
>         for t in prepare scripts_basic scripts; do
>                 oe_runmake CC=3D"${KERNEL_CC}" LD=3D"${KERNEL_LD}" \
> -               AR=3D"${KERNEL_AR}" OBJCOPY=3D"${KERNEL_OBJCOPY}" \
> +               AR=3D"${KERNEL_AR}" NM=3D"${KERNEL_NM}"
> OBJCOPY=3D"${KERNEL_OBJCOPY}" \
>                 STRIP=3D"${KERNEL_STRIP}" \
>                 -C ${STAGING_KERNEL_DIR} O=3D${STAGING_KERNEL_BUILDDIR} $=
t
>         done
>

--000000000000c571630662d0e83a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Mengchi,<br><br>Thanks, this is needed for kernel compi=
le with clang+lto . A few things:<br><br>module.bbclass is missed. Its do_c=
ompile already passes AR but not NM, and its do_install passes neither, so =
out-of-tree modules built against an LTO kernel still end up with GNU nm on=
 bitcode objects. Please add NM there, and AR and NM to the do_install make=
 call as well.<br><br>The do_kernel_configme part does nothing until the me=
rge_config.sh change and a kern-tools-native SRCREV bump are in, because kb=
uild&#39;s own AR/NM assignments win over the environment. Could you send t=
he SRCREV bump together with this as a series, so it lands as one working c=
hange?<br><br>For the gcc case this now passes AR and NM explicitly where k=
build used to pick ${CROSS_COMPILE}ar and nm itself. They are the same tool=
s, but it does change the task signatures for every kernel, which is fine, =
just worth a line in the commit message.<br><br>Thanks,<br>-Khem</div><br><=
div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"g=
mail_attr">On Wed, Dec 16, 2026 at 5:49=E2=80=AFPM Mengchi Cheng &lt;<a hre=
f=3D"mailto:mengcc@amazon.com">mengcc@amazon.com</a>&gt; wrote:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">With KERNEL_TOOLCHAIN =3D &=
quot;clang&quot;, the kernel make, make-mod-scripts and<br>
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

--000000000000c571630662d0e83a--
