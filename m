Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15548.1795970497767552021
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 08:41:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KY8AbrPt;
 spf=pass (domain: gmail.com, ip: 209.85.219.46, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9215934a14cso76750566d6.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 08:41:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970497; cv=none;
        d=google.com; s=arc-20260327;
        b=LMVJ53YLNZsn2N1/mLI3rFYekEawySvanmMJiJg7m6cNITTxOw+6f2zw+jmKnayL5b
         hW/uja4bIyOA3cLyEEqYPl0Kcc6QbDHQWwziEAmfqZBlS3YS/yKNeHKoqGZZAH5TRY+4
         0OpXuyDuIiAqAG7fbhRCZ8IS3DXpgMxKlDh6QHHM+iX1t0B47qonFY5MHLMqBlyYP3/7
         gqGSu/05V5KtTp5YDxWXEgOppIE4t6DuLtmIfZXwuQpe2M2xgB3lG0XviVO16p7FYkBL
         EZdAsEe5y4f2YYmvmU79xYX8ereI4Qy0QmlnArcmpFhnqu3GrKHQRm0KIDwiDA42o+99
         DIHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=i+5yG7PBRDhSjjFIc+drAgyXXFNHN9LqNRbBRpYq5Z4=;
        fh=5WqXRqI6ug1yACSoa6PHrWl4WohnUzPE95rEea745qs=;
        b=p07goFrUvLeYxvbVO3PYbKOt3jh4unrOs/Ta2AMvg5F+EN2Ck/vlndiyPEGsP+qJbF
         X1GU1WF7dYO/eHFWrCd9dRCzZCSpjDvV0zl41IjvUfmkuqnNYkl4Nt5kBHyyoqBYXRrz
         eoEy0G5PDNNpHOt02gt87ju9PFoZrca+mFSQRz7oKoAF1bQ6KZ7bRv7FqNR3PmOCAEJw
         n8cif+MqVGMtvOVgZe5px6bbVPJwFcZW/DTD6KtqPSu/4OvnuTlwaaexOUR+jUMhDSCe
         aClaEfW2auuzIh5m/jNI5/D6QSHegUq9VFf8W9CbhUg+/XIITmFsfkAKel9oqUQyv3V6
         o6tg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970497; x=1796575297; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i+5yG7PBRDhSjjFIc+drAgyXXFNHN9LqNRbBRpYq5Z4=;
        b=KY8AbrPt719RpBtJjXcyD14NJgtwhMWzNDGxJahfC9blegdQdgH9z92YrfeJ83PEHU
         cRChVmh0jQW0hLcKmY7DrGWGqcsJ7BQaosf+fPRD9SCqQgiLAidUkpOI0JbV1jvbEq3g
         gVpCcWbJ1EDNbjyU/U6wEtHc5cmWnTee2ZiKK/EdnNmzgeSuOMYk7pmnXwcSYJXrBQUH
         sXlauEMrbOWQSyC1FOpqzimYaBMkr/E50cl4eqOAp1oZwQXSnhqckuuUgtEn8/ILGQE0
         Xfh3xcLYx01cmssSJc7VvRs9l6abE4LdlIH8g+nkp/PzmgYVOI5bSA1MUAbM9QBHCaEr
         3C+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970497; x=1796575297;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i+5yG7PBRDhSjjFIc+drAgyXXFNHN9LqNRbBRpYq5Z4=;
        b=lyQvgQTPLCDnaLBPcDP55AUkCdON2IpaFFGqROum5jgmt2W+pXwzQJw11LSvyvIc35
         noscB82bl6jQ35MJpb9mUMsvqSvmbSTDviunO5MZbErTlqNXhoucgYPtK0kYG7r2UJ2v
         r5rAI76g6+AtSbccY3ZBd5jb8avNZeBby9wt63NhP5Dh4Jq3FxvwDUS3Yxk7wMSy7KqS
         D4JHCO5Szr1WoTPW1S4gU1wRfiYgBlKj+z4MGs4Xdc5QdTVCOSRgdJry61TUGE+Wzpy8
         9EqG6O0yMiX6JgMxwrZ60lKS10rz3yj0hiYM6dfdi3+TPa+wsZLhXH74bnf8ienOd4K5
         F4Ng==
X-Gm-Message-State: APuU4Z/xinDZ8QRbhhEhcBPW1reiQYQe5nT4heB/CoZ0KKDvx+UByJW+
	R0SVElpLgpEWEgnSM9TxMQgR46gYNQMeivBACSG1rhyc9xanD4ASZ5KxUPzqmhJekvLlqCrc3mn
	dymZgPaEFic039yFVTHqbD868I8mNgb0=
X-Gm-Gg: AZFdTZcfnPj1F/0DoPqEsU3/gpdv8i66LqKy34A6OWh1RgU39pvZsIjwzYAl95a29Zv
	lyKtj7KwEcj4RDj52usMAWOJEfC5GfQkj2qGPyiZkjEka/jdx9P57sHKpbWGmXtIrlvKJ3uI0hX
	6tvFrvG4UNzqVDDv1g1s4LecckaD+AJEzjc3/3WlHb60ADOn4ykFSXRDiXh9wk4g+WizulUGdUB
	aW9sybxa0zL5KT5Wg/Vgl9Cg/6hQDRRnY06vUMXtiVwqUt0Pt+Fdnq26jD/9cPlswX0NgLK6ZJu
	xBO3IvKobcV/nkc9CjNQAYT1XsrCBftRgZoWa1pjvIaicrgAKBJn6BqdYfuWDZ5g8fK2Vc4oAIG
	t9iPw4tNdxGLNZ8Pu5fcBfxsnOs/cObVpGeLlaXJxdp/SzJyA8ahppx8YdHD3ef+On3BHtyE=
X-Received: by 2002:a05:6214:76c:b0:921:19b3:4c2e with SMTP id
 6a1803df08f44-921349698afmr604986916d6.3.1795970496666; Sun, 29 Nov 2026
 08:41:36 -0800 (PST)
MIME-Version: 1.0
References: <20261128175629.1475352-1-khem.raj@oss.qualcomm.com>
 <20261128175629.1475352-2-khem.raj@oss.qualcomm.com> <CANNYZj-wwiDCRvbSVZcN_mn_Xsj1cbBMmiXZzzxXL42H5d-dfw@mail.gmail.com>
 <CAMKF1soMAWm9UbX3QntDER2J1DcvpRY73JeEHPORb1b+MKHvig@mail.gmail.com>
In-Reply-To: <CAMKF1soMAWm9UbX3QntDER2J1DcvpRY73JeEHPORb1b+MKHvig@mail.gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sun, 29 Nov 2026 17:41:25 +0100
X-Gm-Features: Aa3M54pQKag219jnpFwkQNnYjCWvDPVgdG-8S21cI7jue4S_a6k9Gb2xPv_kIyw
Message-ID: <CANNYZj-sksN7PyXphCzn1zczYnCL99w93fRSGL36QeNV-Yw9wQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 2/2] p11-kit: Add upstream version check
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000007b221b06616cf739"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 16:41:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251529

--0000000000007b221b06616cf739
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 29 Nov 2026 at 16:55, Khem Raj <raj.khem@gmail.com> wrote:

>
>
> On Sun, Nov 29, 2026 at 1:04=E2=80=AFAM Alexander Kanavin <alex.kanavin@g=
mail.com>
> wrote:
>
>> On Sat, 28 Nov 2026 at 18:56, Khem Raj via openembedded-core <raj.khem=
=3D
>> gmail.com@lists.openembedded.org> wrote:
>>
>>> Only consider the X.Y[.Z] release tags.
>>>
>>> AI-Generated: Uses Claude Code
>>>
>>> +UPSTREAM_CHECK_GITTAGREGEX =3D "^(?P<pver>\d+(\.\d+)+)$"
>>
>>
>> Same. Existing upstream check works fine, so why is this needed?
>>
>
> Same reason as libtom11.
>

Here I don't even see what the problematic tag was, and when it happened,
so this is a hallucinated problem too.

Alex

--0000000000007b221b06616cf739
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Sun, 29 Nov 2026 at 16:55, Khem Raj &l=
t;<a href=3D"mailto:raj.khem@gmail.com">raj.khem@gmail.com</a>&gt; wrote:</=
div><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br=
><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, N=
ov 29, 2026 at 1:04=E2=80=AFAM Alexander Kanavin &lt;<a href=3D"mailto:alex=
.kanavin@gmail.com" target=3D"_blank">alex.kanavin@gmail.com</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr=
"><div dir=3D"ltr">On Sat, 28 Nov 2026 at 18:56, Khem Raj via openembedded-=
core &lt;raj.khem=3D<a href=3D"mailto:gmail.com@lists.openembedded.org" tar=
get=3D"_blank">gmail.com@lists.openembedded.org</a>&gt; wrote:</div><div cl=
ass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0=
px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Only =
consider the X.Y[.Z] release tags.<br>
<br>
AI-Generated: Uses Claude Code<br><br>
+UPSTREAM_CHECK_GITTAGREGEX =3D &quot;^(?P&lt;pver&gt;\d+(\.\d+)+)$&quot;</=
blockquote><div><br></div><div>Same. Existing upstream check works fine, so=
 why is this needed?</div></div></div></blockquote><div><br></div><div>Same=
 reason as libtom11.</div><div></div></div></div></blockquote><div><br></di=
v><div>Here I don&#39;t even see what the problematic tag was, and when it =
happened, so this is a hallucinated problem too.</div><div><br></div><div>A=
lex</div></div></div>

--0000000000007b221b06616cf739--
