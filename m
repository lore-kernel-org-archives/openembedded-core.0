Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2709.1796329865772671426
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 12:31:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=PsuKJtFj;
 spf=pass (domain: konsulko.com, ip: 74.125.224.49, mailfrom: tim.orling@konsulko.com)
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db35e7953so236070d50.0
        for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 12:31:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796329865; cv=none;
        d=google.com; s=arc-20260327;
        b=i4oGY/4fMgItYF3LudnAD1wXG05r6jdc+pHvq0HRiJZs2hIaJ1LdZv5B+8PzBnFA31
         h7MEQOhqXwvzwmkT5oZbrP7gJUGF/JgsDDBdBD1NfUbpaurTPvEt+1pxc7U7FioMHuQj
         ja35NfDvy3QPJyOrH6tDm6gan5ZAoogrXYIfLjjnnRe9g2CQecPrhZRe4Qwb+wayvnWl
         Sa2UxoxVJBsRUOFwbSqqh6t1TQ0B7IsmbTxYxZ63YBab3BU0LhL0Ptg2bfp5UDq8RtBd
         2YlmJdGxqJbr/wqjDDJCkR4BwpNCDaqubwHYu0a/HXgBEMXSYQUlFJ0GziZMMvlo4/kt
         bnVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BAFki/bVF5idz60dW55PVC4e57QOC1FE6JH4D+toIDM=;
        fh=bCrKOHXN0t5aGNtAKOcpkTbIP7KjR5hkMcIFk6QQ7I4=;
        b=jLyhD7+PGy8jIvLipy09JeiPGBLGR6YhuaZAkhK6z5xqzjGZKQhp6hhbzOwqmhhJ0A
         BcK3EvrrGOrEvJfw1PQ7HY2iOIppgvFhRcKBkSeHm9OPNnb4gzCUi2aIJ5NmY33IjsdF
         vZiDEurR+K9Bq72l+sNA6ga6e9CqA5yCbu3su3xPhl5CGLqydoxqiQOPIsQZyjVZMrcs
         epNmVOYRlo4uTMb+kfCFBgnbAN4tnn1/1xZeOEmDwQawIF5SluU3EHTBWihbu7Ro5pM3
         OYGws5PoVoOsx5WFEyDNhJmPlK5ehAZLT7kIU/DGzZQ45It77oz8Lm06onUxk85JWADt
         Ah6w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796329865; x=1796934665; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BAFki/bVF5idz60dW55PVC4e57QOC1FE6JH4D+toIDM=;
        b=PsuKJtFjCOax8qLhitLFJ/wpQ4PNETANntSrEjSf1UuVrLxlJDSzYNQIw+DLckG2u3
         xC1+Y6/7i1huH07lTT+gIO+bqP3FlxSDrc9LrzwnG3A7QPv3EkSVDhGDBPA04pY9GQdn
         fgTrScMnN9G6gPM4Ynl53ptTeEQmLPNqEKX2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796329865; x=1796934665;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BAFki/bVF5idz60dW55PVC4e57QOC1FE6JH4D+toIDM=;
        b=BLIdlABVE9zj3POlh+kmo16rxrXbDa5PeefZ5U+JTTASBxEZ7mx1c0s4uFFQMvs3Pc
         zIBbPSRSQZrZJWJfGYNdaf9mseNWZV3qtyDeQKfRoOUNTvcGTB/ygfpLk+QQAzC7zKlR
         TJpus9VroZQPCrL/6F+PWDURHtdHBmX2/Tmh1hNm1Hgvs5n0QTelnJbhaBwAazM1eAkP
         DOQlQJjHY/pGuYiwzhzNw40pktu+patET0v/5xzZbO1n0aoBcEVvAFQVKwSrT3NioBPc
         pe4V8LweBJ9rtNS0fSsvC5A7gn2Gr5T/0jr0Gs990d5xIU+X8wbcQEGAvXKvxoz8W8T6
         Nu6Q==
X-Gm-Message-State: APuU4Z8q+YeJbf6fvj6l87T+PfymBGXqtUOlwsLYtQyXKfuqZ2xReAtg
	71SWoyg7eZ3TlwfjxWAnwxfImTMill8LNwG+Djfh7IIr1F6Twu7UeSihU9j7dTRhOjjS2ssid0l
	y/v5irxKsenq+rNUCTvhia+/oExjPq5te9gvoCVEkZg==
X-Gm-Gg: AZFdTZdwBntFMx9/U5Peh9uVbPWxkIJMKfT5+Q4h9owkHoXGdCfZ2P7V4GXfHQ2QM7J
	IGJZaw5LG4hSiJTO01qdZAN2rDEgXrF3sWTjLQFF8VLcBrLW4U+3t+gDr4/UNlAb7IIva2w9p3I
	vOB02NVIn7naS0vN3JvJZH2NSdARXXLbdrn5IWwMpIuqUBzCIABtDJF1+RDUHr3RiQBQ06UXBTc
	HRMKiEwf36oxM7GCwCXu1F1pAB5jf7hhzxaKnp8EO3+/kX9/Jc3MeMAlWOtX4gw6z0IWMRpFkAR
	ICwolOEtpJxX9pzLJMXYV22c1+q4U8zfirPuAbftbj1vePHpd2dLWONUWrQEV1WYOnPTGxkK4wv
	O+/TJtn52IDnwKE9r3IC0ApCJL3s7bKN/4Rq6HoR4nGbFhbBVZY9BvLEUaQp1tjYiJYV1UVEtam
	267gKkcvtJEASwaabw5g==
X-Received: by 2002:a05:690e:bc8:b0:67e:4603:e7d5 with SMTP id
 956f58d0204a3-67e4603ed28mr10965738d50.104.1796329864911; Thu, 03 Dec 2026
 12:31:04 -0800 (PST)
MIME-Version: 1.0
References: <20261201034910.25521-1-tim.orling@konsulko.com>
 <20261201034910.25521-3-tim.orling@konsulko.com> <E28AA51F-1DA4-4C8E-8E09-37CE0FF3EF24@arm.com>
In-Reply-To: <E28AA51F-1DA4-4C8E-8E09-37CE0FF3EF24@arm.com>
From: Tim Orling <tim.orling@konsulko.com>
Date: Thu, 3 Dec 2026 12:30:53 -0800
X-Gm-Features: Aa3M54p4KITekbNyQvpG9cIwdZ8IHe5ukinCE034dIjvnGy29Z0OA_8gd5RZj2I
Message-ID: <CAOyo-87awth=xt68zFnTHjvbanc3L4Q2t0iHuobtkndsw3fWrw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 2/7] licensecheck: add recipe
To: Ross Burton <Ross.Burton@arm.com>
Cc: "openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, 
	Bruce Ashfield <bruce.ashfield@gmail.com>
Content-Type: multipart/alternative; boundary="0000000000007f76d20661c0a3d5"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 20:31:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251916

--0000000000007f76d20661c0a3d5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 9:21=E2=80=AFAM Ross Burton <Ross.Burton@arm.com> wr=
ote:

> On 1 Dec 2026, at 03:49, Tim Orling via openembedded-core <tim.orling=3D
> konsulko.com@lists.openembedded.org> wrote:
> > Add licensecheck 0.3.1, the license detection library that pkg.go.dev
> > uses, for go-mod-update-modules. main.go is a small front end that
> > prints, as JSON, the licenses found in each file and how much of the
> > file they cover.
>
> licensecheck 0.3.1 was released six years ago and upstream hasn=E2=80=99t=
 had any
> commits in four years.  Is this really the best choice here?
>
> This is one of the reasons I delayed sending this patch series out. I hav=
e
not found another tool. This series worked and allowed me to build Caddy (
https://git.openembedded.org/meta-openembedded-contrib/log/?h=3Dtimo/caddy)
which was my motivation. It felt wrong to add a recipe like Caddy, which is
clearly a webserver, into meta-virtualization -- where the go tooling
works. Not that meta-virtualization uses licensecheck, that was Claude
"helping".


> If we find a tool that can do decent license detection then ideally we ca=
n
> use it in all the packaging tools, and delete all of our custom code.
>
> Agreed. I wish I knew of a good candidate. I would also say we can "write=
"
these tools with AI now, but that's a different flame war.


> Ross

--0000000000007f76d20661c0a3d5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 3, =
2026 at 9:21=E2=80=AFAM Ross Burton &lt;<a href=3D"mailto:Ross.Burton@arm.c=
om">Ross.Burton@arm.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex">On 1 Dec 2026, at 03:49, Tim Orling via openembedded=
-core &lt;tim.orling=3D<a href=3D"mailto:konsulko.com@lists.openembedded.or=
g" target=3D"_blank">konsulko.com@lists.openembedded.org</a>&gt; wrote:<br>
&gt; Add licensecheck 0.3.1, the license detection library that <a href=3D"=
http://pkg.go.dev" rel=3D"noreferrer" target=3D"_blank">pkg.go.dev</a><br>
&gt; uses, for go-mod-update-modules. main.go is a small front end that<br>
&gt; prints, as JSON, the licenses found in each file and how much of the<b=
r>
&gt; file they cover.<br>
<br>
licensecheck 0.3.1 was released six years ago and upstream hasn=E2=80=99t h=
ad any commits in four years.=C2=A0 Is this really the best choice here?<br=
>
<br></blockquote><div>This is one of the reasons I delayed sending this pat=
ch series out. I have not found another tool. This series worked and allowe=
d me to build Caddy (<a href=3D"https://git.openembedded.org/meta-openembed=
ded-contrib/log/?h=3Dtimo/caddy">https://git.openembedded.org/meta-openembe=
dded-contrib/log/?h=3Dtimo/caddy</a>) which was my motivation. It felt wron=
g to add a recipe like Caddy, which is clearly a webserver, into meta-virtu=
alization -- where the go tooling works. Not that meta-virtualization uses =
licensecheck, that was Claude &quot;helping&quot;.<br>=C2=A0</div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">
If we find a tool that can do decent license detection then ideally we can =
use it in all the packaging tools, and delete all of our custom code.<br>
<br></blockquote><div>Agreed. I wish I knew of a good candidate. I would al=
so say we can &quot;write&quot; these tools with AI now, but that&#39;s a d=
ifferent flame war.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex">
Ross</blockquote></div></div>

--0000000000007f76d20661c0a3d5--
