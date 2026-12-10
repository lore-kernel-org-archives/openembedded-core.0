Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23793.1796917934264381087
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 07:52:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=j5C8/gN0;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so23261705e9.1
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 07:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796917933; x=1797522733; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJ4XJGCkesAFaToBFyJTiK/uAaDP7VZ662SCOQ1DLEg=;
        b=j5C8/gN0n8rmvuCcdFadTxIekcMUGzLwwEjhPMgEFLTUJz3kavTiQacOcJN/cf8NSl
         BBApdnRnYOP8jo8XDFvidGj45ISl5BL+vIoSf0KxtssMONJmJlrfA0AfvpbyLa3Coc9I
         qOHN5d1gZC+Fkxn4y2vEgIvvDoBz0voQzCpCm2MrggZcuNspvoCo0OCVB4TnCOjFxrVM
         BB4tPuQ6O3alxXL24HSR+U0w7kzMfj1bmjK1cTDLs1sK8lvflAYBYdHDzoGUT2bf+c8f
         Tmc+QlgdpEh5PDH/NkeHIEQQWTVkMnzUYef7I4cYy8I0VVB1lEqOVmT4RJlZKiKA0OrU
         AKmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917933; x=1797522733;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FJ4XJGCkesAFaToBFyJTiK/uAaDP7VZ662SCOQ1DLEg=;
        b=ad/mvEW0nrXQtngJOcLqjPs9DS5I/AIQVgjR9jKxv/Q+2+vD8Dqb3C7z6VzWv3Iq9g
         ajNr3rES8/GKzU2j8IeLCgL2qPT/TWtg0nd/nz16HKSVJr/Jbb0sY0YJwYPq7yT3Jv3f
         qr3dcXlTF+8c+o2UYYjAOBbw2wzMfp0DEpTJjuGk7mh7l5Z0o1fbXVVWvrCWxNtZ3MuF
         TLexJpj4KJWsxNnkMp8Guit0oJ65qcXVnfucO+qXD+mXtn+3rxB7NKrj5/ezNiyu78a4
         VgxSfoqHxMLipaPA08/CYGuPrvyDI+ueY8eCNqDJPeqXwFOvuzw1GJycO4mG1g8tWe08
         XQ2g==
X-Forwarded-Encrypted: i=1; AL+hErGl/SBUWSuC6puUk0FgHaQZdcRh6yEs4PYkJIQpTNARUYr8T4HUU34O2wEyLXHBAzzJhrYN0HkFWbdU+E2Mj3lEPw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9NnNoeinA7vL+J25Zy4d+3/Lt7Nq77k1zvWbY8UZDnWRPnZSnP
	KqPVUpipA79skV4p5rlEjnsd6dO9XhA3WbycxDGoemYEP8dMMI8kwTOKW920ESiusfI=
X-Gm-Gg: AZFdTZdGKrY37ZiGLpTXKuF2qmRg9Tzh17v6NWOESE7pGqfRn1PCWavS+HY0fGbMsaI
	bV2+pvLK9ylFoeBdf5HP5IfALZkZ3mvQFDgTv6lEyURpUoGvJAK7WSGc2Aax/oDSnZmkeTs65aT
	7537BIjWdRwxvU40/RX6k6GnwttEgKEnoqq/cfTNGmOqMKcEbTTtWpzglAtv6XAiPXTxHnkMWPF
	vP2QVJ8auAUESFdit7f34CNMFCvtP5ruV5aiIc0rI0gRBc3D+qEza9Q6aQh4+/VJay2OrnxyuVs
	KKhdb4jZSPDpbGCvYf80IpLXDeqZVUhrtUlDQpp8roAehpUZ8BHp965oQS2fIkuK23mpToEe0vk
	bsgq55shUX3uOLd/H/tUbP9OXxzVM/U++NtPdNL0yYXka0qjzXQl+OVwsX5G5DHlM/Aq6HMo6aT
	E276bqYFFuSkERjm0FNbMKWmgbHr3NCKXL+cLHwthiFtbLFZk3vewXcPJ9vlhibO5fKwpjNiXIW
	TX4R9dNdNhxb4DQ9Y+0Fg/JI/azCjYBycBDHpRrpB/m2NvTNPfd60BWQFNESxY2DmZ9if1oWogr
	BLFbJJULiEdCrirj24eyRumG9lnxDTGSmyqicUKHmd+7zQVDcZy9tJZdCjiTY8/xECnbGwgRVJ9
	JsznXaUlgQ7kIXl1wxw==
X-Received: by 2002:a05:600c:8119:b0:4bc:254f:5e1a with SMTP id 5b1f17b1804b1-4bc254f604dmr12345815e9.17.1796917932692;
        Thu, 10 Dec 2026 07:52:12 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1db62484sm21111805e9.1.2026.12.10.07.52.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:52:12 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:52:11 +0100
Message-Id: <DNH68TH2E6BE.1AU91U328AQ9V@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH v2] rsync: fix CVE-2026-119741
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261210112510.3810716-1-dkelaiya@cisco.com>
In-Reply-To: <20261210112510.3810716-1-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 15:52:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252548

On Thu Dec 10, 2026 at 12:25 PM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHI=
PS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport the upstream hash_search() collision-work fix [1] to
> rsync 3.5.1.
>
> A malicious receiver can exhaust sender CPU by supplying weak checksum
> collisions with non-matching strong checksums [2].
>
> Bound consecutive failed rolling-offset checks and remove redundant
> entries from collision chains while preserving --inplace protections.
> Include both upstream hash-search regression tests and their locale
> correction [3] so comma- or period-separated statistics are parsed
> correctly. Limit the follow-up to those two tests.
>
> The recipe does not enable ptest. Run the retained source-tree tests
> from a native build of the patched rsync 3.5.1 source. On a host
> without the optional OpenSSL and xxhash development headers, use:
>
>     ./configure --disable-openssl --disable-xxhash

How did you end up in the source dir? I can probably guess but in this
case, shouldn't have to. This trick must be fully documented in detail.

>     make -j4 check-progs
>     python3.11 runtests.py hashsearch-dup-chain \
>         hashsearch-collision-skip

Wouldn't that configure for the host and not for our -native sysroot?

Could you set this up closer to our environment: something with=20
"bitbake -c devshell rsync-native" maybe?

> The tests construct blocks with the same weak checksum but different
> strong checksums. They check duplicate chains beyond MAX_CHAIN_LEN,
> --inplace matching, bounded collision work, and correct matches at
> skip boundaries. Both source tests passed (2/2) on the native build.
>
> [1] https://github.com/RsyncProject/rsync/commit/a7404a9a633cff28ee1602f3=
28b9c3fa69cdbd04
> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-119741
> [3] https://github.com/RsyncProject/rsync/commit/8718cd28c542985129aa6f53=
75d970f3b9c86bb1
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
> Changes in v2:
> - Document the native commands for the retained regression tests.


--=20
Yoann Congal
Smile ECS

