Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.99480.1797339886823773674
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 05:04:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=m3TKYevF;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso7327105e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 05:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797339885; x=1797944685; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fmRraxLNgRubZUMTOpAD5la+sftJ3g/rGqm/Dk5yV00=;
        b=m3TKYevF55pUQXZmRxKrjanutj9dca0qe7CIiggdzrEZSJCfAWO4nj0NJ/Uaq3rA2i
         Mv4K0FGPs1+rcSD4GDPp1Wh2CmlddQdBJoQQ/aWHr8lF89mMhBU7pEWZOAu7Eb8+8t4X
         FgJKG0fGBRYxF/ucbolrqSjLtm8DZ4ASBYgFb3Rfsd6hnVyc5yV0twswihoZo8sSn8IP
         J9xH0GcnuZDK8Rx60GZ3UTs7MB/9/oTKGiaHpICovG33Rzh1wSfJuWin5IDuoP+WOCvx
         r9Ewsb6BoHFsgLb4ybKr/d3o21JKd/FKPVONR78++GTNm5po7lJduaTFjiuQflH7fuLG
         E5/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339885; x=1797944685;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fmRraxLNgRubZUMTOpAD5la+sftJ3g/rGqm/Dk5yV00=;
        b=aujbTCFVeMc8CShOBC8TyCpfIeKnD2u9DTuh6n3fzaHpV9H1cE+6SkINvJPfkfcueH
         beRUx5/nGAgGb2CC/QFuRcBnv9TnPWoOOaPf6vPTXkbSO1+PeWDBmhiyJeaAPScpvPy4
         LjecXcieAy/i5yuMCRxJz0FK6QG58ZFsuWGCngQT/+nDqkQ/kSK2GDDSJdQU2wbiva5C
         qYqptr2PWv5YQLRVjpDJDzgJH6WtB9KJLrHSEryd3mTnENb6LM4QucgLRrQf2cApiI4K
         3wCaZUDvoJ9bxdAqImTqNEgfzOmHznXkmInJNuxGsC6P9qkezLY/rNHUorB/Awh0Q9+X
         3Dpg==
X-Forwarded-Encrypted: i=1; AL+hErHDWbYVuCJ+Yjv4wO9kpcIUoFtOiKYnqrHFYjWb5K6/i0Sf3PQO7WSaN5w0A4aCRgCYZgurgkerocuG84bTBKP4ZA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG/FeVLYcFAadfdodh2Q/NIK5gjgZOnJeWfPT7ScxnhQT5sbSls
	lteCmfKbpYx0j9REJygYsrx5e0bAXdpWNVpzMpJY3Zwk2Dk/2DlA7BXBnpuayqFgLsg=
X-Gm-Gg: AZFdTZcxx4wAfsWA5aJOsR7MdcTLOt+rzhJULMC4DfTXH6oAKb0EVbIBM3YWcgfclhw
	cUXKbbW6uOmK3+IsHhkQg781A5WC2857w05hqADiTRL4dE1aJXXwaRUwEu5jJmt5keNGmI6r9Ht
	NSWnAUXJ0xFFuo0TGtlR1mU0J+bsalpcRrKZSyx1yXqhxnN6e/CnqIwYJWZ352Nf2V8u84Y/bwW
	BVe8dsjVR2bHhNhPshn448QeWEW6eq9fb4heVDPw1eOw3uxjsqIiNcArSVdX996vpCBzoB2w9Pa
	I3JF1wMp6qPwWwJXIVuibVsXabh4Mzso1LMXbpHa5LMP+0CTPHGMdh/1TLg61tnutbVb+OeyhEK
	wbqEYzxk26NMcWcvOn30VdppLBJcIw4t+G6b3qE0tbDvJxonDPS3ut/Vckxv3nhnMOLPwWK6RBy
	xEalzWkHChP8NxNBenSRhhUwekfIycugKC9qKPsL+NJBW7ALSZAfgegDeBSYwmdCeTOu3y0PXMj
	OJQ/IhZrhInVYZHKTggbsTd5dCh0aTrQGXTC50YbD3x2R+0PxqZZIKk7z6S3pd43kfMVI2zejy5
	mQx319qXxY9ryAvCnVW42HWs8qd8X9Kc3x1l5CLsjEHLow7RA2qFhLzfhyI9oDACMceZpmXcjjO
	AIuuUjsysfrj6GhcfPEK4Sf4rbqH7BpZtCzxv+OBB4/qyuRcxbD8+PjdUng==
X-Received: by 2002:a05:600c:540e:b0:4bd:812a:57e with SMTP id 5b1f17b1804b1-4bd8c2ef68fmr34340495e9.22.1797339885199;
        Tue, 15 Dec 2026 05:04:45 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm80443975e9.11.2026.12.15.05.04.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:04:44 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 14:04:44 +0100
Message-Id: <DNLBTC8STWJI.3RSRB4VROM5IV@smile.fr>
Subject: Re: [OE-core] [scarthgap][PATCH v2] perl: fix CVE-2026-12087
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <jakub.szczudlo@nokia.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261104105538.2044681-1-jakub.szczudlo@nokia.com>
 <253511.1797338688844909180@lists.openembedded.org>
In-Reply-To: <253511.1797338688844909180@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 13:04:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252898

On Tue Dec 15, 2026 at 1:44 PM CET, Jakub Szczudlo via openembedded-core wr=
ote:
> Hi,
>
> Should I rebase that or we can move it forward? Already fixed on wrynose =
with perl update.

I have no pending perl update for scarthgap. Barring a conflict with the
other scarthgap perl CVE fixes, your patch should be reviewable in this
state, I just need to get to it. I expect to have done that in a week.

Regards,
--=20
Yoann Congal
Smile ECS

