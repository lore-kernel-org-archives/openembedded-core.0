Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.392.1798831347168918720
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 11:22:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=x2Knc8jC;
 spf=pass (domain: gmail.com, ip: 209.85.218.47, mailfrom: yamane07ynct@gmail.com)
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5a89895a1dso433248866b.2
        for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 11:22:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798831346; cv=none;
        d=google.com; s=arc-20260327;
        b=UBDTK33g/FIbQ4Wt8fSVRiGMALpUpsH2M5blRMpJdk6a0t8hMJQDL380oHL/orMlMF
         vzWlZKXsdVhDYopOqajA12+owzlGlocK3+KlUxWsm8UxFS0FardKeWnlx48zaetEpn1A
         pQSKPjt0Lw/oXKv9JCpFsZhxoF6XA3NEW99znrJqmADSM4SiPISqR1Z03kdRZUnWuw0j
         qjWw/lFd2zNo19eBj0aS89/U6LGwPzAdLY52P1BuwDqMk3fwva2XfflxAIKYtVGXA70a
         ziEWhvjjTSgmLqMrrFVU+zpvFQ+uDxGu/3RQVMxIT8g3b3T8IQBaHTBokTgAqn8SE40I
         Rwgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KlaXbw+9nY8Jn0ulLg4LNl2ZfuMqB3PO11eZV/oRUbI=;
        fh=TGF7TVa5Eshw5M6K2XLmjdIMKFhrsPaliuC+tv7wzuY=;
        b=jtxogr6YjUE9jFvSzunBn43HkxEW1mTHDVcn6Acvizc3v30fJHRmtlTz5rg+5EqAgG
         3P/8UGI/Nqs2ZcroGM0kSu/zK3TeBZlS1RzaicwDImrbdX/TdWLkrp1hvfrHcPm5/CKq
         zLvc64PSPyQW8UF5WfTPR+8jnEU6QXTKGIutoDbB9ngh/iY16U4RdFkxltTxrVpsR/MA
         ocgz340UBwyhW/D7R1Bn9ZIcfqHP25Nu3fKsvVSSjom0fZEJtWjtk7QE+qlf7y6ihb0q
         WgNMssRv6NPjs6wm1y73XJN/UfrZKAOTlQ/uc8TbQ0x1VheCNTYGE8maWfn9+pDGuIpS
         cTHQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798831346; x=1799436146; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KlaXbw+9nY8Jn0ulLg4LNl2ZfuMqB3PO11eZV/oRUbI=;
        b=x2Knc8jCSyWU8RzT0mE06JIIeOXW6HEdHF+dfLBgjzk4YRysixO2R9UA3NOcHqCit1
         3ok+s7xlxx4WcLUzWNMyvNtW53LArSh0mApnIXzqT4ToNK0lz5u4QSqmeWOuAWYFfP0Y
         52gdNd6tV3z74lV5yXbAggfHoINAbT1QKHIy4QA8g/LcAxBs3TRfpLohhPVpaHtqg7RY
         rr/M2UleIOE6IGN7p0NMsMSUsxol95cDEouxhvqIY6bJpMMPqihiK1He0BIrnW+9Rmxb
         xeXTZRy+lVFh9AOY2XKwus4t0FNDh7lDcQ8LxovrdnHB9Tknj54ByGl7l8MygCgRQl2W
         n+ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798831346; x=1799436146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KlaXbw+9nY8Jn0ulLg4LNl2ZfuMqB3PO11eZV/oRUbI=;
        b=cfe3cuk5vcf0XxRcAy2gjgDX834lVWjJ4NiAnsXMQh5G/Ezrl9Gik+J92/qkS64/Sn
         w2KjI7OwHVWmUgZcEX/LD1tNg1MyXIjy10viJZA0MQzgdH1ySD2JVNWHEaB08wZPknXZ
         eD9WYXWNv9ZRiygfsqW1YawIhk8Nh40d3oaEKK98nFM8kEb903z5kViizQZCRs2xYV2E
         TwR33ZmvDQJult2qSRhmBmth381vgBahaM3uMIz94Jc2HrnqCOk5kCZajzGvH2aJiR1s
         2EI2r6+wtXWeZ+gFwUK/WR3PXLjDQbrWclZ66UbePMTE60W+Mk/k/XteEYbPUMtGiFnu
         9XSA==
X-Gm-Message-State: AB4q+uHho/Cw18AWeB3EbUDIJgcezI0jlNedL+2i1UXc8oI7bLi1oWk0
	3Frm16EQLeRvQeZIJoqxj5FAMX3s6UdFZeTkQ+/xJHn/BVpusdaCxQ71bxcMO8F8Y79yHkYmOtC
	8jLiTqCLf/ZvEof01USj5dSQ1EN+aEek=
X-Gm-Gg: AZFdTZdpw9W0wLx2h0PUbsPQ5yg4CiamZPIYK2m1AN8yy0N3XNhz72xpnT+y7pxFXjV
	b8cvXIO5m9+JqHMzciFtwSR4A3XXn3OGlmmHnTyuPcjIFtDedSwM3aN8l9VgmvlOtb4ftpdoSiL
	IaBLPcSI4glR7/KgTWCYgFCi256pWyRg2jpkJc8wpxpCbhJ9AOzVmeSPgiTkkS1VV1ZjWlFyk2A
	xxXGG9nVOzcd6DXmmrLxTI90DCAD3TdCXnLdKaDOXB117Qeb3d9zQSpLY4X5H7Ur2PR+0+zPnZx
	myUW5vMUq4OVsJ6e6ALLIkgDTVLwMNs8VeW6y/ZsuvKpfJPkkrNQTs3aAxnGsEi09cPZvzf4O1v
	xWrSsYoAn3a1Hn5TVjz5KbD2orXi2O0NlfNuWS9MNn2qaLXsT/DE3HPFW
X-Received: by 2002:a17:906:99c3:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c59ea811481mr2053364566b.18.1798831345410; Fri, 01 Jan 2027
 11:22:25 -0800 (PST)
MIME-Version: 1.0
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
 <20261228102700.758394-3-yamane07ynct@gmail.com> <DNZN8DOGD0EW.PGEOXSQ84P48@bootlin.com>
In-Reply-To: <DNZN8DOGD0EW.PGEOXSQ84P48@bootlin.com>
From: Daisuke Yamane <yamane07ynct@gmail.com>
Date: Sat, 2 Jan 2027 04:21:48 +0900
X-Gm-Features: Aa3M54oDju2ISU1EaD8w8nq6fIlcFnYCtebX2eviJ2LoL9dzNZD4A0Repw3atcc
Message-ID: <CAHZ3=rruSmdm+osHo18iL29EtjF58=ikO4J5O7rVEQzmiVSPRg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 2/8] classes/insane: add host-libs QA check for
 native and cross
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: openembedded-core@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 19:22:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253916

2027=E5=B9=B41=E6=9C=881=E6=97=A5(=E9=87=91) 17:58 Mathieu Dubois-Briand <m=
athieu.dubois-briand@bootlin.com>:
>
> On Mon Dec 28, 2026 at 11:26 AM CET, Daisuke Yamane via openembedded-core=
 wrote:
> > Native and cross recipes have no do_package_qa, so nothing noticed when=
 a
> > configure script picked up a library from the build host. The binaries =
then
> > fail on another host which reuses the sstate, with errors such as "vers=
ion
> > GLIBC_2.xx not found" that do not point to the cause.
> >
> > Check the libraries that these binaries need when the sysroot is popula=
ted,
> > and warn about those which are neither in the recipe nor in its native
> > sysroot. The C library, libxcrypt and the compiler runtime are allowed,=
 as
> > they come from uninative. A recipe which uses another library of the ho=
st
> > on purpose can add it to QA_HOST_LIBS_ALLOWED.
> >
> > Limitations:
> > - A library can only be reported on a host where it is installed.
> > - Only names are compared, so a library of the host is missed if one wi=
th
> >   the same name is in the sysroot.
> > - Libraries loaded with dlopen() are not checked.
> >
> > [YOCTO #14986]
> >
> > AI-Generated: Uses Claude Code (Claude Opus 5.6)
> > Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
> > ---
>
> Hi Daisuke,
>
> Thanks for your patch.
>
> We can see some warnings during the build:
>
> WARNING: libcxx-native-23.1.8-r0 do_populate_sysroot: QA Issue: libraries=
 from the build host are used, they are neither in the recipe nor in its na=
tive sysroot:
>   libatomic.so.1: needed by /usr/lib/libc++.so.1.0 [host-libs]
>
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/59/builds/5296
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/17/builds/5113
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/3/builds/5322
>
> Should libatomic.so.1 be added to the list of allowed dependencies?

Hi Mathieu,

Thanks for testing this!

I don't think we should allow libatomic.

This series adds a warning for native binaries which are linked with
libraries of the build host, as they can fail when their sstate is reused
on another host. uninative provides the libraries needed for this reuse,
such as the C library and libstdc++. libatomic is not one of them, so I
think it shouldn't be allowed by default.

libgomp is not in uninative either, but I allowed it for rpm-native
(patch 3) because rpm really uses it. On x86-64, libc++ links with
libatomic but doesn't use anything from it.

c8198120da ("gdb: Upgrade 17.2 -> 18.1") fixed the same problem in
gdb-cross by not linking with libatomic. I'll do the same for libcxx-native
in v3, and have checked that the warning is gone.

Your report also made me check the other native recipes, as my first tests
didn't cover all of them. I built the ones for the world target, with more =
-dev
packages installed on the host, and found the same kind of problem in four
more: coreutils, tcl, python3-numpy and cdrtools. I'd liketo send patches f=
or
them as a separate series once this one is merged.

Thanks,
Daisuke

>
> Thanks,
> Mathieu
>
> --
> Mathieu Dubois-Briand, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
>
