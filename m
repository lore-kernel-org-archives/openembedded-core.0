Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29401.1798460700595411480
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 04:25:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=NTvL3xEc;
 spf=pass (domain: smile.fr, ip: 209.85.221.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f157907a7dso1238478f8f.2
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 04:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798460699; x=1799065499; darn=lists.openembedded.org;
        h=references:in-reply-to:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f953grDp8lkw/6hVJx0v91dCzcPqURSVkId3LdrdBcc=;
        b=NTvL3xEcrHsuiXE6nDt6rFmJ4yrZUQkL92Th0Ao40YcWR1gWCa547RMW8pF8M9goM/
         F7td0tnKDMUBNRvXuxe5+1ws9RzjCflWueeehPV9BMEDD238B7xmjJxn82afaRFH3qPx
         CuX8dp9lvSxvI1Fv1vh+ZKON1SJBevl5/xfdeHy+PiCHEqU7sWC0/G8DX4dRdYGlkY1a
         u+eCHvMXeJOYathnBq/izWGYrmGcVrnOnMTz3qK1aypxv+im73HOCe8J+bTT0qAi5Yl5
         7+IWm0dnmQ84wtd+wj8cXnNIWL7xM0DejKWeWcFu27RNLi4AVE94Zx7QOtJSedp1rdPb
         m27A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460699; x=1799065499;
        h=references:in-reply-to:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f953grDp8lkw/6hVJx0v91dCzcPqURSVkId3LdrdBcc=;
        b=kKyrRyy3cPbh06kblsR67+Cz+sw9iW1pAW5qGvRuLyLGt2NkkABP1LCeQGTBNKVJWz
         IhWXHjbwdFrcCGGTkjLjQXZCeSjCIVEE+B5CxA9K9pmzAW4MY0Hez8yQC3iTCwQbWhZw
         CJ9YHp9ptxRBLpgKbFXGBW7JnVDfSWdJjGtEz8VMf8EJO8Dku036YYUodrZyru56naOY
         0jHMluHBnxHOpCNVU97/fzeQpzjsYAUybWxx127XfwEYqZznRh6XpuUznVf9VS8SZkiE
         kT+7jboDRtblEWNxQQgs8iEtXi/qj5U0/wJnQv03wg1h6EeAYyk2kBEZtcw1qDK0HvCr
         lv6Q==
X-Gm-Message-State: AB4q+uGrR7TPhZVEZZzGWSRMgfOhWKnD8bCDbmrdt1IALnfIkO0d9hsj
	ZqAKE66dVl0GMVTkUPAFRgBNwTMJlfpO9E4Ed+k+Ljnj2v0Nd7PWrhKz1phj8RzlExZuUXjbIIu
	SzC+a8fw=
X-Gm-Gg: AZFdTZci4Arfm4/4weP0WFyrG+cUFfa0Te8FhQDF17Guspzpn8HMV/KDnZD96Kp2716
	zqwh5FvQwefDLtsGvoM5SbQPFgVKxPnEs/OSmVP43EOcoQqlwUUSEgNEeD/xEcUGATbFzJ4JlIs
	0v2JLmomFHEeOMAzCv16TLVKx6JQ3/2btmrquNFv3wU/1ng5JYGrTA4UvQz8I5LeK8Po170sVDG
	SVXvxO3BPxfTcc2DPylXLSeo2tJ1MFIQ/rysduX7u2XgzwlGpJPpYv+mugX9y7z0bUjleIw2vnC
	+mFnzIciGbSp9IvHo3hcvK7jf/3F7dB0v2AFy2UKpNeS6qbaIgU+EOi8Nkelgwz/YPXjajZVWMm
	jE5XGGp1NNde+0Z9MsuBbkGQT6a/mnZetS8hFsQOGEw2Or4PC19JafWTBNbDWFxia77Kv61gZqa
	FBFGDft2EARJFLLLKXAQiXcqwBBRUDbGXsPtmBImRDUnJeI6zc/6cpQbn+a4H0ynZHeqI7uYE6E
	cB0DDmmivn0cuxLvTjeRhkQlmScjMB73UH7h0mSR9xOQpVUmpxKPvEqQzQNncXshJx1qYgyErWO
	prae+jP0FLTrwW03pCyn335vDesQNM3QvEVEys8HdFmr+FQ20xj3NEgPtBL980a4Mzsv9NEnfRQ
	BMujeNPYG1fV4GCs/pamLA5xMvoziaKN1S/gUlA==
X-Received: by 2002:a05:6000:18a5:b0:4f1:5c65:3444 with SMTP id ffacd0b85a97d-4f15c653761mr14303069f8f.16.1798460699058;
        Mon, 28 Dec 2026 04:24:59 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm34691748f8f.39.2026.12.28.04.24.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:24:58 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 13:24:58 +0100
Message-Id: <DNWD3YZJB9XM.13REMROL14Y7H@smile.fr>
Subject: Re: [OE-core][scarthgap][patch 1/2] gstreamer1.0-plugins-base: Fix
 CVE-2026-18297
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <openembedded-core@lists.openembedded.org>
To: "Vijay Anusuri" <vanusuri@mvista.com>
In-Reply-To: <20261212110251.4091116-1-vanusuri@mvista.com>
References: <20261212110251.4091116-1-vanusuri@mvista.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 12:25:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253761

Hi Vijay,

On Sat Dec 12, 2026 at 12:02 PM CET, Vijay Anusuri wrote:
> Pick patch according to [2]
>
> [1] https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/1=
2044
> [2] https://security-tracker.debian.org/tracker/CVE-2026-18297
>
> Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>

Thanks for the patches, but both fixes were already sent for scarthgap by R=
ohini
Sangam on 2026-11-24, and are in the scarthgap review queue:

- CVE-2026-18297: https://patchwork.yoctoproject.org/patch/105392/
- CVE-2026-85150: https://patchwork.yoctoproject.org/patch/105393/

The code changes there are the same as in your two patches, so I will not t=
ake
this series (1/2 and 2/2).

Regards,
--=20
Yoann Congal
Smile ECS
