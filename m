Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.534.1798516957006587252
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 20:02:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=R7qxZnyj;
 spf=pass (domain: gmail.com, ip: 209.85.218.44, mailfrom: yamane07ynct@gmail.com)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c567aacc198so853438566b.3
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 20:02:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798516955; cv=none;
        d=google.com; s=arc-20260327;
        b=Fq+QQAPw1mSPyHmhk/0YZo1PLplbIiD/g36TQBDpJg4wj0zS7LfYhgP6rtjBSXKiOQ
         eW6Fv7nSB9iGRt13OIgxOyokni9tPIOePMLeY5hv0PGQBembf5FgduNvmL7hGmHWtTEd
         /XpefGaSLjXhZ1w1c1HkhIj1vMOpGYKMF9QsJG2gRRu4QztVv6gg7xl4aM38Swq9enDA
         UKne/nsFtZ7VPslHUJeAc4BO/STwSq5p32OrVAizvgpenrhqZdvCjFWOBx3XDqPpiQta
         xQfmBqaPD3uqvARlfn6g7KmegQhcAxWiTfR1CI4THxfpvgGCQTTHRKvQXwTcgQfQrnwO
         nnUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vg0lmu7CHKBxr8Am+nDLhL70Ii+H9ZdKQwATdlEYUgo=;
        fh=+R+0AGhbSj0D/rV4JoRdGaTqyEMr6ZTcxU9gt3N8c+I=;
        b=mDxV9Qrrgk9emq3Q2yEZ8rQPtkntZzulMVUOkno9sOn2Q27k30ssoDtucY1kgB+j2j
         L3Y4jHVlqvb85Yqa/K0Z3gAU6qWgHgCMzgrkGhFc5cv1Oy7XCwvEbUnOwTCbHofIkzFN
         tLuscWMh5oJwrgIr1yvBWsH1AQYEbPw9fQSIpsVCH5iOKQ5bIjzmBm+zcALrG0ry1VKK
         UqzgsxNC72NKS4/Wsg+lgoc+qQBHAjNo1Ce3o1EE2b49xs0xvMeho1mV5W8Ae9fQWj80
         RTY2opoYfaz5wYqM7fgcaj/zX3FGXochbNKzIWuUQni5fR1Ms3DMR2mL7+FCBXI5FzgS
         5DhA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798516955; x=1799121755; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vg0lmu7CHKBxr8Am+nDLhL70Ii+H9ZdKQwATdlEYUgo=;
        b=R7qxZnyj7ymA+Ov+VkBoniiiEfCnQW8tM4YVSltA7+0sCe3ZY3NaP1wql2gBq9SM3e
         HjXn/eMw15B2BRoPwcR9E9nLuXBGDJimruq4wFMI22xnDyJtsSZX4Cv6jq3Wm10AhBDH
         1qTEtIwol/S+qRwQwK1rCivHcZwFUYb5jw4DCnXNaS0JhtF1CpjfeiLMYVtSlvnUw1as
         eftfjyB638IG06UXXUH7v+48bjC9WK7+PSMEAEddIsCDdZw8zD0BAbl45CQzIm2HXuDb
         RNiomF4ykgvVTgMoKhUxoIAxF3A0QkZX1NsJjqp6tDQ8SsO7EvoQOAQBjMlK5eS3Accp
         GT5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516955; x=1799121755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vg0lmu7CHKBxr8Am+nDLhL70Ii+H9ZdKQwATdlEYUgo=;
        b=hGjes+5N7lH43/+Rm6cONHZ1niAL/dgJmELDW7YkbXzmjmowU59WROgomRRKnd6o4f
         MnhIcRBKe+zITf8egfIbhvdC0zCBhaKMOZFqImSUxPnWPWOUkNp6VxvtI52EhA+pWBA5
         BlGc5xGMWC5dm0yGxZ8+Mx2TwulnJWMvqhEeN9T0gRnD/dKmnt3YUutr9mtvlymSBjLp
         WlqkuhZKej0eshqAjPa13oDC+Ph8F9rcPxUdwjlPB0bLNZfw0p6KvfG/7qkWzPQvbUuO
         dFpZtaTQQGCK3uNTfMhyY0wmdqZCBhL51TfCHSbaomhaOVn8ZEf+dA+w54NCsrrCiRqa
         8L0g==
X-Gm-Message-State: AB4q+uHHDhsU18rsKYkDwJkBgus5CblYyz23tTliQEi9AY0NvnSQeGpU
	9MbmAblVwYnX5yxUrOHYZxTLTg/3JH9OPvwtBxSJT8BavabHpYcDEbQBapREptrlI+vlhKYletp
	NKmPEybNHaQiBbBRM9au8QVWBjfbH0Tk=
X-Gm-Gg: AZFdTZdegu7sLrlGvA6m0eFvH8ZGH8acrzP6EZhyiLKSui5U2NLoUHHVBxKlg/e3wk+
	rVsXtfZo3YxBTHUCa0wuoS+VqJpgqOnvo175+s7U19ZIm4GLs0hY/zjpLnf50ZO3PJZCOJtrPor
	FO0DCmoiuhGA7dl8i4fXya9HKbuzkTLn+Ubx4c1RQrz85Nfapk0B2R08aWRM60qQJi9FwjpIxAH
	cXvlxybsE2sQ/0bBdeck/JLnDmndLi21bQHd5t7pzGTzGozQqfJo7ArkWtgIHicI+fuuQ8SAxnc
	+lXgyUfpUgiHiE+pyuJ7JM3U70cJ+YKZhBeeCLrtHZz1lml0WO11XYhtiqPk/VLDXbSyl5o39HM
	827SvNteoGqjKTTtSDgvseJyGJYAqhy1PnDMI9gr4JKyIXvuoo+jZJ90X
X-Received: by 2002:a17:907:6092:b0:c52:4214:1de with SMTP id
 a640c23a62f3a-c59ea826528mr1229404166b.45.1798516955110; Mon, 28 Dec 2026
 20:02:35 -0800 (PST)
MIME-Version: 1.0
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
 <20261228102700.758394-4-yamane07ynct@gmail.com> <DB5PR02MB10213257662B861CA35D4A2EAEF22A@DB5PR02MB10213.eurprd02.prod.outlook.com>
In-Reply-To: <DB5PR02MB10213257662B861CA35D4A2EAEF22A@DB5PR02MB10213.eurprd02.prod.outlook.com>
From: Daisuke Yamane <yamane07ynct@gmail.com>
Date: Tue, 29 Dec 2026 13:01:59 +0900
X-Gm-Features: Aa3M54poA8Y76rHDKve2RsY0DRmlMiT0t1N0UuRBsi2CSQb8hET9F3d76HoQUiU
Message-ID: <CAHZ3=romSGz8x9V63uAd0d5tB=0K7pn=Qq3PVHDU-MqBOsQhgQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 3/8] rpm: allow rpm-native to use libgomp of the
 build host
To: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
Cc: "openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 04:02:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253777

2026=E5=B9=B412=E6=9C=8829=E6=97=A5(=E7=81=AB) 2:16 Peter Kjellerstedt <pet=
er.kjellerstedt@axis.com>:
>
> > -----Original Message-----
> > From: Daisuke Yamane via openembedded-core <yamane07ynct=3Dgmail.com@li=
sts.openembedded.org>
> > Sent: den 28 december 2026 11:27
> > To: openembedded-core@lists.openembedded.org
> > Cc: Daisuke Yamane <yamane07ynct@gmail.com>
> > Subject: [OE-core] [PATCH 3/8] rpm: allow rpm-native to use libgomp of =
the build host
> >
> > rpmbuild uses OpenMP to work in parallel, so librpmbuild needs libgomp,
> > which is not in uninative and has no native recipe. It is installed wit=
h
> > gcc on the build host. Tell the host-libs QA check that this is intende=
d,
> > rather than turning OpenMP off. As before, rpmbuild and the other users=
 of
> > librpmbuild do not run on a host without libgomp.
> >
> > AI-Generated: Uses Claude Code (Claude Opus 5.6)
> > Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
> > ---
> >  meta/recipes-devtools/rpm/rpm_6.1.1.bb | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/meta/recipes-devtools/rpm/rpm_6.1.1.bb b/meta/recipes-devt=
ools/rpm/rpm_6.1.1.bb
> > index a5d10d9173..f8afbcc3ae 100644
> > --- a/meta/recipes-devtools/rpm/rpm_6.1.1.bb
> > +++ b/meta/recipes-devtools/rpm/rpm_6.1.1.bb
> > @@ -53,6 +53,10 @@ DEPENDS:append:class-native =3D " file-replacement-n=
ative"
> >  EXTRA_OECMAKE:append =3D " -D__CURL:FILEPATH=3Dcurl"
> >  EXTRA_OECMAKE:append:libc-musl =3D " -DENABLE_NLS=3DOFF -DENABLE_OPENM=
P=3DOFF"
> >
> > +# rpmbuild uses OpenMP to work in parallel. libgomp comes with the gcc=
 of the build host,
> > +# and is needed on every host which uses the sstate of rpm-native.
> > +QA_HOST_LIBS_ALLOWED:append:class-native =3D " libgomp.so.1"
>
> Since the QA check is only executed for native and cross recipes, it
> is unnecessary to use an override here:
>
> QA_HOST_LIBS_ALLOWED +=3D "libgomp.so.1"

You're right, I'll change it in v2.

Thanks for the review!


>
> > +
> >  # --sysconfdir prevents rpm from attempting to access machine-specific=
 configuration in sysroot/etc; we need to have it in rootfs
> >  # --localstatedir prevents rpm from writing its database to native sys=
root when building images
> >  EXTRA_OECMAKE:append:class-native =3D " -DCMAKE_INSTALL_SYSCONFDIR:PAT=
H=3D/etc -DCMAKE_INSTALL_LOCALSTATEDIR:PATH=3D/var"
> > --
> > 2.43.0
>
> //Peter
>
