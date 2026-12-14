Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.73293.1797248545590017651
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 03:42:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=G/7AsSb4;
 spf=pass (domain: gmail.com, ip: 209.85.167.49, mailfrom: michalwsieron@gmail.com)
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so3419314e87.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 03:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248544; x=1797853344; darn=lists.openembedded.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4j7u7AMSaI/O7bFZ9g3NF8C5e6gb3lBQVXJFp99asWY=;
        b=G/7AsSb4Vn7hQt5hfM1xDNe9SAfz8fjDTqqpgyFlDJdMkba6RFs7X7A/Jl0hgil89l
         jKTSoro1JctOITO+rbGKGwC4ptYfiFBm5yqv6BpXqIQDfIUqtiIJ8hAl7FlMv/ilS7jB
         cZUUMYnthK3bJq7Hxi9HOvBw/HP9orZAzLaAFTZozWvPbCOi4wAdnQ+VA2hpC1N73zls
         RKn9C9IXIBXTaPXGTnk6/+Y5IRbAaYD+FqTFA+kwLIFnEfiPj210ZUEqeV84ySdSCmr9
         XInJJfyJlKBnAjUaSEA7d5/rhexRfAUw0duLpYF/77u54tnmYTynCioEPDd82V9njTs1
         QB0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248544; x=1797853344;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4j7u7AMSaI/O7bFZ9g3NF8C5e6gb3lBQVXJFp99asWY=;
        b=SiLXxD6eYeEQAF9svfcDSo/1hbaCIeMXRfE54MXk39CQsNlffnwsE5D8Uf2fSgJ3rX
         ZGjGE+72g0NEL3Vnhcsif3nxFEcjSQBn3TfZ3p5difaWmKRf8fIkT33bJICw8kF2CobE
         B3ozzUTFOAwhTiOe/Oj0UuQgb4UgDC+0wboFM3L+SOE+cgYhV9qgdWSU8xO0hvmZp+1s
         7QzOqJMLqb0gbbhloOX2j+UuJq+rMd6HIQH+NIgfqud4OtOmifM/2SnkKFLAXJz44PTA
         Mc4MAxmHKjR2C0Gei5KYHjgvKWkn0lx7+sdvh0asAFefF+iSvJG6z+myexZ9lGchElZ2
         ngKg==
X-Gm-Message-State: AB4q+uGggLxyAjfAWsvJpCfJdiPy9Hx8Bt2k0Q3v13OB4TccKWnIxHrR
	y79OyLn3eTDOEuM3Nqmd79t/tJTOM5Zjc34LoS5Fr6X/RpFiriOyqS1/eCnbXRH6
X-Gm-Gg: AZFdTZeOoU/u2EZgbp85mvliQRl31ZTcTh1gj2EInj2TF4xNaupu4z1uE455AhRljtL
	oWCwsQijQ/5DJXPzBQv2LrawMR3mCvr/mdBYmY3JBSMGmBIjZFFzhbaq+pGPH9A3+pzaWL2R/xY
	iVxC/3RD2oFqgc8AhIO5QrsHN86/K2n8SjnUqQ60+EIS5p4GnjVtD+oZqdyMTYHrTK62ohHKgem
	pjxRAtupHudQMF79MhcxyEN6ji7NzasPsEwv5ZCi6EeKGcl1IzGAgJiiGPY0oSAdb4VVPsuMDBR
	F+i34Jx1rOw/Y0MAC2l0rlXx0eE48vB/ZxvU6EQqnIBoL/lu0hHvIM5TCq6WdD3kXrf4VzOJYt9
	LAepJuEYRAiVXROZGPvOy8Co6N70oR4fZ0+NNBN7gk7bGqQEScXLNo6Qn7LVjUW/+ESsEl8vwa8
	ib/t8QL1+waa42GiojK0Slv50iZbHC/5ZSaZ14ReGwTWTFGEpG6y3F7m2tg9N/WsdERy8tPZNoW
	SuyvP1mbA95sRYrhWAOwhLN0M6XauIv91cVxs2jKRimko1PNGFVhmCs7AMQTuaY6yylQQKaOg0W
	0A7sw3RkiAvPlT/zH5tjxrdNpUIc5jGY
X-Received: by 2002:a05:6512:2520:b0:5bf:d7f0:2fa4 with SMTP id 2adb3069b0e04-5c5184853e8mr1425435e87.2.1797248543447;
        Mon, 14 Dec 2026 03:42:23 -0800 (PST)
Return-Path: <michalwsieron@gmail.com>
Received: from [127.0.1.1] ([193.28.84.166])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf973bsm11491821fa.11.2026.12.14.03.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:42:23 -0800 (PST)
From: Michal Sieron <michalwsieron@gmail.com>
X-Google-Original-From: Michal Sieron <michal.sieron@nokia.com>
Subject: [PATCH 0/2] Test and fix for [YOCTO #16556]
Date: Mon, 14 Dec 2026 12:42:04 +0100
Message-Id: <20261214-allarch-case-v1-0-c06accef7177@nokia.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAA3WH2sC/yXMwQpAQBSF4VfRXZsys5C8iiyucXAlNBcpeXeD5
 dfp/BcpgkCpTC4KOERlmSNsmpAfeO5hpI0ml7ncOmsNTxMHPxjPCpMVRRwYrslB8bIGdHJ+uar
 +rXszwm9vg+77AeIvqD5wAAAA
X-Change-ID: 20261211-allarch-case-088202ae2b6e
To: openembedded-core@lists.openembedded.org
Cc: Michal Sieron <michal.sieron@nokia.com>
X-Mailer: b4 0.15.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 11:42:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252760

We encountered this issue when building for two machines while jumping
between git revisions for recipes being built.
I used AI to generate Yocto test code. Description and fix are mine.

While generating the test, AI also found that this issue is not specific
to allarch and will hit all machines with the same PACKAGE_ARCH, but
different TARGET_VENDOR. I tried tackling the general case, but too many
issues started to appear and so I want to start with allarch specific
fix and maybe discuss how/if general case can be handled.

---
Michal Sieron (2):
      oeqa: New test for bug 16556
      oe/utils: Clear TARGET_VENDOR in make_arch_independent

 meta-selftest/conf/machine/qemux86vendor.conf      |  5 ++
 .../sysroot-components-test-allarch_1.0.bb         | 21 ++++++++
 meta/lib/oe/utils.py                               |  1 +
 meta/lib/oeqa/selftest/cases/sysroot.py            | 57 +++++++++++++++++++++-
 4 files changed, 83 insertions(+), 1 deletion(-)
---
base-commit: 3c0c9fea37b22807bc31f92ecfbe89e50ceb0428
change-id: 20261211-allarch-case-088202ae2b6e

Best regards,
--  
Michal Sieron <michal.sieron@nokia.com>

