Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7023.1796114697151611298
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 00:44:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CnR0/N3j;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so8314395e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 00:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796114695; x=1796719495; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2cDKK2TPeYvZ9dT6ivRYDdJhV/bQ+prJZG/o+6aI68=;
        b=CnR0/N3jN6DwoUNwHd3jIr/6EnWzTF14O3qr/Qub7Bls8uWZZ4tXJQw4sDupVPSTFf
         2Ws2NCjcUzBIk+/JQ369+JNVvvSUps4Svm+xQbkRn27I27+iMumJCWSBdjxry2xf0PSg
         Kpry9Xmhb33uH2f0+Yu728KE0E/Je4QtgaPvISzW7iuvT+fWHIHXl0XFn7UkKtwEtiC3
         NEV1u7XTA3qoLPgSVexQLyjGKWOrj/mr0PuCQUxsXBOsYAdGcxWaB/b+s5XkaPsJ0aQH
         3aSfH0QDhY3uJj9qM2Zb9QLCPVfbyAt43dOvF80/XiiHEKXNcY8uXEg0c5N994fK91TC
         sVEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114695; x=1796719495;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2cDKK2TPeYvZ9dT6ivRYDdJhV/bQ+prJZG/o+6aI68=;
        b=tHXQNk3SOmw/imEVj+n6SVQnKLc9y5QQo6qQq6vFbtfsx4FlkE6OehiCPDFWFH4yFo
         8iqxYY4J6vc/vJv/EYC3gMzvyIF2EvohdFlUBTp0mxLG42HTD1z5RVdPu4DlRLinwUyc
         9dU9+ElJG9ze8ezNGdRtp5QrS8dlBy2IHLk/XhZvTAngAITlRpZjx6gjyc72QhiPIDxV
         o8QBDw0tzTU/3k1x3mvIF/VBRTLrYTKlnQzmM+rXXNuHKxL1CetIA1uTmpyHxbpSwyYl
         +LzrozqvzUmCLQVKpRi49Zcf/YCuiXhUpK9Wa4xHyCvEQlfO4hXilP/5YcTtmL5aaB1v
         hoQw==
X-Forwarded-Encrypted: i=1; AL+hErFvznyBu4jyX1J/t+4tcKpV+/zHUp7qkxoIo+z8bBhk6FL4OXjuM7o+8KnnUUmLafpWBlOYmKS/F6GhOyeBAPCcJw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+uUf+jZrZYjvsdZiCXKow4b+EITKUD858UcitRwjpXXCbLOKBD
	tluroUzU/OXNmIxcgAZc1GcGzNgLi/cDUg0cKdlx/Knb3qSRlkDUvi3VMpPyc4JtVyE=
X-Gm-Gg: AZFdTZda8BlwSO21eauRIzyXv8fB+NgoHhnhtRaLIV7Q7DQEkDFqpAOn8QjXJlVy0Zn
	DJW/qETk7bSm1m0pTTRuIom7o19GJCYKMKzqUR1ltGcMu0uKG0vaCuBcKj8MDsyuPPT5NfVcYmk
	l3T/4KsAzoxAvsr5UhKPjl5i3bCwxCraJOO8Wbse+EJIqC/O8VEv2Mul2uYGWRZ4TNUoYmY1KUA
	bFDPi4ndYYFtbMJvP8/2SqAum69m5Byyd+D1+h0iIfvgTQ8txdhwpGBCvZwSzvJEWhvanD+0kQF
	TZODi/TY0cNvZDWsSZXGrh+qKJH+WSW3/7zirS/OxyTYDPde7pNKpr4Se3PnNwJ0FCOeYRSLqeX
	GkY51PyA62BOhOkNF7uy1j9ky/QT/O6h9jWqopZ5skeDRGRIMsLdNhtYVZYqrks7y1lJHl+Fjtp
	mqa1T/B6qOFDV3m7AqYGP5lGoMFNAPEfjKg4dpT2qHK8KEkdalJRytfdu9Mi5WKnw+o0w+IBRAR
	Q3DoRDRZr5vnFov4yElIJ3E86NPeRAv6RX6lDoGKx8bMxpCiF7Y0HS5WTqqTIN8YOVryUAyJa2Y
	x8u/yaB2NTkkpsJ4B35WCtzmyYuKj1Xf9It4kqNGhHx/K2k51FMv9EikfOzSlwWBxwmCb2TsJxj
	Qru7vy5uzvPi91zMP
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr259017085e9.8.1796114695226;
        Tue, 01 Dec 2026 00:44:55 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm607232135e9.0.2026.12.01.00.44.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:44:54 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 09:44:54 +0100
Message-Id: <DN99IRM92XVC.1ODL9PK76GTX6@smile.fr>
Subject: Re: [OE-core] [wrynose 05/17] rsync: upgrade 3.5.0 -> 3.5.1
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <cover.1794939400.git.yoann.congal@smile.fr>
 <99bf44ba0293c59b609db5bfb5fb3329536e644e.1794939400.git.yoann.congal@smile.fr> <1457096.1796107994491466466@lists.openembedded.org>
In-Reply-To: <1457096.1796107994491466466@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 08:44:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251696

On Tue Dec 1, 2026 at 7:53 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIPS=
 PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> Hi Yoann,
>
> Following the upgrade to rsync 3.5.1 on wrynose, do maintainers
> anticipate a further version update, or should we plan to backport
> (CVE-2026-119741) subsequent security fixes to 3.5.1?

We'd need to look at this closely:
* Is there hope that the futur upgrade is compatible with our stable
  policy?
* Is the CVE backport "hard"?

For now, the exception for the 3.5.1 upgrade was a one-time thing and we
must try to continue maintenance under the usual policy.

Thanks,

> Thanks,
> Darsh
>
> On Tue, Nov 17, 2026 at 11:50 PM, Yoann Congal wrote:
>
>>=20
>> From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
>>=20
>> NEWS: https://download.samba.org/pub/rsync/NEWS#3.5.1
>>=20
>> Compare log: https://github.com/RsyncProject/rsync/compare/v3.5.0...v3.5=
.1
>>=20
>>=20
>> - Refresh existing patches
>> - ldn support added [1] and add packageconfig to support
>>=20
>> [1] https://github.com/RsyncProject/rsync/commit/f0177d82a8fcbbebaac2bdf=
556f983160ae03988
>>=20
>>=20
>> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
>> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>> (cherry picked from commit 6367a867b6a6079bf83eeffcc8bca5f5ec22b7ab)
>> Suggested-by: Darsh Kelaiya <dkelaiya@cisco.com>
>> Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
>> [YC: The Yocto Project TSC granted an exemption to the stable release
>> policy for this rsync version upgrade, see:
>> https://lists.openembedded.org/g/openembedded-core/message/248203 ]
>> ---
>> ...01-Add-missing-prototypes-to-function-declarations.patch | 4 ++--
>> meta/recipes-devtools/rsync/files/determism.patch | 6 +++---
>> meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch | 6 +++---
>> .../rsync/{rsync_3.5.0.bb =3D> rsync_3.5.1.bb} | 3 ++-
>> 4 files changed, 10 insertions(+), 9 deletions(-)
>> rename meta/recipes-devtools/rsync/{rsync_3.5.0.bb =3D> rsync_3.5.1.bb}
>> (95%)
>>=20
>> diff --git
>> a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-funct=
ion-declarations.patch
>> b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-funct=
ion-declarations.patch
>>=20
>> index 5aed93e458d..1f1fc3f3b3e 100644
>> ---
>> a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-funct=
ion-declarations.patch
>>=20
>> +++
>> b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-funct=
ion-declarations.patch
>>=20
>> @@ -1,4 +1,4 @@
>> -From 64e62c659649593239ed39ed40a3ae689bf2d593 Mon Sep 17 00:00:00 2001
>> +From 56a785a7d964f797a786b2d5b75d9cee51b530b1 Mon Sep 17 00:00:00 2001
>> From: Khem Raj <raj.khem@gmail.com>
>> Date: Mon, 29 Aug 2022 19:53:28 -0700
>> Subject: [PATCH] Add missing prototypes to function declarations
>> @@ -63,7 +63,7 @@ index 889b57b..19e5e98 100644
>> int options =3D LOG_PID;
>>=20
>> diff --git a/main.c b/main.c
>> -index 6050d0e..45722c4 100644
>> +index ed6e554..b5f9448 100644
>> --- a/main.c
>> +++ b/main.c
>> @@ -250,7 +250,7 @@ void read_del_stats(int f)
>> diff --git a/meta/recipes-devtools/rsync/files/determism.patch
>> b/meta/recipes-devtools/rsync/files/determism.patch
>> index 2eea267bb2d..890275f6d7c 100644
>> --- a/meta/recipes-devtools/rsync/files/determism.patch
>> +++ b/meta/recipes-devtools/rsync/files/determism.patch
>> @@ -1,4 +1,4 @@
>> -From c4c9b52a864c3b9ff67771b9d881a78276448100 Mon Sep 17 00:00:00 2001
>> +From e784131e4ccbaf8ad7107d1f7a7f13da8c675827 Mon Sep 17 00:00:00 2001
>> From: Richard Purdie <richard.purdie@linuxfoundation.org>
>> Date: Sun, 21 Feb 2021 09:45:48 +0000
>> Subject: [PATCH] rsync: Fix a file sorting determinism issue
>> @@ -25,10 +25,10 @@ https://github.com/WayneD/rsync/commit/d3085f7add38a=
5cf833a0b31cb0637ff46c80f8d
>>=20
>> 1 file changed, 5 insertions(+)
>>=20
>> diff --git a/Makefile.in b/Makefile.in
>> -index 91807d6..c18b4be 100644
>> +index de24949..bb9bb27 100644
>> --- a/Makefile.in
>> +++ b/Makefile.in
>> -@@ -27,6 +27,11 @@ MKDIR_P=3D@MKDIR_P@
>> +@@ -28,6 +28,11 @@ MKDIR_P=3D@MKDIR_P@
>> VPATH=3D$(srcdir)
>> SHELL=3D/bin/sh
>>=20
>> diff --git a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
>> b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
>> index 4ff070ea3c6..59255d15e72 100644
>> --- a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
>> +++ b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
>> @@ -1,4 +1,4 @@
>> -From bab7abb3c7c1c1db8ef6c3084c1ffb5152f5bf1e Mon Sep 17 00:00:00 2001
>> +From 0e1f2aec0dbfc150013860b42b41645cebe236b7 Mon Sep 17 00:00:00 2001
>> From: Ross Burton <ross.burton@intel.com>
>> Date: Tue, 12 Apr 2016 15:51:54 +0100
>> Subject: [PATCH] rsync: remove upstream's rebuild logic
>> @@ -13,10 +13,10 @@ Signed-off-by: Ross Burton <ross.burton@intel.com>
>> 1 file changed, 54 deletions(-)
>>=20
>> diff --git a/Makefile.in b/Makefile.in
>> -index 801e864..91807d6 100644
>> +index 716171d..de24949 100644
>> --- a/Makefile.in
>> +++ b/Makefile.in
>> -@@ -265,60 +265,6 @@ conf: configure.sh config.h.in
>> +@@ -267,60 +267,6 @@ conf: configure.sh config.h.in
>> .PHONY: gen
>> gen: conf proto.h man git-version.h
>>=20
>> diff --git a/meta/recipes-devtools/rsync/rsync_3.5.0.bb
>> b/meta/recipes-devtools/rsync/rsync_3.5.1.bb
>> similarity index 95%
>> rename from meta/recipes-devtools/rsync/rsync_3.5.0.bb
>> rename to meta/recipes-devtools/rsync/rsync_3.5.1.bb
>> index d9a4884d96e..6b121ab1a87 100644
>> --- a/meta/recipes-devtools/rsync/rsync_3.5.0.bb
>> +++ b/meta/recipes-devtools/rsync/rsync_3.5.1.bb
>> @@ -16,7 +16,7 @@ SRC_URI =3D " https://download.samba.org/pub/ ${BPN}/s=
rc/${BP}.tar.gz
>> \
>> file://determism.patch \
>> file://0001-Add-missing-prototypes-to-function-declarations.patch \
>> "
>> -SRC_URI[sha256sum] =3D
>> "c7ffd1ef653e99540f661e47cb00b7f9cad1ee6b972399b16f93d672656e0d33"
>> +SRC_URI[sha256sum] =3D
>> "c55f9c9dc10fb8bec397b399a0fdded53cc9a2d8e30891bb0d63724d25c37bef"
>>=20
>> # Out-of-tree builds don't install the documentation currently
>> # https://github.com/RsyncProject/rsync/issues/846
>> @@ -28,6 +28,7 @@ PACKAGECONFIG ??=3D "acl attr \
>>=20
>> PACKAGECONFIG[acl] =3D "--enable-acl-support,--disable-acl-support,acl,"
>> PACKAGECONFIG[attr] =3D
>> "--enable-xattr-support,--disable-xattr-support,attr,"
>> +PACKAGECONFIG[idn] =3D "--enable-idn,--disable-idn,libidn2"
>> PACKAGECONFIG[ipv6] =3D "--enable-ipv6,--disable-ipv6,"
>> PACKAGECONFIG[lz4] =3D "--enable-lz4,--disable-lz4,lz4"
>> PACKAGECONFIG[openssl] =3D "--enable-openssl,--disable-openssl,openssl"


--=20
Yoann Congal
Smile ECS

