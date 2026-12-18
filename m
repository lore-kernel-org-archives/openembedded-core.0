Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3734.1797565127041606017
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 19:38:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=IWM7YIE6;
 spf=pass (domain: sifive.com, ip: 209.85.222.45, mailfrom: nylon.chen@sifive.com)
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso874833241.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 19:38:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797565126; cv=none;
        d=google.com; s=arc-20260327;
        b=fmAuWeMUczgEGn/E6iDNACNwVWNz1Wp39r+yefWclh86midhA7dxQkE+/xZQ23FAyq
         AaVGbIVoPDoSMe0YVoO9Z/BEXw2LFDe1Ma/UagRop0JdIcCMEhv/53+pYJJ9Lqpit0vO
         YgP1Fu8UNq/hC2bpf2iEK8amjmDXp83n/BL4+HQUfY0Ekw2PiMtJAjn5ls6w8ebLS6DJ
         XcEbaHSqX5hmYtsYr7TlZIOxFpVgdikV05zmy8URIdWP7UlUPJwGJINhHqDBhQcJGX+R
         hZxzy8hOzvzK/50bnIf6z9C5HqFxijbkeKajNQh55rpUxWQzfT3fvqmHmPwuDY1O3292
         1kvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hhk524R84iDk4hz0JgZN9/GlHhkxLUcR2uagrkoSuhQ=;
        fh=tPel0yl2AsdCnTcPF+YY2C2+4OyJ6RpFDtApsnSbHJk=;
        b=gScLuj/TdVU57Awmjwhz5S3OuM9kU9Qk1W7BXL6Wi5rAw08o9oOygPJXvhTEjdhXSA
         Kp5ntAHFxXr2p2giVM4qquQ77IqyqpKr6DUR0JrZ3sxtPTIh1BDBWaWzjborULF28Yyh
         y3EaDPS3S9oqnx5rtNUmWltSrE2ZAYZeM/V2xGTHVdxeSf3By0drmKYfNQbyykQvdyn+
         5WCwIGJ0MVGre4ZdfeobZ/nsVjYcweiYzkXtD9GjeU/YvRVnod445IMwUKySjOQgB6/n
         QOORAf9Dh1uaAHKfbrdzLoS/fiL/G5sB0qtB5IKPLiVl0Bu03hPw+/lFMS3nkWQFLRmk
         QA3w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797565126; x=1798169926; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hhk524R84iDk4hz0JgZN9/GlHhkxLUcR2uagrkoSuhQ=;
        b=IWM7YIE6XQ5X94MsCfnuV/R7KCR+mNMxbT+h1ODNOit3IALXyV57MGn9tpijf1kXbN
         jMsMPffJ75y37d272BwkFbEk7B4/c8owEQL92Curj74RZk+FxLJLuLxcpFAtM8oL9C2d
         Wqa7L10Te+uB2Mx2RjAzoPodcsdQLFHMPbzKR+qIJJk9JvlawuKuwy+IhQwwTeAugA5H
         Odr9yJWS4ZYvfvU2NOLtnIy40Jv1cDUMlLJqqq8HFYXgyd1qNNz6xvPCJkObaj2g8269
         7TuLQDOMkSjrXiX2ivPxD9dCIDuD8lHFzVbgpVvuoo1s2wINfkQ54MG1He7dQESe/rHI
         GA1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565126; x=1798169926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hhk524R84iDk4hz0JgZN9/GlHhkxLUcR2uagrkoSuhQ=;
        b=2PBy6L2KZEUsAOxVHg8rHKUAR07l2QTSe2jFvOltHGiPItOzrJl3/uzbTXkqYJeoRm
         Gv+zMFzuagJPHVyXD40jk0/WcX3gwOprckeHhr2PRrQiJAsfp3a0Rx1uZqeus0JbYBmB
         6Ohfovs2jQDJykZoYvpCvq6G7rnbGxCYSoamKj7b32Lglwm+ZQMN5lUche0Ag0ORsea5
         pimaSPf5k7Iy1T+UK74+17+7x6ZMvhbuqQd0/jXKYb6ndwZ/Ob/WDwBSSQcFpJtlBNp7
         P2DBUd67QVR4el1hAi8jZFKGbiTvjKbsd0ogPsX01ONXxjuwTo6j+5g5qWmLZwUmTPkq
         +acw==
X-Forwarded-Encrypted: i=1; AL+hErHGNRiohufBwCJAfs7fwfOHbq7pmwprBU4DubOoNtvrflpTxH+A6loyNRCE3c36YNyZighB50lzMOrCCjNSJJDzFg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEJ8P7D7kwrQxgxXkOBAcNEw9sKVdEri4bwmi7FjPcU/YjWC7cp
	8f4XmHMgVEfQ4MUM6uRIopJyfh2IRbm71sRH6iT3yoV6EqzIpH7sQUXXK0dk/PV9aJBP4FyBfvI
	frMj/6bMUY/Oyhr5qua6dyFYNY6XfOIOV5dJKOoI0WQ==
X-Gm-Gg: AZFdTZc5pSgZCvwXWNVH7+fQK5HhatJ/Dnj8OmJNJJJsTiEOvUEW6Z6jQim3a7d2n2p
	sgoRx/UhwV1Bxnz5fh7170s6Mp2Z0xHYhVUrvvRxHNVgVA3WHDX8Kr7U4vqglFpCc5rQQjPIP4n
	yBD/a4PJpuTUAstSmpI345EQPYeU+gCSSY8TibOhsDxywMI06w+VfbuhVjQZQ5XqPYl/UPl+LNZ
	8mWvFYtLzP3cGyaV3rZo0PS2NlVFRfw6nMvfik6TDwe1DL8LNCBQM/HuuzorabhJ64nM0j7E9fq
	wAWo2TMymXIVETBxghmRPBAv8oar7xUtOAcYgPsawleJrSiWzRdF6Ip/3ua9f02sr+7lyxavUqi
	caK7Kv4dwFJljJSwfVRTHe76CTmtMZpTLsCNwte83ANT2zqeVo2gjUmxYxYhv
X-Received: by 2002:a05:6102:3fa7:b0:7db:19e5:ca0c with SMTP id
 ada2fe7eead31-7dd6c328f0bmr2227753137.28.1797565126089; Thu, 17 Dec 2026
 19:38:46 -0800 (PST)
MIME-Version: 1.0
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
 <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com> <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
In-Reply-To: <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
From: "Nylon Chen" <nylon.chen@sifive.com>
Date: Fri, 18 Dec 2026 11:38:34 +0800
X-Gm-Features: Aa3M54qZnI-02k47X4ke6a6ftULY4ro7P-COftmS8aQ7wTtvFE4DroIYBhBCgPU
Message-ID: <CAHh=Yk_3Abc7BvgnErBsPACc0fA0oU6LmMkRV-9VyBHTYbUk0w@mail.gmail.com>
Subject: Re: [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI firmware support in oe-core
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: ross.burton@arm.com, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>, 
	Greentime Hu <greentime.hu@sifive.com>, 
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>, 
	Michelangelo De Simone <michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>, 
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:29:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253262

Hi Ross and Alex,

Thanks, this is helpful. I agree that avoiding separate, overlapping
EDK2 recipe implementations in oe-core and meta-arm is a worthwhile
goal.

My current preference is to generalize and rename oe-core's existing
ovmf recipe into a shared EDK2 firmware recipe, with OVMF as one of
its firmware targets. To avoid disrupting existing users of ovmf,
would it make sense for v1 to include a migration path that preserves
existing OVMF use cases, with any compatibility mechanism clearly
marked for later deprecation?

I am also considering a separate edk2-basetools-native recipe tied to
the same EDK2 revision. Since this is still a design choice, would you
recommend including it in the first series or keeping it for a
follow-up?

I do not yet have a firm proposal for edk2-platforms. Our QEMU tests
for Arm virt and RISC-V virt used the main edk2 repository alone, so I
would prefer to keep the initial series limited to these targets and
avoid making edk2-platforms a mandatory dependency. If a concrete
target requires it, we can address the platform revision and layer
ownership in a follow-up series.

Would this overall scope work for the first patch series, or would you
prefer any of these split out?

Best regards,
Nylon

Alexander Kanavin <alex.kanavin@gmail.com> =E6=96=BC 2026=E5=B9=B412=E6=9C=
=8817=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=887:51=E5=AF=AB=E9=81=93=
=EF=BC=9A
>
> On Thu, 17 Dec 2026 at 12:48, Ross Burton via meta-arm <ross.burton=3Darm=
.com@lists.yoctoproject.org> wrote:
>>
>> Absolutely it should. It=E2=80=99s bothered me for a long time that oe-c=
ore has ovmf and meta-arm has edk2-firmware.  There=E2=80=99s a lot of dupl=
ication going on here.
>>
>> I think a new edk2 recipe that is flexible enough to be bbappended with =
the right machine-specific configuration is the way forwards: qemux86-64 in=
 oe-core can build omvf and the shell, and meta-arm-bsp can append it to do=
 the right configuration (and probably add more patches as needed).
>>
>> edk2-platforms would probably need to be part of core also as otherwise =
there will be lots of copies, but I can see this being more complex: it doe=
sn=E2=80=99t make releases and different platforms may require different re=
visions or branches.
>>
>> This is party why the meta-arm recipe is so ugly in places, and why I=E2=
=80=99ve been holding off merging it into core=E2=80=A6
>
>
> I was going to say something similar: the ovmf recipe in oe-core seems x8=
6/qemu specific, and perhaps the right way forward is to generalize/rename =
it to be shared across platforms?
>
> Alex
