Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21489.1797516779608716971
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 06:12:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qrsCOUZS;
 spf=pass (domain: gmail.com, ip: 209.85.217.50, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db39aa0479so440983137.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 06:12:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797516779; cv=none;
        d=google.com; s=arc-20260327;
        b=n7qa25AccQjVGuMSokyygdeMHkfribXySruYwqzqYFzy4GPQd66j7+KVmOsf5U3ups
         cCTyGHAf72lEXUgj8LW+qEHA1+dVLhj9JSOhZtWonHH2H8KwOXjj1ZIzkF/t/8YLfD4k
         IRCkR+krO8Jmy9N23AYn7z6CutCEOF7tF3VWlOYWGTTBU9Hu1XxGh6SBKnccnWOrze+7
         GX2bUFSkrseUmytJzZRBht5vtnUEZNCukv67bvQarNCTKkuTV75RzwoSsNTfjuVWMRKh
         B/efs13bMzKz7xfnj3Rc0Cna3uJpRaC/V/NHV9AjbCXPLwlxuT6q6xu/870iuJqQW9Fe
         f8HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tXSeFZULYOxN4T8x6JZtxkQlGbqhkJrThh71X8npVwc=;
        fh=Tyc0Jk2T+8fGWDixU3qFe8BDCZOG+4XtkeWc0U40ryA=;
        b=PJgcPsbZgknvXP7+YerpndHmqDnFNF7SKDu+cBPnOC3c2aDYtB+IffpcTuDrZ8ejbP
         fdEKEaTLYI3c+qgE0vx/ywM2l2Gdbqit51NSkcSC/WX8vQbj6lQGzUdrrIuwcckcBj7d
         m/2QqyKoRKzDjzZCmFFIpBt27rZw/Ft7wBJMKtCx49rNesjiuFINcaASsE2oRVXKPa2a
         fPPPzWiEMxEnNxChJpxB1ujck6xKMB5kgRQhU7bGCHjUNOplKMw6fb/m2/gf2/OJ4A8K
         27jZE1q8ZMjc8kv0NQOSP/Twl2SYfbdsN+hQoc9vNK8g4l/ttLN+lkUYpH3OWzPH+Z8V
         kgeA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516779; x=1798121579; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tXSeFZULYOxN4T8x6JZtxkQlGbqhkJrThh71X8npVwc=;
        b=qrsCOUZS1J/T/ryVmROOtgaslTfmQoYuxwMEFxpBomMZeB6rHghH+6gBwWtWSpF/Dj
         YxK2dSv99h6NXvJUNa6IK+S6x+4WG79/WWWFu+EaKArN+250cbdibAC7pNX0a1bhDoKi
         4oShqjS9wQRwdrDFCRPxhB0K4cYPSfy84MOgIDAJQI8oYwAzb86ChGH3jfJG/F65AN2S
         9mF56w9vtd3wwcpN1YL9z0RmAbs9mv2ekLuccggd5s/xrK/eWxEUYdOO7UpgKeyD5Vt4
         40JwKnfcodM1xRugaGckBblYTqGiyQ+vkpIC/O1ShGrQYm5tdrm1LaxI4tnRfWdezFbo
         GeWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516779; x=1798121579;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tXSeFZULYOxN4T8x6JZtxkQlGbqhkJrThh71X8npVwc=;
        b=hWFXo93zdf3v8urm92Fv33gqjS/8vMQpNQaCK017UEIzTnvypUct68n0KhAYXzsISP
         1AqxZ8kwpwNxGz1Tviyxq3dYmyyJiBvjfYx50XTc+ELzDgazVSq/a8GvN/GpqG2DV0vy
         KJ78Y2zGk6yPZyZGteIW2wcZaYBQ42Rr3JWZDV/41Thnt+t9G1y3Io2pNsd8bMTVA428
         8b7QCsg4jFQYCcpwvZtGIt11n9njz0Dq4c0M1kaV4I0YA/OjNMoN2HTfv6ij5DIFP+NC
         He68ViC+iFHVcM9L6noeImXYw8mlX59EFzAhGXe5U7nM794nXh0YbtlWIp/+yNXXmEwD
         Tx8g==
X-Gm-Message-State: AB4q+uFhZ6UuLPl0ubDgYaDoV8yUF2mbEYeQS9oh5uAK/wBrr9hEL68T
	7KkfRvqx3mLEv9FPkZLUgUPdQb1b7fw3mh2/D52rID5LAouO5kh3p6M2J0NpzZD4NtxA87UdrYW
	H88Z7dpHSN3hzwwLxUp0ZO0fgIdMb22U=
X-Gm-Gg: AZFdTZeGZKAHkny9kdNqTG4nrATbqZbYjkf2H3/mqFX4+WXDZ7tbYQR3Bd0GFvfuIMN
	byNAtkSKEjXwfwX+FLCRnboFEfrdibL+U7vpXi+NJZRJ7NfCy61q3RrPQFHcsRcff5ycH7mqNsN
	/pqsWsfE0Sq3zfvlC2ofsdrBNAuMzl4UbnqZZl4DHf2nYT3X9MECRMZqSSJ10UQVVXWncKcWuRL
	tAEjKYRHjJs+HKLSDm5ofHrPJKEnzMxy4TFSxi6DhQ5X6Q3f2d/PE5JL418Nbi+oEHhLoWKUDSw
	1oL63PhBBML5x2nx/B5Qf7nVUk4o0X4uFQxAo53OJuf6/r6jsOv/Honl8YfkTNrjOndvtfjFQYR
	krgQtUp1TIAme1eXWW9Ogaiy1tzFONRftKvqDhNMb6bbTvkovPxS/iCNENke6DN1CjVwKFsWy4r
	IwNpL6nxJAuBABPiHROGe8mja9AmVEotXivNtUY/vbmIWlw+molu0kTAwpIp2kKygRXA2tm+1bZ
	lw=
X-Received: by 2002:a05:6102:8614:10b0:7c4:613b:2e22 with SMTP id
 ada2fe7eead31-7dd6c34127cmr284906137.10.1797516778439; Thu, 17 Dec 2026
 06:12:58 -0800 (PST)
MIME-Version: 1.0
References: <20261217115940.1941192-1-richard.purdie@linuxfoundation.org>
In-Reply-To: <20261217115940.1941192-1-richard.purdie@linuxfoundation.org>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Thu, 17 Dec 2026 09:12:47 -0500
X-Gm-Features: Aa3M54rIzF8gCr_RShuPMX0iYlOHg_Ond1XmMwesHzJFwIGB_h20Um9EyTIXjM8
Message-ID: <CADkTA4Nf+ihgk7AgR=qfPXR8Fk=iDz+SQ8TkwWrs8PfU8admBw@mail.gmail.com>
Subject: Re: [PATCH] kernel-devsrc: Use boolean types for KERNELDEV_VERSIONED_PACKAGE
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000000e8d8b0662d4fd74"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 14:13:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253205

--0000000000000e8d8b0662d4fd74
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:59=E2=80=AFAM Richard Purdie <
richard.purdie@linuxfoundation.org> wrote:

> Use the new boolean types for the newly added KERNELDEV_VERSIONED_PACKAGE
> variable.
>

Ack'd. Looks good to me.

I didn't realize the bulk of my series had landed. I'll rebase on top of
master and send more shortly.

Bruce



>
> Cc: Bruce Ashfield <bruce.ashfield@gmail.com>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> ---
>  meta/recipes-kernel/linux/kernel-devsrc.bb | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/meta/recipes-kernel/linux/kernel-devsrc.bb
> b/meta/recipes-kernel/linux/kernel-devsrc.bb
> index f1d64924450..e87f62423f7 100644
> --- a/meta/recipes-kernel/linux/kernel-devsrc.bb
> +++ b/meta/recipes-kernel/linux/kernel-devsrc.bb
> @@ -66,13 +66,13 @@ KERNELDEV_SOURCE_SPINE ?=3D "block certs crypto fs
> include init io_uring ipc kerne
>
>  KERNEL_BUILD_ROOT =3D "${nonarch_base_libdir}/modules/"
>
> -# Set to "1" to package the tree as kernel-devsrc-<kernel version>, so t=
he
> +# Set to True to package the tree as kernel-devsrc-<kernel version>, so
> the
>  # trees of two kernel versions can be installed side by side.
> kernel-devsrc
>  # then only holds the /usr/src/kernel link and depends on the version it
>  # points at, like the kernel's own kernel-image/kernel-modules packages.
>  # Installing or upgrading kernel-devsrc moves the link to that version,
> and
>  # anything that looks for kernel-devsrc by name still finds it.
> -KERNELDEV_VERSIONED_PACKAGE ?=3D ""
> +KERNELDEV_VERSIONED_PACKAGE ?=3D False
>
>  # The 'build' level: what is needed to build out of tree modules against
> the
>  # kernel ('make scripts prepare' on target), and what kernel-devsrc has
> @@ -590,12 +590,12 @@ FILES:${PN} =3D "${KERNEL_BUILD_ROOT}
> ${KERNEL_SRC_PATH} /usr/src/kernel-source-*.
>
>  # The versioned tree (KERNELDEV_VERSIONED_PACKAGE). It is ahead of ${PN}
> in
>  # PACKAGES, so it takes everything but the /usr/src/kernel link.
> -PACKAGES =3D+ "${@'${PN}-tree' if d.getVar('KERNELDEV_VERSIONED_PACKAGE'=
)
> =3D=3D '1' else ''}"
> +PACKAGES =3D+ "${@'${PN}-tree' if d.getBool('KERNELDEV_VERSIONED_PACKAGE=
')
> else ''}"
>  PKG:${PN}-tree =3D
> "${PN}-${@legitimize_package_name(d.getVar('KERNEL_VERSION') or '')}"
>  FILES:${PN}-tree =3D "${KERNEL_BUILD_ROOT} /usr/src/kernel-source-*.tar.=
bz2"
>  RDEPENDS:${PN}-tree =3D "${@bb.utils.contains('PACKAGECONFIG', 'build',
> '${KERNELDEV_BUILD_RDEPENDS}', '', d)}"
>  SKIP_FILEDEPS:${PN}-tree =3D "${SKIP_FILEDEPS:${PN}}"
> -RDEPENDS:${PN} +=3D "${@'${PN}-tree (=3D ${EXTENDPKGV})' if
> d.getVar('KERNELDEV_VERSIONED_PACKAGE') =3D=3D '1' else ''}"
> +RDEPENDS:${PN} +=3D "${@'${PN}-tree (=3D ${EXTENDPKGV})' if
> d.getBool('KERNELDEV_VERSIONED_PACKAGE') else ''}"
>
>  # Added to RDEPENDS:${PN} by the 'build' PACKAGECONFIG
>  KERNELDEV_BUILD_RDEPENDS =3D "bc python3-core flex bison ${TCLIBC}-utils
> gawk"
>


--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--0000000000000e8d8b0662d4fd74
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 17, 2026 at 6:59=
=E2=80=AFAM Richard Purdie &lt;<a href=3D"mailto:richard.purdie@linuxfounda=
tion.org">richard.purdie@linuxfoundation.org</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex">Use the new boolean types for t=
he newly added KERNELDEV_VERSIONED_PACKAGE<br>
variable.<br></blockquote><div><br></div><div><div class=3D"gmail_default" =
style=3D"font-size:small">Ack&#39;d. Looks good to me.<br><br>I didn&#39;t =
realize the bulk of my series had landed. I&#39;ll rebase on top of master =
and send more shortly.</div><div class=3D"gmail_default" style=3D"font-size=
:small"><br></div><div class=3D"gmail_default" style=3D"font-size:small">Br=
uce</div><br></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">
<br>
Cc: Bruce Ashfield &lt;<a href=3D"mailto:bruce.ashfield@gmail.com" target=
=3D"_blank">bruce.ashfield@gmail.com</a>&gt;<br>
Signed-off-by: Richard Purdie &lt;<a href=3D"mailto:richard.purdie@linuxfou=
ndation.org" target=3D"_blank">richard.purdie@linuxfoundation.org</a>&gt;<b=
r>
---<br>
=C2=A0meta/recipes-kernel/linux/<a href=3D"http://kernel-devsrc.bb" rel=3D"=
noreferrer" target=3D"_blank">kernel-devsrc.bb</a> | 8 ++++----<br>
=C2=A01 file changed, 4 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/meta/recipes-kernel/linux/<a href=3D"http://kernel-devsrc.bb" =
rel=3D"noreferrer" target=3D"_blank">kernel-devsrc.bb</a> b/meta/recipes-ke=
rnel/linux/<a href=3D"http://kernel-devsrc.bb" rel=3D"noreferrer" target=3D=
"_blank">kernel-devsrc.bb</a><br>
index f1d64924450..e87f62423f7 100644<br>
--- a/meta/recipes-kernel/linux/<a href=3D"http://kernel-devsrc.bb" rel=3D"=
noreferrer" target=3D"_blank">kernel-devsrc.bb</a><br>
+++ b/meta/recipes-kernel/linux/<a href=3D"http://kernel-devsrc.bb" rel=3D"=
noreferrer" target=3D"_blank">kernel-devsrc.bb</a><br>
@@ -66,13 +66,13 @@ KERNELDEV_SOURCE_SPINE ?=3D &quot;block certs crypto fs=
 include init io_uring ipc kerne<br>
<br>
=C2=A0KERNEL_BUILD_ROOT =3D &quot;${nonarch_base_libdir}/modules/&quot;<br>
<br>
-# Set to &quot;1&quot; to package the tree as kernel-devsrc-&lt;kernel ver=
sion&gt;, so the<br>
+# Set to True to package the tree as kernel-devsrc-&lt;kernel version&gt;,=
 so the<br>
=C2=A0# trees of two kernel versions can be installed side by side. kernel-=
devsrc<br>
=C2=A0# then only holds the /usr/src/kernel link and depends on the version=
 it<br>
=C2=A0# points at, like the kernel&#39;s own kernel-image/kernel-modules pa=
ckages.<br>
=C2=A0# Installing or upgrading kernel-devsrc moves the link to that versio=
n, and<br>
=C2=A0# anything that looks for kernel-devsrc by name still finds it.<br>
-KERNELDEV_VERSIONED_PACKAGE ?=3D &quot;&quot;<br>
+KERNELDEV_VERSIONED_PACKAGE ?=3D False<br>
<br>
=C2=A0# The &#39;build&#39; level: what is needed to build out of tree modu=
les against the<br>
=C2=A0# kernel (&#39;make scripts prepare&#39; on target), and what kernel-=
devsrc has<br>
@@ -590,12 +590,12 @@ FILES:${PN} =3D &quot;${KERNEL_BUILD_ROOT} ${KERNEL_S=
RC_PATH} /usr/src/kernel-source-*.<br>
<br>
=C2=A0# The versioned tree (KERNELDEV_VERSIONED_PACKAGE). It is ahead of ${=
PN} in<br>
=C2=A0# PACKAGES, so it takes everything but the /usr/src/kernel link.<br>
-PACKAGES =3D+ &quot;${@&#39;${PN}-tree&#39; if d.getVar(&#39;KERNELDEV_VER=
SIONED_PACKAGE&#39;) =3D=3D &#39;1&#39; else &#39;&#39;}&quot;<br>
+PACKAGES =3D+ &quot;${@&#39;${PN}-tree&#39; if d.getBool(&#39;KERNELDEV_VE=
RSIONED_PACKAGE&#39;) else &#39;&#39;}&quot;<br>
=C2=A0PKG:${PN}-tree =3D &quot;${PN}-${@legitimize_package_name(d.getVar(&#=
39;KERNEL_VERSION&#39;) or &#39;&#39;)}&quot;<br>
=C2=A0FILES:${PN}-tree =3D &quot;${KERNEL_BUILD_ROOT} /usr/src/kernel-sourc=
e-*.tar.bz2&quot;<br>
=C2=A0RDEPENDS:${PN}-tree =3D &quot;${@bb.utils.contains(&#39;PACKAGECONFIG=
&#39;, &#39;build&#39;, &#39;${KERNELDEV_BUILD_RDEPENDS}&#39;, &#39;&#39;, =
d)}&quot;<br>
=C2=A0SKIP_FILEDEPS:${PN}-tree =3D &quot;${SKIP_FILEDEPS:${PN}}&quot;<br>
-RDEPENDS:${PN} +=3D &quot;${@&#39;${PN}-tree (=3D ${EXTENDPKGV})&#39; if d=
.getVar(&#39;KERNELDEV_VERSIONED_PACKAGE&#39;) =3D=3D &#39;1&#39; else &#39=
;&#39;}&quot;<br>
+RDEPENDS:${PN} +=3D &quot;${@&#39;${PN}-tree (=3D ${EXTENDPKGV})&#39; if d=
.getBool(&#39;KERNELDEV_VERSIONED_PACKAGE&#39;) else &#39;&#39;}&quot;<br>
<br>
=C2=A0# Added to RDEPENDS:${PN} by the &#39;build&#39; PACKAGECONFIG<br>
=C2=A0KERNELDEV_BUILD_RDEPENDS =3D &quot;bc python3-core flex bison ${TCLIB=
C}-utils gawk&quot;<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--0000000000000e8d8b0662d4fd74--
