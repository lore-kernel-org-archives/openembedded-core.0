Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15399.1795968495000079776
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 08:08:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IKI1R7vr;
 spf=pass (domain: gmail.com, ip: 209.85.128.176, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4b9ba815bso55909877b3.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 08:08:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795968494; cv=none;
        d=google.com; s=arc-20260327;
        b=d/pPZiuYTg+s6Q87iLylM4tJNzs4IiHDyu1MytrfSWCLLEiaAZoPse9wcGAJCqH8sO
         dPUmRLrcZ6GHulzklKrayNQHy8KYPLaFThhzAeCzuGBmkLSGavMwg1DWCI3TYtPGCVQY
         a4o+2ca1K+lLXkd/TGqiTbWVlEpv6MPJ9hsP+sCJKB64aTb29vMbo4fmEVLY83WAZwRq
         T5Abzv/S/uPdQrzRAxOUVm9bAU42/FmsnLEkh0UDswxtHGY+uBarJ22JAEeKDjBwtkE1
         pKhAHiqRvVd9k9ByfRqThg7YGFD6ZteuSTcC5XdYO7OkYzYWWGnDn+e0eqkJc6u5NhFg
         yarw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NS1mi54OGiVRxzqeqrk9zwOMePynkk0CMAWQSnlNSq0=;
        fh=gK8XSBuWxy9T08k9WkcgGcrxnd9WiS1u9ataDCNJEGE=;
        b=MKyEGUaTjowiLuxs2K/nv7/W9JRmLaJWUe5XLOxGZ2iy10qH5Aq/vV1wTGc50T6wS0
         AhtwboN6PM0z9fLaR+lcwJxxeBycJBmx2qLDNMI614mp1uA5kfFOquecvrOmYnuoZSz/
         alls9dI9jpCYH1/X9j2EgYpM+042El6k6wIoV2E/6Zz2mWRbnQ1XsBLcvBNYtdxZKz5f
         g5YMeSlq103ohaDYe31xLs6u05F3Hu9diiMOjXgyLXjygMtlAdO5V3+Rb+sfNzxNXjIk
         6YdDOCz0uoM41VnAhTBs5IwBQj/nEZczW5zmsrh4L+LnP0m7t0Bibg7bcljRpKHkeRPS
         kWVA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795968494; x=1796573294; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NS1mi54OGiVRxzqeqrk9zwOMePynkk0CMAWQSnlNSq0=;
        b=IKI1R7vr+diaBSOPG4sAS2ddX20UDoBaR1lVfSPiidVSq5a6DA9m3i+9AkwaSC5KYL
         NCTxeeO7M7XNZbudtOGtdyALauhKO0AXvLsh6hb7k5RJzSU6z2J4/Z0NcEz6+eZNtwbe
         P2pxSu69Sfa5YJzGywUc2mszFeVUOQ3RjrZPt5ddzRQ4rU9ekwkOsc3mTlW0Vtk1Ol/d
         u1jwfHmbLMzDCkxLeAH/1UKmfRW8P+PCmhy0D+S7WlxZkKX3eAbt1Shc2AK87faSHSSt
         H0KZaRwuDLREU6E4Pqdw1T0Q1NIXIrjvXc7rI++zhYtFfODtZsuKBnLmKf4RmGN7/b3m
         NKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795968494; x=1796573294;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NS1mi54OGiVRxzqeqrk9zwOMePynkk0CMAWQSnlNSq0=;
        b=2Z1eh9WJ5zUmYVkCLWCTMRhwVqhRrGvxX3CxPdbRgd5DIwabKBCfa4E+72kzFTssNK
         Rmmo+UhlUzemBvkiY5b0jh8n/xweE7sJf+ZC9nYdYpV46dsuAJs0EAEDYOhGv4qS7H9V
         2H6J3pSiUMRvHsZuYaeQeOs184WnFQRGdM3d2LhTQPagU38w6Qlw+/OIYjyPMvphdU9F
         WlcupaYQ8QlmWqn7QzRHHIyImFNoKIRJIMycQqkAv+j/OSxBwvfKREh4qPjhX65ujvMd
         XuFyolCHU6b727YpZS05JKSnfdey05DC5DjZGmOA3mDU9uN+DmhWuaH9SLvZuTWgAnkL
         D1EQ==
X-Forwarded-Encrypted: i=1; AL+hErGW4XxF9cOZp543CZN3cCQ9KVPw1aC/GoSpVRWv90008uUsPB8ZsVMQHDTicTVmgjm74Dk3I4F2SwxIhGfULQk6EQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/Kg1UgvDG7Vrb47EIGLN+0F9hNL5b8jS3N8JsfHTXiZ+X8Hl/k
	VqoRYkDk9NwzTkVcfmHV++2LYRbIIxOvFqzrEUSOt7Cme5TUHnH7jQaiSyy4jBNn/0mS2piZavx
	s+t59jKz/pAuDjJKDtQ2EhHJbPp3AlUs=
X-Gm-Gg: AZFdTZc4F5dY3bzyD0efodrwqno+1ULt6U/MkuVzL6YZra1cl1/cYuKusBSHVY5BbGI
	su9rt+WkW1vyWzXf9SGi6PeSd7GhKCAHib0pq7oHv6zbtz18UZg4e1JdYlxalCUttrKAwvYK2q6
	elSXQlVNDPrj+pbPRvAiRIKPrIlK8ghGMxGer1fdvCm27okfH3yCu3NFVAC+uJgqC4YAHAnc42Z
	sbaKiTLaYql/+/Q4BGa0Lqhv0xRKSBdnhsuNjSbeTCVfNtd6shxkR2+XdWW0SS3kKbcTCgi2mP2
	lAvmw0kBH627nBxRUfDo3QP1KwiIxxWSVdWekm06Fql3hyBByTibmg2uEW12avkGIsew4pk9yg6
	57mB8rbj9U2wNBgy39kp8mpg8RsxmWQUqTOHttz8iDzBvxCMbuX5dFiIhg4AOanM83KcIJuKNMQ
	dCzKwFfs2VTXnzBKdf0XsbIEZMYeLiSjl82XDskW9Nayh8981DUhMpE2PAXvosx5u0V/yWXdLZA
	QWQrnKLaBw3swvvk8xX0ZvGG38Tvlq4j3H+3olrAtkVIHVDdnWsi5nakr5zEcWBQCEeKV8f+ixX
	ZgCXlXCycGtv39VhU/nRNExR2I0ISxq3/eTi/V9MSJxQBYyL7pf4OyQQNLpwxUWy7mhLyk0NNp1
	+X2f+GjyB1M0Hx8FD+R13mA==
X-Received: by 2002:a05:690e:1386:b0:67d:e9c9:8e0c with SMTP id
 956f58d0204a3-67df43f32eamr15816958d50.25.1795968493896; Sun, 29 Nov 2026
 08:08:13 -0800 (PST)
MIME-Version: 1.0
References: <20261128174750.1470765-1-khem.raj@oss.qualcomm.com>
 <CANNYZj_Og04TCsh2AHu4a5iTvi4FTtU-05FjfT+N1BEDp2uPXQ@mail.gmail.com> <CAMKF1spaJRopSSXPAxQrRid4+N3j7f-PQzDtjNsFYDS-OT9ruQ@mail.gmail.com>
In-Reply-To: <CAMKF1spaJRopSSXPAxQrRid4+N3j7f-PQzDtjNsFYDS-OT9ruQ@mail.gmail.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Sun, 29 Nov 2026 08:07:47 -0800
X-Gm-Features: Aa3M54oAcepkuxxeRGiZ22KhEPq1H-ND-glRbk-wK8_L-IRBxaSFPDYVJVwQ2Fk
Message-ID: <CAMKF1sr_5JLq6QnR_+y36ZPX5UkaZvuiCD_XY38MuWCsa-LYWQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] avahi: Mark the upstream version as unknown
 until 0.9 is released
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: Ross Burton <ross.burton@arm.com>, openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000001b4a5006616c8095"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 16:08:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251527

--0000000000001b4a5006616c8095
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 7:59=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrote=
:

>
>
> On Sat, Nov 28, 2026 at 11:29=E2=80=AFAM Alexander Kanavin <alex.kanavin@=
gmail.com>
> wrote:
>
>> On Sat, 28 Nov 2026 at 18:47, Khem Raj via openembedded-core <raj.khem=
=3D
>> gmail.com@lists.openembedded.org> wrote:
>>
>>> avahi is built from the v0.9-rc5 tag. The git upstream check ignores
>>> tags that contain "rc", so the newest version it finds is 0.8, older
>>> than PV, and check-upgrade-status reports UNKNOWN_BROKEN. Set
>>> UPSTREAM_VERSION_UNKNOWN; once 0.9 is tagged the check reports
>>> KNOWN_BROKEN, which shows that the recipe can move to the release.
>>>
>>
>>
>>> +# The git tag check skips -rc tags and there is no 0.9 release yet
>>> +UPSTREAM_VERSION_UNKNOWN =3D "1"
>>>
>>
>> The patch is technically correct, but avahi is notorious for not
>> committing to a release schedule and spending years in release candidate
>> hell. Should we rather adjust the upstream check to include rc tags, and
>> tell us when a new rc is tagged?
>>
>
> Hmm, that is an exception but perhaps ok to create here.
>

This would mean changing the version checking logic to skip the rc filter
for
 a tag whose UPSTREAM_CHECK_GITTAGREGEX match has a named group
(?P<prerelease>...)
and report it as something like pver~prerelease or some such which can be
then tooled into
avahi's regexp. I think its too much of change to accomodate a usecase
which is not as common.


>
>
>>
>> Alex
>>
>

--0000000000001b4a5006616c8095
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29,=
 2026 at 7:59=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com"=
>raj.khem@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div cla=
ss=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Nov 28, 20=
26 at 11:29=E2=80=AFAM Alexander Kanavin &lt;<a href=3D"mailto:alex.kanavin=
@gmail.com" target=3D"_blank">alex.kanavin@gmail.com</a>&gt; wrote:<br></di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;borde=
r-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div d=
ir=3D"ltr">On Sat, 28 Nov 2026 at 18:47, Khem Raj via openembedded-core &lt=
;raj.khem=3D<a href=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_=
blank">gmail.com@lists.openembedded.org</a>&gt; wrote:</div><div class=3D"g=
mail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">avahi is buil=
t from the v0.9-rc5 tag. The git upstream check ignores<br>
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
mm, that is an exception but perhaps ok to create here.</div></div></div></=
blockquote><div><br></div><div>This would mean changing the version checkin=
g logic to skip the rc filter for</div><div>=C2=A0a tag whose UPSTREAM_CHEC=
K_GITTAGREGEX match has a named group (?P&lt;prerelease&gt;...)</div><div>a=
nd report it as something like=C2=A0pver~prerelease or some such which can =
be then tooled into</div><div>avahi&#39;s=C2=A0regexp. I think its too much=
 of change to accomodate a usecase which is not as common.</div><div>=C2=A0=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><d=
iv class=3D"gmail_quote"><div>=C2=A0</div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><div><br></div=
><div>Alex=C2=A0</div></div></div>
</blockquote></div></div>
</blockquote></div></div>

--0000000000001b4a5006616c8095--
