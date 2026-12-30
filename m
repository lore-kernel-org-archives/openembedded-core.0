Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13345.1798628522618006632
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 03:02:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=d4zubAoJ;
 spf=pass (domain: gmail.com, ip: 209.85.222.54, mailfrom: alex.kanavin@gmail.com)
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a37c38413fso3786887241.2
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 03:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798628521; cv=none;
        d=google.com; s=arc-20260327;
        b=AOQAj2xsZKwOQUmBL3SJ5e4PzLP6sj2PV6ncI01RudinIBx5NDH89yIu5dYw+JafS6
         eqvvxxyXBX/2y0XL/0eKMWHEeFDRw1ThHo8//4d/q4DFCV3hKFM6UHyeLOQxButoHByc
         +6kTy7tIoBxCVYCaQjH6YD3AL0rfxiMUWvSQyopTHTYs3WdaniTNjE/L5k9Xf/CuAJHm
         pw6nk4PSs0zQfA0NGOFzTxyVfUNvh9CNJCIAPfdzHeTN306bf9kkqV4IVlqULIY15zed
         4EtGsHHX/azlAM6Cyn5IMsS63MPqvNReU5CppTjn6XAQ0fYsji5qkA7bX8zvKyhHGy7U
         6gnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FOW/mrS1ftYvoQQOaBC7s6WJcJNXeuf5xW4rXfABFLo=;
        fh=MFyIurrzlcAAjTXrxrj8op00LrRcB6+3Sbq7pNBk6+4=;
        b=N2sn3VO6YrXrgAq7LupgoGnnBgOBkTgebmuwbbV9xIX0+n042MxELYP96mAe0Abq6X
         a7ygfZdKWrJctPxfcoeFPvGu2tlE6LiA7CK8ZGpEVEM2lIjKbOwAjO2NoHuvlK44NpJG
         3YA5049VHMmj0xigMGx2O0tGrEROmh5tk/RGP3fl2P4UHlbMI9YKh5J8SVzuiU/u7klC
         1xxEDmFuppLGFHBS0iFxG2+yJBW8gegFAL7I2tEirpnxEonkOkpfYkm+UVAlA0LKfs+M
         pDqNTIetvX/vL82pOaxoFx4c1VMce5gYQHNskFNkklzOOYPb+kRS6EgXUmbZEqna14pa
         J7oQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628521; x=1799233321; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOW/mrS1ftYvoQQOaBC7s6WJcJNXeuf5xW4rXfABFLo=;
        b=d4zubAoJhmU1et3tXSM9xvBReEity3upIgQCpI663aJo6zzFhuqXdaPQErxYG/umHj
         cie1YmNEkg636l73qrSFdhVg8odotOKTHKgRWQD0GP+Z08SsXgcuL2GoCCQ5zL+mYEGH
         +emLTGBRysCbcyurrgvSYCjVMN/3QCwGkYnXKCK9dH7QdOqzxr29gJo5U0BgNBLejWpl
         UjVGJya7vznNMQRTqU3atNCB0D6/I4OTcH4KNSs5f4W8WdDCEskL25P+mxB25kSXARRJ
         IVhS4hLNkmMPUDi4UWE4UgW9y9AuDDwp6Htt4mf1fZJkTEbbVml9+xc2/1F6CDldPVcV
         mzMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628521; x=1799233321;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FOW/mrS1ftYvoQQOaBC7s6WJcJNXeuf5xW4rXfABFLo=;
        b=ih/csJ4SbYd7zJ/zJ9e5llwL5uHptPX8PintDxzorh1kNhMZn0qCWhwLZmBGOeBk30
         WRkpwnB6lIsdmZVmrnBFwXsxe2Tkpq/XlkS59MiHhXSAVy/fMXHQec8NHQqRzBMLQPsK
         GXOsRObMwBawMoJsH0uxI7NvGlik511rBFr7xhgeg3XwHdW5yYckeh+gwsBk/Uj0S1RJ
         E5TvIwJOelxY7DYeg2jxHpaOWK1u92x4l5XkOxDyJ9ZX/oSN9MLTl0i0ImiwHKvCYggx
         nEGblv5I7wZh/APFuVmrM8WUtoCMueMQg0R4+Wj866ythYepr/aRssfVO8Yesriy7mrb
         m34w==
X-Gm-Message-State: AB4q+uHcl5l7EOnDW9o4yYMHSp28awyAAvSu6IizeN9jfCko9hmIyQ0O
	fHy3oNc3I9r2Xq4HytFs0tryv/v6niRrdQp+HEGJeh7zP1P0WXDE0udER4F1djJBgPu8aQCFaTz
	0IEkqT/v5neC73hPa5s9mWJNzp1bsLuQTXw==
X-Gm-Gg: AZFdTZfEy+lSpD4Q0+kCDxKZ1vH8/iOoX4tAmVzKb5tm9+IAdhGHcXKgchTP9qAgvQ0
	etgXHlb8AMVwG4V4OO+Sfv2aM5gp4bM34t6XYWHSOiyHPRYkPi9wBuqy57SrPofkna+AubtZbNF
	HFwIHNDR5yC4pa3iPcfiq6tZ9keT3MbynM09UwtqDEKbrVb/ygCsz1A9CvcZWhsTD+FdRKchu6Q
	Af+I8Ye9yghsPVSKcCOoE6bC/1bNadHf0ixklq+Ph5nwqc+eOmuJ8eh9cckZ5VY0JM2S28IB2jk
	qQh9Bb2Y/jwXno1MVSughvbJLehZyuKRA80sjFKUvaxZMTQRrwpcxU2dzWtE32fD4ToThfU9Uoj
	jJViNPCimVQn4WmTrBLiSft5IoHOwMcgYecnkoW9RMf6oSEG+g80OktzT6YhIfrpJsMq1G56Hfz
	UQkrYLBlX08FtGJZsJulS5Q4y9q4VVlMv1PVQqfAJmEQfAXadksmxD
X-Received: by 2002:a05:6102:e0c:b0:7dd:8c6a:5613 with SMTP id
 ada2fe7eead31-7ddc00a4dcfmr8186900137.23.1798628521569; Wed, 30 Dec 2026
 03:02:01 -0800 (PST)
MIME-Version: 1.0
References: <20261222065856.381779-1-johannes.schneider@leica-geosystems.com>
 <CANNYZj8GO-aR0mCZjO8dX6_dSobXdbatR1wgJ5sf1Dr5-=BTvQ@mail.gmail.com> <20261228061113.2264256-1-johannes.schneider@leica-geosystems.com>
In-Reply-To: <20261228061113.2264256-1-johannes.schneider@leica-geosystems.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 30 Dec 2026 12:01:50 +0100
X-Gm-Features: Aa3M54qOoVSBx4k6FhDMWvHfWOVAWcN7ha0G6GLtWc_2PmDm-aQ9NPnHW4USZ9k
Message-ID: <CANNYZj9XAfusvYd=HKSnBtCCBCmSY-bPBZNcvhRVMtQ-Ap_nSw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] busybox: restore the sh link before the package
 manager removes it
To: johannes.schneider@leica-geosystems.com
Cc: openembedded-core@lists.openembedded.org, 
	Andrej Valek <andrej.v@skyrain.eu>
Content-Type: multipart/alternative; boundary="0000000000001c6fe20663d7d6e5"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 11:02:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253845

--0000000000001c6fe20663d7d6e5
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 at 07:11, Johannes Schneider via openembedded-core
<johannes.schneider=leica-geosystems.com@lists.openembedded.org> wrote:

> So a v2 could move the fix into the class, with one rule: the package
> manager owns a link its package ships, update-alternatives only
> retargets it. For such links the generated prerm restores the link after
> update-alternatives --remove if it is gone, so only the package manager
> removes it.
>
> Tested with ipk, rpm and deb: the delta image builds without the
> warning, and upgrading busybox on target keeps /bin/sh.
>
> One case stays as it is today: if bash provides /bin/sh and busybox is
> removed, rpm and dpkg still delete /bin/sh, as busybox still owns that
> file. Only a busybox-sh package as above would fix that.
>
> 1. Is the rule in update-alternatives.bbclass acceptable for v2, instead
>    of the busybox-only prerm?
> 2. Should the class also warn when a package ships its own alternative
>    link?
>

I'm still not entirely sure what happens here, but removing something, then
restoring it, then removing it again just looks wrong, especially because
it can race with other processes that need that something.

Shouldn't update-alternatives avoid removing the only remaining
alternative? It cannot possibly know if something else needs it, so either
it should atomically substitute another available alternative, or do
nothing.

 It would help if you lay out the exact sequence of who does what and why,
or a way for me to observe it.

Alex

--0000000000001c6fe20663d7d6e5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Mon, 28 Dec 2026 at 07:11, Johannes Schnei=
der via openembedded-core &lt;johannes.schneider=3D<a href=3D"mailto:leica-=
geosystems.com@lists.openembedded.org">leica-geosystems.com@lists.openembed=
ded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">So a v2 could move the fix into the class, with one rule: the packag=
e<br>
manager owns a link its package ships, update-alternatives only<br>
retargets it. For such links the generated prerm restores the link after<br=
>
update-alternatives --remove if it is gone, so only the package manager<br>
removes it.<br>
<br>
Tested with ipk, rpm and deb: the delta image builds without the<br>
warning, and upgrading busybox on target keeps /bin/sh.<br>
<br>
One case stays as it is today: if bash provides /bin/sh and busybox is<br>
removed, rpm and dpkg still delete /bin/sh, as busybox still owns that<br>
file. Only a busybox-sh package as above would fix that.<br>
<br>
1. Is the rule in update-alternatives.bbclass acceptable for v2, instead<br=
>
=C2=A0 =C2=A0of the busybox-only prerm?<br>
2. Should the class also warn when a package ships its own alternative<br>
=C2=A0 =C2=A0link?<br></blockquote><div><br></div><div>I&#39;m still not en=
tirely sure what happens here, but removing something, then restoring it, t=
hen removing it again just looks wrong, especially because it can race with=
 other processes that need that something.</div><div><br></div><div>Shouldn=
&#39;t update-alternatives avoid removing the only remaining alternative? I=
t cannot possibly know if something else needs it, so either it should atom=
ically substitute another available alternative, or do nothing.</div><div><=
br></div><div>=C2=A0It would help if you lay out the exact sequence of who =
does what and why, or a way for me to observe it.</div><div><br></div><div>=
</div><div>Alex</div></div></div>

--0000000000001c6fe20663d7d6e5--
