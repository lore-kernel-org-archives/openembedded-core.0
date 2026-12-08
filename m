Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11854.1796735352404390243
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 05:09:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=npqTVyN2;
 spf=pass (domain: gmail.com, ip: 209.85.217.46, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso426298137.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 05:09:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796735351; cv=none;
        d=google.com; s=arc-20260327;
        b=kNngedRRd6/Ujt+56S8aSxT0j2XafVJDiNGg6NLh5R6BgbJMaxcCJgooyLHQ9Zjbv3
         +IUv8CdTSfHnmupoQ6hpYJZ9YkiI9EHfhjPItmAjlx6hWJS4FHMPhVTHYW/t6IAGrrC2
         SuOoBE+tMFix/Eyl4MqU/BBVz/+WNItE9YNWiuY6ETdFC48YpSAQx80SmTIyX/sw/VwK
         9p4vH7HsvTeqHqvZNLIeHM6MFepZdPpC5xvNiOZjTyiq5rsNo95Qeqz9b6SQf0WQfsZN
         c2qkIbiqmXArEfuqPRsPwF/1Hlx1NyXMySzo6DDXp6J2wPpb/DKlXu2P9tWzPMxAUD+O
         l1Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=98Ab8OZizbxuMdF54TOaQrkD5oKRnNLEoIYgvKCK2Zk=;
        fh=u7DaOqCi5k2q0Suq/D3lK68dJ+p+JBxZXj4cheM0pQM=;
        b=Z6c1q7Adb/wzfYbKchJ+au2Raqcw/SilDzcDdM/l3wHlGREZ+XCFoXSsInmE0/irQi
         0CeEUG0rCK1MxyMkXZGCdP/Q+9ygzwF8BulJSm9dI+Bl/7aLxpSdepXfeeANgXvazh6G
         slpDDgnyXInj3p8wbCm8eCX8hUmpCpASG1G/O5DurNqMah2WHpuZJnUfHeWDt1fiJHX8
         qx+LurELjSZL9lUe/H926OLEUH+u4aQpd/NtVKvizB4eGAQppYXq5O0cG++/8In1s4Vj
         Sdyhuj0IpbohQs2dXz7QyLSdcY/iRgKAFUKVBfXV5/etuLnjzuLytGY7NWfL27BXpoYk
         n/pA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735351; x=1797340151; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=98Ab8OZizbxuMdF54TOaQrkD5oKRnNLEoIYgvKCK2Zk=;
        b=npqTVyN2keFkAm5vx31SuuVY1yW8U8m7k8WrkFcRXmPlEUM9q72gB+Fes12uGbccFR
         gnNx80qdJbUx6I90gv9JFte+eHHcZG2NnpDlShZPyqcgMYuUiBk2hR3TyHpdyjTzE2YB
         Tmew2NO0D1mH0U1oWc/WhCZcjynRCqpl5MOllW2sk2xmktnV4nMBsiySu4MsGXp9Ui0w
         YfU8GaJVwg3zvLKyH46Euh1xD5toikQ9J2WuoML4fRnkcRXUrNV4j2DiRGZqAWqZAB5H
         SlprpT790IiHLgRWSHpud68b0MXUMpc8UgcuqHL/gD35GKNjEfBNAeys0E0ZZcODmoWQ
         BPfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735351; x=1797340151;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=98Ab8OZizbxuMdF54TOaQrkD5oKRnNLEoIYgvKCK2Zk=;
        b=kElTc6JovMrQLkQtNGcI40qaNJlShhot0s7uf4a6frpRR/ALikXwRX/ic7McH6Ie5V
         7DyL4F/QS2DqrYynQc29ZrQPJ0u6g1qDzdQI907Cj5qy7gH3ErEIipkA2S2B0cvbxqmp
         DCBhSU+yOQ/r2v452RheD+FiYwiWfKzsICGIcqxBYe7/VzXBHzOAT6PW8ot9QemvJ+eK
         t9ru1XRVJ5mVFjw5QI6Cuf4wKWhvW2eN2mRD79fYnBpdgzAxx97b5QXb5c6/SDLpRqHS
         MhF1heDMZN3aaBJGs9Y3DXBJzLO/MDIQ34GuAoA5LoER6ZMksPdcPYn6UP8CIFHYZmUY
         rmGg==
X-Gm-Message-State: AB4q+uGLliWFfjZ0OdbILSG3GenrQYjfbPEitLy3kProDTRUfm6a/iMm
	ksoR0sX3nlw7r6yWY7sUpHndXag8EIgX6ssB8M594h0Lz3g7db9OxcP/d6XNiOA/mOJdZmOi14O
	5uRPrulKHagUmKDyeY5B5ZBF2pMKbjWc=
X-Gm-Gg: AZFdTZekdxukc+rw17vEFQ3bYAuoU+jXJl5902XC20yGmmQYJAECPCGKonDYrPtOXfb
	IygwO/mZnGHA3BfaAU3LS9ufAyOjkcuchCBOxAaB0/MHs/3Br+6t3AbKT3UzzVYM81NJ3zk5rUi
	jkWea6TQbbBW10cjJFabAhrRPKr5DR2iTh657vLuB6oSYPD6bLaMV9Sbi1X3TV9GG/p8bUQNMku
	tWw3r78Ofyi9HorEAlkzeV+C/r9AZSYZ/Znptw5nucRybBaz06o4zaCtqR/8+H0Kw+oe4DqxWKJ
	PVF492/rTZOztwF9BqtNcDCHzBQqlG4lQaxY3VAO1GOeNAu1RQf//QmxcnnPmW8NOm0DSidRji4
	eThQAFPqJH8izoQ5HLAo3kmb5YcnMXa1m8L87iUsOQduoqHh0ltx1Awjh10likozuTTKMftzNy4
	jujmqqVtewjBRi3Tb/xLJ4hBbS5YtfcRloPCI0bbwm7dNY9oYooDADpg==
X-Received: by 2002:a05:6102:950:b0:7b4:879c:bb76 with SMTP id
 ada2fe7eead31-7daec822b18mr14268958137.21.1796735351238; Tue, 08 Dec 2026
 05:09:11 -0800 (PST)
MIME-Version: 1.0
References: <20261208055321.811754-1-mark.yang@lge.com>
In-Reply-To: <20261208055321.811754-1-mark.yang@lge.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Tue, 8 Dec 2026 08:08:57 -0500
X-Gm-Features: Aa3M54prK31aQxUDhjJRo7Ec6jta2qNe7Ih9BLFOr9UDji5Z8QiCmAaN0ApOp-Q
Message-ID: <CADkTA4PfZ24nNTjWUYMUet74S8bfN_F1fNMbKP4Nvf=6JTiMjg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] kernel-module-split: fix re-signing of compressed
 modules before 6.12
To: mark.yang@lge.com
Cc: openembedded-core@lists.openembedded.org, Markus Volk <f_l_k@t-online.de>
Content-Type: multipart/alternative; boundary="0000000000005db54906621f0ce8"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 13:09:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252291

--0000000000005db54906621f0ce8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

v2 looks good to me.

Bruce

On Tue, Dec 8, 2026 at 12:53=E2=80=AFAM <mark.yang@lge.com> wrote:

> From: "mark.yang" <mark.yang@lge.com>
>
> Skip re-signing when there are compressed modules below ${PKGD},
> instead of when CONFIG_MODULE_COMPRESS_ALL is set.
>
> do_package still fails on kernels before 6.12. 3483d029346c
> ("kernel-module-split: don't re-sign compressed kernel modules") tests
> CONFIG_MODULE_COMPRESS_ALL, which they do not have. They compress
> their modules as soon as a compression format is selected.
>
> To reproduce, build a 6.6 kernel (linux-yocto_6.6.bb from scarthgap)
> for qemuarm64 with a fragment which enables CONFIG_MODULE_SIG,
> CONFIG_MODULE_SIG_ALL and CONFIG_MODULE_COMPRESS_XZ. do_package fails.
>
> Suggested-by: Bruce Ashfield <bruce.ashfield@gmail.com>
> Signed-off-by: mark.yang <mark.yang@lge.com>
> ---
> v2: new patch, split out of v1 as Bruce suggested
>
>  meta/classes-recipe/kernel-module-split.bbclass | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
>
> diff --git a/meta/classes-recipe/kernel-module-split.bbclass
> b/meta/classes-recipe/kernel-module-split.bbclass
> index b10e9315ba..d4e06c8ccb 100644
> --- a/meta/classes-recipe/kernel-module-split.bbclass
> +++ b/meta/classes-recipe/kernel-module-split.bbclass
> @@ -55,15 +55,18 @@ post_strip_kernel_modules_signing(){
>      is_modules=3D"$(${STAGING_KERNEL_DIR}/scripts/config --file
> ${KBUILD_OUTPUT}/.config --state MODULES)"
>      is_module_sig=3D"$(${STAGING_KERNEL_DIR}/scripts/config --file
> ${KBUILD_OUTPUT}/.config --state MODULE_SIG)"
>      is_module_sig_all=3D"$(${STAGING_KERNEL_DIR}/scripts/config --file
> ${KBUILD_OUTPUT}/.config --state MODULE_SIG_ALL)"
> -    is_module_compress_all=3D"$(${STAGING_KERNEL_DIR}/scripts/config --f=
ile
> ${KBUILD_OUTPUT}/.config --state MODULE_COMPRESS_ALL)"
>
>      # Compressed modules are not ELF files, so package stripping leaves
> them
>      # untouched and the signature made during modules_install is still
> valid.
> -    # Re-signing them is not only unnecessary but fails: with
> -    # CONFIG_MODULE_COMPRESS_ALL the install targets carry the compressi=
on
> -    # suffix, and the uncompressed module their rule depends on does not
> -    # exist below ${PKGD}.
> -    if [ "$is_modules" =3D "y" ] && [ "$is_module_sig" =3D "y" ] && [
> "$is_module_sig_all" =3D "y" ] && [ "$is_module_compress_all" !=3D "y" ];=
 then
> +    # Re-signing them is not only unnecessary but fails: the install
> targets
> +    # carry the compression suffix, and the uncompressed module their ru=
le
> +    # depends on does not exist below ${PKGD}.
> +    modlib=3D"${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}"
> +    compressed=3D""
> +    if [ -d "$modlib" ]; then
> +        compressed=3D"$(find "$modlib" -type f \( -name '*.ko.gz' -o -na=
me
> '*.ko.xz' -o -name '*.ko.zst' \) -print -quit)"
> +    fi
> +    if [ "$is_modules" =3D "y" ] && [ "$is_module_sig" =3D "y" ] && [
> "$is_module_sig_all" =3D "y" ] && [ -z "$compressed" ]; then
>          # Sign modules under ${PKGD}, with M=3D if out-of-tree module.
>          # Out-of-tree module Makefiles invoke the kernel Makefile by
> appending M=3D (the module directory) to MAKEFLAGS.
>          # However, they usually do not provide a modules_sign target.
> Therefore, the kernel modules_sign target has to
>
>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--0000000000005db54906621f0ce8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-size:small">v2 =
looks good to me.</div><div class=3D"gmail_default" style=3D"font-size:smal=
l"><br></div><div class=3D"gmail_default" style=3D"font-size:small">Bruce</=
div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"=
ltr" class=3D"gmail_attr">On Tue, Dec 8, 2026 at 12:53=E2=80=AFAM &lt;<a hr=
ef=3D"mailto:mark.yang@lge.com">mark.yang@lge.com</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">From: &quot;mark.yang&quot=
; &lt;<a href=3D"mailto:mark.yang@lge.com" target=3D"_blank">mark.yang@lge.=
com</a>&gt;<br>
<br>
Skip re-signing when there are compressed modules below ${PKGD},<br>
instead of when CONFIG_MODULE_COMPRESS_ALL is set.<br>
<br>
do_package still fails on kernels before 6.12. 3483d029346c<br>
(&quot;kernel-module-split: don&#39;t re-sign compressed kernel modules&quo=
t;) tests<br>
CONFIG_MODULE_COMPRESS_ALL, which they do not have. They compress<br>
their modules as soon as a compression format is selected.<br>
<br>
To reproduce, build a 6.6 kernel (<a href=3D"http://linux-yocto_6.6.bb" rel=
=3D"noreferrer" target=3D"_blank">linux-yocto_6.6.bb</a> from scarthgap)<br=
>
for qemuarm64 with a fragment which enables CONFIG_MODULE_SIG,<br>
CONFIG_MODULE_SIG_ALL and CONFIG_MODULE_COMPRESS_XZ. do_package fails.<br>
<br>
Suggested-by: Bruce Ashfield &lt;<a href=3D"mailto:bruce.ashfield@gmail.com=
" target=3D"_blank">bruce.ashfield@gmail.com</a>&gt;<br>
Signed-off-by: mark.yang &lt;<a href=3D"mailto:mark.yang@lge.com" target=3D=
"_blank">mark.yang@lge.com</a>&gt;<br>
---<br>
v2: new patch, split out of v1 as Bruce suggested<br>
<br>
=C2=A0meta/classes-recipe/kernel-module-split.bbclass | 15 +++++++++------<=
br>
=C2=A01 file changed, 9 insertions(+), 6 deletions(-)<br>
<br>
diff --git a/meta/classes-recipe/kernel-module-split.bbclass b/meta/classes=
-recipe/kernel-module-split.bbclass<br>
index b10e9315ba..d4e06c8ccb 100644<br>
--- a/meta/classes-recipe/kernel-module-split.bbclass<br>
+++ b/meta/classes-recipe/kernel-module-split.bbclass<br>
@@ -55,15 +55,18 @@ post_strip_kernel_modules_signing(){<br>
=C2=A0 =C2=A0 =C2=A0is_modules=3D&quot;$(${STAGING_KERNEL_DIR}/scripts/conf=
ig --file ${KBUILD_OUTPUT}/.config --state MODULES)&quot;<br>
=C2=A0 =C2=A0 =C2=A0is_module_sig=3D&quot;$(${STAGING_KERNEL_DIR}/scripts/c=
onfig --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG)&quot;<br>
=C2=A0 =C2=A0 =C2=A0is_module_sig_all=3D&quot;$(${STAGING_KERNEL_DIR}/scrip=
ts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_SIG_ALL)&quot;<br>
-=C2=A0 =C2=A0 is_module_compress_all=3D&quot;$(${STAGING_KERNEL_DIR}/scrip=
ts/config --file ${KBUILD_OUTPUT}/.config --state MODULE_COMPRESS_ALL)&quot=
;<br>
<br>
=C2=A0 =C2=A0 =C2=A0# Compressed modules are not ELF files, so package stri=
pping leaves them<br>
=C2=A0 =C2=A0 =C2=A0# untouched and the signature made during modules_insta=
ll is still valid.<br>
-=C2=A0 =C2=A0 # Re-signing them is not only unnecessary but fails: with<br=
>
-=C2=A0 =C2=A0 # CONFIG_MODULE_COMPRESS_ALL the install targets carry the c=
ompression<br>
-=C2=A0 =C2=A0 # suffix, and the uncompressed module their rule depends on =
does not<br>
-=C2=A0 =C2=A0 # exist below ${PKGD}.<br>
-=C2=A0 =C2=A0 if [ &quot;$is_modules&quot; =3D &quot;y&quot; ] &amp;&amp; =
[ &quot;$is_module_sig&quot; =3D &quot;y&quot; ] &amp;&amp; [ &quot;$is_mod=
ule_sig_all&quot; =3D &quot;y&quot; ] &amp;&amp; [ &quot;$is_module_compres=
s_all&quot; !=3D &quot;y&quot; ]; then<br>
+=C2=A0 =C2=A0 # Re-signing them is not only unnecessary but fails: the ins=
tall targets<br>
+=C2=A0 =C2=A0 # carry the compression suffix, and the uncompressed module =
their rule<br>
+=C2=A0 =C2=A0 # depends on does not exist below ${PKGD}.<br>
+=C2=A0 =C2=A0 modlib=3D&quot;${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}&quot;<=
br>
+=C2=A0 =C2=A0 compressed=3D&quot;&quot;<br>
+=C2=A0 =C2=A0 if [ -d &quot;$modlib&quot; ]; then<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 compressed=3D&quot;$(find &quot;$modlib&quot; =
-type f \( -name &#39;*.ko.gz&#39; -o -name &#39;*.ko.xz&#39; -o -name &#39=
;*.ko.zst&#39; \) -print -quit)&quot;<br>
+=C2=A0 =C2=A0 fi<br>
+=C2=A0 =C2=A0 if [ &quot;$is_modules&quot; =3D &quot;y&quot; ] &amp;&amp; =
[ &quot;$is_module_sig&quot; =3D &quot;y&quot; ] &amp;&amp; [ &quot;$is_mod=
ule_sig_all&quot; =3D &quot;y&quot; ] &amp;&amp; [ -z &quot;$compressed&quo=
t; ]; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Sign modules under ${PKGD}, with M=3D i=
f out-of-tree module.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Out-of-tree module Makefiles invoke the=
 kernel Makefile by appending M=3D (the module directory) to MAKEFLAGS.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# However, they usually do not provide a =
modules_sign target. Therefore, the kernel modules_sign target has to<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div>

--0000000000005db54906621f0ce8--
