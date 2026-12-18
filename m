Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14556.1797612307010687332
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 08:45:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=foOwbMAM;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: fabien.thomas@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso1641265f8f.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 08:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797612305; x=1798217105; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6pE+HmjBdIf70hyTYOzDgll9ohWCATUgrZlqd47I13Q=;
        b=foOwbMAMXwPcavWVRMGIMsBJ49A0W8MceyUEfRUkYzOaq9Ih2YCepDh+VYqQgAZl5w
         ooA8Ljqktk7dyWaH0wfLdeZG57SdcvtrxHCzkoGOLHGWg6uxnsIUAmB7HA2Lzki+Uq2J
         BJT6hzvsU3wKBsoNW41GAmwyBNIj1tJab1AJQDz+PltdAsjVd3UhSbhZsVs0wY1ISNt/
         59T1dvZDzZ87vReCeeaaisuVNv9aOMoz57SO00oRQbrnNMK+I2uAgb8Ath9SPPhEjMCW
         vySa5Jam87ft3XtkoeARoMBQa2gFAFJz1bAeVaHuM4cXOM+pjAWm65ndeYvx+gVzNR0W
         UnsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612305; x=1798217105;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6pE+HmjBdIf70hyTYOzDgll9ohWCATUgrZlqd47I13Q=;
        b=JpPXZ5C7aAOp5eEOFDDEFDa1oTv423HSHGqkERwk1iCkeQGs+5JWcRP0xkoe662dgM
         6zYK/eL1TKuMQBnWDkrAZ940QKEIxjJeu1NX3ZX8YbsAHtsw9beScBwFgmgZDXFXPNO7
         c5kNhAUAAkkeEqIE1Xv+M3+GfGgS6V2YwZwa+eTm/LqtatWYORryhPN7FRYej/eipBlL
         pVqUjhIyQNiwyzdxr97S7tNjfHsm2EFYAvTVHlOYgwq5ffTQC9AMo5VYasMKRlbuNNQH
         gh4yF4OzKRgpy2rm2uS/dqaOlosKHqgQ3+/TzNgaNJe477VnqdXRS8uNpPLgNZTSQUBz
         9EPg==
X-Forwarded-Encrypted: i=1; AL+hErH/cAaUQIheArbbiOWu3ULxSYLQEj0wmzCdfV1ipu9+sDkZ3dD1EjzvSyuctOSeZpA9AZdSUhVScABKC+6CY7eHtA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHH41XYrjFuaQAiUFnOmVfIwhK/KWSTpBWCWwGzKKouAZFKy0uV
	armrMHiYZI6iOmdFAfDoq5hQjHjL/pFrLclfR9xmQike7Z6FmVWIDwVqY6rWPUNuavqB4x+YvRP
	+XFWjipQ=
X-Gm-Gg: AZFdTZdxZapOaTjU4VtwDG6lA13ML3Ui1677pYkkEudl2vgtoVU2Z236VZm+HNg53Nm
	b+ddPfqQQXZkvy7JQFH5d4NIap+WYM+SNUCKyvQdSf1drK97WhYKagy1OvIJ3m2Q0v2SetgnQCJ
	rrMAw4OST3jSU97AqZIsszXzmKSEZg6ywcvIgrxgxQZnSImP2RNAtA4Z175MhR0kqqzgjpE4Cjy
	LM63bu0dPfpTvzoW9QqnAH1JzR8/ASiGFtXpSfO+edeUBy5SxZwz32a+d1e82CI383/u7ASiP7O
	zwToKqGL0LT7xhMg1++GOY04OHqYWTZv1c9NvFi4BEPFgsjotmiMNvW299FwOunxy19Fx5pkV8+
	nGLEQotML+saG16FCH0FIDuGSDV6aQ/bpby+H+H0L3NFP1BZjziJb2yr7BNtUKWBoe6o2DX8uEE
	xI+vUnDj7B6DeWabouHnw+FlZV44sbgSV4vdh7ZvzqjZCJF0htJN58lmBdg8AyGnzlKyg6XJ+2u
	4kMtECwlY01dCtBYQYNBhrVSXEwSTij2jTIAISxqnfbvx6ecM56uDBGcHloOME10GX7EXMgABX7
	aJDZojMZR/iiQ0hCUlF9nj415uD54b06sAfj+NphB/sOCLwdqRfa4OgqM4O3PikhB2tULxSR2x7
	D26rpkeBVwfaijQwCW7o1MiRk79U6vnInqtfz+iJquQLah/rtieMYZiYF7ZC00Do5VonNCq47
X-Received: by 2002:a05:6000:2dc7:b0:4e9:afdd:f87 with SMTP id ffacd0b85a97d-4ec1f679864mr10739565f8f.45.1797612305331;
        Fri, 18 Dec 2026 08:45:05 -0800 (PST)
Return-Path: <fabien.thomas@smile.fr>
Received: from localhost ([2a01:e0a:8cc:5b00:2270:efa7:7aaf:bcdc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm20765735f8f.32.2026.12.18.08.45.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:45:05 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 17:45:04 +0100
Message-Id: <DNO0DO3TZ6ZM.225JW9JBRE4MS@smile.fr>
To: <UpStream_IP-JJ@bmwtechworks.in>,
 <openembedded-core@lists.openembedded.org>
Cc: "Jackson James" <Jackson.James@bmwtechworks.in>
Subject: Re: [OE-core] [scarthgap][PATCH] libinput: ignore CVE-2026-35093
 and CVE-2026-35094
From: "Fabien Thomas" <fabien.thomas@smile.fr>
X-Mailer: aerc 0.22.0
References: <20261204082831.1387548-1-UpStream_IP-JJ@bmwtechworks.in>
In-Reply-To: <20261204082831.1387548-1-UpStream_IP-JJ@bmwtechworks.in>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 16:45:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253324

On Fri Dec 4, 2026 at 9:28 AM CET, Jackson James via openembedded-core wrot=
e:
> From: Jackson James <Jackson.James@bmwtechworks.in>
>
> Analysis:
> - Both CVEs affect the libinput Lua plugin code. The vulnerable code
>   was introduced in libinput 1.30.0 and is present only in 1.30.0 to
>   1.30.2 and 1.31.0. [1]
> - The recipe is at version 1.25.0, which does not contain the
>   vulnerable code, so it is not affected.
> - NVD lists CVE-2026-35093 as affecting libinput up to (excluding)
>   1.30.3, and CVE-2026-35094 without any version range. Both wrongly
>   match 1.25.0, which does not contain the vulnerable code.
> - NVD has been notified by email (nvd@nist.gov, cpe_dictionary@nist.gov)
>   to correct the affected version ranges.
> - Hence ignore these CVEs for libinput using cpe-incorrect.
>
> Reference:
> [1] https://lore.freedesktop.org/wayland-devel/ac3BvFsDqg9DGmS5@quokka/
> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-35093
> [3] https://nvd.nist.gov/vuln/detail/CVE-2026-35094
>
> Signed-off-by: Jackson James <Jackson.James@bmwtechworks.in>
> ---
>  meta/recipes-graphics/wayland/libinput_1.25.0.bb | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/meta/recipes-graphics/wayland/libinput_1.25.0.bb b/meta/reci=
pes-graphics/wayland/libinput_1.25.0.bb
> index 1a33d16f3a..348a8a6852 100644
> --- a/meta/recipes-graphics/wayland/libinput_1.25.0.bb
> +++ b/meta/recipes-graphics/wayland/libinput_1.25.0.bb
> @@ -24,6 +24,10 @@ UPSTREAM_CHECK_REGEX =3D "libinput-(?P<pver>\d+\.\d+\.=
(?!9\d+)\d+)"
> =20
>  inherit meson pkgconfig lib_package ptest
> =20
> +# https://lore.freedesktop.org/wayland-devel/ac3BvFsDqg9DGmS5@quokka/
> +CVE_STATUS[CVE-2026-35093] =3D "cpe-incorrect: Vulnerable code was intro=
duced in libinput 1.30.0 and is not present in 1.25.0"
> +CVE_STATUS[CVE-2026-35094] =3D "cpe-incorrect: Vulnerable code was intro=
duced in libinput 1.30.0 and is not present in 1.25.0"
> +
>  # Patch out build directory, otherwise it leaks into ptest binary
>  do_configure:append() {
>      sed -i -e "s,${WORKDIR},,g" config.h

Hi Jackson,

Thanks for the patch. Since your submission, NVD updated the CPE on Dec 10:
both CVEs now list libinput "from 1.30 to 1.30.2 (including)",
so 1.25.0 is no longer matched.

Unless you think it is still necessary, I'll drop this patch to avoid
carrying unneeded code in the stable branch.

Regards,
--=20
Fabien Thomas
Smile ECS

