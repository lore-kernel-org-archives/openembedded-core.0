Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.55205.1797874752235759827
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 09:39:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=GcEhhvF6;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so159855e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 09:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797874750; x=1798479550; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zkB1yYdDbo4sp927RD7qcDg9pr6zmXDLa88DyuSFq7U=;
        b=GcEhhvF66hPBgm7v1GTbu/we5MHFaLT10soa+N2HusCsOSdbQzJ/2ViE+HN4rye8DL
         xDrvku+2RCboRcXcqRORZz2Y216eP7vCRyy7SbZ86uk9cdo0mjqvCB3LZj3hpgbYYlDh
         Lzhhagpk/nJbuGk0kOmoYB2IeIm7z3L657zhLX67++M63j8ieydI0dF30Grk0W6KPgJC
         82QlVXk9UKd/yfBCFJVb+3mhVmex99k/VYtJ3EyRSAUVST3x9KNoL9RuTsE9mQv2Ak1r
         Gx9UzTb1SbyqtrWT2Vewih0Nvgpv4jKlq7FZOToHd3tXgHXv6Zgx+rk3WMEI3tCLu4QQ
         eA/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874750; x=1798479550;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zkB1yYdDbo4sp927RD7qcDg9pr6zmXDLa88DyuSFq7U=;
        b=vWP1Dp1a0RAhmqknOHnMIMZNlypVpA6LnG23J92vPgq/9yzWryisMxDjAzYKbpD5zy
         RgFNnh2NMWJhYx4KybW782i9QD3seY7k46xsgb+JoroYBMjLQHyORVwE04yOKfcbT6Mc
         R1acDTW2ZdkE1CnnohVE87oA4/zy/xaqy9DX+nSstGeqxEy3Wu5oO5vtks3UhvfweW/1
         b5hleNMEoE49xbkYGKsabIeeZqOyiK6ZukJjC/jwPuOjJ6WoLIxgSAgTQQ05iepNzE3G
         W1GW2MgrSs3cL7lyu022tpSUIdahXw/McDzHSrr7C/JoQSn9pGpvDZijkDwJUjnnvyoX
         g/Aw==
X-Forwarded-Encrypted: i=1; AL+hErHgNLDaKIId1NW8Te+gFsvN1WFvB5DdtMMc39ncdiEr+2jp1IInwHfZydeGP9rNnlMtw1nVqgIRemQHXjeBWMfyeA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHYHuqMvx8mDzGD3jHA+WhTQ0PCdsmf5AoMNbQhYrzSAuHJr5g3
	PiaSclXclQytKeob/92drn+ABsn3DVIeCQT/gtE5OwDKcnPJBq0QO+hD9axZt5AAe7I=
X-Gm-Gg: AZFdTZdklMLgTSA8V6zVN0YhEnCsfr6SWJL6eXLycjwpVRXH0HxuwTqz2AUq/4ahkMc
	fnO/Dj9AVLjFJixMsstoIId5Zs+M4KjRdWPmBX/ZAxdVjP7tXRPfzd+60zyNDpG6vLDT4UWMFHR
	tufg5un5q3nt1ODzv8YfzV/sDQbNIvMQaJ4jPN/EHvCfx4lUn0ehYqdT449e6+iKqnF6ydYJvkk
	F2E1LovRpyeS+8FlYAJrjwFxxfoIV3bKG0ClbyCHGxztV4S5TMV7EpsMUwnr7NGYWVCdfCQpW/m
	Ms1hbC2mV3oqbWiOklVtnL/tx5uH3fTh1wHvy02bworQ5e7z2nJAnKMN1z2bTVAFzbso81E1Vnp
	vl3+kr3BDSSeUcBCNFbWr0VNc87N6RyODwWyPmcxxkRaGvMX6eKCvBA/vvZeOGBBzY1ZZ7xFWJb
	SsR5o7485L3X8Msa7qgzadRcFlzR1UyeVDMcBjlYh5jQO30hB0eWzVCkiUnNf5vVGReir6RfIbZ
	QkRqDIMsOR7p4YTh8ZAJF4gj/bD5omdlMXBklsSmvgXJIwBNTiTHRn73DvQ0SAnQhSye782fz5R
	Gz3ILVsysqFp4avosh2ahyOf9xiUMhgpA8duwqLp51xQr6YQP2YSiaeDiO+TEg0A3vR9BHbxnqr
	xm4w6sjYhHfzP+fJfiS6Q6OQ+e83QaXeThssHJg==
X-Received: by 2002:a05:600c:8411:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcc482724mr25549935e9.15.1797874750553;
        Mon, 21 Dec 2026 09:39:10 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm18689437f8f.16.2026.12.21.09.39.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:39:10 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 18:39:09 +0100
Message-Id: <DNQLEPZJV9XA.3TUHEW6LDC5ZG@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH] epiphany: Fix for CVE-2026-18487
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <parth.kansara@einfochips.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261221104357.1356881-1-parth.kansara@einfochips.com>
In-Reply-To: <20261221104357.1356881-1-parth.kansara@einfochips.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 17:39:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253493

On Mon Dec 21, 2026 at 11:43 AM CET, Parth Kansara via openembedded-core wr=
ote:
> Pick the patch from [1], also referenced in the NVD report [2].
>
> [1] https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-18487
>
> Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
> ---
>  meta/recipes-gnome/epiphany/epiphany_50.6.bb  |  1 +
>  .../epiphany/files/CVE-2026-18487.patch       | 88 +++++++++++++++++++
>  2 files changed, 89 insertions(+)
>  create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-18487.patc=
h

Hello,

I think this CVE also apply to master, can you send it there do I can
review this here?

Regards,
--=20
Yoann Congal
Smile ECS

