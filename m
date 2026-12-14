Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.81238.1797270440819656519
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 09:47:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=EFmQxVVy;
 spf=pass (domain: smile.fr, ip: 209.85.221.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4e8cea62795so53555f8f.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 09:47:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797270439; x=1797875239; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ORwERS/DSI6LzcAtcP73cmqbdkIt2R/qN2h38wUFHeI=;
        b=EFmQxVVyGGjkW+z6fHG3+/kK3kURuI81ZrQPGk9+1BDRE4/RYH/E0h9pq3Vz0sBxds
         91mlkp+boxzbnLMtHS+rqkZYf7jUqkG7d4RoY6RJ3R12+wRc/Y52HKCmrC7lcV93Un8l
         1zL32zu1n8wa6lUFgjpPIl5jjOrT2tcskJ3y9WhQ2Xu2SNBBkuXqXpJleNVjVfqqNhQS
         SqAzT1dTXhwrTwuFEWtesed7UafIX7idxAoJkLF33Lh7ElyYRkaP1vScEA9Qdxx3tbUt
         HkHY7UYvIHwcxKiASKNL+vAfUEdFsp6GirQMjKC/JftSNqLMLOPecc1lLQr/66E82uH+
         dbOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270439; x=1797875239;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ORwERS/DSI6LzcAtcP73cmqbdkIt2R/qN2h38wUFHeI=;
        b=vRNLF6oQiOhJjqDUlMfyx8XgZVc4ug8ddAdqG6sJ6C4j3I3nk/5bMuvaEh4W+xua2t
         oFPJxstP+XJfAmV8NLyvFCVH58eazitU7ZxUqprGYbnQ/Mtq+XDuqkmqJVTA9HiFStJh
         I6inMSiA0wPSbIr9wfn1BXBCa+WBPnthUSxaNevTBPd58HGzIMAi72hWjXgUr3ya86r/
         x6mzl0mCE6/87p4L0xAPDZnmUvRyB1ml/d8kofxS5QzI7U25G4z1V6zGUcHqQeAZIab4
         ETeXRoJZpEwBOYKQQliffMTfiOF8xGYaKhTkxvq77zxnRligjHSGMjuubLO1xMvAUZE5
         3+Hg==
X-Forwarded-Encrypted: i=1; AL+hErFSeLW0VoQ/v8PhnF1xUjSLwTvf4j3wGfY43Bia9jVWJs7nxyMLQOSprVQmvnHWfrjtxadWEmIbHNQU78x+aRqAtQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGkGjvVOP1eCt7ivAwTluc19uTjmcuATWToMLekjAlIcEJRl7nu
	+9sArZz89WvnEys6kpiBMoPO0tsS9BT54If3J8BpXf21ExHR1bjOuBqdP+5M/osf210=
X-Gm-Gg: AZFdTZfkgnWYV64pGnHRrlX/cRcNmWmuGif+T4qsCVmEAnsaQ0km2jRhxa1D6FRva5g
	2n2QI/aYHH4JmztumCWz6H8QayIGZbmvmzbPGO6U4cdbCnmeciC3dnG3fJXr6/GCD0TtyHzrDsW
	g8zffL1MBKRHUyu7PoPxYp5O9HIHru+iWz+/k0qAhG55NYdbt7gyMF5/Xv2T8s2Ku3BGxqypOTQ
	rLsEFGzEgEjMsrbvQOGeEBaQZJPglNfiGtU7J4di725/Xhafvk16uwfJv1tf0IqOMczrg27LEJN
	Aa/r1xcJ23WvPbDM3SKYdn7cniIzIyx1wqyGQc6j9zrPElCf4y65bpVHfbgdpnrTaRCqd5UwjPP
	PD6/Kj3kMRu/cTUw7Uw5Oak254oaPcj7DmH4LlXzyMqkuPNsT69jEUeu+o9N+n0JT+DR3OkBAGc
	w3ygayj6xveb08qNNO744xePV5GnokKs/YBSdbOnoxDuTZm/IXMXIJFqfWD8lRrlJYf8BoAkHwB
	M+1viy6Biy92BDkfzD+6Bt0zXK8arIjXt6ibkeerRGdSHsznz/QR5koVChrij25y14i4/V2eFMc
	wvgBR4AEdDoIX22bnotq7GGjb7Pi0L/rc+Tgs7wazsM6/n5zKKFxoz1kkoq0kdEqLQToZiGMU8l
	pQkUy4iAARgXDdtJL5pkDK8eeHmiab2delJ7bAQ==
X-Received: by 2002:a05:6000:603:b0:4ba:a47a:f21c with SMTP id ffacd0b85a97d-4e8a787718dmr1775433f8f.5.1797270439258;
        Mon, 14 Dec 2026 09:47:19 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e8dc403fd0sm207235f8f.1.2026.12.14.09.47.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:47:18 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 18:47:18 +0100
Message-Id: <DNKN752P2OAT.3O4SVODBU3SN3@smile.fr>
To: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>,
 "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
Subject: Re: [wrynose][PATCH 2/2] sqlite3: fix CVE-2026-50813
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261214152154.26060-1-jakub.szczudlo@nokia.com>
 <20261214152154.26060-2-jakub.szczudlo@nokia.com>
In-Reply-To: <20261214152154.26060-2-jakub.szczudlo@nokia.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 17:47:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252851

On Mon Dec 14, 2026 at 4:22 PM CET, Jakub Szczudlo (Nokia) wrote:
> Backport patch to fix CVE-2026-50813.
>
> References:
>   https://nvd.nist.gov/vuln/detail/CVE-2026-50813
>
> Upstream fix:
>   https://github.com/sqlite/sqlite/commit/c597ed79d1bd03f57198d10d1f431ad=
da293cf2e
>
> Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
> ---
>  .../sqlite/sqlite3/CVE-2026-50813.patch       | 38 +++++++++++++++++++
>  meta/recipes-support/sqlite/sqlite3_3.51.3.bb |  1 +
>  2 files changed, 39 insertions(+)
>  create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.pa=
tch

Hello,

AFAIK, this one also impacts blacksail, can you send the fix there so I
can review it for wrynose?

Thanks!
--=20
Yoann Congal
Smile ECS
