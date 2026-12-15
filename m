Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2927.1797361062747397437
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 10:57:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FDku1yWI;
 spf=pass (domain: gmail.com, ip: 74.125.224.54, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1266028d50.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797361062; cv=none;
        d=google.com; s=arc-20260327;
        b=CwyDMXl6Mfcz2L5AhwY9S1/ndeRybs9NoAHqY+XhfRIe+5brfW7Vb5asCgdSTVTUQR
         HAxr/u6XJXx81grV0vA16IiS0qjgId5RgVRZ6xJ2mQqvXlNuZLSZQriV08545lCIZfVz
         Awal1HDSvyc/ALWi5RWgieEA6x2r96b3lXV5EFt9ynvOfrKq4VsHq6LDJIYlOrItGnYB
         ASU/QGeGzlQ9Cz6qWU3u7bCoOyw277kiwYq26tOTgkgbyQnVS83TZwzWL2wJ8RvZS/sa
         eB64A4RykGTjsrtzmRABy4KNIV6FwQRpoMWXGRs4MItyh0f/GyDOOJ22dQmx16m8dzi/
         ToTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GqO7kZajcH0y2PE6lEdoA/hKDShUJQw3YwluBm6mPfE=;
        fh=A70T00D8FJSYieM0kb4cL/ZwKD9oh+DDCqRW0XG/0No=;
        b=YfxF98857SVuL5Y9GOxWgJl/FRvTxqNeZciptmUbi6sKEBHZl/YKsQ3ZJwdfhT2wK9
         pzLJsNXyXANLQa31r6Jfw1pk0sGBZDGDiRvesmKKyLngwubWTqdz7rfAcoj02gJkLZGy
         ig6gDn5s0M6CWTw3wj/CLV87sbNy//BoBZl/u5uMdJs5ZDRtDgvDS9C1LGprc6gzJSK6
         JcQ8KQLvMMDrmAk8V181os3Wm18eQEn8JXtgfPKt8Hq5CxnhBF+Fju3jS957uT6UsOik
         m/Jm5ZKNvS0MAR1Vuw8Snbnu3Co6qQQfZ2qfSBeI6r/OlUYHUOXL+fjJJiHFf7fsO2tX
         L7Fg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361062; x=1797965862; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GqO7kZajcH0y2PE6lEdoA/hKDShUJQw3YwluBm6mPfE=;
        b=FDku1yWIdJxktwCMJCVkh0aLs7O0fq9k96bUV9TUng/tYzo5PcLrS5pKOQCllvcIW0
         t6pM9/NSDGhlIl4LJO5JbxrVNwHgWE8iieyDe4qL2pn3haBk3egcOZsAAVTYD8zW3nSd
         WeBhDmShg9433gx4QF7xvIxeiYVfmgct4QTh5PQg2r4Nk7rF6IOXFGb5kodjqtR8toZ7
         bGiG/UHL8NLqMmjUBcKO+mYpsr9ki8MNE+wpma0De7FTatKEc6qDjpeZKHvHZwRGFFKg
         gPMh/lQDxmDZY3fx+iS6hGUmMYcqOCHSSLQ5HrD5GFYrSAmfKqOCwF3KxUkyYBG4PInI
         xvbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361062; x=1797965862;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GqO7kZajcH0y2PE6lEdoA/hKDShUJQw3YwluBm6mPfE=;
        b=wYiVtGVmCQmJTj05PpgDPLdRp3z5+B9uQ7sOWx59tdMobGolnTYg0E/0XN/NkJ1/6x
         ZdiBdJFgTEFGr0HXBKjD5AUXoWEM/kSF6LoNtRqqHR3qSjUF43s5VwhblE1LeqF5CJ8h
         5z6mqs8EkLhy53uN8OjFkVOrMrdJ9XBcoFMnMsN3wVGp0Hjd569dH38YjOCiAR5doZ+X
         nXJ3ShmeHZApIV+kfc1l+qVLFwia5Ago1HG3TaZyKFW8XgaNGVekFQC5KgWSpQezYcrt
         KlCjxqwKP/6wrnlS4C/d2/40gHczarjXyuJf7cW5JpeyEXqDvxX4Y1OpYKM+myZtKcaW
         W6yg==
X-Gm-Message-State: AB4q+uEJ2wFmcW3uIuxEHK4K2sS1K9jdnDJvmQSk/FA9fcBjd+8P2GOy
	jP/KT04F0uV0uS7sodGy+B1GPgEA8GvHYI4DtSddhsy657kxYA+XWOZyRf8f6PQ8/5313ePtjXx
	A7ZnuwwWF/Sd91fQIdk32FyQI503tEfvos2rREVA=
X-Gm-Gg: AZFdTZfCDIq5TV/Bg0MhF58ZjLwQ/6h4wx7SE/zoL9gzz6jPuquhTOhn015zXagZOIv
	V11XUehIskgd3pijxHPYZHWlgI39uQgVE5mHoY4PVQmxBAWuBNEdT4MFczEDwIVyZZGPfqK69Tg
	xq195b8uqRAMsYH0PxIpfJCtnLk68iZTWwgVVkG8Bn22Ol1860CH2FGDtPV9alfQE/lq2SA9BD2
	p1CfdLhtOBcVoyBpGwVoN9bVhUfCApadz4s5n+qDeVOZ4I7BEzUNgDF40/lY2ZczTetlFnBR6bj
	XL0LZ5oSs2baeo5/GTzab1eCcrNJL4R08MgNNxVF8XOnhikOPcc8TLACWarvtNU/651amT45C4c
	F0jWgGXf54LFBaJsZLPx2oIuMBgTNYJZcV8JIS5eudDt4gvbyZGzFd5cuR1Qwfn8E5cWTrybFun
	2GTesjnmHUSfjSulCndZnTIMONlS9KZ/7vXYEVXLTUh9UQ53O4bn/v6D+Z8deqg75oziLjyLRML
	XnNLg+TYvvJhTr0KElaWdoPWfcFvTCGXOyTuHyMA4ptpboyLQ+eDP+FH1WA/UqjxbpEScddUJvY
	IbILlyr7vYtb/PcIWRVNf00ISMQzNy/FEqVOfrAKIuEq3JEuKWqEGAE+SiyxGbSzyi1iV1M/gpI
	B0VqtSrl1Wg==
X-Received: by 2002:a53:ac8f:0:b0:67d:ea5e:e50a with SMTP id
 956f58d0204a3-680a43c81b8mr3239d50.46.1797361061869; Tue, 15 Dec 2026
 10:57:41 -0800 (PST)
MIME-Version: 1.0
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech> <20261214124919.96271-15-jaipaul.cheernam@est.tech>
In-Reply-To: <20261214124919.96271-15-jaipaul.cheernam@est.tech>
From: Khem Raj <raj.khem@gmail.com>
Date: Tue, 15 Dec 2026 10:57:15 -0800
X-Gm-Features: Aa3M54ob7zLMSaXUJHYZ4C0lZNFca39WuiIvYXEWTzVDdutqBkqeyOLgOR2sHcA
Message-ID: <CAMKF1soqxS6ohnrYZJ=RF2_PEszu9FVVunSvSohgmKudfw5kXQ@mail.gmail.com>
Subject: Re: [PATCH 14/29] clang: drop compiler-rt Simplify-cross-compilation patch
To: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000a03d880662b0bbd6"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 18:57:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252939

--000000000000a03d880662b0bbd6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

this was a stop gap. I think compiler-rt build system has been reworked
since this was needed. OK to drop it.

On Mon, Dec 14, 2026 at 4:50=E2=80=AFAM Jaipaul Cheernam <jaipaul.cheernam@=
est.tech>
wrote:

> The patch only changes code used when compiler-rt is built on its
> own. compiler-rt [1] and compiler-rt-sanitizers [2] are now built from
> runtimes, so that code is never used.
>
> Verified builds on target, native and nativesdk builds.
> compiler-rt-sanitizers-native was not checked, as the test host lacks
> 32-bit kernel headers.
>
> [1]
> https://git.openembedded.org/openembedded-core/commit/?id=3Ded02230e3bba0=
30b227e3af0c5438d00800d3457
> [2]
> https://git.openembedded.org/openembedded-core/commit/?id=3D5be09b4e9d30b=
165325ed6e7432c5ec914a4408b
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---
>  ...lify-cross-compilation.-Don-t-use-na.patch | 44 -------------------
>  meta/recipes-devtools/clang/common.inc        |  1 -
>  2 files changed, 45 deletions(-)
>  delete mode 100644
> meta/recipes-devtools/clang/clang/0001-compiler-rt-Simplify-cross-compila=
tion.-Don-t-use-na.patch
>
> diff --git
> a/meta/recipes-devtools/clang/clang/0001-compiler-rt-Simplify-cross-compi=
lation.-Don-t-use-na.patch
> b/meta/recipes-devtools/clang/clang/0001-compiler-rt-Simplify-cross-compi=
lation.-Don-t-use-na.patch
> deleted file mode 100644
> index 4684fff493e..00000000000
> ---
> a/meta/recipes-devtools/clang/clang/0001-compiler-rt-Simplify-cross-compi=
lation.-Don-t-use-na.patch
> +++ /dev/null
> @@ -1,44 +0,0 @@
> -From 09798ecb4d4c7f1372e7538666bf9c5199f7ab04 Mon Sep 17 00:00:00 2001
> -From: Khem Raj <raj.khem@gmail.com>
> -Date: Thu, 19 May 2016 23:11:45 -0700
> -Subject: [PATCH] compiler-rt: Simplify cross-compilation. Don't use
> - native-compiled llvm-config.
> -
> -    Note: AddLLVM.cmake does not expose the LLVM source directory.
> -    So if you want to run the test suite, you need to either:
> -
> -    1) set LLVM_MAIN_SRC_DIR explicitly (to find lit.py)
> -    2) change AddLLVM.cmake to point to an installed 'lit'.
> -    3) add_subdirectory(compiler-rt/test) from clang instead of
> compiler-rt.
> -
> -
> https://us.codeaurora.org/patches/quic/llvm/50683/compiler-rt-cross-compi=
lation.patch
> -
> -Upstream-Status: Pending
> -Signed-off-by: Greg Fitzgerald <gregf@codeaurora.org>
> -Signed-off-by: Khem Raj <raj.khem@gmail.com>
> ----
> - compiler-rt/CMakeLists.txt | 11 ++++++++++-
> - 1 file changed, 10 insertions(+), 1 deletion(-)
> -
> -diff --git a/compiler-rt/CMakeLists.txt b/compiler-rt/CMakeLists.txt
> -index d720b86..60ac56f 100644
> ---- a/compiler-rt/CMakeLists.txt
> -+++ b/compiler-rt/CMakeLists.txt
> -@@ -125,7 +125,16 @@ if (COMPILER_RT_STANDALONE_BUILD)
> -   set(CMAKE_CXX_EXTENSIONS NO)
> -
> -   if (NOT LLVM_RUNTIMES_BUILD)
> --    load_llvm_config()
> -+    find_package(LLVM REQUIRED)
> -+    list(APPEND CMAKE_MODULE_PATH "${LLVM_CMAKE_DIR}")
> -+
> -+    # Variables that AddLLVM.cmake depends on (included by AddCompilerR=
T)
> -+    set(LLVM_TOOLS_BINARY_DIR "${LLVM_INSTALL_PREFIX}/bin")
> -+    set(LLVM_LIBRARY_DIR "${LLVM_INSTALL_PREFIX}/lib")
> -+
> -+    set(LLVM_LIBRARY_OUTPUT_INTDIR
> -+      ${CMAKE_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LIBDIR_SUFFIX})
> -+
> -   endif()
> -   if (TARGET intrinsics_gen)
> -     # Loading the llvm config causes this target to be imported so plac=
e
> it
> diff --git a/meta/recipes-devtools/clang/common.inc
> b/meta/recipes-devtools/clang/common.inc
> index 0b5bae2fcea..ed3236e170b 100644
> --- a/meta/recipes-devtools/clang/common.inc
> +++ b/meta/recipes-devtools/clang/common.inc
> @@ -21,7 +21,6 @@ SRC_URI[sha256sum] =3D
> "dad1251bcc0b96000c6dc68097b571b7de9794cb77c30c0adbd35d297d
>
>  SRC_URI =3D "\
>      ${BASEURI} \
> -
> file://0001-compiler-rt-Simplify-cross-compilation.-Don-t-use-na.patch \
>      file://0002-llvm-allow-env-override-of-exe-and-libdir-path.patch \
>      file://0003-clang-driver-Check-sysroot-for-ldso-path.patch \
>      file://0005-clang-Prepend-trailing-to-sysroot.patch \
>

--000000000000a03d880662b0bbd6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">this was a stop gap. I think compiler-rt build system has =
been reworked since this was needed. OK to drop it.</div><br><div class=3D"=
gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On=
 Mon, Dec 14, 2026 at 4:50=E2=80=AFAM Jaipaul Cheernam &lt;jaipaul.cheernam=
@est.tech&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex">The patch only changes code used when compiler-rt is built on its<br>
own. compiler-rt [1] and compiler-rt-sanitizers [2] are now built from<br>
runtimes, so that code is never used.<br>
<br>
Verified builds on target, native and nativesdk builds.<br>
compiler-rt-sanitizers-native was not checked, as the test host lacks<br>
32-bit kernel headers.<br>
<br>
[1] <a href=3D"https://git.openembedded.org/openembedded-core/commit/?id=3D=
ed02230e3bba030b227e3af0c5438d00800d3457" rel=3D"noreferrer" target=3D"_bla=
nk">https://git.openembedded.org/openembedded-core/commit/?id=3Ded02230e3bb=
a030b227e3af0c5438d00800d3457</a><br>
[2] <a href=3D"https://git.openembedded.org/openembedded-core/commit/?id=3D=
5be09b4e9d30b165325ed6e7432c5ec914a4408b" rel=3D"noreferrer" target=3D"_bla=
nk">https://git.openembedded.org/openembedded-core/commit/?id=3D5be09b4e9d3=
0b165325ed6e7432c5ec914a4408b</a><br>
<br>
Signed-off-by: Jaipaul Cheernam &lt;jaipaul.cheernam@est.tech&gt;<br>
---<br>
=C2=A0...lify-cross-compilation.-Don-t-use-na.patch | 44 ------------------=
-<br>
=C2=A0meta/recipes-devtools/clang/common.inc=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 1 -<br>
=C2=A02 files changed, 45 deletions(-)<br>
=C2=A0delete mode 100644 meta/recipes-devtools/clang/clang/0001-compiler-rt=
-Simplify-cross-compilation.-Don-t-use-na.patch<br>
<br>
diff --git a/meta/recipes-devtools/clang/clang/0001-compiler-rt-Simplify-cr=
oss-compilation.-Don-t-use-na.patch b/meta/recipes-devtools/clang/clang/000=
1-compiler-rt-Simplify-cross-compilation.-Don-t-use-na.patch<br>
deleted file mode 100644<br>
index 4684fff493e..00000000000<br>
--- a/meta/recipes-devtools/clang/clang/0001-compiler-rt-Simplify-cross-com=
pilation.-Don-t-use-na.patch<br>
+++ /dev/null<br>
@@ -1,44 +0,0 @@<br>
-From 09798ecb4d4c7f1372e7538666bf9c5199f7ab04 Mon Sep 17 00:00:00 2001<br>
-From: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=3D"_blank"=
>raj.khem@gmail.com</a>&gt;<br>
-Date: Thu, 19 May 2016 23:11:45 -0700<br>
-Subject: [PATCH] compiler-rt: Simplify cross-compilation. Don&#39;t use<br=
>
- native-compiled llvm-config.<br>
-<br>
-=C2=A0 =C2=A0 Note: AddLLVM.cmake does not expose the LLVM source director=
y.<br>
-=C2=A0 =C2=A0 So if you want to run the test suite, you need to either:<br=
>
-<br>
-=C2=A0 =C2=A0 1) set LLVM_MAIN_SRC_DIR explicitly (to find lit.py)<br>
-=C2=A0 =C2=A0 2) change AddLLVM.cmake to point to an installed &#39;lit&#3=
9;.<br>
-=C2=A0 =C2=A0 3) add_subdirectory(compiler-rt/test) from clang instead of =
compiler-rt.<br>
-<br>
-<a href=3D"https://us.codeaurora.org/patches/quic/llvm/50683/compiler-rt-c=
ross-compilation.patch" rel=3D"noreferrer" target=3D"_blank">https://us.cod=
eaurora.org/patches/quic/llvm/50683/compiler-rt-cross-compilation.patch</a>=
<br>
-<br>
-Upstream-Status: Pending<br>
-Signed-off-by: Greg Fitzgerald &lt;<a href=3D"mailto:gregf@codeaurora.org"=
 target=3D"_blank">gregf@codeaurora.org</a>&gt;<br>
-Signed-off-by: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=
=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
----<br>
- compiler-rt/CMakeLists.txt | 11 ++++++++++-<br>
- 1 file changed, 10 insertions(+), 1 deletion(-)<br>
-<br>
-diff --git a/compiler-rt/CMakeLists.txt b/compiler-rt/CMakeLists.txt<br>
-index d720b86..60ac56f 100644<br>
---- a/compiler-rt/CMakeLists.txt<br>
-+++ b/compiler-rt/CMakeLists.txt<br>
-@@ -125,7 +125,16 @@ if (COMPILER_RT_STANDALONE_BUILD)<br>
-=C2=A0 =C2=A0set(CMAKE_CXX_EXTENSIONS NO)<br>
- <br>
-=C2=A0 =C2=A0if (NOT LLVM_RUNTIMES_BUILD)<br>
--=C2=A0 =C2=A0 load_llvm_config()<br>
-+=C2=A0 =C2=A0 find_package(LLVM REQUIRED)<br>
-+=C2=A0 =C2=A0 list(APPEND CMAKE_MODULE_PATH &quot;${LLVM_CMAKE_DIR}&quot;=
)<br>
-+<br>
-+=C2=A0 =C2=A0 # Variables that AddLLVM.cmake depends on (included by AddC=
ompilerRT)<br>
-+=C2=A0 =C2=A0 set(LLVM_TOOLS_BINARY_DIR &quot;${LLVM_INSTALL_PREFIX}/bin&=
quot;)<br>
-+=C2=A0 =C2=A0 set(LLVM_LIBRARY_DIR &quot;${LLVM_INSTALL_PREFIX}/lib&quot;=
)<br>
-+<br>
-+=C2=A0 =C2=A0 set(LLVM_LIBRARY_OUTPUT_INTDIR<br>
-+=C2=A0 =C2=A0 =C2=A0 ${CMAKE_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LI=
BDIR_SUFFIX})<br>
-+<br>
-=C2=A0 =C2=A0endif()<br>
-=C2=A0 =C2=A0if (TARGET intrinsics_gen)<br>
-=C2=A0 =C2=A0 =C2=A0# Loading the llvm config causes this target to be imp=
orted so place it<br>
diff --git a/meta/recipes-devtools/clang/common.inc b/meta/recipes-devtools=
/clang/common.inc<br>
index 0b5bae2fcea..ed3236e170b 100644<br>
--- a/meta/recipes-devtools/clang/common.inc<br>
+++ b/meta/recipes-devtools/clang/common.inc<br>
@@ -21,7 +21,6 @@ SRC_URI[sha256sum] =3D &quot;dad1251bcc0b96000c6dc68097b5=
71b7de9794cb77c30c0adbd35d297d<br>
<br>
=C2=A0SRC_URI =3D &quot;\<br>
=C2=A0 =C2=A0 =C2=A0${BASEURI} \<br>
-=C2=A0 =C2=A0 file://0001-compiler-rt-Simplify-cross-compilation.-Don-t-us=
e-na.patch \<br>
=C2=A0 =C2=A0 =C2=A0file://0002-llvm-allow-env-override-of-exe-and-libdir-p=
ath.patch \<br>
=C2=A0 =C2=A0 =C2=A0file://0003-clang-driver-Check-sysroot-for-ldso-path.pa=
tch \<br>
=C2=A0 =C2=A0 =C2=A0file://0005-clang-Prepend-trailing-to-sysroot.patch \<b=
r>
</blockquote></div>

--000000000000a03d880662b0bbd6--
