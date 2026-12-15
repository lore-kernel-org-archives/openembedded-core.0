Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.97911.1797333330862217867
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 03:15:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jIWBJgR/;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so3119265e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 03:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797333329; x=1797938129; darn=lists.openembedded.org;
        h=in-reply-to:references:subject:to:from:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHMuxV3FqTmOmiZPdavXNb23IwlimntilL0uEdEGuho=;
        b=jIWBJgR/YS9ePAkywW2J//8THREupM34sif9zDIpbTAiesvxexA6wEkPiLtb6kmOOy
         h5DDTAzM5vX39AITI0gXbUNNlWWDycrFBlfsjusf8E1uyPMc1JrjWp69cnJKKAtAXr6l
         EyIrloua5A15j6oO8+LwCVUMo5mPkJnwcb3RQnDei1oRmgzh2Y1TifU50bsU7A9EBa5N
         4qSYqSRW8KH5FNmTFgRRG5P9T01RLpeIn8vb7HvB3GQnqTDAHPji/+ydAsHlHb41aZs9
         gxBWc262EFVNL0X3KDdI+CWUPjsHYCO1QKmJv9jU6bO03TSBOT7QlClxTXHtLwVL2JBQ
         Mp1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333329; x=1797938129;
        h=in-reply-to:references:subject:to:from:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WHMuxV3FqTmOmiZPdavXNb23IwlimntilL0uEdEGuho=;
        b=ycGh6rQhCtbykf0Qqb9D3gZAZuOnwCXCSPFISpGSih7kGFWyuRlomoQlbNjARCjnyK
         9Q5v5koVVEJ33itQ5+ZMRZY8dy3pfXGP46dY7uppoUwsKpM4TUTNdff/FcdAq1oVs/Tl
         uutecUR9sSvA7619nRHiDj7ESB4W2dGzMLiOfyrGy/GhORBpkM7TTa5e+IV5Pp1PiuN+
         ZRy1skeE5jcWhPEvupRWGZZCpMQo+K/FmJgQRMptWEQ7JJJitwW/11eK5sr9WmLweZGP
         3KKRfrlsMBqXpRcQQNMQYLGLvv8BiN8yK9Lhkeg4UMU1PRpuoO0ZXb5NjcfnZWavXlyM
         V1TA==
X-Forwarded-Encrypted: i=1; AL+hErHxwdp6YGOCCQ38RX+D3ri42y42prp5byXojnmiPp7UYnGgtC83wWKLKiBebBAeQN1iTQmq9AU6ZRGarLJZGkLhkQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHgG2NfKalzmFZM6VfTHSdCFSmeePXokWZF/GqxEY/eckSAgapi
	OVzEEO7tYbDg4XCiSW35eTVNbxKVA4hyy54bNF2BYffvCCa7bJ+XKJCwxQAl0BeDIBM=
X-Gm-Gg: AZFdTZccTdLmdCBlR05E1DgrqdMa8+ayO5FQ4kY+v3SPVT3LVkJBDdh6cSUtNAsXOxX
	NbtkAoAn5hY26k90g0jzlJ+pSkIkxpcd3tAJ/K456eiACJDPI69G8w76plz7LJ4/TXC2ej/LYnp
	nKYxl00bK8WWzU5IYuJ3RghuSf8hK8m9KJwx0N6N/rT7AwTHktffASME2SuJWqfm0OuJQhQ2fFA
	CeSaK5nBmi2xk+YH0AkNVaVdGWlaQS3/U0C6hibHToy1Qn9LQb3XY3rx9fvJNo3oebUiW7lPlOY
	OKvKAs/G1623pMeZnkknzUuL57mhGS3ECBYMnSUVQUqauZpdvsJDBY++yXE0T3F7Aprf3CYBfXg
	orbrYqMp//ZjqpHtWRliiRiNdaZQxtyogeU8Db0xkkGePayoUc9fy+7VLkWXSiS30OaUvwpKPwo
	rUJkESQv1JI8UV+wJ4i//vmyrqIkjC+R5shJYHElkMye5Y5zX+wqNMgPs1pgRMdi/BItfgLHAIy
	/XAZFC3wkyxgEz3s/q7CxJ86ByLL+1W/D0nN4ZXATI48Y94wrECJCYlXk/bBwOw6ps53R0ottC4
	OXBj28Fdf2svP/jAPmWJSYwtt7BD3nuMWaY2ChkeLIM2SwwirXXG44Pmgl3ePX0tJZxVUOVSi9+
	nYLJRw3oQ3ZAUJslwQlo9hplb2e4flAIuK2A=
X-Received: by 2002:a05:600c:64c8:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bd8c5072f8mr27101765e9.32.1797333329132;
        Tue, 15 Dec 2026 03:15:29 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm47979935e9.13.2026.12.15.03.15.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:15:28 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 12:15:28 +0100
Message-Id: <DNL9HOAT7S2X.5HWXBUJY1YGG@smile.fr>
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <peter.marko@siemens.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [wrynose][PATCH] glibc: stable 2.44 branch updates to
 c35a0335ca
X-Mailer: aerc 0.20.0
References: <20261205221742.1706473-1-peter.marko@siemens.com>
In-Reply-To: <20261205221742.1706473-1-peter.marko@siemens.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 11:15:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252875

On Sat Dec 5, 2026 at 11:17 PM CET, Peter Marko via openembedded-core wrote=
:
> From: Peter Marko <peter.marko@siemens.com>
>
> Update SRCREV to pull the latest fixes from the upstream
> release/2.44/master branch, including fixes for the following CVEs:
> * CVE-2026-121757 CVE marked in commit message in commit list below
> * CVE-2026-121758 (https://sourceware.org/bugzilla/show_bug.cgi?id=3D3477=
4)
> * CVE-2026-124024 (https://sourceware.org/bugzilla/show_bug.cgi?id=3D3491=
4)
> * CVE-2026-126765 (https://sourceware.org/bugzilla/show_bug.cgi?id=3D3499=
3)
>   per https://sourceware.org/git/?p=3Dglibc.git;a=3Dcommitdiff;h=3D41a489=
d0532d145601f74809a03f8c3df971a0b6
>
> Commits between the old SRCREV (124e9adcd4) and the new SRCREV (c35a0335c=
a):
>
> c35a0335ca CVE-2026-121757: Avoid advancing read pointer twice on UHC/CP9=
49 decode error (bug 35016)
> 132ffa0884 nptl: Release robust mutex after trylock returns ENOTRECOVERAB=
LE (BZ #27458)
> 33dd058451 iconvdata: IBM1390/IBM1399 encoders read past input bounds (bu=
g 34914)
> 3492f4475f math: Sync erfc with CORE-MATH ac1993d8 (BZ 35052)
> 41a489d053 Add BZ entries for recent commit to NEWS
> 5ff53c9b1a math: Do not set signgam in lgammaf@GLIBC_2.23 (BZ 35053)
> b42da6510f math: Sync tgamma with CORE-MATH
> 531a682fe3 math: Sync lgamma with CORE-MATH
> 8f86c00093 math: Sync acosh with CORE-MATH 887cab6f
> 95a049c9ef posix: Fix double free after allocation failure in glob (BZ 34=
993)
> 87b31f8ef8 powerpc: Fix stack buffer overflow in loader error messages (b=
ug 34541)
> 7d08e832e8 elf: Consume hex arguments in _dl_exception_create_format leng=
th pass
> e7879481b6 Fix resolved bug list indentation in NEWS
> b259708f86 Add a few BZ entries to NEWS
> 5f7cc102a7 iconv: ISO-2022-CN-EXT: fix SO handling without a designation =
(bug 34774)
> f80cc18cff malloc: Fix mremap_chunk statistics [BZ #34706]
> 7e33f3a653 malloc: Preserve errno in tcache_free_init [BZ #34890]
> 81a7bd50c9 Add a few BZ entries to NEWS
>
> Testing Results:
> +--------------+--------+--------+------+
> | Result       | Before | After  | Diff |
> +--------------+--------+--------+------+
> | FAIL         | 111    | 112    | +1   |
> | PASS         | 6633   | 6637   | +4   |
> | XFAIL        | 16     | 16     |  0   |
> | XPASS        | 4      | 4      |  0   |
> | UNSUPPORTED  | 561    | 561    |  0   |
> +--------------+--------+--------+------+
>
> Changes in testcases:                Before  After
> iconvdata/tst-bug35016                  ---  PASS
> iconvdata/tst-iconv-ibm1390             ---  PASS
> math/test-signgam-compat                ---  PASS
> nptl/tst-robust-trylock-notrecoverable  ---  FAIL
> posix/tst-glob-nospace                  ---  PASS
>
> Signed-off-by: Peter Marko <peter.marko@siemens.com>
> ---
>  meta/recipes-core/glibc/glibc-version.inc | 2 +-
>  meta/recipes-core/glibc/glibc_2.43.bb     | 3 ++-
>  2 files changed, 3 insertions(+), 2 deletions(-)

Hello,

You mean 2.43 instead of 2.44, right? I'll fix that in my branch.

Thanks!
--=20
Yoann Congal
Smile ECS

