Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16817.1796146008361053317
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 09:26:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yqgvoOUj;
 spf=pass (domain: gmail.com, ip: 74.125.224.51, mailfrom: alex.kanavin@gmail.com)
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-679aeeddc6bso12026623d50.2
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 09:26:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146007; cv=none;
        d=google.com; s=arc-20260327;
        b=XF+qVbstMfr3zyvK468TrnBYVJc0i+eYZSwkwCpQWi3liHqDhRaJ2Ql+9iF2Jmax1W
         Pb/I2L9NO5Nhx6EEIrv/USje/j8PgzZr6cRb6uN1WUH4tNGSSbyNNtFqSW4ljxewC6ny
         EQuO8rOf6Ac6R+sXQ55Lfb8h+QVUZFcBFOQAjdM6Dan1voIiaUJIo8c6Bn3lCwc6rVNZ
         jrE0zikWahfPy122aKHJ2wMdABX5L+aEKNE9f4LmLWa5DGWah/AGztNM+gKxseB7DEey
         K8V4rpXhKnHVbprVW6CO2SjlWZHxi9zQrPf/uOaCtfXP0Lp8+4oQ7g910v3OatPWHDrR
         D1rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=la97dGXsi5mctm378XJXI9VhTA0L20D+b3qNS+n0WW4=;
        fh=hVHa1Ai/IZk1j243TtJJajh8PvT2Sna/MiVtYf8o5us=;
        b=mI7iBe/5CrUHsaqm+6dkmD86uNoMv9n05AN1CzV6KnCZsyEdVsLDmMcodYXM+zzUzp
         Ot5wwrKqIFGbdwkkWCmR0nNm11XqlvOb4h9+xOP6P9gnN/5L86ABtwujzn2/sqhmk4Xq
         ePZcYwXXj4AToBL1bHrY46hHOXDvZvc5iPd/W1I3xrNoLI3hxO7x+41ZUv1fowpBoB3y
         ziaqPeBU0v7a8i9NOlXnvQzX3uhu4MyvfYvp/uz0ub8v/Nth91l7N3NXDxebK00sOKjZ
         nJLFQXCbYkOLdN9r8MXwH0EtXQk8/MhC6rIJOOkIUGI6GensWNhU10uhM+VoV3ZzM4Hb
         Q/fw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146007; x=1796750807; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=la97dGXsi5mctm378XJXI9VhTA0L20D+b3qNS+n0WW4=;
        b=yqgvoOUjNEEwXdjXmUhiyCpNx613hoGavJXnETUZMzXrC7DB1zCJ6h1Ul4dECymB4a
         cvIgS9W3KT56OVaonwX/qGq5Q9/GlT97KOBEYMZm41eZ4r5dR/fFBh8+akXKoh2rCau6
         nUwZ9/wpcCpN9+H20lc288B8N3S2sUCSKH0GxVMFXCN1xwsBlmRUmAfi/NTppcxAHjhs
         b1T6Rj8ryMaloppC8DjmymATEJnPK54hr1vt7wk7FkEjcgZZIEo9RqySPLEZAuJPDUwx
         VXFmyhsGB8NAq7REHeccWFxcG9+PaFnkBPKDjE9lj5Vui3yu0r1BEVISBiTcLoLqOkY5
         airQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146007; x=1796750807;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=la97dGXsi5mctm378XJXI9VhTA0L20D+b3qNS+n0WW4=;
        b=paV4rZWqTUfSDhXOHHFVMZSk9hCQUAOgLE7fOJt3ee3tlFD+hD0wsW0aMuF5fG9kMx
         +QtkgcDZy2ck41W0yz0TCb8iKXRGZWKOoRDI+yAaocfVSOIOd8bmMXWcbvRdTdGm8jvL
         LvS5bV917TFBnLnL6gT5boP2smwy2LlfC01rxI1IxM5nzLUqJ7yaakW6k+vXRB4sBRYm
         UlqirFdlQqyxtGZmAWOOkVqTPbzFfJ9t0ORpLd1wjFJ4V7ef+V5DGbWqNsNoW/GKr8tJ
         IcC9aTsbZnWjGnzEJuJD8IJrNHQAKzX5xOLS3cdhFNpl2Pvg4xlHokt4jij1Z8qPJ6pk
         dksw==
X-Gm-Message-State: APuU4Z8/w9+GSoF/5N89HUiYdHFbTw4MI8t2zA8J2ZB3lB8riYC51c67
	Ei9kNWYnXS5Drin3kiGX6qvm6XeocQ3NW8Ip8+PpVjhYfdlskilcX+EuW2dpevmY89JMx7iX98a
	eChs3jGJChKvNJ7kIPM2oCePCFC4Jr/Q0BQ==
X-Gm-Gg: AZFdTZfLH+URDlU53VbsBUJszgGWQLTOmDHPHWXUB8UtAq1M/Z4Sam51kuE4gaCI0zh
	K3n8ahCpwYec6mSdDEbkcqHm0ICV0LnYBc1dyaNryoMep7S49jy+HbeAgZhx2m+Zr+ftL1DBTQi
	Kvg9vEiLW6vkct/yERnJ+APC+C2bDi8fbQ6sVmtcFHvWRV+Zvm8Rk3Xbq3KNxqBMycH1Kfc0rZ6
	BIfycU2nWXWmZddoFPpxakU+mfT5TcpFhLTWqbZwOx/gRiuv13Qs9VmS5jZoibHA9didBM2OXhi
	gLIyTpjw8qGHUz/AstdmXNdzOTWut+CXl7RN4+zW0vd2eWB9pAqzeKg7KAk3ehgC/UkPX9/PNih
	xHI28QtO5GSLKy/uPGhVayXSjkOJx33B4Cvu4Ira5Z+EKaMZ3rzywPrqk9P++2tjsk0akZfE=
X-Received: by 2002:a05:690e:4182:b0:67a:3678:e323 with SMTP id
 956f58d0204a3-67df444c9d8mr12991279d50.38.1796146007273; Tue, 01 Dec 2026
 09:26:47 -0800 (PST)
MIME-Version: 1.0
References: <18ED3010F6D991D4.2226965@lists.openembedded.org> <3b335d1229c242094d84dba9bb955c0f3a37608c.camel@linuxfoundation.org>
In-Reply-To: <3b335d1229c242094d84dba9bb955c0f3a37608c.camel@linuxfoundation.org>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 1 Dec 2026 18:26:35 +0100
X-Gm-Features: Aa3M54ohqdBOVFiFdf_x05I8nrtJGjmn_bgP7nN22lDeTyWCm1duloFWd1kvbGg
Message-ID: <CANNYZj8THGrfRd9_LL9z5Uaf5kdh3PUDnCDi4MKozcLVpaw5uA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] bitbake.conf: Allow fragments after the distro
 is included
To: richard.purdie@linuxfoundation.org
Cc: openembedded-core@lists.openembedded.org, 
	Peter Kjellerstedt <peter.kjellerstedt@axis.com>, Paul Barker <paul@pbarker.dev>, 
	Mark Hatle <mark.hatle@kernel.crashing.org>
Content-Type: multipart/alternative; boundary="000000000000ba7340066195d413"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 17:26:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251766

--000000000000ba7340066195d413
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 18:08, Richard Purdie via openembedded-core
<richard.purdie=linuxfoundation.org@lists.openembedded.org> wrote:

> I'm torn on this change.
>
> I've sent updated patches to bitbake so that for the purposes of the
> layer fragment recommendation check, it doesn't matter if you "require
> <some-fragment>.conf" or set it to use a fragment.
>
> This means if a distro wants to select a fragment, it can just
> "include" or "require" that conf file.
>
> Is that enough that we should now just skip this patch?


There are caveats I can think of.

'require fragment' means that it's not anymore possible to look at
OE_FRAGMENTS (or other variable set via addfragments) to tell that
something is enabled.
Fragments also have non-specific summary/description assignments, which
would step on each other if directly included?

Alex

--000000000000ba7340066195d413
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Tue, 1 Dec 2026 at 18=
:08, Richard Purdie via openembedded-core &lt;richard.purdie=3D<a href=3D"m=
ailto:linuxfoundation.org@lists.openembedded.org" target=3D"_blank">linuxfo=
undation.org@lists.openembedded.org</a>&gt; wrote:</div><div class=3D"gmail=
_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex=
;border-left:1px solid rgb(204,204,204);padding-left:1ex">I&#39;m torn on t=
his change.<br>
<br>
I&#39;ve sent updated patches to bitbake so that for the purposes of the<br=
>
layer fragment recommendation check, it doesn&#39;t matter if you &quot;req=
uire<br>
&lt;some-fragment&gt;.conf&quot; or set it to use a fragment.<br>
<br>
This means if a distro wants to select a fragment, it can just<br>
&quot;include&quot; or &quot;require&quot; that conf file.<br>
<br>
Is that enough that we should now just skip this patch?</blockquote><div><b=
r></div><div>There are caveats I can think of.=C2=A0</div><div><br></div><d=
iv>&#39;require fragment&#39; means that it&#39;s not anymore possible to l=
ook at OE_FRAGMENTS (or other variable set via addfragments) to tell that s=
omething is enabled.</div><div>Fragments also have non-specific summary/des=
cription assignments, which would step on each other if directly included?<=
/div><div><br></div><div>Alex</div></div></div>
</div>

--000000000000ba7340066195d413--
