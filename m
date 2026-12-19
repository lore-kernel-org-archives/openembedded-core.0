Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16485.1797693531169215675
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 07:18:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vNqTs+fO;
 spf=pass (domain: gmail.com, ip: 209.85.222.51, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9a35b8802d8so293677241.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 07:18:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797693530; cv=none;
        d=google.com; s=arc-20260327;
        b=pNpOxmJLU7YLiT6KSnbLXXAQshXJoQI5zcn704bD0JexpgaHZorPsC0ANUYy8jY5m3
         BM1NEE+iOXld00EdeiyCd6+3VNENTdAVMdEsCKqB6w9xXmp8pteQLVMRYYbKo0Deonb9
         2xAQdHgNrEi/8MPAhtvYUIptIO1BFqRhVIOfpSzwL8WLY9cf6hwUNKd51B3pe7yzU42l
         983PQab2F5bqOjZsNAHXZdIutX+kP7Egp2Af70JWqHXhMunL4yo2srUPpTYqiHgiJaP3
         6whqtcGk4kZpfRMV4tgtxBtdSdCUV47o1Tf+PitdFefvRIVVITyi8teGa/Vwps5bpbo1
         B10A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Sfe1GKgt7ONzn87+ufo5e+ZXRgGd0hXDi1a+O0Pb3bE=;
        fh=wc+mGuyAnxXxzw971Z7rcdmSEM5KgUGLI05mmTG5A4c=;
        b=cdY6DWKqohxTJaKfIdJP6hioHpqSj4/bJocLgd+pI4e/HEBDrx+btCbKg+0NOGJi/p
         1Zxh1VSoYcELUswKvc+NWJZE2Y43LgoHp8oWhT1ofxbK2diHC4ZFR4gMKWEyCPJTR1lv
         hRQO4EkgfkMmVYUM0h85gpEQwIeUXjS/a06YfbHOaiFbXpzR+q4sKw8LlVcdg240EdHN
         Y/Rz3yohutWGvhFnW0PAIptetp8ayxFeTBphXFk5wxFiOCKDN2Y5+H67c9XeY9IVTEwz
         7utSmtLtuvCQzl1sYBMw76QOyG+ONIVRG31Ioz0hMntoUP98fKMxCzssLWn/iXjTqmHV
         KxEA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797693530; x=1798298330; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sfe1GKgt7ONzn87+ufo5e+ZXRgGd0hXDi1a+O0Pb3bE=;
        b=vNqTs+fODyuCjbixpzwh6AH5U+5857SgDjWPb6BPv8yEx+NZVKZYazvgykCivV117k
         mFHj+7rIaDd72Qf954SY/7XcJ8d8hmEdp0Iw7mJy+trXW9QgvH1k3HYMppMzMdd7zmE7
         Y04VMWFMJatneUVbdDH9zAiWDMeXjObErmO4NUcGY8zIDv0FDblOm2b9bEYHxR2jKaxO
         bMy6w9H4aMw1XS0RVVOUNYaawZyWp373SfewAmGzf2yLIDo9yJimhf9hHkK+vPSCsNMn
         FmBwSNfRI2izzw2F+9Ge1jlYdCkO9SZCU/eZVAHfFCv80tkv3724hdwQND5MLQbKkfq1
         4LTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693530; x=1798298330;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sfe1GKgt7ONzn87+ufo5e+ZXRgGd0hXDi1a+O0Pb3bE=;
        b=VmhJEddkGArPeGjCSQmjjfbfJux+fbRf/yDw4OdXAXf1XhzHkEqlNS+zW+88hWtGf3
         XsE/XUG3+qqGaIyePpbLhXNRFGu2Sw1u6bV86NHQQlrPMs1NVDlbqoQYyfmElfDVuYwM
         aXcH4T/x+5GR+GeQ4GOxMSDG9KzZLaMfayorky6e040QYh+rbYPANui9CnHor1U5hrJ1
         l8HY/iGEjUtgieJ3c+ELxx8+6cJcHYXCUHf5euTVLSFrGjign77oH0p7/qefN0x7JYkF
         niikuvqaSTSOqjOdGtBHlJeYD6l1b35i0NAKF8BiGd9o61IQoRh7VtzdcFgcc+Ac0UsS
         UKqA==
X-Gm-Message-State: AB4q+uHMdEOQO/jJE/rI9qQoPxqezMuXqqg77osqTJH+U7hzykKGDgBg
	7UQxfJzdjMS9dnU/hcZW1kF5reo4uzOa8D1L0yZwhd4MSmG2ZvEM5K/5r4FLSpSuA7P30PkiiWK
	HnXQSp9AbyGpNT9Q/LXaYsFg57zGNwrI=
X-Gm-Gg: AZFdTZf2moNUfztWyKSeDc5SFbmAs62+xmC13m/I4J2WfQq+p6PHdJoJRG+ucgRgPWD
	R+eUrYmj2uKWedXkWoq1i7kVsDiEsItgYcrRadCbEN1c4tdTdYjyn1M+lqdEC+jZB8opp9KcWJp
	JPFju9FMlVdMep7bJyAstbNoVnJI1rvj+H9smxdyLc4fCFJS/ODWs1b/kAJsCnpsEPkyadz1XtV
	43aD8Iv6MXFl6QG2wrFlhgIAg7PQTC7oeanB5rkwMw9nhJbh2mu78K+GWMOH9W9KG/jxuGmSnXF
	AomBSs6woN2gzr9FQRxqCz9snTD5hkwY4FeduWDeCy2tnmTL2zuR5DiXQ8uymGFXq+QQp1vrlHE
	2j4AMn6DY19QR9MbPdhOLv52nfa6MwQsb2vjAD8lEj7lQ/gPz/L4jB3fuRPCn/7bMkOGy8BERTI
	w+8/de6Cdr64ylGv4CUMjtQxaKol35yzMv++2d1QVt8ENTmrbREYccsGnF2yEh/v4UJ9fO7TDp2
	YM=
X-Received: by 2002:a05:6102:3f56:b0:7db:bbe5:8eca with SMTP id
 ada2fe7eead31-7dd908e7529mr576714137.22.1797693529915; Sat, 19 Dec 2026
 07:18:49 -0800 (PST)
MIME-Version: 1.0
References: <20261219022607.3045537-3-bruce.ashfield@gmail.com> <20261219121437.150992-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261219121437.150992-1-khem.raj@oss.qualcomm.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Sat, 19 Dec 2026 10:18:37 -0500
X-Gm-Features: Aa3M54ouYqdcdMrWybfofShmreuJ_Fsr8HhchcTbDTjzvlHJLwtbnUTNT-vUuPA
Message-ID: <CADkTA4ODijUcryb1GniEUTSRmne3_H7521BjUGuZF=Qz2HSqVw@mail.gmail.com>
Subject: Re: [RFC PATCH 2/3] kernel-arch: define the kernel tool assignments once
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org, mengcc@amazon.com
Content-Type: multipart/alternative; boundary="0000000000004403460662fe24ac"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 15:18:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253377

--0000000000004403460662fe24ac
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 7:14=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrote=
:

> One problem with NM: arch/powerpc/Makefile does
>
> NM :=3D $(NM) --synthetic
>
> when nm supports it. NM on the make command line overrides that, so every
> powerpc kernel built with gcc loses --synthetic. Today we don't pass NM a=
t
> all,
> so this is new with the series. Adding --synthetic to KERNEL_NM for gcc o=
n
> powerpc and powerpc64 would match what kbuild does (kernel-devsrc already
> records "nm --synthetic" there), or leave NM out for gcc. The cover's
> "with gcc,
> the tools are the same ones kbuild picks itself" doesn't hold here.
>

I can do that.

Bruce


> The vardeps on do_config_analysis and do_kernel_configcheck aren't needed=
.
> oe.kernel_module is in BBIMPORTS, so bitbake already sees its getVar call=
s.
> Either drop them or fix the comment.
>
> The do_kernel_configme line is still 260 characters. Could you split it?
>



--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--0000000000004403460662fe24ac
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Dec 19, 2026 at 7:14=
=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com">raj.khem@gma=
il.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex">One problem with NM: arch/powerpc/Makefile does<br>
<br>
NM :=3D $(NM) --synthetic<br>
<br>
when nm supports it. NM on the make command line overrides that, so every<b=
r>
powerpc kernel built with gcc loses --synthetic. Today we don&#39;t pass NM=
 at all,<br>
so this is new with the series. Adding --synthetic to KERNEL_NM for gcc on<=
br>
powerpc and powerpc64 would match what kbuild does (kernel-devsrc already<b=
r>
records &quot;nm --synthetic&quot; there), or leave NM out for gcc. The cov=
er&#39;s &quot;with gcc,<br>
the tools are the same ones kbuild picks itself&quot; doesn&#39;t hold here=
.<br></blockquote><div><br></div><div><div class=3D"gmail_default" style=3D=
"font-size:small">I can do that.</div></div><div><br></div><div class=3D"gm=
ail_default" style=3D"font-size:small">Bruce</div><div class=3D"gmail_defau=
lt" style=3D"font-size:small"><br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pad=
ding-left:1ex">
<br>
The vardeps on do_config_analysis and do_kernel_configcheck aren&#39;t need=
ed.<br>
oe.kernel_module is in BBIMPORTS, so bitbake already sees its getVar calls.=
<br>
Either drop them or fix the comment.<br>
<br>
The do_kernel_configme line is still 260 characters. Could you split it?<br=
>
</blockquote></div><div><br></div><div><br></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--0000000000004403460662fe24ac--
