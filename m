Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7000.1796811276030511355
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 02:14:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=B9s3SIZx;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso4626005e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 02:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796811274; x=1797416074; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+gTwFQH5xNlm+RLCYsIkLTcWKe4bHq+NCW9iDIOtt/Y=;
        b=B9s3SIZx2Bv55d6tsW+rNXPRPkxca6ARLP8KtyO1bjF3de8Dx7hs2j1awyGw+1cw7q
         JSqG/ieRMfUHoba/2AqMJUgJ4iYMEA/rhjjCs6w151kz6L7UNlI0GRHRL8Nm0sEdAZWq
         CfjWKXgo4C826P03oi11aPDZg7j3FxSa2BaIebQXAMgPh9qxP2rIbKJ56mJfA/v/ArrI
         Sv/RHvZJDswrC9QnJcA92jJN5ePNwpxAswRX7Ex+5hkdClTL+YpoGLbiA0HpGi8apew/
         2IFyjnQF9XmKFWuShJZPjjrfeFKagupYUZDj8x/Ch1tZo2p5N2usqJpW0qIOp56o2plm
         jdQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811274; x=1797416074;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+gTwFQH5xNlm+RLCYsIkLTcWKe4bHq+NCW9iDIOtt/Y=;
        b=GcpkwiRcKpc9ao4gg+q9P3gLqvRbjsfbPBSgV+QRD2wZyl2K33MA1tbUM2MI87PIAe
         PRI16NMMhc3KqwsnzCizC0o/pUNdZD6rGLo2gjVpKVvVfl406/w905iR1lq7aUnzzBtd
         kSk3AMA7+Gt29DAmynqj8TY4LmHojotlxv8ieMRYrtspNd+pz9YvwEwV08ddsqMeh6yZ
         u6ObzByJmJR5ijK+VZ+OYzMIOH8la4vO9R4mJROzR0xF4wrWX58/qmhtccfpV5BHLQgV
         1EqrvApeT5bMm64VHBK1MZci1xRp6XkSS2aRXupEDOremaJ0K54uWXEqPtDPbex5v/Vc
         FDpQ==
X-Forwarded-Encrypted: i=1; AL+hErFWHooFHEsAPw9QHIX4ZwFsNMvuL8bcYbNqIRSQcnOI2q+00tTZf4qnJuooa8tqALRcJ+btGjYf/0BDiorIrwQ9nw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9nWGrg+XHb2cd5C9Z8+ycV2BOv5wTfYxrLzj7tqR6LlQ1GEFFk
	0FFPMM71Tb2P2FCOhjhVLSmIABM5Em3SQ/rwiHElnLfnoyDLQu8M4nbToI2zrCNZHpQ=
X-Gm-Gg: AZFdTZe4CX5h+zmOHE0MONuyrgxMEfDs5v4m6PHIyXRlf8drVZ2clvPFyOrpNvZ9d3W
	7E94wtg6hT+DE77RbHVYKVYXPmPH5wTEHwjljqEP80TaXwHwqI2UIkJfOi0MBvr4v5vIBIH8o/X
	DpUhMGWl590iqyeszlOMYoKdkKiJ748WeR2pDO7d3Uht6tiELO7pepn3yVTXmuK8xtHMJ7fsvZ6
	KbgS6yy7Rg02BPkAPY/rvaAlCCxpDuvG2fxMp53wElwYkLTc4+Esx0Ri3MG6P+AnKEwz6e7z6wF
	Jo6xetgKtKQHBGYOvlvdyaLMErQQQpZMkrignHBiy2/w1Q03AvJMZrqJbc5bfsHYcLKGvDGnoAj
	qpcXeD1l+89jqSsSyXWQ41QRVJqaodQ5YPAOvhFQs5f/nzpOcWehe/HHvwSDunAEMjyvJvVMd2q
	p+rtJtUjdM5h4NHFheRZPoOnYcslFtv4jRbbtqp9QIncpmGvqIkWozOZvxhFw8wn066Y38DYclR
	8L0x58TYfD1OWvksj54BR91KMJEeZ6XVnXNbxo3Pj/0i99rKKyqUj5jKPk7Fte+ZEVlRpukCtNv
	uq7LB8CcfPSY6R/nDxGTgTsVG5YrHqi7b8yxxYTuURtrnNcQmRlu5jJcLUtfk7Rg58Rxcn+FGX8
	pFG06ZdvFxgAiZx7XWoVGD6/vhgf1nbyHcEE=
X-Received: by 2002:a05:600c:a010:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bc0ed24c95mr38150365e9.16.1796811274471;
        Wed, 09 Dec 2026 02:14:34 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885a604sm5406859f8f.24.2026.12.09.02.14.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:14:34 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 11:14:33 +0100
Message-Id: <DNG4FRTBO5DU.25OLM42E9O5VC@smile.fr>
Subject: Re: [blacksail][PATCH v2 0/4] curl: fix High scored CVEs
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <thomas.petazzoni@bootlin.com>
To: =?utf-8?b?Sm/Do28gTWFyY29zIENvc3RhIChTY2huZWlkZXIgRWxlY3RyaWMp?=
 <joaomarcos.costa@bootlin.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261125132619.3518022-1-joaomarcos.costa@bootlin.com>
In-Reply-To: <20261125132619.3518022-1-joaomarcos.costa@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 10:14:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252364

On Wed Nov 25, 2026 at 2:26 PM CET, Jo=C3=A3o Marcos Costa (Schneider Elect=
ric) wrote:
> Hello,
>
> The original commits applied mostly cleanly, so there's no really
> noteworthy conflict fixed for these backports.
>
> Best regards,

Hello,

> Changes since v1:
> - fixed the erroneous removal of lib500{0,4}.c at CVE-2026-92391.patch

In the future, please put this change log into the patch itself (after
the "---" so it does not end up in the commit message.

A changelog in the series would only be interesting for changes in the
global series (eg patches added/removed).

I usually can understand context but this curl situation is not simple,
anything that helps is appreciated.

Thanks!
--=20
Yoann Congal
Smile ECS

