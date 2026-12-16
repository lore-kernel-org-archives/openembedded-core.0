Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7761.1797459108197842214
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 14:11:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=b+bmXXP5;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso1046775e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 14:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797459107; x=1798063907; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5RJpDHI/t2XZYsxJSZ9TManMykZsrfCLW/ZHWxLs4+U=;
        b=b+bmXXP5OeJw/1/ltgvz+3lzb6I1zwlwbfDlZhn7aul6/azc9m+hhdrJ/qVgRG4HFT
         UzWe0XaRvQ8fLM1zdwAcFL06L1/qviVtaWMqftmhpnE8WtlZh3HNHb5jojsvbLz1fEQO
         qoCYClz3rj3IhT8kg3xmi6JP8X6VtgVTMViV/L7lISakzvkeiz4YXmFWIjwjYw/YKx0A
         wGqmTxpKuvoEucWtp2z34TcedYc8q7q5lwAbhe18qSeipWvrLYylrfm/VfC5yzAXdTZ7
         7jD/gbzPUfHqsBb4CaUs94NFfMWadWsEsa36FI1XxflgtZmT8eCBteVkEoNg8PoBXqG5
         XMtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459107; x=1798063907;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5RJpDHI/t2XZYsxJSZ9TManMykZsrfCLW/ZHWxLs4+U=;
        b=ipBINw8hOfADi/e7ezXMKV2pep9fbZV7cHNM/I0GnAe2K3ESPS4SJRndP0T/TbelBg
         HHuEU9ReYy+OtG9GuELaZtUr7bIgcQQSJbrneTUS4mnpBk7cr3kD9OT5VqYJDHI9GEQn
         FqBhcWt7+49NtRPSNhd0olFaaOkxVNfcVJIF/sAukHO65W+ZXHIZTTA/2gGsS1mMYbDd
         GZAIw9ZlBr9LDbdH1VBMY0eCtaBlql7oCFpTd/ZZgFAXeOCZVlvKBw5npE05gTv2zLtu
         6uzQGAlu6FOkLgE8h4i+L07qGWfd/2QFfqbbzFwDzKrAit9GYR94kjMnQxCfHe9pLZez
         x/vg==
X-Forwarded-Encrypted: i=1; AL+hErFOfF+HhknVI54SBcWbj86vqk2yix/tlIelZpH5rAARF0CFihRZ85pQf1E1ugc+ycysFfNMbPD6ccSlY+C7wJOuDA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uH81GlzNk0/Y5Ap1VhpFN54PjcI66k+rLQkhscUf1X8/AKR04DW
	kWCtolgbUeHakO2QxWwkBl1kywR20DLEnNVbbJcH+mpqT0WAc3I7sHo7HD80Bat/TQg=
X-Gm-Gg: AZFdTZdrQuNmUnOOGDLqDztE+YDgWnSXxdo0agsoUHH24U24Ct5lvGnskShtZKeBaFN
	8zy/6R+AJLea91+fTtOfvntbG3zag+kIyfOV6GoIg2xvy1v6OcJ6QFFTLNJDmhe6Us99VbA3OZ2
	86if2+eyhLecXZb63Y0PkA5Ij+unPsbN/Gu7OYf0ZhqQO0GaBgiE8MQyJzppkSdt8suOYbx4gqV
	f77b5jOdoUCSVo7Frg19xYZTL2TP7o21ObueHHxjgcKEouX37Zah6VCJrZOVvO+7/QsBmyitipE
	YvBRvn1jaVJkLhUsdSsql7LikgFL+HSKgRrufgdQ0/ckRfvR7l0B5m+U/YkQQBHoI5dFzJeMU02
	BRtHwqjNSUFdLaoAN6jc6ZOc+DB5sBKPOsTwsrFQrIcRN3f6o0qoVYQBmfN6zC6MCyFUweMSPBY
	FGVnn00g4dmzPnM7DDo4j2jmWmBwYpC8JodYF8BH3rQUu076lSRiviril/tBgNdi6pIg7DMgle8
	dfdQBmI47sbBFFidcgZXI3V4xN18LwLZk7dkSYt1UVNMsZ4zD1lDZezqGEyib8XLym0lWVpKgvQ
	hH8Xi1Ur/kjkoPpvoer+/QOxOPt6zubV0JPBw6PjRWe2owlnCQQHwD6aj5FQ7ikClulnQpSrteO
	YuXAGrtUZc4XOLv9FwjraCofKIDF7USC8UZ/Ufw==
X-Received: by 2002:a05:600c:699a:b0:4bd:9135:5a95 with SMTP id 5b1f17b1804b1-4bd92c778cemr82554785e9.2.1797459106627;
        Wed, 16 Dec 2026 14:11:46 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd99a03314sm17012635e9.3.2026.12.16.14.11.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 14:11:45 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 23:11:45 +0100
Message-Id: <DNMI2PKBYGPN.W43LKEUJRTPU@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH] go: upgrade 1.26.11 -> 1.26.12
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <peter.marko@siemens.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261208230817.305327-1-peter.marko@siemens.com>
In-Reply-To: <20261208230817.305327-1-peter.marko@siemens.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 22:11:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253122

On Wed Dec 9, 2026 at 12:08 AM CET, Peter Marko via openembedded-core wrote=
:
> From: Peter Marko <peter.marko@siemens.com>
>
> Upgrade to latest 1.26.x release [1]:
>
> $ git --no-pager log --oneline go1.26.11..go1.26.12
> 2bab7dd732 (tag: go1.26.12) [release-branch.go1.26] go1.26.12
> 51a5d9a5b9 [release-branch.go1.26] mime/multipart: don't pin a large cont=
ent-disposition header
> 96d7537b57 [release-branch.go1.26] all: avoid excessive allocations in MI=
ME media type decoding
> 324647e6fd [release-branch.go1.26] crypto/tls: add tlskex and tlsauth GOD=
EBUG settings
> 540fc00cf9 [release-branch.go1.26] cmd/go: require ML-DSA signature along=
side Ed25519 for sum.golang.org
> d6847a3f04 [release-branch.go1.26] crypto/tls: send P-384 as the 2nd defa=
ult key share
> 71d07114da [release-branch.go1.26] cmd/compile: mark the x86 SBB carry-ma=
sk ops as clobbering flags
> 41833847e6 [release-branch.go1.26] all: update x/net
> f7c0b1ac90 [release-branch.go1.26] cmd/go/internal/work: allow embedded L=
LVM bitcode sections and honor CGO_LDFLAGS_ALLOW
> 892ebcec7f [release-branch.go1.26] cmd/compile: preserve loop-carried boo=
leans in phiopt
> aedafce575 [release-branch.go1.26] cmd/compile: don't mark type:.* helper=
 symbols as used in interfaces
> 39b50052f3 [release-branch.go1.26] net/http: avoid using HTTP/2 for proxy=
 connections
> c5f3870a10 [release-branch.go1.26] lib/fips140: re-seal v1.26.0
> c55cfe990d [release-branch.go1.26] crypto/internal/fips140/aes/gcm: fix c=
txt load/store for short tags
> 297a22e53e [release-branch.go1.26] time: use the real year length when ex=
tending past the last transition
> 549a286fdf [release-branch.go1.26] internal/poll: fix synchronous WSASend=
Msg byte counts on Windows
> c51f95634b [release-branch.go1.26] internal/fuzz: fix race between contex=
t deadline and error suppression
> 75585ec78c [release-branch.go1.26] runtime: crash if a Windows exception =
is dispatched below the goroutine stack
> 2e1162c4b1 [release-branch.go1.26] net: preserve IPv6 zone in Resolver.Lo=
okupNetIP
> b5afa5a78e [release-branch.go1.26] runtime: fix g0 check in racecallbackt=
hunk on amd64
> 96ba26f6eb [release-branch.go1.26] internal/runtime/gc/scan: require popc=
nt for x86
> 491637b0a4 [release-branch.go1.26] html/template: document safe uses of J=
S interpolation
> 8d361cdc59 [release-branch.go1.26] cmd/internal/fuzztest: limit GOMAXPROC=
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
>  meta/recipes-devtools/go/{go-1.26.11.inc =3D> go-1.26.12.inc} | 2 +-
>  ...binary-native_1.26.11.bb =3D> go-binary-native_1.26.12.bb} | 6 +++---
>  ...oss-canadian_1.26.11.bb =3D> go-cross-canadian_1.26.12.bb} | 0
>  .../go/{go-cross_1.26.11.bb =3D> go-cross_1.26.12.bb}         | 0
>  .../go/{go-crosssdk_1.26.11.bb =3D> go-crosssdk_1.26.12.bb}   | 0
>  .../go/{go-runtime_1.26.11.bb =3D> go-runtime_1.26.12.bb}     | 0
>  ...09-go-Filter-build-paths-on-staticly-linked-arches.patch | 6 +++---
>  meta/recipes-devtools/go/{go_1.26.11.bb =3D> go_1.26.12.bb}   | 0
>  8 files changed, 7 insertions(+), 7 deletions(-)
>  rename meta/recipes-devtools/go/{go-1.26.11.inc =3D> go-1.26.12.inc} (90=
%)
>  rename meta/recipes-devtools/go/{go-binary-native_1.26.11.bb =3D> go-bin=
ary-native_1.26.12.bb} (80%)
>  rename meta/recipes-devtools/go/{go-cross-canadian_1.26.11.bb =3D> go-cr=
oss-canadian_1.26.12.bb} (100%)
>  rename meta/recipes-devtools/go/{go-cross_1.26.11.bb =3D> go-cross_1.26.=
12.bb} (100%)
>  rename meta/recipes-devtools/go/{go-crosssdk_1.26.11.bb =3D> go-crosssdk=
_1.26.12.bb} (100%)
>  rename meta/recipes-devtools/go/{go-runtime_1.26.11.bb =3D> go-runtime_1=
.26.12.bb} (100%)
>  rename meta/recipes-devtools/go/{go_1.26.11.bb =3D> go_1.26.12.bb} (100%=
)

Note to self/tracking info: "go: upgrade 1.27.4 -> 1.27.5" should go to
blacksail first, before this one can go in wrynose (same CVEs fixed).

Regards,
--=20
Yoann Congal
Smile ECS
