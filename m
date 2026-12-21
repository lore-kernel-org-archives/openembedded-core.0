Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51784.1797865580518833971
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:06:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=o9sZ5flK;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: fabien.thomas@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so221808f8f.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 07:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797865579; x=1798470379; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8qLcjCAnDm3HnsHm4VM3RikSLrDdZiLS0uc9q7ReCo=;
        b=o9sZ5flK5PVbL0SOuX0iKxMDi+/FEkr8iZuQxn2ZMFCFuvnNoL7PXV5Q0RrRWyhu+j
         lMRG+r9s8teHH7ojLciyZJ1wRk4HqlvIOEBSwu4oJ/vnw0qIo5JnVpqk8k9ivZik1nf2
         F4RIY9mXwyEwz09ICpOoXfnJoinucE6KdYtapnl/QoWG84Oz5KWp1kOgg98WU6cpOWdv
         8gsKaSEX+FOnF+wQpln33xN0BM36IpfELV2vRYdAX/lMzpdob9ApQVKRD/OFj5rglowX
         zW/ctK+Eq0Nm+MpQ49IHWUhEam/jh/s8sNs0YY3sY5408rg7E0lTG/5kx2r1boAsUiDe
         CrEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865579; x=1798470379;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8qLcjCAnDm3HnsHm4VM3RikSLrDdZiLS0uc9q7ReCo=;
        b=NgtoJ+/z6usr3/GxfdVKetGgjaaOgQhwUr3jCHSHw7LdApaqFgz9GicHFIPB/YNyR+
         QvN7nhpNmETqChJsotijSRaDKqCEpWU7S9rPuK/t5c79ge4d3szqeTc9sX8BvWISDWpo
         sF0cNEdy5vC18/2JEB5TN+oiKVCZerAiYpjm4nd/5OHYfrpeYKFdyxRSLcyILZ1BD3yV
         Ey1orAXY+ci2ySqP7M3PYTzn+BuWheWuCP4TG3CtWtYQCQdkpEfH7BwWAvlg6EWCiJUY
         r9gY6tIuCY23w4uJtZn2ljjzQg5tPUPpyqLqeQY0TDdu+0Xd6GdnpIiEPjbW7++7g/ja
         OIyw==
X-Forwarded-Encrypted: i=1; AL+hErEGOIM6tWEO94DHeksZa7BLmhl4criLuRil1m0kZjvOIzfxTTWaqA+1aMPoruWKZO0boUsa/YPYnmWdS9jnA5tWqg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uERVfGKvI0o8Z20kwBUW4RKhRnu3b07D6u+aM+lvqOXvdKA5Z3K
	cGDlNln5BEd9s8yQ0/IE3YAeyOvk4F2neRcBDNzBMnYliC2oxV61I2WbYPIXtzVmyUQ=
X-Gm-Gg: AZFdTZezRtgT3yLm8SBl60ksEbGBaM9INOi0wymFndhpf3bkd++d6D6JDSG0F+2d3FV
	WyyMImimy1113GD+/g8yMSLBe2neFEqMSYk9+3cuv8gZa04q2JvAe3WOnuI2KRajLuVyCh64XwM
	EXei1eV8w2diBGG1UaLAB+hAVP+HeXNeGq0Fs+DPUA6cnORnHNN/1kE+vKTcyy45mYP3+x9XbPd
	QISrlp8v/HzAYMXJcS3T/hQna0pf0TwxsswsiLqhCHrG7LUpPGhmDl8jYmwrDMDY40270V7POsP
	EBVrGjGajyhLQi09un0kXyepE3ukNPN3Umj0QgDaGPDYxx3uW8zKy3HJONYAQHHdzAoaXfZGENl
	jhCKFQkgzd56ssiy6D5lDEf/FD/nhVZq2d293Fm0x66Dz2L+zHUs3uF5d1+PDqxitzYk/seXadT
	maVTp4epDzfcu+XJHf17R3FHAIWcW2AgptCNqlmeh59DdJzdlw6LfEj/iIuC8FM2G1Bw4ceJB/z
	MnPRS2sga1LH6bSvug0dRJU+nAev7Z1LHseB0H6SbMYLybUlOMLyl5vovG1f7Wm4+yKvBJ4OpRp
	pAErIKAlo3jvNEwTzHAMdP2pA3rSnD6vBHqgmLGwLaTPfwAMMesaxR02AshBjuYWr+jgYdmPbTY
	3VVEg8Dje1voEEvUgNSSbCW/Q5oM8HZVNFTedcKqXjb8SHHwGYl+ghppvZdmOZdl1RX+hxw==
X-Received: by 2002:a05:6000:509:b0:4ef:e6eb:fae1 with SMTP id ffacd0b85a97d-4eff79bc572mr482615f8f.21.1797865578649;
        Mon, 21 Dec 2026 07:06:18 -0800 (PST)
Return-Path: <fabien.thomas@smile.fr>
Received: from localhost ([2a01:e0a:8cc:5b00:2270:efa7:7aaf:bcdc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm17856016f8f.29.2026.12.21.07.06.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 07:06:18 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 16:06:17 +0100
Message-Id: <DNQI5ODK66WU.13PXNWGVUII0H@smile.fr>
Subject: Re: [OE-core] [scarthgap][PATCH 1/2] libxfont: patch CVE-2026-59679
From: "Fabien Thomas" <fabien.thomas@smile.fr>
To: <hprajapati@mvista.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.1
References: <20261201044546.29774-1-hprajapati@mvista.com>
In-Reply-To: <20261201044546.29774-1-hprajapati@mvista.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 15:06:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253479

On Tue Dec 1, 2026 at 5:45 AM CET, Hitendra Prajapati via openembedded-core=
 wrote:
> Pick the patch from [1], also referenced in the Debian report [2].
>
> [1] https://gitlab.freedesktop.org/xorg/lib/libxfont/-/commit/668fea81f40=
bcb48ec67fb55d0b851049d265290
> [2] https://security-tracker.debian.org/tracker/CVE-2026-59679
>
> Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
> ---
>  .../xorg-lib/libxfont/CVE-2026-59679.patch    | 95 +++++++++++++++++++
>  .../xorg-lib/libxfont_1.5.4.bb                |  1 +
>  2 files changed, 96 insertions(+)
>  create mode 100644 meta/recipes-graphics/xorg-lib/libxfont/CVE-2026-5967=
9.patch

Hi Hitendra,

The two CVEs of this series also need fixing in wrynose. Could you
send the wrynose patches as well?

Regards,
--=20
Fabien Thomas
Smile

