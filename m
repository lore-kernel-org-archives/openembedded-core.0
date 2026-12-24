Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6081.1798104776154039166
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 01:32:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=k++TqBqk;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efb90d8790so1725928f8f.0
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 01:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798104774; x=1798709574; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NEEISXDdKMCOR3nNxRLUyYTvYFIJrUrIIiFEUhWirsQ=;
        b=k++TqBqk7kXRKuV1Vu+pFBk8+Uac/3u8d0d7tswBDvqHVUuO9jIKBoFqIsChC66iP4
         eZQbGipnWMFayWBuuJOW0jji5e0ga3pnLGQhme9XuqD0yiTfYfdv9W1Th81ndBc0iMRD
         XJj5yVnqHV6/322C+UUiZIyCnElRTlqZ2g9bxQ3nhu6ikdlWr7fRGJaNozZ/PnNQ6Mug
         tESpAOJkWXGlCf16PjfFgHBxFJzm37axwj/alDL+aoFKpRIyQSU8NmJkcX+bNFl1iMST
         xlviM7JoUGixm9yqRRT3ech1gr/t4gh2e4o6azHcQ8GLzGg6ZMLY+m2GgGjFDLFHabma
         uPxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104774; x=1798709574;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NEEISXDdKMCOR3nNxRLUyYTvYFIJrUrIIiFEUhWirsQ=;
        b=zzalah9SJXdWKxerDo8abbQ+a0xIbRtUMwx8UnTCTF9LyCbRtbZHpCHVQQL2sHtOZz
         vdtm+m2pkE3t624kG/ZHJ7mREW/JNQ9NEyqjH4+lnWVBi+78O5MTLOfL3dPgIe+39KBD
         GN+PCPAQtqSj5Dl++l4ka5tyeiJFW8P3SuBgy6wFdLXFue1bY07Xc8Z5oT/5jIb0ko7F
         i5HFX8WIo9CLHcpG0E2WebU6S/aRE1BSDCkfNsDXt6uFi1CmVVKk5FLvy+b5XbVzYIHd
         kU6j1RcfwPb/l2AYLreH3y3i6E8UAxXzvLILcmojSqhd6XB4U6Y8wK5CwRQ9RG99OGhE
         TNdw==
X-Forwarded-Encrypted: i=1; AL+hErFTAgk7945RdQyi57AM5kPBVIg9gVHrp0AGlboRFcOl+SOUd287PosTkpP8R3/GU+YZVSlGPcz5wdT6QQ4TH+2UGg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFjV/yjaRBPUPJtAu9UywEr4KJAGPgVNsLerFMnEo6gJB25HvlB
	X7+lDIKteCfQU2qoppW5A9+PPcWgZDkShfU5HUigDr9yBPnpAsxAeRPc5+FCXZVieHg=
X-Gm-Gg: AZFdTZc4FowhX0z/GCllDEJmQ7SxC0PEYG3gP51HUJAsJDncCm0/cnKtm0Oh4HmbVaX
	TFvNQEWY3A6TTaTwYr5misSmb6p1EzHhKZWn45MLFnjz33eCag3nbC7UMQEwQcmCjXpYQAfkXYa
	n2I9sBntoAoxXqiT05h5uFsTJMUqb3kXKrtBX9R3WQRnB4o65J9BJ3DZkRPonOPU+iozimvUV8R
	eFslIGkKakmoVyQLeceR/LWOJhWWLgmWAkkMRthSVJIeka3rCBzugsxZgIENBDP05y0NH7yN/qb
	NGh5bhzL7kV/Uf+lK1Prl66gm/LJlB8h2jmQi6hipHusTODO3UT9zaX9LWdUf97argvUK1/zHRS
	hCoiNKNZ9QKrPwv3d2R8kqC2ajIJF4ZeCACh5CYpSy/4+cfPk35bnCDYXcFcy31XeYaK7qOWr+R
	qQxQh+QDM2nx55siVo5XvHanA6QKXPCqNc3R2NnOGDJuKotCdR5fQLVEoC5twQzVG5gJpauaYoU
	Wi/7y3icYYZaPMZCPxyvktk+NDnOotz2Nu0RHGNNil0u3+3JZFSv4tkcxeeJlPG2W9PF/zsFSmt
	SjR5imdqpf9rmKMax++FaSwiaCNg4uMYoXHtP4soYO4EsvG77duNUE0AyDtgLmW3Ix5WOm9Vj/W
	INhoKqsX+Q+hvMoyhAqBD4z+2UdUkZ1A1+Rl3PA==
X-Received: by 2002:a5d:5d09:0:b0:4f1:4e7d:410f with SMTP id ffacd0b85a97d-4f14e7d424dmr4283937f8f.46.1798104774617;
        Thu, 24 Dec 2026 01:32:54 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm20375929f8f.26.2026.12.24.01.32.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:32:54 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 10:32:53 +0100
Message-Id: <DNSUY1K38PXN.1OA16PSID2706@smile.fr>
Subject: Re: [OE-core] [PATCH] sbom-cve-check: adding a _MIRROR variable
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <jan.vermaete@gmail.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261224074842.5374-1-jan.vermaete@gmail.com>
In-Reply-To: <20261224074842.5374-1-jan.vermaete@gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 09:32:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253644

On Thu Dec 24, 2026 at 8:48 AM CET, Jan Vermaete via openembedded-core wrot=
e:
> Introduce CVEPROJECT_MIRROR and FKIECAD_MIRROR variables to allow fetchin=
g
> from alternative sources, sush as company-maintained forks.
>
> Signed-off-by: Jan Vermaete <jan.vermaete@gmail.com>
> ---
>  meta/conf/bitbake.conf                                          | 2 ++
>  .../sbom-cve-check-update-cvelist-native_2026-12-04.bb          | 2 +-
>  .../sbom-cve-check-update-nvd-native_2026.12.04-010015.bb       | 2 +-
>  3 files changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
> index c46e97247c..76f0925afb 100644
> --- a/meta/conf/bitbake.conf
> +++ b/meta/conf/bitbake.conf
> @@ -686,7 +686,9 @@ BBLAYERS_FETCH_DIR ??=3D "${COREBASE}"
> =20
>  APACHE_MIRROR =3D "https://archive.apache.org/dist"
>  CPAN_MIRROR =3D "https://cpan.metacpan.org"
> +CVEPROJECT_MIRROR =3D "git://github.com/CVEProject"
>  DEBIAN_MIRROR =3D "http://deb.debian.org/debian/pool"
> +FKIECAD_MIRROR =3D "git://github.com/fkie-cad"
>  GENTOO_MIRROR =3D "http://distfiles.gentoo.org/distfiles"
>  GNOME_GIT =3D "git://gitlab.gnome.org/GNOME"
>  GNOME_MIRROR =3D "https://download.gnome.org/sources/"
> diff --git a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-c=
velist-native_2026-12-04.bb b/meta/recipes-devtools/sbom-cve-check/sbom-cve=
-check-update-cvelist-native_2026-12-04.bb
> index bd779f2c11..0f67a4a0fa 100644
> --- a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-=
native_2026-12-04.bb
> +++ b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-=
native_2026-12-04.bb
> @@ -3,7 +3,7 @@ LICENSE =3D "MIT"
>  LIC_FILES_CHKSUM =3D "file://${COMMON_LICENSE_DIR}/MIT;md5=3D0835ade698e=
0bcf8506ecda2f7b4f302"
> =20
>  HOMEPAGE =3D "https://github.com/CVEProject/cvelistV5"

Hello,
> -SRC_URI =3D "git://github.com/CVEProject/cvelistV5.git;branch=3Dmain;pro=
tocol=3Dhttps;destsuffix=3D;tag=3D${PV}_baseline"
> +SRC_URI =3D "${CVEPROJCT_MIRROR}/cvelistV5.git;branch=3Dmain;protocol=3D=
https;destsuffix=3D;tag=3D${PV}_baseline"
                      ^ Typo here

>  SBOM_CVE_CHECK_DB_NAME =3D "cvelist"
> =20
>  SRCREV =3D "732d1c71ae1b41606f9c258ccd3c4360c2a01bec"
> diff --git a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-n=
vd-native_2026.12.04-010015.bb b/meta/recipes-devtools/sbom-cve-check/sbom-=
cve-check-update-nvd-native_2026.12.04-010015.bb
> index 6241102b1a..f65772a67a 100644
> --- a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-nati=
ve_2026.12.04-010015.bb
> +++ b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-nati=
ve_2026.12.04-010015.bb
> @@ -3,7 +3,7 @@ LICENSE =3D "cve-tou"
>  LIC_FILES_CHKSUM =3D "file://LICENSES/cve-tou.md;md5=3Dbc5bbf146f01e20ec=
e63d83c8916d8fb"
> =20
>  HOMEPAGE =3D "https://github.com/fkie-cad/nvd-json-data-feeds"
> -SRC_URI =3D "git://github.com/fkie-cad/nvd-json-data-feeds.git;branch=3D=
main;protocol=3Dhttps;destsuffix=3D;tag=3Dv${PV}"
> +SRC_URI =3D "${FKIECAD_MIRROR}/nvd-json-data-feeds.git;branch=3Dmain;pro=
tocol=3Dhttps;destsuffix=3D;tag=3Dv${PV}"
>  SBOM_CVE_CHECK_DB_NAME =3D "nvd-fkie"
> =20
>  SRCREV =3D "60fd80de4e442c92c036e80da80f1ff22d2ee8fb"
--=20
Yoann Congal
Smile ECS

