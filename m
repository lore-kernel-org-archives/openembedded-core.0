Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8256.1797590835672195407
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 02:47:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=c0eQHGXS;
 spf=pass (domain: gmail.com, ip: 209.85.222.181, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f22a8515eso143535385a.2
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 02:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797590835; cv=none;
        d=google.com; s=arc-20260327;
        b=AuM3ukjkDIDgZnwV3VWvWV9QvCo+2rB+1ddumAUhYxFFfGrUrvT9dbATSDSmsIuUTh
         9D8uh5Z762zKg9trOl1XyjLvvrmjAinA0MgmgxXRLnxasXVRv8hX0zNuMjPu/7oMMZoP
         0q3UANKJLBpl52Jl0byq2VdfO93Wxh06WCn8uUurgtp/NczaUO7xO2ucalvkYaAHHie3
         cInKdXveGusd8zG+KNb/YzHD+bbY4zCkacRWmkKY23MYwAaZD1+31x82tvokqSrCe7Jv
         mP5kY+AXZU6Hc2W9ZqdgK+twbCkhUWhsuGUtYjEAJHWCTPGs+pSrt0GfzGp0qCUIGGAg
         tQ0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wbc+JFQRbn4hK3eKfRW0nyYjErl9nxzsluO2yHfEvXo=;
        fh=9P3sJmJHP6/zZwc0InHHKfhx+t57LRk7z8tWfBPvGYI=;
        b=Fsis9Mh42cksOkCdVre0/ip2WeX2b/IENnaYo7UDoUdL+8LfkCkOgjmCnJwfkyh3tC
         e9zmyOd23UnN1O3elMqMehiLlsaKSwq6c/HOOCIpwwlmCsnD8SHVLjKox33NDgvJL4Ek
         d8IJf5m2UId9hL+LYoRD9Q44bjlNCjiPpibPCEHyKCb0YpcrfArJsTgOczMLWGPHetB+
         MbplSurevH0c7vqTjw6P/dBHf+NKButxyGkgGYPr/HW68CpyAFE7HTCngtQ4jRDbjkAl
         quKENbhzBwIAR81LNwBVyzt3DkDkhgg9JDo9u1u2JzID4yXtCYJU2MHpWn56GzIM+ITa
         EBag==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590835; x=1798195635; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbc+JFQRbn4hK3eKfRW0nyYjErl9nxzsluO2yHfEvXo=;
        b=c0eQHGXSn9coWlQbqHrxRBneKe8KFgJTPWOXaZMA5QHKUOYEp6KeC+KRlRuBSnjdKj
         nC2/IaEbpz4VLWD88rtgg18PRTcngBix+NMqUt1mRVw0sGgz3e3/VMtu8g6JdSSQssuv
         dXaoXucKCktO2X3UFcIc4MbzPSYh1aDCDbl7M5NKb4OKd0mUpjguR7izljGzNrPveIez
         wFihfo/X2TsYJQ4b6U/X0ZsRHX1eA5ISraHejaZcEbP/MKPrqVrZDTFbmNGzk7qM3GTK
         h5bJTFgE9rFyjwUBhKuZMJx0iHA4Ix8SZfRUhOCzfqkksDhCNOErR8vs97JU8s9k3rIN
         2lgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590835; x=1798195635;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wbc+JFQRbn4hK3eKfRW0nyYjErl9nxzsluO2yHfEvXo=;
        b=vTO9p4EmHfH5UK/IFE/i7DdlIcxHrXaZau2pa7IhzO+VuwTEedxKgJHa2lZRkl6mqt
         qXr8nES2Xxw40tEFwr2v/dz4xW40QopJTHTHR3aukXP+ASApjAzWzx69Y1uohk19YQws
         FpwuNGfKAgenIxYX77YLguPyfeGndhgQl9Zsh1UhJ78nt9VWJAjokBkMPvbrovBcBkFl
         20zXp16gQuviQ+RGU1by1JF0eZv2hOJwChtEiWDdCFcL5ZaGObEyuM/ZXvlCvwctaCpN
         hW74hinfM+3fgpuDp3IQiyYeWr//vRsvaYb12zdqPtBLRzNdqOuJeXWHvjF8o/FjjvjQ
         j7Cg==
X-Forwarded-Encrypted: i=1; AL+hErFVX1+u2AOiNRRVZKvSZRHMVLCmzc72EVkySqz7RARf99SczvtuUaeN5UZKsJQi362bDZTi7NWcf2ehwKC4Y9w1Ig==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHfJuLBL8QvHMy0RAu+nuQrNcOvYXkQcXfiP33eZT4QHfJhi7VK
	Ng7cfph2YEPQM7whp80KGESAyZdxRzUKo/LFHLtOPvnYV3Ji8z4NL7PjkzQ+4LLWoB7b8WIWL2T
	toI+KmodJUqLn6EC2EI/pMKuL9dGl+xo=
X-Gm-Gg: AZFdTZe9QORIxQB43k9C+qG2XxGFXO8N2u7e2ZRMcos5G4Z4bLSxWm0T8SDbUZtm2c2
	jLjIy3m30S/oYaHDMokg4zjmHKEG/IBnwPGaM2R+LLi+z8pU54OAiOGnsK+XE8Bl44lnMHXQttT
	Mw1DwqhwGdrFKYu9o43URFM3VVe41bM+MfmuAfrAnB0r6IJ8g/lP4bIbzXiK4Kj9aD/nfX3u+Ha
	om7KYxLoHIWeey4ffvvpyVqQEdMprEnuDTNMFrOzBKhFYHYjP7kQd1nTESt0Hh28YQhesg5gsjG
	CF8DWKyfCHJ0hm4QKwY0LPYI63Fu/gLvuzv1GxLCaaNNVR4sU5ihhm2CM+LpkSeDXJ5597jD7Bh
	Ocvfm9sdqrAUpP6GsS/dwYEpvxXGrcVCLG9BcFyP56T/8j5qkRH7la0W+AmD5rOZfMecWGWZFrX
	CY/H1SGQZrPeLF9QCS
X-Received: by 2002:a05:620a:2a12:b0:949:7502:697 with SMTP id
 af79cd13be357-9504eb6129bmr341762085a.63.1797590834672; Fri, 18 Dec 2026
 02:47:14 -0800 (PST)
MIME-Version: 1.0
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
 <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com> <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
 <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
In-Reply-To: <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 18 Dec 2026 11:47:03 +0100
X-Gm-Features: Aa3M54rCHqITFlIxIQC6xkOxaXBWE4K6x4BhuLTORnmHChy1IY_ZhBp4B3nNfW0
Message-ID: <CANNYZj-_XNLNJabEcR1mFy-_Ezv+kXptX7uAqLaKUm=MDigSfw@mail.gmail.com>
Subject: Re: [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI firmware
 support in oe-core
To: Nylon Chen <nylon.chen@sifive.com>
Cc: ross.burton@arm.com, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>, 
	Greentime Hu <greentime.hu@sifive.com>, 
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>, 
	Michelangelo De Simone <michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>, 
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Content-Type: multipart/alternative; boundary="00000000000026f6f80662e63b17"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 10:47:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253281

--00000000000026f6f80662e63b17
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 04:38, Nylon Chen <nylon.chen@sifive.com> wrote:

> My current preference is to generalize and rename oe-core's existing
> ovmf recipe into a shared EDK2 firmware recipe, with OVMF as one of
> its firmware targets. To avoid disrupting existing users of ovmf,
> would it make sense for v1 to include a migration path that preserves
> existing OVMF use cases, with any compatibility mechanism clearly
> marked for later deprecation?
>

Preserving existing features, use cases and tests should absolutely be a
goal, but adding a deprecation time window and backwards compatibility code
paths maybe should not. I would rather have clear, sensible, helpful error
messages, and a well written entry in the yocto migration guide.

I am also considering a separate edk2-basetools-native recipe tied to
> the same EDK2 revision. Since this is still a design choice, would you
> recommend including it in the first series or keeping it for a
> follow-up?
>

If possible, I would prefer to have one recipe per upstream codebase to be
honest, with a native BBCLASSEXTEND for native binaries. Splitting the same
codebase in several recipes is adding complexity and maintenance overhead.
We only do it when building the full set of sources is too heavy, and most
users need only a small subset which can be compiled quickly (e.g. clang
project is split that way, and mesa, parts of which depend on clang), or to
break up circular build dependencies.

I do not yet have a firm proposal for edk2-platforms. Our QEMU tests
> for Arm virt and RISC-V virt used the main edk2 repository alone, so I
> would prefer to keep the initial series limited to these targets and
> avoid making edk2-platforms a mandatory dependency. If a concrete
> target requires it, we can address the platform revision and layer
> ownership in a follow-up series.
>
> Would this overall scope work for the first patch series, or would you
> prefer any of these split out?
>

What you should also think about right now, is how all this is going to be
tested, so it doesn't regress. Yocto has only one runtime testing
environment: qemu virtual machine. So ideally you should be extending or
adjusting existing tests, for existing ovmf tests you can grep (for ovmf)
and study test cases in meta/lib/oeqa/selftest/cases/:

meta/lib/oeqa/selftest/cases/efibootpartition.py
meta/lib/oeqa/selftest/cases/uki.py
meta/lib/oeqa/selftest/cases/wic.py

Also qemu itself is a big project, and no one here knows it fully. There
might be useful features in it that should be enabled.

Alex

--00000000000026f6f80662e63b17
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Fri, 18 Dec 2026 at 04:38, Nylon Chen =
&lt;<a href=3D"mailto:nylon.chen@sifive.com">nylon.chen@sifive.com</a>&gt; =
wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex">
My current preference is to generalize and rename oe-core&#39;s existing<br=
>
ovmf recipe into a shared EDK2 firmware recipe, with OVMF as one of<br>
its firmware targets. To avoid disrupting existing users of ovmf,<br>
would it make sense for v1 to include a migration path that preserves<br>
existing OVMF use cases, with any compatibility mechanism clearly<br>
marked for later deprecation?<br></blockquote><div><br></div><div>Preservin=
g existing features, use cases and tests should absolutely be a goal, but a=
dding a deprecation time window and backwards compatibility code paths mayb=
e should not. I would rather have clear, sensible, helpful error messages, =
and a well written entry in the yocto migration guide.=C2=A0</div><div><br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex">
I am also considering a separate edk2-basetools-native recipe tied to<br>
the same EDK2 revision. Since this is still a design choice, would you<br>
recommend including it in the first series or keeping it for a<br>
follow-up?<br></blockquote><div><br></div><div>If possible, I would prefer =
to have one recipe per upstream codebase to be honest, with a native BBCLAS=
SEXTEND for native binaries. Splitting the same codebase in several recipes=
 is adding complexity and maintenance overhead. We only do it when building=
 the full set of sources is too heavy, and most users need only a small sub=
set which can be compiled quickly (e.g. clang project is split that way, an=
d mesa, parts of which depend on clang), or to break up circular build depe=
ndencies.</div><div><br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex">
I do not yet have a firm proposal for edk2-platforms. Our QEMU tests<br>
for Arm virt and RISC-V virt used the main edk2 repository alone, so I<br>
would prefer to keep the initial series limited to these targets and<br>
avoid making edk2-platforms a mandatory dependency. If a concrete<br>
target requires it, we can address the platform revision and layer<br>
ownership in a follow-up series.<br>
<br>
Would this overall scope work for the first patch series, or would you<br>
prefer any of these split out?<br></blockquote><div><br></div>What you shou=
ld also think about right now, is how all this is going to be tested, so it=
 doesn&#39;t regress. Yocto has only one runtime testing environment: qemu =
virtual machine. So ideally you should be extending or adjusting existing t=
ests, for existing ovmf tests you can grep (for ovmf) and study test cases =
in meta/lib/oeqa/selftest/cases/:</div><div class=3D"gmail_quote gmail_quot=
e_container"><br></div><div class=3D"gmail_quote gmail_quote_container">met=
a/lib/oeqa/selftest/cases/efibootpartition.py<br>meta/lib/oeqa/selftest/cas=
es/uki.py<br>meta/lib/oeqa/selftest/cases/wic.py<br><br></div><div class=3D=
"gmail_quote gmail_quote_container">Also qemu itself is a big project, and =
no one here knows it fully. There might be useful features in it that shoul=
d be enabled.</div><div class=3D"gmail_quote gmail_quote_container"><br></d=
iv><div class=3D"gmail_quote gmail_quote_container">Alex</div></div>

--00000000000026f6f80662e63b17--
