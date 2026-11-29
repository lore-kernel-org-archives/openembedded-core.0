Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15257.1795967995617645335
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 07:59:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DGDgtXzx;
 spf=pass (domain: gmail.com, ip: 74.125.224.54, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db23d8892so10081076d50.2
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 07:59:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795967995; cv=none;
        d=google.com; s=arc-20260327;
        b=YLRn/mjvOiEKYNkKsgXHe9d84HxTQQARpfslzWBSXKM9Sj1aVhyqM2nqmspDx0IeYS
         LmZ776l1EFf9uhDtb8kNAKH74QJ4BoO4cith1ylzT5Xez5LK52ftFddvYMg7amXvZ5LJ
         C4Eb9yc/lgvCaWGEbX0JmkHTP7SwhUAib1k3V+D3QoZyKOfjEWYRxiyZLYMSq26pHNDb
         +Of+3bkgDU7bnECaJPouRxDniZnr2t8kvgdhjduMjMD6f9VzjsyXEXaVqmOBbh/+vP4T
         yfU07KdJBTkt+wzvsNX4fofECllv5jO5yI5/jcmGRYcxnpbjWepAS2K/XUQpXxiF8h8Q
         mBHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M2bA4mgZpNFXVhOOAdj/dP6wTdi3vOCp53C0o2cTcYI=;
        fh=irwgZzVwH/rjPVhzB5DKIFTu12ZkbeQTySwEEox59rM=;
        b=c0SDm4sZ9xb7piab4clrbUwhZKS//B8eFJ5BZASbiK3NnfvWSazLRPfSOTfvBAOcY2
         CXvWmzX0k+Xxc80Q6FfQvbtaiE9ljdFOzcun4XcTvrvGe42GiJinU2yLifv1orJPBV0g
         ho7NSKzgRoU79tcazTJpButwyg1oa9iowAkeUSSpEn6+PVTMd7kGJAvTFf3ytT4f0R3U
         xu1d5WuA07bKjskuv6teai4Hgl9m6ui1MUCLW7eJvj4AvuZx0wLkuUQDYed1VY7NlydZ
         FY7AHyNhfqVtQxx7NnE6TAdQ6PmgIkygC/6117y5xp9PST5dE18t48mh2jEK0QgapyX/
         h10A==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967995; x=1796572795; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M2bA4mgZpNFXVhOOAdj/dP6wTdi3vOCp53C0o2cTcYI=;
        b=DGDgtXzxTSSc+Lszr49hyZv0/8xITKliAfEyjtxyTfD5LWONgH7FxDoAG2VvLEfH/t
         dxQltq5jmLQ14U84d2hFusHZN41UoOhGX5+xnv+c7M6NXHjwDicSL9FFaMcAr2xJi+Bw
         MgvdTeAlhgip9SEAOI4kx2nihEFklhNK5l2/VHoOmWubgkz/fn8MrCGiqNNVUJYGgd8W
         78S5zcP3Ow9iLBkGhfjmdFNxUiouBuV3EQq/XD/rxdIMRjapnQ9Rm2orseO6sPRfzTJd
         zXTwoxvfXgQPqu1i8S27XKCCGl+MC5upuoIBjlUQ712UYz96FfX7ZtgE1n/DIJWITPzm
         w/NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967995; x=1796572795;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M2bA4mgZpNFXVhOOAdj/dP6wTdi3vOCp53C0o2cTcYI=;
        b=EEaBsOf6Q83JETI8ORJ+wNvcQ5mQalfVjjtpzE/Ik/Pk/cvOc10vU9ARXhmdjhuURH
         Xqj0ckDmmBDxuA9mt/LbrkdBi4CiwJTMj6xraBmCoHBR7XU4nhRONbbxXEDneLaUhkPJ
         wyVQLT3g3BoR6g9UWvYxGiJpMYIr7IxlDKo+r04dYQ70F/XINuUBSNZ7sFsG3aixhBQC
         lUUTS++K24Y+ohxgCraFtf7XCvYW5hh/vU806SxfuuhPTY/LG5P1uNACT6CWZ+/FMzm/
         9totB3vrXru7cjMmAZykDYVDIoMTbhKK/ZbtbAwd9w+bYZZ9FFE6/G1Bi5k/TS9JlDmr
         X1xw==
X-Forwarded-Encrypted: i=1; AL+hErF2nhUPXYCmIy46rrpGpLQB9e1rWDLO9tT4HiSQQRHr8YklJuJFFZGiUuL4YWa6jaMWLZP8/wUo7PTmjiyYiaCjGw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9u/5gwoZ+txo8UZ9MGp9GR4X32yUMuiVgh7QfqA8lTcUoYCybU
	a7x7hKv7Ic2zliPe4O8r8PfWad09oQPlkSqa3Gilz4r9b3RSVDsDhLwPQx50GN+yxfEpHkxCqm5
	jUsMoYgOASkTnBtvWEgYi+Ltgei+9NzbeUg==
X-Gm-Gg: AZFdTZdUbLN0e5dFBdEC3B4kpPDmfP/6cwe/U38SdYklMs6aI0qe64Uz/nW/qi5K8wc
	jspl3LVytxhAKKFAb9qqfFhCX4EPLkwwPMVAjdWEZ5UDk5A4eT7ytT9PfeO/v8KBxfP1omtp+RX
	79BZLE8RNMNESOTh9mDztkwDH2ZEQreswJ3jYezD+O4gaNtn/UFtt76fSoWBKY0LDbBKWenBoHq
	7uVr5xZvTRFSBgO0BSSxxkRiw8hXaGOXTdYzQXG/mwIPqrFnhq91s3/WKzdU1yWLW5NjlAL9hd7
	KW+jA/sABL3qIof8u36mI3oDxtsvTD8I7gs4hVlSwLGE/59NWAQJQLGRKOM9tkWjjo1fgnJ6+uS
	11S1GAKp5QxzDxdJaY5G2sqLIpOFGdaogAMx64KRt10Ec+T4NxV2d27nTSJj24gHLFwfHgvpVvw
	Lv7CQDy8g9Z5LfhnM3CGTLbFFWuaGL07963l63CL9B98B77nY0/2ExItnwvvs59i39Go57i096j
	wkNv3gkcEeBnKiEqCHQf1aIepp/+rvajfMJFZ8Dx0EXeoQXFAc22N7Gw4uAOju+y5HNQVVu8KLi
	ylkzVnHKYhfisXyjKhvZ2EmHrUAO3vQ1IM9+GhD6zn4+3VzKG1YF4rAkJeHVspVJ1nOhfx+eZVF
	nG39VFeHNkXFuaVCpYo4JFg==
X-Received: by 2002:a05:690e:b84:b0:67b:e4a0:30b with SMTP id
 956f58d0204a3-67df43f26c6mr16106160d50.31.1795967994624; Sun, 29 Nov 2026
 07:59:54 -0800 (PST)
MIME-Version: 1.0
References: <20261128174750.1470765-1-khem.raj@oss.qualcomm.com> <CANNYZj_Og04TCsh2AHu4a5iTvi4FTtU-05FjfT+N1BEDp2uPXQ@mail.gmail.com>
In-Reply-To: <CANNYZj_Og04TCsh2AHu4a5iTvi4FTtU-05FjfT+N1BEDp2uPXQ@mail.gmail.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Sun, 29 Nov 2026 07:59:28 -0800
X-Gm-Features: Aa3M54rV9IkVmsUOIYiTvSG-zGbjfbQPzvUL22jN9jGi0YbG1PMRdO3cOGt960Q
Message-ID: <CAMKF1spaJRopSSXPAxQrRid4+N3j7f-PQzDtjNsFYDS-OT9ruQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] avahi: Mark the upstream version as unknown
 until 0.9 is released
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: Ross Burton <ross.burton@arm.com>, openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="00000000000059005906616c628a"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 15:59:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251525

--00000000000059005906616c628a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 11:29=E2=80=AFAM Alexander Kanavin <alex.kanavin@gm=
ail.com>
wrote:

> On Sat, 28 Nov 2026 at 18:47, Khem Raj via openembedded-core <raj.khem=3D
> gmail.com@lists.openembedded.org> wrote:
>
>> avahi is built from the v0.9-rc5 tag. The git upstream check ignores
>> tags that contain "rc", so the newest version it finds is 0.8, older
>> than PV, and check-upgrade-status reports UNKNOWN_BROKEN. Set
>> UPSTREAM_VERSION_UNKNOWN; once 0.9 is tagged the check reports
>> KNOWN_BROKEN, which shows that the recipe can move to the release.
>>
>
>
>> +# The git tag check skips -rc tags and there is no 0.9 release yet
>> +UPSTREAM_VERSION_UNKNOWN =3D "1"
>>
>
> The patch is technically correct, but avahi is notorious for not
> committing to a release schedule and spending years in release candidate
> hell. Should we rather adjust the upstream check to include rc tags, and
> tell us when a new rc is tagged?
>

Hmm, that is an exception but perhaps ok to create here.


>
> Alex
>

--00000000000059005906616c628a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Nov 28,=
 2026 at 11:29=E2=80=AFAM Alexander Kanavin &lt;<a href=3D"mailto:alex.kana=
vin@gmail.com">alex.kanavin@gmail.com</a>&gt; wrote:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px soli=
d rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr">On S=
at, 28 Nov 2026 at 18:47, Khem Raj via openembedded-core &lt;raj.khem=3D<a =
href=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank">gmail.co=
m@lists.openembedded.org</a>&gt; wrote:</div><div class=3D"gmail_quote"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex">avahi is built from the v0.9=
-rc5 tag. The git upstream check ignores<br>
tags that contain &quot;rc&quot;, so the newest version it finds is 0.8, ol=
der<br>
than PV, and check-upgrade-status reports UNKNOWN_BROKEN. Set<br>
UPSTREAM_VERSION_UNKNOWN; once 0.9 is tagged the check reports<br>
KNOWN_BROKEN, which shows that the recipe can move to the release.<br></blo=
ckquote><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:=
0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
+# The git tag check skips -rc tags and there is no 0.9 release yet<br>
+UPSTREAM_VERSION_UNKNOWN =3D &quot;1&quot;<br></blockquote><div><br></div>=
<div>The patch is technically correct, but avahi is notorious for not commi=
tting to a release schedule and spending years in release candidate hell. S=
hould we rather adjust the upstream check to include rc tags, and tell us w=
hen a new rc is tagged?</div></div></div></blockquote><div><br></div><div>H=
mm, that is an exception but perhaps ok to create here.</div><div>=C2=A0</d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bord=
er-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div =
class=3D"gmail_quote"><div><br></div><div>Alex=C2=A0</div></div></div>
</blockquote></div></div>

--00000000000059005906616c628a--
