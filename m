Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10224.1796396607601632923
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 07:03:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GCSLTPP0;
 spf=pass (domain: gmail.com, ip: 209.85.219.46, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9213f004a14so15713086d6.3
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 07:03:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796396606; cv=none;
        d=google.com; s=arc-20260327;
        b=TcG94/QXeV602q0VhtvEuk1Vzn5KRdXGBryfHUOlRXekc/Bm9Dt+DmsNwkPzqkFuyF
         pZcFsoAJtRkskE/4eIgIYuEVfySC+76S2hmKkh4/6TGPr3AyuroWdUAcetDwlqtc0HG5
         jGUiORWt33hrTwzIXOUMrIU1AoeDj0+4mPEC4t+Uc0+3lGXDvdBv+kAz9I3PnwoBnSEl
         +RLSYwdCzyymUZEycr3WTpOX7EKTPf9Rgqin1kr6wQ2GcoAqj8EpOxlTfyw7LF6m3smZ
         n6z4uANqQRkw6fhJxzX3WpylRoPtqJrebYJoxK204TwkaZEsqtzC258ZzdsMlq8qg820
         Pe8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fcDCGTFKmsXP5ZUee59tcVZ8Fj+Sv2RaGDJn2MAwFOM=;
        fh=Ab5QchtAs08eZNSFiBl6MfJNprT6k/vVQ8w3IX57Q1U=;
        b=HZkQYdftUfQf03nwzwpWTir5U7+Gn+WfYeCdnDnTI/wQG4dyqTdMevqN3ZJ6Eyy2TN
         urYxNhx/+55jxawfuKwp8hHsNcBoFrS2DyVpF498uQEkrNEAgCmByU4MNZ+G71P/NlQ+
         ILsfr+CVEYlEC1DBBGwlIc3zbXVZ6J3BMb6NdqsCHroSZKZU1FZU2uEbvZd50Bv6nS9R
         TJZUxqteVy/7gYgb6pTOCW9AGktbSDSfyFx1uk609nhEwS2dcBr5I/REfL74HeDUyc/+
         llYqMtyK6yxlXMcWoCy86q3qMjN4eXLthZGtBPTuj/JZjgIV1SEOslol3VLHiq1tCTwX
         YLOg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796396606; x=1797001406; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcDCGTFKmsXP5ZUee59tcVZ8Fj+Sv2RaGDJn2MAwFOM=;
        b=GCSLTPP0U/AbdcCor50jvvnKmmZqHwmG++M9MQT3mq8/1RrcI4Fj2ob3einR0j1s+p
         VzmEU7F/AkPw3+W73j8HF8d79r+s9pm1DqWtj0PBDZsi44752HCinqZA73+IxKHTWYYI
         eDDJSwzEhIffCXuecdbjFS2Ga9nFzrT/qodQ3BPraQPhrag/DSYGTJ6UxO9GUpPUC+qZ
         FyLSW0KqNb12OcOzLS8qSd7WSpfmeLE3u7S0OCG5Q/CV7oGcY/7JBjIaebnbicNQlWHt
         w017U/v071nTqKj1w5/voI5ggcbiPEVdm4DHdDne1M/C2C2f34nNyoDRx+l9bh0klZYb
         I/Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396606; x=1797001406;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fcDCGTFKmsXP5ZUee59tcVZ8Fj+Sv2RaGDJn2MAwFOM=;
        b=RWfaJOLyHRFTV+hIZRvf31hbcfhPFXveK7KMkUf9c4rAt6rmQTSUXJ+ixmzaKVcI4O
         IeZIZnLlyueyfP2o75YNYQqgtwswIqbN9UqCcBZGnj/yRdRjjPn40g80iHuJjouhS+UI
         dqCmGezIUzqhmyZToOuommIS/cXA/U+1rbtUGyCGE07h9pAlBTNz2pj1V8wY22oFxeZO
         wRU8yf8vpXjsZJbHS40Zea+nTVu/DH2sb6m3JkitPX7/sUV0H5FBD0pVRCcRfYiGaRDt
         rltT8rYYcBfrLiwEG6ESAHPQE3VvZX4k85nH5kLnhqIt9kkCC0f2nA2YeoMYbJB4yfOq
         tFLQ==
X-Gm-Message-State: AB4q+uFfgoYf8pZWPworGKvBDJ0u6x3eqLe/k4o+7ig21Wxg1oYF5Kpl
	Rii9JnrO29EjeJuEXhWWMvSk68D1/lzyLwHRb9a6uhvT5pYBQDuwK3vdV65ynRZYCJOVlDv+tF8
	/48YmJ1AHIdF4kLq5lZrr5jt98gB7Dro=
X-Gm-Gg: AZFdTZeCcL9RRqTXwqCC7Zddq5fFOCXW+UZQ5hRWWriWpFCK8ETS2AUDYbovRgsgePZ
	MnDER3QFeXXzIRX9Btos5qMeII9vmYGiQ+uYS2zYYKpaFiEsRXWQlUaLrRzdOj7kBakuYMxS2Na
	Nh30BZOVKWEO2a/z6qNvmWcHE4hvimLQrHgQY9R8GdmQyedJtqOx20wNR9VPNQnpX05wYWX/rDs
	YRHCq6IDc77ADuU1JO64WCGSH/NZf32LjBuLbEd8/GMofwP61OHIEhgjuhxfHXMebmyUhwVRg46
	WHESwvOiMMp1Bv9Br/37S53aFQiZEB8sIevWn/9Bz/LjgiRW+YKTOCwxz8e9Ou24lQtPD6K9lFJ
	Ze+7M9ow+EEUHUmEGz/b/b2h5Zl4v5JKcARCrbpryxvRd2XBbDvaxCWz8Td8qiLJ69hwPkMY=
X-Received: by 2002:a05:6214:5b10:b0:921:32c6:912b with SMTP id
 6a1803df08f44-921e244e205mr33739396d6.12.1796396606289; Fri, 04 Dec 2026
 07:03:26 -0800 (PST)
MIME-Version: 1.0
References: <20261204140325.593111-1-ross.burton@arm.com> <20261204140325.593111-3-ross.burton@arm.com>
In-Reply-To: <20261204140325.593111-3-ross.burton@arm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 4 Dec 2026 16:03:15 +0100
X-Gm-Features: Aa3M54qXFBy3d6HIejCoCbDeCKNp01EDT8NizhaycNVhsyQXbej7YPK1XJSok2o
Message-ID: <CANNYZj--UXY8vaH4GnXczO9k6n41Ox1ybwkEK=6QM-C+7Ug7jQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH v2 3/4] pipewire: rewrite dynamic packaging
To: ross.burton@arm.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000097fa430661d02d39"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 15:03:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251998

--00000000000097fa430661d02d39
Content-Type: text/plain; charset="UTF-8"

I think wireplumber recipe could as well use the same rewrite?

Alex

On Fri, 4 Dec 2026 at 15:03, Ross Burton via openembedded-core <ross.burton=
arm.com@lists.openembedded.org> wrote:

> This recipe split the packaging dynamically using do_split_packages() as
> is idiomatic, but the author was unaware that the function returns the
> list of packages it creates.
>
> Thus, we can delete the manual iteration of the packages that have been
> created and set the RDEPENDS directly.
>
> Also remove the redundant -meta packages, and set the dynamic recommends
> directly on pipewire-modules and pipewire-spa-plugins. There is no need
> for those packages to contain nothing but a dependency on the -meta
> packages.
>
> Signed-off-by: Ross Burton <ross.burton@arm.com>
> ---
>  .../pipewire/pipewire_1.6.11.bb               | 98 ++++---------------
>  1 file changed, 17 insertions(+), 81 deletions(-)
>
> diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
> b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
> index 3183ea338a1..2f4676a635a 100644
> --- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
> +++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
> @@ -149,9 +149,6 @@ PACKAGECONFIG[vulkan] =
> "-Dvulkan=enabled,-Dvulkan=disabled,vulkan-headers vulka
>  PACKAGECONFIG[webrtc-echo-cancelling] =
> "-Decho-cancel-webrtc=enabled,-Decho-cancel-webrtc=disabled,webrtc-audio-processing-2"
>  PACKAGECONFIG[wireplumber] = ",,,wireplumber,,media-session"
>
> -PACKAGESPLITFUNCS:prepend = " split_dynamic_packages "
> -PACKAGESPLITFUNCS:append = " set_dynamic_metapkg_rdepends "
> -
>  SPA_SUBDIR = "spa-0.2"
>  PW_MODULE_SUBDIR = "pipewire-0.3"
>
> @@ -179,80 +176,20 @@ do_install:append() {
>  }
>
>  python split_dynamic_packages () {
> +    pn = d.getVar('PN')
> +
>      # Create packages for each SPA plugin. These plugins are located
>      # in individual subdirectories, so a recursive search is needed.
>      spa_libdir = d.expand('${libdir}/${SPA_SUBDIR}')
> -    do_split_packages(d, spa_libdir, r'^libspa-(.*)\.so$',
> d.expand('${PN}-spa-plugins-%s'), 'PipeWire SPA plugin for %s',
> extra_depends='', recursive=True)
> +    packages = do_split_packages(d, spa_libdir, r'^libspa-(.*)\.so$',
> d.expand('${PN}-spa-plugins-%s'), 'PipeWire SPA plugin for %s',
> extra_depends='', recursive=True)
> +    d.setVar(f'RRECOMMENDS:{pn}-spa-plugins', ' '.join(packages))
>
>      # Create packages for each PipeWire module.
>      pw_module_libdir = d.expand('${libdir}/${PW_MODULE_SUBDIR}')
> -    do_split_packages(d, pw_module_libdir,
> r'^libpipewire-module-(.*)\.so$', d.expand('${PN}-modules-%s'), 'PipeWire
> %s module', extra_depends='', recursive=False)
> -}
> -
> -python set_dynamic_metapkg_rdepends () {
> -    import os
> -    import oe.utils
> -
> -    if bb.data.inherits_class('nativesdk', d) or
> bb.data.inherits_class('native', d):
> -        return
> -
> -    # Go through all generated SPA plugin and PipeWire module packages
> -    # (excluding the main package and the -meta package itself) and
> -    # add them to the -meta package as RDEPENDS.
> -
> -    base_pn = d.getVar('PN')
> -
> -    spa_pn = base_pn + '-spa-plugins'
> -    spa_metapkg =  spa_pn + '-meta'
> -
> -    pw_module_pn = base_pn + '-modules'
> -    pw_module_metapkg =  pw_module_pn + '-meta'
> -
> -    d.setVar('ALLOW_EMPTY:' + spa_metapkg, "1")
> -    d.setVar('FILES:' + spa_metapkg, "")
> -
> -    d.setVar('ALLOW_EMPTY:' + pw_module_metapkg, "1")
> -    d.setVar('FILES:' + pw_module_metapkg, "")
> -
> -    blacklist = [ spa_pn, spa_metapkg, pw_module_pn, pw_module_metapkg ]
> -    spa_metapkg_rdepends = []
> -    pw_module_metapkg_rdepends = []
> -    pkgdest = d.getVar('PKGDEST')
> -
> -    for pkg in oe.utils.packages_filter_out_system(d):
> -        if pkg in blacklist:
> -            continue
> -
> -        is_spa_pkg = pkg.startswith(spa_pn)
> -        is_pw_module_pkg = pkg.startswith(pw_module_pn)
> -        if not is_spa_pkg and not is_pw_module_pkg:
> -            continue
> -
> -        if pkg in spa_metapkg_rdepends or pkg in
> pw_module_metapkg_rdepends:
> -            continue
> -
> -        # See if the package is empty by looking at the contents of its
> -        # PKGDEST subdirectory. If this subdirectory is empty, then then
> -        # package is empty as well. Empty packages do not get added to
> -        # the meta package's RDEPENDS.
> -        pkgdir = os.path.join(pkgdest, pkg)
> -        if os.path.exists(pkgdir):
> -            dir_contents = os.listdir(pkgdir) or []
> -        else:
> -            dir_contents = []
> -        is_empty = len(dir_contents) == 0
> -        if not is_empty:
> -            if is_spa_pkg:
> -                spa_metapkg_rdepends.append(pkg)
> -            if is_pw_module_pkg:
> -                pw_module_metapkg_rdepends.append(pkg)
> -
> -    d.setVar('RDEPENDS:' + spa_metapkg, ' '.join(spa_metapkg_rdepends))
> -    d.setVar('DESCRIPTION:' + spa_metapkg, spa_pn + ' meta package')
> -
> -    d.setVar('RDEPENDS:' + pw_module_metapkg, '
> '.join(pw_module_metapkg_rdepends))
> -    d.setVar('DESCRIPTION:' + pw_module_metapkg, pw_module_pn + ' meta
> package')
> +    packages = do_split_packages(d, pw_module_libdir,
> r'^libpipewire-module-(.*)\.so$', d.expand('${PN}-modules-%s'), 'PipeWire
> %s module', extra_depends='', recursive=False)
> +    d.setVar(f'RRECOMMENDS:{pn}-modules', ' '.join(packages))
>  }
> +PACKAGESPLITFUNCS:prepend = " split_dynamic_packages "
>
>  PACKAGES =+ "\
>      libpipewire \
> @@ -261,18 +198,15 @@ PACKAGES =+ "\
>      ${PN}-alsa \
>      ${PN}-jack \
>      ${PN}-spa-plugins \
> -    ${PN}-spa-plugins-meta \
>      ${PN}-spa-tools \
>      ${PN}-modules \
> -    ${PN}-modules-meta \
>      ${PN}-alsa-card-profile \
>      ${PN}-v4l2 \
>      ${PN}-aes67 \
>      gstreamer1.0-pipewire \
>  "
>
> -PACKAGES_DYNAMIC = "^${PN}-spa-plugins.* ^${PN}-modules.*"
> -PACKAGES_DYNAMIC:class-native = ""
> +PACKAGES_DYNAMIC = "^${PN}-spa-plugins-.* ^${PN}-modules-.*"
>
>  SYSTEMD_SERVICE:${PN} = "${@bb.utils.contains('PACKAGECONFIG',
> 'systemd-system-service', 'pipewire.service', '', d)}"
>  CONFFILES:${PN} += "${datadir}/pipewire/pipewire.conf"
> @@ -285,9 +219,9 @@ FILES:${PN} = " \
>      ${bindir}/pipewire-vulkan \
>  "
>
> -RRECOMMENDS:${PN}:append:class-target = " \
> -       pipewire-modules-meta \
> -       pipewire-spa-plugins-meta \
> +RRECOMMENDS:${PN} += " \
> +       pipewire-modules \
> +       pipewire-spa-plugins \
>  "
>
>  FILES:${PN}-dev += " \
> @@ -366,9 +300,10 @@ FILES:${PN}-jack = "\
>      ${libdir}/${PW_MODULE_SUBDIR}/jack/libjack*.so.* \
>  "
>
> -# Dynamic SPA plugin packages (see set_dynamic_metapkg_rdepends).
> +# Dynamic SPA plugin meta-package
> +DESCRIPTION:${PN}-spa-plugins = "Pipewire SPA plugin meta-package"
>  FILES:${PN}-spa-plugins = ""
> -RRECOMMENDS:${PN}-spa-plugins += "${PN}-spa-plugins-meta"
> +ALLOW_EMPTY:${PN}-spa-plugins = "1"
>
>  FILES:${PN}-spa-plugins-bluez5 += " \
>      ${datadir}/${SPA_SUBDIR}/bluez5/* \
> @@ -378,9 +313,10 @@ FILES:${PN}-spa-tools = " \
>      ${bindir}/spa-* \
>  "
>
> -# Dynamic PipeWire module packages (see set_dynamic_metapkg_rdepends).
> +# Dynamic PipeWire module meta-package
> +DESCRIPTION:${PN}-modules = "Pipewire modules meta-package"
>  FILES:${PN}-modules = ""
> -RRECOMMENDS:${PN}-modules += "${PN}-modules-meta"
> +ALLOW_EMPTY:${PN}-modules = "1"
>
>  CONFFILES:${PN}-modules-rt = "${datadir}/pipewire/client-rt.conf"
>  FILES:${PN}-modules-rt += " \
> --
> 2.43.0
>
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251992):
> https://lists.openembedded.org/g/openembedded-core/message/251992
> Mute This Topic: https://lists.openembedded.org/mt/122591338/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--00000000000097fa430661d02d39
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>I think wireplumber recipe could as well use the same=
 rewrite?</div><div><br></div><div>Alex</div></div><br><div class=3D"gmail_=
quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, =
4 Dec 2026 at 15:03, Ross Burton via openembedded-core &lt;ross.burton=3D<a=
 href=3D"mailto:arm.com@lists.openembedded.org">arm.com@lists.openembedded.=
org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1e=
x">This recipe split the packaging dynamically using do_split_packages() as=
<br>
is idiomatic, but the author was unaware that the function returns the<br>
list of packages it creates.<br>
<br>
Thus, we can delete the manual iteration of the packages that have been<br>
created and set the RDEPENDS directly.<br>
<br>
Also remove the redundant -meta packages, and set the dynamic recommends<br=
>
directly on pipewire-modules and pipewire-spa-plugins. There is no need<br>
for those packages to contain nothing but a dependency on the -meta<br>
packages.<br>
<br>
Signed-off-by: Ross Burton &lt;<a href=3D"mailto:ross.burton@arm.com" targe=
t=3D"_blank">ross.burton@arm.com</a>&gt;<br>
---<br>
=C2=A0.../pipewire/<a href=3D"http://pipewire_1.6.11.bb" rel=3D"noreferrer"=
 target=3D"_blank">pipewire_1.6.11.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0| 98 ++++---------------<br>
=C2=A01 file changed, 17 insertions(+), 81 deletions(-)<br>
<br>
diff --git a/meta/recipes-multimedia/pipewire/<a href=3D"http://pipewire_1.=
6.11.bb" rel=3D"noreferrer" target=3D"_blank">pipewire_1.6.11.bb</a> b/meta=
/recipes-multimedia/pipewire/<a href=3D"http://pipewire_1.6.11.bb" rel=3D"n=
oreferrer" target=3D"_blank">pipewire_1.6.11.bb</a><br>
index 3183ea338a1..2f4676a635a 100644<br>
--- a/meta/recipes-multimedia/pipewire/<a href=3D"http://pipewire_1.6.11.bb=
" rel=3D"noreferrer" target=3D"_blank">pipewire_1.6.11.bb</a><br>
+++ b/meta/recipes-multimedia/pipewire/<a href=3D"http://pipewire_1.6.11.bb=
" rel=3D"noreferrer" target=3D"_blank">pipewire_1.6.11.bb</a><br>
@@ -149,9 +149,6 @@ PACKAGECONFIG[vulkan] =3D &quot;-Dvulkan=3Denabled,-Dvu=
lkan=3Ddisabled,vulkan-headers vulka<br>
=C2=A0PACKAGECONFIG[webrtc-echo-cancelling] =3D &quot;-Decho-cancel-webrtc=
=3Denabled,-Decho-cancel-webrtc=3Ddisabled,webrtc-audio-processing-2&quot;<=
br>
=C2=A0PACKAGECONFIG[wireplumber] =3D &quot;,,,wireplumber,,media-session&qu=
ot;<br>
<br>
-PACKAGESPLITFUNCS:prepend =3D &quot; split_dynamic_packages &quot;<br>
-PACKAGESPLITFUNCS:append =3D &quot; set_dynamic_metapkg_rdepends &quot;<br=
>
-<br>
=C2=A0SPA_SUBDIR =3D &quot;spa-0.2&quot;<br>
=C2=A0PW_MODULE_SUBDIR =3D &quot;pipewire-0.3&quot;<br>
<br>
@@ -179,80 +176,20 @@ do_install:append() {<br>
=C2=A0}<br>
<br>
=C2=A0python split_dynamic_packages () {<br>
+=C2=A0 =C2=A0 pn =3D d.getVar(&#39;PN&#39;)<br>
+<br>
=C2=A0 =C2=A0 =C2=A0# Create packages for each SPA plugin. These plugins ar=
e located<br>
=C2=A0 =C2=A0 =C2=A0# in individual subdirectories, so a recursive search i=
s needed.<br>
=C2=A0 =C2=A0 =C2=A0spa_libdir =3D d.expand(&#39;${libdir}/${SPA_SUBDIR}&#3=
9;)<br>
-=C2=A0 =C2=A0 do_split_packages(d, spa_libdir, r&#39;^libspa-(.*)\.so$&#39=
;, d.expand(&#39;${PN}-spa-plugins-%s&#39;), &#39;PipeWire SPA plugin for %=
s&#39;, extra_depends=3D&#39;&#39;, recursive=3DTrue)<br>
+=C2=A0 =C2=A0 packages =3D do_split_packages(d, spa_libdir, r&#39;^libspa-=
(.*)\.so$&#39;, d.expand(&#39;${PN}-spa-plugins-%s&#39;), &#39;PipeWire SPA=
 plugin for %s&#39;, extra_depends=3D&#39;&#39;, recursive=3DTrue)<br>
+=C2=A0 =C2=A0 d.setVar(f&#39;RRECOMMENDS:{pn}-spa-plugins&#39;, &#39; &#39=
;.join(packages))<br>
<br>
=C2=A0 =C2=A0 =C2=A0# Create packages for each PipeWire module.<br>
=C2=A0 =C2=A0 =C2=A0pw_module_libdir =3D d.expand(&#39;${libdir}/${PW_MODUL=
E_SUBDIR}&#39;)<br>
-=C2=A0 =C2=A0 do_split_packages(d, pw_module_libdir, r&#39;^libpipewire-mo=
dule-(.*)\.so$&#39;, d.expand(&#39;${PN}-modules-%s&#39;), &#39;PipeWire %s=
 module&#39;, extra_depends=3D&#39;&#39;, recursive=3DFalse)<br>
-}<br>
-<br>
-python set_dynamic_metapkg_rdepends () {<br>
-=C2=A0 =C2=A0 import os<br>
-=C2=A0 =C2=A0 import oe.utils<br>
-<br>
-=C2=A0 =C2=A0 if bb.data.inherits_class(&#39;nativesdk&#39;, d) or bb.data=
.inherits_class(&#39;native&#39;, d):<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 return<br>
-<br>
-=C2=A0 =C2=A0 # Go through all generated SPA plugin and PipeWire module pa=
ckages<br>
-=C2=A0 =C2=A0 # (excluding the main package and the -meta package itself) =
and<br>
-=C2=A0 =C2=A0 # add them to the -meta package as RDEPENDS.<br>
-<br>
-=C2=A0 =C2=A0 base_pn =3D d.getVar(&#39;PN&#39;)<br>
-<br>
-=C2=A0 =C2=A0 spa_pn =3D base_pn + &#39;-spa-plugins&#39;<br>
-=C2=A0 =C2=A0 spa_metapkg =3D=C2=A0 spa_pn + &#39;-meta&#39;<br>
-<br>
-=C2=A0 =C2=A0 pw_module_pn =3D base_pn + &#39;-modules&#39;<br>
-=C2=A0 =C2=A0 pw_module_metapkg =3D=C2=A0 pw_module_pn + &#39;-meta&#39;<b=
r>
-<br>
-=C2=A0 =C2=A0 d.setVar(&#39;ALLOW_EMPTY:&#39; + spa_metapkg, &quot;1&quot;=
)<br>
-=C2=A0 =C2=A0 d.setVar(&#39;FILES:&#39; + spa_metapkg, &quot;&quot;)<br>
-<br>
-=C2=A0 =C2=A0 d.setVar(&#39;ALLOW_EMPTY:&#39; + pw_module_metapkg, &quot;1=
&quot;)<br>
-=C2=A0 =C2=A0 d.setVar(&#39;FILES:&#39; + pw_module_metapkg, &quot;&quot;)=
<br>
-<br>
-=C2=A0 =C2=A0 blacklist =3D [ spa_pn, spa_metapkg, pw_module_pn, pw_module=
_metapkg ]<br>
-=C2=A0 =C2=A0 spa_metapkg_rdepends =3D []<br>
-=C2=A0 =C2=A0 pw_module_metapkg_rdepends =3D []<br>
-=C2=A0 =C2=A0 pkgdest =3D d.getVar(&#39;PKGDEST&#39;)<br>
-<br>
-=C2=A0 =C2=A0 for pkg in oe.utils.packages_filter_out_system(d):<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 if pkg in blacklist:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 is_spa_pkg =3D pkg.startswith(spa_pn)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 is_pw_module_pkg =3D pkg.startswith(pw_module_=
pn)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 if not is_spa_pkg and not is_pw_module_pkg:<br=
>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 if pkg in spa_metapkg_rdepends or pkg in pw_mo=
dule_metapkg_rdepends:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 # See if the package is empty by looking at th=
e contents of its<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 # PKGDEST subdirectory. If this subdirectory i=
s empty, then then<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 # package is empty as well. Empty packages do =
not get added to<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 # the meta package&#39;s RDEPENDS.<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 pkgdir =3D os.path.join(pkgdest, pkg)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 if os.path.exists(pkgdir):<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dir_contents =3D os.listdir(pkgd=
ir) or []<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 else:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dir_contents =3D []<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 is_empty =3D len(dir_contents) =3D=3D 0<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 if not is_empty:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if is_spa_pkg:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 spa_metapkg_rdepen=
ds.append(pkg)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if is_pw_module_pkg:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pw_module_metapkg_=
rdepends.append(pkg)<br>
-<br>
-=C2=A0 =C2=A0 d.setVar(&#39;RDEPENDS:&#39; + spa_metapkg, &#39; &#39;.join=
(spa_metapkg_rdepends))<br>
-=C2=A0 =C2=A0 d.setVar(&#39;DESCRIPTION:&#39; + spa_metapkg, spa_pn + &#39=
; meta package&#39;)<br>
-<br>
-=C2=A0 =C2=A0 d.setVar(&#39;RDEPENDS:&#39; + pw_module_metapkg, &#39; &#39=
;.join(pw_module_metapkg_rdepends))<br>
-=C2=A0 =C2=A0 d.setVar(&#39;DESCRIPTION:&#39; + pw_module_metapkg, pw_modu=
le_pn + &#39; meta package&#39;)<br>
+=C2=A0 =C2=A0 packages =3D do_split_packages(d, pw_module_libdir, r&#39;^l=
ibpipewire-module-(.*)\.so$&#39;, d.expand(&#39;${PN}-modules-%s&#39;), &#3=
9;PipeWire %s module&#39;, extra_depends=3D&#39;&#39;, recursive=3DFalse)<b=
r>
+=C2=A0 =C2=A0 d.setVar(f&#39;RRECOMMENDS:{pn}-modules&#39;, &#39; &#39;.jo=
in(packages))<br>
=C2=A0}<br>
+PACKAGESPLITFUNCS:prepend =3D &quot; split_dynamic_packages &quot;<br>
<br>
=C2=A0PACKAGES =3D+ &quot;\<br>
=C2=A0 =C2=A0 =C2=A0libpipewire \<br>
@@ -261,18 +198,15 @@ PACKAGES =3D+ &quot;\<br>
=C2=A0 =C2=A0 =C2=A0${PN}-alsa \<br>
=C2=A0 =C2=A0 =C2=A0${PN}-jack \<br>
=C2=A0 =C2=A0 =C2=A0${PN}-spa-plugins \<br>
-=C2=A0 =C2=A0 ${PN}-spa-plugins-meta \<br>
=C2=A0 =C2=A0 =C2=A0${PN}-spa-tools \<br>
=C2=A0 =C2=A0 =C2=A0${PN}-modules \<br>
-=C2=A0 =C2=A0 ${PN}-modules-meta \<br>
=C2=A0 =C2=A0 =C2=A0${PN}-alsa-card-profile \<br>
=C2=A0 =C2=A0 =C2=A0${PN}-v4l2 \<br>
=C2=A0 =C2=A0 =C2=A0${PN}-aes67 \<br>
=C2=A0 =C2=A0 =C2=A0gstreamer1.0-pipewire \<br>
=C2=A0&quot;<br>
<br>
-PACKAGES_DYNAMIC =3D &quot;^${PN}-spa-plugins.* ^${PN}-modules.*&quot;<br>
-PACKAGES_DYNAMIC:class-native =3D &quot;&quot;<br>
+PACKAGES_DYNAMIC =3D &quot;^${PN}-spa-plugins-.* ^${PN}-modules-.*&quot;<b=
r>
<br>
=C2=A0SYSTEMD_SERVICE:${PN} =3D &quot;${@bb.utils.contains(&#39;PACKAGECONF=
IG&#39;, &#39;systemd-system-service&#39;, &#39;pipewire.service&#39;, &#39=
;&#39;, d)}&quot;<br>
=C2=A0CONFFILES:${PN} +=3D &quot;${datadir}/pipewire/pipewire.conf&quot;<br=
>
@@ -285,9 +219,9 @@ FILES:${PN} =3D &quot; \<br>
=C2=A0 =C2=A0 =C2=A0${bindir}/pipewire-vulkan \<br>
=C2=A0&quot;<br>
<br>
-RRECOMMENDS:${PN}:append:class-target =3D &quot; \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0pipewire-modules-meta \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0pipewire-spa-plugins-meta \<br>
+RRECOMMENDS:${PN} +=3D &quot; \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pipewire-modules \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0pipewire-spa-plugins \<br>
=C2=A0&quot;<br>
<br>
=C2=A0FILES:${PN}-dev +=3D &quot; \<br>
@@ -366,9 +300,10 @@ FILES:${PN}-jack =3D &quot;\<br>
=C2=A0 =C2=A0 =C2=A0${libdir}/${PW_MODULE_SUBDIR}/jack/libjack*.so.* \<br>
=C2=A0&quot;<br>
<br>
-# Dynamic SPA plugin packages (see set_dynamic_metapkg_rdepends).<br>
+# Dynamic SPA plugin meta-package<br>
+DESCRIPTION:${PN}-spa-plugins =3D &quot;Pipewire SPA plugin meta-package&q=
uot;<br>
=C2=A0FILES:${PN}-spa-plugins =3D &quot;&quot;<br>
-RRECOMMENDS:${PN}-spa-plugins +=3D &quot;${PN}-spa-plugins-meta&quot;<br>
+ALLOW_EMPTY:${PN}-spa-plugins =3D &quot;1&quot;<br>
<br>
=C2=A0FILES:${PN}-spa-plugins-bluez5 +=3D &quot; \<br>
=C2=A0 =C2=A0 =C2=A0${datadir}/${SPA_SUBDIR}/bluez5/* \<br>
@@ -378,9 +313,10 @@ FILES:${PN}-spa-tools =3D &quot; \<br>
=C2=A0 =C2=A0 =C2=A0${bindir}/spa-* \<br>
=C2=A0&quot;<br>
<br>
-# Dynamic PipeWire module packages (see set_dynamic_metapkg_rdepends).<br>
+# Dynamic PipeWire module meta-package<br>
+DESCRIPTION:${PN}-modules =3D &quot;Pipewire modules meta-package&quot;<br=
>
=C2=A0FILES:${PN}-modules =3D &quot;&quot;<br>
-RRECOMMENDS:${PN}-modules +=3D &quot;${PN}-modules-meta&quot;<br>
+ALLOW_EMPTY:${PN}-modules =3D &quot;1&quot;<br>
<br>
=C2=A0CONFFILES:${PN}-modules-rt =3D &quot;${datadir}/pipewire/client-rt.co=
nf&quot;<br>
=C2=A0FILES:${PN}-modules-rt +=3D &quot; \<br>
-- <br>
2.43.0<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#251992): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/251992" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/251992</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122591338/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122591338/1686489</a><br>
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

--00000000000097fa430661d02d39--
