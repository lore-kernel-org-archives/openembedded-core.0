Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3007.1797361129895893056
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 10:58:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ULv0PPnK;
 spf=pass (domain: gmail.com, ip: 209.85.128.180, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b360828905so11574387b3.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:58:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797361129; cv=none;
        d=google.com; s=arc-20260327;
        b=I95qFQnUGipR39yAtn6GNY/rmkfTAEW6kmOKZMFKU8knvqhaJPsuMqwYFho4KC2bUj
         V69wrTWnrYODJNR/q6p8BB5z0PeVWXQ70NpKRwLBRdpXuRAl+ugF9IbSQ//GcmVp1sWW
         AcabE13AxRL+7HlMuWuhnC1FlnVQEi1R09C2nH7N7kdENcZdmiwMBVo20BkB+G1hIP6p
         qmSCmgIeH8S8j+HV/U8oLI1luB8N8CHz7oafXVRtJaFdqbt96BLqAUduaVFNwiJU8skf
         ONq4O0acv3wB1zcnpQvng5gN2lWB/coA7GdBZ8X0MA9v7lJmio9891m+bN1qfCx7AMUN
         D4Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SWa6xI+1pR6M4T9KQlJVSUceRpYfEpfTWg4XtZnM4FE=;
        fh=A70T00D8FJSYieM0kb4cL/ZwKD9oh+DDCqRW0XG/0No=;
        b=gCcH8zPBMtT/TcphOURWVhu7j42cDKXmicmOy7E6QKUPr2RROJe+e93lt2TIKaapQN
         5LrcrY8CzbO/w9LtTXyH9xPVQDXya3Vs+wMmdihvojCz9l5mzybkVadxozJ4xoBE5ucS
         jf+ynaqPI9N95fxWTe1y+0Wx+Peng7zNjubQU+bOK1KRGo8kMVl6wdcPOF5fM6BUIEnR
         T+SIaXQRMOjc8xQNHtp/reDLOXwwkUuxMl6PRs+jceW6LSS1UB6PacUHi6ns9jI4kWiK
         pOWWYylO+NS7biqVodgCqjFPgu8ZvTPwmUioGH+MVVdeP0KJEPMiGTNuXDjTD4bczABa
         ttWQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361129; x=1797965929; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SWa6xI+1pR6M4T9KQlJVSUceRpYfEpfTWg4XtZnM4FE=;
        b=ULv0PPnKepjnC0QjMHb10AvhAUIwBRjg6k7N6xXinB1NC6R10HU7fcW/fBrWPqEtr8
         NbBGKM7qCcyU2d0pNsZBtbVSsmRCjBKAvYNX2X9VQKK9fEF+M9wcb75cKuUz2e5qrGtU
         XbQRs4AaB4/ZxVk8on4ygG1J4QRm2A2hog6dXgTmas00bMTC5FkaDkMUpfJDh2PWFn4O
         PyhQZY0zTKw+JcziDliYM9JKpwrfIz7vupv9gwGklLDJPxTzmjsP+Ff8/nOQQ9dYa5zf
         JV60ttwi0vHATHgVsYjN53VDTwp96ZoftTFqAlTWnkxRvnnttQmUCmT2uV/gSFMfRMAr
         Sl5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361129; x=1797965929;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SWa6xI+1pR6M4T9KQlJVSUceRpYfEpfTWg4XtZnM4FE=;
        b=0thCAzPXTjYlMEo7Byrk9pQZ33W7SiiOkzNxFxRLwrWzL1KtJAR2P+2SnE861SOSiO
         ULdy56D9moy07j2thOlGia77FJoC32ECkwR25qL3SbyM++/2fmI/1sZ04kDkII5XVdvF
         Y22n5vzi4lxvo9TcpLh0iDLIwboI701JWBEnwsk56eGKjBRMOZurbQx97YYArfXW0Yl8
         4uhh3zVGkT0uQssGtEVU7dKdHbfKWM+ksVa7W6XU9Le2DOg/UboBnR2FZxX4knqCGNB+
         GlnkvF29HwmRGN9pHW253iLAiJ7MxfpCu2mztnq8evAhTMU/09k2wcru7apIJec+dc+1
         vSPw==
X-Gm-Message-State: AB4q+uHDVhizMhp7yNL/wRgM7e2rNq+TF8xvYH+1E1Yo1CMYLbxRJozN
	L7Svy5okMp5gGsUPlZWcpjYolMhpDzTewTCn5PuzRfPJ96tlKG7ACl0BdcHB8qaSndBbTks5Zto
	H5tJ+8WLYc7ZhhzG0kCkdRLQ3LsLhRDStznZJHMo=
X-Gm-Gg: AZFdTZdg5/5snB1TcoIsTvPyBCPxeQWTS4yQs6/cSzrC1VwKhH4inXDUMJPjRMr/WKL
	9p9PP3XMiM1gwCNfbujF21k6K23HZxAwGXZRiwGaJe3ueY1gr0yDlyd45I7YeBi+gBjPzNng7Ys
	qq3/ANvYopHzXk7WgVoQqTJbDDTbBYCMY/I/zfbi0E64Z2vaFiN2nm5+PTqfo8ii6n+1cQ5mxOA
	M/sy9yLAVkiQYk3YBzEXqvQY7Wft2cXl8W40dfDdKUQXfoe3Nvvj06xdD17DCiCrRNTnY4Dz9vu
	k+3Zkf/N8+nzqyPH3OtyCns6kMZ0GVR0BAdeHkppHTTHhmeGrm70M+Ue/GESmABS2/iTlQ/aaCn
	uqjyw0HPUaQEPplEsFVEVm+1ghmWaMCnPvGer7jvyQIHYcTR252do5JlEJi4iYydFPD+V7E1Mzk
	xfUOTKkZg1m4shjBRJ9A48q6e2gz2byX6waETqMw/6alOejtQt9w7ZNvTAJYY2sNRjD0tC117ql
	9UFXzLdNi2KnA7w72V0sm5iNEQ8F5yN8m7m0l1XqXW4ICRGM23oilRmhrj2CUfKV9PuatCYp5r6
	eHr+9+W9YsrgqHsN2TifPcjzpzDOMHkpRZJA50ymKFFhZgbSKoII2/igZlfAgVRzmM8WAK7zdMe
	zQGmYs5n2bA==
X-Received: by 2002:a05:690c:c110:b0:8b3:ba8d:2f55 with SMTP id
 00721157ae682-8b7bb06252fmr195867b3.33.1797361128677; Tue, 15 Dec 2026
 10:58:48 -0800 (PST)
MIME-Version: 1.0
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech> <20261214124919.96271-17-jaipaul.cheernam@est.tech>
In-Reply-To: <20261214124919.96271-17-jaipaul.cheernam@est.tech>
From: Khem Raj <raj.khem@gmail.com>
Date: Tue, 15 Dec 2026 10:58:21 -0800
X-Gm-Features: Aa3M54qtcUaMqPHGwYAM1RqQR3f3i-zMAmRBmXKDYa1HzJAv83XP7Tx1SFoZNis
Message-ID: <CAMKF1spTgtU_W7avDfWyzFfuq+RzVd0e4KMDEd+yshZbB0_Bow@mail.gmail.com>
Subject: Re: [PATCH 16/29] glibc: drop 0009-eglibc-Cross-building-and-testing-instructions.patch
To: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000009ba6bb0662b0bf0d"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 18:58:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252940

--0000000000009ba6bb0662b0bf0d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The cross testing part should still be valid, the building part could be
dropped.

On Mon, Dec 14, 2026 at 4:50=E2=80=AFAM Jaipaul Cheernam <jaipaul.cheernam@=
est.tech>
wrote:

> The patch only adds text files describing the install-bootstrap-headers
> method, which was dropped with the previous patch. The files are not
> installed.
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---
>  ...ss-building-and-testing-instructions.patch | 616 ------------------
>  meta/recipes-core/glibc/glibc_2.44.bb         |   1 -
>  2 files changed, 617 deletions(-)
>  delete mode 100644
> meta/recipes-core/glibc/glibc/0009-eglibc-Cross-building-and-testing-inst=
ructions.patch
>
> diff --git
> a/meta/recipes-core/glibc/glibc/0009-eglibc-Cross-building-and-testing-in=
structions.patch
> b/meta/recipes-core/glibc/glibc/0009-eglibc-Cross-building-and-testing-in=
structions.patch
> deleted file mode 100644
> index 4fdc3c6596e..00000000000
> ---
> a/meta/recipes-core/glibc/glibc/0009-eglibc-Cross-building-and-testing-in=
structions.patch
> +++ /dev/null
> @@ -1,616 +0,0 @@
> -From d1186e02e67f4c839e2b286c3dca01b9d86f66eb Mon Sep 17 00:00:00 2001
> -From: Khem Raj <raj.khem@gmail.com>
> -Date: Wed, 18 Mar 2015 00:42:58 +0000
> -Subject: [PATCH] eglibc: Cross building and testing instructions
> -
> -Ported from eglibc
> -Upstream-Status: Pending
> -
> -Signed-off-by: Khem Raj <raj.khem@gmail.com>
> ----
> - GLIBC.cross-building | 383 +++++++++++++++++++++++++++++++++++++++++++
> - GLIBC.cross-testing  | 205 +++++++++++++++++++++++
> - 2 files changed, 588 insertions(+)
> - create mode 100644 GLIBC.cross-building
> - create mode 100644 GLIBC.cross-testing
> -
> -diff --git a/GLIBC.cross-building b/GLIBC.cross-building
> -new file mode 100644
> -index 0000000000..e6e0da1aaf
> ---- /dev/null
> -+++ b/GLIBC.cross-building
> -@@ -0,0 +1,383 @@
> -+                                                        -*- mode: text
> -*-
> -+
> -+                        Cross-Compiling GLIBC
> -+                  Jim Blandy <jimb@codesourcery.com>
> -+
> -+
> -+Introduction
> -+
> -+Most GNU tools have a simple build procedure: you run their
> -+'configure' script, and then you run 'make'.  Unfortunately, the
> -+process of cross-compiling the GNU C library is quite a bit more
> -+involved:
> -+
> -+1) Build a cross-compiler, with certain facilities disabled.
> -+
> -+2) Configure the C library using the compiler you built in step 1).
> -+   Build a few of the C run-time object files, but not the rest of the
> -+   library.  Install the library's header files and the run-time
> -+   object files, and create a dummy libc.so.
> -+
> -+3) Build a second cross-compiler, using the header files and object
> -+   files you installed in step 2.
> -+
> -+4) Configure, build, and install a fresh C library, using the compiler
> -+   built in step 3.
> -+
> -+5) Build a third cross-compiler, based on the C library built in step 4=
.
> -+
> -+The reason for this complexity is that, although GCC and the GNU C
> -+library are distributed separately, they are not actually independent
> -+of each other: GCC requires the C library's headers and some object
> -+files to compile its own libraries, while the C library depends on
> -+GCC's libraries.  GLIBC includes features and bug fixes to the stock
> -+GNU C library that simplify this process, but the fundamental
> -+interdependency stands.
> -+
> -+In this document, we explain how to cross-compile an GLIBC/GCC pair
> -+from source.  Our intended audience is developers who are already
> -+familiar with the GNU toolchain and comfortable working with
> -+cross-development tools.  While we do present a worked example to
> -+accompany the explanation, for clarity's sake we do not cover many of
> -+the options available to cross-toolchain users.
> -+
> -+
> -+Preparation
> -+
> -+GLIBC requires recent versions of the GNU binutils, GCC, and the
> -+Linux kernel.  The web page <http://www.eglibc.org/prerequisites>
> -+documents the current requirements, and lists patches needed for
> -+certain target architectures.  As of this writing, these build
> -+instructions have been tested with binutils 2.22.51, GCC 4.6.2,
> -+and Linux 3.1.
> -+
> -+First, let's set some variables, to simplify later commands.  We'll
> -+build GLIBC and GCC for an ARM target, known to the Linux kernel
> -+as 'arm', and we'll do the build on an Intel x86_64 Linux box:
> -+
> -+    $ build=3Dx86_64-pc-linux-gnu
> -+    $ host=3D$build
> -+    $ target=3Darm-none-linux-gnueabi
> -+    $ linux_arch=3Darm
> -+
> -+We're using the aforementioned versions of Binutils, GCC, and Linux:
> -+
> -+    $ binutilsv=3Dbinutils-2.22.51
> -+    $ gccv=3Dgcc-4.6.2
> -+    $ linuxv=3Dlinux-3.1
> -+
> -+We're carrying out the entire process under '~/cross-build', which
> -+contains unpacked source trees for binutils, gcc, and linux kernel,
> -+along with GLIBC svn trunk (which can be checked-out with
> -+'svn co http://www.eglibc.org/svn/trunk eglibc'):
> -+
> -+    $ top=3D$HOME/cross-build/$target
> -+    $ src=3D$HOME/cross-build/src
> -+    $ ls $src
> -+    binutils-2.22.51  glibc  gcc-4.6.2  linux-3.1
> -+
> -+We're going to place our build directories in a subdirectory 'obj',
> -+we'll install the cross-development toolchain in 'tools', and we'll
> -+place our sysroot (containing files to be installed on the target
> -+system) in 'sysroot':
> -+
> -+    $ obj=3D$top/obj
> -+    $ tools=3D$top/tools
> -+    $ sysroot=3D$top/sysroot
> -+
> -+
> -+Binutils
> -+
> -+Configuring and building binutils for the target is straightforward:
> -+
> -+    $ mkdir -p $obj/binutils
> -+    $ cd $obj/binutils
> -+    $ $src/$binutilsv/configure \
> -+    >     --target=3D$target \
> -+    >     --prefix=3D$tools \
> -+    >     --with-sysroot=3D$sysroot
> -+    $ make
> -+    $ make install
> -+
> -+
> -+The First GCC
> -+
> -+For our work, we need a cross-compiler targeting an ARM Linux
> -+system.  However, that configuration includes the shared library
> -+'libgcc_s.so', which is compiled against the GLIBC headers (which we
> -+haven't installed yet) and linked against 'libc.so' (which we haven't
> -+built yet).
> -+
> -+Fortunately, there are configuration options for GCC which tell it not
> -+to build 'libgcc_s.so'.  The '--without-headers' option is supposed to
> -+take care of this, but its implementation is incomplete, so you must
> -+also configure with the '--with-newlib' option.  While '--with-newlib'
> -+appears to mean "Use the Newlib C library", its effect is to tell the
> -+GCC build machinery, "Don't assume there is a C library available."
> -+
> -+We also need to disable some of the libraries that would normally be
> -+built along with GCC, and specify that only the compiler for the C
> -+language is needed.
> -+
> -+So, we create a build directory, configure, make, and install.
> -+
> -+    $ mkdir -p $obj/gcc1
> -+    $ cd $obj/gcc1
> -+    $ $src/$gccv/configure \
> -+    >     --target=3D$target \
> -+    >     --prefix=3D$tools \
> -+    >     --without-headers --with-newlib \
> -+    >     --disable-shared --disable-threads --disable-libssp \
> -+    >     --disable-libgomp --disable-libmudflap --disable-libquadmath =
\
> -+    >     --disable-decimal-float --disable-libffi \
> -+    >     --enable-languages=3Dc
> -+    $ PATH=3D$tools/bin:$PATH make
> -+    $ PATH=3D$tools/bin:$PATH make install
> -+
> -+
> -+Linux Kernel Headers
> -+
> -+To configure GLIBC, we also need Linux kernel headers in place.
> -+Fortunately, the Linux makefiles have a target that installs them for
> -+us.  Since the process does modify the source tree a bit, we make a
> -+copy first:
> -+
> -+    $ cp -r $src/$linuxv $obj/linux
> -+    $ cd $obj/linux
> -+
> -+Now we're ready to install the headers into the sysroot:
> -+
> -+    $ PATH=3D$tools/bin:$PATH \
> -+    > make headers_install \
> -+    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
> -+    >      INSTALL_HDR_PATH=3D$sysroot/usr
> -+
> -+
> -+GLIBC Headers and Preliminary Objects
> -+
> -+Using the cross-compiler we've just built, we can now configure GLIBC
> -+well enough to install the headers and build the object files that the
> -+full cross-compiler will need:
> -+
> -+    $ mkdir -p $obj/glibc-headers
> -+    $ cd $obj/glibc-headers
> -+    $ BUILD_CC=3Dgcc \
> -+    > CC=3D$tools/bin/$target-gcc \
> -+    > CXX=3D$tools/bin/$target-g++ \
> -+    > AR=3D$tools/bin/$target-ar \
> -+    > RANLIB=3D$tools/bin/$target-ranlib \
> -+    > $src/glibc/libc/configure \
> -+    >     --prefix=3D/usr \
> -+    >     --with-headers=3D$sysroot/usr/include \
> -+    >     --build=3D$build \
> -+    >     --host=3D$target \
> -+    >     --disable-profile --without-gd --without-cvs \
> -+    >     --enable-add-ons=3Dnptl,libidn,../ports
> -+
> -+The option '--prefix=3D/usr' may look strange, but you should never
> -+configure GLIBC with a prefix other than '/usr': in various places,
> -+GLIBC's build system checks whether the prefix is '/usr', and does
> -+special handling only if that is the case.  Unless you use this
> -+prefix, you will get a sysroot that does not use the standard Linux
> -+directory layouts and cannot be used as a basis for the root
> -+filesystem on your target system compatibly with normal GLIBC
> -+installations.
> -+
> -+The '--with-headers' option tells GLIBC where the Linux headers have
> -+been installed.
> -+
> -+The '--enable-add-ons=3Dnptl,libidn,../ports' option tells GLIBC to loo=
k
> -+for the listed glibc add-ons. Most notably the ports add-on (located
> -+just above the libc sources in the GLIBC svn tree) is required to
> -+support ARM targets.
> -+
> -+We can now use the 'install-headers' makefile target to install the
> -+headers:
> -+
> -+    $ make install-headers install_root=3D$sysroot \
> -+    >                      install-bootstrap-headers=3Dyes
> -+
> -+The 'install_root' variable indicates where the files should actually
> -+be installed; its value is treated as the parent of the '--prefix'
> -+directory we passed to the configure script, so the headers will go in
> -+'$sysroot/usr/include'.  The 'install-bootstrap-headers' variable
> -+requests special handling for certain tricky header files.
> -+
> -+Next, there are a few object files needed to link shared libraries,
> -+which we build and install by hand:
> -+
> -+    $ mkdir -p $sysroot/usr/lib
> -+    $ make csu/subdir_lib
> -+    $ cp csu/crt1.o csu/crti.o csu/crtn.o $sysroot/usr/lib
> -+
> -+Finally, 'libgcc_s.so' requires a 'libc.so' to link against.  However,
> -+since we will never actually execute its code, it doesn't matter what
> -+it contains.  So, treating '/dev/null' as a C source file, we produce
> -+a dummy 'libc.so' in one step:
> -+
> -+    $ $tools/bin/$target-gcc -nostdlib -nostartfiles -shared -x c
> /dev/null \
> -+    >                        -o $sysroot/usr/lib/libc.so
> -+
> -+
> -+The Second GCC
> -+
> -+With the GLIBC headers and selected object files installed, we can
> -+now build a GCC that is capable of compiling GLIBC.  We configure,
> -+build, and install the second GCC, again building only the C compiler,
> -+and avoiding libraries we won't use:
> -+
> -+    $ mkdir -p $obj/gcc2
> -+    $ cd $obj/gcc2
> -+    $ $src/$gccv/configure \
> -+    >     --target=3D$target \
> -+    >     --prefix=3D$tools \
> -+    >     --with-sysroot=3D$sysroot \
> -+    >     --disable-libssp --disable-libgomp --disable-libmudflap \
> -+    >     --disable-libffi --disable-libquadmath \
> -+    >     --enable-languages=3Dc
> -+    $ PATH=3D$tools/bin:$PATH make
> -+    $ PATH=3D$tools/bin:$PATH make install
> -+
> -+
> -+GLIBC, Complete
> -+
> -+With the second compiler built and installed, we're now ready for the
> -+full GLIBC build:
> -+
> -+    $ mkdir -p $obj/glibc
> -+    $ cd $obj/glibc
> -+    $ BUILD_CC=3Dgcc \
> -+    > CC=3D$tools/bin/$target-gcc \
> -+    > CXX=3D$tools/bin/$target-g++ \
> -+    > AR=3D$tools/bin/$target-ar \
> -+    > RANLIB=3D$tools/bin/$target-ranlib \
> -+    > $src/glibc/libc/configure \
> -+    >     --prefix=3D/usr \
> -+    >     --with-headers=3D$sysroot/usr/include \
> -+    >     --with-kconfig=3D$obj/linux/scripts/kconfig \
> -+    >     --build=3D$build \
> -+    >     --host=3D$target \
> -+    >     --disable-profile --without-gd --without-cvs \
> -+    >     --enable-add-ons=3Dnptl,libidn,../ports
> -+
> -+Note the additional '--with-kconfig' option. This tells GLIBC where to
> -+find the host config tools used by the kernel 'make config' and 'make
> -+menuconfig'.  These tools can be re-used by GLIBC for its own 'make
> -+*config' support, which will create 'option-groups.config' for you.
> -+But first make sure those tools have been built by running some
> -+dummy 'make *config' calls in the kernel directory:
> -+
> -+    $ cd $obj/linux
> -+    $ PATH=3D$tools/bin:$PATH make config \
> -+    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
> -+    $ PATH=3D$tools/bin:$PATH make menuconfig \
> -+    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
> -+
> -+Now we can configure and build the full GLIBC:
> -+
> -+    $ cd $obj/glibc
> -+    $ PATH=3D$tools/bin:$PATH make defconfig
> -+    $ PATH=3D$tools/bin:$PATH make menuconfig
> -+    $ PATH=3D$tools/bin:$PATH make
> -+    $ PATH=3D$tools/bin:$PATH make install install_root=3D$sysroot
> -+
> -+At this point, we have a complete GLIBC installation in '$sysroot',
> -+with header files, library files, and most of the C runtime startup
> -+files in place.
> -+
> -+
> -+The Third GCC
> -+
> -+Finally, we recompile GCC against this full installation, enabling
> -+whatever languages and libraries we would like to use:
> -+
> -+    $ mkdir -p $obj/gcc3
> -+    $ cd $obj/gcc3
> -+    $ $src/$gccv/configure \
> -+    >     --target=3D$target \
> -+    >     --prefix=3D$tools \
> -+    >     --with-sysroot=3D$sysroot \
> -+    >     --enable-__cxa_atexit \
> -+    >     --disable-libssp --disable-libgomp --disable-libmudflap \
> -+    >     --enable-languages=3Dc,c++
> -+    $ PATH=3D$tools/bin:$PATH make
> -+    $ PATH=3D$tools/bin:$PATH make install
> -+
> -+The '--enable-__cxa_atexit' option tells GCC what sort of C++
> -+destructor support to expect from the C library; it's required with
> -+GLIBC.
> -+
> -+And since GCC's installation process isn't designed to help construct
> -+sysroot trees, we must manually copy certain libraries into place in
> -+the sysroot.
> -+
> -+    $ cp -d $tools/$target/lib/libgcc_s.so* $sysroot/lib
> -+    $ cp -d $tools/$target/lib/libstdc++.so* $sysroot/usr/lib
> -+
> -+
> -+Trying Things Out
> -+
> -+At this point, '$tools' contains a cross toolchain ready to use
> -+the GLIBC installation in '$sysroot':
> -+
> -+    $ cat > hello.c <<EOF
> -+    > #include <stdio.h>
> -+    > int
> -+    > main (int argc, char **argv)
> -+    > {
> -+    >   puts ("Hello, world!");
> -+    >   return 0;
> -+    > }
> -+    > EOF
> -+    $ $tools/bin/$target-gcc -Wall hello.c -o hello
> -+    $ cat > c++-hello.cc <<EOF
> -+    > #include <iostream>
> -+    > int
> -+    > main (int argc, char **argv)
> -+    > {
> -+    >   std::cout << "Hello, C++ world!" << std::endl;
> -+    >   return 0;
> -+    > }
> -+    > EOF
> -+    $ $tools/bin/$target-g++ -Wall c++-hello.cc -o c++-hello
> -+
> -+
> -+We can use 'readelf' to verify that these are indeed executables for
> -+our target, using our dynamic linker:
> -+
> -+    $ $tools/bin/$target-readelf -hl hello
> -+    ELF Header:
> -+    ...
> -+      Type:                              EXEC (Executable file)
> -+      Machine:                           ARM
> -+
> -+    ...
> -+    Program Headers:
> -+      Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg
> Align
> -+      PHDR           0x000034 0x10000034 0x10000034 0x00100 0x00100 R E
> 0x4
> -+      INTERP         0x000134 0x00008134 0x00008134 0x00013 0x00013 R
>  0x1
> -+          [Requesting program interpreter: /lib/ld-linux.so.3]
> -+      LOAD           0x000000 0x00008000 0x00008000 0x0042c 0x0042c R E
> 0x8000
> -+    ...
> -+
> -+Looking at the dynamic section of the installed 'libgcc_s.so', we see
> -+that the 'NEEDED' entry for the C library does include the '.6'
> -+suffix, indicating that was linked against our fully build GLIBC, and
> -+not our dummy 'libc.so':
> -+
> -+    $ $tools/bin/$target-readelf -d $sysroot/lib/libgcc_s.so.1
> -+    Dynamic section at offset 0x1083c contains 24 entries:
> -+      Tag        Type                         Name/Value
> -+     0x00000001 (NEEDED)                     Shared library: [libc.so.6=
]
> -+     0x0000000e (SONAME)                     Library soname:
> [libgcc_s.so.1]
> -+    ...
> -+
> -+
> -+And on the target machine, we can run our programs:
> -+
> -+    $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot/usr/lib=
 \
> -+    > ./hello
> -+    Hello, world!
> -+    $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot/usr/lib=
 \
> -+    > ./c++-hello
> -+    Hello, C++ world!
> -diff --git a/GLIBC.cross-testing b/GLIBC.cross-testing
> -new file mode 100644
> -index 0000000000..b67b468466
> ---- /dev/null
> -+++ b/GLIBC.cross-testing
> -@@ -0,0 +1,205 @@
> -+                                                        -*- mode: text
> -*-
> -+
> -+                      Cross-Testing With GLIBC
> -+                  Jim Blandy <jimb@codesourcery.com>
> -+
> -+
> -+Introduction
> -+
> -+Developers writing software for embedded systems often use a desktop
> -+or other similarly capable computer for development, but need to run
> -+tests on the embedded system, or perhaps on a simulator.  When
> -+configured for cross-compilation, the stock GNU C library simply
> -+disables running tests altogether: the command 'make tests' builds
> -+test programs, but does not run them.  GLIBC, however, provides
> -+facilities for compiling tests and generating data files on the build
> -+system, but running the test programs themselves on a remote system or
> -+simulator.
> -+
> -+
> -+Test environment requirements
> -+
> -+The test environment must meet certain conditions for GLIBC's
> -+cross-testing facilities to work:
> -+
> -+- Shared filesystems.  The 'build' system, on which you configure and
> -+  compile GLIBC, and the 'host' system, on which you intend to run
> -+  GLIBC, must share a filesystem containing the GLIBC build and
> -+  source trees.  Files must appear at the same paths on both systems.
> -+
> -+- Remote-shell like invocation.  There must be a way to run a program
> -+  on the host system from the build system, passing it properly quoted
> -+  command-line arguments, setting environment variables, and
> -+  inheriting the caller's standard input and output.
> -+
> -+
> -+Usage
> -+
> -+To use GLIBC's cross-testing support, provide values for the
> -+following Make variables when you invoke 'make':
> -+
> -+- cross-test-wrapper
> -+
> -+  This should be the name of the cross-testing wrapper command, along
> -+  with any arguments.
> -+
> -+- cross-localedef
> -+
> -+  This should be the name of a cross-capable localedef program, like
> -+  that included in the GLIBC 'localedef' module, along with any
> -+  arguments needed.
> -+
> -+These are each explained in detail below.
> -+
> -+
> -+The Cross-Testing Wrapper
> -+
> -+To run test programs reliably, the stock GNU C library takes care to
> -+ensure that test programs use the newly compiled dynamic linker and
> -+shared libraries, and never the host system's installed libraries.  To
> -+accomplish this, it runs the tests by explicitly invoking the dynamic
> -+linker from the build tree, passing it a list of build tree
> -+directories to search for shared libraries, followed by the name of
> -+the executable to run and its arguments.
> -+
> -+For example, where one might normally run a test program like this:
> -+
> -+    $ ./tst-foo arg1 arg2
> -+
> -+the GNU C library might run that program like this:
> -+
> -+    $ $objdir/elf/ld-linux.so.3 --library-path $objdir \
> -+      ./tst-foo arg1 arg2
> -+
> -+(where $objdir is the path to the top of the build tree, and the
> -+trailing backslash indicates a continuation of the command).  In other
> -+words, each test program invocation is 'wrapped up' inside an explicit
> -+invocation of the dynamic linker, which must itself execute the test
> -+program, having loaded shared libraries from the appropriate
> -+directories.
> -+
> -+To support cross-testing, GLIBC allows the developer to optionally
> -+set the 'cross-test-wrapper' Make variable to another wrapper command,
> -+to which it passes the entire dynamic linker invocation shown above as
> -+arguments.  For example, if the developer supplies a wrapper of
> -+'my-wrapper hostname', then GLIBC would run the test above as
> -+follows:
> -+
> -+    $ my-wrapper hostname \
> -+      $objdir/elf/ld-linux.so.3 --library-path $objdir \
> -+      ./tst-foo arg1 arg2
> -+
> -+The 'my-wrapper' command is responsible for executing the command
> -+given on the host system.
> -+
> -+Since tests are run in varying directories, the wrapper should either
> -+be in your command search path, or 'cross-test-wrapper' should give an
> -+absolute path for the wrapper.
> -+
> -+The wrapper must meet several requirements:
> -+
> -+- It must preserve the current directory.  As explained above, the
> -+  build directory tree must be visible on both the build and host
> -+  systems, at the same path.  The test wrapper must ensure that the
> -+  current directory it inherits is also inherited by the dynamic
> -+  linker (and thus the test program itself).
> -+
> -+- It must preserve environment variables' values.  Many GLIBC tests
> -+  set environment variables for test runs; in native testing, it
> -+  invokes programs like this:
> -+
> -+    $ GCONV_PATH=3D$objdir/iconvdata \
> -+      $objdir/elf/ld-linux.so.3 --library-path $objdir \
> -+      ./tst-foo arg1 arg2
> -+
> -+  With the cross-testing wrapper, that invocation becomes:
> -+
> -+    $ GCONV_PATH=3D$objdir/iconvdata \
> -+      my-wrapper hostname \
> -+      $objdir/elf/ld-linux.so.3 --library-path $objdir \
> -+      ./tst-foo arg1 arg2
> -+
> -+  Here, 'my-wrapper' must ensure that the value it sees for
> -+  'GCONV_PATH' will be seen by the dynamic linker, and thus 'tst-foo'
> -+  itself.  (The wrapper supplied with GLIBC simply preserves the
> -+  values of *all* enviroment variables, with a fixed set of
> -+  exceptions.)
> -+
> -+  If your wrapper is a shell script, take care to correctly propagate
> -+  environment variables whose values contain spaces and shell
> -+  metacharacters.
> -+
> -+- It must pass the command's arguments, unmodified.  The arguments
> -+  seen by the test program should be exactly those seen by the wrapper
> -+  (after whatever arguments are given to the wrapper itself).  The
> -+  GLIBC test framework performs all needed shell word splitting and
> -+  expansion (wildcard expansion, parameter substitution, and so on)
> -+  before invoking the wrapper; further expansion may break the tests.
> -+
> -+
> -+The 'cross-test-ssh.sh' script
> -+
> -+If you want to use 'ssh' (or something sufficiently similar) to run
> -+test programs on your host system, GLIBC includes a shell script,
> -+'scripts/cross-test-ssh.sh', which you can use as your wrapper
> -+command.  This script takes care of setting the test command's current
> -+directory, propagating environment variable values, and carrying
> -+command-line arguments, all across an 'ssh' connection.  You may even
> -+supply an alternative to 'ssh' on the command line, if needed.
> -+
> -+For more details, pass 'cross-test-ssh.sh' the '--help' option.
> -+
> -+
> -+The Cross-Compiling Locale Definition Command
> -+
> -+Some GLIBC tests rely on locales generated especially for the test
> -+process.  In a native configuration, these tests simply run the
> -+'localedef' command built by the normal GLIBC build process,
> -+'locale/localedef', to process and install their locales.  However, in
> -+a cross-compiling configuration, this 'localedef' is built for the
> -+host system, not the build system, and since it requires quite a bit
> -+of memory to run (we have seen it fail on systems with 64MiB of
> -+memory), it may not be practical to run it on the host system.
> -+
> -+If set, GLIBC uses the 'cross-localedef' Make variable as the command
> -+to run on the build system to process and install locales.  The
> -+localedef program built from the GLIBC 'localedef' module is
> -+suitable.
> -+
> -+The value of 'cross-localedef' may also include command-line arguments
> -+to be passed to the program; if you are using GLIBC's 'localedef',
> -+you may include endianness and 'uint32_t' alignment arguments here.
> -+
> -+
> -+Example
> -+
> -+In developing GLIBC's cross-testing facility, we invoked 'make' with
> -+the following script:
> -+
> -+    #!/bin/sh
> -+
> -+    srcdir=3D...
> -+    test_hostname=3D...
> -+    localedefdir=3D...
> -+    cross_gxx=3D...-g++
> -+
> -+    wrapper=3D"$srcdir/scripts/cross-test-ssh.sh $test_hostname"
> -+    localedef=3D"$localedefdir/localedef --little-endian --uint32-align=
=3D4"
> -+
> -+    make cross-test-wrapper=3D"$wrapper" \
> -+         cross-localedef=3D"$localedef" \
> -+         CXX=3D"$cross_gxx" \
> -+         "$@"
> -+
> -+
> -+Other Cross-Testing Concerns
> -+
> -+Here are notes on some other issues which you may encounter in running
> -+the GLIBC tests in a cross-compiling environment:
> -+
> -+- Some tests require a C++ cross-compiler; you should set the 'CXX'
> -+  Make variable to the name of an appropriate cross-compiler.
> -+
> -+- Some tests require access to libstdc++.so.6 and libgcc_s.so.1; we
> -+  simply place copies of these libraries in the top GLIBC build
> -+  directory.
> diff --git a/meta/recipes-core/glibc/glibc_2.44.bb
> b/meta/recipes-core/glibc/glibc_2.44.bb
> index d01bc8d9251..ee0a38ba26e 100644
> --- a/meta/recipes-core/glibc/glibc_2.44.bb
> +++ b/meta/recipes-core/glibc/glibc_2.44.bb
> @@ -47,7 +47,6 @@ SRC_URI =3D
> "${GLIBC_GIT_URI};branch=3D${SRCBRANCH};name=3Dglibc \
>             \
>             ${NATIVESDKFIXES} \
>
> file://0008-yes-within-the-path-sets-wrong-config-variables.patch \
> -
>  file://0009-eglibc-Cross-building-and-testing-instructions.patch \
>             file://0011-eglibc-Resolve-__fpscr_values-on-SH4.patch \
>
> file://0012-eglibc-Forward-port-cross-locale-generation-support.patch \
>
> file://0013-localedef-add-to-archive-uses-a-hard-coded-locale-pa.patch \
>

--0000000000009ba6bb0662b0bf0d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">The cross testing part should still be valid, the building=
 part could be dropped.=C2=A0</div><br><div class=3D"gmail_quote gmail_quot=
e_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 14, 2026 at =
4:50=E2=80=AFAM Jaipaul Cheernam &lt;jaipaul.cheernam@est.tech&gt; wrote:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex=
;border-left:1px solid rgb(204,204,204);padding-left:1ex">The patch only ad=
ds text files describing the install-bootstrap-headers<br>
method, which was dropped with the previous patch. The files are not<br>
installed.<br>
<br>
Signed-off-by: Jaipaul Cheernam &lt;jaipaul.cheernam@est.tech&gt;<br>
---<br>
=C2=A0...ss-building-and-testing-instructions.patch | 616 -----------------=
-<br>
=C2=A0meta/recipes-core/glibc/<a href=3D"http://glibc_2.44.bb" rel=3D"noref=
errer" target=3D"_blank">glibc_2.44.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 =C2=A01 -<br>
=C2=A02 files changed, 617 deletions(-)<br>
=C2=A0delete mode 100644 meta/recipes-core/glibc/glibc/0009-eglibc-Cross-bu=
ilding-and-testing-instructions.patch<br>
<br>
diff --git a/meta/recipes-core/glibc/glibc/0009-eglibc-Cross-building-and-t=
esting-instructions.patch b/meta/recipes-core/glibc/glibc/0009-eglibc-Cross=
-building-and-testing-instructions.patch<br>
deleted file mode 100644<br>
index 4fdc3c6596e..00000000000<br>
--- a/meta/recipes-core/glibc/glibc/0009-eglibc-Cross-building-and-testing-=
instructions.patch<br>
+++ /dev/null<br>
@@ -1,616 +0,0 @@<br>
-From d1186e02e67f4c839e2b286c3dca01b9d86f66eb Mon Sep 17 00:00:00 2001<br>
-From: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=3D"_blank"=
>raj.khem@gmail.com</a>&gt;<br>
-Date: Wed, 18 Mar 2015 00:42:58 +0000<br>
-Subject: [PATCH] eglibc: Cross building and testing instructions<br>
-<br>
-Ported from eglibc<br>
-Upstream-Status: Pending<br>
-<br>
-Signed-off-by: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=
=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
----<br>
- GLIBC.cross-building | 383 +++++++++++++++++++++++++++++++++++++++++++<br=
>
- GLIBC.cross-testing=C2=A0 | 205 +++++++++++++++++++++++<br>
- 2 files changed, 588 insertions(+)<br>
- create mode 100644 GLIBC.cross-building<br>
- create mode 100644 GLIBC.cross-testing<br>
-<br>
-diff --git a/GLIBC.cross-building b/GLIBC.cross-building<br>
-new file mode 100644<br>
-index 0000000000..e6e0da1aaf<br>
---- /dev/null<br>
-+++ b/GLIBC.cross-building<br>
-@@ -0,0 +1,383 @@<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -*- mode: text -*-<br>
-+<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 Cross-Compiling GLIBC<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Jim Blandy=
 &lt;<a href=3D"mailto:jimb@codesourcery.com" target=3D"_blank">jimb@codeso=
urcery.com</a>&gt;<br>
-+<br>
-+<br>
-+Introduction<br>
-+<br>
-+Most GNU tools have a simple build procedure: you run their<br>
-+&#39;configure&#39; script, and then you run &#39;make&#39;.=C2=A0 Unfort=
unately, the<br>
-+process of cross-compiling the GNU C library is quite a bit more<br>
-+involved:<br>
-+<br>
-+1) Build a cross-compiler, with certain facilities disabled.<br>
-+<br>
-+2) Configure the C library using the compiler you built in step 1).<br>
-+=C2=A0 =C2=A0Build a few of the C run-time object files, but not the rest=
 of the<br>
-+=C2=A0 =C2=A0library.=C2=A0 Install the library&#39;s header files and th=
e run-time<br>
-+=C2=A0 =C2=A0object files, and create a dummy libc.so.<br>
-+<br>
-+3) Build a second cross-compiler, using the header files and object<br>
-+=C2=A0 =C2=A0files you installed in step 2.<br>
-+<br>
-+4) Configure, build, and install a fresh C library, using the compiler<br=
>
-+=C2=A0 =C2=A0built in step 3.<br>
-+<br>
-+5) Build a third cross-compiler, based on the C library built in step 4.<=
br>
-+<br>
-+The reason for this complexity is that, although GCC and the GNU C<br>
-+library are distributed separately, they are not actually independent<br>
-+of each other: GCC requires the C library&#39;s headers and some object<b=
r>
-+files to compile its own libraries, while the C library depends on<br>
-+GCC&#39;s libraries.=C2=A0 GLIBC includes features and bug fixes to the s=
tock<br>
-+GNU C library that simplify this process, but the fundamental<br>
-+interdependency stands.<br>
-+<br>
-+In this document, we explain how to cross-compile an GLIBC/GCC pair<br>
-+from source.=C2=A0 Our intended audience is developers who are already<br=
>
-+familiar with the GNU toolchain and comfortable working with<br>
-+cross-development tools.=C2=A0 While we do present a worked example to<br=
>
-+accompany the explanation, for clarity&#39;s sake we do not cover many of=
<br>
-+the options available to cross-toolchain users.<br>
-+<br>
-+<br>
-+Preparation<br>
-+<br>
-+GLIBC requires recent versions of the GNU binutils, GCC, and the<br>
-+Linux kernel.=C2=A0 The web page &lt;<a href=3D"http://www.eglibc.org/pre=
requisites" rel=3D"noreferrer" target=3D"_blank">http://www.eglibc.org/prer=
equisites</a>&gt;<br>
-+documents the current requirements, and lists patches needed for<br>
-+certain target architectures.=C2=A0 As of this writing, these build<br>
-+instructions have been tested with binutils 2.22.51, GCC 4.6.2,<br>
-+and Linux 3.1.<br>
-+<br>
-+First, let&#39;s set some variables, to simplify later commands.=C2=A0 We=
&#39;ll<br>
-+build GLIBC and GCC for an ARM target, known to the Linux kernel<br>
-+as &#39;arm&#39;, and we&#39;ll do the build on an Intel x86_64 Linux box=
:<br>
-+<br>
-+=C2=A0 =C2=A0 $ build=3Dx86_64-pc-linux-gnu<br>
-+=C2=A0 =C2=A0 $ host=3D$build<br>
-+=C2=A0 =C2=A0 $ target=3Darm-none-linux-gnueabi<br>
-+=C2=A0 =C2=A0 $ linux_arch=3Darm<br>
-+<br>
-+We&#39;re using the aforementioned versions of Binutils, GCC, and Linux:<=
br>
-+<br>
-+=C2=A0 =C2=A0 $ binutilsv=3Dbinutils-2.22.51<br>
-+=C2=A0 =C2=A0 $ gccv=3Dgcc-4.6.2<br>
-+=C2=A0 =C2=A0 $ linuxv=3Dlinux-3.1<br>
-+<br>
-+We&#39;re carrying out the entire process under &#39;~/cross-build&#39;, =
which<br>
-+contains unpacked source trees for binutils, gcc, and linux kernel,<br>
-+along with GLIBC svn trunk (which can be checked-out with<br>
-+&#39;svn co <a href=3D"http://www.eglibc.org/svn/trunk" rel=3D"noreferrer=
" target=3D"_blank">http://www.eglibc.org/svn/trunk</a> eglibc&#39;):<br>
-+<br>
-+=C2=A0 =C2=A0 $ top=3D$HOME/cross-build/$target<br>
-+=C2=A0 =C2=A0 $ src=3D$HOME/cross-build/src<br>
-+=C2=A0 =C2=A0 $ ls $src<br>
-+=C2=A0 =C2=A0 binutils-2.22.51=C2=A0 glibc=C2=A0 gcc-4.6.2=C2=A0 linux-3.=
1<br>
-+<br>
-+We&#39;re going to place our build directories in a subdirectory &#39;obj=
&#39;,<br>
-+we&#39;ll install the cross-development toolchain in &#39;tools&#39;, and=
 we&#39;ll<br>
-+place our sysroot (containing files to be installed on the target<br>
-+system) in &#39;sysroot&#39;:<br>
-+<br>
-+=C2=A0 =C2=A0 $ obj=3D$top/obj<br>
-+=C2=A0 =C2=A0 $ tools=3D$top/tools<br>
-+=C2=A0 =C2=A0 $ sysroot=3D$top/sysroot<br>
-+<br>
-+<br>
-+Binutils<br>
-+<br>
-+Configuring and building binutils for the target is straightforward:<br>
-+<br>
-+=C2=A0 =C2=A0 $ mkdir -p $obj/binutils<br>
-+=C2=A0 =C2=A0 $ cd $obj/binutils<br>
-+=C2=A0 =C2=A0 $ $src/$binutilsv/configure \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--target=3D$target \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--prefix=3D$tools \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--with-sysroot=3D$sysroot<br>
-+=C2=A0 =C2=A0 $ make<br>
-+=C2=A0 =C2=A0 $ make install<br>
-+<br>
-+<br>
-+The First GCC<br>
-+<br>
-+For our work, we need a cross-compiler targeting an ARM Linux<br>
-+system.=C2=A0 However, that configuration includes the shared library<br>
-+&#39;libgcc_s.so&#39;, which is compiled against the GLIBC headers (which=
 we<br>
-+haven&#39;t installed yet) and linked against &#39;libc.so&#39; (which we=
 haven&#39;t<br>
-+built yet).<br>
-+<br>
-+Fortunately, there are configuration options for GCC which tell it not<br=
>
-+to build &#39;libgcc_s.so&#39;.=C2=A0 The &#39;--without-headers&#39; opt=
ion is supposed to<br>
-+take care of this, but its implementation is incomplete, so you must<br>
-+also configure with the &#39;--with-newlib&#39; option.=C2=A0 While &#39;=
--with-newlib&#39;<br>
-+appears to mean &quot;Use the Newlib C library&quot;, its effect is to te=
ll the<br>
-+GCC build machinery, &quot;Don&#39;t assume there is a C library availabl=
e.&quot;<br>
-+<br>
-+We also need to disable some of the libraries that would normally be<br>
-+built along with GCC, and specify that only the compiler for the C<br>
-+language is needed.<br>
-+<br>
-+So, we create a build directory, configure, make, and install.<br>
-+<br>
-+=C2=A0 =C2=A0 $ mkdir -p $obj/gcc1<br>
-+=C2=A0 =C2=A0 $ cd $obj/gcc1<br>
-+=C2=A0 =C2=A0 $ $src/$gccv/configure \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--target=3D$target \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--prefix=3D$tools \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--without-headers --with-newlib \<b=
r>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--disable-shared --disable-threads =
--disable-libssp \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--disable-libgomp --disable-libmudf=
lap --disable-libquadmath \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--disable-decimal-float --disable-l=
ibffi \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--enable-languages=3Dc<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make install<br>
-+<br>
-+<br>
-+Linux Kernel Headers<br>
-+<br>
-+To configure GLIBC, we also need Linux kernel headers in place.<br>
-+Fortunately, the Linux makefiles have a target that installs them for<br>
-+us.=C2=A0 Since the process does modify the source tree a bit, we make a<=
br>
-+copy first:<br>
-+<br>
-+=C2=A0 =C2=A0 $ cp -r $src/$linuxv $obj/linux<br>
-+=C2=A0 =C2=A0 $ cd $obj/linux<br>
-+<br>
-+Now we&#39;re ready to install the headers into the sysroot:<br>
-+<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH \<br>
-+=C2=A0 =C2=A0 &gt; make headers_install \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0 ARCH=3D$linux_arch CROSS_COMPILE=
=3D$target- \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0 INSTALL_HDR_PATH=3D$sysroot/usr<br=
>
-+<br>
-+<br>
-+GLIBC Headers and Preliminary Objects<br>
-+<br>
-+Using the cross-compiler we&#39;ve just built, we can now configure GLIBC=
<br>
-+well enough to install the headers and build the object files that the<br=
>
-+full cross-compiler will need:<br>
-+<br>
-+=C2=A0 =C2=A0 $ mkdir -p $obj/glibc-headers<br>
-+=C2=A0 =C2=A0 $ cd $obj/glibc-headers<br>
-+=C2=A0 =C2=A0 $ BUILD_CC=3Dgcc \<br>
-+=C2=A0 =C2=A0 &gt; CC=3D$tools/bin/$target-gcc \<br>
-+=C2=A0 =C2=A0 &gt; CXX=3D$tools/bin/$target-g++ \<br>
-+=C2=A0 =C2=A0 &gt; AR=3D$tools/bin/$target-ar \<br>
-+=C2=A0 =C2=A0 &gt; RANLIB=3D$tools/bin/$target-ranlib \<br>
-+=C2=A0 =C2=A0 &gt; $src/glibc/libc/configure \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--prefix=3D/usr \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--with-headers=3D$sysroot/usr/inclu=
de \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--build=3D$build \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--host=3D$target \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--disable-profile --without-gd --wi=
thout-cvs \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--enable-add-ons=3Dnptl,libidn,../p=
orts<br>
-+<br>
-+The option &#39;--prefix=3D/usr&#39; may look strange, but you should nev=
er<br>
-+configure GLIBC with a prefix other than &#39;/usr&#39;: in various place=
s,<br>
-+GLIBC&#39;s build system checks whether the prefix is &#39;/usr&#39;, and=
 does<br>
-+special handling only if that is the case.=C2=A0 Unless you use this<br>
-+prefix, you will get a sysroot that does not use the standard Linux<br>
-+directory layouts and cannot be used as a basis for the root<br>
-+filesystem on your target system compatibly with normal GLIBC<br>
-+installations.<br>
-+<br>
-+The &#39;--with-headers&#39; option tells GLIBC where the Linux headers h=
ave<br>
-+been installed.<br>
-+<br>
-+The &#39;--enable-add-ons=3Dnptl,libidn,../ports&#39; option tells GLIBC =
to look<br>
-+for the listed glibc add-ons. Most notably the ports add-on (located<br>
-+just above the libc sources in the GLIBC svn tree) is required to<br>
-+support ARM targets.<br>
-+<br>
-+We can now use the &#39;install-headers&#39; makefile target to install t=
he<br>
-+headers:<br>
-+<br>
-+=C2=A0 =C2=A0 $ make install-headers install_root=3D$sysroot \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 install-bootstrap-headers=3Dyes<br>
-+<br>
-+The &#39;install_root&#39; variable indicates where the files should actu=
ally<br>
-+be installed; its value is treated as the parent of the &#39;--prefix&#39=
;<br>
-+directory we passed to the configure script, so the headers will go in<br=
>
-+&#39;$sysroot/usr/include&#39;.=C2=A0 The &#39;install-bootstrap-headers&=
#39; variable<br>
-+requests special handling for certain tricky header files.<br>
-+<br>
-+Next, there are a few object files needed to link shared libraries,<br>
-+which we build and install by hand:<br>
-+<br>
-+=C2=A0 =C2=A0 $ mkdir -p $sysroot/usr/lib<br>
-+=C2=A0 =C2=A0 $ make csu/subdir_lib<br>
-+=C2=A0 =C2=A0 $ cp csu/crt1.o csu/crti.o csu/crtn.o $sysroot/usr/lib<br>
-+<br>
-+Finally, &#39;libgcc_s.so&#39; requires a &#39;libc.so&#39; to link again=
st.=C2=A0 However,<br>
-+since we will never actually execute its code, it doesn&#39;t matter what=
<br>
-+it contains.=C2=A0 So, treating &#39;/dev/null&#39; as a C source file, w=
e produce<br>
-+a dummy &#39;libc.so&#39; in one step:<br>
-+<br>
-+=C2=A0 =C2=A0 $ $tools/bin/$target-gcc -nostdlib -nostartfiles -shared -x=
 c /dev/null \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -o $sysroot/usr/lib/libc.so<br>
-+<br>
-+<br>
-+The Second GCC<br>
-+<br>
-+With the GLIBC headers and selected object files installed, we can<br>
-+now build a GCC that is capable of compiling GLIBC.=C2=A0 We configure,<b=
r>
-+build, and install the second GCC, again building only the C compiler,<br=
>
-+and avoiding libraries we won&#39;t use:<br>
-+<br>
-+=C2=A0 =C2=A0 $ mkdir -p $obj/gcc2<br>
-+=C2=A0 =C2=A0 $ cd $obj/gcc2<br>
-+=C2=A0 =C2=A0 $ $src/$gccv/configure \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--target=3D$target \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--prefix=3D$tools \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--with-sysroot=3D$sysroot \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--disable-libssp --disable-libgomp =
--disable-libmudflap \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--disable-libffi --disable-libquadm=
ath \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--enable-languages=3Dc<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make install<br>
-+<br>
-+<br>
-+GLIBC, Complete<br>
-+<br>
-+With the second compiler built and installed, we&#39;re now ready for the=
<br>
-+full GLIBC build:<br>
-+<br>
-+=C2=A0 =C2=A0 $ mkdir -p $obj/glibc<br>
-+=C2=A0 =C2=A0 $ cd $obj/glibc<br>
-+=C2=A0 =C2=A0 $ BUILD_CC=3Dgcc \<br>
-+=C2=A0 =C2=A0 &gt; CC=3D$tools/bin/$target-gcc \<br>
-+=C2=A0 =C2=A0 &gt; CXX=3D$tools/bin/$target-g++ \<br>
-+=C2=A0 =C2=A0 &gt; AR=3D$tools/bin/$target-ar \<br>
-+=C2=A0 =C2=A0 &gt; RANLIB=3D$tools/bin/$target-ranlib \<br>
-+=C2=A0 =C2=A0 &gt; $src/glibc/libc/configure \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--prefix=3D/usr \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--with-headers=3D$sysroot/usr/inclu=
de \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--with-kconfig=3D$obj/linux/scripts=
/kconfig \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--build=3D$build \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--host=3D$target \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--disable-profile --without-gd --wi=
thout-cvs \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--enable-add-ons=3Dnptl,libidn,../p=
orts<br>
-+<br>
-+Note the additional &#39;--with-kconfig&#39; option. This tells GLIBC whe=
re to<br>
-+find the host config tools used by the kernel &#39;make config&#39; and &=
#39;make<br>
-+menuconfig&#39;.=C2=A0 These tools can be re-used by GLIBC for its own &#=
39;make<br>
-+*config&#39; support, which will create &#39;option-groups.config&#39; fo=
r you.<br>
-+But first make sure those tools have been built by running some<br>
-+dummy &#39;make *config&#39; calls in the kernel directory:<br>
-+<br>
-+=C2=A0 =C2=A0 $ cd $obj/linux<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make config \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0 ARCH=3D$linux_arch CROSS_COMPILE=
=3D$target- \<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make menuconfig \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0 ARCH=3D$linux_arch CROSS_COMPILE=
=3D$target- \<br>
-+<br>
-+Now we can configure and build the full GLIBC:<br>
-+<br>
-+=C2=A0 =C2=A0 $ cd $obj/glibc<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make defconfig<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make menuconfig<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make install install_root=3D$sysr=
oot<br>
-+<br>
-+At this point, we have a complete GLIBC installation in &#39;$sysroot&#39=
;,<br>
-+with header files, library files, and most of the C runtime startup<br>
-+files in place.<br>
-+<br>
-+<br>
-+The Third GCC<br>
-+<br>
-+Finally, we recompile GCC against this full installation, enabling<br>
-+whatever languages and libraries we would like to use:<br>
-+<br>
-+=C2=A0 =C2=A0 $ mkdir -p $obj/gcc3<br>
-+=C2=A0 =C2=A0 $ cd $obj/gcc3<br>
-+=C2=A0 =C2=A0 $ $src/$gccv/configure \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--target=3D$target \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--prefix=3D$tools \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--with-sysroot=3D$sysroot \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--enable-__cxa_atexit \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--disable-libssp --disable-libgomp =
--disable-libmudflap \<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0 =C2=A0--enable-languages=3Dc,c++<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make<br>
-+=C2=A0 =C2=A0 $ PATH=3D$tools/bin:$PATH make install<br>
-+<br>
-+The &#39;--enable-__cxa_atexit&#39; option tells GCC what sort of C++<br>
-+destructor support to expect from the C library; it&#39;s required with<b=
r>
-+GLIBC.<br>
-+<br>
-+And since GCC&#39;s installation process isn&#39;t designed to help const=
ruct<br>
-+sysroot trees, we must manually copy certain libraries into place in<br>
-+the sysroot.<br>
-+<br>
-+=C2=A0 =C2=A0 $ cp -d $tools/$target/lib/libgcc_s.so* $sysroot/lib<br>
-+=C2=A0 =C2=A0 $ cp -d $tools/$target/lib/libstdc++.so* $sysroot/usr/lib<b=
r>
-+<br>
-+<br>
-+Trying Things Out<br>
-+<br>
-+At this point, &#39;$tools&#39; contains a cross toolchain ready to use<b=
r>
-+the GLIBC installation in &#39;$sysroot&#39;:<br>
-+<br>
-+=C2=A0 =C2=A0 $ cat &gt; hello.c &lt;&lt;EOF<br>
-+=C2=A0 =C2=A0 &gt; #include &lt;stdio.h&gt;<br>
-+=C2=A0 =C2=A0 &gt; int<br>
-+=C2=A0 =C2=A0 &gt; main (int argc, char **argv)<br>
-+=C2=A0 =C2=A0 &gt; {<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0puts (&quot;Hello, world!&quot;);<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0return 0;<br>
-+=C2=A0 =C2=A0 &gt; }<br>
-+=C2=A0 =C2=A0 &gt; EOF<br>
-+=C2=A0 =C2=A0 $ $tools/bin/$target-gcc -Wall hello.c -o hello<br>
-+=C2=A0 =C2=A0 $ cat &gt; c++-hello.cc &lt;&lt;EOF<br>
-+=C2=A0 =C2=A0 &gt; #include &lt;iostream&gt;<br>
-+=C2=A0 =C2=A0 &gt; int<br>
-+=C2=A0 =C2=A0 &gt; main (int argc, char **argv)<br>
-+=C2=A0 =C2=A0 &gt; {<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0std::cout &lt;&lt; &quot;Hello, C++ world!=
&quot; &lt;&lt; std::endl;<br>
-+=C2=A0 =C2=A0 &gt;=C2=A0 =C2=A0return 0;<br>
-+=C2=A0 =C2=A0 &gt; }<br>
-+=C2=A0 =C2=A0 &gt; EOF<br>
-+=C2=A0 =C2=A0 $ $tools/bin/$target-g++ -Wall c++-hello.cc -o c++-hello<br=
>
-+<br>
-+<br>
-+We can use &#39;readelf&#39; to verify that these are indeed executables =
for<br>
-+our target, using our dynamic linker:<br>
-+<br>
-+=C2=A0 =C2=A0 $ $tools/bin/$target-readelf -hl hello<br>
-+=C2=A0 =C2=A0 ELF Header:<br>
-+=C2=A0 =C2=A0 ...<br>
-+=C2=A0 =C2=A0 =C2=A0 Type:=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 EXEC (Executabl=
e file)<br>
-+=C2=A0 =C2=A0 =C2=A0 Machine:=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ARM<br>
-+<br>
-+=C2=A0 =C2=A0 ...<br>
-+=C2=A0 =C2=A0 Program Headers:<br>
-+=C2=A0 =C2=A0 =C2=A0 Type=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Offset=
=C2=A0 =C2=A0VirtAddr=C2=A0 =C2=A0PhysAddr=C2=A0 =C2=A0FileSiz MemSiz=C2=A0=
 Flg Align<br>
-+=C2=A0 =C2=A0 =C2=A0 PHDR=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x00003=
4 0x10000034 0x10000034 0x00100 0x00100 R E 0x4<br>
-+=C2=A0 =C2=A0 =C2=A0 INTERP=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x000134 0x0=
0008134 0x00008134 0x00013 0x00013 R=C2=A0 =C2=A00x1<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [Requesting program interpreter: /lib/=
ld-linux.so.3]<br>
-+=C2=A0 =C2=A0 =C2=A0 LOAD=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x00000=
0 0x00008000 0x00008000 0x0042c 0x0042c R E 0x8000<br>
-+=C2=A0 =C2=A0 ...<br>
-+<br>
-+Looking at the dynamic section of the installed &#39;libgcc_s.so&#39;, we=
 see<br>
-+that the &#39;NEEDED&#39; entry for the C library does include the &#39;.=
6&#39;<br>
-+suffix, indicating that was linked against our fully build GLIBC, and<br>
-+not our dummy &#39;libc.so&#39;:<br>
-+<br>
-+=C2=A0 =C2=A0 $ $tools/bin/$target-readelf -d $sysroot/lib/libgcc_s.so.1<=
br>
-+=C2=A0 =C2=A0 Dynamic section at offset 0x1083c contains 24 entries:<br>
-+=C2=A0 =C2=A0 =C2=A0 Tag=C2=A0 =C2=A0 =C2=A0 =C2=A0 Type=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Na=
me/Value<br>
-+=C2=A0 =C2=A0 =C2=A00x00000001 (NEEDED)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Shared library: [libc.so.6]<br>
-+=C2=A0 =C2=A0 =C2=A00x0000000e (SONAME)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Library soname: [libgcc_s.so.1]<b=
r>
-+=C2=A0 =C2=A0 ...<br>
-+<br>
-+<br>
-+And on the target machine, we can run our programs:<br>
-+<br>
-+=C2=A0 =C2=A0 $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot=
/usr/lib \<br>
-+=C2=A0 =C2=A0 &gt; ./hello<br>
-+=C2=A0 =C2=A0 Hello, world!<br>
-+=C2=A0 =C2=A0 $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot=
/usr/lib \<br>
-+=C2=A0 =C2=A0 &gt; ./c++-hello<br>
-+=C2=A0 =C2=A0 Hello, C++ world!<br>
-diff --git a/GLIBC.cross-testing b/GLIBC.cross-testing<br>
-new file mode 100644<br>
-index 0000000000..b67b468466<br>
---- /dev/null<br>
-+++ b/GLIBC.cross-testing<br>
-@@ -0,0 +1,205 @@<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -*- mode: text -*-<br>
-+<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 Cross-Testing With GLIBC<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Jim Blandy=
 &lt;<a href=3D"mailto:jimb@codesourcery.com" target=3D"_blank">jimb@codeso=
urcery.com</a>&gt;<br>
-+<br>
-+<br>
-+Introduction<br>
-+<br>
-+Developers writing software for embedded systems often use a desktop<br>
-+or other similarly capable computer for development, but need to run<br>
-+tests on the embedded system, or perhaps on a simulator.=C2=A0 When<br>
-+configured for cross-compilation, the stock GNU C library simply<br>
-+disables running tests altogether: the command &#39;make tests&#39; build=
s<br>
-+test programs, but does not run them.=C2=A0 GLIBC, however, provides<br>
-+facilities for compiling tests and generating data files on the build<br>
-+system, but running the test programs themselves on a remote system or<br=
>
-+simulator.<br>
-+<br>
-+<br>
-+Test environment requirements<br>
-+<br>
-+The test environment must meet certain conditions for GLIBC&#39;s<br>
-+cross-testing facilities to work:<br>
-+<br>
-+- Shared filesystems.=C2=A0 The &#39;build&#39; system, on which you conf=
igure and<br>
-+=C2=A0 compile GLIBC, and the &#39;host&#39; system, on which you intend =
to run<br>
-+=C2=A0 GLIBC, must share a filesystem containing the GLIBC build and<br>
-+=C2=A0 source trees.=C2=A0 Files must appear at the same paths on both sy=
stems.<br>
-+<br>
-+- Remote-shell like invocation.=C2=A0 There must be a way to run a progra=
m<br>
-+=C2=A0 on the host system from the build system, passing it properly quot=
ed<br>
-+=C2=A0 command-line arguments, setting environment variables, and<br>
-+=C2=A0 inheriting the caller&#39;s standard input and output.<br>
-+<br>
-+<br>
-+Usage<br>
-+<br>
-+To use GLIBC&#39;s cross-testing support, provide values for the<br>
-+following Make variables when you invoke &#39;make&#39;:<br>
-+<br>
-+- cross-test-wrapper<br>
-+<br>
-+=C2=A0 This should be the name of the cross-testing wrapper command, alon=
g<br>
-+=C2=A0 with any arguments.<br>
-+<br>
-+- cross-localedef<br>
-+<br>
-+=C2=A0 This should be the name of a cross-capable localedef program, like=
<br>
-+=C2=A0 that included in the GLIBC &#39;localedef&#39; module, along with =
any<br>
-+=C2=A0 arguments needed.<br>
-+<br>
-+These are each explained in detail below.<br>
-+<br>
-+<br>
-+The Cross-Testing Wrapper<br>
-+<br>
-+To run test programs reliably, the stock GNU C library takes care to<br>
-+ensure that test programs use the newly compiled dynamic linker and<br>
-+shared libraries, and never the host system&#39;s installed libraries.=C2=
=A0 To<br>
-+accomplish this, it runs the tests by explicitly invoking the dynamic<br>
-+linker from the build tree, passing it a list of build tree<br>
-+directories to search for shared libraries, followed by the name of<br>
-+the executable to run and its arguments.<br>
-+<br>
-+For example, where one might normally run a test program like this:<br>
-+<br>
-+=C2=A0 =C2=A0 $ ./tst-foo arg1 arg2<br>
-+<br>
-+the GNU C library might run that program like this:<br>
-+<br>
-+=C2=A0 =C2=A0 $ $objdir/elf/ld-linux.so.3 --library-path $objdir \<br>
-+=C2=A0 =C2=A0 =C2=A0 ./tst-foo arg1 arg2<br>
-+<br>
-+(where $objdir is the path to the top of the build tree, and the<br>
-+trailing backslash indicates a continuation of the command).=C2=A0 In oth=
er<br>
-+words, each test program invocation is &#39;wrapped up&#39; inside an exp=
licit<br>
-+invocation of the dynamic linker, which must itself execute the test<br>
-+program, having loaded shared libraries from the appropriate<br>
-+directories.<br>
-+<br>
-+To support cross-testing, GLIBC allows the developer to optionally<br>
-+set the &#39;cross-test-wrapper&#39; Make variable to another wrapper com=
mand,<br>
-+to which it passes the entire dynamic linker invocation shown above as<br=
>
-+arguments.=C2=A0 For example, if the developer supplies a wrapper of<br>
-+&#39;my-wrapper hostname&#39;, then GLIBC would run the test above as<br>
-+follows:<br>
-+<br>
-+=C2=A0 =C2=A0 $ my-wrapper hostname \<br>
-+=C2=A0 =C2=A0 =C2=A0 $objdir/elf/ld-linux.so.3 --library-path $objdir \<b=
r>
-+=C2=A0 =C2=A0 =C2=A0 ./tst-foo arg1 arg2<br>
-+<br>
-+The &#39;my-wrapper&#39; command is responsible for executing the command=
<br>
-+given on the host system.<br>
-+<br>
-+Since tests are run in varying directories, the wrapper should either<br>
-+be in your command search path, or &#39;cross-test-wrapper&#39; should gi=
ve an<br>
-+absolute path for the wrapper.<br>
-+<br>
-+The wrapper must meet several requirements:<br>
-+<br>
-+- It must preserve the current directory.=C2=A0 As explained above, the<b=
r>
-+=C2=A0 build directory tree must be visible on both the build and host<br=
>
-+=C2=A0 systems, at the same path.=C2=A0 The test wrapper must ensure that=
 the<br>
-+=C2=A0 current directory it inherits is also inherited by the dynamic<br>
-+=C2=A0 linker (and thus the test program itself).<br>
-+<br>
-+- It must preserve environment variables&#39; values.=C2=A0 Many GLIBC te=
sts<br>
-+=C2=A0 set environment variables for test runs; in native testing, it<br>
-+=C2=A0 invokes programs like this:<br>
-+<br>
-+=C2=A0 =C2=A0 $ GCONV_PATH=3D$objdir/iconvdata \<br>
-+=C2=A0 =C2=A0 =C2=A0 $objdir/elf/ld-linux.so.3 --library-path $objdir \<b=
r>
-+=C2=A0 =C2=A0 =C2=A0 ./tst-foo arg1 arg2<br>
-+<br>
-+=C2=A0 With the cross-testing wrapper, that invocation becomes:<br>
-+<br>
-+=C2=A0 =C2=A0 $ GCONV_PATH=3D$objdir/iconvdata \<br>
-+=C2=A0 =C2=A0 =C2=A0 my-wrapper hostname \<br>
-+=C2=A0 =C2=A0 =C2=A0 $objdir/elf/ld-linux.so.3 --library-path $objdir \<b=
r>
-+=C2=A0 =C2=A0 =C2=A0 ./tst-foo arg1 arg2<br>
-+<br>
-+=C2=A0 Here, &#39;my-wrapper&#39; must ensure that the value it sees for<=
br>
-+=C2=A0 &#39;GCONV_PATH&#39; will be seen by the dynamic linker, and thus =
&#39;tst-foo&#39;<br>
-+=C2=A0 itself.=C2=A0 (The wrapper supplied with GLIBC simply preserves th=
e<br>
-+=C2=A0 values of *all* enviroment variables, with a fixed set of<br>
-+=C2=A0 exceptions.)<br>
-+<br>
-+=C2=A0 If your wrapper is a shell script, take care to correctly propagat=
e<br>
-+=C2=A0 environment variables whose values contain spaces and shell<br>
-+=C2=A0 metacharacters.<br>
-+<br>
-+- It must pass the command&#39;s arguments, unmodified.=C2=A0 The argumen=
ts<br>
-+=C2=A0 seen by the test program should be exactly those seen by the wrapp=
er<br>
-+=C2=A0 (after whatever arguments are given to the wrapper itself).=C2=A0 =
The<br>
-+=C2=A0 GLIBC test framework performs all needed shell word splitting and<=
br>
-+=C2=A0 expansion (wildcard expansion, parameter substitution, and so on)<=
br>
-+=C2=A0 before invoking the wrapper; further expansion may break the tests=
.<br>
-+<br>
-+<br>
-+The &#39;cross-test-ssh.sh&#39; script<br>
-+<br>
-+If you want to use &#39;ssh&#39; (or something sufficiently similar) to r=
un<br>
-+test programs on your host system, GLIBC includes a shell script,<br>
-+&#39;scripts/cross-test-ssh.sh&#39;, which you can use as your wrapper<br=
>
-+command.=C2=A0 This script takes care of setting the test command&#39;s c=
urrent<br>
-+directory, propagating environment variable values, and carrying<br>
-+command-line arguments, all across an &#39;ssh&#39; connection.=C2=A0 You=
 may even<br>
-+supply an alternative to &#39;ssh&#39; on the command line, if needed.<br=
>
-+<br>
-+For more details, pass &#39;cross-test-ssh.sh&#39; the &#39;--help&#39; o=
ption.<br>
-+<br>
-+<br>
-+The Cross-Compiling Locale Definition Command<br>
-+<br>
-+Some GLIBC tests rely on locales generated especially for the test<br>
-+process.=C2=A0 In a native configuration, these tests simply run the<br>
-+&#39;localedef&#39; command built by the normal GLIBC build process,<br>
-+&#39;locale/localedef&#39;, to process and install their locales.=C2=A0 H=
owever, in<br>
-+a cross-compiling configuration, this &#39;localedef&#39; is built for th=
e<br>
-+host system, not the build system, and since it requires quite a bit<br>
-+of memory to run (we have seen it fail on systems with 64MiB of<br>
-+memory), it may not be practical to run it on the host system.<br>
-+<br>
-+If set, GLIBC uses the &#39;cross-localedef&#39; Make variable as the com=
mand<br>
-+to run on the build system to process and install locales.=C2=A0 The<br>
-+localedef program built from the GLIBC &#39;localedef&#39; module is<br>
-+suitable.<br>
-+<br>
-+The value of &#39;cross-localedef&#39; may also include command-line argu=
ments<br>
-+to be passed to the program; if you are using GLIBC&#39;s &#39;localedef&=
#39;,<br>
-+you may include endianness and &#39;uint32_t&#39; alignment arguments her=
e.<br>
-+<br>
-+<br>
-+Example<br>
-+<br>
-+In developing GLIBC&#39;s cross-testing facility, we invoked &#39;make&#3=
9; with<br>
-+the following script:<br>
-+<br>
-+=C2=A0 =C2=A0 #!/bin/sh<br>
-+<br>
-+=C2=A0 =C2=A0 srcdir=3D...<br>
-+=C2=A0 =C2=A0 test_hostname=3D...<br>
-+=C2=A0 =C2=A0 localedefdir=3D...<br>
-+=C2=A0 =C2=A0 cross_gxx=3D...-g++<br>
-+<br>
-+=C2=A0 =C2=A0 wrapper=3D&quot;$srcdir/scripts/cross-test-ssh.sh $test_hos=
tname&quot;<br>
-+=C2=A0 =C2=A0 localedef=3D&quot;$localedefdir/localedef --little-endian -=
-uint32-align=3D4&quot;<br>
-+<br>
-+=C2=A0 =C2=A0 make cross-test-wrapper=3D&quot;$wrapper&quot; \<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cross-localedef=3D&quot;$localedef&quot=
; \<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0CXX=3D&quot;$cross_gxx&quot; \<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;$@&quot;<br>
-+<br>
-+<br>
-+Other Cross-Testing Concerns<br>
-+<br>
-+Here are notes on some other issues which you may encounter in running<br=
>
-+the GLIBC tests in a cross-compiling environment:<br>
-+<br>
-+- Some tests require a C++ cross-compiler; you should set the &#39;CXX&#3=
9;<br>
-+=C2=A0 Make variable to the name of an appropriate cross-compiler.<br>
-+<br>
-+- Some tests require access to libstdc++.so.6 and libgcc_s.so.1; we<br>
-+=C2=A0 simply place copies of these libraries in the top GLIBC build<br>
-+=C2=A0 directory.<br>
diff --git a/meta/recipes-core/glibc/<a href=3D"http://glibc_2.44.bb" rel=
=3D"noreferrer" target=3D"_blank">glibc_2.44.bb</a> b/meta/recipes-core/gli=
bc/<a href=3D"http://glibc_2.44.bb" rel=3D"noreferrer" target=3D"_blank">gl=
ibc_2.44.bb</a><br>
index d01bc8d9251..ee0a38ba26e 100644<br>
--- a/meta/recipes-core/glibc/<a href=3D"http://glibc_2.44.bb" rel=3D"noref=
errer" target=3D"_blank">glibc_2.44.bb</a><br>
+++ b/meta/recipes-core/glibc/<a href=3D"http://glibc_2.44.bb" rel=3D"noref=
errer" target=3D"_blank">glibc_2.44.bb</a><br>
@@ -47,7 +47,6 @@ SRC_URI =3D=C2=A0 &quot;${GLIBC_GIT_URI};branch=3D${SRCBR=
ANCH};name=3Dglibc \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ${NATIVESDKFIXES} \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0008-yes-within-the-path-s=
ets-wrong-config-variables.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0009-eglibc-Cross-building=
-and-testing-instructions.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0011-eglibc-Resolve-__fpsc=
r_values-on-SH4.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0012-eglibc-Forward-port-c=
ross-locale-generation-support.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0013-localedef-add-to-arch=
ive-uses-a-hard-coded-locale-pa.patch \<br>
</blockquote></div>

--0000000000009ba6bb0662b0bf0d--
