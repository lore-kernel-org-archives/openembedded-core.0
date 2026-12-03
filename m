Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.265.1796318314556852564
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 09:18:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fL49OqCg;
 spf=pass (domain: gmail.com, ip: 209.85.128.169, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b0d126f631so128718557b3.2
        for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 09:18:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796318314; cv=none;
        d=google.com; s=arc-20260327;
        b=KCmPDvJSB/gL9+pqqTN8SPwV8pZ6EgoOvJ9iXWnQ8TNfTJ7qnlHVFkcK1AMnfnAlV+
         YE3tVp1Y10qGISDXwGfgCrRCWp0S6j7cu+eyxnz6yyNIyDiMWkVditcYdOEUVUh+7Afd
         a8PHmXL3qWOOwED0uNpaMhcGed8jzPriuOzAvVIa3Q1E5JGFtHLl73qm7Zg5QY6J0Utj
         QXoFvWmJ4gDMX7v8G2Ff0f0D/2rK0pI8CTQEeY44Sem7TScZSj4w2ZMv7uE92qN19L2L
         Qfg7eNhARrLIvfWWsMy9wgzjKKZiGA2PZreoGRP8IUj/Quiwy9exQbU7sSQoWChMtgNO
         4iEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4BvUL6D7SccfIT2+1Z2munCei7djk9xrgRBvCojd51s=;
        fh=JJMDP9qz8DwA5GLagdkB3JuG2LmOTUKwKEgpuUvUjoE=;
        b=EzKP8LV3a/5aDEH/S1IVtdVGEUnOFSjU/SAdGdu1TbHknEr90nwF+C5o/l+o7W8Wkh
         vUUo+FPaFdLt61so3LM6T77HsIPYipQlbkB+PUoV0GnlBgdPeTmvLzw7gZc2CzX421U9
         mEDWISgf3FynvGbHD2PzlBfo7ViWpV3h3wMeJ2QrY3Lnn+mUt8AIF21w38In7dVhzarC
         9vwNXz0Igtq05wvLV1zASsguQ3ZgLFS8lir6u+iJxhFgz10tm3TmmE0BiDpdFNSBoWF7
         v4Z8nXouoEOmH+6WaKOFmGGtuCdT+bjaD1CDc4HEWTynv08XrDpEoIUrxpH1DsEzZ7fh
         Rf5Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318314; x=1796923114; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4BvUL6D7SccfIT2+1Z2munCei7djk9xrgRBvCojd51s=;
        b=fL49OqCgvwTA6YZI6DaAwXlX+tKgDDC5OFLhpiLtvtiP5iuVJobNl/gxZdQFdIfuVA
         i7AOqwSsiXkK6efELQ7AUlWXnF9X8J6cCrooqY2KnX4afcceVoCykDKk22+A9R7UxOvE
         pB9gAKtGvj8GKJegoLjC6a957jjfYjmkcPYVcqdkAtAMNmeBwOb7dasa83qYUCmTgCCs
         zKUfSsY4EPc6a25NApJPIC0gPeSd5Qb7Birw9O5B8m3YLsQbHOOoos56nAVXCQ6ucTXK
         JLYeZ7e2RF8UKJR0A9XamPZsOWU/CRgp+S4kmFentarwlTUNWFD2rK+nh5xhxpX5bGDD
         Nxzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318314; x=1796923114;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4BvUL6D7SccfIT2+1Z2munCei7djk9xrgRBvCojd51s=;
        b=YjYcj4WT91pnVr7t4wM8uFOkYPxPffquRPrpg6unLPTW8xjGwBBrhQD4DBlsjjhIGd
         mxL8pzs+yvE5/+IYrtQrSIgnrCzqFGkZygE3Zct4VNlMHNschirIh3mdTbshPFvwVVVt
         bbhvsFywQ0UIJilRErDAqX5akO2IsnN1dxV9G6y4aN9j9l23pd8wyKVQiPwVUXZCc6Wr
         kmE+yG/J93iWVhf0PbjHUYOFNcWO9CqtmlXuLTL9FpYeFHfjHbZLeoKvlmAWGt4rUTxm
         Cu/xjg6OeKH48SVTEYpvtxTBH9EMl+gcH4ILltfNEpZLhLhDfDrdUnry74jnktGT3Uvh
         Li8Q==
X-Gm-Message-State: APuU4Z/7LorsWPP9IwwP09LkmhFhASF7wuGQVDz7jdXbk4mV8ezpEwvg
	aRT5nZULdNmsbzm624J+BZxci9qMB/TzZXP9mcFD0XUqf4UV9vpqSRxq9evvSikqg6WIx/HXfer
	NadLm245m+OQc5SM9fdJRgAMNBu6zlFVKaIPrmAs=
X-Gm-Gg: AZFdTZeJ5aS8f9AQZucoc3IWvVkQ1Kj6afOrsXooL5I6L4k5SBsfcFKc8I3JrX4L80S
	vkpE5JzlPkr6KoNGDQZTe7TzUNFI2/pZjC4O4sCHKnjPS6g5/4Wlbj6ayP/Dzzr8kS5fJOwmT8f
	II+Zyi5WgiGz8JUs13s4icOIBTNP6554VH4/QoJKe31ggKiv5OiYtt6vXKNxMbjtgNE3N8/7TBt
	U2X0itE9eW7LC99zflk4wUEKBvBhQKj1HLfO4p9Z60NoSRweVL3hljpEnSYh51A5reK2Iec8mi0
	r7D7BaY5wcroPmP0Rw605ubLsoThT+i4eLi+1aTaZgSI7fE8vTNQF2iJIYYw7HGov6IMUOJXBVb
	+RSW4IQJXs2/fOclnY2a4T/yzzss3whGwR52LasU+/amDOt4/aF2LQQQ/FktequjrNGlLoXgwFP
	It+JdkSioWWlKS5GWa6qTx7dStb+UuNTwJflv5rSlqft0raFkdA3wyVd90jX/1P5lgKGpvB8exw
	w4lHDdNABdR9OO77P+yhTdE1bNK2E5sdlR9pddmypwZu0mZxapbSICW1UR7lvAXj3CYicIhUEVB
	1CmjNaIkef2BP9BEDgOHz8s+0fx3PkXSOf4D5oJZTDBt4ZsYSwk4n18HvnofHxUY+Q==
X-Received: by 2002:a05:690c:786:b0:8b5:f473:aca4 with SMTP id
 00721157ae682-8b5f473b33emr16961197b3.61.1796318313546; Thu, 03 Dec 2026
 09:18:33 -0800 (PST)
MIME-Version: 1.0
References: <20261126165819.1624670-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261126165819.1624670-1-khem.raj@oss.qualcomm.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Thu, 3 Dec 2026 09:18:06 -0800
X-Gm-Features: Aa3M54rKDqhqoObWRw-yLvjlAtVj0J1K2cZQoVhoELsrkIOjBv39oYXS7PEWxNw
Message-ID: <CAMKF1sr6XZJyuqiUw9aoRjxGdH3cPtMrNkSC8nLpzF75BBjCqg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] compiler-rt: Add option to provide libatomic
 instead of gcc-runtime
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="000000000000fb87640661bdf28d"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 17:18:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251910

--000000000000fb87640661bdf28d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

ping. Any concerns with this patch ?, it helps to select libatomic choice
cleanly.

On Thu, Nov 26, 2026 at 8:58=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrote=
:

> Add LIBATOMIC_PROVIDER to select the recipe providing libatomic for the
> target. It defaults to "gcc-runtime", which keeps the current behaviour.
>
> With LIBATOMIC_PROVIDER =3D "compiler-rt"
>
> - compiler-rt builds its standalone shared libatomic from atomic.c and
>   installs it with the same layout as gcc-runtime: libatomic.so.1.2.0
>   with soname libatomic.so.1, the libatomic.so.1 and libatomic.so
>   symlinks, a libatomic.a archive, and the libatomic_asneeded.a and
>   libatomic_asneeded.so files gcc 16 links by default. They go in the
>   libatomic, libatomic-dev and libatomic-staticdev packages, so package
>   names and runtime dependencies stay the same.
> - gcc-runtime no longer builds or packages libatomic for the target.
> - Recipes built with gcc also depend on compiler-rt, since gcc links
>   -latomic_asneeded into every link.
>
> The upstream standalone libatomic does not link as is, LLVM links
> shared libraries with -z defs and compiler-rt uses -nodefaultlibs, but
> the generic __atomic_* functions call memcpy/memcmp, so link with libc.
> atomic.c has no constructors, so link it with -nostartfiles.
>
> The shared library keeps one lock table per process for atomics that
> are not lock free, e.g. 64-bit atomics on riscv32, as libatomic does.
> The atomic builtins in the static libclang_rt.builtins archive would
> instead give each executable and shared library its own hidden lock
> table, which loses updates when they access the same object.
>
> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> ---
> v2: Rebased
>
>  meta/classes/toolchain/gcc.bbclass            |  2 ++
>  meta/conf/bitbake.conf                        |  2 ++
>  .../recipes-devtools/clang/compiler-rt_git.bb | 28 +++++++++++++++++++
>  meta/recipes-devtools/gcc/gcc-runtime.inc     |  9 +++---
>  4 files changed, 37 insertions(+), 4 deletions(-)
>
> diff --git a/meta/classes/toolchain/gcc.bbclass
> b/meta/classes/toolchain/gcc.bbclass
> index 0ed49ba892..bb9215f47b 100644
> --- a/meta/classes/toolchain/gcc.bbclass
> +++ b/meta/classes/toolchain/gcc.bbclass
> @@ -17,6 +17,8 @@ READELF =3D "${HOST_PREFIX}readelf"
>  PREFERRED_PROVIDER_virtual/${MLPREFIX}cross-cc =3D
> "${MLPREFIX}gcc-cross-${TARGET_ARCH}"
>  PREFERRED_PROVIDER_virtual/${MLPREFIX}cross-c++ =3D
> "${MLPREFIX}gcc-cross-${TARGET_ARCH}"
>  PREFERRED_PROVIDER_virtual/${MLPREFIX}compilerlibs =3D
> "${MLPREFIX}gcc-runtime"
> +# libatomic, which gcc links by default, comes from compiler-rt in this
> case
> +BASE_DEFAULT_DEPS:append:class-target =3D "${@' ${MLPREFIX}compiler-rt' =
if
> d.getVar('LIBATOMIC_PROVIDER') =3D=3D 'compiler-rt' else ''}"
>
>  PREFERRED_PROVIDER_virtual/${MLPREFIX}cross-cc:class-nativesdk =3D
> "gcc-crosssdk-${SDK_SYS}"
>  PREFERRED_PROVIDER_virtual/${MLPREFIX}cross-c++:class-nativesdk =3D
> "gcc-crosssdk-${SDK_SYS}"
> diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
> index d353a7cd2c..fc6a991add 100644
> --- a/meta/conf/bitbake.conf
> +++ b/meta/conf/bitbake.conf
> @@ -406,6 +406,8 @@ FILESYSTEM_PERMS_TABLES ?=3D  "files/fs-perms.txt \
>  TCMODE ??=3D "default"
>  TCLIBC ??=3D "glibc"
>  TC_CXX_RUNTIME ??=3D "gnu"
> +# Recipe providing libatomic for the target: "gcc-runtime" or
> "compiler-rt"
> +LIBATOMIC_PROVIDER ??=3D "gcc-runtime"
>  TMPDIR ?=3D "${TOPDIR}/tmp"
>
>  CACHE =3D "${TMPDIR}/cache"
> diff --git a/meta/recipes-devtools/clang/compiler-rt_git.bb
> b/meta/recipes-devtools/clang/compiler-rt_git.bb
> index a265c2aa93..9fc9c0adef 100644
> --- a/meta/recipes-devtools/clang/compiler-rt_git.bb
> +++ b/meta/recipes-devtools/clang/compiler-rt_git.bb
> @@ -35,7 +35,12 @@ RPROVIDES:${PN}-dev +=3D
> "${@bb.utils.contains("TC_CXX_RUNTIME", "llvm", "libgcc-d
>  RPROVIDES:${PN}-dbg +=3D "${@bb.utils.contains("TC_CXX_RUNTIME", "llvm",
> "libgcc-dbg", "", d)}"
>
>  PACKAGECONFIG ??=3D "${@bb.utils.contains("TC_CXX_RUNTIME", "llvm", "crt=
",
> "", d)}"
> +PACKAGECONFIG:append:class-target =3D "${@' libatomic' if
> d.getVar('LIBATOMIC_PROVIDER') =3D=3D 'compiler-rt' else ''}"
>  PACKAGECONFIG[crt] =3D
> "-DCOMPILER_RT_BUILD_CRT:BOOL=3DON,-DCOMPILER_RT_BUILD_CRT:BOOL=3DOFF"
> +PACKAGECONFIG[libatomic] =3D "-DCOMPILER_RT_BUILD_STANDALONE_LIBATOMIC=
=3DON \
> +
> -DCOMPILER_RT_LIBATOMIC_LINK_FLAGS=3D-nostartfiles \
> +
> -DCOMPILER_RT_LIBATOMIC_LINK_LIBS_${COMPILER_RT_ARCH}=3Dc, \
> +
> -DCOMPILER_RT_BUILD_STANDALONE_LIBATOMIC=3DOFF,patchelf-native"
>  PACKAGECONFIG[profile] =3D
> "-DCOMPILER_RT_BUILD_PROFILE=3DON,-DCOMPILER_RT_BUILD_PROFILE=3DOFF"
>  # Context Profiling, might need to enable 'profile' too
>  PACKAGECONFIG[ctx-profile] =3D
> "-DCOMPILER_RT_BUILD_CTX_PROFILE=3DON,-DCOMPILER_RT_BUILD_CTX_PROFILE=3DO=
FF"
> @@ -57,6 +62,8 @@ def get_compiler_rt_arch(bb, d):
>          return 'armhf'
>      return d.getVar('HOST_ARCH')
>
> +COMPILER_RT_ARCH =3D "${@get_compiler_rt_arch(bb, d)}"
> +
>  INSTALL_VER ?=3D "${MAJOR_VER}.${MINOR_VER}.${PATCH_VER}${VER_SUFFIX}"
>  INSTALL_VER:class-native =3D "${@oe.utils.trim_version("${PV}", 1)}"
>
> @@ -115,8 +122,29 @@ do_install:append () {
>          ln -sf
> clang/${INSTALL_VER}/lib/linux/clang_rt.crtend-${@get_compiler_rt_arch(bb=
,
> d)}.o ${D}${nonarch_libdir}/crtend.o
>          ln -sf
> clang/${INSTALL_VER}/lib/linux/clang_rt.crtend-${@get_compiler_rt_arch(bb=
,
> d)}.o ${D}${nonarch_libdir}/crtendS.o
>      fi
> +    if ${@bb.utils.contains('PACKAGECONFIG', 'libatomic', 'true',
> 'false', d)}; then
> +        # Install libatomic with the same names and layout as gcc-runtim=
e
> +        install -d ${D}${libdir}
> +        mv
> ${D}${nonarch_libdir}/clang/${INSTALL_VER}/lib/linux/libclang_rt.atomic-$=
{COMPILER_RT_ARCH}.so
> \
> +           ${D}${libdir}/libatomic.so.1.2.0
> +        patchelf --set-soname libatomic.so.1
> ${D}${libdir}/libatomic.so.1.2.0
> +        ln -sf libatomic.so.1.2.0 ${D}${libdir}/libatomic.so.1
> +        ln -sf libatomic.so.1.2.0 ${D}${libdir}/libatomic.so
> +        ${AR} rcs ${D}${libdir}/libatomic.a \
> +
> ${B}/compiler-rt/lib/builtins/CMakeFiles/clang_rt.atomic*-${COMPILER_RT_A=
RCH}.dir/atomic.c.o
> +        ln -sf libatomic.a ${D}${libdir}/libatomic_asneeded.a
> +        # gcc links -latomic_asneeded by default
> +        printf '/* GNU ld script\n   Add DT_NEEDED entry for -latomic
> only if needed.  */\nINPUT ( AS_NEEDED ( -latomic ) )\n' \
> +            > ${D}${libdir}/libatomic_asneeded.so
> +    fi
>  }
>
> +PACKAGES =3D+ "${@bb.utils.contains('PACKAGECONFIG', 'libatomic',
> 'libatomic libatomic-dev libatomic-staticdev', '', d)}"
> +SUMMARY:libatomic =3D "C11/C++11 atomics support library from compiler-r=
t"
> +FILES:libatomic =3D "${libdir}/libatomic.so.*"
> +FILES:libatomic-dev =3D "${libdir}/libatomic.so
> ${libdir}/libatomic_asneeded.so"
> +FILES:libatomic-staticdev =3D "${libdir}/libatomic.a
> ${libdir}/libatomic_asneeded.a"
> +
>  FILES:${PN} +=3D
> "${nonarch_libdir}/clang/${INSTALL_VER}/lib/linux/lib*${SOLIBSDEV} \
>                  ${nonarch_libdir}/clang/${INSTALL_VER}/*.txt \
>                  ${nonarch_libdir}/clang/${INSTALL_VER}/share/*.txt \
> diff --git a/meta/recipes-devtools/gcc/gcc-runtime.inc
> b/meta/recipes-devtools/gcc/gcc-runtime.inc
> index 626bf955f8..aabb899324 100644
> --- a/meta/recipes-devtools/gcc/gcc-runtime.inc
> +++ b/meta/recipes-devtools/gcc/gcc-runtime.inc
> @@ -47,7 +47,10 @@ RUNTIMELIBITM:loongarch64 =3D ""
>  RUNTIMELIBSSP ?=3D ""
>  RUNTIMELIBSSP:mingw32 ?=3D "libssp"
>
> -RUNTIMETARGET =3D "${RUNTIMELIBSSP} libstdc++-v3 libgomp libatomic
> ${RUNTIMELIBITM} \
> +# compiler-rt can provide libatomic for the target instead
> +RUNTIMELIBATOMIC =3D "${@'' if d.getVar('LIBATOMIC_PROVIDER') =3D=3D
> 'compiler-rt' else 'libatomic'}"
> +RUNTIMELIBATOMIC:class-nativesdk =3D "libatomic"
> +RUNTIMETARGET =3D "${RUNTIMELIBSSP} libstdc++-v3 libgomp
> ${RUNTIMELIBATOMIC} ${RUNTIMELIBITM} \
>      ${@bb.utils.contains('FORTRAN', ',fortran', 'libquadmath', '', d)} \
>  "
>  # Only build libstdc++ for newlib
> @@ -193,9 +196,7 @@ PACKAGES =3D "\
>      libgomp \
>      libgomp-dev \
>      libgomp-staticdev \
> -    libatomic \
> -    libatomic-dev \
> -    libatomic-staticdev \
> +    ${@'${RUNTIMELIBATOMIC} ${RUNTIMELIBATOMIC}-dev
> ${RUNTIMELIBATOMIC}-staticdev' if d.getVar('RUNTIMELIBATOMIC') else ''} \
>      libitm \
>      libitm-dev \
>      libitm-staticdev \
>

--000000000000fb87640661bdf28d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">ping. Any concerns with this patch ?, it helps to select l=
ibatomic choice cleanly.</div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Nov 26, 2026 at 8:58=
=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com">raj.khem@gma=
il.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex">Add LIBATOMIC_PROVIDER to select the recipe providing libatomic for t=
he<br>
target. It defaults to &quot;gcc-runtime&quot;, which keeps the current beh=
aviour.<br>
<br>
With LIBATOMIC_PROVIDER =3D &quot;compiler-rt&quot;<br>
<br>
- compiler-rt builds its standalone shared libatomic from atomic.c and<br>
=C2=A0 installs it with the same layout as gcc-runtime: libatomic.so.1.2.0<=
br>
=C2=A0 with soname libatomic.so.1, the libatomic.so.1 and libatomic.so<br>
=C2=A0 symlinks, a libatomic.a archive, and the libatomic_asneeded.a and<br=
>
=C2=A0 libatomic_asneeded.so files gcc 16 links by default. They go in the<=
br>
=C2=A0 libatomic, libatomic-dev and libatomic-staticdev packages, so packag=
e<br>
=C2=A0 names and runtime dependencies stay the same.<br>
- gcc-runtime no longer builds or packages libatomic for the target.<br>
- Recipes built with gcc also depend on compiler-rt, since gcc links<br>
=C2=A0 -latomic_asneeded into every link.<br>
<br>
The upstream standalone libatomic does not link as is, LLVM links<br>
shared libraries with -z defs and compiler-rt uses -nodefaultlibs, but<br>
the generic __atomic_* functions call memcpy/memcmp, so link with libc.<br>
atomic.c has no constructors, so link it with -nostartfiles.<br>
<br>
The shared library keeps one lock table per process for atomics that<br>
are not lock free, e.g. 64-bit atomics on riscv32, as libatomic does.<br>
The atomic builtins in the static libclang_rt.builtins archive would<br>
instead give each executable and shared library its own hidden lock<br>
table, which loses updates when they access the same object.<br>
<br>
Signed-off-by: Khem Raj &lt;<a href=3D"mailto:khem.raj@oss.qualcomm.com" ta=
rget=3D"_blank">khem.raj@oss.qualcomm.com</a>&gt;<br>
---<br>
v2: Rebased<br>
<br>
=C2=A0meta/classes/toolchain/gcc.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 |=C2=A0 2 ++<br>
=C2=A0meta/conf/bitbake.conf=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 2 ++<br>
=C2=A0.../recipes-devtools/clang/<a href=3D"http://compiler-rt_git.bb" rel=
=3D"noreferrer" target=3D"_blank">compiler-rt_git.bb</a> | 28 +++++++++++++=
++++++<br>
=C2=A0meta/recipes-devtools/gcc/gcc-runtime.inc=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
9 +++---<br>
=C2=A04 files changed, 37 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/meta/classes/toolchain/gcc.bbclass b/meta/classes/toolchain/gc=
c.bbclass<br>
index 0ed49ba892..bb9215f47b 100644<br>
--- a/meta/classes/toolchain/gcc.bbclass<br>
+++ b/meta/classes/toolchain/gcc.bbclass<br>
@@ -17,6 +17,8 @@ READELF =3D &quot;${HOST_PREFIX}readelf&quot;<br>
=C2=A0PREFERRED_PROVIDER_virtual/${MLPREFIX}cross-cc =3D &quot;${MLPREFIX}g=
cc-cross-${TARGET_ARCH}&quot;<br>
=C2=A0PREFERRED_PROVIDER_virtual/${MLPREFIX}cross-c++ =3D &quot;${MLPREFIX}=
gcc-cross-${TARGET_ARCH}&quot;<br>
=C2=A0PREFERRED_PROVIDER_virtual/${MLPREFIX}compilerlibs =3D &quot;${MLPREF=
IX}gcc-runtime&quot;<br>
+# libatomic, which gcc links by default, comes from compiler-rt in this ca=
se<br>
+BASE_DEFAULT_DEPS:append:class-target =3D &quot;${@&#39; ${MLPREFIX}compil=
er-rt&#39; if d.getVar(&#39;LIBATOMIC_PROVIDER&#39;) =3D=3D &#39;compiler-r=
t&#39; else &#39;&#39;}&quot;<br>
<br>
=C2=A0PREFERRED_PROVIDER_virtual/${MLPREFIX}cross-cc:class-nativesdk =3D &q=
uot;gcc-crosssdk-${SDK_SYS}&quot;<br>
=C2=A0PREFERRED_PROVIDER_virtual/${MLPREFIX}cross-c++:class-nativesdk =3D &=
quot;gcc-crosssdk-${SDK_SYS}&quot;<br>
diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf<br>
index d353a7cd2c..fc6a991add 100644<br>
--- a/meta/conf/bitbake.conf<br>
+++ b/meta/conf/bitbake.conf<br>
@@ -406,6 +406,8 @@ FILESYSTEM_PERMS_TABLES ?=3D=C2=A0 &quot;files/fs-perms=
.txt \<br>
=C2=A0TCMODE ??=3D &quot;default&quot;<br>
=C2=A0TCLIBC ??=3D &quot;glibc&quot;<br>
=C2=A0TC_CXX_RUNTIME ??=3D &quot;gnu&quot;<br>
+# Recipe providing libatomic for the target: &quot;gcc-runtime&quot; or &q=
uot;compiler-rt&quot;<br>
+LIBATOMIC_PROVIDER ??=3D &quot;gcc-runtime&quot;<br>
=C2=A0TMPDIR ?=3D &quot;${TOPDIR}/tmp&quot;<br>
<br>
=C2=A0CACHE =3D &quot;${TMPDIR}/cache&quot;<br>
diff --git a/meta/recipes-devtools/clang/<a href=3D"http://compiler-rt_git.=
bb" rel=3D"noreferrer" target=3D"_blank">compiler-rt_git.bb</a> b/meta/reci=
pes-devtools/clang/<a href=3D"http://compiler-rt_git.bb" rel=3D"noreferrer"=
 target=3D"_blank">compiler-rt_git.bb</a><br>
index a265c2aa93..9fc9c0adef 100644<br>
--- a/meta/recipes-devtools/clang/<a href=3D"http://compiler-rt_git.bb" rel=
=3D"noreferrer" target=3D"_blank">compiler-rt_git.bb</a><br>
+++ b/meta/recipes-devtools/clang/<a href=3D"http://compiler-rt_git.bb" rel=
=3D"noreferrer" target=3D"_blank">compiler-rt_git.bb</a><br>
@@ -35,7 +35,12 @@ RPROVIDES:${PN}-dev +=3D &quot;${@bb.utils.contains(&quo=
t;TC_CXX_RUNTIME&quot;, &quot;llvm&quot;, &quot;libgcc-d<br>
=C2=A0RPROVIDES:${PN}-dbg +=3D &quot;${@bb.utils.contains(&quot;TC_CXX_RUNT=
IME&quot;, &quot;llvm&quot;, &quot;libgcc-dbg&quot;, &quot;&quot;, d)}&quot=
;<br>
<br>
=C2=A0PACKAGECONFIG ??=3D &quot;${@bb.utils.contains(&quot;TC_CXX_RUNTIME&q=
uot;, &quot;llvm&quot;, &quot;crt&quot;, &quot;&quot;, d)}&quot;<br>
+PACKAGECONFIG:append:class-target =3D &quot;${@&#39; libatomic&#39; if d.g=
etVar(&#39;LIBATOMIC_PROVIDER&#39;) =3D=3D &#39;compiler-rt&#39; else &#39;=
&#39;}&quot;<br>
=C2=A0PACKAGECONFIG[crt] =3D &quot;-DCOMPILER_RT_BUILD_CRT:BOOL=3DON,-DCOMP=
ILER_RT_BUILD_CRT:BOOL=3DOFF&quot;<br>
+PACKAGECONFIG[libatomic] =3D &quot;-DCOMPILER_RT_BUILD_STANDALONE_LIBATOMI=
C=3DON \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 -DCOMPILER_RT_LIBATOMIC_LINK_FLAGS=3D-nostartfiles=
 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 -DCOMPILER_RT_LIBATOMIC_LINK_LIBS_${COMPILER_RT_AR=
CH}=3Dc, \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 -DCOMPILER_RT_BUILD_STANDALONE_LIBATOMIC=3DOFF,pat=
chelf-native&quot;<br>
=C2=A0PACKAGECONFIG[profile] =3D &quot;-DCOMPILER_RT_BUILD_PROFILE=3DON,-DC=
OMPILER_RT_BUILD_PROFILE=3DOFF&quot;<br>
=C2=A0# Context Profiling, might need to enable &#39;profile&#39; too<br>
=C2=A0PACKAGECONFIG[ctx-profile] =3D &quot;-DCOMPILER_RT_BUILD_CTX_PROFILE=
=3DON,-DCOMPILER_RT_BUILD_CTX_PROFILE=3DOFF&quot;<br>
@@ -57,6 +62,8 @@ def get_compiler_rt_arch(bb, d):<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return &#39;armhf&#39;<br>
=C2=A0 =C2=A0 =C2=A0return d.getVar(&#39;HOST_ARCH&#39;)<br>
<br>
+COMPILER_RT_ARCH =3D &quot;${@get_compiler_rt_arch(bb, d)}&quot;<br>
+<br>
=C2=A0INSTALL_VER ?=3D &quot;${MAJOR_VER}.${MINOR_VER}.${PATCH_VER}${VER_SU=
FFIX}&quot;<br>
=C2=A0INSTALL_VER:class-native =3D &quot;${@oe.utils.trim_version(&quot;${P=
V}&quot;, 1)}&quot;<br>
<br>
@@ -115,8 +122,29 @@ do_install:append () {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ln -sf clang/${INSTALL_VER}/lib/linux/cla=
ng_rt.crtend-${@get_compiler_rt_arch(bb, d)}.o ${D}${nonarch_libdir}/crtend=
.o<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ln -sf clang/${INSTALL_VER}/lib/linux/cla=
ng_rt.crtend-${@get_compiler_rt_arch(bb, d)}.o ${D}${nonarch_libdir}/crtend=
S.o<br>
=C2=A0 =C2=A0 =C2=A0fi<br>
+=C2=A0 =C2=A0 if ${@bb.utils.contains(&#39;PACKAGECONFIG&#39;, &#39;libato=
mic&#39;, &#39;true&#39;, &#39;false&#39;, d)}; then<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # Install libatomic with the same names and la=
yout as gcc-runtime<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 install -d ${D}${libdir}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 mv ${D}${nonarch_libdir}/clang/${INSTALL_VER}/=
lib/linux/libclang_rt.atomic-${COMPILER_RT_ARCH}.so \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0${D}${libdir}/libatomic.so.1.2.0<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 patchelf --set-soname libatomic.so.1 ${D}${lib=
dir}/libatomic.so.1.2.0<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ln -sf libatomic.so.1.2.0 ${D}${libdir}/libato=
mic.so.1<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ln -sf libatomic.so.1.2.0 ${D}${libdir}/libato=
mic.so<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ${AR} rcs ${D}${libdir}/libatomic.a \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ${B}/compiler-rt/lib/builtins/CM=
akeFiles/clang_rt.atomic*-${COMPILER_RT_ARCH}.dir/atomic.c.o<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ln -sf libatomic.a ${D}${libdir}/libatomic_asn=
eeded.a<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # gcc links -latomic_asneeded by default<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 printf &#39;/* GNU ld script\n=C2=A0 =C2=A0Add=
 DT_NEEDED entry for -latomic only if needed.=C2=A0 */\nINPUT ( AS_NEEDED (=
 -latomic ) )\n&#39; \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &gt; ${D}${libdir}/libatomic_asn=
eeded.so<br>
+=C2=A0 =C2=A0 fi<br>
=C2=A0}<br>
<br>
+PACKAGES =3D+ &quot;${@bb.utils.contains(&#39;PACKAGECONFIG&#39;, &#39;lib=
atomic&#39;, &#39;libatomic libatomic-dev libatomic-staticdev&#39;, &#39;&#=
39;, d)}&quot;<br>
+SUMMARY:libatomic =3D &quot;C11/C++11 atomics support library from compile=
r-rt&quot;<br>
+FILES:libatomic =3D &quot;${libdir}/libatomic.so.*&quot;<br>
+FILES:libatomic-dev =3D &quot;${libdir}/libatomic.so ${libdir}/libatomic_a=
sneeded.so&quot;<br>
+FILES:libatomic-staticdev =3D &quot;${libdir}/libatomic.a ${libdir}/libato=
mic_asneeded.a&quot;<br>
+<br>
=C2=A0FILES:${PN} +=3D &quot;${nonarch_libdir}/clang/${INSTALL_VER}/lib/lin=
ux/lib*${SOLIBSDEV} \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0${nonarch_lib=
dir}/clang/${INSTALL_VER}/*.txt \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0${nonarch_lib=
dir}/clang/${INSTALL_VER}/share/*.txt \<br>
diff --git a/meta/recipes-devtools/gcc/gcc-runtime.inc b/meta/recipes-devto=
ols/gcc/gcc-runtime.inc<br>
index 626bf955f8..aabb899324 100644<br>
--- a/meta/recipes-devtools/gcc/gcc-runtime.inc<br>
+++ b/meta/recipes-devtools/gcc/gcc-runtime.inc<br>
@@ -47,7 +47,10 @@ RUNTIMELIBITM:loongarch64 =3D &quot;&quot;<br>
=C2=A0RUNTIMELIBSSP ?=3D &quot;&quot;<br>
=C2=A0RUNTIMELIBSSP:mingw32 ?=3D &quot;libssp&quot;<br>
<br>
-RUNTIMETARGET =3D &quot;${RUNTIMELIBSSP} libstdc++-v3 libgomp libatomic ${=
RUNTIMELIBITM} \<br>
+# compiler-rt can provide libatomic for the target instead<br>
+RUNTIMELIBATOMIC =3D &quot;${@&#39;&#39; if d.getVar(&#39;LIBATOMIC_PROVID=
ER&#39;) =3D=3D &#39;compiler-rt&#39; else &#39;libatomic&#39;}&quot;<br>
+RUNTIMELIBATOMIC:class-nativesdk =3D &quot;libatomic&quot;<br>
+RUNTIMETARGET =3D &quot;${RUNTIMELIBSSP} libstdc++-v3 libgomp ${RUNTIMELIB=
ATOMIC} ${RUNTIMELIBITM} \<br>
=C2=A0 =C2=A0 =C2=A0${@bb.utils.contains(&#39;FORTRAN&#39;, &#39;,fortran&#=
39;, &#39;libquadmath&#39;, &#39;&#39;, d)} \<br>
=C2=A0&quot;<br>
=C2=A0# Only build libstdc++ for newlib<br>
@@ -193,9 +196,7 @@ PACKAGES =3D &quot;\<br>
=C2=A0 =C2=A0 =C2=A0libgomp \<br>
=C2=A0 =C2=A0 =C2=A0libgomp-dev \<br>
=C2=A0 =C2=A0 =C2=A0libgomp-staticdev \<br>
-=C2=A0 =C2=A0 libatomic \<br>
-=C2=A0 =C2=A0 libatomic-dev \<br>
-=C2=A0 =C2=A0 libatomic-staticdev \<br>
+=C2=A0 =C2=A0 ${@&#39;${RUNTIMELIBATOMIC} ${RUNTIMELIBATOMIC}-dev ${RUNTIM=
ELIBATOMIC}-staticdev&#39; if d.getVar(&#39;RUNTIMELIBATOMIC&#39;) else &#3=
9;&#39;} \<br>
=C2=A0 =C2=A0 =C2=A0libitm \<br>
=C2=A0 =C2=A0 =C2=A0libitm-dev \<br>
=C2=A0 =C2=A0 =C2=A0libitm-staticdev \<br>
</blockquote></div>

--000000000000fb87640661bdf28d--
