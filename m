Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16240.1795973282141813905
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 09:28:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HjTY+vBH;
 spf=pass (domain: gmail.com, ip: 209.85.219.49, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so84583176d6.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 09:28:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795973281; cv=none;
        d=google.com; s=arc-20260327;
        b=mv9+wI9Uk758cxrBYMs4U4LeQO4rYr0d1bGN3Ezi3cvkZOma/EIm1SKkAjBPbhkpV1
         DDhG0uiavRjajEAOQX/H7WwyPRv+WjPmE73aIb25ntmk/D59RwuOT6DcldqCtWpMsHmh
         GVd0m+/UF3WGPSUOwVcKXqtfJd5cV8I3CTK6Pi78zcqxO133Y49Sl44W6abn1dxQMshu
         Oql/w+Uo/Oc0tPlqrtGA8W2CHEyTBlvaKLA3whPIkQ2KsCyjSK4zY23DsMSAfwNER8aX
         PkdQq6Pe9+o3EZuCLWAykceWiEwBQTpXf/M8ky/Ru38qzTKFaFnWlITgH5og2M+BS+9c
         C6Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mKFpOcVYNZ0f93Y2FE1S/3vh4Nit3KgbdUFlI+n1KVs=;
        fh=5DhW9xL1ziXTsF9REZsbZ5g/4qqhvKH6kKTi1CUm2gQ=;
        b=fNl2byEQALZGfxnLWvodR0x/ju3xkCXZDx2cilBVJ+EoIslS+E8cPLsxsSHQFdyViF
         ZBEgl3/3JWIhpBZ4X6S9I46zuaraXzoMkR4YtGqrHYt1mJq7bUXYkEntVKlWCO9Ej6MC
         /YaoK1enM790LexxuFfmPOSp2zpJuXn6blWakE0rltSEOFAPYCx/CfgScRhI99xKlHV6
         DF4o3J6lsTxqcQX27svWPA/C95bIfxHBYY8qk5hjRewZ4EXtaulQfLFGJ1SY3PZN8E/J
         5tUXKdgsgmvYMavqnJ5pjlrnbpPwwDQOMjeZn2/rvrWaIYTh2Vi1lXhnawy/U8Vf4J9n
         UVBg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795973281; x=1796578081; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mKFpOcVYNZ0f93Y2FE1S/3vh4Nit3KgbdUFlI+n1KVs=;
        b=HjTY+vBHOqmufqP3rcaU+ibG2qWNezMHDbP1YOxy1US0wi3HnPpd65OTNcividgJZo
         aerfodErzeuISghOtaV6dzhIs/MxuSPAJCE1IgjzdE+pA17mh99MGz0B//T/fnTPVA7g
         9dfBSXu7lIgOrzDmjhXs5tpXkGuseOxvqx0IaZTmbXjhkhZNWxLlMu37EXAgGY9IyaHp
         f9pH81Cfg7bQeuLXrKnMx1cqd0vNbVLqYzEZyaE1eHWwWE/oR7Ro8PaEE6lOXziRc6qZ
         MtnhemA/fB5oJQZNQdJtE9hqRnw/AhYX26i6XFjVUyBa6L+iiU5+D8jPMjF0KYXL5pYh
         afCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795973281; x=1796578081;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mKFpOcVYNZ0f93Y2FE1S/3vh4Nit3KgbdUFlI+n1KVs=;
        b=j7QI7RBqyc2VYaeDiO0Qv1KZygY8xXMOgWne1L1KHdaYYZV3WLlXirR4PpRTSjweMB
         oQY67X8GOLRPtGA88CQJhUObPXTLdCq1P3f4fqMdaHv9z6QAFn/Mgf0ViV5Q22z70yTw
         l7PMwLItFWnmmLTbuKaW96/7TEaY9OEOV2RGpY0K9Zxl8xk886BgV88kcK1DDYU+ekU/
         d7DI+2w1JtsRTbXvLCSgRf8ey6RcN+jJwuARRDxTI8JHpFQqBEV2zT7+1Zy7xwzy0evw
         GyT7hkZZBfnVlFSwsw7iOJZ0DEJACFNn/M2pk8amx+TYGEXPxmRGOGFC2Obz7VoO8Lsc
         K9nA==
X-Forwarded-Encrypted: i=1; AL+hErGEoXat/KEe4Oi3y37Ffkanzq9yBh4sHtVV4/GU4tMzTWuDLpQnV+a9l7sINYaW5JLj48TexxNDiYAADgCYj4qJ8g==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/sb8KNrNyO0+/WyRFEMae3d5/GSc27DGOATlu/1CTOS2cH7yvv
	qPYtCh7SHn+dwbbLO6oO7IZLrB/nHG1QqRNymrT4h5MQmtorqMrmvFFGefd0gmshtdt09bISs7M
	Dy7N1MjyOs/aYNNOGFynQ2Nr5eHci3Rg=
X-Gm-Gg: AZFdTZdMW1/cjO6k4PY5uX8xcLYVJVTrWR5pVtWebNl/rp0bDqnaD8zjO0cg3+ZTvfH
	jhoI7alMtU0edEHGKe+g229qg904FuTQK6F6WUfrcI9Wyu4RsZwHxr9YxlL00hepdEVlnyHEesk
	e/8hE2zwRI/2A/iH4oFtAEQ/mCZ4K5wQAfp8bzZ6kzQw61tMUyeXJDWjNpHK1qTX5t8xci4HuKP
	pEWDu8IGAry+iaQThJV+JGRg75eDEF29qJcL+JUdiQloCpvXTjwIIp7ZL1JsXNGNB0jdiwcTkDA
	+22rP68jN+NZ934Pl1fbExMTKi0i3nPHTGXEsgrdox+ReZhIHFAIgWr7yncS2KvBj69/jlz7jl4
	pVvm2wEzNHeBx3WQueCnyj9/nreLwVWuvkqAG7PNeWKBCJ6+fZ2IWhjrAvcAoJsavzLEGbgw=
X-Received: by 2002:a05:6214:8584:20b0:921:1829:be87 with SMTP id
 6a1803df08f44-92134aff0d4mr433552656d6.29.1795973281141; Sun, 29 Nov 2026
 09:28:01 -0800 (PST)
MIME-Version: 1.0
References: <20261128174750.1470765-1-khem.raj@oss.qualcomm.com>
 <CANNYZj_Og04TCsh2AHu4a5iTvi4FTtU-05FjfT+N1BEDp2uPXQ@mail.gmail.com>
 <CAMKF1spaJRopSSXPAxQrRid4+N3j7f-PQzDtjNsFYDS-OT9ruQ@mail.gmail.com>
 <CAMKF1sr_5JLq6QnR_+y36ZPX5UkaZvuiCD_XY38MuWCsa-LYWQ@mail.gmail.com> <18EC93E16142486E.2062891@lists.openembedded.org>
In-Reply-To: <18EC93E16142486E.2062891@lists.openembedded.org>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sun, 29 Nov 2026 18:27:49 +0100
X-Gm-Features: Aa3M54prW9lD94FGa72G_175aDfn5gutfKWlk1u9L9Rk517foIaII-dW50vgi1E
Message-ID: <CANNYZj-Li-7R3UYuwWF0SeC35xL7o2m1xBxHvvSfZn2ML=2dAw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] avahi: Mark the upstream version as unknown
 until 0.9 is released
To: alex.kanavin@gmail.com
Cc: Khem Raj <raj.khem@gmail.com>, Ross Burton <ross.burton@arm.com>, 
	openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="00000000000072d91506616d9d99"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 17:28:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251534

--00000000000072d91506616d9d99
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 18:22, Alexander Kanavin via openembedded-core
<alex.kanavin=gmail.com@lists.openembedded.org> wrote:

> So we could perhaps change that logic to have the alpha/beta/rc exclusion
> only in the default regex (or not at all), and fix up any fallout. Avahi
> would be the only beneficiary though, so I understand if you don't want the
> hassle.
>

And even then there's a mismatch: upstream tags 'v0.9-rcN' (using dash) but
we set PV to '0.9~rcN' (tilde, to avoid the version-going-backwards issues
when 0.9 finally appears).

So forget it, let's just take this patch :)

Alex

--00000000000072d91506616d9d99
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Sun, 29 Nov 2026 at 18:22, Alexander K=
anavin via openembedded-core &lt;alex.kanavin=3D<a href=3D"mailto:gmail.com=
@lists.openembedded.org">gmail.com@lists.openembedded.org</a>&gt; wrote:</d=
iv><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"=
gmail_quote"><div>So we could perhaps change that logic to have the alpha/b=
eta/rc exclusion only in the default regex (or not at all), and fix up any =
fallout. Avahi would be the only beneficiary though, so I understand if you=
 don&#39;t want the hassle.</div></div></div></div></blockquote><div><br></=
div><div>And even then there&#39;s a mismatch: upstream tags &#39;v0.9-rcN&=
#39; (using dash) but we set PV to &#39;0.9~rcN&#39; (tilde, to avoid the v=
ersion-going-backwards issues when 0.9 finally appears).</div><div><br></di=
v><div>So forget it, let&#39;s just take this patch :)</div><div><br></div>=
<div>Alex=C2=A0</div></div></div>

--00000000000072d91506616d9d99--
