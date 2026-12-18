Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10470.1797600317442595105
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:25:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=kglWlDyx;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso16620635e9.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 05:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797600316; x=1798205116; darn=lists.openembedded.org;
        h=in-reply-to:references:subject:to:cc:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7e4NY/gECfNuByAkF1uINGIMP5enFf5+A786mFDfpgo=;
        b=kglWlDyxIEaEs3OIr/Zs3hNZTcfLVXPTJqKt+KLghYoWSFTMgBwKY99fj0W3gaufPb
         z8yAu7PZ/0Amz8j2wxQfneQrO7ctK7dATLJLKyOiG+WP9Gyqx9BjeXEMeMAvc0RZqoZg
         baFUXFuQNTYzSzA/gD+qJJ+5S8CY/Y+sB5kAhEc0YjpQ+valNUKKQKFb+DvQzUsX4rhc
         geQ4Uo0jlR2Jb/jY44pOYqXuj1FgN3ozntu/4rfFC4qbhA0wivf9qRsZdr8H9jcn6Dua
         N5DOGdC9cOn/tXDBqAYDMOCflumahREO0c+R1GjRkJaAhey47dt81k0Pf4IfiUZjrKFj
         UgPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600316; x=1798205116;
        h=in-reply-to:references:subject:to:cc:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7e4NY/gECfNuByAkF1uINGIMP5enFf5+A786mFDfpgo=;
        b=CaoFSAzoQlYmBdlTh4hOktVv8BDZOHCGCOkygO2+NkF8CTz9OqYnCf0bETTzfoNnHE
         RGD/P1VKsD0+qEx9aych54GVJT128pxCnGQM3adZiA4y4miqB/ACC0IslFddQgIyrg5o
         B3QkEfC7bRLhhuPG/CRZkr8FFlCReaVrb46b/4gKOa5VUAtcZVFOV/hvnq9GXJN9GUam
         WqE9gUq2SubWVy2mgYmb/zrz4B18nTGYarPWrhm0YhEj7OeruSlwaJMhi6yT59aN4Wil
         WG3mfqclHCG+lf4e/75z+oyvbm8kE+4QMM/R0bij6l5nlpm9wM6pCubbeNL9jBB0KPKM
         lJnw==
X-Forwarded-Encrypted: i=1; AL+hErFnQMNyoT702iYDqDaIUm8dQGZ7YW2Hy4xssiWXDbiyJuuOwLJbfB+NP+q86fAXOvLT2UlKojf7iBHPpfyl600vMQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHxNzE/+KMTSEBbM/ek8T6JRs1mV8/bxTnejcqfD2Ar1coTFN06
	QesFLE/CIgurCiJywlxtUy8yXitC4OvBsXHoIzwQSMt5ysz9jivgneAhVMK5yh81p5c=
X-Gm-Gg: AZFdTZcB/t7z/1QmJhtUGK0eO8uDMSmJVwpGytnUKeMl05K4BtOOkgLC9gt/TXThkzc
	8hwR8TKYnQMplIPYVyg9MyUY3dximnR6J0GZ8jIyAb5PBuhoLBwM9U4IAMtoYxUAsvdoOXJI1t8
	5c6g+2nKcL5yBTZwEcec0cOuev7xx+1AvBzTN7mi1KNC3Usibj5iXVyTa4225mJTMz7/v8UG+z3
	ym0npeNmczgIg5enqs/Iorz7nl1nsTIpdVEn9JyzoHEp/Wowvifx14LX7CBUUzCI9Zj9pKOglSx
	b18HtRAFZ4Bo4p0wmT2KggeedGvHza3yseyQTtkAFGoaBqZoSxbHYzcXvfoLpOINBV8SIpyOODv
	U9+FQX01f993GWVCIKCc5LH4dnH3rSLIeHv7IEXqDcBvMjX+yGYnhnHXy6F3acbQKDV7UlCzCng
	lO9ut4jmaOT9nCGnhZ1pTF92Nw78ig1dXAEmvtT2Ovkn67bMjJ5fKlr0bkhGbM7f8VZMSz9nAQj
	oONI6390UJV9cWr/D2ZQogOxo5ih5/UiCFP3AebcNkWI86cd/4WwbaYhVudN2J5MCmSD4wwjuBP
	jP8vcADQU3WfRWIgK2jOJ33Ga+20cXXD1DGhyGu2aW3xoC5epDDzWAFQ0yEtTXOKOoNR6ICSpVa
	6PGdCP3mtCIZ4NN++I3J/v6zJ9LYf4669OEcEtQ==
X-Received: by 2002:a05:600c:4e90:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bd9e0b405fmr94617335e9.6.1797600315768;
        Fri, 18 Dec 2026 05:25:15 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm9410979f8f.1.2026.12.18.05.25.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:15 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 14:25:14 +0100
Message-Id: <DNNW4OB5MUCQ.2G5LZAX7LSHIS@smile.fr>
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <thomas.petazzoni@bootlin.com>, <fabien.thomas@smile.fr>
To: =?utf-8?b?Sm/Do28gTWFyY29zIENvc3RhIChTY2huZWlkZXIgRWxlY3RyaWMp?=
 <joaomarcos.costa@bootlin.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [PATCH 1/3] busybox: fix CVE-2026-38752
X-Mailer: aerc 0.20.0
References: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
 <20261217164313.2858659-2-joaomarcos.costa@bootlin.com>
In-Reply-To: <20261217164313.2858659-2-joaomarcos.costa@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 13:25:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253301

On Thu Dec 17, 2026 at 5:43 PM CET, Jo=C3=A3o Marcos Costa (Schneider Elect=
ric) wrote:
> A patch [1] to fix this vulnerability, marked as High [2], was submitted =
to
> Busybox's mailing list, but not yet merged.
>
> See 'Notes' section in Debian's Security Tracker [3].
>
> Backport the fix to busybox 1.38.0, and mark it as 'Submitted'.
>
> [1] https://lists.busybox.net/pipermail/busybox/2026-June/092351.html
> [2] https://nvd.nist.gov/vuln/detail/cve-2026-38752
> [3] https://security-tracker.debian.org/tracker/CVE-2026-38752
>
> Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
> ---
>  .../busybox/busybox/CVE-2026-38752.patch      | 85 +++++++++++++++++++
>  meta/recipes-core/busybox/busybox_1.38.0.bb   |  1 +
>  2 files changed, 86 insertions(+)
>  create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.patc=
h

Patch does match the submitted patch referenced by Debian and looks sane.
Also, Redhat did apply it:
https://gitlab.com/redhat/hummingbird/rpms/-/blob/main/rpms/busybox/busybox=
-1.37.0-CVE-2026-38752-awk-evaluate-recursion-limit.patch

Reviewed-by: Yoann Congal <yoann.congal@smile.fr>

Regards,
--=20
Yoann Congal
Smile ECS

