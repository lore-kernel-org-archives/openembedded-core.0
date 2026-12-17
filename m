Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16086.1797495643661507367
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 00:20:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qyT015KZ;
 spf=pass (domain: gmail.com, ip: 209.85.221.48, mailfrom: eli.gavril@gmail.com)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e47347279so294466f8f.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 00:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495642; x=1798100442; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8bPf5ekqkrI4bkRvfh5XPniV2ALOZFG+BxsT1Jz9F0Q=;
        b=qyT015KZ4bnmEGtGkBb9UQ0bi8F/Et9EzQS/bH4M6YHsSDv82sraDKYcdROrN4984R
         tAFcRygo60thaZEnZEBl/PB7YIPqcQWzR6eobAKjCD7Ogy3OMrwWR8MHrgCQX4PVu3xu
         B4n5ITUzxIXFX6rtvQJ4WauMV6WWJ7YDx9ZidabnAZg2shWg8frgQLC+DaohuqB1naNB
         WGy0FdGIj8xd8yP+6o2GzOBOLYnIAfBjn8fykY4zqJZ9k2ATAgn9FaCvqp46ZPo5bbW3
         aTyhR6rvY9UPJ7DjMVRfMpareDBuVQUMGrodLfJ0R9M+3TfpGsEMwlpN1C0J+DFkXe0S
         VoEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495642; x=1798100442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8bPf5ekqkrI4bkRvfh5XPniV2ALOZFG+BxsT1Jz9F0Q=;
        b=mJCvDNPFmXfaQPlGrLceWNWDOG/+2L00jDqcrHXGOuKIOHSCUyJ2GJ6/d6cZe0MqtY
         UD/7dGKuwB0H/yq85i2xIn4VsauGf5OHNq4Fn6u5l9hnAv3i6wh9z2khKVbeeWJGDb3R
         tdg2hSSaUdhlL4XT6y9c2DkZvBt2/vQXsbwe+VcExYVPoRH1z4svOqtow1ral7HK4iuQ
         yHjU10WgmTAfUDTrT4cu16eKy0pd+AH0Rid2WyhwTTieeoEXn0c6QLTop8t+/DfbKiwv
         ZJnwoVtB7A8MZ7H6Wose/fbXRNci1w73UYsIgsPfGTA1w2VXi4YfnmdmpUa9w962YUv4
         cWMQ==
X-Gm-Message-State: AB4q+uHMB7PvVQKjtiNiVu243XdiK+XoJQniqsbMtVV4Mh3IvVIlIYBK
	4EEV+ytNb0vZ5RB4zQDrUPhwqtOpgoEokLAvw+hxOH6qd+mG5xlMTXF6
X-Gm-Gg: AZFdTZfKLZ711goLpq9h4zWVbKmmiBZ9HZqBNxwq9EKOtEMsrunTmIaziOlmqcBhMFQ
	8vHfNsv71lfG6Vb6V6svwzXDYUDcR1p6FJvkH95JHkqAcKYDLvewcJAI6wwXl+lLrMjDOj2Wfwc
	6x8c7kj/T2JVK5rQ0L0UN5bpT/qlVacglL5yM9Zf1rnYePMy+388aulPrptH1lBLwhsedMeB6iu
	uDe5IitQUPIyNXA+fTwL08g2eo4l7ZqT6XAdnAO8CCl618fsM+rFqU80wQ5OO5U5iatNF8X/ypJ
	ZpdCfjxhKKT+HTv2DCUmERlerdYkRGKegHVs8b0uFlrqn/xV7ohtesXvpOcCFWSeQWIxuYJumt8
	Gnru+V6Fx+4MRnwdQ2pYHElvLnN+qrqB0Nv40w0JFw+ROQZvgswFJb3cuIHkbkK86dBhT+lMnHP
	oUE9EVWuJZqV/j/he1jWO5CfiTqO1qPlhCZrO4tHmodpX9NPPPQr6VleVu0kqmcKHVK0Lrnj0ts
	sQiUjpAnseK/NK7I0Wa/03LKn1Xv2+do8E4FjGsnIsBuVDKhWJENCYrJWx4VGmezOeNao7F/AUy
	s6hEPHQyMkbAGMT69P/C4y/vaMVysXoCsEt1PWSiAoO7ogkc0YNvyJbiCvJoJBQzgQmAkGYFE1f
	jaGKLD0hMSBJXbRAOcCifnmPfFQ==
X-Received: by 2002:a05:600c:c115:b0:4bc:3a74:5cd7 with SMTP id 5b1f17b1804b1-4bd9e0bf375mr15589415e9.15.1797495641638;
        Thu, 17 Dec 2026 00:20:41 -0800 (PST)
Return-Path: <eli.gavril@gmail.com>
Received: from localhost.localdomain (DSL212-235-35-45.bb.netvision.net.il. [212.235.35.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm10906752f8f.41.2026.12.17.00.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:20:41 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: paul@pbarker.dev
Cc: openembedded-core@lists.openembedded.org,
	thejas.raj@windriver.com
Subject: Re: [PATCH] ppp: Build without OpenSSL by default
Date: Thu, 17 Dec 2026 10:20:39 +0200
Message-ID: <20261217082039.3752445-1-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <DNM60OCOTL6T.PCOQ41FJ1P9A@pbarker.dev>
References: <DNM60OCOTL6T.PCOQ41FJ1P9A@pbarker.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:20:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253154
Content-Type: text/plain; charset="utf-8"

On Wed Dec 16, 2026 at 12:44 PM GMT, Paul Barker wrote:
> The above change enables the legacy protocols whenever openssl is
> enabled. Instead, I think we need a separate PACKAGECONFIG for the
> legacy protocols.

If openssl is enabled, pppd needs openssl's legacy provider: it loads it
at startup and exits if it's missing. That's hardcoded in ppp:
https://github.com/ppp-project/ppp/blob/v2.5.5/pppd/crypto.c#L205

So the legacy protocols can't go in a separate PACKAGECONFIG: the openssl
PACKAGECONFIG already needs legacy.

Eli
