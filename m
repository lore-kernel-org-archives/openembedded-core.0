Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10368.1797600688518866066
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:31:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=eNsyMlUT;
 spf=pass (domain: kudzu.us, ip: 209.85.219.54, mailfrom: jdmason@kudzu.us)
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-91e7fc8265aso20316586d6.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 05:31:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797600687; cv=none;
        d=google.com; s=arc-20260327;
        b=Zn7PkennvlNhBNj83pUYkdzWM0nH3M50/34mmKiMkXyrqD5if8qgBbcPiitAVtt0kI
         anKT1FJXT5NCjrZnQWllQ64zqUsD4JgRuiDgLC9SEavz00QAyMXZ3zxXNAbtajVuqJ2k
         P0ZSMqcsND8nOhNwI61+H09UIGGVXoPKcaQufVbX5fg6TYCf5FW/DzuuLfmBOZZAZE+s
         clBPlweF8ii4vR6GOEZqfW6qjqKc/X8NMhuLx3VLfNgas3wtEPGii5plFcOlXic+SKSE
         zEmvReC12SpAMyxKAd6arQoge5tj81HVVuN9+RTs2RgBhPSaxSAsqtDgVsDj5zYHAR2o
         oUBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oUGUV0mpYqFMM4dQTZwYYoG8iQPEGdh4xEzkm/y4/z0=;
        fh=OHxoHwlALVyD+uRWPG4Ldu5H0K/TwkdzQ07fLX7lfnY=;
        b=mjVLZQkM2xaRtSWy4McWcSOBkM4aruQshpmrkKgePrwhQXIbKDYbya9UehTy0TjVdW
         ztRCs/r7dsuadJK0Pb9tSmnueH8rboyoOF5CVXw3ljuGgHQl91ohT3li1q5zfEI6dvO3
         JiPV1NVFO7y4WhP5YVnkpL+BpY2ZvecRBa8BuYuaMaaFZT78JnD8vl20fS37H8iEvVnr
         kNClLSpdhWRioQa48Y0gl2lIUpjUqhv+Etd7L5zp5pHVXrMDzY+e6mLZ/XpvO8jzTZU+
         NxXgAqbDRty0DO2HqAl7UPnl2l04LYc3ZKa4no0foV7t9zGF081fdbuXqcyNEfYqCJdR
         Xh3g==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1797600687; x=1798205487; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oUGUV0mpYqFMM4dQTZwYYoG8iQPEGdh4xEzkm/y4/z0=;
        b=eNsyMlUTIFlkOXmoepIcE3t1zFt9IYEqQCyk3kJdKApAwBk13TUQUPWTwziKf/67nR
         4LEYDtMIvCgNvNwccN4FggPG8ebU18zMSvIs7hxtc40phEDlJvIJH0mqwlfk2mhvh+/z
         KR4ofhv0/+mvvXZ3Otr10ddE8YltI3eW9EfsiMnOFpkOrsWhtTjBZ79x4R9Cw4lnpApm
         lz649BnDn0GbTjFufsb37tdx5DUzcz/T0Vj/jbOqrFMSL6oP3brN2bLQdKgSpB12HN3w
         Z/MSuH5C5c7glNDG8yDXBKtZO92ylRlpl+7DvkLnSKHGYEVQhBI8RKufhebS5v15ZFDg
         cQog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600687; x=1798205487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oUGUV0mpYqFMM4dQTZwYYoG8iQPEGdh4xEzkm/y4/z0=;
        b=yr+BDFUKWNW+IpDw0PEa+6uJKOhFJYvtVFAuTusZ5Q6dDjz6zJYHPWH6mWxVrt4G3F
         vU5Jy5SS+ECWvZfhUyAFj85s/usHpoT0+ZndNgBSZ6xw6lAsnnPyBKbCoCGknWTdaEsZ
         KKNM+OG0Vrut1RmbQ8RU7VhngXI83XkadcNVnhF0NqiPONQx5Lvlaoljl5qfJDULyhcg
         kdUqIDbE9wqUzgykGDS672VEDiRyTHp1x09f6V+RWQ8aM3WFO32NZ86aboM8pfPompVh
         vY42y/1nVuAaE2uuu3drMHFtTjP6srVIZtlrvGGEv9X0d1ei4aovBdkECVO2yVJpIM2W
         uPWw==
X-Forwarded-Encrypted: i=1; AL+hErHbYyD0LTtFzphgM5hCPjV/2WIjhCU9feiLJB1QmsI02ZwCrLm4vUxgTB0PqeOssecjNqbd4YpXqNvgfaDvalZ8iw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHp5zl0omOlF+J9rstVHVfTuE+3LOmkRMRyl4wee1V/9RMLW1Vt
	qcgYTEpkt68GYDiPFJyRjoFZca4lJdCtDTj0bFDMcAdTAwC53ZtHr/fyuJfiuQlYgix0mK9pTXX
	VhqbqXeGHzb2rxNepif/79/zf0D+AobIa43t2CkM8
X-Gm-Gg: AZFdTZfhoupscF0ONTXjMGkPXdqGJjC287Ywr33TUV+rmncVKQ8EZKwm/ULx8v7w8bF
	LjG9WvzYqt3pGC4zsJ6eHChhpDFQaIsh4lkIrgTxTW4VCebNLYi/dRmMXceOIDEzJ74E68ILO80
	rXLI9OazkW60Ht54vAWJtvnNSp3nDIVcQhySAVVdyz1RsJUKa08apR/79HQ23syAJX1L6kkSEfZ
	UIHyIEyElzc07ihlDXb1oKIsLr2624fnS3KAh0hEkxri/iJVHm9KXr7oGe7RqcPFOSa4v2oWAvF
	SHGBvn00fUnX4JFwykitfnpPp+9z0LfvaNLUI6xcn0GyAwtEYOfsT4Rvk86tQJHHEMvcAkhrBEO
	3I0s9EOYv5UxmzCgsTYYAR0jrtwZchOUN9HsXihUM/homBK6AuPmDSL+Ebg==
X-Received: by 2002:a05:6214:468e:b0:924:543b:9c7a with SMTP id
 6a1803df08f44-924543b9c9cmr103446156d6.56.1797600687239; Fri, 18 Dec 2026
 05:31:27 -0800 (PST)
MIME-Version: 1.0
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
 <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com> <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
 <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
In-Reply-To: <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
From: Jon Mason <jdmason@kudzu.us>
Date: Fri, 18 Dec 2026 08:31:15 -0500
X-Gm-Features: Aa3M54q7N1xWdI6amt9xJizCT1XnDMJviaxssuDXk1bOXJdIk7tdldWawkeAswM
Message-ID: <CAPoiz9wLFbOrshZShaqvjrF=RON1ciFX+6c=89ao6NOVENc=zA@mail.gmail.com>
Subject: Re: [OE-core] [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI
 firmware support in oe-core
To: nylon.chen@sifive.com
Cc: Alexander Kanavin <alex.kanavin@gmail.com>, ross.burton@arm.com, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>, 
	Greentime Hu <greentime.hu@sifive.com>, 
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>, 
	Michelangelo De Simone <michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>, 
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 13:31:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253306

On Fri, Dec 18, 2026 at 2:29=E2=80=AFAM Nylon Chen via openembedded-core
<nylon.chen=3Dsifive.com@lists.openembedded.org> wrote:
>
> Hi Ross and Alex,
>
> Thanks, this is helpful. I agree that avoiding separate, overlapping
> EDK2 recipe implementations in oe-core and meta-arm is a worthwhile
> goal.
>
> My current preference is to generalize and rename oe-core's existing
> ovmf recipe into a shared EDK2 firmware recipe, with OVMF as one of
> its firmware targets. To avoid disrupting existing users of ovmf,
> would it make sense for v1 to include a migration path that preserves
> existing OVMF use cases, with any compatibility mechanism clearly
> marked for later deprecation?
>
> I am also considering a separate edk2-basetools-native recipe tied to
> the same EDK2 revision. Since this is still a design choice, would you
> recommend including it in the first series or keeping it for a
> follow-up?

I'd like to have it in the initial series

>
> I do not yet have a firm proposal for edk2-platforms. Our QEMU tests
> for Arm virt and RISC-V virt used the main edk2 repository alone, so I
> would prefer to keep the initial series limited to these targets and
> avoid making edk2-platforms a mandatory dependency. If a concrete
> target requires it, we can address the platform revision and layer
> ownership in a follow-up series.

edk2-platforms is 100% necessary to be actually useful on real and
semi-real (FVP, and QEMU non-virt) hardware.  Take a look at
Platform/Qemu (https://github.com/tianocore/edk2-platforms/tree/master/Plat=
form/Qemu)
I think it is very necessary to be in the initial series.
Also, it is going to be a huge pain.  There are no tagged releases of
edk2-platforms.  So, it's really an educated guess of what it probably
is, then verifying it works on all the relevant platforms.  After
being set in the recipe, the individual platforms can set it to the
SHA they have verified works.

> Would this overall scope work for the first patch series, or would you
> prefer any of these split out?

My very humble request is to be able to wholly replace what we have in
meta-arm with whatever will be in oe-core.  Otherwise, we'll be broken
and have to implement some hacky half-measure until it all gets in.

I'm happy to help with this overall effort.  Whether that be
submitting what we have in meta-arm to oe-core and then you doing
follow-on patches to get it working for risc-v (and possibly x86), or
having you do it from scratch and having me test it to verify it works
on our CI.

Finally, in doing this work, are you volunteering to be maintainer of
edk2 in YP/OE?

Thanks,
Jon


> Best regards,
> Nylon
>
> Alexander Kanavin <alex.kanavin@gmail.com> =E6=96=BC 2026=E5=B9=B412=E6=
=9C=8817=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=887:51=E5=AF=AB=E9=81=
=93=EF=BC=9A
> >
> > On Thu, 17 Dec 2026 at 12:48, Ross Burton via meta-arm <ross.burton=3Da=
rm.com@lists.yoctoproject.org> wrote:
> >>
> >> Absolutely it should. It=E2=80=99s bothered me for a long time that oe=
-core has ovmf and meta-arm has edk2-firmware.  There=E2=80=99s a lot of du=
plication going on here.
> >>
> >> I think a new edk2 recipe that is flexible enough to be bbappended wit=
h the right machine-specific configuration is the way forwards: qemux86-64 =
in oe-core can build omvf and the shell, and meta-arm-bsp can append it to =
do the right configuration (and probably add more patches as needed).
> >>
> >> edk2-platforms would probably need to be part of core also as otherwis=
e there will be lots of copies, but I can see this being more complex: it d=
oesn=E2=80=99t make releases and different platforms may require different =
revisions or branches.
> >>
> >> This is party why the meta-arm recipe is so ugly in places, and why I=
=E2=80=99ve been holding off merging it into core=E2=80=A6
> >
> >
> > I was going to say something similar: the ovmf recipe in oe-core seems =
x86/qemu specific, and perhaps the right way forward is to generalize/renam=
e it to be shared across platforms?
> >
> > Alex
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253262): https://lists.openembedded.org/g/openembedde=
d-core/message/253262
> Mute This Topic: https://lists.openembedded.org/mt/122806821/3616920
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [jd=
mason@kudzu.us]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
