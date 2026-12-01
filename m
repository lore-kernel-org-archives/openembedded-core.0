Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9488.1796127987048075537
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:26:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=I6y5rZHI;
 spf=pass (domain: gmail.com, ip: 209.85.219.49, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92100b756b0so89383386d6.3
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 04:26:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127986; cv=none;
        d=google.com; s=arc-20260327;
        b=Jl+LuXP8bRvIR+8Bz57Tnfjf88NpUV1DLZOUPdmjuoVoF8uHedx7tRJOySgSS+Ye4o
         7sLo3i2+UZ4YwxCVniU90L8jRzsv/2D1SgDqf8Slep9/2yP+F+G7jhc1dJflXO6b04EN
         G8ngv55CRl6UnNXXGLd/EqtyLaUJyYAiBM9GjUvZgja78kgWz/bLJZAgaud6wRLvgFQR
         D7rrFCMWw+0zJBCqDMOtf0cWaF6IxMbTQsdK/9avXnV2+aowCt3W38+QNg/TjxqOGP+5
         6dWzIOp+yWiOCQJlpUtEIAHbH3osYfddYWm1k79kW8iv56CUOVAI8RNYdaJpSGFu7QSr
         imDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9vPKzNWI5PdwBgR3qaOsOfyCBRBJFNlzeatzN+eG8ig=;
        fh=Ab5QchtAs08eZNSFiBl6MfJNprT6k/vVQ8w3IX57Q1U=;
        b=KVkheofKavsAVX7KL6bJFYYbOmwzgEGfFZ29m7w4r3mG2nk6ZY8k60UhtZ2wDgpc8I
         j1lgRJs5zDffYGJCbc/GIVOkOSdYSk8EtQV07d40K74IxPRnN5t7zKahR9ZX012RjKRs
         q3k8VCN1/HM5gkZSghII56NoW+lr5uJx97Wi2UFuHpRLOSLuiwsF+YbpyL5kntEzTL2Y
         7e7CGtXMwfQ8W/b+2YN3LUh7Zav/NWQBIJeom1KVoLAjwliGPn8tyMlr4ilCBO4LlJaB
         D4wX2BV5jRMgR1jxqIWfTnUQHLf9qN1RSFvWUyVdppuhD+YQjw+yqgHf0dpcN5tr9sNX
         ydwQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796127986; x=1796732786; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vPKzNWI5PdwBgR3qaOsOfyCBRBJFNlzeatzN+eG8ig=;
        b=I6y5rZHIWtctcm3Y4xrkMDmI0XjXhamN7Nn5X03Pj8Cc8RkkPUL4Rfqawaozb6C/8F
         eWUqrTRPOz+ImF5gAJ7ZKNd2BFiF6VdIei2TgJjBQ2JUSjhTm8PwVQohFGesffOre9e3
         y7lE09xw04GUfdEV+PYxV3JsVXeI1QDYChgnL71SKbkfibBCSdODun3eF+Jvti0RVPC2
         Q3tMRsAly/DARgbOp0z8NQW9Tebqk1+fYgNMjpXFwpGPiVFruToFKTvOKmHcpte4INvn
         DIV9+Cj57TDVJPXkQE8RadfTwBtOPQ1rZh8/9HzbKlDvElwprXT+QMaDG9CNlyLLsLwN
         RQKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127986; x=1796732786;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9vPKzNWI5PdwBgR3qaOsOfyCBRBJFNlzeatzN+eG8ig=;
        b=SV1QDoRc2WMe+yXqrCaJTQPUvYKAVkhyqbYFShfWnYI9VofXlgn1UE7yhsVlIE+0w0
         Ps6PC3fhdkdIZM8tTY55EEwaDYoaw9hqgML6/tebZx0XKkr4CPtvlQll09JD41djODK0
         3/dDMlfH0UD56txs8uzCZsdMdgmh5xMyVO3/KG5dtDK1vCwmtTbOU/VZkhSGSGxAjfi2
         fwyng93hSmkmzHslY++05fjV3EoT6x6UgwUeFlJNc/U/xzds8MXSi+Bi8Rz+x4Sbyw1S
         yTfI1kRB2/6ZxBQNkaBnhpNRuFUyjQmB6D+FcY6wQkIhqCWUlGIev/yhjLEcfoIAz9Jv
         VBXQ==
X-Gm-Message-State: APuU4Z8SkFQL3uikNr3UXJctEx86T3v0noY95Gs5KkzMDcgtZeKeAsKh
	BkIMCbzIQZ7L5UUS/uAXzQDmpRbMY0aQAaZcExppeaZP8JY4ABrnGlhJ0BEEboLL+vPDU0eQbMU
	bmFUo1ftQgYjXAOAwvOPIn9GnS+ALBIx/FQ==
X-Gm-Gg: AZFdTZfrMufnAqQ3CgG31+YcT+bXZcJzz6WZ2hdUPPEs5tW9mXurmxhMhRsoHeuLw6h
	WmNRuC+IUkA715+Gg88uKVNy9ZkMjgWVpmABUYizEYrOGhMEp1F3SQ8pTlL8muSTPsLriCo+DQk
	HjmlRJpTPwXAaKVVNTJ0HrHAxbze3zPEQJA2xR9Sdd/IWmCkqew0ySnVUWpRDB6Vqg0zctknb24
	FwqZyIZb6Rhtk4sIyS6Vwpo7rNZPFffd8NKowN/9xIpF7yTG+54iO4b3r7lJ7fTSKDFlVWrv7wu
	J+5dZ2+hY1h/fsvSuY492KGP27x1rR5Ccszgl3Newhf9YDFtTb4E3S7nT/y4pC5B3OPVFmb5G4+
	ZAuMRufvozjnnS7B3r5HXFonhcMa2N0p8qlZXqqfArmVGfIjBhZMY7augu/SgTuzb5VQFcoU=
X-Received: by 2002:a05:6214:5196:b0:921:199e:553f with SMTP id
 6a1803df08f44-92134969053mr695726066d6.1.1796127985466; Tue, 01 Dec 2026
 04:26:25 -0800 (PST)
MIME-Version: 1.0
References: <20261201121743.1889751-1-ross.burton@arm.com> <20261201121743.1889751-8-ross.burton@arm.com>
In-Reply-To: <20261201121743.1889751-8-ross.burton@arm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 1 Dec 2026 13:26:13 +0100
X-Gm-Features: Aa3M54o4uXS6kyeA6tgePn7rIBuKwij7oMtK52dYI9v5M85kmdg1iKpoZQIUNXc
Message-ID: <CANNYZj-ZrHJj6mMTqjO1qdDTY8DZXoJQVGb7v4w2XgmKFYJtJg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 8/8] zip: remove zip from oe-core
To: ross.burton@arm.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000008b8848066191a298"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:26:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251730

--0000000000008b8848066191a298
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I have to ask, what about unzip recipe? It's coming from the same
unmaintained source, and needs to be removed just as badly. Surely there
are maintained utilities nowadays that can extract a zip file?

Alex

On Tue, 1 Dec 2026 at 13:17, Ross Burton via openembedded-core <ross.burton=
=3D
arm.com@lists.openembedded.org> wrote:

> Info-Zip was last released in 2008 and is both entirely unmaintained and
> accumulating CVEs. There are now no users in oe-core, so the recipe can
> be removed to meta-oe for anyone who needs this recipe.
>
> Signed-off-by: Ross Burton <ross.burton@arm.com>
> ---
>  meta/conf/distro/include/maintainers.inc      |   1 -
>  ...e-dirent.h-for-closedir-opendir-APIs.patch |  45 ----
>  ...y-correct-function-signatures-and-de.patch | 134 ----------
>  ...LAGS-and-LDFLAGS-when-doing-link-tes.patch |  88 -------
>  .../0001-configure-use-correct-CPP.patch      |  47 ----
>  ...fix-a-buffer-overflow-detected-issue.patch |  38 ---
>  ...se-_Static_assert-to-do-correct-dete.patch |  96 -------
>  ...002-configure-support-PIC-code-build.patch |  34 ---
>  .../zip/zip-3.0/10-remove-build-date.patch    |  19 --
>  .../zip/zip-3.0/CVE-2018-13410.patch          |  24 --
>  .../zip/zip-3.0/CVE-2026-130335.patch         | 235 ------------------
>  .../zip/zip-3.0/fix-security-format.patch     |  42 ----
>  .../zipnote-crashes-with-segfault.patch       |  22 --
>  meta/recipes-extended/zip/zip_3.0.bb          |  55 ----
>  14 files changed, 880 deletions(-)
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/0001-configure-Include-dirent.h-for-clo=
sedir-opendir-APIs.patch
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/0001-configure-Specify-correct-function=
-signatures-and-de.patch
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/0001-configure-Use-CFLAGS-and-LDFLAGS-w=
hen-doing-link-tes.patch
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/0001-configure-use-correct-CPP.patch
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/0001-fileio.c-fix-a-buffer-overflow-det=
ected-issue.patch
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/0001-unix-configure-use-_Static_assert-=
to-do-correct-dete.patch
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/0002-configure-support-PIC-code-build.p=
atch
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/10-remove-build-date.patch
>  delete mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patc=
h
>  delete mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.pat=
ch
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/fix-security-format.patch
>  delete mode 100644
> meta/recipes-extended/zip/zip-3.0/zipnote-crashes-with-segfault.patch
>  delete mode 100644 meta/recipes-extended/zip/zip_3.0.bb
>
> diff --git a/meta/conf/distro/include/maintainers.inc
> b/meta/conf/distro/include/maintainers.inc
> index 62de04001e4..c694a6e0b95 100644
> --- a/meta/conf/distro/include/maintainers.inc
> +++ b/meta/conf/distro/include/maintainers.inc
> @@ -951,7 +951,6 @@ RECIPE_MAINTAINER:pn-xwayland =3D "Unassigned <
> unassigned@yoctoproject.org>"
>  RECIPE_MAINTAINER:pn-xwininfo =3D "Unassigned <unassigned@yoctoproject.o=
rg
> >"
>  RECIPE_MAINTAINER:pn-xxhash =3D "Unassigned <unassigned@yoctoproject.org=
>"
>  RECIPE_MAINTAINER:pn-xz =3D "Denys Dmytriyenko <denis@denix.org>"
> -RECIPE_MAINTAINER:pn-zip =3D "Denys Dmytriyenko <denis@denix.org>"
>  RECIPE_MAINTAINER:pn-zlib =3D "Denys Dmytriyenko <denis@denix.org>"
>  RECIPE_MAINTAINER:pn-zstd =3D "Unassigned <unassigned@yoctoproject.org>"
>
> diff --git
> a/meta/recipes-extended/zip/zip-3.0/0001-configure-Include-dirent.h-for-c=
losedir-opendir-APIs.patch
> b/meta/recipes-extended/zip/zip-3.0/0001-configure-Include-dirent.h-for-c=
losedir-opendir-APIs.patch
> deleted file mode 100644
> index 0d3af37ded2..00000000000
> ---
> a/meta/recipes-extended/zip/zip-3.0/0001-configure-Include-dirent.h-for-c=
losedir-opendir-APIs.patch
> +++ /dev/null
> @@ -1,45 +0,0 @@
> -From 9db2f8cdbbc0dfb359d3b4e5dfe48c18652ce531 Mon Sep 17 00:00:00 2001
> -From: Khem Raj <raj.khem@gmail.com>
> -Date: Wed, 8 May 2024 19:02:46 -0700
> -Subject: [PATCH] configure: Include dirent.h for closedir/opendir APIs
> -MIME-Version: 1.0
> -Content-Type: text/plain; charset=3DUTF-8
> -Content-Transfer-Encoding: 8bit
> -
> -GCC-14 is strict about function prototypes and since the
> -testcase tries to compile/link opendir/closedir functions
> -without including signatures, it fails to build the test
> -due to missing signatures which come from dirent.h
> -
> -Therefore include the needed system header and make it more
> -robust.
> -
> -Fixes
> -a.c:2:21: error: implicit declaration of function =E2=80=98closedir=E2=
=80=99
> [-Wimplicit-function-declaration]
> -    2 | int main() { return closedir(opendir(".")); }
> -      |                     ^~~~~~~~
> -a.c:2:30: error: implicit declaration of function =E2=80=98opendir=E2=80=
=99
> [-Wimplicit-function-declaration]
> -    2 | int main() { return closedir(opendir(".")); }
> -      |                              ^~~~~~~
> -
> -Upstream-Status: Inactive-Upstream
> -Signed-off-by: Khem Raj <raj.khem@gmail.com>
> ----
> - unix/configure | 1 +
> - 1 file changed, 1 insertion(+)
> -
> -diff --git a/unix/configure b/unix/configure
> -index f917086..1dd98c6 100644
> ---- a/unix/configure
> -+++ b/unix/configure
> -@@ -591,6 +591,7 @@ $CC $CFLAGS -c conftest.c >/dev/null 2>/dev/null
> -
> - echo Check for directory libraries
> - cat > conftest.c << _EOF_
> -+#include <dirent.h>
> - int main() { return closedir(opendir(".")); }
> - _EOF_
> -
> ---
> -2.45.0
> -
> diff --git
> a/meta/recipes-extended/zip/zip-3.0/0001-configure-Specify-correct-functi=
on-signatures-and-de.patch
> b/meta/recipes-extended/zip/zip-3.0/0001-configure-Specify-correct-functi=
on-signatures-and-de.patch
> deleted file mode 100644
> index a4f83826257..00000000000
> ---
> a/meta/recipes-extended/zip/zip-3.0/0001-configure-Specify-correct-functi=
on-signatures-and-de.patch
> +++ /dev/null
> @@ -1,134 +0,0 @@
> -From 8810f2643c9372a8083272dc1fc157427646d961 Mon Sep 17 00:00:00 2001
> -From: Khem Raj <raj.khem@gmail.com>
> -Date: Wed, 10 Aug 2022 17:16:23 -0700
> -Subject: [PATCH 1/2] configure: Specify correct function signatures and
> - declarations
> -
> -Include needed system headers in configure tests, this is needed because
> -newer compilers are getting stricter about the C99 specs and turning
> --Wimplicit-function-declaration into hard error e.g. clang-15+
> -
> -Upstream-Status: Inactive-Upstream
> -Signed-off-by: Khem Raj <raj.khem@gmail.com>
> ----
> - unix/configure | 79 +++++++++++++++++++++++++++++++++++++++++---------
> - 1 file changed, 66 insertions(+), 13 deletions(-)
> -
> -diff --git a/unix/configure b/unix/configure
> -index 1d9a9bb..f2b3d02 100644
> ---- a/unix/configure
> -+++ b/unix/configure
> -@@ -513,21 +513,70 @@ $CC $CFLAGS -c conftest.c >/dev/null 2>/dev/null
> - # Check for missing functions
> - # add NO_'function_name' to flags if missing
> -
> --for func in rmdir strchr strrchr rename mktemp mktime mkstemp
> --do
> --  echo Check for $func
> --  echo "int main(){ $func(); return 0; }" > conftest.c
> --  $CC $CFLAGS $LDFLAGS $BFLAG -o conftest conftest.c >/dev/null
> 2>/dev/null
> --  [ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_`echo $func | tr '[a-z]'
> '[A-Z]'`"
> --done
> -+echo Check for rmdir
> -+cat > conftest.c << _EOF_
> -+#include <unistd.h>
> -+int main(){ rmdir(NULL); return 0; }
> -+_EOF_
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> -+[ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_RMDIR"
> -+
> -+echo Check for strchr
> -+cat > conftest.c << _EOF_
> -+#include <string.h>
> -+int main(){ strchr(NULL,0); return 0; }
> -+_EOF_
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> -+[ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_STRCHR"
> -
> -+echo Check for strrchr
> -+cat > conftest.c << _EOF_
> -+#include <string.h>
> -+int main(){ strrchr(NULL,0); return 0; }
> -+_EOF_
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> -+[ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_STRRCHR"
> -+
> -+echo Check for rename
> -+cat > conftest.c << _EOF_
> -+#include <stdio.h>
> -+int main(){ rename(NULL,NULL); return 0; }
> -+_EOF_
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> -+[ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_RENAME"
> -+
> -+echo Check for mktemp
> -+cat > conftest.c << _EOF_
> -+#include <stdlib.h>
> -+int main(){ mktemp(NULL); return 0; }
> -+_EOF_
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> -+[ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_MKTEMP"
> -+
> -+echo Check for mktime
> -+cat > conftest.c << _EOF_
> -+#include <time.h>
> -+int main(){ mktime(NULL); return 0; }
> -+_EOF_
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> -+[ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_MKTIME"
> -+
> -+echo Check for mkstemp
> -+cat > conftest.c << _EOF_
> -+#include <stdlib.h>
> -+int main(){ return mkstemp(NULL); }
> -+_EOF_
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> -+[ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_MKSTEMP"
> -
> - echo Check for memset
> --echo "int main(){ char k; memset(&k,0,0); return 0; }" > conftest.c
> -+cat > conftest.c << _EOF_
> -+#include <string.h>
> -+int main(){ char k; memset(&k,0,0); return 0; }
> -+_EOF_
> - $CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> - [ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DZMEM"
> -
> --
> - echo Check for memmove
> - cat > conftest.c << _EOF_
> - #include <string.h>
> -@@ -548,7 +597,7 @@ $CC $CFLAGS $LDFLAGS -o conftest conftest.c
> >/dev/null 2>/dev/null
> - echo Check for errno declaration
> - cat > conftest.c << _EOF_
> - #include <errno.h>
> --main()
> -+int main()
> - {
> -   errno =3D 0;
> -   return 0;
> -@@ -625,14 +674,18 @@ CFLAGS=3D"${CFLAGS} ${OPT}"
> -
> - echo Check for valloc
> - cat > conftest.c << _EOF_
> --main()
> -+#include <stdlib.h>
> -+int main()
> - {
> - #ifdef MMAP
> --    valloc();
> -+    valloc(0);
> - #endif
> -+    return 0;
> - }
> - _EOF_
> --$CC ${CFLAGS} -c conftest.c > /dev/null 2>/dev/null
> -+#$CC ${CFLAGS} -c conftest.c > /dev/null 2>/dev/null
> -+$CC ${CFLAGS} -c conftest.c
> -+echo "=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D"
> - [ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_VALLOC"
> -
> -
> ---
> -2.37.1
> -
> diff --git
> a/meta/recipes-extended/zip/zip-3.0/0001-configure-Use-CFLAGS-and-LDFLAGS=
-when-doing-link-tes.patch
> b/meta/recipes-extended/zip/zip-3.0/0001-configure-Use-CFLAGS-and-LDFLAGS=
-when-doing-link-tes.patch
> deleted file mode 100644
> index 92d0d5db58f..00000000000
> ---
> a/meta/recipes-extended/zip/zip-3.0/0001-configure-Use-CFLAGS-and-LDFLAGS=
-when-doing-link-tes.patch
> +++ /dev/null
> @@ -1,88 +0,0 @@
> -From ab5df4826c4a532da78828b72a2751c899e27ef2 Mon Sep 17 00:00:00 2001
> -From: Khem Raj <raj.khem@gmail.com>
> -Date: Tue, 8 Mar 2022 22:31:21 -0800
> -Subject: [PATCH] configure: Use CFLAGS and LDFLAGS when doing link tests
> -
> -Some case link flags contain important flags which are required during
> -linking, link fails otherwise without them, which can result in
> -configure detection go wrong, ensure these flags are used along with CC
> -when tests involve linking
> -
> -Upstream-Status: Inactive-Upstream
> -Signed-off-by: Khem Raj <raj.khem@gmail.com>
> ----
> - unix/configure | 16 ++++++++--------
> - 1 file changed, 8 insertions(+), 8 deletions(-)
> -
> -diff --git a/unix/configure b/unix/configure
> -index 1bc698b..1d9a9bb 100644
> ---- a/unix/configure
> -+++ b/unix/configure
> -@@ -517,14 +517,14 @@ for func in rmdir strchr strrchr rename mktemp
> mktime mkstemp
> - do
> -   echo Check for $func
> -   echo "int main(){ $func(); return 0; }" > conftest.c
> --  $CC $BFLAG -o conftest conftest.c >/dev/null 2>/dev/null
> -+  $CC $CFLAGS $LDFLAGS $BFLAG -o conftest conftest.c >/dev/null
> 2>/dev/null
> -   [ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNO_`echo $func | tr '[a-z]'
> '[A-Z]'`"
> - done
> -
> -
> - echo Check for memset
> - echo "int main(){ char k; memset(&k,0,0); return 0; }" > conftest.c
> --$CC -o conftest conftest.c >/dev/null 2>/dev/null
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> - [ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DZMEM"
> -
> -
> -@@ -533,7 +533,7 @@ cat > conftest.c << _EOF_
> - #include <string.h>
> - int main() { int a; int b =3D 0; memmove( &a, &b, sizeof( a)); return a=
; }
> - _EOF_
> --$CC -o conftest conftest.c >/dev/null 2>/dev/null
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> - [ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNEED_MEMMOVE"
> -
> -
> -@@ -542,7 +542,7 @@ cat > conftest.c << _EOF_
> - #include <string.h>
> - int main() { strerror( 0); return 0; }
> - _EOF_
> --$CC -o conftest conftest.c >/dev/null 2>/dev/null
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> - [ $? -ne 0 ] && CFLAGS=3D"${CFLAGS} -DNEED_STRERROR"
> -
> - echo Check for errno declaration
> -@@ -563,7 +563,7 @@ cat > conftest.c << _EOF_
> - int main() { return closedir(opendir(".")); }
> - _EOF_
> -
> --$CC -o conftest conftest.c >/dev/null 2>/dev/null
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> - if [ $? -ne 0 ]; then
> -   OPT=3D""
> -   for lib in ndir dir ucb bsd BSD PW x dirent
> -@@ -583,9 +583,9 @@ fi
> -
> - echo Check for readlink
> - echo "int main(){ return readlink(); }" > conftest.c
> --$CC -o conftest conftest.c >/dev/null 2>/dev/null
> -+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
> - if [ $? -ne 0 ]; then
> --  $CC -o conftest conftest.c -lseq >/dev/null 2>/dev/null
> -+  $CC $CFLAGS $LDFLAGS -o conftest conftest.c -lseq >/dev/null
> 2>/dev/null
> -   [ $? -eq 0 ] && LFLAGS2=3D"${LFLAGS2} -lseq"
> - fi
> -
> -@@ -661,7 +661,7 @@ elif [ -f /xenix ]; then
> - elif uname -X >/dev/null 2>/dev/null; then
> - # SCO shared library check
> -   echo "int main() { return 0;}" > conftest.c
> --  $CC -o conftest conftest.c -lc_s -nointl >/dev/null 2> /dev/null
> -+  $CC $CFLAGS $LDFLAGS -o conftest conftest.c -lc_s -nointl >/dev/null
> 2> /dev/null
> -   [ $? -eq 0 ] && LFLAGS2=3D"-lc_s -nointl"
> - else
> -   SYSTEM=3D`uname -s 2>/dev/null` || SYSTEM=3D"unknown"
> ---
> -2.35.1
> -
> diff --git
> a/meta/recipes-extended/zip/zip-3.0/0001-configure-use-correct-CPP.patch
> b/meta/recipes-extended/zip/zip-3.0/0001-configure-use-correct-CPP.patch
> deleted file mode 100644
> index 02253f968c5..00000000000
> ---
> a/meta/recipes-extended/zip/zip-3.0/0001-configure-use-correct-CPP.patch
> +++ /dev/null
> @@ -1,47 +0,0 @@
> -From 7a2729ee7f5d9b9d4a0d9b83fe641a2ab03c4ee0 Mon Sep 17 00:00:00 2001
> -From: Joe Slater <joe.slater@windriver.com>
> -Date: Thu, 24 Feb 2022 17:36:59 -0800
> -Subject: [PATCH 1/2] configure: use correct CPP
> -
> -configure uses CPP to test that two assembler routines
> -can be built. Unfortunately, it will use /usr/bin/cpp
> -if it exists, invalidating the tests.  We use the $CC
> -passed to configure.
> -
> -Upstream-Status: Inappropriate [openembedded specific]
> -
> -Signed-off-by: Joe Slater <joe.slater@windriver.com>
> ----
> - unix/configure | 15 +++++++++------
> - 1 file changed, 9 insertions(+), 6 deletions(-)
> -
> -diff --git a/unix/configure b/unix/configure
> -index 73ba803..7e21070 100644
> ---- a/unix/configure
> -+++ b/unix/configure
> -@@ -220,13 +220,16 @@ fi
> - echo Check for the C preprocessor
> - # on SVR4, cc -E does not produce correct assembler files. Need /lib/cp=
p.
> - CPP=3D"${CC} -E"
> -+
> -+# We should not change CPP for yocto builds.
> -+#
> - # solaris as(1) needs -P, maybe others as well ?
> --[ -f /usr/ccs/lib/cpp ] && CPP=3D"/usr/ccs/lib/cpp -P"
> --[ -f /usr/lib/cpp ] && CPP=3D/usr/lib/cpp
> --[ -f /lib/cpp ] && CPP=3D/lib/cpp
> --[ -f /usr/bin/cpp ] && CPP=3D/usr/bin/cpp
> --[ -f /xenix ] && CPP=3D"${CC} -E"
> --[ -f /lynx.os ] && CPP=3D"${CC} -E"
> -+# [ -f /usr/ccs/lib/cpp ] && CPP=3D"/usr/ccs/lib/cpp -P"
> -+# [ -f /usr/lib/cpp ] && CPP=3D/usr/lib/cpp
> -+# [ -f /lib/cpp ] && CPP=3D/lib/cpp
> -+# [ -f /usr/bin/cpp ] && CPP=3D/usr/bin/cpp
> -+# [ -f /xenix ] && CPP=3D"${CC} -E"
> -+# [ -f /lynx.os ] && CPP=3D"${CC} -E"
> -
> - echo "#include <stdio.h>" > conftest.c
> - $CPP conftest.c >/dev/null 2>/dev/null || CPP=3D"${CC} -E"
> ---
> -2.24.1
> -
> diff --git
> a/meta/recipes-extended/zip/zip-3.0/0001-fileio.c-fix-a-buffer-overflow-d=
etected-issue.patch
> b/meta/recipes-extended/zip/zip-3.0/0001-fileio.c-fix-a-buffer-overflow-d=
etected-issue.patch
> deleted file mode 100644
> index d760dfcec5a..00000000000
> ---
> a/meta/recipes-extended/zip/zip-3.0/0001-fileio.c-fix-a-buffer-overflow-d=
etected-issue.patch
> +++ /dev/null
> @@ -1,38 +0,0 @@
> -From 23b4ed82bff20c737fe2e95d5b035e92a9522ca2 Mon Sep 17 00:00:00 2001
> -From: Ming Liu <liu.ming50@gmail.com>
> -Date: Thu, 15 May 2025 13:58:45 +0200
> -Subject: [PATCH] fileio.c: fix a buffer overflow detected issue
> -MIME-Version: 1.0
> -Content-Type: text/plain; charset=3DUTF-8
> -Content-Transfer-Encoding: 8bit
> -
> -Fix a following issue:
> -| *** buffer overflow detected ***: terminated
> -|
> -| zip error: Interrupted (aborting)
> -
> -Reference: https://bugzilla.redhat.com/show_bug.cgi?id=3D2165653
> -
> -Upstream-Status: Inactive-Upstream [the fix is from Redhat but not the
> official project]
> -
> -Signed-off-by: Ming Liu <liu.ming50@gmail.com>
> ----
> - fileio.c | 2 +-
> - 1 file changed, 1 insertion(+), 1 deletion(-)
> -
> -diff --git a/fileio.c b/fileio.c
> -index 1847e62..5a2959d 100644
> ---- a/fileio.c
> -+++ b/fileio.c
> -@@ -3502,7 +3502,7 @@ zwchar *local_to_wide_string(local_string)
> -   if ((wc_string =3D (wchar_t *)malloc((wsize + 1) * sizeof(wchar_t))) =
=3D=3D
> NULL) {
> -     ZIPERR(ZE_MEM, "local_to_wide_string");
> -   }
> --  wsize =3D mbstowcs(wc_string, local_string, strlen(local_string) + 1)=
;
> -+  wsize =3D mbstowcs(wc_string, local_string, wsize + 1);
> -   wc_string[wsize] =3D (wchar_t) 0;
> -
> -   /* in case wchar_t is not zwchar */
> ---
> -2.43.0
> -
> diff --git
> a/meta/recipes-extended/zip/zip-3.0/0001-unix-configure-use-_Static_asser=
t-to-do-correct-dete.patch
> b/meta/recipes-extended/zip/zip-3.0/0001-unix-configure-use-_Static_asser=
t-to-do-correct-dete.patch
> deleted file mode 100644
> index 106f246a7ce..00000000000
> ---
> a/meta/recipes-extended/zip/zip-3.0/0001-unix-configure-use-_Static_asser=
t-to-do-correct-dete.patch
> +++ /dev/null
> @@ -1,96 +0,0 @@
> -From 9916fc6f1f93f3e092e3c6937c30dc8137c26d34 Mon Sep 17 00:00:00 2001
> -From: Chen Qi <Qi.Chen@windriver.com>
> -Date: Thu, 15 Jun 2023 18:31:26 +0800
> -Subject: [PATCH] unix/configure: use _Static_assert to do correct
> detection
> -
> -We're doing cross compilation, running a cross-compiled problem
> -on host to detemine feature is not correct. Use _Static_assert
> -to do the detection correctly.
> -
> -Upstream-Status: Inactive-Upstream
> -
> -Signed-off-by: Chen Qi <Qi.Chen@windriver.com>
> ----
> - unix/configure | 42 ++++++++++++------------------------------
> - 1 file changed, 12 insertions(+), 30 deletions(-)
> -
> -diff --git a/unix/configure b/unix/configure
> -index f2b3d02..f917086 100644
> ---- a/unix/configure
> -+++ b/unix/configure
> -@@ -361,6 +361,10 @@ cat > conftest.c << _EOF_
> - #include <sys/stat.h>
> - #include <unistd.h>
> - #include <stdio.h>
> -+
> -+_Static_assert(sizeof((struct stat){0}.st_uid) =3D=3D 2, "sizeof st_uid=
 is
> not 16 bit");
> -+_Static_assert(sizeof((struct stat){0}.st_gid) =3D=3D 2, "sizeof st_gid=
 is
> not 16 bit");
> -+
> - int main()
> - {
> -   struct stat s;
> -@@ -385,21 +389,7 @@ if [ $? -ne 0 ]; then
> -   echo -- UID/GID test failed on compile - disabling old 16-bit UID/GID
> support
> -   CFLAGS=3D"${CFLAGS} -DUIDGID_NOT_16BIT"
> - else
> --# run it
> --  ./conftest
> --  r=3D$?
> --  if [ $r -eq 1 ]; then
> --    echo -- UID not 2 bytes - disabling old 16-bit UID/GID support
> --    CFLAGS=3D"${CFLAGS} -DUIDGID_NOT_16BIT"
> --  elif [ $r -eq 2 ]; then
> --    echo -- GID not 2 bytes - disabling old 16-bit UID/GID support
> --    CFLAGS=3D"${CFLAGS} -DUIDGID_NOT_16BIT"
> --  elif [ $r -eq 3 ]; then
> --    echo -- 16-bit UIDs and GIDs - keeping old 16-bit UID/GID support
> --  else
> --    echo -- test failed - conftest returned $r - disabling old 16-bit
> UID/GID support
> --    CFLAGS=3D"${CFLAGS} -DUIDGID_NOT_16BIT"
> --  fi
> -+  echo -- 16-bit UIDs and GIDs - keeping old 16-bit UID/GID support
> - fi
> -
> -
> -@@ -417,6 +407,10 @@ cat > conftest.c << _EOF_
> - #include <sys/stat.h>
> - #include <unistd.h>
> - #include <stdio.h>
> -+
> -+_Static_assert(sizeof(off_t) < 8, "sizeof off_t < 8 failed");
> -+_Static_assert(sizeof((struct stat){0}.st_size) < 8, "sizeof st_size < =
8
> failed");
> -+
> - int main()
> - {
> -   off_t offset;
> -@@ -436,24 +430,12 @@ _EOF_
> - # compile it
> - $CC -o conftest conftest.c >/dev/null 2>/dev/null
> - if [ $? -ne 0 ]; then
> --  echo -- no Large File Support
> -+  echo -- yes we have Large File Support!
> -+  CFLAGS=3D"${CFLAGS} -DLARGE_FILE_SUPPORT"
> - else
> --# run it
> --  ./conftest
> --  r=3D$?
> --  if [ $r -eq 1 ]; then
> --    echo -- no Large File Support - no 64-bit off_t
> --  elif [ $r -eq 2 ]; then
> --    echo -- no Large File Support - no 64-bit stat
> --  elif [ $r -eq 3 ]; then
> --    echo -- yes we have Large File Support!
> --    CFLAGS=3D"${CFLAGS} -DLARGE_FILE_SUPPORT"
> --  else
> --    echo -- no Large File Support - conftest returned $r
> --  fi
> -+  echo -- no Large File Support
> - fi
> -
> --
> - # Check for wide char for Unicode support
> - # Added 11/24/2005 EG
> -
> ---
> -2.34.1
> -
> diff --git
> a/meta/recipes-extended/zip/zip-3.0/0002-configure-support-PIC-code-build=
.patch
> b/meta/recipes-extended/zip/zip-3.0/0002-configure-support-PIC-code-build=
.patch
> deleted file mode 100644
> index 6e0879616a0..00000000000
> ---
> a/meta/recipes-extended/zip/zip-3.0/0002-configure-support-PIC-code-build=
.patch
> +++ /dev/null
> @@ -1,34 +0,0 @@
> -From b0492506d2c28581193906e9d260d4f0451e2c39 Mon Sep 17 00:00:00 2001
> -From: Joe Slater <joe.slater@windriver.com>
> -Date: Thu, 24 Feb 2022 17:46:03 -0800
> -Subject: [PATCH 2/2] configure: support PIC code build
> -
> -Disable building match.S. The code requires
> -relocation in .text.
> -
> -Upstream-Status: Inappropriate [openembedded specific]
> -
> -Signed-off-by: Joe Slater <joe.slater@windriver.com>
> ----
> - unix/configure | 5 +++--
> - 1 file changed, 3 insertions(+), 2 deletions(-)
> -
> -diff --git a/unix/configure b/unix/configure
> -index 7e21070..1bc698b 100644
> ---- a/unix/configure
> -+++ b/unix/configure
> -@@ -242,8 +242,9 @@ if eval "$CPP match.S > _match.s 2>/dev/null"; then
> -   if test ! -s _match.s || grep error < _match.s > /dev/null; then
> -     :
> -   elif eval "$CC -c _match.s >/dev/null 2>/dev/null" && [ -f _match.o ]=
;
> then
> --    CFLAGS=3D"${CFLAGS} -DASMV"
> --    OBJA=3D"match.o"
> -+    # disable match.S for PIC code
> -+    # CFLAGS=3D"${CFLAGS} -DASMV"
> -+    # OBJA=3D"match.o"
> -     echo "int foo() { return 0;}" > conftest.c
> -     $CC -c conftest.c >/dev/null 2>/dev/null
> -     echo Check if compiler generates underlines
> ---
> -2.24.1
> -
> diff --git a/meta/recipes-extended/zip/zip-3.0/10-remove-build-date.patch
> b/meta/recipes-extended/zip/zip-3.0/10-remove-build-date.patch
> deleted file mode 100644
> index 6fd04df1c6f..00000000000
> --- a/meta/recipes-extended/zip/zip-3.0/10-remove-build-date.patch
> +++ /dev/null
> @@ -1,19 +0,0 @@
> -From: Santiago Vila <sanvila@debian.org>
> -Subject: Remove (optional) build date to make the build reproducible
> -Bug-Debian: http://bugs.debian.org/779042
> -
> -Upstream-Status: Inactive-Upstream [no upstream]
> -
> -Signed-off-by: Joshua Watt <JPEWhacker@gmail.com>
> -
> ---- a/unix/unix.c
> -+++ b/unix/unix.c
> -@@ -1020,7 +1020,7 @@
> -
> -
> - /* Define the compile date string */
> --#ifdef __DATE__
> -+#if 0
> - #  define COMPILE_DATE " on " __DATE__
> - #else
> - #  define COMPILE_DATE ""
> diff --git a/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch
> b/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch
> deleted file mode 100644
> index 81c1f13286e..00000000000
> --- a/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch
> +++ /dev/null
> @@ -1,24 +0,0 @@
> -From: Florent 'Skia' Jacquet <florent.jacquet@canonical.com>
> -Subject: Fix buffer overflow when using '-T -TT'
> -Bug-Debian: https://bugs.debian.org/1093629
> -Bug-Ubuntu: https://launchpad.net/bugs/2093024
> -Forwarded: https://sourceforge.net/p/infozip/bugs/81/
> -
> -strlen(unzip_path) + strlen(zipname) + " " + "'" + "'" + '\0'
> -The additional space required in the `cmd` buffer is 4, not 3.
> -
> -CVE: CVE-2018-13410
> -Upstream-Status: Inactive-Upstream [lastrelease: 2008]
> -Signed-off-by: Peter Marko <peter.marko@siemens.com>
> -
> ---- a/zip.c
> -+++ b/zip.c
> -@@ -1437,7 +1437,7 @@
> -     /* Replace first {} with archive name.  If no {} append name to
> string. */
> -     here =3D strstr(unzip_path, "{}");
> -
> --    if ((cmd =3D malloc(strlen(unzip_path) + strlen(zipname) + 3)) =3D=
=3D
> NULL) {
> -+    if ((cmd =3D malloc(strlen(unzip_path) + strlen(zipname) + 4)) =3D=
=3D
> NULL) {
> -       ziperr(ZE_MEM, "building command string for testing archive");
> -     }
> -
> diff --git a/meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch
> b/meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch
> deleted file mode 100644
> index dc33f3c2b05..00000000000
> --- a/meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch
> +++ /dev/null
> @@ -1,235 +0,0 @@
> -From: Paul Marquess <pmqs@outlook.com>
> -Subject: Fix command injection issue
> -Bug-Debian: https://bugs.debian.org/1143866
> -X-Debian-version: 3.0-16
> -
> -CVE: CVE-2026-130335
> -Upstream-Status: Inactive-Upstream [lastrelease: 2008]
> -Signed-off-by: Peter Marko <peter.marko@siemens.com>
> -
> ---- a/zip.c
> -+++ b/zip.c
> -@@ -122,6 +122,7 @@
> -
> - local void freeup  OF((void));
> - local int  finish  OF((int));
> -+local char *quote_arg(char *instring);
> - #if (!defined(MACOS) && !defined(WINDLL))
> - local void handler OF((int));
> - local void license OF((void));
> -@@ -1323,6 +1324,134 @@
> -   return 1;
> - }
> -
> -+
> -+/* quote_arg()
> -+ *
> -+ * Add quotation and/or escapes to a shell (VMS: DCL) argument string
> -+ * appropriate to the local operating system or shell  (Unix, Windows,
> -+ * etc.).  This is mainly used to build the command line to pass to
> -+ * UnZip (or other application when -TT used) to test an archive.
> -+ * Return malloc()'d result.
> -+ *
> -+ *    All:     Add " at beginning and end.
> -+ *    MSDOS:   % -> "^%"
> -+ *             " -> \""
> -+ *    Unix:    ! -> "'!'"
> -+ *             $ -> \$
> -+ *             \ -> \\
> -+ *             ` -> \`
> -+ *    Non-VMS: " -> \"
> -+ *    VMS:     " -> """
> -+ *
> -+ * On VMS, quoted double apostrophes are also special.  Currently not
> -+ * handled.  (How?  Quotation marks are needed for (upper-)case
> -+ * preservation.  Double apostrophes in quotation marks are interpreted
> -+ * (symbol evaluation).  SMS sees no way to handle "fr''ed".  "fr'""'ed=
"
> -+ * becomes >fr'"'ed<, for example.)  Not a problem for file specs, but
> -+ * imposes a restriction on passwords.
> -+ */
> -+#ifndef NO_PROTO
> -+local char *quote_arg(char *instring)
> -+#else
> -+local char *quote_arg(instring)
> -+  char *instring;
> -+#endif
> -+{
> -+  int i;
> -+  int j;
> -+  char *tempstring;
> -+  char *outstring;
> -+  char c;
> -+
> -+  if (instring =3D=3D NULL)
> -+    return NULL;
> -+
> -+# ifdef MSDOS
> -+#  define QA_FACTOR 4            /* Worst case (MSDOS): % -> "^%"  */
> -+
> -+# else /* not MSDOS */
> -+#  ifdef VMS
> -+#   define QA_FACTOR 3           /* Worst case (VMS): " -> """  */
> -+
> -+#  else /* not MSDOS or VMS */
> -+#   define QA_FACTOR 5           /* Worst case (Unix): ! -> "'!'"  */
> -+#  endif /* VMS [else] */
> -+# endif /* MSDOS [else] */
> -+
> -+# define QA_INCR 2               /* Surrounding quotation marks. */
> -+
> -+  i =3D QA_FACTOR * (int)strlen(instring) + QA_INCR + 1;
> -+  if ((tempstring =3D (char *)malloc(i)) =3D=3D NULL) {
> -+    ZIPERR(ZE_MEM, "quote_arg");
> -+  }
> -+
> -+  j =3D 0;
> -+
> -+  tempstring[j++] =3D '\"';       /* Surrounding quotation mark (start)=
. */
> -+
> -+  for (i =3D 0; instring[i]; i++) {
> -+    c =3D instring[i];
> -+
> -+# ifdef MSDOS /* or Windows */
> -+    if (c =3D=3D '%')               /* Percent. */
> -+    {
> -+      tempstring[j++] =3D '"';    /* Add (closing) quotation mark. */
> -+      tempstring[j++] =3D '^';    /* Add caret escape. */
> -+      tempstring[j++] =3D '%';    /* Original character (%). */
> -+      c =3D '"';                  /* Prepare (re-opening) quotation mar=
k.
> */
> -+    }
> -+    else if (c =3D=3D '"')          /* Quotation mark. */
> -+    {
> -+      tempstring[j++] =3D '\\';   /* Add backslash (escape). */
> -+      tempstring[j++] =3D '"';    /* Add quote (acts as closing and
> literal). */
> -+    }
> -+# else /* not def MSDOS */
> -+
> -+#  ifdef VMS
> -+    if (c =3D=3D '"')               /* Quotation mark. */
> -+    {
> -+      tempstring[j++] =3D '"';    /* Add two quotation marks. */
> -+      tempstring[j++] =3D '"';
> -+    }
> -+#  else /* not def VMS */
> -+
> -+    /* UNIX is default for others */
> -+
> -+    if (c =3D=3D '"')               /* Quotation mark. */
> -+    {
> -+      tempstring[j++] =3D '\\';   /* Add backslash (escape). */
> -+    }
> -+    else if (c =3D=3D '!')          /* Exclamation.  (Inefficient.) */
> -+    {
> -+      tempstring[j++] =3D '"';    /* Add (closing) quotation mark. */
> -+      tempstring[j++] =3D '\'';   /* Add (opening) apostrophe. */
> -+      tempstring[j++] =3D '!';    /* Original character (!). */
> -+      tempstring[j++] =3D '\'';   /* Add (closing) apostrophe. */
> -+      c =3D '"';                  /* Prepare (re-opening) quotation mar=
k.
> */
> -+    }
> -+    else if ((c =3D=3D '$') ||      /* Dollar sign. */
> -+             (c =3D=3D '`') ||      /* Grave accent (backtick). */
> -+             (c =3D=3D '\\'))       /* Backslash. */
> -+    {
> -+      tempstring[j++] =3D '\\';   /* Add backslash (escape). */
> -+    }
> -+
> -+#  endif /* def VMS [else] */
> -+# endif /* def MSDOS [else] */
> -+
> -+    tempstring[j++] =3D c;        /* Original (or other last) character=
. */
> -+  }
> -+
> -+  tempstring[j++] =3D '\"';       /* Surrounding quotation mark (end). =
*/
> -+
> -+  tempstring[j] =3D '\0';
> -+  /* outstring =3D string_dup(tempstring, "quote_arg", NO_FLUFF); */
> -+  outstring =3D strdup(tempstring);
> -+  free(tempstring);
> -+
> -+  return outstring;
> -+}
> -+
> - local void check_zipfile(zipname, zippath)
> -   char *zipname;
> -   char *zippath;
> -@@ -1424,11 +1553,15 @@
> -
> - #else /* (MSDOS && !__GO32__) || __human68k__ */
> -   char *cmd;
> -+  char *qzipname;
> -   int result;
> -
> -   /* Tell picky compilers to shut up about unused variables */
> -   zippath =3D zippath;
> -
> -+  /* Quote each arg (and add appropriate escapes). */
> -+  qzipname =3D quote_arg(zipname);
> -+
> -   if (unzip_path) {
> -     /* user gave us a path to some unzip (may not be UnZip) */
> -     char *here;
> -@@ -1437,7 +1570,7 @@
> -     /* Replace first {} with archive name.  If no {} append name to
> string. */
> -     here =3D strstr(unzip_path, "{}");
> -
> --    if ((cmd =3D malloc(strlen(unzip_path) + strlen(zipname) + 4)) =3D=
=3D
> NULL) {
> -+    if ((cmd =3D malloc(strlen(unzip_path) + strlen(qzipname) + 4)) =3D=
=3D
> NULL) {
> -       ziperr(ZE_MEM, "building command string for testing archive");
> -     }
> -
> -@@ -1447,32 +1580,20 @@
> -       strcpy(cmd, unzip_path);
> -       cmd[len] =3D '\0';
> -       strcat(cmd, " ");
> --# ifdef UNIX
> --      strcat(cmd, "'");    /* accept space or $ in name */
> --      strcat(cmd, zipname);
> --      strcat(cmd, "'");
> --# else
> --      strcat(cmd, zipname);
> --# endif
> -+      strcat(cmd, qzipname);
> -       strcat(cmd, " ");
> -       strcat(cmd, here + 2);
> -     } else {
> -       /* No {} so append temp name to end */
> -       strcpy(cmd, unzip_path);
> -       strcat(cmd, " ");
> --# ifdef UNIX
> --      strcat(cmd, "'");    /* accept space or $ in name */
> --      strcat(cmd, zipname);
> --      strcat(cmd, "'");
> --# else
> --      strcat(cmd, zipname);
> --# endif
> -+      strcat(cmd, qzipname);
> -     }
> -     free(unzip_path);
> -     unzip_path =3D NULL;
> -
> -   } else {
> --    if ((cmd =3D malloc(20 + strlen(zipname))) =3D=3D NULL) {
> -+    if ((cmd =3D malloc(20 + strlen(qzipname))) =3D=3D NULL) {
> -       ziperr(ZE_MEM, "building command string for testing archive");
> -     }
> -
> -@@ -1484,15 +1605,12 @@
> -     if (check_unzip_version("unzip") =3D=3D 0)
> -       ZIPERR(ZE_TEST, zipfile);
> -
> --# ifdef UNIX
> --    strcat(cmd, "'");    /* accept space or $ in name */
> --    strcat(cmd, zipname);
> --    strcat(cmd, "'");
> --# else
> --    strcat(cmd, zipname);
> --# endif
> -+    strcat(cmd, qzipname);
> -   }
> -
> -+  if (qzipname)
> -+    free(qzipname);
> -+
> -   result =3D system(cmd);
> - # ifdef VMS
> -   /* Convert success severity to 0, others to non-zero. */
> diff --git a/meta/recipes-extended/zip/zip-3.0/fix-security-format.patch
> b/meta/recipes-extended/zip/zip-3.0/fix-security-format.patch
> deleted file mode 100644
> index f85fddbc60b..00000000000
> --- a/meta/recipes-extended/zip/zip-3.0/fix-security-format.patch
> +++ /dev/null
> @@ -1,42 +0,0 @@
> -zip: Fixing security formatting issues
> -
> -Fix security formatting issues related to printing without NULL argument
> -
> -zip.c: In function 'help_extended':
> -zip.c:1031:5: error: format not a string literal and no format arguments
> [-Werror=3Dformat-security]
> -     printf(text[i]);
> -     ^
> -zip.c: In function 'version_info':
> -zip.c:1228:5: error: format not a string literal and no format arguments
> [-Werror=3Dformat-security]
> -     printf(cryptnote[i]);
> -     ^
> -
> -[YOCTO #9552]
> -[https://bugzilla.yoctoproject.org/show_bug.cgi?id=3D9552]
> -
> -Upstream-Status: Inactive-Upstream [need a new release]
> -
> -Signed-off-by: Edwin Plauchu <edwin.plauchu.camacho@intel.com>
> -
> -diff --git a/zip.c b/zip.c
> -index 439821f..d7da768 100644
> ---- a/zip.c
> -+++ b/zip.c
> -@@ -1028,7 +1028,7 @@ local void help_extended()
> -
> -   for (i =3D 0; i < sizeof(text)/sizeof(char *); i++)
> -   {
> --    printf(text[i]);
> -+    fputs(text[i],stdout);
> -     putchar('\n');
> -   }
> - #ifdef DOS
> -@@ -1225,7 +1225,7 @@ local void version_info()
> -             CR_MAJORVER, CR_MINORVER, CR_BETA_VER, CR_VERSION_DATE);
> -   for (i =3D 0; i < sizeof(cryptnote)/sizeof(char *); i++)
> -   {
> --    printf(cryptnote[i]);
> -+    fputs(cryptnote[i],stdout);
> -     putchar('\n');
> -   }
> -   ++i;  /* crypt support means there IS at least one compilation option
> */
> diff --git
> a/meta/recipes-extended/zip/zip-3.0/zipnote-crashes-with-segfault.patch
> b/meta/recipes-extended/zip/zip-3.0/zipnote-crashes-with-segfault.patch
> deleted file mode 100644
> index 77ade40a04a..00000000000
> --- a/meta/recipes-extended/zip/zip-3.0/zipnote-crashes-with-segfault.pat=
ch
> +++ /dev/null
> @@ -1,22 +0,0 @@
> -Close the correct file descriptor
> -
> -https://bugs.archlinux.org/task/47713
> -
> -Signed-off-by: Jate Sujjavanich <jatedev@gmail.com>
> -
> -Upstream-Status: Inactive-Upstream [no upstream]
> -
> -diff --git a/zipnote.c b/zipnote.c
> -index 5e02cb6..996f012 100644
> ---- a/zipnote.c
> -+++ b/zipnote.c
> -@@ -661,7 +661,7 @@ char **argv;            /* command line tokens */
> -     if ((r =3D zipcopy(z)) !=3D ZE_OK)
> -       ziperr(r, "was copying an entry");
> -   }
> --  fclose(x);
> -+  fclose(in_file);
> -
> -   /* Write central directory and end of central directory with new
> comments */
> -   if ((c =3D zftello(y)) =3D=3D (zoff_t)-1)    /* get start of central =
*/
> -
> diff --git a/meta/recipes-extended/zip/zip_3.0.bb
> b/meta/recipes-extended/zip/zip_3.0.bb
> deleted file mode 100644
> index fa85ed9699a..00000000000
> --- a/meta/recipes-extended/zip/zip_3.0.bb
> +++ /dev/null
> @@ -1,55 +0,0 @@
> -SUMMARY =3D "Compressor/archiver for creating and modifying .zip files"
> -HOMEPAGE =3D "http://www.info-zip.org"
> -DESCRIPTION =3D "Info-ZIP's purpose is to provide free, portable,
> high-quality versions of the Zip and UnZip compressor-archiver utilities
> that are compatible with the DOS-based PKZIP by PKWARE, Inc."
> -SECTION =3D "console/utils"
> -
> -LICENSE =3D "Info-ZIP"
> -LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D04d43c5d70b496c032308106e26ae=
17d"
> -
> -S =3D "${UNPACKDIR}/zip30"
> -
> -SRC_URI =3D
> "${SOURCEFORGE_MIRROR}/infozip/Zip%203.x%20%28latest%29/3.0/zip30.tar.gz =
\
> -           file://fix-security-format.patch \
> -           file://10-remove-build-date.patch \
> -           file://zipnote-crashes-with-segfault.patch \
> -           file://0001-configure-use-correct-CPP.patch \
> -           file://0002-configure-support-PIC-code-build.patch \
> -
>  file://0001-configure-Use-CFLAGS-and-LDFLAGS-when-doing-link-tes.patch \
> -
>  file://0001-configure-Specify-correct-function-signatures-and-de.patch \
> -
>  file://0001-unix-configure-use-_Static_assert-to-do-correct-dete.patch \
> -
>  file://0001-configure-Include-dirent.h-for-closedir-opendir-APIs.patch \
> -
>  file://0001-fileio.c-fix-a-buffer-overflow-detected-issue.patch \
> -           file://CVE-2018-13410.patch \
> -           file://CVE-2026-130335.patch \
> -           "
> -UPSTREAM_VERSION_UNKNOWN =3D "1"
> -
> -SRC_URI[sha256sum] =3D
> "f0e8bb1f9b7eb0b01285495a2699df3a4b766784c1765a8f1aeedf63c0806369"
> -
> -CVE_STATUS[CVE-2018-13684] =3D "cpe-incorrect: Not for zip but for smart
> contract implementation for it"
> -
> -# zip.inc sets CFLAGS, but what Makefile actually uses is
> -# CFLAGS_NOOPT.  It will also force -O3 optimization, overriding
> -# whatever we set.
> -EXTRA_OEMAKE =3D "'CC=3D${CC}' 'BIND=3D${CC}' 'AS=3D${CC} -c' 'CPP=3D${C=
PP}' \
> -               'CFLAGS=3D-I. -DUNIX ${CFLAGS}' \
> -               'CFLAGS_NOOPT=3D-I. -DUNIX ${CFLAGS}' \
> -               'INSTALL=3Dinstall' 'INSTALL_D=3Dinstall -d' \
> -               'BINFLAGS=3D0755'"
> -
> -do_compile() {
> -       oe_runmake -f unix/Makefile flags IZ_BZIP2=3Dno_such_directory
> -       sed -i 's#LFLAGS1=3D""#LFLAGS1=3D"${LDFLAGS}"#' flags
> -       oe_runmake -f unix/Makefile generic IZ_BZIP2=3Dno_such_directory
> -}
> -
> -do_install() {
> -       oe_runmake -f unix/Makefile prefix=3D${D}${prefix} \
> -                  BINDIR=3D${D}${bindir} MANDIR=3D${D}${mandir}/man1 \
> -                  install
> -}
> -
> -BBCLASSEXTEND =3D "native"
> -
> -# exclude version 2.3.2 which triggers a false positive
> -UPSTREAM_CHECK_REGEX =3D "^zip(?P<pver>(?!232).+)\.tgz"
> --
> 2.43.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251729):
> https://lists.openembedded.org/g/openembedded-core/message/251729
> Mute This Topic: https://lists.openembedded.org/mt/122532884/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--0000000000008b8848066191a298
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>I have to ask, what about unzip recipe? It&#39;s comi=
ng from the same unmaintained source, and needs to be removed just as badly=
. Surely there are maintained utilities nowadays that can extract a zip fil=
e?</div><div><br></div><div>Alex</div></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, 1 Dec 2=
026 at 13:17, Ross Burton via openembedded-core &lt;ross.burton=3D<a href=
=3D"mailto:arm.com@lists.openembedded.org">arm.com@lists.openembedded.org</=
a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0p=
x 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">In=
fo-Zip was last released in 2008 and is both entirely unmaintained and<br>
accumulating CVEs. There are now no users in oe-core, so the recipe can<br>
be removed to meta-oe for anyone who needs this recipe.<br>
<br>
Signed-off-by: Ross Burton &lt;<a href=3D"mailto:ross.burton@arm.com" targe=
t=3D"_blank">ross.burton@arm.com</a>&gt;<br>
---<br>
=C2=A0meta/conf/distro/include/maintainers.inc=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
=C2=A01 -<br>
=C2=A0...e-dirent.h-for-closedir-opendir-APIs.patch |=C2=A0 45 ----<br>
=C2=A0...y-correct-function-signatures-and-de.patch | 134 ----------<br>
=C2=A0...LAGS-and-LDFLAGS-when-doing-link-tes.patch |=C2=A0 88 -------<br>
=C2=A0.../0001-configure-use-correct-CPP.patch=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
47 ----<br>
=C2=A0...fix-a-buffer-overflow-detected-issue.patch |=C2=A0 38 ---<br>
=C2=A0...se-_Static_assert-to-do-correct-dete.patch |=C2=A0 96 -------<br>
=C2=A0...002-configure-support-PIC-code-build.patch |=C2=A0 34 ---<br>
=C2=A0.../zip/zip-3.0/10-remove-build-date.patch=C2=A0 =C2=A0 |=C2=A0 19 --=
<br>
=C2=A0.../zip/zip-3.0/CVE-2018-13410.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 24 --<br>
=C2=A0.../zip/zip-3.0/CVE-2026-130335.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 235 ------------------<br>
=C2=A0.../zip/zip-3.0/fix-security-format.patch=C2=A0 =C2=A0 =C2=A0|=C2=A0 =
42 ----<br>
=C2=A0.../zipnote-crashes-with-segfault.patch=C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 22 --<br>
=C2=A0meta/recipes-extended/zip/<a href=3D"http://zip_3.0.bb" rel=3D"norefe=
rrer" target=3D"_blank">zip_3.0.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 55 ----<br>
=C2=A014 files changed, 880 deletions(-)<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/0001-configure-I=
nclude-dirent.h-for-closedir-opendir-APIs.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/0001-configure-S=
pecify-correct-function-signatures-and-de.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/0001-configure-U=
se-CFLAGS-and-LDFLAGS-when-doing-link-tes.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/0001-configure-u=
se-correct-CPP.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/0001-fileio.c-fi=
x-a-buffer-overflow-detected-issue.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/0001-unix-config=
ure-use-_Static_assert-to-do-correct-dete.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/0002-configure-s=
upport-PIC-code-build.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/10-remove-build-=
date.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.p=
atch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.=
patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/fix-security-for=
mat.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/zip-3.0/zipnote-crashes-=
with-segfault.patch<br>
=C2=A0delete mode 100644 meta/recipes-extended/zip/<a href=3D"http://zip_3.=
0.bb" rel=3D"noreferrer" target=3D"_blank">zip_3.0.bb</a><br>
<br>
diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/in=
clude/maintainers.inc<br>
index 62de04001e4..c694a6e0b95 100644<br>
--- a/meta/conf/distro/include/maintainers.inc<br>
+++ b/meta/conf/distro/include/maintainers.inc<br>
@@ -951,7 +951,6 @@ RECIPE_MAINTAINER:pn-xwayland =3D &quot;Unassigned &lt;=
<a href=3D"mailto:unassigned@yoctoproject.org" target=3D"_blank">unassigned=
@yoctoproject.org</a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-xwininfo =3D &quot;Unassigned &lt;<a href=3D"mai=
lto:unassigned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.=
org</a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-xxhash =3D &quot;Unassigned &lt;<a href=3D"mailt=
o:unassigned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.or=
g</a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-xz =3D &quot;Denys Dmytriyenko &lt;<a href=3D"ma=
ilto:denis@denix.org" target=3D"_blank">denis@denix.org</a>&gt;&quot;<br>
-RECIPE_MAINTAINER:pn-zip =3D &quot;Denys Dmytriyenko &lt;<a href=3D"mailto=
:denis@denix.org" target=3D"_blank">denis@denix.org</a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-zlib =3D &quot;Denys Dmytriyenko &lt;<a href=3D"=
mailto:denis@denix.org" target=3D"_blank">denis@denix.org</a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-zstd =3D &quot;Unassigned &lt;<a href=3D"mailto:=
unassigned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org<=
/a>&gt;&quot;<br>
<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/0001-configure-Include-diren=
t.h-for-closedir-opendir-APIs.patch b/meta/recipes-extended/zip/zip-3.0/000=
1-configure-Include-dirent.h-for-closedir-opendir-APIs.patch<br>
deleted file mode 100644<br>
index 0d3af37ded2..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/0001-configure-Include-dirent.h-for=
-closedir-opendir-APIs.patch<br>
+++ /dev/null<br>
@@ -1,45 +0,0 @@<br>
-From 9db2f8cdbbc0dfb359d3b4e5dfe48c18652ce531 Mon Sep 17 00:00:00 2001<br>
-From: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=3D"_blank"=
>raj.khem@gmail.com</a>&gt;<br>
-Date: Wed, 8 May 2024 19:02:46 -0700<br>
-Subject: [PATCH] configure: Include dirent.h for closedir/opendir APIs<br>
-MIME-Version: 1.0<br>
-Content-Type: text/plain; charset=3DUTF-8<br>
-Content-Transfer-Encoding: 8bit<br>
-<br>
-GCC-14 is strict about function prototypes and since the<br>
-testcase tries to compile/link opendir/closedir functions<br>
-without including signatures, it fails to build the test<br>
-due to missing signatures which come from dirent.h<br>
-<br>
-Therefore include the needed system header and make it more<br>
-robust.<br>
-<br>
-Fixes<br>
-a.c:2:21: error: implicit declaration of function =E2=80=98closedir=E2=80=
=99 [-Wimplicit-function-declaration]<br>
-=C2=A0 =C2=A0 2 | int main() { return closedir(opendir(&quot;.&quot;)); }<=
br>
-=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0^~~~~~~~<br>
-a.c:2:30: error: implicit declaration of function =E2=80=98opendir=E2=80=
=99 [-Wimplicit-function-declaration]<br>
-=C2=A0 =C2=A0 2 | int main() { return closedir(opendir(&quot;.&quot;)); }<=
br>
-=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ^~~~~~~<br>
-<br>
-Upstream-Status: Inactive-Upstream<br>
-Signed-off-by: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=
=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
----<br>
- unix/configure | 1 +<br>
- 1 file changed, 1 insertion(+)<br>
-<br>
-diff --git a/unix/configure b/unix/configure<br>
-index f917086..1dd98c6 100644<br>
---- a/unix/configure<br>
-+++ b/unix/configure<br>
-@@ -591,6 +591,7 @@ $CC $CFLAGS -c conftest.c &gt;/dev/null 2&gt;/dev/null=
<br>
- <br>
- echo Check for directory libraries<br>
- cat &gt; conftest.c &lt;&lt; _EOF_<br>
-+#include &lt;dirent.h&gt;<br>
- int main() { return closedir(opendir(&quot;.&quot;)); }<br>
- _EOF_<br>
- <br>
--- <br>
-2.45.0<br>
-<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/0001-configure-Specify-corre=
ct-function-signatures-and-de.patch b/meta/recipes-extended/zip/zip-3.0/000=
1-configure-Specify-correct-function-signatures-and-de.patch<br>
deleted file mode 100644<br>
index a4f83826257..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/0001-configure-Specify-correct-func=
tion-signatures-and-de.patch<br>
+++ /dev/null<br>
@@ -1,134 +0,0 @@<br>
-From 8810f2643c9372a8083272dc1fc157427646d961 Mon Sep 17 00:00:00 2001<br>
-From: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=3D"_blank"=
>raj.khem@gmail.com</a>&gt;<br>
-Date: Wed, 10 Aug 2022 17:16:23 -0700<br>
-Subject: [PATCH 1/2] configure: Specify correct function signatures and<br=
>
- declarations<br>
-<br>
-Include needed system headers in configure tests, this is needed because<b=
r>
-newer compilers are getting stricter about the C99 specs and turning<br>
--Wimplicit-function-declaration into hard error e.g. clang-15+<br>
-<br>
-Upstream-Status: Inactive-Upstream<br>
-Signed-off-by: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=
=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
----<br>
- unix/configure | 79 +++++++++++++++++++++++++++++++++++++++++---------<br=
>
- 1 file changed, 66 insertions(+), 13 deletions(-)<br>
-<br>
-diff --git a/unix/configure b/unix/configure<br>
-index 1d9a9bb..f2b3d02 100644<br>
---- a/unix/configure<br>
-+++ b/unix/configure<br>
-@@ -513,21 +513,70 @@ $CC $CFLAGS -c conftest.c &gt;/dev/null 2&gt;/dev/nu=
ll<br>
- # Check for missing functions<br>
- # add NO_&#39;function_name&#39; to flags if missing<br>
- <br>
--for func in rmdir strchr strrchr rename mktemp mktime mkstemp<br>
--do<br>
--=C2=A0 echo Check for $func<br>
--=C2=A0 echo &quot;int main(){ $func(); return 0; }&quot; &gt; conftest.c<=
br>
--=C2=A0 $CC $CFLAGS $LDFLAGS $BFLAG -o conftest conftest.c &gt;/dev/null 2=
&gt;/dev/null<br>
--=C2=A0 [ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_`echo $func =
| tr &#39;[a-z]&#39; &#39;[A-Z]&#39;`&quot;<br>
--done<br>
-+echo Check for rmdir<br>
-+cat &gt; conftest.c &lt;&lt; _EOF_<br>
-+#include &lt;unistd.h&gt;<br>
-+int main(){ rmdir(NULL); return 0; }<br>
-+_EOF_<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
-+[ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_RMDIR&quot;<br>
-+<br>
-+echo Check for strchr<br>
-+cat &gt; conftest.c &lt;&lt; _EOF_<br>
-+#include &lt;string.h&gt;<br>
-+int main(){ strchr(NULL,0); return 0; }<br>
-+_EOF_<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
-+[ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_STRCHR&quot;<br>
- <br>
-+echo Check for strrchr<br>
-+cat &gt; conftest.c &lt;&lt; _EOF_<br>
-+#include &lt;string.h&gt;<br>
-+int main(){ strrchr(NULL,0); return 0; }<br>
-+_EOF_<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
-+[ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_STRRCHR&quot;<br>
-+<br>
-+echo Check for rename<br>
-+cat &gt; conftest.c &lt;&lt; _EOF_<br>
-+#include &lt;stdio.h&gt;<br>
-+int main(){ rename(NULL,NULL); return 0; }<br>
-+_EOF_<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
-+[ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_RENAME&quot;<br>
-+<br>
-+echo Check for mktemp<br>
-+cat &gt; conftest.c &lt;&lt; _EOF_<br>
-+#include &lt;stdlib.h&gt;<br>
-+int main(){ mktemp(NULL); return 0; }<br>
-+_EOF_<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
-+[ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_MKTEMP&quot;<br>
-+<br>
-+echo Check for mktime<br>
-+cat &gt; conftest.c &lt;&lt; _EOF_<br>
-+#include &lt;time.h&gt;<br>
-+int main(){ mktime(NULL); return 0; }<br>
-+_EOF_<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
-+[ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_MKTIME&quot;<br>
-+<br>
-+echo Check for mkstemp<br>
-+cat &gt; conftest.c &lt;&lt; _EOF_<br>
-+#include &lt;stdlib.h&gt;<br>
-+int main(){ return mkstemp(NULL); }<br>
-+_EOF_<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
-+[ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_MKSTEMP&quot;<br>
- <br>
- echo Check for memset<br>
--echo &quot;int main(){ char k; memset(&amp;k,0,0); return 0; }&quot; &gt;=
 conftest.c<br>
-+cat &gt; conftest.c &lt;&lt; _EOF_<br>
-+#include &lt;string.h&gt;<br>
-+int main(){ char k; memset(&amp;k,0,0); return 0; }<br>
-+_EOF_<br>
- $CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
- [ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DZMEM&quot;<br>
- <br>
--<br>
- echo Check for memmove<br>
- cat &gt; conftest.c &lt;&lt; _EOF_<br>
- #include &lt;string.h&gt;<br>
-@@ -548,7 +597,7 @@ $CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/n=
ull 2&gt;/dev/null<br>
- echo Check for errno declaration<br>
- cat &gt; conftest.c &lt;&lt; _EOF_<br>
- #include &lt;errno.h&gt;<br>
--main()<br>
-+int main()<br>
- {<br>
-=C2=A0 =C2=A0errno =3D 0;<br>
-=C2=A0 =C2=A0return 0;<br>
-@@ -625,14 +674,18 @@ CFLAGS=3D&quot;${CFLAGS} ${OPT}&quot;<br>
- <br>
- echo Check for valloc<br>
- cat &gt; conftest.c &lt;&lt; _EOF_<br>
--main()<br>
-+#include &lt;stdlib.h&gt;<br>
-+int main()<br>
- {<br>
- #ifdef MMAP<br>
--=C2=A0 =C2=A0 valloc();<br>
-+=C2=A0 =C2=A0 valloc(0);<br>
- #endif<br>
-+=C2=A0 =C2=A0 return 0;<br>
- }<br>
- _EOF_<br>
--$CC ${CFLAGS} -c conftest.c &gt; /dev/null 2&gt;/dev/null<br>
-+#$CC ${CFLAGS} -c conftest.c &gt; /dev/null 2&gt;/dev/null<br>
-+$CC ${CFLAGS} -c conftest.c<br>
-+echo &quot;=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D&quot;=
<br>
- [ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_VALLOC&quot;<br>
- <br>
- <br>
--- <br>
-2.37.1<br>
-<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/0001-configure-Use-CFLAGS-an=
d-LDFLAGS-when-doing-link-tes.patch b/meta/recipes-extended/zip/zip-3.0/000=
1-configure-Use-CFLAGS-and-LDFLAGS-when-doing-link-tes.patch<br>
deleted file mode 100644<br>
index 92d0d5db58f..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/0001-configure-Use-CFLAGS-and-LDFLA=
GS-when-doing-link-tes.patch<br>
+++ /dev/null<br>
@@ -1,88 +0,0 @@<br>
-From ab5df4826c4a532da78828b72a2751c899e27ef2 Mon Sep 17 00:00:00 2001<br>
-From: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=3D"_blank"=
>raj.khem@gmail.com</a>&gt;<br>
-Date: Tue, 8 Mar 2022 22:31:21 -0800<br>
-Subject: [PATCH] configure: Use CFLAGS and LDFLAGS when doing link tests<b=
r>
-<br>
-Some case link flags contain important flags which are required during<br>
-linking, link fails otherwise without them, which can result in<br>
-configure detection go wrong, ensure these flags are used along with CC<br=
>
-when tests involve linking<br>
-<br>
-Upstream-Status: Inactive-Upstream<br>
-Signed-off-by: Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=
=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
----<br>
- unix/configure | 16 ++++++++--------<br>
- 1 file changed, 8 insertions(+), 8 deletions(-)<br>
-<br>
-diff --git a/unix/configure b/unix/configure<br>
-index 1bc698b..1d9a9bb 100644<br>
---- a/unix/configure<br>
-+++ b/unix/configure<br>
-@@ -517,14 +517,14 @@ for func in rmdir strchr strrchr rename mktemp mktim=
e mkstemp<br>
- do<br>
-=C2=A0 =C2=A0echo Check for $func<br>
-=C2=A0 =C2=A0echo &quot;int main(){ $func(); return 0; }&quot; &gt; confte=
st.c<br>
--=C2=A0 $CC $BFLAG -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<br>
-+=C2=A0 $CC $CFLAGS $LDFLAGS $BFLAG -o conftest conftest.c &gt;/dev/null 2=
&gt;/dev/null<br>
-=C2=A0 =C2=A0[ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNO_`echo $=
func | tr &#39;[a-z]&#39; &#39;[A-Z]&#39;`&quot;<br>
- done<br>
- <br>
- <br>
- echo Check for memset<br>
- echo &quot;int main(){ char k; memset(&amp;k,0,0); return 0; }&quot; &gt;=
 conftest.c<br>
--$CC -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
- [ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DZMEM&quot;<br>
- <br>
- <br>
-@@ -533,7 +533,7 @@ cat &gt; conftest.c &lt;&lt; _EOF_<br>
- #include &lt;string.h&gt;<br>
- int main() { int a; int b =3D 0; memmove( &amp;a, &amp;b, sizeof( a)); re=
turn a; }<br>
- _EOF_<br>
--$CC -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
- [ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNEED_MEMMOVE&quot;<br>
- <br>
- <br>
-@@ -542,7 +542,7 @@ cat &gt; conftest.c &lt;&lt; _EOF_<br>
- #include &lt;string.h&gt;<br>
- int main() { strerror( 0); return 0; }<br>
- _EOF_<br>
--$CC -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
- [ $? -ne 0 ] &amp;&amp; CFLAGS=3D&quot;${CFLAGS} -DNEED_STRERROR&quot;<br=
>
- <br>
- echo Check for errno declaration<br>
-@@ -563,7 +563,7 @@ cat &gt; conftest.c &lt;&lt; _EOF_<br>
- int main() { return closedir(opendir(&quot;.&quot;)); }<br>
- _EOF_<br>
- <br>
--$CC -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
- if [ $? -ne 0 ]; then<br>
-=C2=A0 =C2=A0OPT=3D&quot;&quot;<br>
-=C2=A0 =C2=A0for lib in ndir dir ucb bsd BSD PW x dirent<br>
-@@ -583,9 +583,9 @@ fi<br>
- <br>
- echo Check for readlink<br>
- echo &quot;int main(){ return readlink(); }&quot; &gt; conftest.c<br>
--$CC -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<br>
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<=
br>
- if [ $? -ne 0 ]; then<br>
--=C2=A0 $CC -o conftest conftest.c -lseq &gt;/dev/null 2&gt;/dev/null<br>
-+=C2=A0 $CC $CFLAGS $LDFLAGS -o conftest conftest.c -lseq &gt;/dev/null 2&=
gt;/dev/null<br>
-=C2=A0 =C2=A0[ $? -eq 0 ] &amp;&amp; LFLAGS2=3D&quot;${LFLAGS2} -lseq&quot=
;<br>
- fi<br>
- <br>
-@@ -661,7 +661,7 @@ elif [ -f /xenix ]; then<br>
- elif uname -X &gt;/dev/null 2&gt;/dev/null; then<br>
- # SCO shared library check<br>
-=C2=A0 =C2=A0echo &quot;int main() { return 0;}&quot; &gt; conftest.c<br>
--=C2=A0 $CC -o conftest conftest.c -lc_s -nointl &gt;/dev/null 2&gt; /dev/=
null<br>
-+=C2=A0 $CC $CFLAGS $LDFLAGS -o conftest conftest.c -lc_s -nointl &gt;/dev=
/null 2&gt; /dev/null<br>
-=C2=A0 =C2=A0[ $? -eq 0 ] &amp;&amp; LFLAGS2=3D&quot;-lc_s -nointl&quot;<b=
r>
- else<br>
-=C2=A0 =C2=A0SYSTEM=3D`uname -s 2&gt;/dev/null` || SYSTEM=3D&quot;unknown&=
quot;<br>
--- <br>
-2.35.1<br>
-<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/0001-configure-use-correct-C=
PP.patch b/meta/recipes-extended/zip/zip-3.0/0001-configure-use-correct-CPP=
.patch<br>
deleted file mode 100644<br>
index 02253f968c5..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/0001-configure-use-correct-CPP.patc=
h<br>
+++ /dev/null<br>
@@ -1,47 +0,0 @@<br>
-From 7a2729ee7f5d9b9d4a0d9b83fe641a2ab03c4ee0 Mon Sep 17 00:00:00 2001<br>
-From: Joe Slater &lt;<a href=3D"mailto:joe.slater@windriver.com" target=3D=
"_blank">joe.slater@windriver.com</a>&gt;<br>
-Date: Thu, 24 Feb 2022 17:36:59 -0800<br>
-Subject: [PATCH 1/2] configure: use correct CPP<br>
-<br>
-configure uses CPP to test that two assembler routines<br>
-can be built. Unfortunately, it will use /usr/bin/cpp<br>
-if it exists, invalidating the tests.=C2=A0 We use the $CC<br>
-passed to configure.<br>
-<br>
-Upstream-Status: Inappropriate [openembedded specific]<br>
-<br>
-Signed-off-by: Joe Slater &lt;<a href=3D"mailto:joe.slater@windriver.com" =
target=3D"_blank">joe.slater@windriver.com</a>&gt;<br>
----<br>
- unix/configure | 15 +++++++++------<br>
- 1 file changed, 9 insertions(+), 6 deletions(-)<br>
-<br>
-diff --git a/unix/configure b/unix/configure<br>
-index 73ba803..7e21070 100644<br>
---- a/unix/configure<br>
-+++ b/unix/configure<br>
-@@ -220,13 +220,16 @@ fi<br>
- echo Check for the C preprocessor<br>
- # on SVR4, cc -E does not produce correct assembler files. Need /lib/cpp.=
<br>
- CPP=3D&quot;${CC} -E&quot;<br>
-+<br>
-+# We should not change CPP for yocto builds.<br>
-+#<br>
- # solaris as(1) needs -P, maybe others as well ?<br>
--[ -f /usr/ccs/lib/cpp ] &amp;&amp; CPP=3D&quot;/usr/ccs/lib/cpp -P&quot;<=
br>
--[ -f /usr/lib/cpp ] &amp;&amp; CPP=3D/usr/lib/cpp<br>
--[ -f /lib/cpp ] &amp;&amp; CPP=3D/lib/cpp<br>
--[ -f /usr/bin/cpp ] &amp;&amp; CPP=3D/usr/bin/cpp<br>
--[ -f /xenix ] &amp;&amp; CPP=3D&quot;${CC} -E&quot;<br>
--[ -f /lynx.os ] &amp;&amp; CPP=3D&quot;${CC} -E&quot;<br>
-+# [ -f /usr/ccs/lib/cpp ] &amp;&amp; CPP=3D&quot;/usr/ccs/lib/cpp -P&quot=
;<br>
-+# [ -f /usr/lib/cpp ] &amp;&amp; CPP=3D/usr/lib/cpp<br>
-+# [ -f /lib/cpp ] &amp;&amp; CPP=3D/lib/cpp<br>
-+# [ -f /usr/bin/cpp ] &amp;&amp; CPP=3D/usr/bin/cpp<br>
-+# [ -f /xenix ] &amp;&amp; CPP=3D&quot;${CC} -E&quot;<br>
-+# [ -f /lynx.os ] &amp;&amp; CPP=3D&quot;${CC} -E&quot;<br>
- <br>
- echo &quot;#include &lt;stdio.h&gt;&quot; &gt; conftest.c<br>
- $CPP conftest.c &gt;/dev/null 2&gt;/dev/null || CPP=3D&quot;${CC} -E&quot=
;<br>
--- <br>
-2.24.1<br>
-<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/0001-fileio.c-fix-a-buffer-o=
verflow-detected-issue.patch b/meta/recipes-extended/zip/zip-3.0/0001-filei=
o.c-fix-a-buffer-overflow-detected-issue.patch<br>
deleted file mode 100644<br>
index d760dfcec5a..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/0001-fileio.c-fix-a-buffer-overflow=
-detected-issue.patch<br>
+++ /dev/null<br>
@@ -1,38 +0,0 @@<br>
-From 23b4ed82bff20c737fe2e95d5b035e92a9522ca2 Mon Sep 17 00:00:00 2001<br>
-From: Ming Liu &lt;<a href=3D"mailto:liu.ming50@gmail.com" target=3D"_blan=
k">liu.ming50@gmail.com</a>&gt;<br>
-Date: Thu, 15 May 2025 13:58:45 +0200<br>
-Subject: [PATCH] fileio.c: fix a buffer overflow detected issue<br>
-MIME-Version: 1.0<br>
-Content-Type: text/plain; charset=3DUTF-8<br>
-Content-Transfer-Encoding: 8bit<br>
-<br>
-Fix a following issue:<br>
-| *** buffer overflow detected ***: terminated<br>
-|<br>
-| zip error: Interrupted (aborting)<br>
-<br>
-Reference: <a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D216565=
3" rel=3D"noreferrer" target=3D"_blank">https://bugzilla.redhat.com/show_bu=
g.cgi?id=3D2165653</a><br>
-<br>
-Upstream-Status: Inactive-Upstream [the fix is from Redhat but not the off=
icial project]<br>
-<br>
-Signed-off-by: Ming Liu &lt;<a href=3D"mailto:liu.ming50@gmail.com" target=
=3D"_blank">liu.ming50@gmail.com</a>&gt;<br>
----<br>
- fileio.c | 2 +-<br>
- 1 file changed, 1 insertion(+), 1 deletion(-)<br>
-<br>
-diff --git a/fileio.c b/fileio.c<br>
-index 1847e62..5a2959d 100644<br>
---- a/fileio.c<br>
-+++ b/fileio.c<br>
-@@ -3502,7 +3502,7 @@ zwchar *local_to_wide_string(local_string)<br>
-=C2=A0 =C2=A0if ((wc_string =3D (wchar_t *)malloc((wsize + 1) * sizeof(wch=
ar_t))) =3D=3D NULL) {<br>
-=C2=A0 =C2=A0 =C2=A0ZIPERR(ZE_MEM, &quot;local_to_wide_string&quot;);<br>
-=C2=A0 =C2=A0}<br>
--=C2=A0 wsize =3D mbstowcs(wc_string, local_string, strlen(local_string) +=
 1);<br>
-+=C2=A0 wsize =3D mbstowcs(wc_string, local_string, wsize + 1);<br>
-=C2=A0 =C2=A0wc_string[wsize] =3D (wchar_t) 0;<br>
- <br>
-=C2=A0 =C2=A0/* in case wchar_t is not zwchar */<br>
--- <br>
-2.43.0<br>
-<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/0001-unix-configure-use-_Sta=
tic_assert-to-do-correct-dete.patch b/meta/recipes-extended/zip/zip-3.0/000=
1-unix-configure-use-_Static_assert-to-do-correct-dete.patch<br>
deleted file mode 100644<br>
index 106f246a7ce..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/0001-unix-configure-use-_Static_ass=
ert-to-do-correct-dete.patch<br>
+++ /dev/null<br>
@@ -1,96 +0,0 @@<br>
-From 9916fc6f1f93f3e092e3c6937c30dc8137c26d34 Mon Sep 17 00:00:00 2001<br>
-From: Chen Qi &lt;<a href=3D"mailto:Qi.Chen@windriver.com" target=3D"_blan=
k">Qi.Chen@windriver.com</a>&gt;<br>
-Date: Thu, 15 Jun 2023 18:31:26 +0800<br>
-Subject: [PATCH] unix/configure: use _Static_assert to do correct detectio=
n<br>
-<br>
-We&#39;re doing cross compilation, running a cross-compiled problem<br>
-on host to detemine feature is not correct. Use _Static_assert<br>
-to do the detection correctly.<br>
-<br>
-Upstream-Status: Inactive-Upstream<br>
-<br>
-Signed-off-by: Chen Qi &lt;<a href=3D"mailto:Qi.Chen@windriver.com" target=
=3D"_blank">Qi.Chen@windriver.com</a>&gt;<br>
----<br>
- unix/configure | 42 ++++++++++++------------------------------<br>
- 1 file changed, 12 insertions(+), 30 deletions(-)<br>
-<br>
-diff --git a/unix/configure b/unix/configure<br>
-index f2b3d02..f917086 100644<br>
---- a/unix/configure<br>
-+++ b/unix/configure<br>
-@@ -361,6 +361,10 @@ cat &gt; conftest.c &lt;&lt; _EOF_<br>
- #include &lt;sys/stat.h&gt;<br>
- #include &lt;unistd.h&gt;<br>
- #include &lt;stdio.h&gt;<br>
-+<br>
-+_Static_assert(sizeof((struct stat){0}.st_uid) =3D=3D 2, &quot;sizeof st_=
uid is not 16 bit&quot;);<br>
-+_Static_assert(sizeof((struct stat){0}.st_gid) =3D=3D 2, &quot;sizeof st_=
gid is not 16 bit&quot;);<br>
-+<br>
- int main()<br>
- {<br>
-=C2=A0 =C2=A0struct stat s;<br>
-@@ -385,21 +389,7 @@ if [ $? -ne 0 ]; then<br>
-=C2=A0 =C2=A0echo -- UID/GID test failed on compile - disabling old 16-bit=
 UID/GID support<br>
-=C2=A0 =C2=A0CFLAGS=3D&quot;${CFLAGS} -DUIDGID_NOT_16BIT&quot;<br>
- else<br>
--# run it<br>
--=C2=A0 ./conftest<br>
--=C2=A0 r=3D$?<br>
--=C2=A0 if [ $r -eq 1 ]; then<br>
--=C2=A0 =C2=A0 echo -- UID not 2 bytes - disabling old 16-bit UID/GID supp=
ort<br>
--=C2=A0 =C2=A0 CFLAGS=3D&quot;${CFLAGS} -DUIDGID_NOT_16BIT&quot;<br>
--=C2=A0 elif [ $r -eq 2 ]; then<br>
--=C2=A0 =C2=A0 echo -- GID not 2 bytes - disabling old 16-bit UID/GID supp=
ort<br>
--=C2=A0 =C2=A0 CFLAGS=3D&quot;${CFLAGS} -DUIDGID_NOT_16BIT&quot;<br>
--=C2=A0 elif [ $r -eq 3 ]; then<br>
--=C2=A0 =C2=A0 echo -- 16-bit UIDs and GIDs - keeping old 16-bit UID/GID s=
upport<br>
--=C2=A0 else<br>
--=C2=A0 =C2=A0 echo -- test failed - conftest returned $r - disabling old =
16-bit UID/GID support<br>
--=C2=A0 =C2=A0 CFLAGS=3D&quot;${CFLAGS} -DUIDGID_NOT_16BIT&quot;<br>
--=C2=A0 fi<br>
-+=C2=A0 echo -- 16-bit UIDs and GIDs - keeping old 16-bit UID/GID support<=
br>
- fi<br>
- <br>
- <br>
-@@ -417,6 +407,10 @@ cat &gt; conftest.c &lt;&lt; _EOF_<br>
- #include &lt;sys/stat.h&gt;<br>
- #include &lt;unistd.h&gt;<br>
- #include &lt;stdio.h&gt;<br>
-+<br>
-+_Static_assert(sizeof(off_t) &lt; 8, &quot;sizeof off_t &lt; 8 failed&quo=
t;);<br>
-+_Static_assert(sizeof((struct stat){0}.st_size) &lt; 8, &quot;sizeof st_s=
ize &lt; 8 failed&quot;);<br>
-+<br>
- int main()<br>
- {<br>
-=C2=A0 =C2=A0off_t offset;<br>
-@@ -436,24 +430,12 @@ _EOF_<br>
- # compile it<br>
- $CC -o conftest conftest.c &gt;/dev/null 2&gt;/dev/null<br>
- if [ $? -ne 0 ]; then<br>
--=C2=A0 echo -- no Large File Support<br>
-+=C2=A0 echo -- yes we have Large File Support!<br>
-+=C2=A0 CFLAGS=3D&quot;${CFLAGS} -DLARGE_FILE_SUPPORT&quot;<br>
- else<br>
--# run it<br>
--=C2=A0 ./conftest<br>
--=C2=A0 r=3D$?<br>
--=C2=A0 if [ $r -eq 1 ]; then<br>
--=C2=A0 =C2=A0 echo -- no Large File Support - no 64-bit off_t<br>
--=C2=A0 elif [ $r -eq 2 ]; then<br>
--=C2=A0 =C2=A0 echo -- no Large File Support - no 64-bit stat<br>
--=C2=A0 elif [ $r -eq 3 ]; then<br>
--=C2=A0 =C2=A0 echo -- yes we have Large File Support!<br>
--=C2=A0 =C2=A0 CFLAGS=3D&quot;${CFLAGS} -DLARGE_FILE_SUPPORT&quot;<br>
--=C2=A0 else<br>
--=C2=A0 =C2=A0 echo -- no Large File Support - conftest returned $r<br>
--=C2=A0 fi<br>
-+=C2=A0 echo -- no Large File Support<br>
- fi<br>
- <br>
--<br>
- # Check for wide char for Unicode support<br>
- # Added 11/24/2005 EG<br>
- <br>
--- <br>
-2.34.1<br>
-<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/0002-configure-support-PIC-c=
ode-build.patch b/meta/recipes-extended/zip/zip-3.0/0002-configure-support-=
PIC-code-build.patch<br>
deleted file mode 100644<br>
index 6e0879616a0..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/0002-configure-support-PIC-code-bui=
ld.patch<br>
+++ /dev/null<br>
@@ -1,34 +0,0 @@<br>
-From b0492506d2c28581193906e9d260d4f0451e2c39 Mon Sep 17 00:00:00 2001<br>
-From: Joe Slater &lt;<a href=3D"mailto:joe.slater@windriver.com" target=3D=
"_blank">joe.slater@windriver.com</a>&gt;<br>
-Date: Thu, 24 Feb 2022 17:46:03 -0800<br>
-Subject: [PATCH 2/2] configure: support PIC code build<br>
-<br>
-Disable building match.S. The code requires<br>
-relocation in .text.<br>
-<br>
-Upstream-Status: Inappropriate [openembedded specific]<br>
-<br>
-Signed-off-by: Joe Slater &lt;<a href=3D"mailto:joe.slater@windriver.com" =
target=3D"_blank">joe.slater@windriver.com</a>&gt;<br>
----<br>
- unix/configure | 5 +++--<br>
- 1 file changed, 3 insertions(+), 2 deletions(-)<br>
-<br>
-diff --git a/unix/configure b/unix/configure<br>
-index 7e21070..1bc698b 100644<br>
---- a/unix/configure<br>
-+++ b/unix/configure<br>
-@@ -242,8 +242,9 @@ if eval &quot;$CPP match.S &gt; _match.s 2&gt;/dev/nul=
l&quot;; then<br>
-=C2=A0 =C2=A0if test ! -s _match.s || grep error &lt; _match.s &gt; /dev/n=
ull; then<br>
-=C2=A0 =C2=A0 =C2=A0:<br>
-=C2=A0 =C2=A0elif eval &quot;$CC -c _match.s &gt;/dev/null 2&gt;/dev/null&=
quot; &amp;&amp; [ -f _match.o ]; then<br>
--=C2=A0 =C2=A0 CFLAGS=3D&quot;${CFLAGS} -DASMV&quot;<br>
--=C2=A0 =C2=A0 OBJA=3D&quot;match.o&quot;<br>
-+=C2=A0 =C2=A0 # disable match.S for PIC code<br>
-+=C2=A0 =C2=A0 # CFLAGS=3D&quot;${CFLAGS} -DASMV&quot;<br>
-+=C2=A0 =C2=A0 # OBJA=3D&quot;match.o&quot;<br>
-=C2=A0 =C2=A0 =C2=A0echo &quot;int foo() { return 0;}&quot; &gt; conftest.=
c<br>
-=C2=A0 =C2=A0 =C2=A0$CC -c conftest.c &gt;/dev/null 2&gt;/dev/null<br>
-=C2=A0 =C2=A0 =C2=A0echo Check if compiler generates underlines<br>
--- <br>
-2.24.1<br>
-<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/10-remove-build-date.patch b=
/meta/recipes-extended/zip/zip-3.0/10-remove-build-date.patch<br>
deleted file mode 100644<br>
index 6fd04df1c6f..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/10-remove-build-date.patch<br>
+++ /dev/null<br>
@@ -1,19 +0,0 @@<br>
-From: Santiago Vila &lt;<a href=3D"mailto:sanvila@debian.org" target=3D"_b=
lank">sanvila@debian.org</a>&gt;<br>
-Subject: Remove (optional) build date to make the build reproducible<br>
-Bug-Debian: <a href=3D"http://bugs.debian.org/779042" rel=3D"noreferrer" t=
arget=3D"_blank">http://bugs.debian.org/779042</a><br>
-<br>
-Upstream-Status: Inactive-Upstream [no upstream]<br>
-<br>
-Signed-off-by: Joshua Watt &lt;<a href=3D"mailto:JPEWhacker@gmail.com" tar=
get=3D"_blank">JPEWhacker@gmail.com</a>&gt;<br>
-<br>
---- a/unix/unix.c<br>
-+++ b/unix/unix.c<br>
-@@ -1020,7 +1020,7 @@<br>
- <br>
- <br>
- /* Define the compile date string */<br>
--#ifdef __DATE__<br>
-+#if 0<br>
- #=C2=A0 define COMPILE_DATE &quot; on &quot; __DATE__<br>
- #else<br>
- #=C2=A0 define COMPILE_DATE &quot;&quot;<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch b/meta/=
recipes-extended/zip/zip-3.0/CVE-2018-13410.patch<br>
deleted file mode 100644<br>
index 81c1f13286e..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch<br>
+++ /dev/null<br>
@@ -1,24 +0,0 @@<br>
-From: Florent &#39;Skia&#39; Jacquet &lt;<a href=3D"mailto:florent.jacquet=
@canonical.com" target=3D"_blank">florent.jacquet@canonical.com</a>&gt;<br>
-Subject: Fix buffer overflow when using &#39;-T -TT&#39;<br>
-Bug-Debian: <a href=3D"https://bugs.debian.org/1093629" rel=3D"noreferrer"=
 target=3D"_blank">https://bugs.debian.org/1093629</a><br>
-Bug-Ubuntu: <a href=3D"https://launchpad.net/bugs/2093024" rel=3D"noreferr=
er" target=3D"_blank">https://launchpad.net/bugs/2093024</a><br>
-Forwarded: <a href=3D"https://sourceforge.net/p/infozip/bugs/81/" rel=3D"n=
oreferrer" target=3D"_blank">https://sourceforge.net/p/infozip/bugs/81/</a>=
<br>
-<br>
-strlen(unzip_path) + strlen(zipname) + &quot; &quot; + &quot;&#39;&quot; +=
 &quot;&#39;&quot; + &#39;\0&#39;<br>
-The additional space required in the `cmd` buffer is 4, not 3.<br>
-<br>
-CVE: CVE-2018-13410<br>
-Upstream-Status: Inactive-Upstream [lastrelease: 2008]<br>
-Signed-off-by: Peter Marko &lt;<a href=3D"mailto:peter.marko@siemens.com" =
target=3D"_blank">peter.marko@siemens.com</a>&gt;<br>
-<br>
---- a/zip.c<br>
-+++ b/zip.c<br>
-@@ -1437,7 +1437,7 @@<br>
-=C2=A0 =C2=A0 =C2=A0/* Replace first {} with archive name.=C2=A0 If no {} =
append name to string. */<br>
-=C2=A0 =C2=A0 =C2=A0here =3D strstr(unzip_path, &quot;{}&quot;);<br>
- <br>
--=C2=A0 =C2=A0 if ((cmd =3D malloc(strlen(unzip_path) + strlen(zipname) + =
3)) =3D=3D NULL) {<br>
-+=C2=A0 =C2=A0 if ((cmd =3D malloc(strlen(unzip_path) + strlen(zipname) + =
4)) =3D=3D NULL) {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ziperr(ZE_MEM, &quot;building command string fo=
r testing archive&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0}<br>
- <br>
diff --git a/meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch b/meta=
/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch<br>
deleted file mode 100644<br>
index dc33f3c2b05..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch<br>
+++ /dev/null<br>
@@ -1,235 +0,0 @@<br>
-From: Paul Marquess &lt;<a href=3D"mailto:pmqs@outlook.com" target=3D"_bla=
nk">pmqs@outlook.com</a>&gt;<br>
-Subject: Fix command injection issue<br>
-Bug-Debian: <a href=3D"https://bugs.debian.org/1143866" rel=3D"noreferrer"=
 target=3D"_blank">https://bugs.debian.org/1143866</a><br>
-X-Debian-version: 3.0-16<br>
-<br>
-CVE: CVE-2026-130335<br>
-Upstream-Status: Inactive-Upstream [lastrelease: 2008]<br>
-Signed-off-by: Peter Marko &lt;<a href=3D"mailto:peter.marko@siemens.com" =
target=3D"_blank">peter.marko@siemens.com</a>&gt;<br>
-<br>
---- a/zip.c<br>
-+++ b/zip.c<br>
-@@ -122,6 +122,7 @@<br>
- <br>
- local void freeup=C2=A0 OF((void));<br>
- local int=C2=A0 finish=C2=A0 OF((int));<br>
-+local char *quote_arg(char *instring);<br>
- #if (!defined(MACOS) &amp;&amp; !defined(WINDLL))<br>
- local void handler OF((int));<br>
- local void license OF((void));<br>
-@@ -1323,6 +1324,134 @@<br>
-=C2=A0 =C2=A0return 1;<br>
- }<br>
- <br>
-+<br>
-+/* quote_arg()<br>
-+ *<br>
-+ * Add quotation and/or escapes to a shell (VMS: DCL) argument string<br>
-+ * appropriate to the local operating system or shell=C2=A0 (Unix, Window=
s,<br>
-+ * etc.).=C2=A0 This is mainly used to build the command line to pass to<=
br>
-+ * UnZip (or other application when -TT used) to test an archive.<br>
-+ * Return malloc()&#39;d result.<br>
-+ *<br>
-+ *=C2=A0 =C2=A0 All:=C2=A0 =C2=A0 =C2=A0Add &quot; at beginning and end.<=
br>
-+ *=C2=A0 =C2=A0 MSDOS:=C2=A0 =C2=A0% -&gt; &quot;^%&quot;<br>
-+ *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; -&gt; \&quot;&qu=
ot;<br>
-+ *=C2=A0 =C2=A0 Unix:=C2=A0 =C2=A0 ! -&gt; &quot;&#39;!&#39;&quot;<br>
-+ *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$ -&gt; \$<br>
-+ *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\ -&gt; \\<br>
-+ *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0` -&gt; \`<br>
-+ *=C2=A0 =C2=A0 Non-VMS: &quot; -&gt; \&quot;<br>
-+ *=C2=A0 =C2=A0 VMS:=C2=A0 =C2=A0 =C2=A0&quot; -&gt; &quot;&quot;&quot;<b=
r>
-+ *<br>
-+ * On VMS, quoted double apostrophes are also special.=C2=A0 Currently no=
t<br>
-+ * handled.=C2=A0 (How?=C2=A0 Quotation marks are needed for (upper-)case=
<br>
-+ * preservation.=C2=A0 Double apostrophes in quotation marks are interpre=
ted<br>
-+ * (symbol evaluation).=C2=A0 SMS sees no way to handle &quot;fr&#39;&#39=
;ed&quot;.=C2=A0 &quot;fr&#39;&quot;&quot;&#39;ed&quot;<br>
-+ * becomes &gt;fr&#39;&quot;&#39;ed&lt;, for example.)=C2=A0 Not a proble=
m for file specs, but<br>
-+ * imposes a restriction on passwords.<br>
-+ */<br>
-+#ifndef NO_PROTO<br>
-+local char *quote_arg(char *instring)<br>
-+#else<br>
-+local char *quote_arg(instring)<br>
-+=C2=A0 char *instring;<br>
-+#endif<br>
-+{<br>
-+=C2=A0 int i;<br>
-+=C2=A0 int j;<br>
-+=C2=A0 char *tempstring;<br>
-+=C2=A0 char *outstring;<br>
-+=C2=A0 char c;<br>
-+<br>
-+=C2=A0 if (instring =3D=3D NULL)<br>
-+=C2=A0 =C2=A0 return NULL;<br>
-+<br>
-+# ifdef MSDOS<br>
-+#=C2=A0 define QA_FACTOR 4=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Wo=
rst case (MSDOS): % -&gt; &quot;^%&quot;=C2=A0 */<br>
-+<br>
-+# else /* not MSDOS */<br>
-+#=C2=A0 ifdef VMS<br>
-+#=C2=A0 =C2=A0define QA_FACTOR 3=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
/* Worst case (VMS): &quot; -&gt; &quot;&quot;&quot;=C2=A0 */<br>
-+<br>
-+#=C2=A0 else /* not MSDOS or VMS */<br>
-+#=C2=A0 =C2=A0define QA_FACTOR 5=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
/* Worst case (Unix): ! -&gt; &quot;&#39;!&#39;&quot;=C2=A0 */<br>
-+#=C2=A0 endif /* VMS [else] */<br>
-+# endif /* MSDOS [else] */<br>
-+<br>
-+# define QA_INCR 2=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
/* Surrounding quotation marks. */<br>
-+<br>
-+=C2=A0 i =3D QA_FACTOR * (int)strlen(instring) + QA_INCR + 1;<br>
-+=C2=A0 if ((tempstring =3D (char *)malloc(i)) =3D=3D NULL) {<br>
-+=C2=A0 =C2=A0 ZIPERR(ZE_MEM, &quot;quote_arg&quot;);<br>
-+=C2=A0 }<br>
-+<br>
-+=C2=A0 j =3D 0;<br>
-+<br>
-+=C2=A0 tempstring[j++] =3D &#39;\&quot;&#39;;=C2=A0 =C2=A0 =C2=A0 =C2=A0/=
* Surrounding quotation mark (start). */<br>
-+<br>
-+=C2=A0 for (i =3D 0; instring[i]; i++) {<br>
-+=C2=A0 =C2=A0 c =3D instring[i];<br>
-+<br>
-+# ifdef MSDOS /* or Windows */<br>
-+=C2=A0 =C2=A0 if (c =3D=3D &#39;%&#39;)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0/* Percent. */<br>
-+=C2=A0 =C2=A0 {<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;&quot;&#39;;=C2=A0 =C2=A0 /=
* Add (closing) quotation mark. */<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;^&#39;;=C2=A0 =C2=A0 /* Add=
 caret escape. */<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;%&#39;;=C2=A0 =C2=A0 /* Ori=
ginal character (%). */<br>
-+=C2=A0 =C2=A0 =C2=A0 c =3D &#39;&quot;&#39;;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Prepare (re-opening) quotation mark. =
*/<br>
-+=C2=A0 =C2=A0 }<br>
-+=C2=A0 =C2=A0 else if (c =3D=3D &#39;&quot;&#39;)=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* Quotation mark. */<br>
-+=C2=A0 =C2=A0 {<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;\\&#39;;=C2=A0 =C2=A0/* Add=
 backslash (escape). */<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;&quot;&#39;;=C2=A0 =C2=A0 /=
* Add quote (acts as closing and literal). */<br>
-+=C2=A0 =C2=A0 }<br>
-+# else /* not def MSDOS */<br>
-+<br>
-+#=C2=A0 ifdef VMS<br>
-+=C2=A0 =C2=A0 if (c =3D=3D &#39;&quot;&#39;)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Quotation mark. */<br>
-+=C2=A0 =C2=A0 {<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;&quot;&#39;;=C2=A0 =C2=A0 /=
* Add two quotation marks. */<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;&quot;&#39;;<br>
-+=C2=A0 =C2=A0 }<br>
-+#=C2=A0 else /* not def VMS */<br>
-+<br>
-+=C2=A0 =C2=A0 /* UNIX is default for others */<br>
-+<br>
-+=C2=A0 =C2=A0 if (c =3D=3D &#39;&quot;&#39;)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Quotation mark. */<br>
-+=C2=A0 =C2=A0 {<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;\\&#39;;=C2=A0 =C2=A0/* Add=
 backslash (escape). */<br>
-+=C2=A0 =C2=A0 }<br>
-+=C2=A0 =C2=A0 else if (c =3D=3D &#39;!&#39;)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 /* Exclamation.=C2=A0 (Inefficient.) */<br>
-+=C2=A0 =C2=A0 {<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;&quot;&#39;;=C2=A0 =C2=A0 /=
* Add (closing) quotation mark. */<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;\&#39;&#39;;=C2=A0 =C2=A0/*=
 Add (opening) apostrophe. */<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;!&#39;;=C2=A0 =C2=A0 /* Ori=
ginal character (!). */<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;\&#39;&#39;;=C2=A0 =C2=A0/*=
 Add (closing) apostrophe. */<br>
-+=C2=A0 =C2=A0 =C2=A0 c =3D &#39;&quot;&#39;;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Prepare (re-opening) quotation mark. =
*/<br>
-+=C2=A0 =C2=A0 }<br>
-+=C2=A0 =C2=A0 else if ((c =3D=3D &#39;$&#39;) ||=C2=A0 =C2=A0 =C2=A0 /* D=
ollar sign. */<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(c =3D=3D &#39;`&#39;) ||=
=C2=A0 =C2=A0 =C2=A0 /* Grave accent (backtick). */<br>
-+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(c =3D=3D &#39;\\&#39;))=
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Backslash. */<br>
-+=C2=A0 =C2=A0 {<br>
-+=C2=A0 =C2=A0 =C2=A0 tempstring[j++] =3D &#39;\\&#39;;=C2=A0 =C2=A0/* Add=
 backslash (escape). */<br>
-+=C2=A0 =C2=A0 }<br>
-+<br>
-+#=C2=A0 endif /* def VMS [else] */<br>
-+# endif /* def MSDOS [else] */<br>
-+<br>
-+=C2=A0 =C2=A0 tempstring[j++] =3D c;=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Origin=
al (or other last) character. */<br>
-+=C2=A0 }<br>
-+<br>
-+=C2=A0 tempstring[j++] =3D &#39;\&quot;&#39;;=C2=A0 =C2=A0 =C2=A0 =C2=A0/=
* Surrounding quotation mark (end). */<br>
-+<br>
-+=C2=A0 tempstring[j] =3D &#39;\0&#39;;<br>
-+=C2=A0 /* outstring =3D string_dup(tempstring, &quot;quote_arg&quot;, NO_=
FLUFF); */<br>
-+=C2=A0 outstring =3D strdup(tempstring);<br>
-+=C2=A0 free(tempstring);<br>
-+<br>
-+=C2=A0 return outstring;<br>
-+}<br>
-+<br>
- local void check_zipfile(zipname, zippath)<br>
-=C2=A0 =C2=A0char *zipname;<br>
-=C2=A0 =C2=A0char *zippath;<br>
-@@ -1424,11 +1553,15 @@<br>
- <br>
- #else /* (MSDOS &amp;&amp; !__GO32__) || __human68k__ */<br>
-=C2=A0 =C2=A0char *cmd;<br>
-+=C2=A0 char *qzipname;<br>
-=C2=A0 =C2=A0int result;<br>
- <br>
-=C2=A0 =C2=A0/* Tell picky compilers to shut up about unused variables */<=
br>
-=C2=A0 =C2=A0zippath =3D zippath;<br>
- <br>
-+=C2=A0 /* Quote each arg (and add appropriate escapes). */<br>
-+=C2=A0 qzipname =3D quote_arg(zipname);<br>
-+<br>
-=C2=A0 =C2=A0if (unzip_path) {<br>
-=C2=A0 =C2=A0 =C2=A0/* user gave us a path to some unzip (may not be UnZip=
) */<br>
-=C2=A0 =C2=A0 =C2=A0char *here;<br>
-@@ -1437,7 +1570,7 @@<br>
-=C2=A0 =C2=A0 =C2=A0/* Replace first {} with archive name.=C2=A0 If no {} =
append name to string. */<br>
-=C2=A0 =C2=A0 =C2=A0here =3D strstr(unzip_path, &quot;{}&quot;);<br>
- <br>
--=C2=A0 =C2=A0 if ((cmd =3D malloc(strlen(unzip_path) + strlen(zipname) + =
4)) =3D=3D NULL) {<br>
-+=C2=A0 =C2=A0 if ((cmd =3D malloc(strlen(unzip_path) + strlen(qzipname) +=
 4)) =3D=3D NULL) {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ziperr(ZE_MEM, &quot;building command string fo=
r testing archive&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0}<br>
- <br>
-@@ -1447,32 +1580,20 @@<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0strcpy(cmd, unzip_path);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0cmd[len] =3D &#39;\0&#39;;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0strcat(cmd, &quot; &quot;);<br>
--# ifdef UNIX<br>
--=C2=A0 =C2=A0 =C2=A0 strcat(cmd, &quot;&#39;&quot;);=C2=A0 =C2=A0 /* acce=
pt space or $ in name */<br>
--=C2=A0 =C2=A0 =C2=A0 strcat(cmd, zipname);<br>
--=C2=A0 =C2=A0 =C2=A0 strcat(cmd, &quot;&#39;&quot;);<br>
--# else<br>
--=C2=A0 =C2=A0 =C2=A0 strcat(cmd, zipname);<br>
--# endif<br>
-+=C2=A0 =C2=A0 =C2=A0 strcat(cmd, qzipname);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0strcat(cmd, &quot; &quot;);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0strcat(cmd, here + 2);<br>
-=C2=A0 =C2=A0 =C2=A0} else {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0/* No {} so append temp name to end */<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0strcpy(cmd, unzip_path);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0strcat(cmd, &quot; &quot;);<br>
--# ifdef UNIX<br>
--=C2=A0 =C2=A0 =C2=A0 strcat(cmd, &quot;&#39;&quot;);=C2=A0 =C2=A0 /* acce=
pt space or $ in name */<br>
--=C2=A0 =C2=A0 =C2=A0 strcat(cmd, zipname);<br>
--=C2=A0 =C2=A0 =C2=A0 strcat(cmd, &quot;&#39;&quot;);<br>
--# else<br>
--=C2=A0 =C2=A0 =C2=A0 strcat(cmd, zipname);<br>
--# endif<br>
-+=C2=A0 =C2=A0 =C2=A0 strcat(cmd, qzipname);<br>
-=C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0free(unzip_path);<br>
-=C2=A0 =C2=A0 =C2=A0unzip_path =3D NULL;<br>
- <br>
-=C2=A0 =C2=A0} else {<br>
--=C2=A0 =C2=A0 if ((cmd =3D malloc(20 + strlen(zipname))) =3D=3D NULL) {<b=
r>
-+=C2=A0 =C2=A0 if ((cmd =3D malloc(20 + strlen(qzipname))) =3D=3D NULL) {<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ziperr(ZE_MEM, &quot;building command string fo=
r testing archive&quot;);<br>
-=C2=A0 =C2=A0 =C2=A0}<br>
- <br>
-@@ -1484,15 +1605,12 @@<br>
-=C2=A0 =C2=A0 =C2=A0if (check_unzip_version(&quot;unzip&quot;) =3D=3D 0)<b=
r>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ZIPERR(ZE_TEST, zipfile);<br>
- <br>
--# ifdef UNIX<br>
--=C2=A0 =C2=A0 strcat(cmd, &quot;&#39;&quot;);=C2=A0 =C2=A0 /* accept spac=
e or $ in name */<br>
--=C2=A0 =C2=A0 strcat(cmd, zipname);<br>
--=C2=A0 =C2=A0 strcat(cmd, &quot;&#39;&quot;);<br>
--# else<br>
--=C2=A0 =C2=A0 strcat(cmd, zipname);<br>
--# endif<br>
-+=C2=A0 =C2=A0 strcat(cmd, qzipname);<br>
-=C2=A0 =C2=A0}<br>
- <br>
-+=C2=A0 if (qzipname)<br>
-+=C2=A0 =C2=A0 free(qzipname);<br>
-+<br>
-=C2=A0 =C2=A0result =3D system(cmd);<br>
- # ifdef VMS<br>
-=C2=A0 =C2=A0/* Convert success severity to 0, others to non-zero. */<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/fix-security-format.patch b/=
meta/recipes-extended/zip/zip-3.0/fix-security-format.patch<br>
deleted file mode 100644<br>
index f85fddbc60b..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/fix-security-format.patch<br>
+++ /dev/null<br>
@@ -1,42 +0,0 @@<br>
-zip: Fixing security formatting issues<br>
-<br>
-Fix security formatting issues related to printing without NULL argument<b=
r>
-<br>
-zip.c: In function &#39;help_extended&#39;:<br>
-zip.c:1031:5: error: format not a string literal and no format arguments [=
-Werror=3Dformat-security]<br>
-=C2=A0 =C2=A0 =C2=A0printf(text[i]);<br>
-=C2=A0 =C2=A0 =C2=A0^<br>
-zip.c: In function &#39;version_info&#39;:<br>
-zip.c:1228:5: error: format not a string literal and no format arguments [=
-Werror=3Dformat-security]<br>
-=C2=A0 =C2=A0 =C2=A0printf(cryptnote[i]);<br>
-=C2=A0 =C2=A0 =C2=A0^<br>
-<br>
-[YOCTO #9552]<br>
-[<a href=3D"https://bugzilla.yoctoproject.org/show_bug.cgi?id=3D9552" rel=
=3D"noreferrer" target=3D"_blank">https://bugzilla.yoctoproject.org/show_bu=
g.cgi?id=3D9552</a>]<br>
-<br>
-Upstream-Status: Inactive-Upstream [need a new release]<br>
-<br>
-Signed-off-by: Edwin Plauchu &lt;<a href=3D"mailto:edwin.plauchu.camacho@i=
ntel.com" target=3D"_blank">edwin.plauchu.camacho@intel.com</a>&gt;<br>
-<br>
-diff --git a/zip.c b/zip.c<br>
-index 439821f..d7da768 100644<br>
---- a/zip.c<br>
-+++ b/zip.c<br>
-@@ -1028,7 +1028,7 @@ local void help_extended()<br>
- <br>
-=C2=A0 =C2=A0for (i =3D 0; i &lt; sizeof(text)/sizeof(char *); i++)<br>
-=C2=A0 =C2=A0{<br>
--=C2=A0 =C2=A0 printf(text[i]);<br>
-+=C2=A0 =C2=A0 fputs(text[i],stdout);<br>
-=C2=A0 =C2=A0 =C2=A0putchar(&#39;\n&#39;);<br>
-=C2=A0 =C2=A0}<br>
- #ifdef DOS<br>
-@@ -1225,7 +1225,7 @@ local void version_info()<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0CR_MAJORVER, CR_MINORVER, =
CR_BETA_VER, CR_VERSION_DATE);<br>
-=C2=A0 =C2=A0for (i =3D 0; i &lt; sizeof(cryptnote)/sizeof(char *); i++)<b=
r>
-=C2=A0 =C2=A0{<br>
--=C2=A0 =C2=A0 printf(cryptnote[i]);<br>
-+=C2=A0 =C2=A0 fputs(cryptnote[i],stdout);<br>
-=C2=A0 =C2=A0 =C2=A0putchar(&#39;\n&#39;);<br>
-=C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0++i;=C2=A0 /* crypt support means there IS at least one compi=
lation option */<br>
diff --git a/meta/recipes-extended/zip/zip-3.0/zipnote-crashes-with-segfaul=
t.patch b/meta/recipes-extended/zip/zip-3.0/zipnote-crashes-with-segfault.p=
atch<br>
deleted file mode 100644<br>
index 77ade40a04a..00000000000<br>
--- a/meta/recipes-extended/zip/zip-3.0/zipnote-crashes-with-segfault.patch=
<br>
+++ /dev/null<br>
@@ -1,22 +0,0 @@<br>
-Close the correct file descriptor<br>
-<br>
-<a href=3D"https://bugs.archlinux.org/task/47713" rel=3D"noreferrer" targe=
t=3D"_blank">https://bugs.archlinux.org/task/47713</a><br>
-<br>
-Signed-off-by: Jate Sujjavanich &lt;<a href=3D"mailto:jatedev@gmail.com" t=
arget=3D"_blank">jatedev@gmail.com</a>&gt;<br>
-<br>
-Upstream-Status: Inactive-Upstream [no upstream]<br>
-<br>
-diff --git a/zipnote.c b/zipnote.c<br>
-index 5e02cb6..996f012 100644<br>
---- a/zipnote.c<br>
-+++ b/zipnote.c<br>
-@@ -661,7 +661,7 @@ char **argv;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
/* command line tokens */<br>
-=C2=A0 =C2=A0 =C2=A0if ((r =3D zipcopy(z)) !=3D ZE_OK)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0ziperr(r, &quot;was copying an entry&quot;);<br=
>
-=C2=A0 =C2=A0}<br>
--=C2=A0 fclose(x);<br>
-+=C2=A0 fclose(in_file);<br>
- <br>
-=C2=A0 =C2=A0/* Write central directory and end of central directory with =
new comments */<br>
-=C2=A0 =C2=A0if ((c =3D zftello(y)) =3D=3D (zoff_t)-1)=C2=A0 =C2=A0 /* get=
 start of central */<br>
-=C2=A0 =C2=A0<br>
diff --git a/meta/recipes-extended/zip/<a href=3D"http://zip_3.0.bb" rel=3D=
"noreferrer" target=3D"_blank">zip_3.0.bb</a> b/meta/recipes-extended/zip/<=
a href=3D"http://zip_3.0.bb" rel=3D"noreferrer" target=3D"_blank">zip_3.0.b=
b</a><br>
deleted file mode 100644<br>
index fa85ed9699a..00000000000<br>
--- a/meta/recipes-extended/zip/<a href=3D"http://zip_3.0.bb" rel=3D"norefe=
rrer" target=3D"_blank">zip_3.0.bb</a><br>
+++ /dev/null<br>
@@ -1,55 +0,0 @@<br>
-SUMMARY =3D &quot;Compressor/archiver for creating and modifying .zip file=
s&quot;<br>
-HOMEPAGE =3D &quot;<a href=3D"http://www.info-zip.org" rel=3D"noreferrer" =
target=3D"_blank">http://www.info-zip.org</a>&quot;<br>
-DESCRIPTION =3D &quot;Info-ZIP&#39;s purpose is to provide free, portable,=
 high-quality versions of the Zip and UnZip compressor-archiver utilities t=
hat are compatible with the DOS-based PKZIP by PKWARE, Inc.&quot;<br>
-SECTION =3D &quot;console/utils&quot;<br>
-<br>
-LICENSE =3D &quot;Info-ZIP&quot;<br>
-LIC_FILES_CHKSUM =3D &quot;file://LICENSE;md5=3D04d43c5d70b496c032308106e2=
6ae17d&quot;<br>
-<br>
-S =3D &quot;${UNPACKDIR}/zip30&quot;<br>
-<br>
-SRC_URI =3D &quot;${SOURCEFORGE_MIRROR}/infozip/Zip%203.x%20%28latest%29/3=
.0/zip30.tar.gz \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://fix-security-format.patch =
\<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://10-remove-build-date.patch=
 \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://zipnote-crashes-with-segfa=
ult.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0001-configure-use-correct=
-CPP.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0002-configure-support-PIC=
-code-build.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0001-configure-Use-CFLAGS-=
and-LDFLAGS-when-doing-link-tes.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0001-configure-Specify-cor=
rect-function-signatures-and-de.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0001-unix-configure-use-_S=
tatic_assert-to-do-correct-dete.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0001-configure-Include-dir=
ent.h-for-closedir-opendir-APIs.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0001-fileio.c-fix-a-buffer=
-overflow-detected-issue.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://CVE-2018-13410.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://CVE-2026-130335.patch \<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;<br>
-UPSTREAM_VERSION_UNKNOWN =3D &quot;1&quot;<br>
-<br>
-SRC_URI[sha256sum] =3D &quot;f0e8bb1f9b7eb0b01285495a2699df3a4b766784c1765=
a8f1aeedf63c0806369&quot;<br>
-<br>
-CVE_STATUS[CVE-2018-13684] =3D &quot;cpe-incorrect: Not for zip but for sm=
art contract implementation for it&quot;<br>
-<br>
-# zip.inc sets CFLAGS, but what Makefile actually uses is<br>
-# CFLAGS_NOOPT.=C2=A0 It will also force -O3 optimization, overriding<br>
-# whatever we set.<br>
-EXTRA_OEMAKE =3D &quot;&#39;CC=3D${CC}&#39; &#39;BIND=3D${CC}&#39; &#39;AS=
=3D${CC} -c&#39; &#39;CPP=3D${CPP}&#39; \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;CFLAGS=3D-I. -=
DUNIX ${CFLAGS}&#39; \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;CFLAGS_NOOPT=
=3D-I. -DUNIX ${CFLAGS}&#39; \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;INSTALL=3Dinst=
all&#39; &#39;INSTALL_D=3Dinstall -d&#39; \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;BINFLAGS=3D075=
5&#39;&quot;<br>
-<br>
-do_compile() {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0oe_runmake -f unix/Makefile flags IZ_BZIP2=3Dno=
_such_directory<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0sed -i &#39;s#LFLAGS1=3D&quot;&quot;#LFLAGS1=3D=
&quot;${LDFLAGS}&quot;#&#39; flags<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0oe_runmake -f unix/Makefile generic IZ_BZIP2=3D=
no_such_directory<br>
-}<br>
-<br>
-do_install() {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0oe_runmake -f unix/Makefile prefix=3D${D}${pref=
ix} \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 BINDIR=3D${=
D}${bindir} MANDIR=3D${D}${mandir}/man1 \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 install<br>
-}<br>
-<br>
-BBCLASSEXTEND =3D &quot;native&quot;<br>
-<br>
-# exclude version 2.3.2 which triggers a false positive<br>
-UPSTREAM_CHECK_REGEX =3D &quot;^zip(?P&lt;pver&gt;(?!232).+)\.tgz&quot;<br=
>
-- <br>
2.43.0<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#251729): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/251729" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/251729</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122532884/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122532884/1686489</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:alex.kanavin@gmail.com" ta=
rget=3D"_blank">alex.kanavin@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--0000000000008b8848066191a298--
