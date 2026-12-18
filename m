Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3951.1797566889772898792
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 20:08:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=x3/RqPTy;
 spf=pass (domain: gmail.com, ip: 209.85.217.43, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso760374137.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 20:08:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797566889; cv=none;
        d=google.com; s=arc-20260327;
        b=okYi+HF+yEOEg69vLVq+Ba6rbSDV3JoI5lY9AznvNnE/n0rBH70evq4dwSBFaLgXDQ
         jPY0PEUwT9gzKIjHmHXFVk1Xp6uOAZIt1VSBZCdY4UMtpBMs9vrEoNIKm7Oxz0oE7w4H
         +o+n0UG7fn7fr5uRf0m3HahgIEHA80m8aUSEeuxo4plY4ZZ3o2eyxc7z17xEjlHvg69J
         x5ALD4joTNreM6Re7L97nLQX+kw2WLoLVHu4LU711xbX3ux9lqzBNeLv5ZAfd9T28bAQ
         4Y3/m/QAhGBV97qQDmgFA51fU64eKr1kdCU4whIysCsmhQAdZ36pi9EYJ2WfmPmSDA1H
         ukhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SxVnZ6gV2H1fCwLL2hssz/t4n9dFI11BOyWLnUpjGfc=;
        fh=/7+BJmqPjCNxcgkNsftrnkWotZZttjOH9jz6JTaxKlg=;
        b=cs/H8dXMCjxXYaAC3+xZT43X6E28enHgbpObrOOkRr0qVI0dL9vCNn408PMiUlwD++
         kLF9VutnxaATgzEgcbNujI0OEJ2n3mEC5eKiWV/a1M+6NLAogceU4fi0KaeOFEL7UC1j
         uY3u35vHAg4PV1S3MBh4IjoQ5vFrzvLCnoh3WcAOPpINJojK8G0/k2rw9gV4di/7+XL1
         2+BkyT5ueYnkH/zrspIVT0Xu+c64pZHus9fZ7QxLwxD0mqW5RTGqXtZtblVujiSM761y
         DSh+vUyJLjVL2kWA9C3GvWoKPPvKPVU3nqiAIlCrD+KDKUHBzDIvBWbYNlaTW1hJay/L
         OuVQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566889; x=1798171689; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SxVnZ6gV2H1fCwLL2hssz/t4n9dFI11BOyWLnUpjGfc=;
        b=x3/RqPTyQim8FjGAimG7QoDMJYB35NmgP8rTDaTATwsMs5uRNXSf0qx6NPJYhHKIqP
         0E98xqoYBYFQqd9jt89VO3vmjO2lfSmKWseAcHn9prInRZSFXtcf923dadD/iH5Ztoec
         aN+Lf3J8uZCmgL8gvkBsFH2uMKzUKEbUlhjJsNfHqOIjPNv7nx5EmGUGv9eOU51f/yYt
         nWf5a0dlSRT5BCCj/d68vqRdOQ8sfKOG6GPGfkrB/6Kr/SSZvb6F5X+3OR8twDhBRwcS
         LHH8HfbxXjFRqOAJsybCHHFYIVVXW2zt7EdOva62sD2rlvOzES544WNRMfSP+nGBEzhm
         JkJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566889; x=1798171689;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SxVnZ6gV2H1fCwLL2hssz/t4n9dFI11BOyWLnUpjGfc=;
        b=KGBXj4j5bYC8ZUDxqhKoirTU+HgJQ95AUESk5oTZ/3A7CW9meEfSfJTxINnM1sv0o4
         RAOi81XxVrzaL66LmINNwdtpOo1HJEAP3j3T/5ASSz3C2Sg5Ay9QRX0Gzzwm5V/NDCKi
         HEoQ7lvVVObxS2ECY45jziq9NxNUSjv9LYDcUu3xisS1YuQdsm2uWjfQ7nIK2wVVTeKF
         afIfxiB5slhS8s9BItYiq1axiB7fRWtbHCQgwgmzN82t6C+q42YBYx12N9Vytzl1ErBH
         YCqDp0WCMB9+Gg+onsNr/E30NpwJ1wcRVaTOFGHZ3Fu1cUbZddKRCVXakSxYWAuhAWwF
         Utnw==
X-Forwarded-Encrypted: i=1; AL+hErGKaieZ3Qepi/RRkbfA44R/st2QlFcjPh3MNPbdMCbqOqUIKGQaVVD8BBKEwvuz9K86UoV8bZAN3kz8iyUqT23qDg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEAgaIMe23f5mh6xUbpgp3xYiH76VBoXL1z08pTivRe7sO1Pica
	Ss/pKEgutl60vCjperpjj3HNv0f+eUAuZFC/mkaVnDyZZ8Z0t0k22F1VxykXQne0EBzfZW+25Ht
	gj4zaGsyRF0c+rOgE8bcveR9kwdenmFc=
X-Gm-Gg: AZFdTZcKoPXescQng0wQbqLzP7PTzcozwuA4X5gugOSuUHkVKj6sPnVwmwIzVuKr6bq
	ZYwA4oJ9U/6s38bNv5IvjkxRiumAaMN2J8kCEJG4fY0KV4polfFtdXYS3LC5+V1cHGktsqqwMfj
	1gYe9GS7W6z2Njv8UPM1JVFp8ljgJWYV9UWJqm7Esxz+URDkupAcCPnUMGOQpT0t4cun2TskUea
	d7xCwV3S7Di/Q727p0EtPbAr9bf2HvTBfW1TcGGdBvHraGt9ygpBTC5tBcRIPKeu/wAu5ca9npO
	6V4BG9KInFUwMYWw7cLrGRAt0HSZ7Zuu65iayWH3TtUvLTHNAEnNpXdnDtTH8a/IK54H7LVciZi
	WSrus1340HWkttepYT4jHMHzciCmgeopblKKGzrkCbDwjwqJtvVLGSkMMIIRao3wfTIsy+xdsEc
	gW4GFLCC0J8Y09KB8/LpUA9G76edEoxSMWTyeHtt13Phhp0Os8Cjr3MoiPBMJ/h6wzO5ER+qISA
	N8=
X-Received: by 2002:a05:6102:4495:b0:7c3:fcb:180c with SMTP id
 ada2fe7eead31-7dd6c3e4732mr2395340137.20.1797566888659; Thu, 17 Dec 2026
 20:08:08 -0800 (PST)
MIME-Version: 1.0
References: <6b242c85.bfbe2361.387c4a.9d33@mx.google.com> <20261218014640.2909776-1-mengcc@amazon.com>
In-Reply-To: <20261218014640.2909776-1-mengcc@amazon.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Thu, 17 Dec 2026 23:07:57 -0500
X-Gm-Features: Aa3M54rCPIIA8tcDSMkirYG9Kyg65sbFaW4NWgH4U3-Nyl3jyi-NvPzO13zW1Zg
Message-ID: <CADkTA4OgeymN0FesOYWGEdX9Wy5gmHGQG671HQWQ9jC1N6Fj9A@mail.gmail.com>
Subject: Re: [PATCH] kernel: pass the kernel's AR and NM when building with clang
To: Mengchi Cheng <mengcc@amazon.com>
Cc: olofj@amazon.com, openembedded-core@lists.openembedded.org, 
	raj.khem@gmail.com
Content-Type: multipart/alternative; boundary="000000000000dbcf370662e0a70f"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 04:08:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253246

--000000000000dbcf370662e0a70f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 8:47=E2=80=AFPM Mengchi Cheng <mengcc@amazon.com> w=
rote:

> On Thu, 2026-12-17 18:40:05 +0000, Bruce Ashfield wrote:
> > If you'd like, I can send it as a PoC/RFC, and your clang/LTO change
> > becomes either nothing more than that, or a small follow-on for
> > anything I've missed.
>
> Thanks Bruce. Please go ahead with the RFC and I'll drop my v2.
>
>
I'll have that series out on Friday. I ran into some last minute issues
and didn't get it out today.



> > The merge_config.sh part still needs the kern-tools change and the
> > SRCREV bump, as you said, and I'll send the bump.
>
> Two more findings:
> - merge_config.sh also drops OBJCOPY. Kconfig only checks it for
>   X86_X32_ABI (non-LLVM objcopy required), so it only matters for x86
>   clang builds. I can update the kern-tools change to include it.
> - kernel-devsrc's auto.conf.cmd normalisation only matches GNU tool
>   names, so llvm-ar/llvm-nm stay as-is (already the case for
>   ld.lld/llvm-objcopy).
>

I can fixup both of those as well.

Bruce



>
> Best,
> Mengchi
>


--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--000000000000dbcf370662e0a70f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 17, 2026 at 8:47=
=E2=80=AFPM Mengchi Cheng &lt;<a href=3D"mailto:mengcc@amazon.com">mengcc@a=
mazon.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">On Thu, 2026-12-17 18:40:05 +0000, Bruce Ashfield wrote:<br>
&gt; If you&#39;d like, I can send it as a PoC/RFC, and your clang/LTO chan=
ge<br>
&gt; becomes either nothing more than that, or a small follow-on for<br>
&gt; anything I&#39;ve missed.<br>
<br>
Thanks Bruce. Please go ahead with the RFC and I&#39;ll drop my v2.<br>
<br></blockquote><div><br></div><div><div class=3D"gmail_default" style=3D"=
font-size:small">I&#39;ll have that series out on Friday. I ran into some l=
ast minute issues=C2=A0</div><div class=3D"gmail_default" style=3D"font-siz=
e:small">and didn&#39;t get it out today.</div><br></div><div>=C2=A0</div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">
&gt; The merge_config.sh part still needs the kern-tools change and the<br>
&gt; SRCREV bump, as you said, and I&#39;ll send the bump.<br>
<br>
Two more findings:<br>
- merge_config.sh also drops OBJCOPY. Kconfig only checks it for<br>
=C2=A0 X86_X32_ABI (non-LLVM objcopy required), so it only matters for x86<=
br>
=C2=A0 clang builds. I can update the kern-tools change to include it.<br>
- kernel-devsrc&#39;s auto.conf.cmd normalisation only matches GNU tool<br>
=C2=A0 names, so llvm-ar/llvm-nm stay as-is (already the case for<br>
=C2=A0 ld.lld/llvm-objcopy).<br></blockquote><div><br></div><div><div class=
=3D"gmail_default" style=3D"font-size:small">I can fixup both of those as w=
ell.</div><div class=3D"gmail_default" style=3D"font-size:small"><br></div>=
<div class=3D"gmail_default" style=3D"font-size:small">Bruce</div><br></div=
><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
Best,<br>
Mengchi<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--000000000000dbcf370662e0a70f--
