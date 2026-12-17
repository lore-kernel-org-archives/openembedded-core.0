Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17593.1797502008260850746
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:06:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=lMwUlIIV;
 spf=pass (domain: sifive.com, ip: 209.85.217.46, mailfrom: nylon.chen@sifive.com)
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2d1b4a83aso110624137.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 02:06:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797502007; cv=none;
        d=google.com; s=arc-20260327;
        b=F+HBhvUpoHZZAgKIPoBB06K8CafUyCOjx/docWjVL5CvwIzSl//fxrypWrtDsWEZx8
         Ywk+zcyE7r2hn/TQzKdTnfDDKhEkSImP+Lb/DzkN+KJ2uS2SZTffxsnVLI+FkoFDAztn
         mQybcjwGuXR3l04sX+KQRZgHWePX5Bg55DoFK89Z3rwXDfaban+263le+sVS4D4EHG6w
         oDeuaul83JMeIPqOTI+AKhMa7CEK09PYNDCNuPW83/FgU4gn9Cipra3eTmQLbDK+tyYb
         s6FPDjfhqBKhOF9l+3OJdtURyThH2tFMXsbLHPgzlQuUoeZB7vCXpRsMcQayuQ1h4Qdd
         2NHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=oGiEQFOnsS6tLrUX4HH35mbfwbaX4q+nCyJdeUjhv38=;
        fh=f5uKFMoxeGYch/9EGWpb2kCHX5gszXBgmZjVwLkhbd0=;
        b=R0ARdePgW9VJZWmiIFWU/UMCSy5NU1ccn3C4HP8QrsyG4koDL2gGa177KzTcuubDDM
         1lhBJWfGmXPm4FXzRnpSewNpM6KZWkEymsxpr1pFrX2Wz7FIdpuxNX+HzlZb2NJZDRn0
         5u+cPjWBsJ+SZQ3+edj6A7hb8z+hTsAILsLEfpWVGzUpWwZwp2Wl6bM2BD26m15aYI3u
         7tr/rNeRDRbdNwUM/G3P6r5UEV6Z0NRiWszM53EofXEUhaN9e1pNT+f0Cn0rVsOSzjnx
         qn+qmguzTzd3864i5cSe6vODn7B9jeF5A2N+JhaQ5N2ajIyEfgxS168NOkTLcdTcUUIh
         scXA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797502007; x=1798106807; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oGiEQFOnsS6tLrUX4HH35mbfwbaX4q+nCyJdeUjhv38=;
        b=lMwUlIIVbe9Haj59DWwMIo9VPg7Mw6n8U+cU862jmqvlkfEVmNiaLSn3//5HyxIunQ
         Wlib9iF8FpMdBd9CvlPe7EhcYHcxmJxzE0cWLWTvZS70qQyIKf4HB60m3As2uI5kYXJv
         JAfwjR5D+xpZtCTiFz6mcFLWpojx4ZW+TVj6F28kcnrG6tgIzTAjiE9mw40/GxbsoBfa
         ZmSQ85AX1ObUauQsc/wIKzvjQX2lcNkm/XtXhwmrBnptMxIRrWJxyjY6IcNqAHFBzPT6
         yzKwjqHYgOCIXCZHAquIdBdKJN/Y8hVhs4XK/ZP9wN1HCnLvNFzhYAggJ2msYMegJpvR
         JL5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502007; x=1798106807;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oGiEQFOnsS6tLrUX4HH35mbfwbaX4q+nCyJdeUjhv38=;
        b=y8v7dvspXqaxu8ojlg/q1UGeExQc2qhxp5FKB+t43uyjl7kCiqBOSPiy7czxE3hqbi
         aM32U3MXmc1Vf2OybXZRtn9GqYj+FPu0QZDe6RwKxHeoodYffhMd61lBcYJSZTx9p11Z
         q5Bh+N2Iq1SQXfuDfhCASOfOWHz9+pp173M86w4Xj9Gagn2qvOWeLGhgT5sirVmOSr24
         MfNO2JiNWrQgXBU1WN6eZkYAWvXBAAU8smiu1lzcTtcq0Lhs63WoqNr9JnVhuv3jOG3A
         U8f4Xi2lG/jvk+pEHydkQlP2U7YPyoRJ7IzhWe8e+bl6MFJHPHrRAClYvE+e4AzPgfpM
         ucBw==
X-Gm-Message-State: AB4q+uFkx5MSx6kgFExpA2ZfBv72jypMWtOYHmlIOgJ+PHTYfcewDOiZ
	/w7nOIg8ftrmwdRcftmEnwsdkv9I5ct64ZPngQt6IHcoU0x1lhFmSKAX2pdEIKkZ+m9Tfi0GHJb
	67bFpwgm8odmklNXQyLRjv9/j3YDT0ZVuRkrdU660VZ2bG6LM0FFDVWVaOFnE
X-Gm-Gg: AZFdTZdcffxQvJ3+rWmsnr0iPivvJglkeXxf85NpNNBPTWQ/EPJU/P5AcYV5NkyE45T
	WOXsvrqXeRmQDn3JDgyGGX0OQ6dgJ0+K1EastLKPT/vdJBsJHzmR5sghWSA5w6M/VQ6A7krnLrx
	r93F/2EdlawmGmKrJ0SXLFjrQUq6LPFZGkVHfbCPwrhWD+daFNC/m2HC35EMZyZU1eXzE9OShrM
	kukxT/k1luONiJWYesdJrA5x5cZkE6w2N9pUiErSk/wLq9diivOQg7AgTYo1zHOJS8d/WL92fnc
	eN8m7LbQf/9gfcHWCqWCp/0lVCSb5/4I/C9Uxjd0wfKxP36qTiQYtHMu/Gn4R+ziplV6xgRVPNj
	290jXhLRmYXajJZamtAapRu4wDJXRbpb/oXqA3TXvaiXK1vFuH3cOzdsUinbT
X-Received: by 2002:a05:6102:808e:b0:7b5:4700:3a6a with SMTP id
 ada2fe7eead31-7dd6c1ea16amr309166137.26.1797502007246; Thu, 17 Dec 2026
 02:06:47 -0800 (PST)
MIME-Version: 1.0
From: "Nylon Chen" <nylon.chen@sifive.com>
Date: Thu, 17 Dec 2026 18:06:34 +0800
X-Gm-Features: Aa3M54pFHJEHbwlA-rgjR-dnrDHrLnXujyCTTqheRp8kfznnBQgtEJ0kJwMhjaM
Message-ID: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
Subject: [RFC] edk2-firmware: generic EDK2 UEFI firmware support in oe-core
To: openembedded-core@lists.openembedded.org
Cc: Zong Li <zong.li@sifive.com>, Greentime Hu <greentime.hu@sifive.com>, 
	meta-arm@lists.yoctoproject.org, 
	Michelangelo De Simone <michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>, 
	ross.burton@arm.com, Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Content-Type: text/plain; charset="UTF-8"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:23:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253178

Hi everyone,

Following Thomas Perrot's RFC about moving OP-TEE support from
meta-arm to oe-core [1], I would like to open a discussion about
whether oe-core should provide generic EDK2 firmware support. This is
a discussion-only RFC: no patch or code change is attached. The goal
is to align on scope and layer ownership before preparing any patch
series.

MOTIVATION

EDK2 is a cross-architecture UEFI implementation, and upstream
supports RISC-V alongside Arm and x86. For example, upstream EDK2
includes a RISC-V QEMU virt platform [2], with additional platform
support available in edk2-platforms [3].

The generic non-x86 EDK2 recipe setup we use today is in meta-arm.
Non-Arm BSPs that need EDK2 UEFI may depend on meta-arm or maintain a
copy of the recipe, duplicating work and risking drift. The OP-TEE
discussion also raised whether RISC-V machines can use common recipes
or need vendor-specific branches. Our initial QEMU RISC-V and Arm virt
work suggests a shared upstream EDK2 baseline is viable.

WHAT WE HAVE VERIFIED SO FAR

Initial QEMU checks using an edk2-stable202611 baseline reached the
UEFI Shell on qemuarm64 and qemuriscv64. Using existing EFI-stub
kernels and a temporary test ESP, both targets also reached the Linux
7.2.15-yocto-standard kernel banner.

This demonstrates the basic UEFI-to-kernel handoff for both targets.
It is not a claim that the default oe-core WIC output already provides
this boot path or that full image/userspace integration is complete.

DISCUSSION DIRECTION

One possible direction is for oe-core to provide a generic EDK2
firmware recipe for upstream-supported platforms, while board-specific
integration and boot-media configuration remain with the relevant
machine or image layers. This is a direction for discussion, not a
code proposal.

QUESTIONS FOR DISCUSSION





Would a generic EDK2 firmware recipe in oe-core be useful for QEMU and
other upstream-supported platforms?



What should the boundary be between oe-core and meta-arm/meta-arm-bsp,
and how should any overlapping recipe or append usage be coordinated?



How should the generic recipe's host-side BaseTools and ongoing
maintenance be owned alongside the existing OVMF and meta-arm
implementations?



Should this RFC scope be limited to firmware artifacts, with ESP/WIC
and board-level boot integration handled separately?

Feedback from oe-core, meta-arm, and RISC-V maintainers would be very
welcome. Once we align on the scope and ownership, I would be happy to
help prepare a follow-up patch series.

Best regards,
Nylon Chen
SiFive

[1] https://lists.yoctoproject.org/g/yocto/message/66178
    (archive: https://ratatoskr.run/yocto/2026/01/16374933/t)
[2] https://github.com/tianocore/edk2/blob/master/OvmfPkg/RiscVVirt/README.md
[3] https://github.com/tianocore/edk2-platforms
