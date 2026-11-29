Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15205.1795967718823323201
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 07:55:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Iu/BhMJZ;
 spf=pass (domain: gmail.com, ip: 74.125.224.44, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67bee1f693bso7330382d50.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 07:55:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795967718; cv=none;
        d=google.com; s=arc-20260327;
        b=NdTUCRercG29Jw0YO3OKRp2u1bP2/8xcSf1tk+57HpJz3ulkG/wrB1yc0REPZATopr
         xA994AeyC3GqHBVNAmtJvLI5wQYEStMS9uHp71lkOS5uNMCKUmOTyVT1Fk8dqb3rXI85
         efdS1rAJK4Ixc/+3a30/kD4DM0GNLIlOp4LPS3k2a+p2I3xV65GyLvImptbH7VwMH7mK
         BSpA4izfFJPcj059JW1GWPCy1EH9cnH3i18IjsEQY3YpqSlZcICZsZCs+qf5qhv1Iray
         V/MSpc/HEa52ZxKmy60acjasXMqlI/HlWco22D3lGuV9ZbThwyWuGKhklZ5hul/syXqE
         ifag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KLTObIJUCqVhTmVBmOOrbI2vCTtuSgYISCLrcbRz2i8=;
        fh=n/jYWVuQ8NLGcE3Bom6SI8sdLTUAM1X3oOAqOCp12/I=;
        b=CA+/sCqBI9wj8zfxpmn5cmd4NE4xEHJp5gFRdJ8sNPHSoCzTTOAUkVGZ6qB7pxQ6UJ
         cqa2Jj++kkiab/5+GGewQlrjN5LQB0A4sr2VFHYJu1zsgwIHP1hK6qtDSu4c8YRF5wSa
         maHuk3peB7EzQHPVA6Ejy9tloWdH03knREDg5RF3Yh3Gwoof+gsEKWgLUwwq2DbD7Gnr
         HQ/E/RfVwWaChtw385HEUZl8sW2yC1RZUuOMMIFnKGCj03ra+0JtOOkvacpFf/OQGnP7
         hna8S2aMYrTb9QTMCrx8rcZfJRWlcnIyc2ysnOaVZctyApFCYfx+4sM6C/NvRAfW6ycZ
         zmGg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967718; x=1796572518; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLTObIJUCqVhTmVBmOOrbI2vCTtuSgYISCLrcbRz2i8=;
        b=Iu/BhMJZOEpC/8Ifg/q/yEwLPKeor8ZXS2U//irkeVv6gBzT+2oRPZAa4PSaZOM+ER
         tequCc3+rFt1KxiqCGIQ1L+wDIP1ys2Arc5VQykGmWYGFk4EdZE0YskWMyCAIOkFPToR
         KZiM96DSIQ+xRiu3OvVWBGSwUGsXSs/q6B9Vco8Z0ZaarkSwvVpfg89IaJkyjrHSgtZk
         2Qa5E2f0HRQP7qNtvqzvUJJqyAXjrVo0Kn0p3EFrq4KR508pMpv32uG0tLSCBEm8haOh
         6tX8vIx5salIRZhIbbNLljqIwmtUeUl4w3atNhLY83QVmJh/OPRpQQRh1YyKcxUeDHO6
         7fdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967718; x=1796572518;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KLTObIJUCqVhTmVBmOOrbI2vCTtuSgYISCLrcbRz2i8=;
        b=xPSIQjsinV6uvEf5Imog8vmyBwan7Amqrrmh3lk+M69aoCSp++nxaArZNLRlgDkPNB
         /GYhbpsXVxqVxQTKPEqLU/OE7NOA+gpRF0aJULGMkTCQxLfwvhq0xn9b3qXpTBC6gu62
         FyoFJGTJmNp0hErijMhXWH1IwXf0K2bqVKjWxpoa1mmoqVx0yKQnkSwcGfOQFiWTqneF
         yK/MfWHnHcNoBR439epVGDabLYrKK79dS2/sOLTp+yj4PiVBa8tSrg4HaoHsueehVUWh
         wkoVgHSngj2H1cNDnI01w0qmmJGXRaGKH5Xr1Q7JaLQfDQeXBwMfzbLV4U2fM7B/9+OL
         HegQ==
X-Gm-Message-State: APuU4Z8m7txyN0Y7SjSeS1gnzMO3426u7GYRBla4pU+AX5S0I9B+Jed5
	kQN+18T7MRgzcHnX8rln3GJjcJ8n+SDHAWxXzhInaYd9w4J+4IeqzK69ajmhl0vuk4L584vrOND
	5Q4dTp89hf2fM+lWF5O1qEeoHb73AmMp43Q==
X-Gm-Gg: AZFdTZdljtJatdrYdNbNuObf0YklJX7ws/c01B03nJJtp5WT0UMYE8S7/Pq5XeNf9fy
	DSMrDTktKeiXBK0dm6Um+MQsxc3lfXygqUrEPQc681YZ+XDxgytudTf7FjJU0tdw5e2S+d/yjMk
	ts+NGn0riqQiFnMODIbYGvKO/0pUnqObzG2QjKTnYu7djsQEspDJp0dHf3V8ed9VgjbwhWKtTCC
	VeiBebMTDZnLS3+zMv+KEuR3EN+yRoetpMDUHIFdJoS3Ijy4C5emVtzQ+MBUDFLx+X/q9FvbJ0N
	jf8fbGENGlSagVIS7xu/TLHUVgp5VgmFrNAOEmV+kLT6iGehjb9P3viRhRaBHhJiTjxVTf8huYH
	OwNqq2PQBswGNSaLKE/L2lEOZVs2OI/XpcqHqe/TxsAwK58GmJgQKvDkWteruTThtbfhXUCEyPE
	bUNlVWY4KYVVhpAgHdD0EI/v8TajS/TI2Gy/QXfGplf50zBZ0p7WW78m1EgcszSoVc9fmaCqBeh
	Tkwmgs05nXelUx2BEKW7rpxWyk8NezQwKh5/f91HW7+xke6ghxK7Cola05WElL7RzzZt8G5jXvH
	SJrHOZewEVdbvnVlnZK+7suGMumi/KQERj8pyVhisiXI3YYohyeI1bKXusdBRe3pB+UppsJuOQl
	ZUaa6wKpsrqTBsxrEcJtp/Q==
X-Received: by 2002:a05:690e:4851:b0:67d:b66f:dc9a with SMTP id
 956f58d0204a3-67df44633a0mr8554676d50.70.1795967717823; Sun, 29 Nov 2026
 07:55:17 -0800 (PST)
MIME-Version: 1.0
References: <20261128175629.1475352-1-khem.raj@oss.qualcomm.com>
 <20261128175629.1475352-2-khem.raj@oss.qualcomm.com> <CANNYZj-wwiDCRvbSVZcN_mn_Xsj1cbBMmiXZzzxXL42H5d-dfw@mail.gmail.com>
In-Reply-To: <CANNYZj-wwiDCRvbSVZcN_mn_Xsj1cbBMmiXZzzxXL42H5d-dfw@mail.gmail.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Sun, 29 Nov 2026 07:54:49 -0800
X-Gm-Features: Aa3M54ocpJJqd-ZsdRHaBsMt_63AMwN0KmXttLyLdlv9_65BzVIGmOOBWxDIFoc
Message-ID: <CAMKF1soMAWm9UbX3QntDER2J1DcvpRY73JeEHPORb1b+MKHvig@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 2/2] p11-kit: Add upstream version check
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="000000000000d95df306616c5130"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 15:55:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251523

--000000000000d95df306616c5130
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 1:04=E2=80=AFAM Alexander Kanavin <alex.kanavin@gma=
il.com>
wrote:

> On Sat, 28 Nov 2026 at 18:56, Khem Raj via openembedded-core <raj.khem=3D
> gmail.com@lists.openembedded.org> wrote:
>
>> Only consider the X.Y[.Z] release tags.
>>
>> AI-Generated: Uses Claude Code
>>
>> +UPSTREAM_CHECK_GITTAGREGEX =3D "^(?P<pver>\d+(\.\d+)+)$"
>
>
> Same. Existing upstream check works fine, so why is this needed?
>

Same reason as libtom11.


>
> Alex
>

--000000000000d95df306616c5130
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29,=
 2026 at 1:04=E2=80=AFAM Alexander Kanavin &lt;<a href=3D"mailto:alex.kanav=
in@gmail.com">alex.kanavin@gmail.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr">On Sa=
t, 28 Nov 2026 at 18:56, Khem Raj via openembedded-core &lt;raj.khem=3D<a h=
ref=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank">gmail.com=
@lists.openembedded.org</a>&gt; wrote:</div><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex">Only consider the X.Y[.Z] rel=
ease tags.<br>
<br>
AI-Generated: Uses Claude Code<br><br>
+UPSTREAM_CHECK_GITTAGREGEX =3D &quot;^(?P&lt;pver&gt;\d+(\.\d+)+)$&quot;</=
blockquote><div><br></div><div>Same. Existing upstream check works fine, so=
 why is this needed?</div></div></div></blockquote><div><br></div><div>Same=
 reason as libtom11.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><div><br></di=
v><div>Alex=C2=A0</div></div></div>
</blockquote></div></div>

--000000000000d95df306616c5130--
