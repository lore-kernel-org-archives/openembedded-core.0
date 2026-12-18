Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8477.1797591910245958707
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:05:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=PBtpqU/p;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so1165340f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 03:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797591909; x=1798196709; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qjkdKO/OyIrFbtGlY9/snQC8FfNylNiD+Nz3ZnI/EkU=;
        b=PBtpqU/pOtMUWw7CFudKG5x+fHss1puk9bbMa+r1kSnGRXvpP2wm+v+hXaddQRKlcV
         EJ9IKuRdEm+k2pcGR2vg/s6cGba4SpAFfqhEA59XQDlkqR48fR+/YTBa9LsUP+aOu67Q
         FSDDOZluBiwFRtcxGwhncVzDphw3Jz2WWyngurWeQuSaoE5ESSzsDTf+QIYRkJDkBoNO
         alFRqUwN4Be06i7666wr2rh82x/mFV7olVRo5lYBhtgeSemmzOPGJfSxHLOTYjwBDo8q
         mSgUUmyxrZ2x0iWVyA+EhAWj4YlegqttUK+NG7d6dGBdvyd8T6Wr9dFzZSz0GsMagfHn
         ZN7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591909; x=1798196709;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjkdKO/OyIrFbtGlY9/snQC8FfNylNiD+Nz3ZnI/EkU=;
        b=yom7MRayJWQJaYQaob3uwGGD7KJECin/csakSki6fk/Rz7tW51/FSYgH5MTSYSCSBa
         IMwWx1QUCLeWy09DyVpflmZpWxPROLgb1DPGG617oNR2UD9XT1zAR6pDipDPJrPgf3m8
         98v+52vbLfPn8hkjXS+SxgvJHtb+8SRjQImuGzMmObdVZLRXt3XjpvAGTRdhijPIrTgn
         yrJpUS6LHJGIGHD7Kklgqx5WaNMxXUD6Xm5TIFOe0vIbbLqxv9g1O+rdzARX1iZrJ2Uo
         xCUG4BOA5j4L4EFnwS2mstL8mzyVjkFI76fcdPNEWECZu9+oCsuKzMXzeeDP/oSN1GLL
         udFQ==
X-Forwarded-Encrypted: i=1; AL+hErGQd8ICZnTxYIv271w0CYj/mogMYdSLmyMr4sQpxLLHEew7zURoPLENVb3l1ZRb3gtLm8lsfHhE8YGpQESxifmqaQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHo82IiU5sgZ5eJRNQy+Za03KPvLdRE+JojWONJdd9Pwi5crFtW
	5ONXHUhLsHZeSU2bdAjv5sBdHzn9wqAuBp4s78PXURBb+t8OPBgxUzjY4bqH6O/IT/g=
X-Gm-Gg: AZFdTZfRfrvxMyNsSMF0k4m5sDRcrkR8LLElFdD80tyufQAfDaOHpxgrC2Wjd5ODPYS
	rFYCPuMIMnnOji7Ifg958WoyIwRnJ3DhAACles29df0iE6pDWerunrsxWSZ8x/GNshqynckIsap
	bKGbaSHRZs2NcU+2Pe659F96bM/AhpD+xQH+FqemOFOGhRD/LNmvEWkOUyhkWCJ+Fu+AbR39n42
	/9yqDL7VVKWYoFIo4134no9uEeaHNsCxmsp5x4muK0Sm5/IIEf0AuoSBx7eRXavYxcvoxkvCL5H
	T6jwDQmlmDLM4HYkxTtKMDZRaRvvWI8xjbXBHY/f21H1Qpl5tOl/q7pOYsp5dtTK+a+iZfoidMX
	I5CUYAheTz8q06MM/+6FwPHT1WioFvZiQoLzeurX/2SeBufHWNWqjtPLesNx2aKj5N2Bn4AE/u5
	XKTtbI01k7I1T8QKcqOA/bNNS/CVanv7EwzedpgoFOXHSzHGkhyfIr7f6Cu78WaAFXG8ELDiaTn
	Uz1qwd0E6ZoCRnM+XSMSOcYH1ddRzZAsOu785Vvt+KsoZO/vAT6laWUM2xV2Z/2X7jNGguzSKwl
	FRIv5ESolzYQgXBrGNlPqKXUQiyfassdedVr0CG/dtl4EQtKUbzpzG/QDC/W5FczeuSMgCn5SfK
	D+NdlySjAAZnuqHJ/k17rC78hdo/smmezkHT1wA==
X-Received: by 2002:a05:6000:480f:b0:4b7:760c:70db with SMTP id ffacd0b85a97d-4ed6d4d2359mr3155452f8f.4.1797591907961;
        Fri, 18 Dec 2026 03:05:07 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e2187sm14646422f8f.45.2026.12.18.03.05.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:05:07 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 12:05:06 +0100
Message-Id: <DNNT5DON8BRI.160YAT07IEZRD@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH v3] screen: upgrade 5.0.1 -> 5.0.2
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <peter.marko@siemens.com>
To: <parth.kansara@einfochips.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261217131853.2700077-1-parth.kansara@einfochips.com>
In-Reply-To: <20261217131853.2700077-1-parth.kansara@einfochips.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 11:05:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253282

On Thu Dec 17, 2026 at 2:18 PM CET, Parth Kansara via openembedded-core wro=
te:
> From: Siddharth Doshi <sdoshi@mvista.com>
>
> For detailed information, see the link below:
> https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=3Dv.5.0.2&id=
=3De9206eff9c9c97bdae4809c97c801e221fcf641c
>
> Change log:
> Version 5.0.2 (12/07/26):
>   * Add %* escape to output caret character literal ("^")
>   * Add portable PAM conversation callback prototype (for Solaris)
>
>   * Fixes:
> 	- type in screen on big-endian systems
> 	- UTF-8 combining sequences
> 	- typos
> 	- buffer overflow in SendCmdMessage()
> 	- detaching fail with empty terminfo and leave the session
> 	  attached
> 	- eliminates the TOCTOU race
> 	- manpage fixes
>
> Signed-off-by: Siddharth Doshi <sdoshi@mvista.com>
> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> (cherry picked from commit 698e72cfeae30950e38c023bcd5a913c1f6c1f93)
> Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
> ---
>  .../screen/{screen_5.0.1.bb =3D> screen_5.0.2.bb}                 | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>  rename meta/recipes-extended/screen/{screen_5.0.1.bb =3D> screen_5.0.2.b=
b} (95%)

Ah, this changelog rings a bell:
https://lore.kernel.org/all/DK17SK64QHVC.3AMHZ6WBZEDVG@smile.fr/
It was already submitted but I had to reject it as it contains feature
changes (at least marked as such) :(

Peter (you asked about upgrading instead of backporting CVEs[0]), Parth:
Could you check the code behind these 2 changelog? Sometimes, "feature
changes" are really security/bug fixes... Is this the case here? If yes,
then I think I can take the upgrade.

Thanks!

[0]: https://lore.kernel.org/all/AS8PR10MB50736234C49C7C3F4975CCB3FD5F2@AS8=
PR10MB5073.EURPRD10.PROD.OUTLOOK.COM/
--=20
Yoann Congal
Smile ECS
