Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39673.1796228084175234242
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 08:14:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=V+P1Bgeo;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so68501105e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 08:14:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228082; cv=none;
        d=google.com; s=arc-20260327;
        b=I3sBxjrDvlvgAteecrq3co8ncmIwdvFrMManYppEuvshgaNFgUVnWpdVS7j0tPZLJs
         2JYUgu/xeFr92m7hFuh7ilHDNjvCUdhRcq//caKZr+IPmdC8LSVoUowD+h9eaWU3ySvH
         TFnbl926Hlrqzq+lBLiilpgwqGvBcJt90uHi4NJ1FIsvKlb3x9DvksgWz7n7YQDb5NEL
         yLa1hbHIA76ociO9qxI3OhUCocvswVO+FL9OgMFJbd5SBwckOl9BVu7OGRjs0bX72Nlc
         3wGegHqvy/lMtkd73EFBCRLAvaVXhVY5kMuFr9NYCgsus/VeVr77ZT+KyL8USk0oaHp5
         8Z9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=J+e/fsIU4aJfrVCDehnpyAH+rcQTIKIufA//oudXwto=;
        fh=HamUWbZ1nn6fi+ib2i1hp92CXnU0aPpkpfHYK2S+WrM=;
        b=Y/w9sSZs3bCk59tM0EN1rAdopzf+507Z36sN/m2I5NP4WZI2+0BiDiLySq6jYgglUf
         dSAu//0oddUOqx1Tm8h42I+fNgwGdieEXlC52Za/lU7rgbXXs0kGf3/CF1Q3Zv8Pm8/k
         dsI0LvqtU4kCjQ96iWgh/cgT+A0tsSst3LbzNt4GaJFs1HKQj9Cs3VJGsu9RzIynt5E3
         QNR6e+EOSB/17begiWkZfL16KddmpwinFs0T0jWwUqY5OGJUyVWGFMbvvOlONVHAEs5f
         tjQ4N7A9INNiOazG3dqppkapx+k8UrrwepYmIJEdzbkSPQtJc90l0Pym9OWxM5YhIwEE
         VquA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796228082; x=1796832882; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J+e/fsIU4aJfrVCDehnpyAH+rcQTIKIufA//oudXwto=;
        b=V+P1Bgeo/A8r2FlDI2+SnAD8uJhloQKv2ThiIbsLzAlNDvmG3jOwH5rCh8p4wHAxBA
         8uaS0fvDmbpeBYKv7kNB9oyjuYJb4WYP2WErqo13dDwGjIMlC9EyCyOUwEUp2qmdr9dD
         Ts260rvyu1BsbumXM9txN1rIviAC4ybqU48891iDxao7K5MOdcEOd699uVu378hcLeBV
         uQ33Pi42SbVO4fdT7acFLOIA1+sqvL6jaPzoGEZWJrCzUKKHlvgDatl0UkZ0fwsqge9H
         YXX5YPm5rjADnFjw89f3BCUfqX4M0IN+EGiZ100qXjN65ZzpuiYOwDaEdQEttojZ1OUp
         qt/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228082; x=1796832882;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J+e/fsIU4aJfrVCDehnpyAH+rcQTIKIufA//oudXwto=;
        b=MCdk3p/JrkEqNID9guSRxBDNHoSI/BHmaXT8XTXe6h1dqMFyo5Z03L6TjvO84qW2+t
         JqBvcS8mYlcmoVv8Pa4VU5CYMSf6uJK5E7I7zuQQTYjKSzDLgb32JXVDEevhxUHvoKk9
         oIuIbPuVQLRpTggteIE+js7X76pTjjRZxuxSwwgVMVEktEE2Du4m5ib3FJ/K+KVYcxMc
         DzCg398Ttg0fbUZVQyJfLXCdFuHNdQbD02fbhJ9vffyrskOwLyiqc+Y0b5ail1xC64fI
         WljoZpBS4c1g7aISenfVysBqlXa3EoWAJBjGJk8Htqne638ZEiewnS1a2eASI23bMbxO
         6ymA==
X-Gm-Message-State: APuU4Z85yQ4cwH06qDPYUgH2Swk8KAw5SSOAvs4SWIA9+Ol9FzSlhmBi
	fvuVQxcvbhL2i3uUCAqMmC/2J8WjchZwc4AYhwh0Qp9mjdL356DMiBKqSPxvTD+Br7oT+bce/bx
	aTTKs2e5l6qXS3DSADRxlerHnxL9N3TYiBpsW66WExA==
X-Gm-Gg: AZFdTZe9rOpFYlcKmU64eVAwsH7Utbo3SErf5jU70lJUz9C1cgCqrn3Ak2CfmGsR+6N
	mUutAfGH5NcOvswUPO1yBQGgQfbeYsu2x9CnrC5APAP48aUnVLns32r2QZI4PfL/DyoI04NJi9g
	PcUiOyJ244zN1CNqAFl/fmepiuFW7u+9r8pR0DhmhB6S/XG8NXx35UYOkuTgEEE5ZVTnADgjjzp
	DDMCRXZSqTMjX3o1zHzG4xBWWbUHp3wiDbLEJVXrwUht0/NOT/tHLZBvF/+nhXU+yzfUMTUtM5o
	v0RSSHmtDwNm4VDgXaocjnnndsr6f3cW/HDL7pq93SIkfaka8T44y0BnZt4A2jF8htO9eETqNup
	Q5+Hx82li7Ke/Nr38QqurPsGz5ZGsxjdGiNtbGl1uC2qM/V5N7HOp2vUwpI0wVTXU1UHO2Iw=
X-Received: by 2002:a05:600c:4f4e:b0:4bb:6c71:b268 with SMTP id
 5b1f17b1804b1-4bb8882672fmr839507945e9.6.1796228081245; Wed, 02 Dec 2026
 08:14:41 -0800 (PST)
MIME-Version: 1.0
References: <20261202114735.1577393-1-joaomarcos.costa@bootlin.com> <a3d152db-2a0c-489f-bc68-f0e9b9d40477@bootlin.com>
In-Reply-To: <a3d152db-2a0c-489f-bc68-f0e9b9d40477@bootlin.com>
From: Yoann Congal <yoann.congal@smile.fr>
Date: Wed, 2 Dec 2026 17:14:15 +0100
X-Gm-Features: Aa3M54qLNVt552e0xZWub619NYY5iyOsi81B7KNeAiADQmoTylNPJSBbtAi6rhU
Message-ID: <CAMSfU+4_qHFLXxUxRV321Hs1h8Sd6O7fYEVh_hORNNOpp56tuA@mail.gmail.com>
Subject: Re: [scarthgap][PATCH RESEND] zlib: fix CVE-2026-85091
To: Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Cc: openembedded-core@lists.openembedded.org, thomas.petazzoni@bootlin.com
Content-Type: multipart/alternative; boundary="000000000000b7f96e0661a8f0a1"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 16:14:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251844

--000000000000b7f96e0661a8f0a1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 2 d=C3=A9c. 2026 =C3=A0 16:40, Joao Marcos Costa <joaomarcos.costa@=
bootlin.com>
a =C3=A9crit :

> Hello,
>
> On 12/2/26 12:47 PM, Jo=C3=A3o Marcos Costa (Schneider Electric) wrote:
> > This vulnerability, marked as High [1], was fixed upstream [2] since
> > v1.4.
> >
> > Backport the fix to zlib v1.3.1.
> (...)
>
> That's actually a duplicated one...
> Devansh P. sent this a week ago:
> https://lists.openembedded.org/g/openembedded-core/message/250994


Thanks for the heads-up :)

Regards,

>
>
> --
> Best regards,
> Jo=C3=A3o Marcos Costa
>
>

--=20
Yoann Congal
Smile ECS

--000000000000b7f96e0661a8f0a1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0mer. 2 =
d=C3=A9c. 2026 =C3=A0=C2=A016:40, Joao Marcos Costa &lt;<a href=3D"mailto:j=
oaomarcos.costa@bootlin.com">joaomarcos.costa@bootlin.com</a>&gt; a =C3=A9c=
rit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0=
px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Hello=
,<br>
<br>
On 12/2/26 12:47 PM, Jo=C3=A3o Marcos Costa (Schneider Electric) wrote:<br>
&gt; This vulnerability, marked as High [1], was fixed upstream [2] since<b=
r>
&gt; v1.4.<br>
&gt; <br>
&gt; Backport the fix to zlib v1.3.1.<br>
(...)<br>
<br>
That&#39;s actually a duplicated one...<br>
Devansh P. sent this a week ago: <br>
<a href=3D"https://lists.openembedded.org/g/openembedded-core/message/25099=
4" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/g/op=
enembedded-core/message/250994</a></blockquote><div><br></div><div>Thanks f=
or the heads-up :)</div><div><br></div><div>Regards,=C2=A0</div><blockquote=
 class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px so=
lid rgb(204,204,204);padding-left:1ex"><br>
<br>
-- <br>
Best regards,<br>
Jo=C3=A3o Marcos Costa<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><br><span class=3D"gmail_si=
gnature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_signature"><d=
iv dir=3D"ltr"><font face=3D"Raleway, regular">Yoann Congal</font><div><fon=
t face=3D"Raleway, regular">Smile ECS</font></div></div></div></div>

--000000000000b7f96e0661a8f0a1--
