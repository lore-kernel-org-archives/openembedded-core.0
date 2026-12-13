Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.64359.1797203530612615047
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 15:12:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=YT+rfs+1;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1193564f8f.0
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 15:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797203529; x=1797808329; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Suu8oGLS+1rxYa9Z1GtPO0InMvXva7ttdRFjAAMa1Rg=;
        b=YT+rfs+1ds7FtUU4g+/c+TXQsaPQUgZ7NFWk6KI+U+O/W3Y0L7tL0+JYrnZmPgi1Nl
         V0LGpv0XPwYjymMIgEZgui/FaKjYnuvz9B/H0NC/Qi1AepwEl6DdCxEATkEVW6bLq7pi
         Whp7CZPqlHEGGu9FJ+Hi2J7m1mSTLie6kkep7xG0P3RAoklnVuvmveWm43xWzRdWpyVQ
         6jWkzoIa6P+vBfCB70Hd20q1dmRN/cpTv0SLExeedcaMVtxlazMhrS02Hfl/mlrXEw1G
         5lxjSvbIfMgiCy5zZNqY86QU7C4a2u1SPhSs2YIlFQyQyrLQg3FZolCowgVEPddNbYM9
         jdoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203529; x=1797808329;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Suu8oGLS+1rxYa9Z1GtPO0InMvXva7ttdRFjAAMa1Rg=;
        b=K85yz+HZOksMw1EjGkOVOG/NZZ7zDhTstrOEKhWxMVEQl5Gj/KRcdjPIa7Q2ywtdAB
         ZjlHAJASUSzh6rveVZ9+ztQDYloEE7hGSoE+gJVllBYiRIY0A2OsHef/Xp12dBlF/2ZF
         ujNuA0YLf43QGO+UOmiiPsLNAnrNJdsFiV3pF6BbtL4c0v84dkB77i17mttdIXEj857/
         Fim4NHmFoMjaj7Xic7J3ehz3X9MnNYHG52UV5hOHfuDIxW0uRcpuYzuKJ/2DbvEsY8qp
         FBdY2Q6mZZe6c9uO46upcTPH7AQOis6sApbaaQ+tRCy/Htycx6mjxxYr8hq2mjgVA+Kb
         qQQg==
X-Forwarded-Encrypted: i=1; AL+hErEkXiwfaUmqAZDpXj1oNkHQjfFBBiYTvZvpzOjFWlQtY5cZQOLzCYTrPQIBiDTTCOy1AEiqxis5fKAwsgjYtwJsqw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHUj7WDoD5J9jbdO9SZdL5UvWO9eiR/4SuPVy3Yn2MDWGcdhrG4
	cXhKsPbCJ0Lhc6UxRrnEleTST8KXhoOfxGbafEJj9thXeC/QEBpYzjxZN+Xl0obQQ6Z1suJIdRK
	vfFHaNiM=
X-Gm-Gg: AZFdTZemXgriD9rPmRaJh7y8RNsyG+5hJhANXuA8n4Y8kpIUwJ8KiO3UFimaS4hrtKF
	8dJH32TXDT8kv6IBZBObpzplLznLCz2hv+ifk2j7w3cO0jo44cdNEDAwpBjwuL+tKOCcE1SC4LU
	RnJ06iflsvd2KdKO+07TUp5kZQKr5Ck9Dfg1f4S6wGRsbbNS82Z+ZavjItENlaNYBvvBNPsXwKv
	FVkAu2vbUOpsHeovTLiv3Mc9MoCKFv9WhOATgNqj/b+cKnfwPbEw19Tj9tZhfJOrmV5pL34aTdL
	AyHOcsi/ECDayJ5AwEZYJHzjkIKSdnYeFKaiRIGp5ELca9IEm2EgOqfOmGA5FrNXcNxBRpv+vsu
	8Lz270X652FGJ3pFwg40tuIGqIKXVg5VpqbvkYxJI0yoP108cFCP/K0FgxZQMWKz+0rPooAvC1A
	3Bjvvr/0rruwlE5wpM9l+muzgMwxxE1H920Vf8eDxpuKu1ytXHyjs5MMWiaNashjziVA0Rpg8xs
	aDR188Hn4u5E+5VK15IrBMM+H0CuBDUjHOTuSdlu2RWz+WR97QWvaiLMw38Kqi7zvwlRph3YYCS
	7ixBEqh/ih5+RlrwEsyJnds8TKmqYZ/QmCCIdqy928ZtGQuScnfa85rWPUZwtJNhg8CQHiUsiUj
	8MJdlwz+NUqhfDSB4UKYfMBttZexEwvBZbwF+P/P2QToVPhmi9MSxjZt001yq
X-Received: by 2002:a5d:6f0b:0:b0:4a7:69c3:94d5 with SMTP id ffacd0b85a97d-4e4e723ddd5mr9071669f8f.28.1797203529058;
        Sun, 13 Dec 2026 15:12:09 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm5955088f8f.28.2026.12.13.15.12.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:12:08 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 00:12:08 +0100
Message-Id: <DNJZHB65PSTZ.11RDEXWV16NM1@smile.fr>
To: <yurade@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][wrynose][v3 PATCH 05/27] python3-git: fix
 CVE-2026-67322
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261106144331.3354811-1-yurade@cisco.com>
 <20261119042242.1640611-1-yurade@cisco.com>
 <20261119042242.1640611-6-yurade@cisco.com>
In-Reply-To: <20261119042242.1640611-6-yurade@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 23:12:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252729

On Thu Nov 19, 2026 at 5:22 AM CET, Yogita Urade -X (yurade - E INFOCHIPS P=
RIVATE LIMITED at Cisco) via openembedded-core wrote:
> This patch applies the upstream fix as referenced in [2],
> using the commit shown in [1].
>
> [1] https://github.com/gitpython-developers/GitPython/commit/8ac5a30519b6=
f4af85398b9b9d7064ff4d452da2
> [2] https://security-tracker.debian.org/tracker/CVE-2026-67322
>
> Signed-off-by: Yogita Urade <yurade@cisco.com>
> ---
> Changes in v2:
> - Changed the advisory reference from NVD to Debian Security Tracker.
>   Converted the caller-supplied URL to str before Git.polish_url(),
>   and converted the normalized clone URL to str before Git.check_unsafe_p=
rotocols().
>   Expanded Backport Changes to explain these GitPython 3.1.43 adaptations=
.
> ---
>  .../python/python3-git/CVE-2026-67322.patch   | 171 ++++++++++++++++++
>  .../python/python3-git_3.1.43.bb              |   1 +
>  2 files changed, 172 insertions(+)
>  create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-673=
22.patch

Once 2/27 removed from the series, this one fails to apply cleanly.

Regards,
--=20
Yoann Congal
Smile ECS
