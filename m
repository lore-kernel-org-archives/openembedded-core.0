Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1399.1796415770505106267
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 12:22:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=j+bPYI5g;
 spf=pass (domain: gmail.com, ip: 209.85.219.41, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921365696d9so10190136d6.1
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 12:22:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796415769; cv=none;
        d=google.com; s=arc-20260327;
        b=mj429MGjU32p2E/eW2QVp/5cXg9TTE8qIbpqXugd7DE3wlt1ES90lL4+FI24qKGUiD
         aSOQUVMRjLL4FPzW0JqdkM+ff5iyxzjK8E0UXlwXZDnlY2piZNJ1G4m1bbQV/2hmGTLJ
         XODdhBZmUU4QU4sF58aB9Gwdt7lZzfg67/TtRb/VAYH2D3X18v300M9hFc84R/mLX9pN
         1Nwp1vrW9bCpdiWw6sRMpR1bxzo8dkSxIsWJWxqiOq3Nvx/L9rABvXtWBeo0/nco4azV
         byb2DZMNG5Qcq3lrDfCOMGxtiY8f9jyYskUbvBR8sqd6Vngu8JMExSlFtQ9FH5b/d0ZQ
         68og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Za16ncdOqvELuFEOhvpupZIgwors92vW0TifyEBIqMk=;
        fh=Q3vCg+qOEft/coXWjWjk15wKV+ToilURd2bhe5adVGk=;
        b=CqMGtHE8/muoQUC9pUOFVLzbBF6ZIqW63OzL10XBIn74L/3paEIUa3xLmGpUiVNlwM
         OYv7DL4C1dtSS1cexbluRAiylviaWUPszTz2BGQnUnZErEZfUmUKrHmLo4SdG5BWcfpF
         /0E6LHbMFKs++PbMkvYZtyBgo6P0++iIT0QnVErmV5OFOwNWmEHQmBm/BQJsGe9KQ2h1
         j6H2IQH2jFU4PJRUt60+KMPXm0J38i0lRAJ1eoHtoDI5+YnEsW4Lq1AUlrwufHn22NkM
         qVKGkInqvTLvRSBOcD21b/8Jk00Ye/PywB1lI+jIkBItzme2/K0NpeO9nZvq2wgy0mOF
         QYDQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415769; x=1797020569; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Za16ncdOqvELuFEOhvpupZIgwors92vW0TifyEBIqMk=;
        b=j+bPYI5gB1TN0Mm6821S1VixI51kWoMOW/QuqvJftcA1wO0qV9klpToZdIS/dp69DL
         HttQSmJpYUbTMy5PSqvkcMmRg7fCL1xe4rrbs2gX/emc8ekOQsfo5IdTv4xMldMNrZh9
         k7ea2JX+RIvSq+nioQhARyVvysBzrT5zRKZgOsV+o+02v90hT5GA+9X8ddFj3kuci4Ph
         GRf3oWPR7bSkmg5Cy/v6Y2NZpISyU+y9M9AvkLPQl7JYB/ZRHb/kn1iDE5+e/GMMXCeA
         QM62ZlYCJ//cKQvvLnmO3z8kpRukViuVlTRkgjho1epS+TdaySNxcxW5wcSX7aMkGB7T
         JtpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415769; x=1797020569;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Za16ncdOqvELuFEOhvpupZIgwors92vW0TifyEBIqMk=;
        b=T4spTv/N+UtPZpGgS02zZqcTaIGRm/1Ge9pPZ9HMxfhXlLMLMV6BsiBK5RlshJWOiX
         mF4Tcc5kt+HUMAcoHYy9i6RXJWoCNOEym+TTpOIm4aMk0DPGhjzihoBysaATycev/UZk
         ooEKbXxz9aU4kG2+j0KCeJfaB0oPTXahUxQuL5ZnNoJ+xDiEfhhBbk7Oibm4b+cK6AMO
         u+xG/czm9mP3sl5lnxMQu+PysrM48C0ujsVrL/w1XmGbasaeN1MdLL6dofoFMTWciy7Y
         uEhjnFybMmME2XvAKw18Yt6nyhWPr4akZZmVovtN8VIR9Lub9dct98yZp8h0rX/vB7Xk
         2bbQ==
X-Gm-Message-State: AB4q+uGTk4kNuLAP+lELTtp4Oo0Q/wNUB/+2ARk9st1gBGgZwM2w4Ka0
	bPZ89Rw3uTWCiSnL/+KLstBx6pfN+r47u4IX/jzgAJdpmI8Dx5HZCB/w68fZxrWd72bjuOY4xt7
	nT537LQ/Ia6MEsQbl1BMwSEWxlrbgOJFbkg==
X-Gm-Gg: AZFdTZf7if7mtpjt1GchLwiOqywI0TFWEo/uAMgEvvIaiKXAztS0eMPf4gP7cl+dhVe
	gXnI2rutntpEOcle0sO9fbW2jK0JiahLPDmuGS7TXUod1rL8bU/0TWqZ0O7BcwbIbOtvN6/5u6Z
	NPfaE/4tLqFDfjglcCeF/VEJBXNrUQujQju2RP519bc/CCcygK9DbC2xb5OOmCordCJxLt4soj5
	a+17UjGRxqYlC3vm+CpxQD4dZQcZ7sMWX3EcodnodgA/6tPhD8ZloF29yICd1H/fG+bjcJqK/DE
	e8Rt/MxxknCbt0JlPWoTLGuZ+jqOZG7meM/qm91y92XfWCkhQUo90tYwvC2ZwUu6t2JVZf3Xfrz
	gfmJpC+36P3m+vB+t1tQ2+BwZbm9qFGwgyJIyY5/jG4XnUyl4sV0G3FklnophkVO8m6zSfRs=
X-Received: by 2002:a05:6214:4a93:b0:921:d702:f4ce with SMTP id
 6a1803df08f44-921e2463eacmr48001546d6.22.1796415769259; Fri, 04 Dec 2026
 12:22:49 -0800 (PST)
MIME-Version: 1.0
References: <010101a242b500eb-0e2924fb-a058-49b2-98cb-9041a80ff52d-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a242b500eb-0e2924fb-a058-49b2-98cb-9041a80ff52d-000000@us-west-2.amazonses.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 4 Dec 2026 21:22:37 +0100
X-Gm-Features: Aa3M54oJs5ZK3cGU481QZiNKLpzHyHEfcSOCkS9Q6bTUgwO-9Z0hX9w2wvmf3zk
Message-ID: <CANNYZj9H+zT8Vqwu7Bg65ydhJtpjQQN2NWFUphDCFy22x5yEuw@mail.gmail.com>
Subject: Re: [OE-core] [AUH] Upgrade status: 2026-12-04
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>, Ross Burton <ross.burton@arm.com>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>, 
	Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Content-Type: multipart/alternative; boundary="000000000000cbb3b20661d4a3c3"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 20:22:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252108

--000000000000cbb3b20661d4a3c3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Okay, I've subjected everyone here to AUH patchbombs, this was in service
of testing improved incremental builds :) (see patches in yocto-patches or
auh repo to know what and why).

It's all passed, and I will stop now, and I hope you find the updates
useful, particularly the first mega-rollup that has 80% sucess rate on 74
recipes. From now on AUH should tell which recipes are falling behind
upstream, and by how many days. Incremental runs continue as before.

Alex

On Fri, 4 Dec 2026 at 21:18, Auto Upgrade Helper via openembedded-core <auh=
=3D
yoctoproject.org@lists.openembedded.org> wrote:

> AUH finished upgrade batch the result patches/logs can be found at:
> https://valkyrie.yocto.io/pub/auh/20261204200723, next are the statistics=
:
>
> Recipe upgrade statistics:
>
>     * Succeeded: 1
>         pango, 1.58.2 (first seen 0 day(s) ago) -> 1.58.3 (first seen 0
> day(s) ago), Ross Burton <ross.burton@arm.com>
>     * Skipped: 72
>         python3-cryptography, 50.0.2 (first seen 0 day(s) ago) -> 51.0.1
> (first seen 0 day(s) ago), last attempt 2026-12-04 10:28:48 result=3Dsucc=
ess;
> will retry in 30 day(s), Tim Orling <tim.orling@konsulko.com>
>         python3-cryptography-vectors, 50.0.2 (first seen 0 day(s) ago) ->
> 51.0.1 (first seen 0 day(s) ago), last attempt 2026-12-04 10:28:48
> result=3Dsuccess; will retry in 30 day(s), Tim Orling <
> tim.orling@konsulko.com>
>         python3-pycryptodomex, 3.24.1 (first seen 0 day(s) ago) -> 3.24.2
> (first seen 0 day(s) ago), last attempt 2026-12-04 10:32:10 result=3Dfail=
ure;
> will retry in 30 day(s), Joshua Watt <JPEWhacker@gmail.com>
>         python3-pycryptodome, 3.24.1 (first seen 0 day(s) ago) -> 4.7.0
> (first seen 0 day(s) ago), last attempt 2026-12-04 10:32:10 result=3Dfail=
ure;
> will retry in 30 day(s), Joshua Watt <JPEWhacker@gmail.com>
>         sbom-cve-check-update-cvelist-native, 2026-09-12 (first seen 0
> day(s) ago) -> 2026-12-04 (first seen 0 day(s) ago), rapid-fire; last
> attempt 2026-12-04 11:27:32 result=3Dsuccess; will retry in 30 day(s),
> Benjamin Robin <benjamin.robin@bootlin.com>
>         sbom-cve-check-update-nvd-native, 2026.09.12-000023 (first seen 0
> day(s) ago) -> 2026.12.04-010015 (first seen 0 day(s) ago), rapid-fire;
> last attempt 2026-12-04 11:27:32 result=3Dsuccess; will retry in 30 day(s=
),
> Benjamin Robin <benjamin.robin@bootlin.com>
>         mesa, 26.2.4 (first seen 0 day(s) ago) -> 26.3.1 (first seen 0
> day(s) ago), last attempt 2026-12-04 11:30:09 result=3Dfailure; will retr=
y in
> 30 day(s), Venkatasainath Ravikanti <
> venkatasainath.ravikanti@windriver.com>
>         mesa-tools-native, 26.2.4 (first seen 0 day(s) ago) -> 26.3.1
> (first seen 0 day(s) ago), last attempt 2026-12-04 11:30:09 result=3Dfail=
ure;
> will retry in 30 day(s), Venkatasainath Ravikanti <
> venkatasainath.ravikanti@windriver.com>
>         libcap-ng-python, 0.9.6 (first seen 0 day(s) ago) -> 1.0 (first
> seen 0 day(s) ago), last attempt 2026-12-04 11:43:05 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Kris Gavvala <kris.gavvala@windriver.com>
>         libcap-ng, 0.9.6 (first seen 0 day(s) ago) -> 1.0 (first seen 0
> day(s) ago), last attempt 2026-12-04 11:43:05 result=3Dsuccess; will retr=
y in
> 30 day(s), Kris Gavvala <kris.gavvala@windriver.com>
>         barebox-tools, 2026.09.0 (first seen 0 day(s) ago) -> 2026.11.0
> (first seen 0 day(s) ago), last attempt 2026-12-04 11:46:33 result=3Dsucc=
ess;
> will retry in 30 day(s), Enrico J=C3=B6rns <yocto@pengutronix.de>
>         libubootenv, 0.3.7 (first seen 0 day(s) ago) -> 0.3.8 (first seen
> 0 day(s) ago), last attempt 2026-12-04 11:49:01 result=3Dsuccess; will re=
try
> in 30 day(s), Stefano Babic <sbabic@nabladev.com>
>         mobile-broadband-provider-info, 20251101 (first seen 0 day(s) ago=
)
> -> 20261111 (first seen 0 day(s) ago), last attempt 2026-12-04 11:54:03
> result=3Dsuccess; will retry in 30 day(s), Unassigned <
> unassigned@yoctoproject.org>
>         libslirp, 4.9.7 (first seen 0 day(s) ago) -> 4.9.8 (first seen 0
> day(s) ago), last attempt 2026-12-04 13:02:42 result=3Dsuccess; will retr=
y in
> 30 day(s), Unassigned <unassigned@yoctoproject.org>
>         autoconf-archive, 2024.10.16 (first seen 0 day(s) ago) ->
> 2026.11.11 (first seen 0 day(s) ago), last attempt 2026-12-04 13:14:58
> result=3Dsuccess; will retry in 30 day(s), Aravind Bandari <
> Aravind.Bandari@windriver.com>
>         ccache, 4.14.3 (first seen 0 day(s) ago) -> 4.14.4 (first seen 0
> day(s) ago), last attempt 2026-12-04 13:19:26 result=3Dsuccess; will retr=
y in
> 30 day(s), Sumanth Gavini <sumanth.gavini@windriver.com>
>         cdrtools-native, 3.01 (first seen 0 day(s) ago) -> 3.02a09 (first
> seen 0 day(s) ago), last attempt 2026-12-04 13:21:17 result=3Dfailure; wi=
ll
> retry in 30 day(s), Abinav Parupudi <abinav.parupudi@windriver.com>
>         dnf, 5.4.8.0 (first seen 0 day(s) ago) -> 5.4.9.0 (first seen 0
> day(s) ago), last attempt 2026-12-04 13:22:18 result=3Dfailure; will retr=
y in
> 30 day(s), Adam Duskett <adam.duskett@amarulasolutions.com>
>         fastfloat, 8.4.0 (first seen 0 day(s) ago) -> 9.0.0 (first seen 0
> day(s) ago), last attempt 2026-12-04 13:24:06 result=3Dsuccess; will retr=
y in
> 30 day(s), Markus Volk <f_l_k@t-online.de>
>         flex, 2.6.4 (first seen 0 day(s) ago) -> 2.7.16 (first seen 0
> day(s) ago), last attempt 2026-12-04 13:25:53 result=3Dfailure; will retr=
y in
> 30 day(s), Venkatasainath Ravikanti <
> venkatasainath.ravikanti@windriver.com>
>         gn, 0 (first seen 0 day(s) ago) -> 0-new-commits-available (first
> seen 0 day(s) ago), last attempt 2026-12-04 13:28:39 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Khem Raj <raj.khem@gmail.com>
>         pkgconf, 3.0.10 (first seen 0 day(s) ago) -> 3.0.11 (first seen 0
> day(s) ago), last attempt 2026-12-04 13:45:52 result=3Dsuccess; will retr=
y in
> 30 day(s), Ross Burton <ross.burton@arm.com>
>         python3-bcrypt, 5.0.0 (first seen 0 day(s) ago) -> 5.1.0 (first
> seen 0 day(s) ago), last attempt 2026-12-04 13:49:37 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Tim Orling <tim.orling@konsulko.com>
>         python3-cython, 3.2.9 (first seen 0 day(s) ago) -> 3.3.2 (first
> seen 0 day(s) ago), last attempt 2026-12-04 13:54:20 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Trevor Gamblin <tgamblin@baylibre.com>
>         python3-dbusmock, 0.38.1 (first seen 0 day(s) ago) -> 0.38.2
> (first seen 0 day(s) ago), last attempt 2026-12-04 13:57:03 result=3Dsucc=
ess;
> will retry in 30 day(s), Trevor Gamblin <tgamblin@baylibre.com>
>         python3-docutils, 0.23 (first seen 0 day(s) ago) -> 0.23.1 (first
> seen 0 day(s) ago), last attempt 2026-12-04 13:59:52 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Trevor Gamblin <tgamblin@baylibre.com>
>         python3-hatchling, 1.32.4 (first seen 0 day(s) ago) -> 1.33.0
> (first seen 0 day(s) ago), last attempt 2026-12-04 14:02:41 result=3Dsucc=
ess;
> will retry in 30 day(s), Ross Burton <ross.burton@arm.com>
>         python3-hypothesis, 6.170.12 (first seen 0 day(s) ago) -> 6.170.2=
8
> (first seen 0 day(s) ago), last attempt 2026-12-04 14:05:44 result=3Dsucc=
ess;
> will retry in 30 day(s), Trevor Gamblin <tgamblin@baylibre.com>
>         python3-idna, 3.20 (first seen 0 day(s) ago) -> 3.21 (first seen =
0
> day(s) ago), last attempt 2026-12-04 14:08:26 result=3Dsuccess; will retr=
y in
> 30 day(s), Bruce Ashfield <bruce.ashfield@gmail.com>
>         python3-jsonpointer, 3.8 (first seen 0 day(s) ago) -> 3.12 (first
> seen 0 day(s) ago), last attempt 2026-12-04 14:11:13 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Bruce Ashfield <bruce.ashfield@gmail.com>
>         python3-libarchive-c, 5.1 (first seen 0 day(s) ago) -> 5.3 (first
> seen 0 day(s) ago), last attempt 2026-12-04 14:13:04 result=3Dfailure; wi=
ll
> retry in 30 day(s), Joshua Watt <JPEWhacker@gmail.com>
>         python3-lxml, 6.1.3 (first seen 0 day(s) ago) -> 6.2.1 (first see=
n
> 0 day(s) ago), last attempt 2026-12-04 14:17:39 result=3Dsuccess; will re=
try
> in 30 day(s), Khem Raj <raj.khem@gmail.com>
>         python3-markdown, 3.11.1 (first seen 0 day(s) ago) -> 3.11.4
> (first seen 0 day(s) ago), last attempt 2026-12-04 14:20:30 result=3Dsucc=
ess;
> will retry in 30 day(s), Trevor Gamblin <tgamblin@baylibre.com>
>         python3-pdm, 2.29.4 (first seen 0 day(s) ago) -> 2.29.8 (first
> seen 0 day(s) ago), last attempt 2026-12-04 14:23:18 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Khem Raj <raj.khem@gmail.com>
>         python3-pycairo, 1.29.1 (first seen 0 day(s) ago) -> 1.29.2 (firs=
t
> seen 0 day(s) ago), last attempt 2026-12-04 14:26:10 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Trevor Gamblin <tgamblin@baylibre.com>
>         python3-pyopenssl, 26.4.0 (first seen 0 day(s) ago) -> 26.5.1
> (first seen 0 day(s) ago), last attempt 2026-12-04 14:29:26 result=3Dsucc=
ess;
> will retry in 30 day(s), Tim Orling <tim.orling@konsulko.com>
>         python3-setuptools-rust, 1.13.0 (first seen 0 day(s) ago) ->
> 1.14.0 (first seen 0 day(s) ago), last attempt 2026-12-04 14:32:19
> result=3Dsuccess; will retry in 30 day(s), Tim Orling <
> tim.orling@konsulko.com>
>         python3-shacl2code, 1.1.0 (first seen 0 day(s) ago) -> 1.3.2
> (first seen 0 day(s) ago), last attempt 2026-12-04 14:35:09 result=3Dsucc=
ess;
> will retry in 30 day(s), Benjamin Robin <benjamin.robin@bootlin.com>
>         python3-snowballstemmer, 3.1.1 (first seen 0 day(s) ago) -> 3.2.1
> (first seen 0 day(s) ago), last attempt 2026-12-04 14:37:59 result=3Dsucc=
ess;
> will retry in 30 day(s), Tim Orling <tim.orling@konsulko.com>
>         python3-spdx-tools, 0.8.3 (first seen 0 day(s) ago) -> 0.8.5
> (first seen 0 day(s) ago), last attempt 2026-12-04 14:39:49 result=3Dfail=
ure;
> will retry in 30 day(s), Marta Rybczynska <marta.rybczynska@ygreky.com>
>         python3-testtools, 2.9.1 (first seen 0 day(s) ago) -> 2.9.2 (firs=
t
> seen 0 day(s) ago), last attempt 2026-12-04 14:42:05 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Trevor Gamblin <tgamblin@baylibre.com>
>         python3-tomlkit, 0.15.2 (first seen 0 day(s) ago) -> 0.15.3 (firs=
t
> seen 0 day(s) ago), last attempt 2026-12-04 14:45:12 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Ross Burton <ross.burton@arm.com>
>         python3-unittest-automake-output, 0.4 (first seen 0 day(s) ago) -=
>
> 0.5 (first seen 0 day(s) ago), last attempt 2026-12-04 14:47:11
> result=3Dfailure; will retry in 30 day(s), Ross Burton <ross.burton@arm.c=
om>
>         python3-uritools, 7.0.0 (first seen 0 day(s) ago) -> 7.0.1 (first
> seen 0 day(s) ago), last attempt 2026-12-04 14:49:47 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Marta Rybczynska <marta.rybczynska@ygreky.com>
>         python3-uv-build, 0.13.8 (first seen 0 day(s) ago) -> 0.13.13
> (first seen 0 day(s) ago), last attempt 2026-12-04 19:21:13 result=3Dsucc=
ess;
> will retry in 30 day(s), Trevor Gamblin <tgamblin@baylibre.com>
>         python3-vcs-versioning, 2.5.0 (first seen 0 day(s) ago) -> 2.6.0
> (first seen 0 day(s) ago), last attempt 2026-12-04 15:02:31 result=3Dsucc=
ess;
> will retry in 30 day(s), Trevor Gamblin <tgamblin@baylibre.com>
>         python3-wcwidth, 0.9.5 (first seen 0 day(s) ago) -> 0.9.6 (first
> seen 0 day(s) ago), last attempt 2026-12-04 15:05:15 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Tim Orling <tim.orling@konsulko.com>
>         python3-xmltodict, 1.0.4 (first seen 0 day(s) ago) -> 1.0.6 (firs=
t
> seen 0 day(s) ago), last attempt 2026-12-04 19:24:40 result=3Dsuccess; wi=
ll
> retry in 30 day(s), Leon Anavi <leon.anavi@konsulko.com>
>         rpm-sequoia-crypto-policy, git (first seen 0 day(s) ago) ->
> git-new-commits-available (first seen 0 day(s) ago), last attempt
> 2026-12-04 15:10:24 result=3Dsuccess; will retry in 30 day(s), Zolt=C3=A1=
n
> B=C3=B6sz=C3=B6rm=C3=A9nyi <zboszor@gmail.com>
>         gawk, 5.4.1 (first seen 0 day(s) ago) -> 5.4.2 (first seen 0
> day(s) ago), last attempt 2026-12-04 15:23:13 result=3Dsuccess; will retr=
y in
> 30 day(s), Kusuma Dirisala <kusuma.dirisala@windriver.com>
>         less, 704 (first seen 0 day(s) ago) -> 710 (first seen 0 day(s)
> ago), last attempt 2026-12-04 15:26:44 result=3Dsuccess; will retry in 30
> day(s), Sumanth Gavini <sumanth.gavini@windriver.com>
>         libpam, 1.7.3 (first seen 0 day(s) ago) -> 1.7.4 (first seen 0
> day(s) ago), last attempt 2026-12-04 15:32:31 result=3Dsuccess; will retr=
y in
> 30 day(s), Unassigned <unassigned@yoctoproject.org>
>         sysstat, 12.8.0 (first seen 0 day(s) ago) -> 12.8.1 (first seen 0
> day(s) ago), last attempt 2026-12-04 15:35:13 result=3Dsuccess; will retr=
y in
> 30 day(s), Sai Sireesha T <saisireesha.t@windriver.com>
>         xz, 5.8.4 (first seen 0 day(s) ago) -> 5.8.5 (first seen 0 day(s)
> ago), last attempt 2026-12-04 15:38:04 result=3Dsuccess; will retry in 30
> day(s), Denys Dmytriyenko <denis@denix.org>
>         fontconfig, 2.18.3 (first seen 0 day(s) ago) -> 2.18.4 (first see=
n
> 0 day(s) ago), last attempt 2026-12-04 15:49:53 result=3Dsuccess; will re=
try
> in 30 day(s), Ross Burton <ross.burton@arm.com>
>         mesa-demos, 9.0.0 (first seen 0 day(s) ago) ->
> 9.0.0-new-commits-available (first seen 0 day(s) ago), last attempt
> 2026-12-04 15:52:21 result=3Dsuccess; will retry in 30 day(s), Venkatasai=
nath
> Ravikanti <venkatasainath.ravikanti@windriver.com>
>         piglit, 1.0 (first seen 0 day(s) ago) -> 1.0-new-commits-availabl=
e
> (first seen 0 day(s) ago), last attempt 2026-12-04 16:13:13 result=3Dsucc=
ess;
> will retry in 30 day(s), Ross Burton <ross.burton@arm.com>
>         shaderc, 2026.4 (first seen 0 day(s) ago) -> 2026.5 (first seen 0
> day(s) ago), last attempt 2026-12-04 16:15:49 result=3Dsuccess; will retr=
y in
> 30 day(s), Jose Quaresma <quaresma.jose@gmail.com>
>         spirv-llvm-translator, 23.1.2 (first seen 0 day(s) ago) -> 23.1.4
> (first seen 0 day(s) ago), last attempt 2026-12-04 16:17:59 result=3Dfail=
ure;
> will retry in 30 day(s), Khem Raj <raj.khem@gmail.com>
>         vulkan-samples, git (first seen 0 day(s) ago) ->
> git-new-commits-available (first seen 0 day(s) ago), rapid-fire; last
> attempt 2026-12-04 16:21:41 result=3Dfailure; will retry in 30 day(s), Ro=
ss
> Burton <ross.burton@arm.com>
>         vulkan-validation-layers, 1.4.363.0 (first seen 0 day(s) ago) ->
> 1.4.363.1 (first seen 0 day(s) ago), last attempt 2026-12-04 16:23:59
> result=3Dsuccess; will retry in 30 day(s), Vincent Davis Jr
> <vince@underview.tech>
>         kmod, 34.3 (first seen 0 day(s) ago) -> 34.4 (first seen 0 day(s)
> ago), last attempt 2026-12-04 16:26:48 result=3Dsuccess; will retry in 30
> day(s), Peyman Jahangirlou <peyman.jahangirlou@windriver.com>
>         mpg123, 1.33.7 (first seen 0 day(s) ago) -> 1.34.1 (first seen 0
> day(s) ago), last attempt 2026-12-04 16:29:54 result=3Dsuccess; will retr=
y in
> 30 day(s), Unassigned <unassigned@yoctoproject.org>
>         pipewire, 1.6.11 (first seen 0 day(s) ago) -> 1.6.12 (first seen =
0
> day(s) ago), last attempt 2026-12-04 16:33:57 result=3Dsuccess; will retr=
y in
> 30 day(s), Unassigned <unassigned@yoctoproject.org>
>         puzzles, 0.0 (first seen 0 day(s) ago) ->
> 0.0-new-commits-available (first seen 0 day(s) ago), last attempt
> 2026-12-04 16:39:12 result=3Dsuccess; will retry in 30 day(s), Unassigned=
 <
> unassigned@yoctoproject.org>
>         ca-certificates, 20261123 (first seen 0 day(s) ago) -> 20261130
> (first seen 0 day(s) ago), last attempt 2026-12-04 17:48:24 result=3Dfail=
ure;
> will retry in 30 day(s), Anders Heimer <anders.heimer@est.tech>
>         diffoscope, 340 (first seen 0 day(s) ago) -> 341 (first seen 0
> day(s) ago), last attempt 2026-12-04 19:34:13 result=3Dsuccess; will retr=
y in
> 30 day(s), Joshua Watt <JPEWhacker@gmail.com>
>         hwdata, 0.413 (first seen 0 day(s) ago) -> 0.414 (first seen 0
> day(s) ago), last attempt 2026-12-04 17:50:20 result=3Dsuccess; will retr=
y in
> 30 day(s), Hiago De Franco <hfranco@baylibre.com>
>         libffi, 3.8.2 (first seen 0 day(s) ago) -> 3.8.3 (first seen 0
> day(s) ago), last attempt 2026-12-04 19:44:14 result=3Dsuccess; will retr=
y in
> 30 day(s), Unassigned <unassigned@yoctoproject.org>
>         libical, 4.0.7 (first seen 0 day(s) ago) -> 4.0.8 (first seen 0
> day(s) ago), last attempt 2026-12-04 17:53:54 result=3Dsuccess; will retr=
y in
> 30 day(s), Ross Burton <ross.burton@arm.com>
>         libksba, 1.8.1 (first seen 0 day(s) ago) -> 1.9.1 (first seen 0
> day(s) ago), last attempt 2026-12-04 17:57:02 result=3Dsuccess; will retr=
y in
> 30 day(s), Unassigned <unassigned@yoctoproject.org>
>         libseccomp, 2.6.1 (first seen 0 day(s) ago) -> 2.6.2 (first seen =
0
> day(s) ago), last attempt 2026-12-04 18:00:30 result=3Dsuccess; will retr=
y in
> 30 day(s), Simone Wei=C3=9F <simone.p.weiss@posteo.net>
>
>     TOTAL: attempted=3D1 succeeded=3D1(100.00%) failed=3D0(0.00%)
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#252107):
> https://lists.openembedded.org/g/openembedded-core/message/252107
> Mute This Topic: https://lists.openembedded.org/mt/122587135/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--000000000000cbb3b20661d4a3c3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Okay, I&#39;ve subjected everyone here to AUH patchbo=
mbs, this was in service of testing improved incremental builds :) (see pat=
ches in yocto-patches or auh repo to know what and why).=C2=A0</div><div><b=
r></div><div>It&#39;s all passed, and I will stop now, and I hope you find =
the updates useful, particularly the first mega-rollup that has 80% sucess =
rate on 74 recipes. From now on AUH should tell which recipes are falling b=
ehind upstream, and by how many days. Incremental runs continue as before.<=
/div><div><br></div><div>Alex</div></div><br><div class=3D"gmail_quote"><di=
v dir=3D"ltr" class=3D"gmail_attr">On Fri, 4 Dec 2026 at 21:18, Auto Upgrad=
e Helper via openembedded-core &lt;auh=3D<a href=3D"mailto:yoctoproject.org=
@lists.openembedded.org" target=3D"_blank">yoctoproject.org@lists.openembed=
ded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">AUH finished upgrade batch the result patches/logs can be found at:<=
br>
<a href=3D"https://valkyrie.yocto.io/pub/auh/20261204200723" rel=3D"norefer=
rer" target=3D"_blank">https://valkyrie.yocto.io/pub/auh/20261204200723</a>=
, next are the statistics:<br>
<br>
Recipe upgrade statistics:<br>
<br>
=C2=A0 =C2=A0 * Succeeded: 1<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 pango, 1.58.2 (first seen 0 day(s) ago) -&gt; 1=
.58.3 (first seen 0 day(s) ago), Ross Burton &lt;<a href=3D"mailto:ross.bur=
ton@arm.com" target=3D"_blank">ross.burton@arm.com</a>&gt;<br>
=C2=A0 =C2=A0 * Skipped: 72<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-cryptography, 50.0.2 (first seen 0 day(=
s) ago) -&gt; 51.0.1 (first seen 0 day(s) ago), last attempt 2026-12-04 10:=
28:48 result=3Dsuccess; will retry in 30 day(s), Tim Orling &lt;<a href=3D"=
mailto:tim.orling@konsulko.com" target=3D"_blank">tim.orling@konsulko.com</=
a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-cryptography-vectors, 50.0.2 (first see=
n 0 day(s) ago) -&gt; 51.0.1 (first seen 0 day(s) ago), last attempt 2026-1=
2-04 10:28:48 result=3Dsuccess; will retry in 30 day(s), Tim Orling &lt;<a =
href=3D"mailto:tim.orling@konsulko.com" target=3D"_blank">tim.orling@konsul=
ko.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-pycryptodomex, 3.24.1 (first seen 0 day=
(s) ago) -&gt; 3.24.2 (first seen 0 day(s) ago), last attempt 2026-12-04 10=
:32:10 result=3Dfailure; will retry in 30 day(s), Joshua Watt &lt;<a href=
=3D"mailto:JPEWhacker@gmail.com" target=3D"_blank">JPEWhacker@gmail.com</a>=
&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-pycryptodome, 3.24.1 (first seen 0 day(=
s) ago) -&gt; 4.7.0 (first seen 0 day(s) ago), last attempt 2026-12-04 10:3=
2:10 result=3Dfailure; will retry in 30 day(s), Joshua Watt &lt;<a href=3D"=
mailto:JPEWhacker@gmail.com" target=3D"_blank">JPEWhacker@gmail.com</a>&gt;=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 sbom-cve-check-update-cvelist-native, 2026-09-1=
2 (first seen 0 day(s) ago) -&gt; 2026-12-04 (first seen 0 day(s) ago), rap=
id-fire; last attempt 2026-12-04 11:27:32 result=3Dsuccess; will retry in 3=
0 day(s), Benjamin Robin &lt;<a href=3D"mailto:benjamin.robin@bootlin.com" =
target=3D"_blank">benjamin.robin@bootlin.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 sbom-cve-check-update-nvd-native, 2026.09.12-00=
0023 (first seen 0 day(s) ago) -&gt; 2026.12.04-010015 (first seen 0 day(s)=
 ago), rapid-fire; last attempt 2026-12-04 11:27:32 result=3Dsuccess; will =
retry in 30 day(s), Benjamin Robin &lt;<a href=3D"mailto:benjamin.robin@boo=
tlin.com" target=3D"_blank">benjamin.robin@bootlin.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 mesa, 26.2.4 (first seen 0 day(s) ago) -&gt; 26=
.3.1 (first seen 0 day(s) ago), last attempt 2026-12-04 11:30:09 result=3Df=
ailure; will retry in 30 day(s), Venkatasainath Ravikanti &lt;<a href=3D"ma=
ilto:venkatasainath.ravikanti@windriver.com" target=3D"_blank">venkatasaina=
th.ravikanti@windriver.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 mesa-tools-native, 26.2.4 (first seen 0 day(s) =
ago) -&gt; 26.3.1 (first seen 0 day(s) ago), last attempt 2026-12-04 11:30:=
09 result=3Dfailure; will retry in 30 day(s), Venkatasainath Ravikanti &lt;=
<a href=3D"mailto:venkatasainath.ravikanti@windriver.com" target=3D"_blank"=
>venkatasainath.ravikanti@windriver.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 libcap-ng-python, 0.9.6 (first seen 0 day(s) ag=
o) -&gt; 1.0 (first seen 0 day(s) ago), last attempt 2026-12-04 11:43:05 re=
sult=3Dsuccess; will retry in 30 day(s), Kris Gavvala &lt;<a href=3D"mailto=
:kris.gavvala@windriver.com" target=3D"_blank">kris.gavvala@windriver.com</=
a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 libcap-ng, 0.9.6 (first seen 0 day(s) ago) -&gt=
; 1.0 (first seen 0 day(s) ago), last attempt 2026-12-04 11:43:05 result=3D=
success; will retry in 30 day(s), Kris Gavvala &lt;<a href=3D"mailto:kris.g=
avvala@windriver.com" target=3D"_blank">kris.gavvala@windriver.com</a>&gt;<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 barebox-tools, 2026.09.0 (first seen 0 day(s) a=
go) -&gt; 2026.11.0 (first seen 0 day(s) ago), last attempt 2026-12-04 11:4=
6:33 result=3Dsuccess; will retry in 30 day(s), Enrico J=C3=B6rns &lt;<a hr=
ef=3D"mailto:yocto@pengutronix.de" target=3D"_blank">yocto@pengutronix.de</=
a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 libubootenv, 0.3.7 (first seen 0 day(s) ago) -&=
gt; 0.3.8 (first seen 0 day(s) ago), last attempt 2026-12-04 11:49:01 resul=
t=3Dsuccess; will retry in 30 day(s), Stefano Babic &lt;<a href=3D"mailto:s=
babic@nabladev.com" target=3D"_blank">sbabic@nabladev.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 mobile-broadband-provider-info, 20251101 (first=
 seen 0 day(s) ago) -&gt; 20261111 (first seen 0 day(s) ago), last attempt =
2026-12-04 11:54:03 result=3Dsuccess; will retry in 30 day(s), Unassigned &=
lt;<a href=3D"mailto:unassigned@yoctoproject.org" target=3D"_blank">unassig=
ned@yoctoproject.org</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 libslirp, 4.9.7 (first seen 0 day(s) ago) -&gt;=
 4.9.8 (first seen 0 day(s) ago), last attempt 2026-12-04 13:02:42 result=
=3Dsuccess; will retry in 30 day(s), Unassigned &lt;<a href=3D"mailto:unass=
igned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org</a>&g=
t;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 autoconf-archive, 2024.10.16 (first seen 0 day(=
s) ago) -&gt; 2026.11.11 (first seen 0 day(s) ago), last attempt 2026-12-04=
 13:14:58 result=3Dsuccess; will retry in 30 day(s), Aravind Bandari &lt;<a=
 href=3D"mailto:Aravind.Bandari@windriver.com" target=3D"_blank">Aravind.Ba=
ndari@windriver.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ccache, 4.14.3 (first seen 0 day(s) ago) -&gt; =
4.14.4 (first seen 0 day(s) ago), last attempt 2026-12-04 13:19:26 result=
=3Dsuccess; will retry in 30 day(s), Sumanth Gavini &lt;<a href=3D"mailto:s=
umanth.gavini@windriver.com" target=3D"_blank">sumanth.gavini@windriver.com=
</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 cdrtools-native, 3.01 (first seen 0 day(s) ago)=
 -&gt; 3.02a09 (first seen 0 day(s) ago), last attempt 2026-12-04 13:21:17 =
result=3Dfailure; will retry in 30 day(s), Abinav Parupudi &lt;<a href=3D"m=
ailto:abinav.parupudi@windriver.com" target=3D"_blank">abinav.parupudi@wind=
river.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 dnf, 5.4.8.0 (first seen 0 day(s) ago) -&gt; 5.=
4.9.0 (first seen 0 day(s) ago), last attempt 2026-12-04 13:22:18 result=3D=
failure; will retry in 30 day(s), Adam Duskett &lt;<a href=3D"mailto:adam.d=
uskett@amarulasolutions.com" target=3D"_blank">adam.duskett@amarulasolution=
s.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fastfloat, 8.4.0 (first seen 0 day(s) ago) -&gt=
; 9.0.0 (first seen 0 day(s) ago), last attempt 2026-12-04 13:24:06 result=
=3Dsuccess; will retry in 30 day(s), Markus Volk &lt;<a href=3D"mailto:f_l_=
k@t-online.de" target=3D"_blank">f_l_k@t-online.de</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 flex, 2.6.4 (first seen 0 day(s) ago) -&gt; 2.7=
.16 (first seen 0 day(s) ago), last attempt 2026-12-04 13:25:53 result=3Dfa=
ilure; will retry in 30 day(s), Venkatasainath Ravikanti &lt;<a href=3D"mai=
lto:venkatasainath.ravikanti@windriver.com" target=3D"_blank">venkatasainat=
h.ravikanti@windriver.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 gn, 0 (first seen 0 day(s) ago) -&gt; 0-new-com=
mits-available (first seen 0 day(s) ago), last attempt 2026-12-04 13:28:39 =
result=3Dsuccess; will retry in 30 day(s), Khem Raj &lt;<a href=3D"mailto:r=
aj.khem@gmail.com" target=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 pkgconf, 3.0.10 (first seen 0 day(s) ago) -&gt;=
 3.0.11 (first seen 0 day(s) ago), last attempt 2026-12-04 13:45:52 result=
=3Dsuccess; will retry in 30 day(s), Ross Burton &lt;<a href=3D"mailto:ross=
.burton@arm.com" target=3D"_blank">ross.burton@arm.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-bcrypt, 5.0.0 (first seen 0 day(s) ago)=
 -&gt; 5.1.0 (first seen 0 day(s) ago), last attempt 2026-12-04 13:49:37 re=
sult=3Dsuccess; will retry in 30 day(s), Tim Orling &lt;<a href=3D"mailto:t=
im.orling@konsulko.com" target=3D"_blank">tim.orling@konsulko.com</a>&gt;<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-cython, 3.2.9 (first seen 0 day(s) ago)=
 -&gt; 3.3.2 (first seen 0 day(s) ago), last attempt 2026-12-04 13:54:20 re=
sult=3Dsuccess; will retry in 30 day(s), Trevor Gamblin &lt;<a href=3D"mail=
to:tgamblin@baylibre.com" target=3D"_blank">tgamblin@baylibre.com</a>&gt;<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-dbusmock, 0.38.1 (first seen 0 day(s) a=
go) -&gt; 0.38.2 (first seen 0 day(s) ago), last attempt 2026-12-04 13:57:0=
3 result=3Dsuccess; will retry in 30 day(s), Trevor Gamblin &lt;<a href=3D"=
mailto:tgamblin@baylibre.com" target=3D"_blank">tgamblin@baylibre.com</a>&g=
t;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-docutils, 0.23 (first seen 0 day(s) ago=
) -&gt; 0.23.1 (first seen 0 day(s) ago), last attempt 2026-12-04 13:59:52 =
result=3Dsuccess; will retry in 30 day(s), Trevor Gamblin &lt;<a href=3D"ma=
ilto:tgamblin@baylibre.com" target=3D"_blank">tgamblin@baylibre.com</a>&gt;=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-hatchling, 1.32.4 (first seen 0 day(s) =
ago) -&gt; 1.33.0 (first seen 0 day(s) ago), last attempt 2026-12-04 14:02:=
41 result=3Dsuccess; will retry in 30 day(s), Ross Burton &lt;<a href=3D"ma=
ilto:ross.burton@arm.com" target=3D"_blank">ross.burton@arm.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-hypothesis, 6.170.12 (first seen 0 day(=
s) ago) -&gt; 6.170.28 (first seen 0 day(s) ago), last attempt 2026-12-04 1=
4:05:44 result=3Dsuccess; will retry in 30 day(s), Trevor Gamblin &lt;<a hr=
ef=3D"mailto:tgamblin@baylibre.com" target=3D"_blank">tgamblin@baylibre.com=
</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-idna, 3.20 (first seen 0 day(s) ago) -&=
gt; 3.21 (first seen 0 day(s) ago), last attempt 2026-12-04 14:08:26 result=
=3Dsuccess; will retry in 30 day(s), Bruce Ashfield &lt;<a href=3D"mailto:b=
ruce.ashfield@gmail.com" target=3D"_blank">bruce.ashfield@gmail.com</a>&gt;=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-jsonpointer, 3.8 (first seen 0 day(s) a=
go) -&gt; 3.12 (first seen 0 day(s) ago), last attempt 2026-12-04 14:11:13 =
result=3Dsuccess; will retry in 30 day(s), Bruce Ashfield &lt;<a href=3D"ma=
ilto:bruce.ashfield@gmail.com" target=3D"_blank">bruce.ashfield@gmail.com</=
a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-libarchive-c, 5.1 (first seen 0 day(s) =
ago) -&gt; 5.3 (first seen 0 day(s) ago), last attempt 2026-12-04 14:13:04 =
result=3Dfailure; will retry in 30 day(s), Joshua Watt &lt;<a href=3D"mailt=
o:JPEWhacker@gmail.com" target=3D"_blank">JPEWhacker@gmail.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-lxml, 6.1.3 (first seen 0 day(s) ago) -=
&gt; 6.2.1 (first seen 0 day(s) ago), last attempt 2026-12-04 14:17:39 resu=
lt=3Dsuccess; will retry in 30 day(s), Khem Raj &lt;<a href=3D"mailto:raj.k=
hem@gmail.com" target=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-markdown, 3.11.1 (first seen 0 day(s) a=
go) -&gt; 3.11.4 (first seen 0 day(s) ago), last attempt 2026-12-04 14:20:3=
0 result=3Dsuccess; will retry in 30 day(s), Trevor Gamblin &lt;<a href=3D"=
mailto:tgamblin@baylibre.com" target=3D"_blank">tgamblin@baylibre.com</a>&g=
t;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-pdm, 2.29.4 (first seen 0 day(s) ago) -=
&gt; 2.29.8 (first seen 0 day(s) ago), last attempt 2026-12-04 14:23:18 res=
ult=3Dsuccess; will retry in 30 day(s), Khem Raj &lt;<a href=3D"mailto:raj.=
khem@gmail.com" target=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-pycairo, 1.29.1 (first seen 0 day(s) ag=
o) -&gt; 1.29.2 (first seen 0 day(s) ago), last attempt 2026-12-04 14:26:10=
 result=3Dsuccess; will retry in 30 day(s), Trevor Gamblin &lt;<a href=3D"m=
ailto:tgamblin@baylibre.com" target=3D"_blank">tgamblin@baylibre.com</a>&gt=
;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-pyopenssl, 26.4.0 (first seen 0 day(s) =
ago) -&gt; 26.5.1 (first seen 0 day(s) ago), last attempt 2026-12-04 14:29:=
26 result=3Dsuccess; will retry in 30 day(s), Tim Orling &lt;<a href=3D"mai=
lto:tim.orling@konsulko.com" target=3D"_blank">tim.orling@konsulko.com</a>&=
gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-setuptools-rust, 1.13.0 (first seen 0 d=
ay(s) ago) -&gt; 1.14.0 (first seen 0 day(s) ago), last attempt 2026-12-04 =
14:32:19 result=3Dsuccess; will retry in 30 day(s), Tim Orling &lt;<a href=
=3D"mailto:tim.orling@konsulko.com" target=3D"_blank">tim.orling@konsulko.c=
om</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-shacl2code, 1.1.0 (first seen 0 day(s) =
ago) -&gt; 1.3.2 (first seen 0 day(s) ago), last attempt 2026-12-04 14:35:0=
9 result=3Dsuccess; will retry in 30 day(s), Benjamin Robin &lt;<a href=3D"=
mailto:benjamin.robin@bootlin.com" target=3D"_blank">benjamin.robin@bootlin=
.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-snowballstemmer, 3.1.1 (first seen 0 da=
y(s) ago) -&gt; 3.2.1 (first seen 0 day(s) ago), last attempt 2026-12-04 14=
:37:59 result=3Dsuccess; will retry in 30 day(s), Tim Orling &lt;<a href=3D=
"mailto:tim.orling@konsulko.com" target=3D"_blank">tim.orling@konsulko.com<=
/a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-spdx-tools, 0.8.3 (first seen 0 day(s) =
ago) -&gt; 0.8.5 (first seen 0 day(s) ago), last attempt 2026-12-04 14:39:4=
9 result=3Dfailure; will retry in 30 day(s), Marta Rybczynska &lt;<a href=
=3D"mailto:marta.rybczynska@ygreky.com" target=3D"_blank">marta.rybczynska@=
ygreky.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-testtools, 2.9.1 (first seen 0 day(s) a=
go) -&gt; 2.9.2 (first seen 0 day(s) ago), last attempt 2026-12-04 14:42:05=
 result=3Dsuccess; will retry in 30 day(s), Trevor Gamblin &lt;<a href=3D"m=
ailto:tgamblin@baylibre.com" target=3D"_blank">tgamblin@baylibre.com</a>&gt=
;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-tomlkit, 0.15.2 (first seen 0 day(s) ag=
o) -&gt; 0.15.3 (first seen 0 day(s) ago), last attempt 2026-12-04 14:45:12=
 result=3Dsuccess; will retry in 30 day(s), Ross Burton &lt;<a href=3D"mail=
to:ross.burton@arm.com" target=3D"_blank">ross.burton@arm.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-unittest-automake-output, 0.4 (first se=
en 0 day(s) ago) -&gt; 0.5 (first seen 0 day(s) ago), last attempt 2026-12-=
04 14:47:11 result=3Dfailure; will retry in 30 day(s), Ross Burton &lt;<a h=
ref=3D"mailto:ross.burton@arm.com" target=3D"_blank">ross.burton@arm.com</a=
>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-uritools, 7.0.0 (first seen 0 day(s) ag=
o) -&gt; 7.0.1 (first seen 0 day(s) ago), last attempt 2026-12-04 14:49:47 =
result=3Dsuccess; will retry in 30 day(s), Marta Rybczynska &lt;<a href=3D"=
mailto:marta.rybczynska@ygreky.com" target=3D"_blank">marta.rybczynska@ygre=
ky.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-uv-build, 0.13.8 (first seen 0 day(s) a=
go) -&gt; 0.13.13 (first seen 0 day(s) ago), last attempt 2026-12-04 19:21:=
13 result=3Dsuccess; will retry in 30 day(s), Trevor Gamblin &lt;<a href=3D=
"mailto:tgamblin@baylibre.com" target=3D"_blank">tgamblin@baylibre.com</a>&=
gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-vcs-versioning, 2.5.0 (first seen 0 day=
(s) ago) -&gt; 2.6.0 (first seen 0 day(s) ago), last attempt 2026-12-04 15:=
02:31 result=3Dsuccess; will retry in 30 day(s), Trevor Gamblin &lt;<a href=
=3D"mailto:tgamblin@baylibre.com" target=3D"_blank">tgamblin@baylibre.com</=
a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-wcwidth, 0.9.5 (first seen 0 day(s) ago=
) -&gt; 0.9.6 (first seen 0 day(s) ago), last attempt 2026-12-04 15:05:15 r=
esult=3Dsuccess; will retry in 30 day(s), Tim Orling &lt;<a href=3D"mailto:=
tim.orling@konsulko.com" target=3D"_blank">tim.orling@konsulko.com</a>&gt;<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 python3-xmltodict, 1.0.4 (first seen 0 day(s) a=
go) -&gt; 1.0.6 (first seen 0 day(s) ago), last attempt 2026-12-04 19:24:40=
 result=3Dsuccess; will retry in 30 day(s), Leon Anavi &lt;<a href=3D"mailt=
o:leon.anavi@konsulko.com" target=3D"_blank">leon.anavi@konsulko.com</a>&gt=
;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 rpm-sequoia-crypto-policy, git (first seen 0 da=
y(s) ago) -&gt; git-new-commits-available (first seen 0 day(s) ago), last a=
ttempt 2026-12-04 15:10:24 result=3Dsuccess; will retry in 30 day(s), Zolt=
=C3=A1n B=C3=B6sz=C3=B6rm=C3=A9nyi &lt;<a href=3D"mailto:zboszor@gmail.com"=
 target=3D"_blank">zboszor@gmail.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 gawk, 5.4.1 (first seen 0 day(s) ago) -&gt; 5.4=
.2 (first seen 0 day(s) ago), last attempt 2026-12-04 15:23:13 result=3Dsuc=
cess; will retry in 30 day(s), Kusuma Dirisala &lt;<a href=3D"mailto:kusuma=
.dirisala@windriver.com" target=3D"_blank">kusuma.dirisala@windriver.com</a=
>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 less, 704 (first seen 0 day(s) ago) -&gt; 710 (=
first seen 0 day(s) ago), last attempt 2026-12-04 15:26:44 result=3Dsuccess=
; will retry in 30 day(s), Sumanth Gavini &lt;<a href=3D"mailto:sumanth.gav=
ini@windriver.com" target=3D"_blank">sumanth.gavini@windriver.com</a>&gt;<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 libpam, 1.7.3 (first seen 0 day(s) ago) -&gt; 1=
.7.4 (first seen 0 day(s) ago), last attempt 2026-12-04 15:32:31 result=3Ds=
uccess; will retry in 30 day(s), Unassigned &lt;<a href=3D"mailto:unassigne=
d@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org</a>&gt;<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 sysstat, 12.8.0 (first seen 0 day(s) ago) -&gt;=
 12.8.1 (first seen 0 day(s) ago), last attempt 2026-12-04 15:35:13 result=
=3Dsuccess; will retry in 30 day(s), Sai Sireesha T &lt;<a href=3D"mailto:s=
aisireesha.t@windriver.com" target=3D"_blank">saisireesha.t@windriver.com</=
a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 xz, 5.8.4 (first seen 0 day(s) ago) -&gt; 5.8.5=
 (first seen 0 day(s) ago), last attempt 2026-12-04 15:38:04 result=3Dsucce=
ss; will retry in 30 day(s), Denys Dmytriyenko &lt;<a href=3D"mailto:denis@=
denix.org" target=3D"_blank">denis@denix.org</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 fontconfig, 2.18.3 (first seen 0 day(s) ago) -&=
gt; 2.18.4 (first seen 0 day(s) ago), last attempt 2026-12-04 15:49:53 resu=
lt=3Dsuccess; will retry in 30 day(s), Ross Burton &lt;<a href=3D"mailto:ro=
ss.burton@arm.com" target=3D"_blank">ross.burton@arm.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 mesa-demos, 9.0.0 (first seen 0 day(s) ago) -&g=
t; 9.0.0-new-commits-available (first seen 0 day(s) ago), last attempt 2026=
-12-04 15:52:21 result=3Dsuccess; will retry in 30 day(s), Venkatasainath R=
avikanti &lt;<a href=3D"mailto:venkatasainath.ravikanti@windriver.com" targ=
et=3D"_blank">venkatasainath.ravikanti@windriver.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 piglit, 1.0 (first seen 0 day(s) ago) -&gt; 1.0=
-new-commits-available (first seen 0 day(s) ago), last attempt 2026-12-04 1=
6:13:13 result=3Dsuccess; will retry in 30 day(s), Ross Burton &lt;<a href=
=3D"mailto:ross.burton@arm.com" target=3D"_blank">ross.burton@arm.com</a>&g=
t;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 shaderc, 2026.4 (first seen 0 day(s) ago) -&gt;=
 2026.5 (first seen 0 day(s) ago), last attempt 2026-12-04 16:15:49 result=
=3Dsuccess; will retry in 30 day(s), Jose Quaresma &lt;<a href=3D"mailto:qu=
aresma.jose@gmail.com" target=3D"_blank">quaresma.jose@gmail.com</a>&gt;<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 spirv-llvm-translator, 23.1.2 (first seen 0 day=
(s) ago) -&gt; 23.1.4 (first seen 0 day(s) ago), last attempt 2026-12-04 16=
:17:59 result=3Dfailure; will retry in 30 day(s), Khem Raj &lt;<a href=3D"m=
ailto:raj.khem@gmail.com" target=3D"_blank">raj.khem@gmail.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 vulkan-samples, git (first seen 0 day(s) ago) -=
&gt; git-new-commits-available (first seen 0 day(s) ago), rapid-fire; last =
attempt 2026-12-04 16:21:41 result=3Dfailure; will retry in 30 day(s), Ross=
 Burton &lt;<a href=3D"mailto:ross.burton@arm.com" target=3D"_blank">ross.b=
urton@arm.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 vulkan-validation-layers, 1.4.363.0 (first seen=
 0 day(s) ago) -&gt; 1.4.363.1 (first seen 0 day(s) ago), last attempt 2026=
-12-04 16:23:59 result=3Dsuccess; will retry in 30 day(s), Vincent Davis Jr=
 &lt;vince@underview.tech&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 kmod, 34.3 (first seen 0 day(s) ago) -&gt; 34.4=
 (first seen 0 day(s) ago), last attempt 2026-12-04 16:26:48 result=3Dsucce=
ss; will retry in 30 day(s), Peyman Jahangirlou &lt;<a href=3D"mailto:peyma=
n.jahangirlou@windriver.com" target=3D"_blank">peyman.jahangirlou@windriver=
.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 mpg123, 1.33.7 (first seen 0 day(s) ago) -&gt; =
1.34.1 (first seen 0 day(s) ago), last attempt 2026-12-04 16:29:54 result=
=3Dsuccess; will retry in 30 day(s), Unassigned &lt;<a href=3D"mailto:unass=
igned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org</a>&g=
t;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 pipewire, 1.6.11 (first seen 0 day(s) ago) -&gt=
; 1.6.12 (first seen 0 day(s) ago), last attempt 2026-12-04 16:33:57 result=
=3Dsuccess; will retry in 30 day(s), Unassigned &lt;<a href=3D"mailto:unass=
igned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org</a>&g=
t;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 puzzles, 0.0 (first seen 0 day(s) ago) -&gt; 0.=
0-new-commits-available (first seen 0 day(s) ago), last attempt 2026-12-04 =
16:39:12 result=3Dsuccess; will retry in 30 day(s), Unassigned &lt;<a href=
=3D"mailto:unassigned@yoctoproject.org" target=3D"_blank">unassigned@yoctop=
roject.org</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ca-certificates, 20261123 (first seen 0 day(s) =
ago) -&gt; 20261130 (first seen 0 day(s) ago), last attempt 2026-12-04 17:4=
8:24 result=3Dfailure; will retry in 30 day(s), Anders Heimer &lt;anders.he=
imer@est.tech&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 diffoscope, 340 (first seen 0 day(s) ago) -&gt;=
 341 (first seen 0 day(s) ago), last attempt 2026-12-04 19:34:13 result=3Ds=
uccess; will retry in 30 day(s), Joshua Watt &lt;<a href=3D"mailto:JPEWhack=
er@gmail.com" target=3D"_blank">JPEWhacker@gmail.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 hwdata, 0.413 (first seen 0 day(s) ago) -&gt; 0=
.414 (first seen 0 day(s) ago), last attempt 2026-12-04 17:50:20 result=3Ds=
uccess; will retry in 30 day(s), Hiago De Franco &lt;<a href=3D"mailto:hfra=
nco@baylibre.com" target=3D"_blank">hfranco@baylibre.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 libffi, 3.8.2 (first seen 0 day(s) ago) -&gt; 3=
.8.3 (first seen 0 day(s) ago), last attempt 2026-12-04 19:44:14 result=3Ds=
uccess; will retry in 30 day(s), Unassigned &lt;<a href=3D"mailto:unassigne=
d@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org</a>&gt;<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 libical, 4.0.7 (first seen 0 day(s) ago) -&gt; =
4.0.8 (first seen 0 day(s) ago), last attempt 2026-12-04 17:53:54 result=3D=
success; will retry in 30 day(s), Ross Burton &lt;<a href=3D"mailto:ross.bu=
rton@arm.com" target=3D"_blank">ross.burton@arm.com</a>&gt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 libksba, 1.8.1 (first seen 0 day(s) ago) -&gt; =
1.9.1 (first seen 0 day(s) ago), last attempt 2026-12-04 17:57:02 result=3D=
success; will retry in 30 day(s), Unassigned &lt;<a href=3D"mailto:unassign=
ed@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org</a>&gt;<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 libseccomp, 2.6.1 (first seen 0 day(s) ago) -&g=
t; 2.6.2 (first seen 0 day(s) ago), last attempt 2026-12-04 18:00:30 result=
=3Dsuccess; will retry in 30 day(s), Simone Wei=C3=9F &lt;<a href=3D"mailto=
:simone.p.weiss@posteo.net" target=3D"_blank">simone.p.weiss@posteo.net</a>=
&gt;<br>
<br>
=C2=A0 =C2=A0 TOTAL: attempted=3D1 succeeded=3D1(100.00%) failed=3D0(0.00%)=
<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#252107): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/252107" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/252107</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122587135/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122587135/1686489</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:alex.kanavin@gmail.com" ta=
rget=3D"_blank">alex.kanavin@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--000000000000cbb3b20661d4a3c3--
