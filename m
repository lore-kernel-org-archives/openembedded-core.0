Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7833.1796815362524107927
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 03:22:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=OmHYg3ek;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so496488f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 03:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796815361; x=1797420161; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTOUlm/GOvoCVVq0JhfB9iABjaNoxOjoWptrJs45FRU=;
        b=OmHYg3ekXf6ej7mlLkqxOEXACVCApSA7Wz36y2/PHpOTgWiFv0lAnfpz6IFhkW7aDr
         57dm/QZ/Syt/WYPEQGkB7r6y5tkUDWfBIGdtSHeWmpic5xTQQl4e3rivo8FuX+IMZM/4
         QSjZ4wJ69pqVWncIr8Td7Le9ikNM8hhhLJ38iTQKraZAtTpe/jSa3h3pfTprIOS/YIwL
         Ja1y49Rlu9MoBALCXKLFvUC+cdCHkwPfM6BGfNXKvhBQIKYXqKqorV793AXW4BK/MVGE
         tU63rPHufqhjg8gy7542iiOr/zAnbvkwwQziFohEydWX8ErpOVtzxks3reByUsFX9Tgg
         DEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815361; x=1797420161;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rTOUlm/GOvoCVVq0JhfB9iABjaNoxOjoWptrJs45FRU=;
        b=xd07JKWWcIO/kD5NXBP6EuBaiJk9negVvh07wKuA6+KDtJmpPULvUUi6KkUlDzFxsZ
         SmZKy8uL5jO7tkZOzs8+SlrrxoXW4lNntDjiIgeUsHzsYs+ARG+VVflVSgtO1Ia5MSXT
         vkg9tRV6fHiDkRKdAVd6+XJ4mLZqT6ySXUC7pEdZB0WUOxVrSRofJTiXE2d825y/Yb9A
         M/9Z29TmLOvNAYqWHqRcBAGUTUGQ5KZTasLCz/fndPmG+lUciYnII+z3WLahSRnMO7C8
         1bHT4N1Bad6UC2vAStxVA0KoB7JXV41H2g2tcO6+ADj8ReuwwfKQGyHul40IvlApXuFj
         Kr6A==
X-Forwarded-Encrypted: i=1; AL+hErHKzhjGg4nzkPLlaG/Nf15hdsg+y37s5phRi+IlabA+eI38jUCLRVUNPLKNdGG65BGAwlr6EJLdjEE2WeNm0XwscQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+j/vhD2q6OzzoPx4sBwqBHSBisWRAtNMKMvoVR1if35HVHxAJD
	IQjJrgRa/LfYgAdrC2qvNxZ1vs8mhaVxd9mllXPCiMB2yypKohVa4PhP7LkGCO7R9Ks=
X-Gm-Gg: AZFdTZcW8dx8ID6KkiMQq9Xw6XEkmh7DfiH2Dl9ZZFKdJ9brQOMBH8zQte/pVPmZxr8
	5gvj22H7acKvHtKfbhuPAjlV1OGJSeQL9WIDqwMOCk0xcg0te1Xortsq5HABjgd3UOkEvvYwh9q
	tXpokTM5oeny8aQrbLuRBq8misG7Dq1Y0D+zRDm84MlTTmnXIDiEfF2+Ur2sAAUauid+nWpx6W8
	8HvHfRWRPaTthWPuBrFGDntuNVPl5CTwd0u1Ku2DccJbNpRB94vVgxUw6tx9Oy6ZDhsAlsj0UWx
	PITC8gVYJ+FOpF8YWqDIi59kBi71yuazUNf7H68JHQwdRqOcnIW3vPhM/zm7tdnuTJU/Ar/j61Z
	rD3/vNBNxnQ6IDFakbnNLEnuMew62gFh0IF/pis9lMNse2cgGej7a4mhJRGUfNRrBZa8jiZQcRV
	5ZcH4M89lyj4CV5YKs7xd17AaJDTUCLr/V7P/PREhtahG7OCuR5StsieMeD2Bkf46YhK/ln+xVK
	RnPmo/8WtY1n3a4AD3xt4fDpSsnF53ipa2JzqyuzkPnXmYnz9AtOmyGwMMFUHJkW7lZmw7D5Kvz
	KdKZYH2ipS8R0vRD+NAECMW5ooIJPueo5vWhrAjwIl35FSrGTOzpuABsf/+Q3Cib1g7UuVKS2JY
	TI9Ic/kA+1kFG0A==
X-Received: by 2002:a05:600c:1986:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc0ed26b08mr46431055e9.20.1796815360888;
        Wed, 09 Dec 2026 03:22:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d903f1sm29461615e9.4.2026.12.09.03.22.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:22:40 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:22:40 +0100
Message-Id: <DNG5VX2AP9RQ.2X34OX4WFVH0N@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH] alsa-lib: patch CVE-2026-96674 and
 CVE-2026-96675
From: "Yoann Congal" <yoann.congal@smile.fr>
To: "Marko, Peter" <Peter.Marko@siemens.com>,
 "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261104224816.2433428-1-peter.marko@siemens.com>
 <DN2NJYBRINEC.1DFZUD8E4B7GN@smile.fr>
 <AS8PR10MB5073B9CD172AECC8FD52419BFD482@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM> <AS8PR10MB507348AD5B74C3B264426C47FD482@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
In-Reply-To: <AS8PR10MB507348AD5B74C3B264426C47FD482@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 11:22:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252375

On Sun Dec 6, 2026 at 10:54 PM CET, Peter Marko wrote:
>
>
>> -----Original Message-----
>> From: Marko, Peter (FT D EU SK BFS1)
>> Sent: Sunday, December 6, 2026 10:02 PM
>> To: 'Yoann Congal' <yoann.congal@smile.fr>; openembedded-
>> core@lists.openembedded.org
>> Subject: RE: [OE-core] [blacksail][PATCH] alsa-lib: patch CVE-2026-96674=
 and CVE-
>> 2026-96675
>>=20
>>=20
>> > -----Original Message-----
>> > From: Yoann Congal <yoann.congal@smile.fr>
>> > Sent: Monday, November 23, 2026 3:16 PM
>> > To: Marko, Peter (FT D EU SK BFS1) <Peter.Marko@siemens.com>;
>> > openembedded-core@lists.openembedded.org
>> > Subject: Re: [OE-core] [blacksail][PATCH] alsa-lib: patch CVE-2026-966=
74 and
>> CVE-
>> > 2026-96675
>> >
>> > On Wed Nov 4, 2026 at 11:48 PM CET, Peter Marko via openembedded-core
>> wrote:
>> > > From: Prasanth R <ragaprasanth@gmail.com>
>> > >
>> > > Backport the two upstream fixes:
>> > > - CVE-2026-96674 & CVE-2026-96675
>> > >
>> > > Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
>> > > Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.=
com>
>> > > Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>> > > (From OE-Core rev: fbe75cba76c36924d7569bafc5f2d4f037c429c4)
>> > > Signed-off-by: Peter Marko <peter.marko@siemens.com>
>> > > ---
>> > >  .../alsa/alsa-lib/CVE-2026-96674.patch        | 68 ++++++++++++++++=
+++
>> > >  .../alsa/alsa-lib/CVE-2026-96675.patch        | 45 ++++++++++++
>> > >  .../alsa/alsa-lib_1.2.16.1.bb                 |  2 +
>> > >  3 files changed, 115 insertions(+)
>> > >  create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-
>> 96674.patch
>> > >  create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-
>> 96675.patch
>> > >
>> > > diff --git a/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.pa=
tch
>> > b/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch
>> > > new file mode 100644
>> > > index 0000000000..1060723bf9
>> > > --- /dev/null
>> > > +++ b/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch
>> > > @@ -0,0 +1,68 @@
>> > > +From f8253a68baf9a5f57cdff1cd178920d13e5beb2b Mon Sep 17 00:00:00 2=
001
>> > > +From: Harsh Raj Singhania <raj.harshraut@gmail.com>
>> > > +Date: Thu, 1 Oct 2026 00:28:15 +0530
>> > > +Subject: [PATCH] topology: fix uint32_t overflow in control decoder=
 size
>> > > + checks
>> > > +
>> > > +size2 =3D x->size + x->priv.size was computed in 32-bit arithmetic =
and could
>> > > +wrap on a 64-bit host, bypassing the subsequent bounds check. Pre-c=
heck
>> > > +for overflow then cast to size_t. Affects tplg_decode_control_mixer=
,
>> > > +tplg_decode_control_enum, and tplg_decode_control_bytes.
>> > > +
>> > > +Closes: https://github.com/alsa-project/alsa-lib/pull/527
>> > > +Signed-off-by: Harsh Raj Singhania <raj.harshraut@gmail.com>
>> > > +Signed-off-by: Takashi Iwai <tiwai@suse.de>
>> > > +
>> > > +CVE: CVE-2026-96674
>> > > +Upstream-Status: Backport [https://github.com/alsa-project/alsa-
>> > lib/commit/f8253a68baf9a5f57cdff1cd178920d13e5beb2b]
>> > > +Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
>> >
>> > Hello,
>> >
>> > Traceability is not easy on this one:
>> > https://nvd.nist.gov/vuln/detail/cve-2026-96674 references
>> > https://github.com/alsa-project/alsa-lib/pull/527 but this returns 404=
.
>> >
>> > Commit on the branch reference pull/527 but those 2 are not the only
>> > ones...
>> >
>> > Can you help clarify?
>>=20
>> Yes, this PR was a mess.
>> It was handling 5 different topics, but only two of them got a CVE assig=
nment.
>> I was following that issue while it was still public and also got the la=
st notification from
>> it still in my inbox:
>> "Reverted both commits working with file paths. The base directory escap=
ing is
>> handled in a3b1dfb and f44e0ab now."
>>=20
>> Looking at git history, 9 commits are relevant
>> https://github.com/alsa-project/alsa-
>> lib/compare/f84cd4ced7b36fddb8e4ee24404cf7c091d27020...91c7927e3cd711196=
32
>> b63f6454a0d284599740a
>
> Correct link is https://github.com/alsa-project/alsa-lib/compare/f84cd4ce=
d7b36fddb8e4ee24404cf7c091d27020...f44e0abd5382f519cc6fa69850c34e6e9c09d5f5
>
>> The first 5 are contributions from MR author.
>> Last 4 commits are from maintainer reverting 2 of them and fixing them d=
ifferently.
>> Those handled by maintainer were for path handling, so not related to ou=
r two CVEs.
>> The remaining 3 commits are each for a different component. The commits =
are
>> correctly assigned (topology and multi-pcm-plugin) to given CVEs.
>> The remaining commit is for route-pcm-plugin so in my opinion not relate=
d to the
>> CVEs (although probably still fixing a vulnerability, but without curren=
t CVE
>> assignment)
>>=20
>> So in my opinion the patches were correctly chosen.
>> We may pick more if we think that we should pick the whole PR, but witho=
ut
>> attributing them to a CVE number.

Thanks a lot Peter :)

I've reworded that into the commit message.

--=20
Yoann Congal
Smile ECS

