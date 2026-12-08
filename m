Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11660.1796735364396569457
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 05:09:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iXTSAef8;
 spf=pass (domain: gmail.com, ip: 209.85.221.177, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f02c224215so595361e0c.0
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 05:09:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796735363; cv=none;
        d=google.com; s=arc-20260327;
        b=qNoqH6ZkgxkxfxTYhDG/t6VIbhsWNC3CrrhRtnPHSgB8i76vn+3g8Ju/oopztEi0la
         BvqzQlflMzPeVECFpR65sPfRP6aZbQEpQDPQ/16vLFMwcSYWV+OQxB5E6+qdzeyvrEfp
         qLckmndrDYMcQibHlJtusEKTjnBJVvmEgWPXsC+pT2QoQgNhIWDRNT2l4HV5cqxIWFrN
         G/QKz4L2WReayl1+MRt3teDGBo1uMDXrPXIJubtSO5F1y/KnNZhvnY4LHVctDbkTj+6n
         OAfmC/9tZPgv62s3WZIwuSrV5e9G8FIDjqbH/PJKR2tMG0yQGn4ORuYGGbx3fxTMl+Ay
         VpGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=phsJr3fC6SlVGLbQoJJ1TU4wJB0o+KTVStHWqLNhBiM=;
        fh=u7DaOqCi5k2q0Suq/D3lK68dJ+p+JBxZXj4cheM0pQM=;
        b=aLUljnHPj+GFe3hMALVcFnhOgiOvoZ8ineYIZjCBNH4YM7Ghmc5YNKbTiJq5auCmck
         uexkI2JuGpk2gNnfyauJCE0mu+zfOmDdWqgn+9U8WZD8u3sPhJMUnV73GVwjJ2wSKQyk
         GTUmQD4JGnOVsMaIXQ32W02JxzexmJSgmyFSby5/O8/VmLmnNB4D2X0D1bYXBZJIVNB6
         uslPy9NItRST5jT27j33zaXi9eMzglm++xR04bL5y6HUGi3ebkFJmwr/uFM1Zk5xRtIe
         +40lnhdhWeD8ZnlElSzjzLNPM0gNTTYx3jnS49aN1iGT1i0AaZzzsn83rZvctRyx74CI
         ZCxQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735363; x=1797340163; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=phsJr3fC6SlVGLbQoJJ1TU4wJB0o+KTVStHWqLNhBiM=;
        b=iXTSAef8NBMHvURmjhKMKRFc6F5w1bJswR5USK53CPi0pPmVAkdYAZj2P7eDYS0My5
         ll54tnp5fTpeq3nk+BQxJrSWTsS+aj4P9KAnFMIaXkqrcoWyZjEOoTn3Bgj3n5yKNzN5
         vfm93f3jG3aob/z4rZnsewdEsLQnCUWvNSGyuS2wvbG1oK1X2QWUdeO2yVCKPapovrUt
         IV0w8DIKyuPMeZAGet+/4tlD7aMuCPAXRgnFyLJvPQ32ReGe8V47Mu+rE8dJLNJ1ujdp
         oTINhwZ7vszomnIvtpLFmx7Tx8Nrh7PitVSHOfeEEEJqRPP8PmW/3SuVhWdAmvhBzRH0
         izVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735363; x=1797340163;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=phsJr3fC6SlVGLbQoJJ1TU4wJB0o+KTVStHWqLNhBiM=;
        b=fYERG+EGw/si4XUO64XZagWSjs0RTPM6lzTX5452NHloscNklLOvwvQGI+hpTU02x6
         bMtRVihIgBjNik3e7QpKrDXx4acPhKuSsCDfwhdAyZ0mwMwKSlXoI2mq5wOFCkEvtnjp
         bHWggZ7HuwqKWorcBICYFaP4XS5jV7qBKhRbq4OMIoyccGde1+l3FOSfPWp9VKuBtb4W
         zgg1KEgd1OYMX/ke7ScyJ3ecNmPhym5CuIDrkSLfQCCDLguK1d0vV5gAQvEp3zA+Tc5r
         0EcHWvjJqm7t1mfyLKfkG/q2IvRXlFshtmaKPYsM5AoAGlzohB1aMJ1MHvL1q0NEa9If
         v1rw==
X-Gm-Message-State: AB4q+uH8I7esSyJyMELAMdx2nrjgJg2l33oWKylH6Jxb67p0tlz7NoRP
	/c2FAJOf9we9Mu73Vst7bYEMp7UwY+6etUpeNAPbnEY7IwU+qOXhjetvq17Q0UAsivDxHUBROnV
	2HQopdR7LmKGfMSmk35TB3IumAbcp5SXnbO8RTbU=
X-Gm-Gg: AZFdTZeMweGi3K6Q911FqaGc14W4YzGTLsonZXZGfFkfg3KlvfLZdgJOhuey639Lvz+
	zfLjfzXQ2d293xG5CVq74hljRug69wJ7Rg3+/BUPErSRqsVE7K9r5KZvWJFiZT8FHmLgxsB61v4
	dgYLfwSdsjnFwHam+Xi2NKEDPK++26ndMX4VyKzrxby3RasaWfNX1ybCQcXddr6PJ5pgFlWQRnn
	ZBymo7OF2N5zF8etoybg+PtDPXQtbkXItZmo97wUqYTEb1i5jCf10bXt+F94NFNmtIJmZOWc57K
	1+B/cbX56mLNhY6OfEgGYby/wO/ynwarCvg8JJbO87rOdkvlVT6moY1hHRPSkuBdCV+HEL6EpWL
	iEHnEiiMlEyLzHpG6Nc25fO02EfblF4o0BsRsA2N7p+bUDI6D3a6B5KTQotlqsEn1SSM6wVX4zA
	6ETS9yg/wEbCjOq/rolqtyH+9q1o0gCqP+WhU+17DStSE/HYO6VhEh8g==
X-Received: by 2002:a05:6122:1350:b0:5ea:f169:946f with SMTP id
 71dfb90a1353d-5f047be58c1mr1756727e0c.8.1796735363136; Tue, 08 Dec 2026
 05:09:23 -0800 (PST)
MIME-Version: 1.0
References: <20261208055321.811754-1-mark.yang@lge.com> <20261208055321.811754-2-mark.yang@lge.com>
In-Reply-To: <20261208055321.811754-2-mark.yang@lge.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Tue, 8 Dec 2026 08:09:09 -0500
X-Gm-Features: Aa3M54oF8ItpTobSwJjlY4ymSe1k-55xj7c0s4lCjkQNkwihjQsQlyRY2bAGnwg
Message-ID: <CADkTA4NuWAFuhfeBOXL_bGZ8N88NMwYGoiA9CSfJ6RE1CSgC-g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] kernel-module-split: strip and re-sign compressed
 kernel modules
To: mark.yang@lge.com
Cc: openembedded-core@lists.openembedded.org, Markus Volk <f_l_k@t-online.de>
Content-Type: multipart/alternative; boundary="00000000000013417b06621f0de1"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 13:09:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252292

--00000000000013417b06621f0de1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

v2 looks good.

Bruce

On Tue, Dec 8, 2026 at 12:53=E2=80=AFAM <mark.yang@lge.com> wrote:

> From: "mark.yang" <mark.yang@lge.com>
>
> Strip compressed kernel modules like uncompressed ones,
> and sign them again if CONFIG_MODULE_SIG_ALL is set.
>
> do_package does not strip compressed modules or split out their debug
> info and sources, since they are not ELF files.
>
> Module compression is the default on Raspberry Pi. meta-raspberrypi
> builds with bcm2711_defconfig and bcm2712_defconfig, and both enable
> CONFIG_MODULE_COMPRESS_XZ.
>
> Comment 3 of [YOCTO #12927] asks to take compressed modules into
> account in stripping and signing. The fixes for that bug do not
> handle them.
>
> To reproduce, build linux-yocto for qemuarm64 with
> features/debug/debug-kernel.scc in KERNEL_EXTRA_FEATURES,
> SPDX_INCLUDE_COMPILED_SOURCES =3D "1" and a fragment which enables
> CONFIG_MODULE_SIG, CONFIG_MODULE_SIG_ALL, CONFIG_MODULE_COMPRESS and
> CONFIG_MODULE_COMPRESS_XZ.
>
> Code which is only built as compressed modules is missing from the
> kernel SPDX, since SPDX_INCLUDE_COMPILED_SOURCES filters it on the
> debugsources list. scripts/contrib/improve_kernel_cve_report.py then
> ignores its CVEs as not-applicable-config.
>
> The kernel module steps of do_package change for compressed modules:
>
>   without CONFIG_MODULE_SIG_ALL
>     before  strip (skipped) -> split
>     after   decompress -> strip -> compress -> split
>
>   with CONFIG_MODULE_SIG_ALL
>     before  strip (skipped) -> re-sign (skipped) -> split
>     after   decompress -> strip -> re-sign -> compress -> split
>
> - Only the modules below ${PKGD}${KERNEL_MODULE_INSTALL_PREFIX} are
>   decompressed. Each one is compressed again in the format it has in
>   ${D}, so a module installed uncompressed stays uncompressed.
> - With CONFIG_MODULE_SIG_ALL, compressed modules are re-signed after
>   stripping. The skip for them is dropped, as stripping now removes
>   their signature.
> - Kernels before 6.12 are handled the same way.
> - modules_sign gets empty compression options, so that it only signs.
>   Otherwise it compresses each module in the format of the kernel
>   config, not in the format the module has in ${D}.
>
> This is a behaviour change for every kernel which compresses its
> modules. Their debug files now go to the -dbg packages, and with debug
> info, their sources go to the -src packages. Recipes without compressed
> modules are packaged as before.
>
> Signed-off-by: mark.yang <mark.yang@lge.com>
> ---
> v2:
> - rebased on 1/2
> - compress each module again in the format of its matching file in
>   ${D}, as Bruce suggested
> - limit both finds to ${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}
> - note which kernel version the compression options come from
> - list every kernel option the reproducer needs
>
>  .../kernel-module-split.bbclass               | 55 ++++++++++++++-----
>  1 file changed, 41 insertions(+), 14 deletions(-)
>
> diff --git a/meta/classes-recipe/kernel-module-split.bbclass
> b/meta/classes-recipe/kernel-module-split.bbclass
> index d4e06c8ccb..9c8d0da851 100644
> --- a/meta/classes-recipe/kernel-module-split.bbclass
> +++ b/meta/classes-recipe/kernel-module-split.bbclass
> @@ -36,9 +36,13 @@ modprobedir ??=3D
> "${@bb.utils.contains('DISTRO_FEATURES', 'systemd', '${nonarch_b
>  KERNEL_SPLIT_MODULES ?=3D "1"
>  PACKAGESPLITFUNCS =3D+ "split_kernel_module_packages"
>  # Order matters:
> -# 1. Strip the modules
> -# 2. Re-sign the modules (if enabled)
> -# 3. Split the packages
> +# 1. Decompress the modules (if the kernel compressed them)
> +# 2. Strip the modules
> +# 3. Re-sign the modules (if enabled)
> +# 4. Compress the modules again (if they were compressed)
> +# 5. Split the packages
> +PACKAGE_PREPROCESS_FUNCS +=3D "pre_strip_kernel_modules_decompress"
> +PACKAGESPLITFUNCS =3D+ "post_strip_kernel_modules_compress"
>  PACKAGESPLITFUNCS =3D+ "post_strip_kernel_modules_signing"
>
>  KERNEL_MODULES_META_PACKAGE ?=3D "${@ d.getVar("KERNEL_PACKAGE_NAME") or
> "kernel" }-modules"
> @@ -49,6 +53,15 @@ KERNEL_MODULE_PROVIDE_VIRTUAL ?=3D "1"
>
>  MODULES_MODULE_SYMVERS_LOCATION ?=3D ""
>
> +# A compressed module is not an ELF file and package stripping skips it.
> +pre_strip_kernel_modules_decompress(){
> +    modlib=3D"${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}"
> +    [ -d "$modlib" ] || return 0
> +    find "$modlib" -type f -name '*.ko.gz' -exec gzip -d -f {} +
> +    find "$modlib" -type f -name '*.ko.xz' -exec xz -d -f {} +
> +    find "$modlib" -type f -name '*.ko.zst' -exec zstd -d --rm -f -q {} =
+
> +}
> +
>  # This function supports both in-tree and out-of-tree modules.
>  post_strip_kernel_modules_signing(){
>      # Read .config values to determine if module auto-signing is enabled
> @@ -56,29 +69,43 @@ post_strip_kernel_modules_signing(){
>      is_module_sig=3D"$(${STAGING_KERNEL_DIR}/scripts/config --file
> ${KBUILD_OUTPUT}/.config --state MODULE_SIG)"
>      is_module_sig_all=3D"$(${STAGING_KERNEL_DIR}/scripts/config --file
> ${KBUILD_OUTPUT}/.config --state MODULE_SIG_ALL)"
>
> -    # Compressed modules are not ELF files, so package stripping leaves
> them
> -    # untouched and the signature made during modules_install is still
> valid.
> -    # Re-signing them is not only unnecessary but fails: the install
> targets
> -    # carry the compression suffix, and the uncompressed module their ru=
le
> -    # depends on does not exist below ${PKGD}.
> -    modlib=3D"${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}"
> -    compressed=3D""
> -    if [ -d "$modlib" ]; then
> -        compressed=3D"$(find "$modlib" -type f \( -name '*.ko.gz' -o -na=
me
> '*.ko.xz' -o -name '*.ko.zst' \) -print -quit)"
> -    fi
> -    if [ "$is_modules" =3D "y" ] && [ "$is_module_sig" =3D "y" ] && [
> "$is_module_sig_all" =3D "y" ] && [ -z "$compressed" ]; then
> +    if [ "$is_modules" =3D "y" ] && [ "$is_module_sig" =3D "y" ] && [
> "$is_module_sig_all" =3D "y" ]; then
>          # Sign modules under ${PKGD}, with M=3D if out-of-tree module.
>          # Out-of-tree module Makefiles invoke the kernel Makefile by
> appending M=3D (the module directory) to MAKEFLAGS.
>          # However, they usually do not provide a modules_sign target.
> Therefore, the kernel modules_sign target has to
>          # be invoked manually after retrieving M=3D variable from packag=
e
> source code Makefile.
> +        #
> +        # modules_sign compresses each module it signs when the kernel
> +        # compresses its modules. Clear the compression options so that =
it
> +        # only signs.
>          oe_runmake \
>              -C ${KBUILD_OUTPUT}  \
> +            CONFIG_MODULE_COMPRESS_GZIP=3D CONFIG_MODULE_COMPRESS_XZ=3D
> CONFIG_MODULE_COMPRESS_ZSTD=3D \
>              MODLIB=3D${PKGD}${KERNEL_MODULE_INSTALL_PREFIX} \
>              ${@'M=3D${B}/${MODULES_MODULE_SYMVERS_LOCATION}' if not
> "virtual/kernel" in d.getVar('PROVIDES') else ''} \
>              modules_sign
>      fi
>  }
>
> +# Compress each module again in the format it has in ${D}. A module
> +# which was installed uncompressed has no matching compressed file in
> +# ${D}, so it stays uncompressed.
> +#
> +# The options are those of scripts/Makefile.modinst in Linux 7.2.
> +post_strip_kernel_modules_compress(){
> +    cd ${PKGD}
> +    [ -d ".${KERNEL_MODULE_INSTALL_PREFIX}" ] || return 0
> +    find ".${KERNEL_MODULE_INSTALL_PREFIX}" -type f -name '*.ko' | while
> read -r module; do
> +        if [ -f "${D}/$module.gz" ]; then
> +            gzip -n -f "$module"
> +        elif [ -f "${D}/$module.xz" ]; then
> +            xz --check=3Dcrc32 --lzma2=3Ddict=3D1MiB -f "$module"
> +        elif [ -f "${D}/$module.zst" ]; then
> +            zstd --rm -f -q "$module"
> +        fi
> +    done
> +}
> +
>  python split_kernel_module_packages () {
>      import re
>
>
>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--00000000000013417b06621f0de1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-size:small">v2 =
looks good.</div><div class=3D"gmail_default" style=3D"font-size:small"><br=
></div><div class=3D"gmail_default" style=3D"font-size:small">Bruce</div></=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">On Tue, Dec 8, 2026 at 12:53=E2=80=AFAM &lt;<a href=3D"=
mailto:mark.yang@lge.com">mark.yang@lge.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1p=
x solid rgb(204,204,204);padding-left:1ex">From: &quot;mark.yang&quot; &lt;=
<a href=3D"mailto:mark.yang@lge.com" target=3D"_blank">mark.yang@lge.com</a=
>&gt;<br>
<br>
Strip compressed kernel modules like uncompressed ones,<br>
and sign them again if CONFIG_MODULE_SIG_ALL is set.<br>
<br>
do_package does not strip compressed modules or split out their debug<br>
info and sources, since they are not ELF files.<br>
<br>
Module compression is the default on Raspberry Pi. meta-raspberrypi<br>
builds with bcm2711_defconfig and bcm2712_defconfig, and both enable<br>
CONFIG_MODULE_COMPRESS_XZ.<br>
<br>
Comment 3 of [YOCTO #12927] asks to take compressed modules into<br>
account in stripping and signing. The fixes for that bug do not<br>
handle them.<br>
<br>
To reproduce, build linux-yocto for qemuarm64 with<br>
features/debug/debug-kernel.scc in KERNEL_EXTRA_FEATURES,<br>
SPDX_INCLUDE_COMPILED_SOURCES =3D &quot;1&quot; and a fragment which enable=
s<br>
CONFIG_MODULE_SIG, CONFIG_MODULE_SIG_ALL, CONFIG_MODULE_COMPRESS and<br>
CONFIG_MODULE_COMPRESS_XZ.<br>
<br>
Code which is only built as compressed modules is missing from the<br>
kernel SPDX, since SPDX_INCLUDE_COMPILED_SOURCES filters it on the<br>
debugsources list. scripts/contrib/improve_kernel_cve_report.py then<br>
ignores its CVEs as not-applicable-config.<br>
<br>
The kernel module steps of do_package change for compressed modules:<br>
<br>
=C2=A0 without CONFIG_MODULE_SIG_ALL<br>
=C2=A0 =C2=A0 before=C2=A0 strip (skipped) -&gt; split<br>
=C2=A0 =C2=A0 after=C2=A0 =C2=A0decompress -&gt; strip -&gt; compress -&gt;=
 split<br>
<br>
=C2=A0 with CONFIG_MODULE_SIG_ALL<br>
=C2=A0 =C2=A0 before=C2=A0 strip (skipped) -&gt; re-sign (skipped) -&gt; sp=
lit<br>
=C2=A0 =C2=A0 after=C2=A0 =C2=A0decompress -&gt; strip -&gt; re-sign -&gt; =
compress -&gt; split<br>
<br>
- Only the modules below ${PKGD}${KERNEL_MODULE_INSTALL_PREFIX} are<br>
=C2=A0 decompressed. Each one is compressed again in the format it has in<b=
r>
=C2=A0 ${D}, so a module installed uncompressed stays uncompressed.<br>
- With CONFIG_MODULE_SIG_ALL, compressed modules are re-signed after<br>
=C2=A0 stripping. The skip for them is dropped, as stripping now removes<br=
>
=C2=A0 their signature.<br>
- Kernels before 6.12 are handled the same way.<br>
- modules_sign gets empty compression options, so that it only signs.<br>
=C2=A0 Otherwise it compresses each module in the format of the kernel<br>
=C2=A0 config, not in the format the module has in ${D}.<br>
<br>
This is a behaviour change for every kernel which compresses its<br>
modules. Their debug files now go to the -dbg packages, and with debug<br>
info, their sources go to the -src packages. Recipes without compressed<br>
modules are packaged as before.<br>
<br>
Signed-off-by: mark.yang &lt;<a href=3D"mailto:mark.yang@lge.com" target=3D=
"_blank">mark.yang@lge.com</a>&gt;<br>
---<br>
v2:<br>
- rebased on 1/2<br>
- compress each module again in the format of its matching file in<br>
=C2=A0 ${D}, as Bruce suggested<br>
- limit both finds to ${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}<br>
- note which kernel version the compression options come from<br>
- list every kernel option the reproducer needs<br>
<br>
=C2=A0.../kernel-module-split.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0| 55 ++++++++++++++-----<br>
=C2=A01 file changed, 41 insertions(+), 14 deletions(-)<br>
<br>
diff --git a/meta/classes-recipe/kernel-module-split.bbclass b/meta/classes=
-recipe/kernel-module-split.bbclass<br>
index d4e06c8ccb..9c8d0da851 100644<br>
--- a/meta/classes-recipe/kernel-module-split.bbclass<br>
+++ b/meta/classes-recipe/kernel-module-split.bbclass<br>
@@ -36,9 +36,13 @@ modprobedir ??=3D &quot;${@bb.utils.contains(&#39;DISTRO=
_FEATURES&#39;, &#39;systemd&#39;, &#39;${nonarch_b<br>
=C2=A0KERNEL_SPLIT_MODULES ?=3D &quot;1&quot;<br>
=C2=A0PACKAGESPLITFUNCS =3D+ &quot;split_kernel_module_packages&quot;<br>
=C2=A0# Order matters:<br>
-# 1. Strip the modules<br>
-# 2. Re-sign the modules (if enabled)<br>
-# 3. Split the packages<br>
+# 1. Decompress the modules (if the kernel compressed them)<br>
+# 2. Strip the modules<br>
+# 3. Re-sign the modules (if enabled)<br>
+# 4. Compress the modules again (if they were compressed)<br>
+# 5. Split the packages<br>
+PACKAGE_PREPROCESS_FUNCS +=3D &quot;pre_strip_kernel_modules_decompress&qu=
ot;<br>
+PACKAGESPLITFUNCS =3D+ &quot;post_strip_kernel_modules_compress&quot;<br>
=C2=A0PACKAGESPLITFUNCS =3D+ &quot;post_strip_kernel_modules_signing&quot;<=
br>
<br>
=C2=A0KERNEL_MODULES_META_PACKAGE ?=3D &quot;${@ d.getVar(&quot;KERNEL_PACK=
AGE_NAME&quot;) or &quot;kernel&quot; }-modules&quot;<br>
@@ -49,6 +53,15 @@ KERNEL_MODULE_PROVIDE_VIRTUAL ?=3D &quot;1&quot;<br>
<br>
=C2=A0MODULES_MODULE_SYMVERS_LOCATION ?=3D &quot;&quot;<br>
<br>
+# A compressed module is not an ELF file and package stripping skips it.<b=
r>
+pre_strip_kernel_modules_decompress(){<br>
+=C2=A0 =C2=A0 modlib=3D&quot;${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}&quot;<=
br>
+=C2=A0 =C2=A0 [ -d &quot;$modlib&quot; ] || return 0<br>
+=C2=A0 =C2=A0 find &quot;$modlib&quot; -type f -name &#39;*.ko.gz&#39; -ex=
ec gzip -d -f {} +<br>
+=C2=A0 =C2=A0 find &quot;$modlib&quot; -type f -name &#39;*.ko.xz&#39; -ex=
ec xz -d -f {} +<br>
+=C2=A0 =C2=A0 find &quot;$modlib&quot; -type f -name &#39;*.ko.zst&#39; -e=
xec zstd -d --rm -f -q {} +<br>
+}<br>
+<br>
=C2=A0# This function supports both in-tree and out-of-tree modules.<br>
=C2=A0post_strip_kernel_modules_signing(){<br>
=C2=A0 =C2=A0 =C2=A0# Read .config values to determine if module auto-signi=
ng is enabled<br>
@@ -56,29 +69,43 @@ post_strip_kernel_modules_signing(){<br>
=C2=A0 =C2=A0 =C2=A0is_module_sig=3D&quot;$(${STAGING_KERNEL_DIR}/scripts/c=
onfig --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG)&quot;<br>
=C2=A0 =C2=A0 =C2=A0is_module_sig_all=3D&quot;$(${STAGING_KERNEL_DIR}/scrip=
ts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG_ALL)&quot;<br>
<br>
-=C2=A0 =C2=A0 # Compressed modules are not ELF files, so package stripping=
 leaves them<br>
-=C2=A0 =C2=A0 # untouched and the signature made during modules_install is=
 still valid.<br>
-=C2=A0 =C2=A0 # Re-signing them is not only unnecessary but fails: the ins=
tall targets<br>
-=C2=A0 =C2=A0 # carry the compression suffix, and the uncompressed module =
their rule<br>
-=C2=A0 =C2=A0 # depends on does not exist below ${PKGD}.<br>
-=C2=A0 =C2=A0 modlib=3D&quot;${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}&quot;<=
br>
-=C2=A0 =C2=A0 compressed=3D&quot;&quot;<br>
-=C2=A0 =C2=A0 if [ -d &quot;$modlib&quot; ]; then<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 compressed=3D&quot;$(find &quot;$modlib&quot; =
-type f \( -name &#39;*.ko.gz&#39; -o -name &#39;*.ko.xz&#39; -o -name &#39=
;*.ko.zst&#39; \) -print -quit)&quot;<br>
-=C2=A0 =C2=A0 fi<br>
-=C2=A0 =C2=A0 if [ &quot;$is_modules&quot; =3D &quot;y&quot; ] &amp;&amp; =
[ &quot;$is_module_sig&quot; =3D &quot;y&quot; ] &amp;&amp; [ &quot;$is_mod=
ule_sig_all&quot; =3D &quot;y&quot; ] &amp;&amp; [ -z &quot;$compressed&quo=
t; ]; then<br>
+=C2=A0 =C2=A0 if [ &quot;$is_modules&quot; =3D &quot;y&quot; ] &amp;&amp; =
[ &quot;$is_module_sig&quot; =3D &quot;y&quot; ] &amp;&amp; [ &quot;$is_mod=
ule_sig_all&quot; =3D &quot;y&quot; ]; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Sign modules under ${PKGD}, with M=3D i=
f out-of-tree module.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Out-of-tree module Makefiles invoke the=
 kernel Makefile by appending M=3D (the module directory) to MAKEFLAGS.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# However, they usually do not provide a =
modules_sign target. Therefore, the kernel modules_sign target has to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# be invoked manually after retrieving M=
=3D variable from package source code Makefile.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 #<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # modules_sign compresses each module it signs=
 when the kernel<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # compresses its modules. Clear the compressio=
n options so that it<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # only signs.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0oe_runmake \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-C ${KBUILD_OUTPUT}=C2=A0 \=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 CONFIG_MODULE_COMPRESS_GZIP=3D C=
ONFIG_MODULE_COMPRESS_XZ=3D CONFIG_MODULE_COMPRESS_ZSTD=3D \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0MODLIB=3D${PKGD}${KERNEL_MO=
DULE_INSTALL_PREFIX} \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0${@&#39;M=3D${B}/${MODULES_=
MODULE_SYMVERS_LOCATION}&#39; if not &quot;virtual/kernel&quot; in d.getVar=
(&#39;PROVIDES&#39;) else &#39;&#39;} \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0modules_sign<br>
=C2=A0 =C2=A0 =C2=A0fi<br>
=C2=A0}<br>
<br>
+# Compress each module again in the format it has in ${D}. A module<br>
+# which was installed uncompressed has no matching compressed file in<br>
+# ${D}, so it stays uncompressed.<br>
+#<br>
+# The options are those of scripts/Makefile.modinst in Linux 7.2.<br>
+post_strip_kernel_modules_compress(){<br>
+=C2=A0 =C2=A0 cd ${PKGD}<br>
+=C2=A0 =C2=A0 [ -d &quot;.${KERNEL_MODULE_INSTALL_PREFIX}&quot; ] || retur=
n 0<br>
+=C2=A0 =C2=A0 find &quot;.${KERNEL_MODULE_INSTALL_PREFIX}&quot; -type f -n=
ame &#39;*.ko&#39; | while read -r module; do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if [ -f &quot;${D}/$module.gz&quot; ]; then<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 gzip -n -f &quot;$module&quot;<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 elif [ -f &quot;${D}/$module.xz&quot; ]; then<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 xz --check=3Dcrc32 --lzma2=3Ddic=
t=3D1MiB -f &quot;$module&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 elif [ -f &quot;${D}/$module.zst&quot; ]; then=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 zstd --rm -f -q &quot;$module&qu=
ot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 fi<br>
+=C2=A0 =C2=A0 done<br>
+}<br>
+<br>
=C2=A0python split_kernel_module_packages () {<br>
=C2=A0 =C2=A0 =C2=A0import re<br>
<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div>

--00000000000013417b06621f0de1--
