Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.48332.1797852623206860879
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 03:30:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=FCH/DVUu;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so37363775e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 03:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797852622; x=1798457422; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sdi7M2MPhpZNNIZEiodBntCmzpomrPBft8+oxBdV+MI=;
        b=FCH/DVUu02O7ITPONDjGJp9LhHJkyyGVQMfPP/n+iXjmDOHFd6VxNWJpg+mzAO4PX9
         DPqNlggWtr4gz4dZQHKcbTiQPnDgjEgXXgzVf8ANhAq5gVruj4L3dA9DcDvw7yOLACZ3
         PF79/qlY66ZR74p1u6cyJGcb2fOoHsZLmPWIAD1llsO72tsSXO7q/IsEynyieE9QQOj5
         elpnTyMpsRshmklW4F+I98DOIdDrQo4DZRkgmpiqZu6u4CVN5zbEzuAgV7yMnpRhDj5Z
         yCAqbVtXl5KSej5Wf7Ma+i3Fi9NiLvodW5gC9mlF6qlAXzLnaxhDmzrEkuWAfR38ZNs2
         itXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852622; x=1798457422;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sdi7M2MPhpZNNIZEiodBntCmzpomrPBft8+oxBdV+MI=;
        b=eEsnT7Uprg2FiBm1SHWOgcr+ZTwmes+QZl1GtP3BsDIULrBUR4H2djuqJ885caxgwg
         Qelnr1g1PJikoDm04KqdoAFDT6JPzxkrC7kk9J3noJ12z5S4aU/I+wnUlerdrAw+dR1C
         JPWrT1ZTtqlwuDNgtxREwM+bVk+kJ6CT+qQyLyiXDYCg+KcMDHUjCqnfb4g04QBwgpja
         AuKxfmvMvEypMBDeovjDh1L+ZxeHS0OJSrVK0+gItcbe1wwbZrHGWELzm5UKabIzWby8
         potue2zERnLjjj5vn3nwj6Ug9Ci/eV+jZMJYxKe1XEZ/ewQGHDk3BiwZ7+sjGRHG6hH3
         yhGw==
X-Forwarded-Encrypted: i=1; AL+hErEl9nfqJcfdQIR5Ap4HdkL4OxkFfvg1SHEPxpTmdOUbMVtH0+fFqEzUOshJzTC46XnvgeEOpJUElTNx9FhuT/zbRg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGJFNxGmcuW9DwFm8v8NqqFxlhirSmOv5HI6/dRC4fOdCCTRmVv
	pIHwog+h9o5MoVBEueMgihqGaIIg/Npg6JroCs+j4F5l9BPuD9DYX4RRi1dejCTo32E=
X-Gm-Gg: AZFdTZchfp5w/3JKD92on6+3AYhhrC7UlnMBFAusvz+UPIVWmTJp3VUcnYr/REtIFHz
	bRRwlX4KVDz1E6MNRdZUeHGb4xFHLaUAt8zaxVLk6rz5ghjDpvYsca5k3Z4qgoSdhY4lz1vR7kF
	psonPp05eqM1DKxi/3Zq19rBZTaLjWnfFg7q+sMf0YGuvEDZcrwWlf/omP4GwIBqrUv+7LemPZ2
	ZU8ttR4iJ7oMqG23J/KUy8kJ5rkysekSGjXwiHHiGyccAOYsRskdF+b6nu1gm4aGjfBa+CKnTdt
	O+sUgyGrhpu0K2G1ZO1WbbMC15n1z0JvLdt+RUTK9wzSpngCICuesYbT7mr8IboJOZS7jHuwtuC
	tCh2kwdxvBeMCxLthRwUaq7kWR+CbTlA5/KGxUQ7nl0hCa0bT2HGam/OtMbmnfmHRvJJ9WsKdcm
	f851OpQRXb8P4VXVakUw3A6aKbmf3vUH3ZYmJw7KHtuddycThBQi6zEKa32dokZeBZj9WE0XKOp
	gYn6ck2wDGlecBlhUF+hlB8/8bGBPDCtpzDNIWUxuox8pMTCKtkPdR2y5mhpw9n3iAX+KrsoRVA
	LaJZ4fEPRQMuvnnTYbj74KT7EPVZJqywDrPrOJQ6Elb8uOTwfVJHRm0xexrgNEZ+eXThVHL4DBV
	lUo1+k5rqplZ2E6QP4rTCivjSA+qtkRp7bfo/Ng==
X-Received: by 2002:a05:600c:621b:b0:4bd:ca5b:aa59 with SMTP id 5b1f17b1804b1-4bdca5baae2mr15309495e9.32.1797852621571;
        Mon, 21 Dec 2026 03:30:21 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm208215315e9.3.2026.12.21.03.30.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:30:21 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 12:30:20 +0100
Message-Id: <DNQDKBQYY3BO.1CXFLROR3O316@smile.fr>
To: <peter.marko@siemens.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [blacksail][PATCH] go: upgrade 1.27.4 -> 1.27.5
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261208230809.276629-1-peter.marko@siemens.com>
In-Reply-To: <20261208230809.276629-1-peter.marko@siemens.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 11:30:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253458

On Wed Dec 9, 2026 at 12:08 AM CET, Peter Marko via openembedded-core wrote=
:
> From: Peter Marko <peter.marko@siemens.com>
>
> Upgrade to latest 1.27.x release [1]:
>
> $ git --no-pager log --oneline go1.25.4..go1.27.5
> f5502b774a (tag: go1.27.5) [release-branch.go1.27] go1.27.5
> 5c615f1922 [release-branch.go1.27] encoding/json: avoid repeated error al=
location with legacy error semantics
> 745455bd57 [release-branch.go1.27] mime/multipart: don't pin a large cont=
ent-disposition header
> 8a8c5db08a [release-branch.go1.27] all: avoid excessive allocations in MI=
ME media type decoding
> 43b35d771f [release-branch.go1.27] crypto/tls: add tlskex and tlsauth GOD=
EBUG settings
> 6990a1564e [release-branch.go1.27] cmd/go: require ML-DSA signature along=
side Ed25519 for sum.golang.org
> 7ca1705cc7 [release-branch.go1.27] all: update to x/mod@32bf2f0c693c
> 4effeb71df [release-branch.go1.27] crypto/tls: send P-384 as the 2nd defa=
ult key share
> bab3014a73 [release-branch.go1.27] cmd/compile: mark the x86 SBB carry-ma=
sk ops as clobbering flags
> 70aa2e61ab [release-branch.go1.27] net/http/internal/http2: avoid O(N^2) =
in trailer deduplication
> 024d24088d [release-branch.go1.27] all: update x/net
> bd387375b4 [release-branch.go1.27] cmd/compile: don't lift unsafe.Pointer=
 arithmetic out of loops
> 5338398826 [release-branch.go1.27] cmd/compile: preserve loop-carried boo=
leans in phiopt
> 7d1fe13ff3 [release-branch.go1.27] cmd/go/internal/work: allow embedded L=
LVM bitcode sections and honor CGO_LDFLAGS_ALLOW
> d1ec018352 [release-branch.go1.27] cmd/compile: don't mark type:.* helper=
 symbols as used in interfaces
> aa590a2a20 [release-branch.go1.27] net/http: avoid using HTTP/2 for proxy=
 connections
> 7c2c79927e [release-branch.go1.27] lib/fips140: re-seal v1.26.0
> e6b4b0d25d [release-branch.go1.27] time: use the real year length when ex=
tending past the last transition
> 349bfcba78 [release-branch.go1.27] internal/poll: fix synchronous WSASend=
Msg byte counts on Windows
> 5ba25b2833 [release-branch.go1.27] runtime: crash if a Windows exception =
is dispatched below the goroutine stack
> d7bf4a44ab [release-branch.go1.27] runtime: fix g0 check in racecallbackt=
hunk on amd64
> ca44beb398 [release-branch.go1.27] net: preserve IPv6 zone in Resolver.Lo=
okupNetIP
> 43abad21ac [release-branch.go1.27] encoding/json: fix UnsupportedValueErr=
or.Value for cycles
> 92cafb7c53 [release-branch.go1.27] encoding/json: fix Indent with a non-s=
pace prefix or indent
> 78eb63f21c [release-branch.go1.27] encoding/json: document `embed` tag op=
tion
> 1239208fcd [release-branch.go1.27] html/template: document safe uses of J=
S interpolation
> a2b694624a [release-branch.go1.27] cmd/internal/fuzztest: limit GOMAXPROC=
S for 386 subtests
>
> Fixes CVE-2026-97053, CVE-2026-97044, CVE-2026-97050, CVE-2026-97049,
>       CVE-2026-97048 and CVE-2026-97047.
>
> Release information: [2]
>
> [1] https://github.com/golang/go/compare/go1.26.11...go1.26.12
> [2] https://groups.google.com/g/golang-announce/c/m-SiZ8ZdQyI
>
> Signed-off-by: Peter Marko <peter.marko@siemens.com>
> ---
>  meta/recipes-devtools/go/{go-1.27.4.inc =3D> go-1.27.5.inc}   | 2 +-
>  ...o-binary-native_1.27.4.bb =3D> go-binary-native_1.27.5.bb} | 6 +++---
>  ...cross-canadian_1.27.4.bb =3D> go-cross-canadian_1.27.5.bb} | 0
>  .../go/{go-cross_1.27.4.bb =3D> go-cross_1.27.5.bb}           | 0
>  .../go/{go-crosssdk_1.27.4.bb =3D> go-crosssdk_1.27.5.bb}     | 0
>  .../go/{go-runtime_1.27.4.bb =3D> go-runtime_1.27.5.bb}       | 0
>  meta/recipes-devtools/go/{go_1.27.4.bb =3D> go_1.27.5.bb}     | 0
>  7 files changed, 4 insertions(+), 4 deletions(-)
>  rename meta/recipes-devtools/go/{go-1.27.4.inc =3D> go-1.27.5.inc} (91%)
>  rename meta/recipes-devtools/go/{go-binary-native_1.27.4.bb =3D> go-bina=
ry-native_1.27.5.bb} (80%)
>  rename meta/recipes-devtools/go/{go-cross-canadian_1.27.4.bb =3D> go-cro=
ss-canadian_1.27.5.bb} (100%)
>  rename meta/recipes-devtools/go/{go-cross_1.27.4.bb =3D> go-cross_1.27.5=
.bb} (100%)
>  rename meta/recipes-devtools/go/{go-crosssdk_1.27.4.bb =3D> go-crosssdk_=
1.27.5.bb} (100%)
>  rename meta/recipes-devtools/go/{go-runtime_1.27.4.bb =3D> go-runtime_1.=
27.5.bb} (100%)
>  rename meta/recipes-devtools/go/{go_1.27.4.bb =3D> go_1.27.5.bb} (100%)

Hello Peter,

FYI I fixed typos in the commit message:
-    $ git --no-pager log --oneline go1.25.4..go1.27.5
+    $ git --no-pager log --oneline go1.27.4..go1.27.5
-    [1] https://github.com/golang/go/compare/go1.26.11...go1.26.12
+    [1] https://github.com/golang/go/compare/go1.27.4..go1.27.5

Thanks!
--=20
Yoann Congal
Smile ECS

