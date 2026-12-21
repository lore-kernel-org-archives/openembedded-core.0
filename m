Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43986.1797829155853485887
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 20:59:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JGZh+bc9;
 spf=pass (domain: gmail.com, ip: 209.85.221.179, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f0339ec561so1337844e0c.3
        for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 20:59:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797829155; cv=none;
        d=google.com; s=arc-20260327;
        b=jCwyevfGkVyQNJfEjdIE6jvBm/AeKKZNyC95qZuth6Jl9RsXX0cnfnvsd8gn2N/Q3x
         rKkqp1/tMHNhqvtd4/VLSIFgdQeDrjljceNnAc2v9gHsRw1eUioyUkpG9xFgvdx9UI6K
         Las3zTumrHy2AQi9EDTGfC6wSGRuZFDNYeSTFAAOsNLqxWh1pPdHhquaMtC8uITWhVBb
         TvDjfznA8CS4swauuPI0O+JHhjjTIBFE3oU2Qg6SfetPS0AB3KFfM7+A86DnugQbLFU6
         uPdWL8rRYtSR884SJMkKyNHooqGJi9c3vj6mIR21VjM0zAEBOpZoACf+UX5kx8FREBQn
         2zkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SIW8A6gXBB5uNxfSbCTg8qgg+Sh2YPVNG2Hkt/kAqG0=;
        fh=nWe0xqT9s5alZmIWQscowqYqgOVJ9R1e2JM16dxAN2w=;
        b=ab5dM2GRWjqEoVHtke7rfknkgqW2mi3z8VeNVviSb4TsNSzk5cbtwIa2VhZ418cDoA
         cMaHEg4v9yu5v5PLyoBJt/iFJX0QkvY73U5KscDy2Vuk0ILOd6Ya6VKbaDW8CcFBYerH
         sVGjVNBx4bDU/YzW4nBp+k92dljs7oNCzXWNMZnAcAW+UXL4r0pqqBBZ5BkchR+H+Hnp
         fr1Blvpl4oGnLuzt75ONnbxt6mIlQmea7QpKAfYWW7cinHff+gQuKc2N6Tl/UhPbuLJN
         /6YsIUTEY4cOkJXzXF8UaIXxcOWmiZqQFehiMQyWbpf/9yFeFcNosq9cShhMFJ0Oq7Ph
         zWEg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797829155; x=1798433955; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SIW8A6gXBB5uNxfSbCTg8qgg+Sh2YPVNG2Hkt/kAqG0=;
        b=JGZh+bc9CZHI1bGTy7fVZ9VE5kJznLoTSQuN0AJy8DRJCZA3/14XWaM7ToDDVDcLfV
         NRLqUFkAHIcCSoFIr3GdJ9V+WcV1ez9upUbAbm0xHc3pDvcItZOppaGgKAZQQqcvonPP
         1OPv+nzmgk5XXHRwRI5za0n4v6v5dvgZ235InRbRUuG34N1XPA8Xz5FlSpFr8YUpTaw3
         iF3Nt9ZIACOZWUtQ2o6VqX+vWtz9tKmdFLJ9blxyw8fc7WiglK2ny5i2k9MwBRc6OSNj
         PMgdTiYXZSby1iEcbSvOdC9mYkebBQgopUtbqrSwDDoh2M2gp/Dx5jD5sQp1RDzN+7Dz
         LCVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829155; x=1798433955;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SIW8A6gXBB5uNxfSbCTg8qgg+Sh2YPVNG2Hkt/kAqG0=;
        b=sJdO0At4luzRES4PAegLUCjd7Wnx2UFfv42nzUyZ3bmPA5zJ53/HRf3zIbg5BW88Ae
         y1ZaVyPV6PD6QmUplANN8gyXOCrKv66KpviUEi+3fetx9lfgCqY9D8gmKdd168JyjUmZ
         qWjQDOWpQQ2QSqlc0Kz2rlbG6pQM216uCY/595DCh1qtwQZHRWL/cNJAX4pdvtPxcAAM
         8FcEE2Le2fH5OCENlmHVJdXS9gh2m53bQ84s4vvtTalgTu7pEZwsgQlt3zZiPCHJSQGS
         xkI6HTjLr35Mq7ftc8BKaG/m0E+SmowSoyQLtqBIocD9mcVH0w5TF4lqoZLqcg+xxnHO
         0sNw==
X-Forwarded-Encrypted: i=1; AL+hErGVfX5C5o+z6lUkPpx+Aewp+ooMe4Ei8wojusRX9s4wkBPFzZz73s7/2FlAnoPWVtTBBWk3Vbjv1jWnIludID6xoA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uH0pRJ6SOaXdmkaEFZf4qURWBzaEN4elg7mSLTlRyQlBuub0tYE
	AVy9WKXnQ3gsseyrgALJQ/sONMJn64242Kp+6cJ5aNUCmTp4QxHo4cOCe7RsMUySWS+gN1v5P6y
	l9xkFLXtrVaO82p8b4raw9IPZur1yAso=
X-Gm-Gg: AZFdTZelxuULzWz6nqZwI5+DpSKAHZ57JeLn8kwpwGqF0giTYUby4x/H30brB7568/G
	sIRmvoBUg8yldM3WIpMchKy/IU1vfqEUsVflqjUWzcNnYOFhGMPH0ctn9S0n4Gb/AeP7B8BJ0Fy
	2dlStPGR9KgiPwA3ARTcEWlaSzi+Vgp0N97HLXSgfsEir/Aide+qkrqNiEtEIbVA6KQHjjJB8fA
	UqAim6+KB+qvLmHvqa8LP2FZ9IPk5OckOejSOyW9A+/hqaL9IAD3sk5LVj168yXuVYp4fOzXZBr
	+1s4lAT/++sCntoMKJ/9JStplnf6x0JFTaoyecL/mK7Kcx7s3As1Ujvo+l451jIK8XCnB2Ey1pI
	AQaRGLRbkktWOMcdoktwD+UanpgK4TihMH04L6gXByI+Oc266kGAo6rbfF/zO6kQ5pjA7J0altJ
	p7k/v5c2xxah/jedh+lP8m2GiUreND34re+gq+Ww8jp2/i/moYXZCN4J7HstLs240b6jVKU39I8
	1w=
X-Received: by 2002:a05:6122:3d04:b0:5f1:9e8e:f117 with SMTP id
 71dfb90a1353d-5f1d89440c8mr1642540e0c.9.1797829154623; Sun, 20 Dec 2026
 20:59:14 -0800 (PST)
MIME-Version: 1.0
References: <20261106173235.4155305-1-bruce.ashfield@gmail.com>
 <20261106173235.4155305-3-bruce.ashfield@gmail.com> <DB5PR02MB10213E71C3431FFC2C134399DEF5A2@DB5PR02MB10213.eurprd02.prod.outlook.com>
 <18F31B5ED9A9356A.1170286@lists.openembedded.org>
In-Reply-To: <18F31B5ED9A9356A.1170286@lists.openembedded.org>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Sun, 20 Dec 2026 23:59:03 -0500
X-Gm-Features: Aa3M54pHMVzwtde-CLC8ehUHToMAVz615A_vjg9_DmJTocJl0DSgWhPN89ePGbY
Message-ID: <CADkTA4OMrVVEFGWSavxDw5f_yXNmmXUFYRq0bD+2wm7=czEBAQ@mail.gmail.com>
Subject: Re: [OE-core][RFC PATCH 02/08] kernel.bbclass: stage a manifest of
 the source files the build read
To: bruce.ashfield@gmail.com
Cc: Peter Kjellerstedt <peter.kjellerstedt@axis.com>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>, 
	Adrian Freihofer <adrian.freihofer@siemens.com>, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="00000000000020d40606631db875"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 04:59:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253425

--00000000000020d40606631db875
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 6:52=E2=80=AFPM Bruce Ashfield via openembedded-cor=
e
<bruce.ashfield=3Dgmail.com@lists.openembedded.org> wrote:

>
>
> On Sun, Dec 20, 2026 at 4:44=E2=80=AFPM Peter Kjellerstedt <
> peter.kjellerstedt@axis.com> wrote:
>
>> > -----Original Message-----
>> > From: Bruce Ashfield via openembedded-core <bruce.ashfield=3D
>> gmail.com@lists.openembedded.org>
>> > Sent: den 6 november 2026 18:32
>> > To: Richard Purdie <richard.purdie@linuxfoundation.org>; Adrian
>> Freihofer <adrian.freihofer@siemens.com>
>> > Cc: openembedded-core@lists.openembedded.org
>> > Subject: [OE-core][RFC PATCH 02/08] kernel.bbclass: stage a manifest o=
f
>> the source files the build read
>> >
>> > From: Bruce Ashfield <bruce.ashfield@gmail.com>
>> >
>> > kernel-devsrc packages from the shared work directories and can't see
>> the
>> > kernel's ${B}, so it has no way to know which parts of the tree the
>> > kernel for a given MACHINE was built from. kbuild already records that=
:
>> > every .cmd file lists the source and headers the compiler read for its
>> > object.
>> >
>> > Collect those paths (relative to ${S}) in do_shared_workdir, after the
>> > build, into kernel-source-files in STAGING_KERNEL_BUILDDIR.
>> kernel-devsrc
>> > can then package the source needed to debug a kernel built for a
>> specific
>> > MACHINE, without copying the whole tree.
>> >
>> > The new kernel_source_manifest function does it in three steps, and
>> leaves
>> > each intermediate list in the recipe's temporary directory, so a wrong
>> > manifest can be traced back:
>> >
>> >   - the .cmd files whose savedcmd starts with ${HOST_PREFIX} (the targ=
et
>> >     compiler, optionally through ccache). Host programs (scripts/mod,
>> >     scripts/kconfig, objtool) are built with the host compiler, and ar=
e
>> >     not part of the kernel.
>> >   - every path under ${S} those files name.
>> >   - the paths normalized with realpath, since some sources are include=
d
>> >     with ../ (kernel/bpf includes tools/lib/bpf), and kept only if the=
y
>> >     are regular files in ${S}.
>> >
>> > Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
>> > ---
>> >  meta/classes-recipe/kernel.bbclass | 41 +++++++++++++++++++++++++++++=
+
>> >  1 file changed, 41 insertions(+)
>> >
>> > diff --git a/meta/classes-recipe/kernel.bbclass
>> b/meta/classes-recipe/kernel.bbclass
>> > index ab064bb085..f7910fbdee 100644
>> > --- a/meta/classes-recipe/kernel.bbclass
>> > +++ b/meta/classes-recipe/kernel.bbclass
>> > @@ -538,6 +538,44 @@ emit_depmod_pkgdata() {
>> >
>> >  PACKAGEFUNCS +=3D "emit_depmod_pkgdata"
>> >
>> > +# Print, relative to ${S}, the source files the target compiler read,
>> from
>> > +# kbuild's .cmd files. The intermediate lists are left in ${T}.
>> > +kernel_source_manifest() {
>> > +     (
>> > +             cd ${B}
>> > +             # The .cmd files hold millions of lines: a UTF-8 locale
>> is ~40x slower
>> > +             export LC_ALL=3DC
>> > +
>> > +             cmds=3D${T}/kernel-source-cmds
>> > +             paths=3D${T}/kernel-source-paths
>> > +
>> > +             # The .cmd files of objects built with the target
>> compiler, matching:
>> > +             #   savedcmd_kernel/fork.o :=3D x86_64-poky-linux-gcc
>> -fuse-ld=3Dbfd ...
>> > +             #   savedcmd_kernel/fork.o :=3D ccache
>> x86_64-poky-linux-gcc ...
>> > +             target_cc=3D"^savedcmd_[^ ]+ :=3D ([^
>> ]*ccache)?${HOST_PREFIX}"
>>
>> This does not work with kernels older than 6.3, since that is when
>> cmd was renamed to savedcmd. We still use 5.15 and 6.1 for some of our
>> machines, and then this fails with:
>>
>>   + cd .../build
>>   + export LC_ALL=3DC
>>   + cmds=3D.../temp/kernel-source-cmds
>>   + paths=3D.../temp/kernel-source-paths
>>   + target_cc=3D^savedcmd_[^ ]+ :=3D ([^ ]*ccache )?aarch64-poky-linux-
>>   + find . -name .*.cmd -exec grep -l -E ^savedcmd_[^ ]+ :=3D ([^ ]*ccac=
he
>> )?aarch64-poky-linux- {} +
>>   + bb_sh_exit_handler
>>   + ret=3D1
>>   + [ 1 !=3D 0 ]
>>   + echo WARNING: exit code 1 from a shell command.
>>   + WARNING: exit code 1 from a shell command.
>>   exit 1
>>
>> I tried replacing the regexp in target_cc with:
>>
>>                 target_cc=3D"^(saved)?cmd_[^ ]+ :=3D ([^ ]*ccache
>> )?${HOST_PREFIX}"
>>
>> and that avoided the error. However, I have no idea if it is still doing
>> what it is supposed to do.
>>
>> Bruce, do you want me to send a patch with the above change, or do you
>> want
>> to look into this yourself?
>>
>
> I'll have a look at it and send an updated patch once confirmed.
>
>
Confirmed. It was correct and passed my extra testing. Patch is on the list=
.

Bruce



> Bruce
>
>
>
>
>>
>> > +             find . -name '.*.cmd' -exec grep -l -E "$target_cc" {} +
>> > $cmds
>> > +
>> > +             # Every path under ${S} they name, matching (dedup befor=
e
>> the regex):
>> > +             #   source_kernel/fork.o :=3D ${S}/kernel/fork.c
>> > +             #     ${S}/include/linux/types.h
>> > +             #   ... -I${S}/include -include
>> ${S}/include/linux/kconfig.h ...
>> > +             # Directories and other non-files are dropped below.
>> > +             xargs -r grep -hF "${S}/" < $cmds | sort -u | \
>> > +                     grep -o "${S}/[^ ]*" | sort -u > $paths
>> > +
>> > +             # Normalized relative to ${S}, for example:
>> > +             # ${S}/arch/x86/boot/compressed/../../../../lib/ctype.c
>> -> lib/ctype.c
>> > +             # and kept only if they are regular files inside ${S}.
>> > +             xargs -r realpath -m --relative-to=3D${S} < $paths | \
>> > +                     grep -v '^\.\./' | sort -u | \
>> > +                     while read f; do
>> > +                             if [ -f "${S}/$f" ]; then
>> > +                                     echo "$f"
>> > +                             fi
>> > +                     done
>> > +     )
>> > +}
>> > +
>> >  do_shared_workdir[cleandirs] +=3D " ${STAGING_KERNEL_BUILDDIR}"
>> >  do_shared_workdir () {
>> >       cd ${B}
>> > @@ -605,6 +643,9 @@ do_shared_workdir () {
>> >               fi
>> >       fi
>> >
>> > +     # The source files this kernel was built from, for kernel-devsrc
>> > +     kernel_source_manifest > $kerneldir/kernel-source-files
>> > +
>> >       # When building with CONFIG_MODVERSIONS=3Dy and CONFIG_RANDSTRUC=
T=3Dy
>> we need
>> >       # to copy the build assets generated for the randstruct seed to
>> >       # STAGING_KERNEL_BUILDDIR, otherwise the out-of-tree modules
>> build will
>> > --
>> > 2.43.0
>>
>> //Peter
>>
>>
>
> --
> - Thou shalt not follow the NULL pointer, for chaos and madness await the=
e
> at its end
> - "Use the force Harry" - Gandalf, Star Trek II
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253422):
> https://lists.openembedded.org/g/openembedded-core/message/253422
> Mute This Topic: https://lists.openembedded.org/mt/122131217/1050810
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> bruce.ashfield@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--00000000000020d40606631db875
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Dec 20, 2026 at 6:52=
=E2=80=AFPM Bruce Ashfield via openembedded-core &lt;bruce.ashfield=3D<a hr=
ef=3D"mailto:gmail.com@lists.openembedded.org">gmail.com@lists.openembedded=
.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex"><div dir=3D"ltr"><div dir=3D"ltr"><div style=3D"font-size:small"><br></=
div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_at=
tr">On Sun, Dec 20, 2026 at 4:44=E2=80=AFPM Peter Kjellerstedt &lt;<a href=
=3D"mailto:peter.kjellerstedt@axis.com" target=3D"_blank">peter.kjellersted=
t@axis.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">&gt; -----Original Message-----<br>
&gt; From: Bruce Ashfield via openembedded-core &lt;bruce.ashfield=3D<a hre=
f=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank">gmail.com@l=
ists.openembedded.org</a>&gt;<br>
&gt; Sent: den 6 november 2026 18:32<br>
&gt; To: Richard Purdie &lt;<a href=3D"mailto:richard.purdie@linuxfoundatio=
n.org" target=3D"_blank">richard.purdie@linuxfoundation.org</a>&gt;; Adrian=
 Freihofer &lt;<a href=3D"mailto:adrian.freihofer@siemens.com" target=3D"_b=
lank">adrian.freihofer@siemens.com</a>&gt;<br>
&gt; Cc: <a href=3D"mailto:openembedded-core@lists.openembedded.org" target=
=3D"_blank">openembedded-core@lists.openembedded.org</a><br>
&gt; Subject: [OE-core][RFC PATCH 02/08] kernel.bbclass: stage a manifest o=
f the source files the build read<br>
&gt; <br>
&gt; From: Bruce Ashfield &lt;<a href=3D"mailto:bruce.ashfield@gmail.com" t=
arget=3D"_blank">bruce.ashfield@gmail.com</a>&gt;<br>
&gt; <br>
&gt; kernel-devsrc packages from the shared work directories and can&#39;t =
see the<br>
&gt; kernel&#39;s ${B}, so it has no way to know which parts of the tree th=
e<br>
&gt; kernel for a given MACHINE was built from. kbuild already records that=
:<br>
&gt; every .cmd file lists the source and headers the compiler read for its=
<br>
&gt; object.<br>
&gt; <br>
&gt; Collect those paths (relative to ${S}) in do_shared_workdir, after the=
<br>
&gt; build, into kernel-source-files in STAGING_KERNEL_BUILDDIR. kernel-dev=
src<br>
&gt; can then package the source needed to debug a kernel built for a speci=
fic<br>
&gt; MACHINE, without copying the whole tree.<br>
&gt; <br>
&gt; The new kernel_source_manifest function does it in three steps, and le=
aves<br>
&gt; each intermediate list in the recipe&#39;s temporary directory, so a w=
rong<br>
&gt; manifest can be traced back:<br>
&gt; <br>
&gt;=C2=A0 =C2=A0- the .cmd files whose savedcmd starts with ${HOST_PREFIX}=
 (the target<br>
&gt;=C2=A0 =C2=A0 =C2=A0compiler, optionally through ccache). Host programs=
 (scripts/mod,<br>
&gt;=C2=A0 =C2=A0 =C2=A0scripts/kconfig, objtool) are built with the host c=
ompiler, and are<br>
&gt;=C2=A0 =C2=A0 =C2=A0not part of the kernel.<br>
&gt;=C2=A0 =C2=A0- every path under ${S} those files name.<br>
&gt;=C2=A0 =C2=A0- the paths normalized with realpath, since some sources a=
re included<br>
&gt;=C2=A0 =C2=A0 =C2=A0with ../ (kernel/bpf includes tools/lib/bpf), and k=
ept only if they<br>
&gt;=C2=A0 =C2=A0 =C2=A0are regular files in ${S}.<br>
&gt; <br>
&gt; Signed-off-by: Bruce Ashfield &lt;<a href=3D"mailto:bruce.ashfield@gma=
il.com" target=3D"_blank">bruce.ashfield@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 meta/classes-recipe/kernel.bbclass | 41 ++++++++++++++++++++++++=
++++++<br>
&gt;=C2=A0 1 file changed, 41 insertions(+)<br>
&gt; <br>
&gt; diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/=
kernel.bbclass<br>
&gt; index ab064bb085..f7910fbdee 100644<br>
&gt; --- a/meta/classes-recipe/kernel.bbclass<br>
&gt; +++ b/meta/classes-recipe/kernel.bbclass<br>
&gt; @@ -538,6 +538,44 @@ emit_depmod_pkgdata() {<br>
&gt; <br>
&gt;=C2=A0 PACKAGEFUNCS +=3D &quot;emit_depmod_pkgdata&quot;<br>
&gt; <br>
&gt; +# Print, relative to ${S}, the source files the target compiler read,=
 from<br>
&gt; +# kbuild&#39;s .cmd files. The intermediate lists are left in ${T}.<b=
r>
&gt; +kernel_source_manifest() {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0(<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cd ${B}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# The .cmd files hold=
 millions of lines: a UTF-8 locale is ~40x slower<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0export LC_ALL=3DC<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cmds=3D${T}/kernel-so=
urce-cmds<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0paths=3D${T}/kernel-s=
ource-paths<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# The .cmd files of o=
bjects built with the target compiler, matching:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0#=C2=A0 =C2=A0savedcm=
d_kernel/fork.o :=3D x86_64-poky-linux-gcc -fuse-ld=3Dbfd ...<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0#=C2=A0 =C2=A0savedcm=
d_kernel/fork.o :=3D ccache x86_64-poky-linux-gcc ...<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0target_cc=3D&quot;^sa=
vedcmd_[^ ]+ :=3D ([^ ]*ccache)?${HOST_PREFIX}&quot;<br>
<br>
This does not work with kernels older than 6.3, since that is when <br>
cmd was renamed to savedcmd. We still use 5.15 and 6.1 for some of our <br>
machines, and then this fails with:<br>
<br>
=C2=A0 + cd .../build<br>
=C2=A0 + export LC_ALL=3DC<br>
=C2=A0 + cmds=3D.../temp/kernel-source-cmds<br>
=C2=A0 + paths=3D.../temp/kernel-source-paths<br>
=C2=A0 + target_cc=3D^savedcmd_[^ ]+ :=3D ([^ ]*ccache )?aarch64-poky-linux=
-<br>
=C2=A0 + find . -name .*.cmd -exec grep -l -E ^savedcmd_[^ ]+ :=3D ([^ ]*cc=
ache )?aarch64-poky-linux- {} +<br>
=C2=A0 + bb_sh_exit_handler<br>
=C2=A0 + ret=3D1<br>
=C2=A0 + [ 1 !=3D 0 ]<br>
=C2=A0 + echo WARNING: exit code 1 from a shell command.<br>
=C2=A0 + WARNING: exit code 1 from a shell command.<br>
=C2=A0 exit 1<br>
<br>
I tried replacing the regexp in target_cc with:<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 target_cc=3D&quot;^=
(saved)?cmd_[^ ]+ :=3D ([^ ]*ccache )?${HOST_PREFIX}&quot;<br>
<br>
and that avoided the error. However, I have no idea if it is still doing <b=
r>
what it is supposed to do.<br>
<br>
Bruce, do you want me to send a patch with the above change, or do you want=
 <br>
to look into this yourself?<br></blockquote><div><br></div><div><div style=
=3D"font-size:small">I&#39;ll have a look at it and send an updated patch o=
nce confirmed.</div><div style=3D"font-size:small"><br></div></div></div></=
div></blockquote><div><br></div><div><div class=3D"gmail_default" style=3D"=
font-size:small">Confirmed. It was correct and passed my extra testing. Pat=
ch is on the list.</div><div class=3D"gmail_default" style=3D"font-size:sma=
ll"><br></div><div class=3D"gmail_default" style=3D"font-size:small">Bruce<=
/div><br></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><div><div style=3D"font-=
size:small"></div><div style=3D"font-size:small">Bruce</div><br></div><div>=
<br></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex=
">
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0find . -name &#39;.*.=
cmd&#39; -exec grep -l -E &quot;$target_cc&quot; {} + &gt; $cmds<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Every path under ${=
S} they name, matching (dedup before the regex):<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0#=C2=A0 =C2=A0source_=
kernel/fork.o :=3D ${S}/kernel/fork.c<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0#=C2=A0 =C2=A0 =C2=A0=
${S}/include/linux/types.h<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0#=C2=A0 =C2=A0... -I$=
{S}/include -include ${S}/include/linux/kconfig.h ...<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Directories and oth=
er non-files are dropped below.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xargs -r grep -hF &qu=
ot;${S}/&quot; &lt; $cmds | sort -u | \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0grep -o &quot;${S}/[^ ]*&quot; | sort -u &gt; $paths<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# Normalized relative=
 to ${S}, for example:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# ${S}/arch/x86/boot/=
compressed/../../../../lib/ctype.c -&gt; lib/ctype.c<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0# and kept only if th=
ey are regular files inside ${S}.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0xargs -r realpath -m =
--relative-to=3D${S} &lt; $paths | \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0grep -v &#39;^\.\./&#39; | sort -u | \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0while read f; do<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if [ -f &quot;${S}/$f&quot; ]; then<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;$=
f&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fi<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0done<br>
&gt; +=C2=A0 =C2=A0 =C2=A0)<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 do_shared_workdir[cleandirs] +=3D &quot; ${STAGING_KERNEL_BUILDD=
IR}&quot;<br>
&gt;=C2=A0 do_shared_workdir () {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0cd ${B}<br>
&gt; @@ -605,6 +643,9 @@ do_shared_workdir () {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fi<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0fi<br>
&gt; <br>
&gt; +=C2=A0 =C2=A0 =C2=A0# The source files this kernel was built from, fo=
r kernel-devsrc<br>
&gt; +=C2=A0 =C2=A0 =C2=A0kernel_source_manifest &gt; $kerneldir/kernel-sou=
rce-files<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0# When building with CONFIG_MODVERSIONS=3Dy =
and CONFIG_RANDSTRUCT=3Dy we need<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0# to copy the build assets generated for the=
 randstruct seed to<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0# STAGING_KERNEL_BUILDDIR, otherwise the out=
-of-tree modules build will<br>
&gt; --<br>
&gt; 2.43.0<br>
<br>
//Peter<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253422): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253422" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253422</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122131217/105=
0810" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122131217/1050810</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:bruce.ashfield@gmail.com" =
target=3D"_blank">bruce.ashfield@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--00000000000020d40606631db875--
