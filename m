Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18991.1797508795462281815
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 03:59:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Tc1y5xQz;
 spf=pass (domain: gmail.com, ip: 209.85.215.173, mailfrom: otavio.salvador@gmail.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso605846a12.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 03:59:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508795; cv=none;
        d=google.com; s=arc-20260327;
        b=INlypuYEBMqYtdExfc9XXjllrJxIPhhbGzgJk/QXbf8g6p+hX8wM3jzxkA61wJ6UzK
         17rwQ1InEZixBfFMUCJARmcXlt1Wi3ZAQZElqwYAes5vVY36RGx4Hsw+HbVGIDgW3p11
         /N8TOlERIgpqoPMeFXDW13Dwz7damMZD+fUftR+zhZaV/S7y2tbsabLSSb6NoCGO+fbM
         mhXBxdnUeXG85HGn1KzfDD0V2ouJpYAGMqOsPVqXLXROIkc3s1kENTUgYLJQ/BOQAjzt
         j4n1TSQPwFW8oWO5D60cX6EPub/HlZ6qX/3fhjHjMSyGrqAqXq9ewBwW1BX72mj2tdK4
         9uIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ERzUfQSWd7YuZEKoL+fIPxAWVHrJDVP6z2SI7UMZcNc=;
        fh=FULpOKCtHLXtAbV2pKAHNN2gb99nmelTs0AOdW8z0+0=;
        b=q4ni52Da2F7M0bnzWGgU5VPm6GdSYTJeoNomVR8oUQOTGj86MMAILCo/UQjE206yAx
         D0fgzlc/mm1AOV57w7zwiLbwwzyuSzoZf1JEcZ1t3gpC2Sq0yD9PR2s9SgCzNLfIa+ir
         Rj+HyVWNXyRxmd+JpfYzc/Ks0HU5v4CzBvhXV7Y0TtJK2nv6nBl032BRo42rA861wd00
         M+snAan+GD6LXfwOGnBkExIZHJN47jxgFxxJ6Ico0ENF1ccG7bb/bxCtYm6Po3cZ6Ul3
         souRNXh9mzzDgTXMjNZnJC29Bl3tzp49z4RtVV4eZIlKsOiKK7gWei/ienlwq1G/QBa5
         7Q6Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508795; x=1798113595; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERzUfQSWd7YuZEKoL+fIPxAWVHrJDVP6z2SI7UMZcNc=;
        b=Tc1y5xQzRPo7qwExhtCUajNaQjqiR4xvh0cj95/zW2cpsD4FoIcipIiKXB947NZ2Z4
         L1ab4ieCmrojHebiPHptzqMKu/3BNtl57/VZOh7B4h33L/szIW52o8q4o1nwmnkcs4Uf
         6ed1MrdkwM/0s+jddwXn/qZM3/ZZKqTYFDw4up6+XqWe+CTHLqilJBU2pj3XiwXxXJ6o
         dgp80F1th94KzFEI4EkV8w9JAXsojpmFW28XnkNhOWo9j26RG0+mdmYS8AcHe1/9LWnI
         XJq9T/Xl4lMmhE2dkwa6hE/+D6Q851fsGchABMYbJxYRtTVCLQmjWmDdAZ4WaYJtQ+kG
         PmgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508795; x=1798113595;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERzUfQSWd7YuZEKoL+fIPxAWVHrJDVP6z2SI7UMZcNc=;
        b=TtMvgNFd1fQz9QqQGORiuk3r2X3vE+vw6zteXtv7opu5qTVF7Bk6bE+VteAJRTDWA4
         QGvStZ4/+t/PSe8JcBk4Ymo6Pfcxo/WjvVe4qP5A4I3LvoqXuwItQKmmz5uTYFlvAuDh
         JYzxkwMyqU1DItX7MEhehNcALuAcFZBdeOH5uLivnbeaBk/qI9mhWWRozTd60vLfvTyS
         DIRTsuOsRxhg+QqL+mQK5R+eQD9UHqTdhTPWTNjX3UylpjR1c6HOJj2baMAyRtwN5I4o
         lx4rtae/gvUcXPUa39pG7fHfuM5Ci4wemhzC71xgniltsdHIqUJN6mQ3JduWm29Q1z5w
         VlcA==
X-Gm-Message-State: AB4q+uFsCleUKvgTZY9ZAIzYMuUHkEzbWOfqbj77qLCJYDP7XCUiaB4p
	/VWtFasobdSaujqUThgGhFkAB2e83YYkgM67aBN6MDEOBvgQ8C4wqo20c/OpT5Lb/JxuxXd/yVl
	KjUT8iugbhwo6b6pOB0zXTs/7nmM7IZ0=
X-Gm-Gg: AZFdTZcCktOzToaEh2FncWK3GeO1bdaGvPkOLjTN3VrqwNLLGta8wtG/Ak9LGldi4yk
	qGCkAlcUKvCLrcQBs6bfTnZGSbC3ufWhB5kQX2ob075U7/aMhIiGEAseW12KJy3Thf4EbgwD/G7
	XT3TfAA14teumFjarOjc1KgVvvE4aGnwoCW1oBREk1pAXeHy0g5seBLKiE92dqBZ64/saP2xLVI
	fSUhqycNerjNUjcAtvUGRB5z9GYM9xnNVi97byjo2zK8lapyuXUdxNiUniVHOV8vrr3bFzhMqMC
	WeRG0es1i7k1MC1vFkNl975VWSr8+vQDe+gWzxLN0sqTg2t573ED9whwiAsS2BHoOJAonvC19j1
	SERLj0eEYT+Oq5Ge6JQIPYq86t5bmlmoC+jxyDFEPvp9XDYgrfzLo0U2H7IZVTtCyAMdvlW3Ssk
	K/PTsBBjNPH+7kzitPwtUp9w0WII5Irihw6hyy+Fa01qTEnUfPyaKE0wNd3ZNYwd9XzQiz5aNpw
	0LmtN9zU/lL23agyEwgXzsnQATexlBtJUKUJP/eNxtEUchckPD38ea5+wp0lQJNgEzkAfUqFN+2
	iK0Q1yzf
X-Received: by 2002:a05:6a20:431b:b0:423:5c29:1aa1 with SMTP id
 adf61e73a8af0-429e9a9d825mr1359577637.35.1797508794597; Thu, 17 Dec 2026
 03:59:54 -0800 (PST)
MIME-Version: 1.0
References: <20261211134502.864968-1-otavio@ossystems.tech> <D2806897-84E3-41AC-9E4B-7F37C5FF935F@arm.com>
In-Reply-To: <D2806897-84E3-41AC-9E4B-7F37C5FF935F@arm.com>
From: Otavio Salvador <otavio.salvador@gmail.com>
Date: Thu, 17 Dec 2026 08:59:43 -0300
X-Gm-Features: Aa3M54qS7tdgmNnrnk6t6iXCcEGYG0kMo01h4QpOvod22CCs1UKuUBIUtaH9AMw
Message-ID: <CAP9ODKr=brBaJRZRf8E512+Cgmd5ZTCtuD0bfytZiK_+vmwtQg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] gcc: Make the arm parsecpu.awk output
 independent of the host awk
To: Ross Burton <Ross.Burton@arm.com>
Cc: "openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, Khem Raj <raj.khem@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:00:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253189

Em qui., 17 de dez. de 2026 =C3=A0s 08:57, Ross Burton
<Ross.Burton@arm.com> escreveu:
>
> On 11 Dec 2026, at 13:45, Otavio Salvador via openembedded-core <otavio.s=
alvador=3Dgmail.com@lists.openembedded.org> wrote:
> >
> > +Upstream-Status: Pending
>
> This should be submitted upstream, right?  Any reason why this hasn=E2=80=
=99t happened?

Yes, it should. I have not prepared the patch for upstream because I
wanted it to be reviewed first and to see if there are any
improvements we could make here. If it's all good, I can then prepare
to submit it.

--=20
Otavio Salvador
+55 53 9981-7854
