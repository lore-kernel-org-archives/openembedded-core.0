Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2873.1797360974294373834
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 10:56:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=q6tqcRJ4;
 spf=pass (domain: gmail.com, ip: 74.125.224.42, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67dabd38cdfso1160207d50.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:56:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797360973; cv=none;
        d=google.com; s=arc-20260327;
        b=EFUxP4TAQCmSa/ucx/weThji9WcFVPMoYMUkA8wJyPWc6dV1GXoyh64bK5E22woa96
         gN2EAFiVohKCpvIW40kjsLXRzm7J5/198jS6QLF2Q8ItRW0c/vn9U6q3JoZJuIvILgOW
         hgjY/NBvWCpDn5d4lQ1+fgvEGp5112nqjXzbp2X6l5RMuu8Jnkidcjy12LlDg8a7I4zP
         n+rnHWOb3V+lbrsJuzL383mn9mQ0XSvKGeDUtlBmAgbdBDVp8HwTV4YyFCVRtvhzpUm9
         1uyAAKI/OakozBiY4/n0WfMHFh+c6LfFuZp5808T7J8DqEWqz8k072Tqci0/6vEENhD6
         dAkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mUSLlE9wtKijzcdXA6bJtF0XjBdpJEeKqRGjOUonh/o=;
        fh=A70T00D8FJSYieM0kb4cL/ZwKD9oh+DDCqRW0XG/0No=;
        b=Ohoqqi1vlJ9jh4wrrVth9YI8GHk+s5XLnNdI27vUXC2hGXwKDCl021INrOxkyk0XtK
         p/2fo4sunPinKJb7AVcZ+UOdNiVVtiEv6pz+21cycUhLDX0Z94Am7oHZORrmW69l4YL3
         HbxZ7iUnSE3pspD9T5L994kFe7xio7q+TmoJP9SbgvqflAjbfvBsPTL33fn6V3BWH0/Z
         /hlouh1eBammxBaGGoSpxdJLorP+VPZYA+U0Xle7PjoXw5up+XGhh4bali1Z1HejVLq+
         Fg5B6PVWU06aQ6RvQfabscZRGZvyEU1ljtg/hOqZEFFq/UOcZbPyL5zSOxFHCHUo2s6h
         2ucw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360973; x=1797965773; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUSLlE9wtKijzcdXA6bJtF0XjBdpJEeKqRGjOUonh/o=;
        b=q6tqcRJ4GR5h4JXsGZkH+64xL29JGB42yBeFX4l01MmU9I8eNAUbEbmfhY7LaxdnRg
         gR2Hi4fl5689ESOIH6qBD/wBnDblZOaxPHiHjZSxGFEwPCSWsp1OBXW1TMW5zzRQeLSB
         dX74d1eubz+Wl6Wq10vPmpkRT5r7a2p2XLYojd7v/93gx5lzCgvxogm6qj5yQNdtxc5Y
         /58PhwvZLSNay7e9vOZV24FdPPxiGuUW8JreFvdnRKYwY4XA0g5ou+EPMmMdwaNkwKBy
         Ge2F8cVo+ARTqhmpID3K8e59nLVicIlD3X9FjHh9eIXfXgtaJV0OamhF1txIUuxBng/i
         rVMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360973; x=1797965773;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mUSLlE9wtKijzcdXA6bJtF0XjBdpJEeKqRGjOUonh/o=;
        b=aG3NbhjaAuBQIpp+yyIILRodG3jLgtxy+5C6uuwDUFGD4uG3QyDQedR6vUW7pAiE69
         D9Ab+SQR8vnKRXWHKMy5Kx17Yw9zZYpSNOYTSDOC3aZyYp58Eu1SEnXPkw8bq+VjwTv8
         +/NqHD8vlvEQyr8sfy5jTdArR4CK6YBLAVf51nbuGf3ZxcPGNhMTLGhCH2uQ6Upw8FAm
         E1nZpS3dFYlOKbEAOR3oY2eqD6dJG8T2XKurrI4iTb+gQrWWTUPbHMR+TNXjWezJbSpm
         6HIiXCkBxn2UF6D3tPdN989s1V0I0OsgOpjnKW0OEMeC5uh7MKChH5dSD4eaGpIeKnh7
         XWtQ==
X-Gm-Message-State: AB4q+uH51mAOmIigcfA8tmlAxdbZ7fWrrUVsL9PHAh+Q/nNA6GRw/bLx
	It5q6HVAxilKY+D6ynDvmNsWUDr+1E/8TmkVMrVf3yBtHsHiXsQeT0Dj0xAroP/Ww9Ok+vG2w7L
	0jTiZtSlCCVHDzF5WJpvK6nzWAGSV+wI=
X-Gm-Gg: AZFdTZeZOO/vmZGdUgZjEbC+CHq0tCECVVr+0+55d/hRwG+hyrnCH/snFoHv8tus4L9
	d8ooXAJFtFdcUpe1lSXq4bj97ZNmfKQTgnGkJNGEjvdlpWHSBEFWMHyghixXpBSTidHe2xQV2UV
	0YDsxpWR/VHMp9qBoE8+MRhyAgGDa9XlCorvUaIH/IVHL1hqHud4+qV/Oqae4uleenvGyQzx/W6
	Tkqh0U6iiBe6wE9OMdM9r3FqCLLn9xqlfmoc/bV7iEV+zcz6XNV1dEfJ83GkVWDJCnHkIDoPT8d
	xouIMSEPSZKZ3EJg0/cAa3He9MtTpCQ2V2hIc1Wik+WPduiZqvK5biWSdHe/oDJt93B/6XiYXEU
	oMcAnGvXgbzTZnemZAB/PfTxU/o/uQD0Y5bFeDJIYx+RsqN20BqU7La3KXG0INkpLaW7UtdTydJ
	A8ySAteFoY60arAXCaoJ0zp9GDtqXlq731yqTb95UXn0Vx75VDAubQguQVZR0IjRPKfyAB84GJT
	R61mZA0saiNG/znJHqdlxZGHedRsFkuV8EZN9fjwzPr2MOcU8Ln9kW9fFWo1Gvfl3qkGPoI4OJz
	h76uZZopJEObLIMG+ol+TifTqP9f/fSKWVRRJWHRwsU3rKk/XXv0CiBBECuGaqZZiPVeTQXMTnh
	wLTWlI3yJFw==
X-Received: by 2002:a05:690e:1486:b0:679:a183:27f2 with SMTP id
 956f58d0204a3-680a3dc474dmr20390d50.7.1797360973294; Tue, 15 Dec 2026
 10:56:13 -0800 (PST)
MIME-Version: 1.0
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech> <20261214124919.96271-16-jaipaul.cheernam@est.tech>
In-Reply-To: <20261214124919.96271-16-jaipaul.cheernam@est.tech>
From: Khem Raj <raj.khem@gmail.com>
Date: Tue, 15 Dec 2026 10:55:45 -0800
X-Gm-Features: Aa3M54o-kkelyovhv-Gn3rClf-5ASDwhV00KzJl60_-Kh081NpEUKZcVcNJVa_w
Message-ID: <CAMKF1sp=H45PfE_bZ9pNRBgnjdU0p+xPvXbP4O24y5evgWqFOQ@mail.gmail.com>
Subject: Re: [PATCH 15/29] glibc: drop 0010-eglibc-Help-bootstrap-cross-toolchain.patch
To: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000058b2b60662b0b6f1"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 18:56:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252938

--00000000000058b2b60662b0b6f1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for cleaning this cruft.

On Mon, Dec 14, 2026 at 4:50=E2=80=AFAM Jaipaul Cheernam <jaipaul.cheernam@=
est.tech>
wrote:

> The patch was ported from eglibc to install glibc headers, with a
> placeholder gnu/stubs.h, before glibc itself is built, which
> glibc-initial needed when bootstrapping the cross toolchain.
> It only takes effect with install-bootstrap-headers=3Dyes,
> and nothing has set that since glibc-initial was removed [1].
>
> Tested on qemux86-64: glibc built with and without the patch installs
> the same headers, including gnu/stubs.h
>
> [1]
> https://git.openembedded.org/openembedded-core/commit/?id=3Dc5df105e7583e=
43da9b682f739bebaf873dcd2f4
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---
>  ...glibc-Help-bootstrap-cross-toolchain.patch | 97 -------------------
>  meta/recipes-core/glibc/glibc_2.44.bb         |  1 -
>  2 files changed, 98 deletions(-)
>  delete mode 100644
> meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap-cross-toolchain.=
patch
>
> diff --git
> a/meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap-cross-toolchai=
n.patch
> b/meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap-cross-toolchai=
n.patch
> deleted file mode 100644
> index b7291e39fd5..00000000000
> ---
> a/meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap-cross-toolchai=
n.patch
> +++ /dev/null
> @@ -1,97 +0,0 @@
> -From 7993f4c21523e089a403c8ccf68d4b04f15dfb73 Mon Sep 17 00:00:00 2001
> -From: Khem Raj <raj.khem@gmail.com>
> -Date: Wed, 18 Mar 2015 00:49:28 +0000
> -Subject: [PATCH] eglibc: Help bootstrap cross toolchain
> -
> -Taken from EGLIBC, r1484 + r1525
> -
> -        2007-02-20  Jim Blandy  <jimb@codesourcery.com>
> -
> -                * Makefile (install-headers): Preserve old behavior:
> depend on
> -                $(inst_includedir)/gnu/stubs.h only if
> install-bootstrap-headers
> -                is set; otherwise, place gnu/stubs.h on the
> 'install-others' list.
> -
> -        2007-02-16  Jim Blandy  <jimb@codesourcery.com>
> -
> -                * Makefile: Amend make install-headers to install
> everything
> -                necessary for building a cross-compiler.  Install
> gnu/stubs.h as
> -                part of 'install-headers', not 'install-others'.
> -                If install-bootstrap-headers is 'yes', install a dummy
> copy of
> -                gnu/stubs.h, instead of computing the real thing.
> -                * include/stubs-bootstrap.h: New file.
> -
> -Upstream-Status: Pending
> -Signed-off-by: Khem Raj <raj.khem@gmail.com>
> ----
> - Makefile                  | 22 +++++++++++++++++++++-
> - include/stubs-bootstrap.h | 12 ++++++++++++
> - 2 files changed, 33 insertions(+), 1 deletion(-)
> - create mode 100644 include/stubs-bootstrap.h
> -
> -diff --git a/Makefile b/Makefile
> -index a6aabca691..9054e21df6 100644
> ---- a/Makefile
> -+++ b/Makefile
> -@@ -76,9 +76,18 @@ subdir-dirs =3D include
> - vpath %.h $(subdir-dirs)
> -
> - # What to install.
> --install-others =3D $(inst_includedir)/gnu/stubs.h
> - install-bin-script =3D
> -
> -+# If we're bootstrapping, install a dummy gnu/stubs.h along with the
> -+# other headers, so 'make install-headers' produces a useable include
> -+# tree.  Otherwise, install gnu/stubs.h later, after the rest of the
> -+# build is done.
> -+ifeq ($(install-bootstrap-headers),yes)
> -+install-headers: $(inst_includedir)/gnu/stubs.h
> -+else
> -+install-others =3D $(inst_includedir)/gnu/stubs.h
> -+endif
> -+
> - ifeq (yes,$(build-shared))
> - headers +=3D gnu/lib-names.h
> - endif
> -@@ -425,6 +434,16 @@ others: $(common-objpfx)testrun.sh
> $(common-objpfx)debugglibc.sh
> -
> - subdir-stubs :=3D $(foreach dir,$(subdirs),$(common-objpfx)$(dir)/stubs=
)
> -
> -+# gnu/stubs.h depends (via the subdir 'stubs' targets) on all the .o
> -+# files in EGLIBC.  For bootstrapping a GCC/EGLIBC pair, an empty
> -+# gnu/stubs.h is good enough.
> -+ifeq ($(install-bootstrap-headers),yes)
> -+$(inst_includedir)/gnu/stubs.h: include/stubs-bootstrap.h $(+force)
> -+      $(make-target-directory)
> -+      $(INSTALL_DATA) $< $@
> -+
> -+installed-stubs =3D
> -+else
> - ifndef abi-variants
> - installed-stubs =3D $(inst_includedir)/gnu/stubs.h
> - else
> -@@ -451,6 +470,7 @@ $(inst_includedir)/gnu/stubs.h: $(+force)
> -
> - install-others-nosubdir: $(installed-stubs)
> - endif
> -+endif
> -
> -
> - # Since stubs.h is never needed when building the library, we simplify
> the
> -diff --git a/include/stubs-bootstrap.h b/include/stubs-bootstrap.h
> -new file mode 100644
> -index 0000000000..1d2b669aff
> ---- /dev/null
> -+++ b/include/stubs-bootstrap.h
> -@@ -0,0 +1,12 @@
> -+/* Placeholder stubs.h file for bootstrapping.
> -+
> -+   When bootstrapping a GCC/EGLIBC pair, GCC requires that the EGLIBC
> -+   headers be installed, but we can't fully build EGLIBC without that
> -+   GCC.  So we run the command:
> -+
> -+      make install-headers install-bootstrap-headers=3Dyes
> -+
> -+   to install the headers GCC needs, but avoid building certain
> -+   difficult headers.  The <gnu/stubs.h> header depends, via the
> -+   EGLIBC subdir 'stubs' make targets, on every .o file in EGLIBC, but
> -+   an empty stubs.h like this will do fine for GCC.  */
> diff --git a/meta/recipes-core/glibc/glibc_2.44.bb
> b/meta/recipes-core/glibc/glibc_2.44.bb
> index 6b2494a944d..d01bc8d9251 100644
> --- a/meta/recipes-core/glibc/glibc_2.44.bb
> +++ b/meta/recipes-core/glibc/glibc_2.44.bb
> @@ -48,7 +48,6 @@ SRC_URI =3D
> "${GLIBC_GIT_URI};branch=3D${SRCBRANCH};name=3Dglibc \
>             ${NATIVESDKFIXES} \
>
> file://0008-yes-within-the-path-sets-wrong-config-variables.patch \
>
> file://0009-eglibc-Cross-building-and-testing-instructions.patch \
> -           file://0010-eglibc-Help-bootstrap-cross-toolchain.patch \
>             file://0011-eglibc-Resolve-__fpscr_values-on-SH4.patch \
>
> file://0012-eglibc-Forward-port-cross-locale-generation-support.patch \
>
> file://0013-localedef-add-to-archive-uses-a-hard-coded-locale-pa.patch \
>

--00000000000058b2b60662b0b6f1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks for cleaning this cruft.</div><br><div class=3D"gma=
il_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mo=
n, Dec 14, 2026 at 4:50=E2=80=AFAM Jaipaul Cheernam &lt;jaipaul.cheernam@es=
t.tech&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex=
">The patch was ported from eglibc to install glibc headers, with a<br>
placeholder gnu/stubs.h, before glibc itself is built, which<br>
glibc-initial needed when bootstrapping the cross toolchain.<br>
It only takes effect with install-bootstrap-headers=3Dyes,<br>
and nothing has set that since glibc-initial was removed [1].<br>
<br>
Tested on qemux86-64: glibc built with and without the patch installs<br>
the same headers, including gnu/stubs.h<br>
<br>
[1] <a href=3D"https://git.openembedded.org/openembedded-core/commit/?id=3D=
c5df105e7583e43da9b682f739bebaf873dcd2f4" rel=3D"noreferrer" target=3D"_bla=
nk">https://git.openembedded.org/openembedded-core/commit/?id=3Dc5df105e758=
3e43da9b682f739bebaf873dcd2f4</a><br>
<br>
Signed-off-by: Jaipaul Cheernam &lt;jaipaul.cheernam@est.tech&gt;<br>
---<br>
=C2=A0...glibc-Help-bootstrap-cross-toolchain.patch | 97 ------------------=
-<br>
=C2=A0meta/recipes-core/glibc/<a href=3D"http://glibc_2.44.bb" rel=3D"noref=
errer" target=3D"_blank">glibc_2.44.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 1 -<br>
=C2=A02 files changed, 98 deletions(-)<br>
=C2=A0delete mode 100644 meta/recipes-core/glibc/glibc/0010-eglibc-Help-boo=
tstrap-cross-toolchain.patch<br>
<br>
diff --git a/meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap-cross=
-toolchain.patch b/meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap=
-cross-toolchain.patch<br>
deleted file mode 100644<br>
index b7291e39fd5..00000000000<br>
--- a/meta/recipes-core/glibc/glibc/0010-eglibc-Help-bootstrap-cross-toolch=
ain.patch<br>
+++ /dev/null<br>
@@ -1,97 +0,0 @@<br>
-From 7993f4c21523e089a403c8ccf68d4b04f15dfb73 Mon Sep 17 00:00:00 2001<br>
-From: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=3D"_blank"=
>raj.khem@gmail.com</a>&gt;<br>
-Date: Wed, 18 Mar 2015 00:49:28 +0000<br>
-Subject: [PATCH] eglibc: Help bootstrap cross toolchain<br>
-<br>
-Taken from EGLIBC, r1484 + r1525<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 2007-02-20=C2=A0 Jim Blandy=C2=A0 &lt;<a href=
=3D"mailto:jimb@codesourcery.com" target=3D"_blank">jimb@codesourcery.com</=
a>&gt;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Makefile (instal=
l-headers): Preserve old behavior: depend on<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $(inst_includedir)=
/gnu/stubs.h only if install-bootstrap-headers<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 is set; otherwise,=
 place gnu/stubs.h on the &#39;install-others&#39; list.<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 2007-02-16=C2=A0 Jim Blandy=C2=A0 &lt;<a href=
=3D"mailto:jimb@codesourcery.com" target=3D"_blank">jimb@codesourcery.com</=
a>&gt;<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * Makefile: Amend =
make install-headers to install everything<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 necessary for buil=
ding a cross-compiler.=C2=A0 Install gnu/stubs.h as<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 part of &#39;insta=
ll-headers&#39;, not &#39;install-others&#39;.<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 If install-bootstr=
ap-headers is &#39;yes&#39;, install a dummy copy of<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 gnu/stubs.h, inste=
ad of computing the real thing.<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * include/stubs-bo=
otstrap.h: New file.<br>
-<br>
-Upstream-Status: Pending<br>
-Signed-off-by: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=
=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
----<br>
- Makefile=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | =
22 +++++++++++++++++++++-<br>
- include/stubs-bootstrap.h | 12 ++++++++++++<br>
- 2 files changed, 33 insertions(+), 1 deletion(-)<br>
- create mode 100644 include/stubs-bootstrap.h<br>
-<br>
-diff --git a/Makefile b/Makefile<br>
-index a6aabca691..9054e21df6 100644<br>
---- a/Makefile<br>
-+++ b/Makefile<br>
-@@ -76,9 +76,18 @@ subdir-dirs =3D include<br>
- vpath %.h $(subdir-dirs)<br>
- <br>
- # What to install.<br>
--install-others =3D $(inst_includedir)/gnu/stubs.h<br>
- install-bin-script =3D<br>
- <br>
-+# If we&#39;re bootstrapping, install a dummy gnu/stubs.h along with the<=
br>
-+# other headers, so &#39;make install-headers&#39; produces a useable inc=
lude<br>
-+# tree.=C2=A0 Otherwise, install gnu/stubs.h later, after the rest of the=
<br>
-+# build is done.<br>
-+ifeq ($(install-bootstrap-headers),yes)<br>
-+install-headers: $(inst_includedir)/gnu/stubs.h<br>
-+else<br>
-+install-others =3D $(inst_includedir)/gnu/stubs.h<br>
-+endif<br>
-+<br>
- ifeq (yes,$(build-shared))<br>
- headers +=3D gnu/lib-names.h<br>
- endif<br>
-@@ -425,6 +434,16 @@ others: $(common-objpfx)testrun.sh $(common-objpfx)de=
bugglibc.sh<br>
- <br>
- subdir-stubs :=3D $(foreach dir,$(subdirs),$(common-objpfx)$(dir)/stubs)<=
br>
- <br>
-+# gnu/stubs.h depends (via the subdir &#39;stubs&#39; targets) on all the=
 .o<br>
-+# files in EGLIBC.=C2=A0 For bootstrapping a GCC/EGLIBC pair, an empty<br=
>
-+# gnu/stubs.h is good enough.<br>
-+ifeq ($(install-bootstrap-headers),yes)<br>
-+$(inst_includedir)/gnu/stubs.h: include/stubs-bootstrap.h $(+force)<br>
-+=C2=A0 =C2=A0 =C2=A0 $(make-target-directory)<br>
-+=C2=A0 =C2=A0 =C2=A0 $(INSTALL_DATA) $&lt; $@<br>
-+<br>
-+installed-stubs =3D<br>
-+else<br>
- ifndef abi-variants<br>
- installed-stubs =3D $(inst_includedir)/gnu/stubs.h<br>
- else<br>
-@@ -451,6 +470,7 @@ $(inst_includedir)/gnu/stubs.h: $(+force)<br>
- <br>
- install-others-nosubdir: $(installed-stubs)<br>
- endif<br>
-+endif<br>
- <br>
- <br>
- # Since stubs.h is never needed when building the library, we simplify th=
e<br>
-diff --git a/include/stubs-bootstrap.h b/include/stubs-bootstrap.h<br>
-new file mode 100644<br>
-index 0000000000..1d2b669aff<br>
---- /dev/null<br>
-+++ b/include/stubs-bootstrap.h<br>
-@@ -0,0 +1,12 @@<br>
-+/* Placeholder stubs.h file for bootstrapping.<br>
-+<br>
-+=C2=A0 =C2=A0When bootstrapping a GCC/EGLIBC pair, GCC requires that the =
EGLIBC<br>
-+=C2=A0 =C2=A0headers be installed, but we can&#39;t fully build EGLIBC wi=
thout that<br>
-+=C2=A0 =C2=A0GCC.=C2=A0 So we run the command:<br>
-+<br>
-+=C2=A0 =C2=A0 =C2=A0 make install-headers install-bootstrap-headers=3Dyes=
<br>
-+<br>
-+=C2=A0 =C2=A0to install the headers GCC needs, but avoid building certain=
<br>
-+=C2=A0 =C2=A0difficult headers.=C2=A0 The &lt;gnu/stubs.h&gt; header depe=
nds, via the<br>
-+=C2=A0 =C2=A0EGLIBC subdir &#39;stubs&#39; make targets, on every .o file=
 in EGLIBC, but<br>
-+=C2=A0 =C2=A0an empty stubs.h like this will do fine for GCC.=C2=A0 */<br=
>
diff --git a/meta/recipes-core/glibc/<a href=3D"http://glibc_2.44.bb" rel=
=3D"noreferrer" target=3D"_blank">glibc_2.44.bb</a> b/meta/recipes-core/gli=
bc/<a href=3D"http://glibc_2.44.bb" rel=3D"noreferrer" target=3D"_blank">gl=
ibc_2.44.bb</a><br>
index 6b2494a944d..d01bc8d9251 100644<br>
--- a/meta/recipes-core/glibc/<a href=3D"http://glibc_2.44.bb" rel=3D"noref=
errer" target=3D"_blank">glibc_2.44.bb</a><br>
+++ b/meta/recipes-core/glibc/<a href=3D"http://glibc_2.44.bb" rel=3D"noref=
errer" target=3D"_blank">glibc_2.44.bb</a><br>
@@ -48,7 +48,6 @@ SRC_URI =3D=C2=A0 &quot;${GLIBC_GIT_URI};branch=3D${SRCBR=
ANCH};name=3Dglibc \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ${NATIVESDKFIXES} \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0008-yes-within-the-path-s=
ets-wrong-config-variables.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0009-eglibc-Cross-building=
-and-testing-instructions.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0010-eglibc-Help-bootstrap=
-cross-toolchain.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0011-eglibc-Resolve-__fpsc=
r_values-on-SH4.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0012-eglibc-Forward-port-c=
ross-locale-generation-support.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0013-localedef-add-to-arch=
ive-uses-a-hard-coded-locale-pa.patch \<br>
</blockquote></div>

--00000000000058b2b60662b0b6f1--
