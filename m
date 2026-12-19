Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16501.1797693598553843992
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:19:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=P4G3fOBn;
 spf=pass (domain: gmail.com, ip: 209.85.217.43, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7dd7897fa64so1124449137.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 07:19:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797693597; cv=none;
        d=google.com; s=arc-20260327;
        b=XfFOGKhB2zQKlyk0s7ZsBo8nL7Od+jQAxX109H0dVpe59HvO2rWvzYyy4K+M3fsar6
         yjCpgK38sM3WXZrNOoRc8nC5dRMuE3613nwWT1jpGIoNGJ5VQ1yG2aX7T/omrWpO59li
         TZd39N8ishbPbbNSuFdhu3LVMGz7S0n+24+Sao/zoD4Q+tJ/TMziIX7T0kvGG4SMkZRJ
         rRm70bqfz9rP7Of1lW6bZOuTw/ZrMSGHimddxmanJT6H0ftFhBTvbC2D7t40iGL2PlBK
         vwZBKEciOlAiauhUzLUBADF23Y4tycPg8+guOIaw9KDxA5uHQpUA+kvkej89liEUyute
         NiMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aAZvBQtPZ4Ovzbd29QjlWUF1NVe0MmJxnvcctWIaq9Q=;
        fh=wc+mGuyAnxXxzw971Z7rcdmSEM5KgUGLI05mmTG5A4c=;
        b=GLFycUiLvC9JtLKtCYA9hcIek486YRQw8qPsn+4mQu528dxMH1MAs9MzFnBMXlhV8B
         Sp7ZniR7Ijjl7sHe6lGi2U4OZ0H7IGTpA7HkSM/CVIMiRVBGB4Qg0C5FSAYNJwpxqUVY
         0wC8p8mdIZztCj6pxA94eELDvrd219DBINRgfcEnwMmXNr58SBCOBXwqR/JwMgfuY+YQ
         ptZi8JGka1UYkIzzR3y/tHnczTd9Dk2d6jTp9m+GbEzt87pB6+uYvXacuL+jSyIbCO/s
         I6PI/GOsxQycwhtQsmk/yZIMgWST73/mILF8hWs4klASzefu1lA6BoADDHn1VBuqb951
         JmPQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693597; x=1798298397; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aAZvBQtPZ4Ovzbd29QjlWUF1NVe0MmJxnvcctWIaq9Q=;
        b=P4G3fOBnn6JgOQjaoHhzHLN/MLqEncrbOSWz83+EDL8CWfdF3CH787RVct3xMVhu+9
         Ju6gwfm/4RZB0YEsk9GoaG8FNdvEiVmINHsOcTwWFB48nbnpRmc/biW0IbnBcjuXhNmJ
         7LeoQo2Kn+3vDUkj+T67kkMFqXx6DynkrkcsXnBHQSh1wgGtiPG+CsrbVM9ZdrNxaYUZ
         2oziV+j1im1iTEIGTLnOj1NUC+/5L8JcgOMCNe0OqmkDxdaJ9SOtY1chfe0hcLY1I8K3
         59SzM1etMzfC57OtL3I8qJ7HmTynaegAh/8FMUmNt9OmYzfl7AQKkLYN7bLot99WGJ91
         axJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693597; x=1798298397;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aAZvBQtPZ4Ovzbd29QjlWUF1NVe0MmJxnvcctWIaq9Q=;
        b=gUr2QXRadxJeG3Demcg8XET+tzhUtHKkpYt87MNN2upKbuKF5n74LTe/efxYnjlv+c
         bEBq7mOYKfxmGRS41kD+IQeMHWaJ9HGyBVB3WL1rQA8iw3T4PzLMtWITRyLSxmKZTcoE
         GC/f+bFaPUXAxn/EeW4Gm5P1jBmFN5LyCn5c7pCXGsK4mi3JTHLDCFEW1rd5Fw9cnB6L
         6hf60mviwTC/vWsMa+yIXt+fGZquFoScAaV2XFvugQpMdqIBQBaSj4+gWOWtq4pl9Qyw
         HD4iJSoJkVlvi9/b6OTRA5iJB/bPQMsYgJ1DqjqZ81xORIY6oa9jsZdVPNIKRGMUf3al
         zWDQ==
X-Gm-Message-State: AB4q+uGl1Gdt/qsqRPCuuTxWH9NeKKtL/XlsQzFwRJRsADUuFJvM44DU
	45lq+lXLW/yFWf0T4DR2J697mGUV0Z/pq4FGLsBhy/2sfavh3hwGceZQUAnom6ueJzundkWDCWV
	MaQGDJZ0g3gLKphNj7KGmnNf+m2cKkW8=
X-Gm-Gg: AZFdTZcPQoCdJZF9klsTKdFecgtiuxxTNaWJkdXyfsm00YFE+xYxS9hoQ6rEwKUcfNu
	SvLayTSN5uruxlMB/sHB5ZZOqMgaG6Ugde2bLwmt8NfYhcU4JZyKxDAPM4HCvTd27QvevABs1yX
	A3UlDDDhKLXdRvAVMfhSEiy0jBKgcozvIstnIwUpaSzEBEzyzN5aWGQz9ZF+PYUxqZO4j9Xz0SL
	Ss0HBdqYqQykU1TcErVSrjHaA8Cyi/WyPgPmjqAHnUZsHNe1Z6X32HGJRr68YuD0KF0OSEUSMG+
	SRxPZ7qpWonanG8owhBFXpWHMx6BPkJ8ACX8ON+FFc8JC+ToXDKQJUhm9aUEpJw79Rz23pIk9v8
	NX9MkthalTQTpxC5kbnuizjbBpt3qvSiwfdwxjT7ICVtz4cBd2CFf5UmNn4vR4iwF9TijccN4iQ
	ZSUoBhXEiyrtWtHZ1DZ+esfpqQ413Jcq6NReNyPNIiFUmOjB5GPf/+G9FTQcZfAooehr91X/7+v
	vA=
X-Received: by 2002:a05:6102:441b:b0:7db:b79a:47db with SMTP id
 ada2fe7eead31-7dd930056e6mr480606137.10.1797693597391; Sat, 19 Dec 2026
 07:19:57 -0800 (PST)
MIME-Version: 1.0
References: <20261219022607.3045537-4-bruce.ashfield@gmail.com> <20261219121440.151030-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261219121440.151030-1-khem.raj@oss.qualcomm.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Sat, 19 Dec 2026 10:19:44 -0500
X-Gm-Features: Aa3M54q01AS5IoMdNunqbSZvB0A1BhwkhbrpnUl21YHdkmt87XM5RWcqKrj9KxE
Message-ID: <CADkTA4O0NxdkVPCZmGqVOQpDCk304UneM4WthVhodCtJoEAroA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/3] kernel-devsrc: normalize the LLVM tools in auto.conf.cmd
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org, mengcc@amazon.com
Content-Type: multipart/alternative; boundary="00000000000049a0f60662fe2848"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 15:20:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253378

--00000000000049a0f60662fe2848
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 7:14=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrote=
:

> This doesn't stop syncconfig from re-running yet. With LLVM=3D1 kbuild se=
ts
> HOSTCC=3Dclang and HOSTCXX=3Dclang++, but the seds right below still reco=
rd
> gcc and
> g++. On a clang kernel those need to become clang and clang++ too.
>
>
I'll leave these changes for someone else then. I don't use clang or llvm.

Bruce



> Also, LD is only ld.lld when ld-is-lld is in DISTRO_FEATURES. Otherwise i=
t
> is
> ld.bfd, gets rewritten to "ld", and still differs from LLVM=3D1. Worth
> handling,
> or narrowing the commit message.
>


--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--00000000000049a0f60662fe2848
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Dec 19, 2026 at 7:14=
=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com">raj.khem@gma=
il.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex">This doesn&#39;t stop syncconfig from re-running yet. With LLVM=3D1 k=
build sets<br>
HOSTCC=3Dclang and HOSTCXX=3Dclang++, but the seds right below still record=
 gcc and<br>
g++. On a clang kernel those need to become clang and clang++ too.<br>
<br></blockquote><div><br></div><div><div class=3D"gmail_default" style=3D"=
font-size:small">I&#39;ll leave these changes for someone else then. I don&=
#39;t use clang or llvm.</div><div class=3D"gmail_default" style=3D"font-si=
ze:small"><br></div><div class=3D"gmail_default" style=3D"font-size:small">=
Bruce</div><br></div><div><span style=3D"background-color:transparent">=C2=
=A0</span></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
Also, LD is only ld.lld when ld-is-lld is in DISTRO_FEATURES. Otherwise it =
is<br>
ld.bfd, gets rewritten to &quot;ld&quot;, and still differs from LLVM=3D1. =
Worth handling,<br>
or narrowing the commit message.<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--00000000000049a0f60662fe2848--
