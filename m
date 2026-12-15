Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.96883.1797329399358430628
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 02:09:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=gf9Qz2r6;
 spf=pass (domain: smile.fr, ip: 209.85.221.41, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so350582f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 02:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797329398; x=1797934198; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=On1c6m9T6tw//GLHkQBv3iMtdD7nH8WhJPjzNQ0f+dM=;
        b=gf9Qz2r6s0cf3PS3L9f3Kc0vDnZr/AEUb13qEvVF0GhtVa2Y89rGeNdBZNpYRGhYGx
         HbYdXSg8EH7Jkl0vpMiitAdfMc+/X9dA103tRR74k9XxlB0CDxBm4LKeKcgDkHdiH1YO
         CHiv6mXi8kV/JVhxbkmkDE2vJz1OFBDbvLHXiQEdgfA69ZH6Go7nzczrl2ritZJaA5Z8
         kjurXOwes/gk7d3JTSeEGHtHN857qIMgfSAH8fhaD7gpAbBf0oammo4XQd4tsxPMikoU
         7Rmjqd8sThe64tQMTXfrVonaVuaZigbvyGKZxANfJ5p6zb8g0m0NHkEWaIV3PksNAK4K
         jr3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329398; x=1797934198;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=On1c6m9T6tw//GLHkQBv3iMtdD7nH8WhJPjzNQ0f+dM=;
        b=ahXh1kritECC8CqFDy1/RjZXlpi2BzARYlFwvFa3QjHYHJfCCFlysXPg5ZTtKtAcff
         n9Nvp4/0k3CvQFeRMme8NWSvlVfwRF5655nmLZZDDjVLwWZ5hd1vNUcDmjyawfsTM3ZB
         l7GEtPMARnDW7JPZGQr1E6YurfvUUbv3C4FAALDMZf/KagUGhC1XdckYuwXkdrBdMdod
         Qm4VXXWmyci0oxsXYXbqDx6j1fy48LxCdstIcMuGDtGOfJvHfjNnaShXHcXMXEDPyuDr
         l5KntBFwtxfxmW5TlloDKDmn6Y/vQrCnolPt0+UbifMbfT9kTYm1MQ8ZQ6RPj5T3jbUp
         tesA==
X-Forwarded-Encrypted: i=1; AL+hErFSaXGbleLbvGB/97Tvr/XqGvTPjy8m26VZbP0Wsn0B2P84ILoz+FS4XD2A7tDtbli9McdtObk1u+bDjxwU798IXw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEziQ9rnu32O0TGIJLJt9McDmdrqqTzlNlfJtaqtFyOPVAnzPuO
	N9kLXTqRkvPrgtPpG1NJmja9ADr3tQnZArnhUipWqWx9p8St+NBEC82ADLUCSWRlUek=
X-Gm-Gg: AZFdTZcKXRWL/1M22B8Q0zlNvvHwgTdt9DhOeTYiKOYvfGDLvLaEz2jte15awkT4WoL
	R8l2V0Qw+BMBKBK64Zjwq6GQ2ohbuoTn3PZsdwHL5cvAaVe3rJvpYsqxSJCxalvVjp6wtZsqGjy
	5/a9M5i8P/R23kpwg3tKxWN5J6jYMd+V8pWqpLQWvUvO8OeNQKaFUvhtS3sykGdSCCIiSHqr0vg
	34LqM57b9zFTI82PibE4GXA34Rbfc2ienocBPmca1Q/iCZ0GDxCzidrDqbwlUU3TbvdeR0GpFDx
	bmS65GaCYX9CQ/BbAolNFFXCYGYi3BpsAudBSVzArbtAxEnP3jS2oFRaJWiKDqXzDY6HNRsR4a8
	mmmAPDpxhHOrQXt++Y3ugXnAiZgvFcfe6tiEXvf3nhwXCUD4mYjCyiKKOsO2ww1IhRtrypHZpFc
	0N5QtbigQNHjDmm0MHjDEoD1Md6vmCo539lqNaXPDRAMpVmDLWb5H+quxIs9cu2fMTGSPqBZhF/
	Oll11WBDUj+DskYhjNqFYNrGSPEx7aPtKMn3LCLopAwFbqAFM3b7x2TB2rb3swa2DAgclR5++f1
	TtA2gE25DkAG54HcSPiCo+XKG0cfnK8dyoVn3ScByYtw6yngJMGWGZ/R+GWKH1XM9TK3PEYZ7U9
	q8to+0qURy9x5esaSFErVAynYeJtb4Ttuus2IUsy+8xN3Jx8=
X-Received: by 2002:a05:6000:2482:b0:4b4:510c:519e with SMTP id ffacd0b85a97d-4e55823f432mr15027469f8f.27.1797329397582;
        Tue, 15 Dec 2026 02:09:57 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69f4sm2648094f8f.34.2026.12.15.02.09.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:09:57 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 11:09:56 +0100
Message-Id: <DNL83HZQGI3N.KF6UJFPKYCL8@smile.fr>
Subject: Re: [OE-core][scarthgap][PATCH] apt: upgrade 2.6.1 -> 2.6.2
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <braychur@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.17.0
References: <20261126052452.2573514-1-braychur@cisco.com>
In-Reply-To: <20261126052452.2573514-1-braychur@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:10:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252872

Hi Bansi,

On Thu Nov 26, 2026 at 6:24 AM CET, Bansi Raychura via openembedded-core wr=
ote:
> Upgrade to the upstream 2.6.2 security release to fix
> CVE-2026-109518 [2]. The fix opens HTTP, rred and compressed store
> output files exclusively so existing hardlinks cannot bypass download
> verification. Resumed HTTP downloads preserve their partial data in a
> new destination inode [1].
>
> This release also includes out-of-bounds access hardening, a download
> memory exhaustion fix and a test suite reliability improvement.
> Fetch the release from the Debian security archive, where 2.6.2 is
> published, and update its SHA256 checksum. Existing recipe patches
> remain applicable without modification.
>
> [1] https://salsa.debian.org/apt-team/apt/-/commit/81cacd2aeb7380a751e786=
ff3a83eef8e2d05adb
> [2] https://security-tracker.debian.org/tracker/CVE-2026-109518
>
> Signed-off-by: Bansi Raychura <braychur@cisco.com>
> ---
>  meta/recipes-devtools/apt/{apt_2.6.1.bb =3D> apt_2.6.2.bb} | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>  rename meta/recipes-devtools/apt/{apt_2.6.1.bb =3D> apt_2.6.2.bb} (93%)
>
> diff --git a/meta/recipes-devtools/apt/apt_2.6.1.bb b/meta/recipes-devtoo=
ls/apt/apt_2.6.2.bb
> similarity index 93%
> rename from meta/recipes-devtools/apt/apt_2.6.1.bb
> rename to meta/recipes-devtools/apt/apt_2.6.2.bb
> index 8b48de3498..eb0d648748 100644
> --- a/meta/recipes-devtools/apt/apt_2.6.1.bb
> +++ b/meta/recipes-devtools/apt/apt_2.6.2.bb
> @@ -5,7 +5,7 @@ LICENSE =3D "GPL-2.0-or-later"
>  SECTION =3D "base"
> =20
>  # Triehash script taken from https://github.com/julian-klode/triehash
> -SRC_URI =3D "${DEBIAN_MIRROR}/main/a/apt/${BPN}_${PV}.tar.xz \
> +SRC_URI =3D "https://security.debian.org/debian-security/pool/updates/ma=
in/a/apt/${BPN}_${PV}.tar.xz \
                      ^
Could you maybe point to a snapshot URL instead (from snapshot.debian.org)?
This specific one will be dropped if another point release is issued and it=
 would then break.

>             file://triehash \
>             file://0001-Disable-documentation-directory-altogether.patch =
\
>             file://0001-Fix-musl-build.patch \
> @@ -27,11 +27,11 @@ SRC_URI:append:class-nativesdk =3D " \
>             file://0001-Revert-always-run-dpkg-configure-a-at-the-end-of-=
our.patch \
>             "
> =20
> -SRC_URI[sha256sum] =3D "86b888c901fa2e78f1bf52a2aaa2f400ff82a472b94ff0ac=
6631939ee68fa6fd"
> +SRC_URI[sha256sum] =3D "12c38c9b2b8159bc1780eb17acff0adf6d6b2dff3d560f55=
7b9ad9f60b3cc63f"
>  LIC_FILES_CHKSUM =3D "file://COPYING.GPL;md5=3Db234ee4d69f5fce4486a80fda=
f4a4263"
> =20
> -# the package is taken from snapshots.debian.org; that source is static =
and goes stale
> -# so we check the latest upstream from a directory that does get updated
> +# Fetch this release from the Debian security archive.
> +# Use the regular Debian mirror to check for newer versions.
>  UPSTREAM_CHECK_URI =3D "${DEBIAN_MIRROR}/main/a/apt/"
>  # apt seems to follow a peculiar version policy, where every *other* eve=
n version
>  # is considered stable, e.g. 1.0, 1.4, 1.8, 2.2, 2.6, etc. As there is n=
o way

Many thanks,
--=20
Bastien Jauny
Smile

