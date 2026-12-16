Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7588.1797415961583918710
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 02:12:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=beFFc83G;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1159222f8f.2
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 02:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797415960; x=1798020760; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1N8qt8jTnR/VuEB8Qzo9id8+f9ccuw8Cb6J46ilPFY=;
        b=beFFc83GTmiKYpeRlLLTXbpcah5uhOwE+A4VUS/FeyD+/FbF8gDj8m6hubR23GKvdk
         hEOoGa9maipEZCHY13BnDjAu9QHEGhaB4AGx7JknsW8CJdUg2Ky336Rw7FC932f3bgQO
         cZhnfOL3s5d+iIZk6JQIlNAoeLUkchS+P3jyMQTY5tVaHKVqsRvqVUE1QtDFLAOENm40
         o2Mz2RKVSPACwJN0DEpQIfDaDN2fth8llEKR5NqpG9t4p7JMxGOIO7MX2QF1rcyms0Zp
         AK3IFUJLhq2uUxy0Tt7tT/xLuQpAWyDLjZWN6QeqG+L1FWVCH/wuUt9b0esjGbzzge5x
         oJ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415960; x=1798020760;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1N8qt8jTnR/VuEB8Qzo9id8+f9ccuw8Cb6J46ilPFY=;
        b=KQZip8MTu1kBLMABKciBq+F2HP8FYFR8YmAmB2NT6j8zpP/n9ZoTT0heFwgJbbNJL3
         vuoIMVjvSQToBBybgOWcWZ3HhFuRWQK+97oHMbXt0OWlVJJcRpaKUt2a0dC/N4SV0aon
         zv30JjWWYwgJqE8YtnAvAJq6JW23mo+e20mxWMv+5Nzd6h1F92sROuce06ULL7Ea+92B
         apeHD6pC6XE6vuRNMvlV5rffJ7GQKjj+KOipQcyl9sUCypU/kED2uJ5aUroUKenAIc14
         zQkKkjhFWQK7fYHXEAV0imzX9ShrjY2gyyYDBdi28CZl4zVthM0xONeXIO7/0I+ferby
         ICfw==
X-Forwarded-Encrypted: i=1; AL+hErGWmYfj3z10/wZezIg6HfdlggoSzYIcG0BioH6D/VudJnG8yfcbNJmPMa8TcnrRTM5ctMVkw7CABvcX497pdEsyFg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHU3PmEwgBqPqbtRcGtulXf+MQ3/9Jvg4YPpSuZFKuMJ94xjnIJ
	+1H67iHnkIY23tzH3/zavCIJnjPI3669SRi3IF1JNFSn294QYEuFU3yBcnN0YYw8S/ZvbciY/pc
	9etOL+QI=
X-Gm-Gg: AZFdTZf6GE6GcxqiSnOFfTpfLIjv6MlQvqcB5nj4D1xT3n+jSPFwskm5oVa47UfIgrd
	tM7DrE60/OV1V+Ks6C9WzYUjvdiUzBIhczjdpIGoBrV/30rmYtkzcGCDxz8BrLvVRX7pYKun61B
	e70xpKT2q2He62C0QWwqdAZEC0YXWzJ19iCxqvoBzersAUSnu9TXBm+o/nrIp/WEgRcgwfhf+jB
	EOolH97aETXx/tmwHC/cC/rWCs3Lc1r70uLFzWnhINivsu1TIt0IUQUTfIX5oLiM76NMyIOJtC5
	dClMPpU8U1FRygOHvI1qvvM3el29y/5dmBP33UanabSu7OUvOsujzKU3IRjvCJ3OLZ+2DbgNSgt
	p7SUwEAoZTkCRI/9xftqrT3xNz7aGXmUC3lw653xinBkHZbGWP7HvHeP7FMV3HwObRjjqM0fVjG
	QzZyRU4x3cX3RhrFj4OzzvQ4BFTyF5mNz/UtReFWosM+sD9fmX0KQDhS0gJSUXyP0dnTbw1Z68A
	unUqsIMJEkTmM6PNpv8wcpHUgMIQD0ac5qU3GPxnTWzGm9Aa+WMOTeLSpUFt6LoNoKThlRZWesh
	OB4NMm7+B5j9NOrTiuDUjzF5yTrG8SUq3oq+V9OI8YnFTwhic/GK0poMD5tk+bdeUk4LiIKxAyR
	z0U+L3ItJ8akmeBr2S53nWes+a3MBt/Sth6FbNA==
X-Received: by 2002:a05:6000:26cb:b0:4e9:e8e3:13eb with SMTP id ffacd0b85a97d-4ea7fe1ad5emr3023346f8f.47.1797415960110;
        Wed, 16 Dec 2026 02:12:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7a7sm4763025f8f.17.2026.12.16.02.12.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:12:39 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:12:39 +0100
Message-Id: <DNM2S4KTTHZE.2AMM7LAQSC80K@smile.fr>
Subject: Re: [OE-core][wrynose 04/78] cups: Fix CVE-2026-61702
From: "Yoann Congal" <yoann.congal@smile.fr>
To: "Yoann Congal" <yoann.congal@smile.fr>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <cover.1797373627.git.yoann.congal@smile.fr>
 <166710ba94c59158d44d22e1bac960a2cffc13ed.1797373627.git.yoann.congal@smile.fr>
In-Reply-To: <166710ba94c59158d44d22e1bac960a2cffc13ed.1797373627.git.yoann.congal@smile.fr>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:12:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253077

On Wed Dec 16, 2026 at 12:37 AM CET, Yoann Congal wrote:
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> This patch applies the upstream fix referenced in [2], using the commit
> shown in [1].
>
> [1] https://github.com/OpenPrinting/cups/commit/08a8a277ce2a8948a1af33552=
247a1ac53b72df3
> [2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-gq9p-4w=
7m-2f5g
>
> Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
> Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
> Signed-off-by: Yoann Congal <yoann.congal@smile.fr>

See: https://lore.kernel.org/openembedded-core/DNM2D1FFO0MM.P0FJVHS6Z008@sm=
ile.fr/T/#u

I'll remove those patch from the merge series:
* [OE-core][wrynose 04/78] cups: Fix CVE-2026-61702
* [OE-core][wrynose 05/78] cups: Fix CVE-2026-107888
* [OE-core][wrynose 06/78] cups: Fix CVE-2026-107890
* [OE-core][wrynose 07/78] cups: Fix CVE-2026-107886

Regards,
--=20
Yoann Congal
Smile ECS

