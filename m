Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7860.1798021788126052876
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 02:29:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=spHghVVJ;
 spf=pass (domain: gmail.com, ip: 209.85.160.182, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5608e3fb864so18640811cf.3
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 02:29:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798021787; cv=none;
        d=google.com; s=arc-20260327;
        b=OQqKagBToi9iHi67DGi1JFGQ8O2kNKU7W+FCVns6Nut3rpAmsPSeqfuxMrdoRRo3gw
         heGkpU914s2wRSpCY5UBftMxjLf/FTt1RYecxL5GyIqc1elGtf25EBTTevXVv3VlIj+J
         /N77VUZcgOIJJg4v89+RPYkJBpz3Rmunyw7BKAQAxZ+jDJh9KfaXaWxtt5kK1vQ5YWC1
         A3crDjN8PlUFveT2ctsOjqETu78T31pbX5HRo4hYt7S77dmMpJHS4hAHbxequGhBNHCM
         7S+thN/22EOiTlpzBOB886XfG8wkXGCiDMF68Ix3SEXuOiPX8veCHMi9IGW05dbArZjl
         tZNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jDG44GmJvsNz/vBDBzOac0MzHW44SDlttFfFw50tC0Q=;
        fh=MFyIurrzlcAAjTXrxrj8op00LrRcB6+3Sbq7pNBk6+4=;
        b=h+1efaurkcauluhx6G8L6csU1fAbFOacv+R54xfD/HRsHxufCMvZoVMu3VenUyMPwP
         6tTiegJLglmecdl+scjkzu2a7Skf/Uwz9EeMYElTuHPoN71JklM70fPAwG7ZjKiAIveV
         yOmGZybm9+KUB+pNmKhUV7K8qzq3OxTyWO6Jzg11FnDUR0iUdD5Zn8fwbjGg6+3K1sv8
         h7Kn/XVa5J2IhhZNY63UEUCkG9+cluOacgFSsMkG5rwjZt/Ez831cyqH/KDZirBBKWzB
         TLdInhG9SGeftmgoJmIaRZmg2yTrFlynCWLa0OCwwGbtqgSC7QypprJ/hK2vrt+64ks1
         yyDw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021787; x=1798626587; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jDG44GmJvsNz/vBDBzOac0MzHW44SDlttFfFw50tC0Q=;
        b=spHghVVJAavEZJJ5FRb4aiCzokV5yz3XdSDiAxrfa1sbm+ifMQXdwZvQdBjVfuVgvD
         4HheEYED03ftwNFajjgyDaH1zyKNFvQI91SsBDYHrDzpfhIZmW+3lo5V8oUnA5EAlkJG
         RnD1Mg9Ue98v8SxWCpEdHBjSg6f6u4VkRueRUfd2If1goqfulaZsnvlA2+xMY2qEDZfk
         P4G2fqOyZWEA4t2K+kGLj+eTY950booHgD7/7uint9S2SJ6W+0Q/4+VtVGFXIVU0ywzf
         AnyB0A1YSecK75lmZi6MHFgD6AgLdK+Rnyg1LmxCVRHasFDYW4AtOADpJ/dmYkK6tccK
         DBdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021787; x=1798626587;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jDG44GmJvsNz/vBDBzOac0MzHW44SDlttFfFw50tC0Q=;
        b=us07XmFwCl5aVHcq9jSurbZ0ufsg6hbHk9FXuKr3tOJMQAd+q8lHezIAvA8HLnTXNI
         m7MAzdfGZH65QD3wmWZhmMO6AOpfMwyagi71w3Tv197u5GaVTkuCfPmJHJX4L2zdwwHw
         tkEDmLemKdyLVWaM5AVi+BRR54sEOMJFO01hTNqZxAeXht3e7U+yMshsQs0xAMz7OWMp
         dLr6LxmvVtTW4O7GHzL5zd1mNiMY6PQdGWXNox984b//A1kYzAKMRL69quG5063sybTX
         MWzSLizaOVVtuClMx7jRbEodamLxq6DyXQnhC3VzmDVVO8duRqcUt91D6v1iybiSQ2AI
         VnkQ==
X-Gm-Message-State: AB4q+uHHEtCrp7PyaFVx9khhpnzQ8/qR1h0TZV+Ux60pK1C+ZmyUJIs7
	LuFRcYAibnBYnejZufYVws+hYK2CFh24N0hwgFQsvzhf+n+qLjGzzLLJFF3JCZjvcyPBdPWh4Ky
	RHVk69XXJKZ+pIujMmDjR87pOs3Y+8Qs=
X-Gm-Gg: AZFdTZcubcF8hN00/uHgdiRB2cImNMo9Mu6vZm5jy5E9AUmpi/2MUlzZmF0vsZpeEGa
	VOWuP/53H/Y9fks+pqVwxMDxZPh22FCJlQLi1WoRcifDvZ+EG8RP0vUAKJ9CiG7OemROoevZdK1
	ZHdOT9HS9ukJsEe2fRST93oaO8RAeamI3D3KBw6eyNgCTt4FUD9cWJtypap42hibYz6QXKXdFSh
	jMjyHjrmQShF/TrAaUxp88s5KBVJey7GkOhG9btVcfd+MWH1juaMIntHl3mNDNIqzDlb9PCpZl/
	t9dhsVejA7Fmio0qwBueRVihRYofECITVDqYCxyXeuMcSvKImgGuHFlAU0q/CmWmVi2paiPp7eg
	FDEO/firVc0i9N9T5TWgCfDlQMoiYgwxKPxltffwXrJ4Tp51Xkt5CL4VcsS20SJ7S5XZItZ+saR
	wbLdiaEoYn71XkVDY=
X-Received: by 2002:ac8:5716:0:b0:560:7fb5:5bb with SMTP id
 d75a77b69052e-5608f463242mr80991541cf.15.1798021786866; Wed, 23 Dec 2026
 02:29:46 -0800 (PST)
MIME-Version: 1.0
References: <20261222065856.381779-1-johannes.schneider@leica-geosystems.com>
In-Reply-To: <20261222065856.381779-1-johannes.schneider@leica-geosystems.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 11:29:35 +0100
X-Gm-Features: Aa3M54qQmG2aOpWIPp6trx-OKdljo8SCawMjcEsVzjtqYvPjyS5ThrYWCcbGDrw
Message-ID: <CANNYZj8GO-aR0mCZjO8dX6_dSobXdbatR1wgJ5sf1Dr5-=BTvQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] busybox: restore the sh link before the package
 manager removes it
To: johannes.schneider@leica-geosystems.com
Cc: openembedded-core@lists.openembedded.org, 
	Andrej Valek <andrej.v@skyrain.eu>
Content-Type: multipart/alternative; boundary="000000000000e798b706634a91e9"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 10:29:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253590

--000000000000e798b706634a91e9
Content-Type: text/plain; charset="UTF-8"

This feels like a work-around for something that I don't quite understand.
Why is the file removed twice by two different programs in the first place?
Shouldn't we rather ensure that only one or the other does it, by setting
clear ownership?

Alex

On Tue, 22 Dec 2026 at 07:59, Johannes Schneider via openembedded-core
<johannes.schneider=leica-geosystems.com@lists.openembedded.org> wrote:

> busybox ships ${base_bindir}/sh and also registers it with
> update-alternatives. When busybox is the last sh provider, the
> "update-alternatives --remove sh" in its prerm deletes that link, and the
> package manager then removes a file that is already gone. opkg and dpkg
> skip it silently; rpm warns, and log_check reports it for any image that
> removes busybox, e.g. through ROOTFS_RO_UNNEEDED with FORCE_RO_REMOVE:
>
>   warning: file /usr/bin/sh: remove failed: No such file or directory
>
> Put the link back at the end of the prerm when it is missing, so the
> package manager removes the file it owns.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com
> >
> ---
>  meta/recipes-core/busybox/busybox.inc | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/meta/recipes-core/busybox/busybox.inc
> b/meta/recipes-core/busybox/busybox.inc
> index 2ded1af74f..9da49cfa6b 100644
> --- a/meta/recipes-core/busybox/busybox.inc
> +++ b/meta/recipes-core/busybox/busybox.inc
> @@ -453,6 +453,16 @@ fi
>
>  """
>      d.prependVar('pkg_postinst:%s' % pkg, postinst)
> +
> +    # update-alternatives --remove deletes the packaged sh link; restore
> it for the package manager
> +    sh = d.expand('${PKGD}${base_bindir}/sh')
> +    if os.path.islink(sh):
> +        prerm = """
> +if test ! -e $D${base_bindir}/sh -a ! -h $D${base_bindir}/sh; then
> +    ln -s %s $D${base_bindir}/sh
> +fi
> +""" % os.readlink(sh)
> +        d.appendVar('pkg_prerm:%s' % d.getVar('PN'), prerm)
>  }
>
>  pkg_postinst:${PN}:prepend () {
>
> base-commit: def7a72e6c33688619f567049194f6808b5849c8
> --
> 2.43.0
>
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253547):
> https://lists.openembedded.org/g/openembedded-core/message/253547
> Mute This Topic: https://lists.openembedded.org/mt/122893745/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--000000000000e798b706634a91e9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>This feels like a work-around for something that I do=
n&#39;t quite understand. Why is the file removed twice by two different pr=
ograms in the first place? Shouldn&#39;t we rather ensure that only one or =
the other does it, by setting clear ownership?</div><div><br></div><div>Ale=
x</div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Tue, 22 Dec 2026 at 07:59, Johannes Schnei=
der via openembedded-core &lt;johannes.schneider=3D<a href=3D"mailto:leica-=
geosystems.com@lists.openembedded.org">leica-geosystems.com@lists.openembed=
ded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">busybox ships ${base_bindir}/sh and also registers it with<br>
update-alternatives. When busybox is the last sh provider, the<br>
&quot;update-alternatives --remove sh&quot; in its prerm deletes that link,=
 and the<br>
package manager then removes a file that is already gone. opkg and dpkg<br>
skip it silently; rpm warns, and log_check reports it for any image that<br=
>
removes busybox, e.g. through ROOTFS_RO_UNNEEDED with FORCE_RO_REMOVE:<br>
<br>
=C2=A0 warning: file /usr/bin/sh: remove failed: No such file or directory<=
br>
<br>
Put the link back at the end of the prerm when it is missing, so the<br>
package manager removes the file it owns.<br>
<br>
Assisted-by: Claude:claude-opus-5-5<br>
Signed-off-by: Johannes Schneider &lt;<a href=3D"mailto:johannes.schneider@=
leica-geosystems.com" target=3D"_blank">johannes.schneider@leica-geosystems=
.com</a>&gt;<br>
---<br>
=C2=A0meta/recipes-core/busybox/busybox.inc | 10 ++++++++++<br>
=C2=A01 file changed, 10 insertions(+)<br>
<br>
diff --git a/meta/recipes-core/busybox/busybox.inc b/meta/recipes-core/busy=
box/busybox.inc<br>
index 2ded1af74f..9da49cfa6b 100644<br>
--- a/meta/recipes-core/busybox/busybox.inc<br>
+++ b/meta/recipes-core/busybox/busybox.inc<br>
@@ -453,6 +453,16 @@ fi<br>
<br>
=C2=A0&quot;&quot;&quot;<br>
=C2=A0 =C2=A0 =C2=A0d.prependVar(&#39;pkg_postinst:%s&#39; % pkg, postinst)=
<br>
+<br>
+=C2=A0 =C2=A0 # update-alternatives --remove deletes the packaged sh link;=
 restore it for the package manager<br>
+=C2=A0 =C2=A0 sh =3D d.expand(&#39;${PKGD}${base_bindir}/sh&#39;)<br>
+=C2=A0 =C2=A0 if os.path.islink(sh):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 prerm =3D &quot;&quot;&quot;<br>
+if test ! -e $D${base_bindir}/sh -a ! -h $D${base_bindir}/sh; then<br>
+=C2=A0 =C2=A0 ln -s %s $D${base_bindir}/sh<br>
+fi<br>
+&quot;&quot;&quot; % os.readlink(sh)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 d.appendVar(&#39;pkg_prerm:%s&#39; % d.getVar(=
&#39;PN&#39;), prerm)<br>
=C2=A0}<br>
<br>
=C2=A0pkg_postinst:${PN}:prepend () {<br>
<br>
base-commit: def7a72e6c33688619f567049194f6808b5849c8<br>
-- <br>
2.43.0<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253547): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253547" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253547</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122893745/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122893745/1686489</a><br>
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

--000000000000e798b706634a91e9--
