Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16135.1795972947371184306
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 09:22:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uM6mhY7V;
 spf=pass (domain: gmail.com, ip: 209.85.219.52, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92123f02faeso104000506d6.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 09:22:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795972946; cv=none;
        d=google.com; s=arc-20260327;
        b=qAUF0jU8YfYSc0A/HIcW21iXNv5YhB+DjW3SYW4qa5gIvjoLjzHhAxcsI0BrVBGMm3
         Uild3C5B2cQH7scLZ5BdYhKsNkXVbu063NRHvxwUjQiTSwGYQrfiGW+6QPJjLG2QMkD2
         dH8yG5hAoHJK9lO/FSdPy/oaGyxfWhCU1t3Upfe5dbsc9RuJwkc6iY/XL3w1TG26VtAv
         wfdmSD/Y54+9IyEAR/1RMHs8IDCAhEqK704MzfR1t2tEu0lKcfDw3PIsn4WbMDFw4f8z
         zeHPKzLc2d7m6fyhWCyI5wyWX7+ftD6F744CR9zRQCBVpZvKWNFGwSkT6x05Hq4u4r0c
         1XuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OeL82Cp/bMqYZFVnNj7WMUUY7NaFFvESQRGUpObNQsI=;
        fh=vKSFb6IstXPtMBL+CpnwT6FYYh3eXQtW5EEppRAKbrI=;
        b=Ps7tW2+Z8CO8mgWaXI7JjgQAZCJVpHctcrilNzfpILzI++UdosluIXdBsTwJb5GF8q
         WUa/6DLvRnUuQgEtnTMdsGl63V+QmIAvCVvEqsAt5JauVM5Jc+f4rxhKzTGIjPBqKQD8
         i2qKbHPyKgu143sT8NX/on/F4PfMHhE/EsilH8ut70f2q6kT+8umUfQ5nZ6ShyYG2G/i
         99RGwtYzR2jfvTk5Fse/d9YVwmN5EzLofK0PnrxHCTUPkK0bI8Tt0OxynHa0IXIMidI3
         N1lP7eA569fFou1DswneKW7oM13+rt7wKdvv+luzF23qzWFRH61dQNqEEkw/zhxJGUTp
         +lxQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795972946; x=1796577746; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeL82Cp/bMqYZFVnNj7WMUUY7NaFFvESQRGUpObNQsI=;
        b=uM6mhY7VgLFx664/cd9emoMDFpWjm1N5nN1+4My1+BNsdMFuiy6/0VAIcrFlYJJv9e
         DD4Oucl2DZRScfCVhMkY/3pmOaafbhNJWEJeIxV9WYAq3srnSbLzyV/xW2JQQpm6VZiv
         33j1db8rCJJdcO+Bh2wyrBBnHlE/UmTJbQvUCaJDggC1eGtpPHNS9Z22xy+96BVQ33XO
         16ev38MVxVy1d6PnOl0hbT/S+3gp7Ez5HjmWwOX+KEARO/M5XjL9ikV3uufqQUTfBlbC
         K7HEyD4NGc1FfTmz6VrFwkceac0re7kWIJuvOT9bP475aYHrHEVtkEAHNoIxx0soefXf
         oZHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795972946; x=1796577746;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OeL82Cp/bMqYZFVnNj7WMUUY7NaFFvESQRGUpObNQsI=;
        b=YqMp4oQi5WrO4cqstllNAgZEuniZiO6va+36FMO937zK4rHmEKn3cPIVKOMgW7BYGR
         jnad60MU+EyJt2FvCSMtSD19dbu1PTarl7Uz8LKQ6An59a3q709KmgQKKmPK8kcsm/It
         hvHJFQep5VmBj7RrB10mlc0bUH2WcXupGbs5OlUGvDCZ+u0Rq8easxkhqAu44gzLQ0U8
         wM/y91xxG3xcNj5tGVl7s5oMIvFlPWJqnUUlTsvDUzOZeiwEGAf3blepbhdyqARKAWAX
         Y+32Myqyb6moS6+2lrjkifS7uNfedXB+zcJRFnRxlNBbaoisEVC3n375+eUnJCVDDMkB
         snjg==
X-Forwarded-Encrypted: i=1; AL+hErHlbOAZpE7PLdZ5MfNQ3V1lqG5BbUL+rOY+iX7zDdIx/YNA3GemYr40z/lkB5+WInsF4logSBxDU6N6hb8sEdlTLQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8dU41daqk4rUZyVZ2mTypPnVaxeG5ER/FIXrW4k78nMQzbgfrW
	iKF0uao2A0SBZjyrglXKGB25fCWNi0h/OIRL0pV8ehf4+k89g9ibpsSmsI7vGmtJubiIxDW/CNr
	AMWjPHaIxgW+pROmuCNvSIL7iecJLQEg=
X-Gm-Gg: AZFdTZdcoPfRY5PmuZy7LJ5vS7CuXBSE1QntyFuo8j8Gij0GSPNHyPZCxwM4vAJZGm/
	2UHyLqioNo2ILR2Qj7GPvsWD4ncv9FA52MqEWV21kM8H134oIiA3FD+hMo682sQvBRAYL5DYPaA
	I+1NqJ7OCK6HI2dVM9ty/T09Voz0eB4DULhsVt6+8mODdvAK1PyygmhmqYTs9NaBtj0spjxCM0D
	WPOzjrGW4ZrT6XhWT5E8M8yXbpYMNNXWVF4ngNOUzxtg9gRPPk/uS111+zQMDgwI7paMoMsMj6h
	lS5QpjxWKKvsYRaWk2Dfz3NKjX8zsbpOtem2ZNY0uN17pCo45ETd3q5fKOf/+921SddO0gX5KZS
	aFkYmVU358vMsxLS7XWicTya+m8FLSSTifjnAGte+M84Ape/qYCeqo3lj+x523UXnmHQ5vG9U/Q
	EusYK7TaiG/1X7AmVS
X-Received: by 2002:a05:6214:458e:b0:91e:9a4e:8cb with SMTP id
 6a1803df08f44-9213497c490mr538611836d6.7.1795972946247; Sun, 29 Nov 2026
 09:22:26 -0800 (PST)
MIME-Version: 1.0
References: <20261128174750.1470765-1-khem.raj@oss.qualcomm.com>
 <CANNYZj_Og04TCsh2AHu4a5iTvi4FTtU-05FjfT+N1BEDp2uPXQ@mail.gmail.com>
 <CAMKF1spaJRopSSXPAxQrRid4+N3j7f-PQzDtjNsFYDS-OT9ruQ@mail.gmail.com> <CAMKF1sr_5JLq6QnR_+y36ZPX5UkaZvuiCD_XY38MuWCsa-LYWQ@mail.gmail.com>
In-Reply-To: <CAMKF1sr_5JLq6QnR_+y36ZPX5UkaZvuiCD_XY38MuWCsa-LYWQ@mail.gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sun, 29 Nov 2026 18:22:15 +0100
X-Gm-Features: Aa3M54o2VJ3-jlN-XwnBPyG0onLrcMyzlLjs8avAX6h2KPdZs8JHKpgkM-lEWqw
Message-ID: <CANNYZj_7PxAyxFubZ3Sc1HuD+S-thXmNRGw32zLxTu+=Ne-+0w@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] avahi: Mark the upstream version as unknown
 until 0.9 is released
To: Khem Raj <raj.khem@gmail.com>
Cc: Ross Burton <ross.burton@arm.com>, openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000007cc43106616d89e4"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 17:22:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251533

--0000000000007cc43106616d89e4
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 17:08, Khem Raj <raj.khem@gmail.com> wrote:

> This would mean changing the version checking logic to skip the rc filter
> for
>  a tag whose UPSTREAM_CHECK_GITTAGREGEX match has a named group
> (?P<prerelease>...)
> and report it as something like pver~prerelease or some such which can be
> then tooled into
> avahi's regexp. I think its too much of change to accomodate a usecase
> which is not as common.
>

The issue is that git fetcher has hardcoded logic to skip any tag with
alpha/beta/rc in it before it's even considered against the actual version
regex, and even when a recipe is setting a custom regex explicitly, meaning
that recipes can't undo or override this:

        pver_re = re.compile(d.getVar('UPSTREAM_CHECK_GITTAGREGEX') or
r"(?P<pver>([0-9][\.|_]?)+)")
        nonrel_re = re.compile(r"(alpha|beta|rc|final)+")
...
            # Ignore non-released branches
            if nonrel_re.search(tag):
                continue

So we could perhaps change that logic to have the alpha/beta/rc exclusion
only in the default regex (or not at all), and fix up any fallout. Avahi
would be the only beneficiary though, so I understand if you don't want the
hassle.

Alex

--0000000000007cc43106616d89e4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Sun, 29 Nov 2026 at 1=
7:08, Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com" target=3D"_blank">=
raj.khem@gmail.com</a>&gt; wrote:</div><div class=3D"gmail_quote"><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=3D"gma=
il_quote"><div>This would mean changing the version checking logic to skip =
the rc filter for</div><div>=C2=A0a tag whose UPSTREAM_CHECK_GITTAGREGEX ma=
tch has a named group (?P&lt;prerelease&gt;...)</div><div>and report it as =
something like=C2=A0pver~prerelease or some such which can be then tooled i=
nto</div><div>avahi&#39;s=C2=A0regexp. I think its too much of change to ac=
comodate a usecase which is not as common.</div></div></div></blockquote><d=
iv><br></div><div>The issue is that git fetcher has hardcoded logic to skip=
 any tag with alpha/beta/rc in it before it&#39;s even considered against t=
he actual version regex, and even when a recipe is setting a custom regex e=
xplicitly, meaning that recipes can&#39;t undo or override this:</div><div>=
<br></div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 pver_re =3D re.compile(d.getVar(=
&#39;UPSTREAM_CHECK_GITTAGREGEX&#39;) or r&quot;(?P&lt;pver&gt;([0-9][\.|_]=
?)+)&quot;)<br></div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 nonrel_re =3D re.comp=
ile(r&quot;(alpha|beta|rc|final)+&quot;)<br>...</div><div>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 # Ignore non-released branches<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if nonrel_re.search(tag):<br>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue<br><br></div><div>So we cou=
ld perhaps change that logic to have the alpha/beta/rc exclusion only in th=
e default regex (or not at all), and fix up any fallout. Avahi would be the=
 only beneficiary though, so I understand if you don&#39;t want the hassle.=
</div><div><br></div><div>Alex</div></div></div>
</div>

--0000000000007cc43106616d89e4--
