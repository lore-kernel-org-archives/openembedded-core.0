Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13850.1797680364426999377
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 03:39:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QoNM/Wu2;
 spf=pass (domain: gmail.com, ip: 209.85.219.54, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921d253bb28so25977456d6.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 03:39:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797680363; cv=none;
        d=google.com; s=arc-20260327;
        b=oeAhcbYav4IPaTY0aYwl/5ls3HzVzjSlCqHiddTGk90DxielLzl94fZm4hjN5hENHb
         OuSKNVRUEaX5gRZ18ekLkW57XuNNw74ym4w1RqA/CVSrXvggIseXsuCRdo9LdT8Whn28
         UHjIdvWK/vdW+DvmSuzMicT7NFZgF6zFr0ZBwUQ6w93Q87Bt8EP1HQ7Ssnszjfv/sxup
         n7/JHtYgDQhZ5xMLdJfkL+OpDUwJKCjnouuOpmn/x8iLDoeEEAefROFkAoz9a7EWDZ1f
         LckCfY37bdOBoxRTbUnOM7gaLxoRWafFhdA2TorohRstBg/tiJ7casA/8R6PzUtBchQy
         STiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=m2Apnq1604CbNlWBmcluJ1Mx+UowfX2IOSs1sAhZjfY=;
        fh=6Z4xUuTqkcxNv6cvnn0HdSGcZYvnhz2BRm++iEwx924=;
        b=m1HwZja98aw0zTq4xWAyfoRx+XMhTr6zYrGlKYcjijg7MDLW/TQeT+jjJ5QGYCJsT2
         4G5fubs05eMEEuxxzgInlw+kwbIe1C48rOYZ9g6x1kdLvcPZXMhTJIUF5VgpNqcAKQQR
         pnKh11JBH+cfIWnIzTe3maoRYOl5pVI2ITz4ZTvbB8o1G0+n1J+pphOGE283ZZJBvIQP
         dadYfSPrEskczQKHkBno/PIwkvvIgkfi721mVnMe2RqWg5xdnQ1AmvHq97xtAvvYKCeP
         YRqw2Jfu/VFOXjqRsimsxeG1CmvtThP84FickNyqLoGlK631jBMVL8DzVK+GBVijAwe5
         rrdw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797680363; x=1798285163; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2Apnq1604CbNlWBmcluJ1Mx+UowfX2IOSs1sAhZjfY=;
        b=QoNM/Wu2vNxj5HAojte9xHUiUKGwPxQIDOYLL+b818TMnHpXJV5ghDmwiJi5lChKZt
         5tMF2kOYw3gouv6kVGNItLcGkZ48CyVfxgy80VkzkYukrihkGzC41vRga2y7V8p31fex
         I3559Mv0jKQ0nzGqDm2n7pHw3pNudr0l0UHSFh8cF3Lc5A98IacGB5wXM9OBQm7bUyQf
         GCkH+XV7Sb9DZ8gjYdXnoNU3PWTahcf8gYCq/LlXmkpphm/yg+lbJZCRVUvwvqI7vcfA
         5HxZPmpGvVQr4Hq0u9DkYJtwNhr3NRg3mS732muRQbFww67GabQiDLFtQzMH6cX+S9oZ
         Vvlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680363; x=1798285163;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2Apnq1604CbNlWBmcluJ1Mx+UowfX2IOSs1sAhZjfY=;
        b=jur844CXwLjS5wiT8gkibjHSXdykXmTrsPfA/jV0+xTvfVavNxDM/Sf6NVn1F/gkFM
         5j+N53LeWveBKNpwGOHqXPD1X3jaPNJte56W5Akh4bYmDRY6U6YzzWKT3Ok8xmo9B/ut
         h7ALuJnbzUwOuewEKdoBSEE5KRedIy0e79BwlAC84MsQcluv+iAC4ATO4eftpezYZIfd
         7ghkEA6idSyN/0WEZUly86J9aIc6S7HvBo/lyGM7YSuILLPYrHcBUMi4rH2QGBlP25I4
         /+K4OB9tBJLwjppfA5TTHZWf+dnGVxAvekUw7T2P4471q2qPlsIMbIEJfLNnaiVScHPy
         /7cA==
X-Gm-Message-State: AB4q+uE0HiOknXcxsL2jIbrmrC7PGPG/SXtaBrEem9o9sdLFMMidlVOv
	a8WaM7A/3W/EGiEu9gwcYyprNbr35XtjJGRFjTIqzEoDtBKovuvsGOkWa/R8HgIPFvLSuvg4XLL
	Bu2VgJGEkHtEvqn0/3OBSEwWRkY25MBc=
X-Gm-Gg: AZFdTZdNYS+m9oOjwaXXPZq4+/JlCmGeAzwbbF8vT3bN3TDGWlLDVgNPfFrWvCcd5QI
	6y3CRihFDBAdNhBC1j5z240iq2XbLxl/9HsxjnZRrgNtQT50/EvaDLf2VwOVCBINfIPoO6BRJYQ
	7xiTEZVYiMPPDwKIaX7jubs7EnOccSM0P5K+L0LkF2QWaGeKY21gaHsvwqp5iGF4dPcZd1Ed8Fc
	B5yWUwuUD2hIncsPcYSUuuVZxjnx8qHnf7y9PtbnDv31cbmeQLyQj/x1ta3Rw3aRUslx2zc91ZE
	A97FoiBwF9HSpC2PIfrSxBM5yWUf7/CVr+d/abMNr3axM0owhrWwAG6CaqURp1WHlWBUBjZ7osA
	WnLQ8pUephJK/aEkUPjlAjC3F39jFdrXj/T+Im5Wk9RCsgRMt6vbMgGKzGFI6UVrwf/bR3nfCpy
	vSPWKEdaXFXDtPFaP4
X-Received: by 2002:a05:6214:598e:b0:921:da3b:69ab with SMTP id
 6a1803df08f44-9246ed9cfbemr20258346d6.41.1797680363375; Sat, 19 Dec 2026
 03:39:23 -0800 (PST)
MIME-Version: 1.0
References: <20261218133006.56253-1-jaipaul.cheernam@est.tech> <20261218133006.56253-2-jaipaul.cheernam@est.tech>
In-Reply-To: <20261218133006.56253-2-jaipaul.cheernam@est.tech>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sat, 19 Dec 2026 12:39:12 +0100
X-Gm-Features: Aa3M54qfyaF4J68tGFFIOwQtFMusV0xtPuO4iUCsXlt3SUPpzGvk-FK13V7dRO0
Message-ID: <CANNYZj8BQ0th3YS4TF74nXJFCprBccenywSNw4dWsMaFKJ_P1w@mail.gmail.com>
Subject: Re: [OE-core] [wrynose][PATCH 1/2] apr-util: inherit upstream-stable-release-point
To: jaipaul.cheernam@est.tech
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000007a928b0662fb13a7"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 11:39:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253370

--0000000000007a928b0662fb13a7
Content-Type: text/plain; charset="UTF-8"

This needs to go to master first?

Also it's better to provide links where reviewers can see presence of
stable branches and a list of commits on them (that should clearly look
like bugfixes only).

Alex

On Fri, 18 Dec 2026 at 14:30, Jaipaul Cheernam via openembedded-core
<jaipaul.cheernam=est.tech@lists.openembedded.org> wrote:

> apr-util only makes 1.6.x point releases, with security and build fixes.
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---
>  meta/recipes-support/apr/apr-util_1.6.5.bb | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/meta/recipes-support/apr/apr-util_1.6.5.bb
> b/meta/recipes-support/apr/apr-util_1.6.5.bb
> index ba1e3359ff..b3692b4db4 100644
> --- a/meta/recipes-support/apr/apr-util_1.6.5.bb
> +++ b/meta/recipes-support/apr/apr-util_1.6.5.bb
> @@ -22,7 +22,7 @@ EXTRA_OECONF =
> "--with-apr=${STAGING_BINDIR_CROSS}/apr-1-config \
>                 --without-sqlite2 \
>                 --with-expat=${STAGING_DIR_HOST}${prefix}"
>
> -inherit autotools lib_package binconfig multilib_script
> +inherit autotools lib_package binconfig multilib_script
> upstream-stable-release-point
>
>  MULTILIB_SCRIPTS = "${PN}-dev:${bindir}/apu-1-config"
>
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253304):
> https://lists.openembedded.org/g/openembedded-core/message/253304
> Mute This Topic: https://lists.openembedded.org/mt/122823827/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--0000000000007a928b0662fb13a7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>This needs to go to master first?</div><div><br></div=
><div>Also it&#39;s better to provide links where reviewers can see presenc=
e of stable branches and a list of commits on them (that should clearly loo=
k like bugfixes only).</div><div><br></div><div>Alex</div></div><br><div cl=
ass=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_a=
ttr">On Fri, 18 Dec 2026 at 14:30, Jaipaul Cheernam via openembedded-core &=
lt;jaipaul.cheernam=3D<a href=3D"mailto:est.tech@lists.openembedded.org">es=
t.tech@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex">apr-util only makes 1.6.x point releases, with=
 security and build fixes.<br>
<br>
Signed-off-by: Jaipaul Cheernam &lt;jaipaul.cheernam@est.tech&gt;<br>
---<br>
=C2=A0meta/recipes-support/apr/<a href=3D"http://apr-util_1.6.5.bb" rel=3D"=
noreferrer" target=3D"_blank">apr-util_1.6.5.bb</a> | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/meta/recipes-support/apr/<a href=3D"http://apr-util_1.6.5.bb" =
rel=3D"noreferrer" target=3D"_blank">apr-util_1.6.5.bb</a> b/meta/recipes-s=
upport/apr/<a href=3D"http://apr-util_1.6.5.bb" rel=3D"noreferrer" target=
=3D"_blank">apr-util_1.6.5.bb</a><br>
index ba1e3359ff..b3692b4db4 100644<br>
--- a/meta/recipes-support/apr/<a href=3D"http://apr-util_1.6.5.bb" rel=3D"=
noreferrer" target=3D"_blank">apr-util_1.6.5.bb</a><br>
+++ b/meta/recipes-support/apr/<a href=3D"http://apr-util_1.6.5.bb" rel=3D"=
noreferrer" target=3D"_blank">apr-util_1.6.5.bb</a><br>
@@ -22,7 +22,7 @@ EXTRA_OECONF =3D &quot;--with-apr=3D${STAGING_BINDIR_CROS=
S}/apr-1-config \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 --without-sqlite2 \=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 --with-expat=3D${ST=
AGING_DIR_HOST}${prefix}&quot;<br>
<br>
-inherit autotools lib_package binconfig multilib_script<br>
+inherit autotools lib_package binconfig multilib_script upstream-stable-re=
lease-point<br>
<br>
=C2=A0MULTILIB_SCRIPTS =3D &quot;${PN}-dev:${bindir}/apu-1-config&quot;<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253304): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253304" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253304</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122823827/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122823827/1686489</a><br>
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

--0000000000007a928b0662fb13a7--
