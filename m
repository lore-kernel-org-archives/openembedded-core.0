Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8013.1796854874407045062
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:21:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=Jke+F4XQ;
 spf=pass (domain: snapchat.com, ip: 209.85.128.52, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so10502425e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:21:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796854873; cv=none;
        d=google.com; s=arc-20260327;
        b=H5RKBA20M2G48S1D+NTGgB4LQYpGtJIgJbrHkAHaNfBXmD6Qn1HnrNx+RUYPemjp3l
         bsBxFig7Dcycw8EB+wYrGD+aTqD7jSCz9PIatta5ufxYdvM1abO5BROm3wWfn7efLuZq
         eixiO4DDz0UfWZEB1XgxeEQwoBCE0pxhGCu3a6KJzRIzjgqU4T20pcThdq5ZTK2w/TI8
         VC0stVeScWGn44A4JA9sWK+Z3VHAK1TGmKz90zlA6VqbGHgH/XhPboWc8HrnJQjfD7mp
         U8U2k4GQZIuuQJkqyWUDEb+qpQmhE2Xg+fB8zGZdlq+t9koes0ZyXHkNYCJMkhvxUFK3
         84SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OIlNT1SvNaKkhdPx6qMZzKJYXTXOq+ybguYFebyPwkU=;
        fh=Rz+oZOZGBiKUGRgm8ejYKbPuZ5d06eU4IHn6tx0qk34=;
        b=cba/ZziYoS9mm1Nx2uEqf02lvzRLCLdkQGSXwXx130I120hqTY+c6meiG1E10QgXB6
         6SmmxBaBakUgN5gvZO58Qmu8ASh4UBesdGRnRG3XSCM61El8eGIe2gELFHc3N9Ik4hKp
         RMA/U/G6TcrLZ8/wNL9/b0NHxt0/drFTEYd1Rv5dXM7hqsuEtvqH+Aj/LlUwJdcnyrC+
         8nlrmhcl8xl8CaDzL0UhdkyuRvSPNzpn03rFigX1nJgQv9xEAnWCvYWHiYSYK+U2ovks
         z857l0Erb2ryeq/k+CMoDKpwDMBJJlU43yD9zfh2a6Xb0u6mXBM/jZxlm4FdVyAZahAg
         1NLQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1796854873; x=1797459673; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIlNT1SvNaKkhdPx6qMZzKJYXTXOq+ybguYFebyPwkU=;
        b=Jke+F4XQ64FX8rxoVNczIt/BD94vh2k2dup0vZ2GKkkdqP9FPT4MyWqpltVgSbMhVB
         kQJLdJok9oyZsQeHI8nqNYU6eDIx/gHfguQYVR2H3kHpLYfzX4yitzM19FFqRmuqstc2
         vs16fh7IZFXv+2RKSh5YulbLJPCFT3NW9QMaU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854873; x=1797459673;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OIlNT1SvNaKkhdPx6qMZzKJYXTXOq+ybguYFebyPwkU=;
        b=P78wg0tZ+Uwhr5eMrhNxo/PqmxiEPBXUhKAnNS8O7qP1P6VvYlsJLLGj+21lHTgAQX
         asd6C8jbmu5ip1FFT4MxwmP54QkF/ZjtZIOQh9lQEcFTwDUWp9RjwfQyDuLMGCeMnZuQ
         GLpuWhr1bhkPpsTEE80VmA1DL6HgudCAwhgfK70nKH+ksmzm3wpWp06yZeCgy79u6IWz
         KThKRQfRrHGd1xFG0wfRyGItOJZha1mDk0OL/FDDuv3DKnqCr2scEsfBBdxS2gXx6H6Y
         dcRQ+EwJBA3NSJyyRsoK99c+8oM1SHJnx7j9oCZtpnIdfXZMZkTOGcSljEYB8EGKyvAB
         TnNA==
X-Gm-Message-State: APuU4Z87PHcUcckyEKJelveAVttNNe/FJFVh2y4vmsrZ7JW3NrOv/Vtr
	BXXd8YxeH1Bo+wUyC3NxQfvsmvEombu3h5220lBoSrXMdNaARW1838yliPXq5932VJrIy7ru+GW
	wNJi7VhGWlAB/Gomfi2w7xPPZQsZLWKVtKauqQc9oGQ==
X-Gm-Gg: AZFdTZevOxn32zVyFl5M0tDuCwJLD/aAut3gqRwbiy8wriAc0w+rXr9XVwgvisXngj6
	U8Rten7urQIx3RiLwamnHn9ElH6ZXhTjVnFc3fvMIH1GxETKw9k6V6uG3OXsWiXhMh4FGqrv6YC
	JZaPpC4TX/7Td0xoaXsKHZVP9RBGArRX8XTQ6WIFX02keNzA+efNcv5OhZCkFQh2Y2hQ4Mnfrco
	uaK5PnLM1OEVm+8iABrYlT9d/8HQa+9elyJ2BIhCObRQTBV4kpJOoAIxUE+qek7BBaScXr2kqWD
	BXDD3tB19CBW19OfM+AWwc6eUspMlwnWu5ycUl7jZk3pjKeL7qVYV40tbvZbHntEobIlRDfMybq
	qidr+Y1lFuZVdtF8L9ZGupnzHBJ6SDzGWFnHkg3M6eKFn4akhUNQddLUgZBv7yZxkB0agwJvvr2
	O5tEfKjI8rset3LXrj7lfhoc0QPDcs
X-Received: by 2002:a05:600c:3544:b0:4bb:f0eb:cfe with SMTP id
 5b1f17b1804b1-4bc0ed5a9bcmr77684935e9.29.1796854872757; Wed, 09 Dec 2026
 14:21:12 -0800 (PST)
MIME-Version: 1.0
References: <20261120160746.314-1-ecordonnier@snap.com> <DNG4UWU9X203.V1QQG3HEZ4IS@smile.fr>
In-Reply-To: <DNG4UWU9X203.V1QQG3HEZ4IS@smile.fr>
From: Etienne Cordonnier <ecordonnier@snap.com>
Date: Wed, 9 Dec 2026 23:21:01 +0100
X-Gm-Features: Aa3M54ozr9N4kGFiAiuJ1WRRE588dtcs5zRT7RLDGl2cIcE-pWgxJDGurwb9ir8
Message-ID: <CAHUKmYbf0-wVsSUyuxoF1mYu5dKNCvpiOabDVKyf3+4CCrzmhQ@mail.gmail.com>
Subject: Re: [OE-core] [wrynose][PATCH] glibc: Do not use Transparent Huge
 Pages in malloc by default
To: Bastien Jauny <bastien.jauny@smile.fr>
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="00000000000067817206623ae060"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:21:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252405

--00000000000067817206623ae060
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bastien,

I sent a v2 of the patch keeping the original commit message and author. I
have submitted the blacksail backport at
https://lists.openembedded.org/g/openembedded-core/message/252404

=C3=89tienne

On Wed, Dec 9, 2026 at 11:34=E2=80=AFAM Bastien Jauny <bastien.jauny@smile.=
fr>
wrote:

> Hi Etienne,
>
> On Fri Nov 20, 2026 at 5:07 PM CET, Etienne Cordonnier via
> openembedded-core wrote:
> > From: Etienne Cordonnier <ecordonnier@snap.com>
> >
> > Since glibc 2.43 malloc on aarch64 defaults to glibc.malloc.hugetlb=3D1
> > with a 2MB THP size, which considerably increases memory usage on
> > embedded systems (an aarch64 system went from 465 MiB to 1105 MiB
> > AnonPages at idle and started swapping).
> >
> > The default is a compile-time constant in glibc and GLIBC_TUNABLES does
> > not reach AT_SECURE programs. Add a configure option to glibc to disabl=
e
> > the default and wire it up as the malloc-default-thp PACKAGECONFIG, off
> > by default to get the pre-2.43 behavior. THP can still be enabled at ru=
n
> > time with glibc.malloc.hugetlb=3D1.
> >
> > Backported to wrynose (glibc 2.43): the glibc patch is the 2.43 backpor=
t
> > of the upstream submission, using the pre-refactor malloc-hugepages.h.
> >
> > [YOCTO #16490]
> >
> > Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> > Tested-by: Etienne Cordonnier <ecordonnier@snap.com>
> > (cherry picked from commit 766b888b41243980b811e848b40fb09894995ea7)
> > AI-Generated: Uses Claude Code
> > Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
> > ---
> >  ...le-malloc-default-thp-configure-opti.patch | 189 ++++++++++++++++++
> >  meta/recipes-core/glibc/glibc_2.43.bb         |   7 +
> >  2 files changed, 196 insertions(+)
> >  create mode 100644
> meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-=
configure-opti.patch
>
> The backport looks good to me but I have a few requests before taking it
> in.
>
> Could you please keep the original commit message and author, while addin=
g
> you as the backporter? You can have a look at other similar submissions
> for reference.
> You can then add justifications for the modifications made to the
> original commit.
> This will help keeping track of the changes for the review.
>
> I also notice that this should also be submitted for blacksail, since it
> uses glibc 2.44. Can you provide it before we can proceed with wrynose
> please?
>
> Thanks,
> --
> Bastien Jauny
> Smile
>
>

--00000000000067817206623ae060
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Bastien,<br><br>I sent a v2 of the patch keeping the or=
iginal commit message and author. I have submitted the blacksail backport a=
t=C2=A0<a href=3D"https://lists.openembedded.org/g/openembedded-core/messag=
e/252404">https://lists.openembedded.org/g/openembedded-core/message/252404=
</a>=C2=A0<br><br>=C3=89tienne</div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">On Wed, Dec 9, 2026 at 11:34=E2=80=AFAM Basti=
en Jauny &lt;<a href=3D"mailto:bastien.jauny@smile.fr" target=3D"_blank">ba=
stien.jauny@smile.fr</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex">Hi Etienne,<br>
<br>
On Fri Nov 20, 2026 at 5:07 PM CET, Etienne Cordonnier via openembedded-cor=
e wrote:<br>
&gt; From: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@snap.com" t=
arget=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
&gt;<br>
&gt; Since glibc 2.43 malloc on aarch64 defaults to glibc.malloc.hugetlb=3D=
1<br>
&gt; with a 2MB THP size, which considerably increases memory usage on<br>
&gt; embedded systems (an aarch64 system went from 465 MiB to 1105 MiB<br>
&gt; AnonPages at idle and started swapping).<br>
&gt;<br>
&gt; The default is a compile-time constant in glibc and GLIBC_TUNABLES doe=
s<br>
&gt; not reach AT_SECURE programs. Add a configure option to glibc to disab=
le<br>
&gt; the default and wire it up as the malloc-default-thp PACKAGECONFIG, of=
f<br>
&gt; by default to get the pre-2.43 behavior. THP can still be enabled at r=
un<br>
&gt; time with glibc.malloc.hugetlb=3D1.<br>
&gt;<br>
&gt; Backported to wrynose (glibc 2.43): the glibc patch is the 2.43 backpo=
rt<br>
&gt; of the upstream submission, using the pre-refactor malloc-hugepages.h.=
<br>
&gt;<br>
&gt; [YOCTO #16490]<br>
&gt;<br>
&gt; Signed-off-by: Khem Raj &lt;<a href=3D"mailto:khem.raj@oss.qualcomm.co=
m" target=3D"_blank">khem.raj@oss.qualcomm.com</a>&gt;<br>
&gt; Tested-by: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@snap.c=
om" target=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
&gt; (cherry picked from commit 766b888b41243980b811e848b40fb09894995ea7)<b=
r>
&gt; AI-Generated: Uses Claude Code<br>
&gt; Signed-off-by: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@sn=
ap.com" target=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 ...le-malloc-default-thp-configure-opti.patch | 189 ++++++++++++=
++++++<br>
&gt;=C2=A0 meta/recipes-core/glibc/<a href=3D"http://glibc_2.43.bb" rel=3D"=
noreferrer" target=3D"_blank">glibc_2.43.bb</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0|=C2=A0 =C2=A07 +<br>
&gt;=C2=A0 2 files changed, 196 insertions(+)<br>
&gt;=C2=A0 create mode 100644 meta/recipes-core/glibc/glibc/0023-malloc-Add=
-disable-malloc-default-thp-configure-opti.patch<br>
<br>
The backport looks good to me but I have a few requests before taking it<br=
>
in.<br>
<br>
Could you please keep the original commit message and author, while adding<=
br>
you as the backporter? You can have a look at other similar submissions<br>
for reference.<br>
You can then add justifications for the modifications made to the<br>
original commit.<br>
This will help keeping track of the changes for the review.<br>
<br>
I also notice that this should also be submitted for blacksail, since it<br=
>
uses glibc 2.44. Can you provide it before we can proceed with wrynose<br>
please?<br>
<br>
Thanks,<br>
-- <br>
Bastien Jauny<br>
Smile<br>
<br>
</blockquote></div>

--00000000000067817206623ae060--
