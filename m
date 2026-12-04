Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8239.1796391174467228228
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:32:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HoICixpN;
 spf=pass (domain: gmail.com, ip: 209.85.208.171, mailfrom: martin.jansa@gmail.com)
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0082525edso3199901fa.1
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 05:32:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796391173; cv=none;
        d=google.com; s=arc-20260327;
        b=EP/V2hsmsvTUQRZ+KJ03WytEWotjTJDZHyNDJ5UVSWdbOE5y4RCAgqd2oIXjDEoiVk
         OmuVdPtRJDHJ+OlUX+rdUgeCkFl3R2m+lsua+yaKuHMGaVofAnBNV3NTPfa87m/plX9P
         w3sDzwK0vxuZcFasyK2PBX/eTo+pYDAL/Z/DJlfhCOedfT5WHobtsGYCqa6K6a+OVFwU
         UNgeThcFw6P0KI1lIZsojmHF7Ck2j6jN1vy3E2dHKLrl8OTm7HfjLqQ7mMdndqF4nUcy
         VPNr7+wI+81FnuwpURalxDiIPF/o7INJU8rzuEOMf4y2px55jNDzeCpEu0akrQk+hxR7
         6Nrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wUrcvjOug3fym0ItJPyOAbSAgRIEj0D4bcuvbcIIWGg=;
        fh=Ab5QchtAs08eZNSFiBl6MfJNprT6k/vVQ8w3IX57Q1U=;
        b=i56OtBKB4EOe44sNNCbFfILpPMmw2D3F1ZNUitu4KeLKe6Y+lmfF7l+xpf5oRE7LNZ
         zsFUY3lajjDbuxq49JYCyysv7ZFxyY8+PkQNswfoVGYfNPhAEW6sQ/ETSBWwcvTCvnwg
         Nh/bkh8QUxH7Vrrg/Z0qjnf4WH6uE0Q9snDBe54zWsIIps0V1am5NQisp7LUfV9VPTaa
         V3pPaiQjtLY/KZwrH499gPVL/aZH322G6fJKpuo3oBoB2zDSdwCgeBbd/hj43izpZiu6
         jPixgL9qVl6393NLl/2qocrX2gfVgvB6gUwbgUjN86rTh3mPEDa/G1xSNvuYdnBpl3R1
         k5sw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391173; x=1796995973; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wUrcvjOug3fym0ItJPyOAbSAgRIEj0D4bcuvbcIIWGg=;
        b=HoICixpNaM7Bj3gjEejstYdDIQdz9g1/S9/3TYV4EKquGuDJuzA+XYA8QLgdgQmEId
         9A3QJBWoU+k+o3dmWc8rKzUNtdZ5b6xSdraOqumA9PUkSBmCFBQg4RNoCWOHRUdzvI0T
         GbOAghzezhFFAqA3pA0+Wd4Lt78i/XZ4NyoBx7dwWlZpcLxl85VNLjQOyovigNriLtFS
         OQBdfaTLhGW3H724dyk0VJzABSbfOo68ziew9+NVcO054SaYZYrXPvB5fVL9XwKv/Zyv
         F0KKPjobE1thNLAKRWxPP73b/UNayY5GRYXEWe5R/deBBTD6+5E77iZV7W0ANeLT3Km2
         IsSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391173; x=1796995973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wUrcvjOug3fym0ItJPyOAbSAgRIEj0D4bcuvbcIIWGg=;
        b=coeh0O2kJx0fi0I5VoJpgXcoiGC32SwM7ufwCH+RN4DVAU2ulR2wJIltRbNMITY9Et
         cV/uz4WprG6njjM0A/FL6QSElns9INTgEDGxFF6KZL34PaptkbknflReSSqNJZIN8JIp
         Xlrw6JfctsmAfIfAX/w3sMbI3TSXiPO6U8GO4ZwzgMvV4Tuo8+kMNUdkZ0hfIlo1FCQi
         TSBFTt6V1vfHamySZKzBdZK5cF5p7EDNFNrCL8baSmTILN/boqOxeI+FNYcn2NSHeIzH
         GDGU3tbosQV01/zXPdALvAEqwFiNfGgGt/1lVFESblMyKiCEL6pugHP/Otv47IZH/Rrv
         c1+Q==
X-Gm-Message-State: APuU4Z+68QreHggKDFR1Bm/elPaM04YIEr6fxo15LAAE6T2WVnE8+3nn
	c7sxphbf2p959RUIslVaHDRVZKAs56TUKgCPZ49kNRZyTB3LAQstPcuy08eNbRjvNyoXq179TBJ
	74HT2R4Ts0BEDkThTZzBJgp/gzfybFAc=
X-Gm-Gg: AZFdTZdri6eCnD//GHZO5NZ4s593qhLrpqDY5klPKFA8Y1l6XBTL5kJQnUq86yUEhcU
	ZOuvVLMHh3LF/uxdedsqct/yhs+iJfey0847V7bxxJxi12Mmmd4BdJiZLUi4fZ1tPogLa2rcUP9
	7x9Ki7OBlYDFX4JQa/G9kK/bPgqHgha/Utyo7eRH/nmXheHePNIZgxV9DQISESd3LBehPyzpN+A
	i2Fr7SVK/V/o9ZcMITAcR3Q+abcvD0y6Y7KaNgEO63pOQZMl3PqPctwHgCzw9tDbZyKMon7QBUO
	dGQOxK8lJz2kP0oTM3jDB/J0L/Z0hpTz6SsyWRvg9XyXbvV2Y6bwmhM33zTgQmj8CzbGFNlSeHj
	oBzjnUNXbyg5m8H3U7QAMGWozj56h5KDlu/+U02I/PQGzvrkRoAdCb1lzC8CFma74q+Z7p+y3yD
	3HUFcUlq7GYevjeo4aMg==
X-Received: by 2002:a05:6512:3041:b0:5bf:bd7e:197a with SMTP id
 2adb3069b0e04-5c386165481mr508278e87.16.1796391172389; Fri, 04 Dec 2026
 05:32:52 -0800 (PST)
MIME-Version: 1.0
References: <20261204125546.3472805-1-ross.burton@arm.com> <20261204125546.3472805-2-ross.burton@arm.com>
In-Reply-To: <20261204125546.3472805-2-ross.burton@arm.com>
From: Martin Jansa <martin.jansa@gmail.com>
Date: Fri, 4 Dec 2026 14:32:40 +0100
X-Gm-Features: Aa3M54oVY88gtaI3gSniTepV1-CnajDNpUY8yIVREcaWNA2IZ-iBXuuAuEZrAAQ
Message-ID: <CA+chaQftF1D5iN6ao=g2xu2o01M1pSqs-9ZtszV5q_3obF+n4Q@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 2/4] pipewire: consolidate install task
To: ross.burton@arm.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:33:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251983

if ! ${@bb.utils.contains('PACKAGECONFIG', 'pipewire-jack', 'truw',
'false', d)}; then

truw is also false :).

On Fri, Dec 4, 2026 at 1:55=E2=80=AFPM Ross Burton via openembedded-core
<ross.burton=3Darm.com@lists.openembedded.org> wrote:
>
> The recipe had grown a do_install:append, do_install:append:class-target,
> and a do_install:postfunc over time.
>
> These can be consolidated into a single do_install, with relative symlink=
s
> created to avoid absolute paths in the native build.
>
> Signed-off-by: Ross Burton <ross.burton@arm.com>
> ---
>  .../pipewire/pipewire_1.6.11.bb               | 22 +++++++------------
>  1 file changed, 8 insertions(+), 14 deletions(-)
>
> diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb b/meta/r=
ecipes-multimedia/pipewire/pipewire_1.6.11.bb
> index c0aa4250c6e..3183ea338a1 100644
> --- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
> +++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
> @@ -155,29 +155,29 @@ PACKAGESPLITFUNCS:append =3D " set_dynamic_metapkg_=
rdepends "
>  SPA_SUBDIR =3D "spa-0.2"
>  PW_MODULE_SUBDIR =3D "pipewire-0.3"
>
> -remove_unused_installed_files() {
> +do_install:append() {
> +    if ls ${D}${datadir}/doc/pipewire/html/dir_*html; then
> +        sed -i "s,${WORKDIR},,g" ${D}${datadir}/doc/pipewire/html/dir_*h=
tml
> +    fi
> +
>      # jack.conf is used by pipewire-jack (not the JACK SPA plugin).
>      # Remove it if pipewire-jack is not built to avoid creating the
>      # pipewire-jack package.
> -    if ${@bb.utils.contains('PACKAGECONFIG', 'pipewire-jack', 'false', '=
true', d)}; then
> +    if ! ${@bb.utils.contains('PACKAGECONFIG', 'pipewire-jack', 'truw', =
'false', d)}; then
>          rm -f "${D}${datadir}/pipewire/jack.conf"
>      fi
>
>      # minimal.conf is an example of how to minimally configure the
>      # daemon and is not meant to be used for production.
>      rm -f "${D}${datadir}/pipewire/minimal.conf"
> -}
>
> -do_install:append:class-target() {
>      # The pipewire-alsa plugin needs the following files in /etc/alsa/co=
nf.d/ to
>      # be picked up by alsa.
>      install -d ${D}${sysconfdir}/alsa/conf.d
> -    ln -sf ${datadir}/alsa/alsa.conf.d/50-pipewire.conf ${D}${sysconfdir=
}/alsa/conf.d/50-pipewire.conf
> -    ln -sf ${datadir}/alsa/alsa.conf.d/99-pipewire-default.conf ${D}${sy=
sconfdir}/alsa/conf.d/99-pipewire-default.conf
> +    ln -rsf ${datadir}/alsa/alsa.conf.d/50-pipewire.conf ${D}${sysconfdi=
r}/alsa/conf.d/50-pipewire.conf
> +    ln -rsf ${datadir}/alsa/alsa.conf.d/99-pipewire-default.conf ${D}${s=
ysconfdir}/alsa/conf.d/99-pipewire-default.conf
>  }
>
> -do_install[postfuncs] +=3D "remove_unused_installed_files"
> -
>  python split_dynamic_packages () {
>      # Create packages for each SPA plugin. These plugins are located
>      # in individual subdirectories, so a recursive search is needed.
> @@ -414,9 +414,3 @@ FILES:gstreamer1.0-pipewire =3D " \
>  "
>
>  BBCLASSEXTEND =3D "native nativesdk"
> -
> -do_install:append() {
> -  if ls ${D}${datadir}/doc/pipewire/html/dir_*html; then
> -    sed -i "s,${WORKDIR},,g" ${D}${datadir}/doc/pipewire/html/dir_*html
> -  fi
> -}
> --
> 2.43.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251965): https://lists.openembedded.org/g/openembedde=
d-core/message/251965
> Mute This Topic: https://lists.openembedded.org/mt/122590117/3617156
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [ma=
rtin.jansa@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
