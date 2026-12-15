Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102481.1797348479932984990
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:28:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=PzIOIaC8;
 spf=pass (domain: smile.fr, ip: 209.85.221.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492f0a1b685so781153f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 07:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797348478; x=1797953278; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+84OIJjclCyGlbzZVIMx5TJrCk5XCKRJ1RE/9Fkhchw=;
        b=PzIOIaC8UahzuptyTyPTYD1NrRmeAWqyuIdjZwURojM63yqCxg1EVW58BGkdBKQoTQ
         xpnI8eq8wMcVViwfpTDVucATbha6xeiSUqwrohf8X3j3wA0UFBn4pvsi8NxAC/e4Uv3/
         frTAnzGbdAk+wyod04oLqy5IPAmBGmCg7KuWwP7u9IKnld7FXFUwzxMfihM8miZWe1El
         gSVxbLGwrMbjYk7YUbc1PH91NL6B5tBNi2Vm/OUS99f9sY+xYk0yH2yPi1nAo5Un0aBp
         mN7jUy63sS+rtRpsk/bfmJOq94HieXu+oAQS0JpxlX2v0rCatO39pqi7gcLC1JkEVhQQ
         +HBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348478; x=1797953278;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+84OIJjclCyGlbzZVIMx5TJrCk5XCKRJ1RE/9Fkhchw=;
        b=nC671zcWCkMO4NP3VWcdkHppt7YzyZnsYfzLvR2eww631/b94WDPgPliC6M4S7vo4x
         Y7v4YRznA7X6ivFRYcsAIgRgRI9CYwsFa4Xz0Rnbu4q2uRQdZZ0xwEKrvuP5I1Mo5XQ6
         gobCqjnQGTF9gpsvcrg03tnaPKG3m4pjDXrY0LTDgbX80mBq8CbjUuRIo1uwdg+h915j
         TZ0rdCMvghBw5N1R2RL8SficB5w7OlQ+cI4iQt0m2nhmHqrXTABezCZudTPVc7r2lwIX
         jVTPbmKJoXXAyRUK/xEQS1APwPif+kglqDNZMDir/ZZmBWD6Sh2TWHUl2X0sNnoNds2t
         txWQ==
X-Forwarded-Encrypted: i=1; AL+hErF1JbHF3LXZyawxJ91W4NePvP6hgaYQfQfbPNuPAlYJ9rHK/QI5Cw7wmK85iUh/6WuQ8VYETSAriY2q6QBaYqeLVQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uE/gJ54ruqyg0NtoCsHoESDtWGcV8P8qNWfbUy7j5IBH8sDtego
	a1evZE8bYAmUBjRVNxr1hPFEi4cDmqWBsh+MKiwRSvtencN3pwG5Tlni1YfyotaXxkg=
X-Gm-Gg: AZFdTZfr27dFUqhOaHKNvhzHBfJaQB6Bec2c+sE4dyCFVXwAp7n4xHOt/fVxQFmpLMY
	wU5s6tSRm9lp8ypcK1KxG/77nApM3ySREOUzNGcDtrWtKCOm5wCgdQ74B5jw9avCFeytd3vusv/
	e39GViTeLeMF9zYNLpfc0l57OZQCtr+hbCGguDqMK8ZBIVw+/mFKEOUiAvL+qBWLV6V+5fxwT5w
	8FPHO6KDeb2D8bdbtiIap9c6vu0IomzWlUixRG91BSB951iTSwJHHE9Ipc62hL5pT3/PG8z3bs4
	pGTpr4tnTy9t7OplUb22PS8n3zzny0kvRNClihMaji5Zx8B6GrSvEDGeTumupNkWiPI2CITWfC7
	wuWRW2vEARTOeeXzSzMzdTISZTN3KV5+ZSuIEzVkzcIarrHuLg52Ffe7Mlvydg/Rr6ai1GGoLID
	AQ2PtTCjVM+wpgjayD0yMqyoskhdX0pCDPkRWGB98vzZ1qhRCvmSixdpSfy4wAGggusei0oh/VV
	ky0Ieg8PALAJ/l6lpebuhy1HsdKCjrs/J0h0q3F+k5K4zcXQ953vez0htCWQwOS8JdsPJrmVmdi
	T6DwRoHHLTDkafsrK4yDT4mYXCmNaiifyFhPD3aa5Fw5uDJfHvR+VbsQOltyOGcySv/AHTPyU06
	tgxpByHf5EBI4IekiKDhrmNVWhN2p+gATY+c=
X-Received: by 2002:a05:600c:5254:b0:4bd:8175:c4ea with SMTP id 5b1f17b1804b1-4bd8c1cec66mr48652165e9.7.1797348478482;
        Tue, 15 Dec 2026 07:27:58 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm61617425e9.9.2026.12.15.07.27.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:27:58 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 16:27:57 +0100
Message-Id: <DNLEUZST248K.2HQHUHRD5SHKW@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH 2/2] sqlite3: fix CVE-2026-50813
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <jakub.szczudlo@nokia.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261214152154.26060-1-jakub.szczudlo@nokia.com>
 <20261214152154.26060-2-jakub.szczudlo@nokia.com>
 <DNKN752P2OAT.3O4SVODBU3SN3@smile.fr>
 <253511.1797338551636145533@lists.openembedded.org>
 <DNLBNQZBPV0Q.26BKMDNTNERRS@smile.fr>
 <253511.1797346270149759787@lists.openembedded.org>
In-Reply-To: <253511.1797346270149759787@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:28:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252907

On Tue Dec 15, 2026 at 3:51 PM CET, Jakub Szczudlo via openembedded-core wr=
ote:
> I was wrong about CVE-2026-50813 in blacksail it should also be fixed the=
re
>
>>=20
>> for master and blacksail to make it clear that we are not impacted?
>>=20
>
> I have sent patch with CVE_STATUS info for both master and blacksail and =
CVE-2026-50813 patch for blacksail as it is not yet fixed there.
>
> Best regards,
> Jakub Szczudlo

Ok, thanks for the followup.

I'll hold those while this merges on master. Then, I'll review the
stable ones during my usual blacksail/wrynose/scarthgap cycles.

Regards,
--=20
Yoann Congal
Smile ECS
