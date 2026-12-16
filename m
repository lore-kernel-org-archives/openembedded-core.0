Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7356.1797414779576821058
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 01:52:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jWvYN0we;
 spf=pass (domain: smile.fr, ip: 209.85.221.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1144049f8f.2
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 01:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797414778; x=1798019578; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nRbIHY5UfXkUfDXLFu9L3ol58GMYklZcgQT4gapZyIM=;
        b=jWvYN0weyJ9WmXhdThmDpF0QpHXsFrrNDqTvRZMQO299/Kq8X99hZFLiZ32hYr4299
         HzPPCiC84I4kxJstQh1tVfETlhMftOII223VJZJ/MjAEz4CdCsqyzCznnTbYzBIFqz0k
         pE17gYR4WHtodwcbPosIj0I7kIxFx1gNcALJGZ+hh3LL6urVJ/mBBF3nJlZuFvQ6SkDy
         EfMaH/hMggtDyNazKWoAclWwN0VSd0gbJRKPTTKb5YRjBrwGvywIs7DnooeWa9KGKBf5
         Qu0SwYsQQjK9F8cg48KGbgr+GcSy3PDzvH5P6TxC1MvjTAssUX6m1HgxJcQr19jzMPWl
         Y3VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414778; x=1798019578;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRbIHY5UfXkUfDXLFu9L3ol58GMYklZcgQT4gapZyIM=;
        b=anjjFdmxL/IS+AsJSy3s5UWSnVP1LVts00K72c7x9dGa0oO5Ro1oRP4AjqZq5ZWLKB
         KLl9tevuARv6NyFXolmLEqHwoFcGFCpykCyxgfbxrTdFK/L64mnKXbF8pICNWOzldgEF
         LKWGq8umlEFSJxhxRTjyuFlDYRf7FaM0ZU/m70aIKOnx85m0bm6R1BEVDRNTg5Gw7WCh
         Xu0QGGnSB8cD3ChLHIo8yNw1wIYcior1gm3YWx4aU9qOuJ1u2Er4Z2NsBzovtj3Aijhd
         jYZx6576mJqliJtNFU1dgah4GaHuVAc/MtsEIRA4VH0fjRyOyV38ZjuhwO3JTzrCsU7H
         4Y2w==
X-Forwarded-Encrypted: i=1; AL+hErHSocKV92NUKhJSX0oU4A/bfkBhYypUryHYEyD2ZJdxR6KoVVIHTc1W9nST54WvHvh4DL1jZA56206noCjJUyhzJQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEYkcPpJiNjpfVRtV3co9boZ3+oTDKYre9vDhvkHteNuBNkFiDR
	GMB2qZpoiLM58TYXWFxMFrxdee+5mzppbr21IVe++EpxGjkJia6HiIYwzEpLexcsFiU=
X-Gm-Gg: AZFdTZcbHrld4AzCPrBI8nr+clIfzVV23/QA88n0wCXhMadtcvw1aR7brhMFMNvmHse
	Rzf1eYh01txLzSbW2n5feaJRT6Qy10FBOc6Hnzvh7/NEGluxHIsw+d455ZLOc6iqrNfINk78R6s
	xnRD2KlUL5pDCWiw9ug1RjiNqt1esJwAlZ6zqKMr3kvJftEtOJTX7j4R30lte/jJE1QqWNh0g9F
	LXOdcSn3IJ01sBmH46tJeN++tpM39nWsY5RMF2iIUzWcjp1mfKSU1FFZ0cK9wzhCry2uXUjipgt
	+EUQ9AFyusV3P+LoKtOXe6I/+UYfHmyioIXiY0i0ig3D+8QSoSoqvkTGMLyQlbXoV9i1o1sxKuK
	MVGSjw7Xf8UnmMPehWOfVgzdIEuMgi5HFPsTZ9ZHy3h+sBNqu+0kg5ZsAeFE/CjVS3oAtXuDMoj
	Mx82gMVHlILO1E5oHszwlWEzMqxjg5CcENKnRbccWUbjH51ZzXKl/FgtvK2UTIBdFfAjMbJ39LY
	xklVwHFQoLGztGlb5MxhlNBynrDDBV/VzojORYQA7+LKEBB/C0yoL7LH6o8NRzVB3L6nXrXcoVg
	ARS55tLBurhxXXX0SB9KfHjJZdV09fOmqlz3RI8XUOKMcc3Dg7djAe1RFAf4iaKax4btTpxByU5
	3KOht1PU5eP/V0lS8qwZtQvGdfQQfJXhYxT52IyYnqVAjmjXaVdbgW2ShMho=
X-Received: by 2002:a05:6000:1445:b0:4a6:5a2a:f5a3 with SMTP id ffacd0b85a97d-4ea7ad5e69amr3002886f8f.3.1797414777978;
        Wed, 16 Dec 2026 01:52:57 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm4516808f8f.16.2026.12.16.01.52.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:52:57 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 10:52:57 +0100
Message-Id: <DNM2D1FFO0MM.P0FJVHS6Z008@smile.fr>
Subject: Re: [OE-Core][wrynose][PATCH 4/8] cups: Fix CVE-2026-61702
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <xe-linux-external@cisco.com>
To: <asparmar@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261120105720.2197092-1-asparmar@cisco.com>
 <20261120105720.2197092-5-asparmar@cisco.com>
In-Reply-To: <20261120105720.2197092-5-asparmar@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 09:53:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253073

On Fri Nov 20, 2026 at 11:57 AM CET, Ashishkumar Parmar X (asparmar - E INF=
OCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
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

Hello,

Bastien noticed an issue with this patch: it looks like it caused a
regression: https://github.com/OpenPrinting/cups/issues/1853

Since equivalent fixes have already merged for blacksail/master, can
you:
1) Send regression fixes for master and then blacksail
2) Rebase/update this series for wrynose with the regression fix
   included? (Patches 1-3/8 are in the review series so they may merge
   in the meantime)
3) Update your scarthgap series

Thanks!
--=20
Yoann Congal
Smile ECS

