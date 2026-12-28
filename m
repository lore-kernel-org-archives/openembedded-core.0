Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28315.1798455541187868612
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:59:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=OK1IHaTT;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so47416675e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798455539; x=1799060339; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8qQr0hLGXPLzppYvMKlxs5V/Q/IwafyhmnxBJBWq3E=;
        b=OK1IHaTTQLsNgoHoJfZN1c04+ZnKP37VOemrriUWIhzWV9bsXGD+nmhgtYZ2BtQJWX
         LMZTRlcYJ0GUoYipVut0r1abLsfMu9sz6kRHiLHNPikYy+57V/xd3BiAnZEK1I9ewr9o
         0jOOy6M73JdKUwOzIB5WH+ZMoetuAhNr38Lj/zseBXFs7TmkboB7YtQhYMV136ZgN6qi
         CneO35HN6swBgyqjjk8pI5QasPpfwcnmPLP4etACL5KN0J/b2Un1etbmB4aWx0DRk7uT
         WZFpPafX1JSdtn6QXO/dN+I9Fqgke+5cRdc8nf1kmVqZsuosuOqryzCfAr1s4XafDZDQ
         sKbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455539; x=1799060339;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8qQr0hLGXPLzppYvMKlxs5V/Q/IwafyhmnxBJBWq3E=;
        b=LmodOsUFGttxAVZ/3redQR8KurPBYQsJpcRU0Sk8UqsA9Wzxcx01fQrkZ0MyDsTYUi
         3JJVt1FqfLQUukPqi+uoDUR24hmrGXG4sYnWURDL8MvTnuiCujBmpxHTnnn/sSA9eH5q
         VIDqj2v5G1lOWRT4042wU9VmL7CL6P0Dc3r9JvknBuEa0kJi7mqy9arXpBzOErwAvE4y
         FfE993ooWvOCKqFZioTYyIY8gJfnfX4uvh7sPkSBjMzvFhbPB7jF4AOVqS80egky2uPl
         hfA+bCKfxoUQ7cCRbr9bdo4khCke5h9JHr3RhajEjb2EEOOzAyIBKc69TWEbiZW27IgA
         InJg==
X-Forwarded-Encrypted: i=1; AL+hErFF/1phXRHUUeQk2VBczHMbcTAUc7SKnbXuSfIOPxKk4h44bR9V1NZgjzWGSXoRvoqqiay75gKVNew5GHik3vUrAg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHOFlEnk+lFPodjrXa6bqHLUt15T6OP8RifH6AaPlbneAhigOjG
	8TT72/UpBz9ETVKwji9Yq1DM/YYwjyguh/sKwPy8x8DgzukGJDIB36Idoqu6uQ1uY80TUIbXWe+
	JBOx20B8=
X-Gm-Gg: AZFdTZcXprTNq1rWdFior07V6h4u+aGq3YcYJ4Lp9mWO2lqF2U1uK82AjNKFN162+lW
	rql9BMioVkNc9ImbrsQZFTiDxa8DMbco6l1k+YSVPRT2TkntsBWo/sUM6WZmXkDob6zBs56F+mc
	3llEzES9IyWYCTRF4MQfAxZcERgZCw/ticwK0mtDWbIVucf9v4jBho8KzlJUHTxsycC6VEOmPPh
	IwMTBh96wpLxMOb4VN74Bw6GqnjNc7v+6QNll22CA8tmvk71TsGVLfNCi7y/WqbzJl/yV2zCNX/
	78VD58t2WHzcv9nt3SWzkwOo4hXa+qj4AJAdmmeKqR6niCGAj/gu6Aaylie+zu9HcE8w2rbRIYU
	5qcW5iX0PLWaw01MSVrud7g3lJh1a1TEAM1XVJCs828o7JQgVqGSFPqOL1cHPSIg+F5wQ+jCNq6
	yhTqalM/lQfhhAX4/fo2NTAPzMIjg5fRgvZRRoHVf3pJ0/zPunelE4cBVltn7K4yGGwRcjafxKp
	rhjl62pdE7442LMR7whRogs1Z2zUVYtVxeAFLDNO/h2mbiy0C/VIo89zy234EEuFDCxK6hb+WwM
	B00/8VGq0TIKhv0F5nFIjAoedGpsTa3fCA0AowT1lInlYeJ83WR2GMPd6xpSiv8t/pXgJs4K843
	Sq/ds79oAV6tAStmiLid+9LNEmBPmj3/CzDQR3g==
X-Received: by 2002:a05:600c:4183:b0:4bd:912e:4f43 with SMTP id 5b1f17b1804b1-4bdcce55da3mr211018505e9.4.1798455539658;
        Mon, 28 Dec 2026 02:58:59 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm47722835f8f.31.2026.12.28.02.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:58:59 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 11:58:59 +0100
Message-Id: <DNWBA4UNS9LL.T4Q7VQHJTAOK@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][wrynose][PATCH 1/2] expat: fix CVE-2026-115506
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261125063309.3652971-1-dkelaiya@cisco.com>
 <20261125063309.3652971-2-dkelaiya@cisco.com>
In-Reply-To: <20261125063309.3652971-2-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:59:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253758

On Wed Nov 25, 2026 at 7:33 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport early entity-expansion accounting [1], identified by [2], to
> Expat 2.8.3. Compute expanded entity sizes before processing their
> replacement text so amplification attacks are rejected earlier.
>
> Normalize the projected XML_Char-unit count to bytes and reject
> multiplication overflow before checking amplification. The upstream
> preflight also undercounts XML_UNICODE expansion; add a regression
> requiring rejection before character data reaches the application.
>
> Include the following prerequisite changes:
>
> Add internal testing visibility [5] so the upstream regression tests
> can exercise private entity helpers.
>
> Extract shared XML_Char string helpers [6], add bounded comparison
> [7] and reusable comparison [8], and retain their unsigned-short
> comparison corrections and tests [9].
>
> Pass explicit hash-key lengths [10] and introduce bounded lookups
> [11], including the unterminated-key correction [12]. The entity
> scanner uses these lookups to resolve names within replacement text.
>
> Include the CDATA, comment and processing-instruction correction
> [3], which upstream specifically requires for backports [2].
> Reference-looking literal text in these sections must not be charged
> as entity expansion, including when sections are adjacent.
>
> Retain the entity testability changes and regression tests [4].
> Preserve Expat 2.8.3's checked int entity lengths and XML_Bool fields,
> and the parser-reset behavior from the CVE-2026-113351 backport.
>
> Represent the six upstream merges as first-parent diffs while retaining
> their original commit messages.
>
> [1] https://github.com/libexpat/libexpat/commit/c30145b28632b31f805d57f98=
38ba36b8db99367
> [2] https://www.openwall.com/lists/oss-security/2026/11/02/6
> [3] https://github.com/libexpat/libexpat/commit/b665010ec7adb64933269df97=
0a71e581f0d92d5
> [4] https://github.com/libexpat/libexpat/commit/512af15da9dfdf7675a11af59=
5f773c139daa7cc
> [5] https://github.com/libexpat/libexpat/commit/18a2b8a35ef64ec9582735ffc=
a2406df024bf641
> [6] https://github.com/libexpat/libexpat/commit/ed8c49ea053085637517347b8=
675f92bda229b6f
> [7] https://github.com/libexpat/libexpat/commit/b109672486e11e12b4eae11e6=
077a41dbdf93e9b
> [8] https://github.com/libexpat/libexpat/commit/88fa70b30ae6115d80517c471=
0e4e63ef06e9c88
> [9] https://github.com/libexpat/libexpat/commit/a824e920f3d3d77930d7897c8=
0b6925a6733aebc
> [10] https://github.com/libexpat/libexpat/commit/b5ba797dfc133e5fec69aa8c=
8da36e1ffb5d6fc0
> [11] https://github.com/libexpat/libexpat/commit/f386135b74895ccd8a6ef763=
1a57a7ae7a102deb
> [12] https://github.com/libexpat/libexpat/commit/7069bd21df45d55f47425ef0=
926a77326da9acd8
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
>  .../expat/CVE-2026-115506-dependent_p1.patch  |  33 +
>  .../expat/CVE-2026-115506-dependent_p2.patch  | 297 +++++++
>  .../expat/CVE-2026-115506-dependent_p3.patch  |  61 ++
>  .../expat/CVE-2026-115506-dependent_p4.patch  |  95 ++
>  .../expat/CVE-2026-115506-dependent_p5.patch  | 240 ++++++
>  .../expat/CVE-2026-115506-dependent_p6.patch  |  57 ++
>  .../expat/CVE-2026-115506-dependent_p7.patch  | 106 +++
>  .../expat/CVE-2026-115506-dependent_p8.patch  |  60 ++
>  .../expat/expat/CVE-2026-115506_p1.patch      | 815 ++++++++++++++++++
>  .../expat/expat/CVE-2026-115506_p2.patch      | 255 ++++++
>  .../expat/expat/CVE-2026-115506_p3.patch      | 701 +++++++++++++++
>  meta/recipes-core/expat/expat_2.8.3.bb        |  11 +
>  12 files changed, 2731 insertions(+)
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p1.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p2.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p3.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p4.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p5.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p6.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p7.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-depende=
nt_p8.patch
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506_p1.patc=
h
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506_p2.patc=
h
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506_p3.patc=
h

Hello,

See blacksail thread:
https://lore.kernel.org/openembedded-core/DNWB7I1Z9PBZ.18EAW76JKA5J8@smile.=
fr/T/#u

Regards,
--=20
Yoann Congal
Smile ECS
