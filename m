Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15392.1796143866999174727
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:51:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=TZ+YdU2I;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so59121465e9.2
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 08:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796143865; x=1796748665; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMlnL+jnzqdneTwmX6geIAvJNcTGnfpKsI836/mavwc=;
        b=TZ+YdU2IWaBgwjZUWtdAk2uGc/FQ3kIE9dBMBHcQEWEEdgr+TURGqt0gAU2wvQs383
         vQCaIYoxZqELorvqO2Pjp5XnLmpG/JnCeEA5UsSnWdjTAD1yIpm0Se18OJrBAixTYQ60
         qIuMjYEep1en8j7X9BfGaK/JrBc2LNIlePuoTPiQ5B/REtMbXGso3oLMwAsxEgZdten3
         Q45s1oJqTXWGOdGCOpxKPMBSma5UtPM2J9MDgBCMF4TPY8dtsf1qF1fp0ObE0bXj1i6m
         YROvQY1Bf0s/jU5nJisa2lT+srdN7sX8Ntjj7gpviHVKhNGAWZp7oeSydGoFUNsghyw1
         obfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143865; x=1796748665;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMlnL+jnzqdneTwmX6geIAvJNcTGnfpKsI836/mavwc=;
        b=kybrITu5pDGhAFm+Ad+DdWhmt2PxghvKKW6Q5MEvkGqFStdupJTRmzW/S273Ng0vQJ
         oTiVyBJEU2NG3J0HsQINHOxZZRGo6wz9+OGcG6xEy+hIYHfPhzbNWuzX1s6Qvd3Mpzl1
         /nD16ppHlHRvmFdf82bk4N5u6RqvQDm8Gy/pBqNR3lzSkDW8V9QvsAvlB+BBEV2w8V/T
         ZH/HE0rPZtlhMaDP25ZqM+O14xbkLVCguNCyoznu+OnuRHVexRbOfTDonxYcxNMSlwsJ
         j4KE0Ii9AJoB/3zEj1MFqmRAZL6dO/hlhM3uBmgkzJazO532YRJX4vId1CVXgsoyWDam
         VW6g==
X-Forwarded-Encrypted: i=1; AL+hErFeDEbWQggs87q+mkoACHDTKvQEF7OHSLTZpXHKGnelzlyHXqTBalKxJxfSkBGnHc36QRPKG/scj7IoRIQh9om0dg==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8CxfTnw1Au/LRLwDHfwElXxNrX7ADaFnIRkeKaTneWUXrMy+c4
	K5FW3tG+OoJgWL40dIDAOuzjxeofiADPUfz7uPjxYawi396fRfPpMhqMk3D1DSASJu7J8KRqcn2
	SL9zDAkQ=
X-Gm-Gg: AZFdTZcRQiIVR3zcVeShXH6htf8cKDm+88LYBZwTRWsrWD0X/n867LQnUc3B+bplo5k
	xG6uqTEu4rRvqVegzdXMQK3mkropiLtHJAdSFAdjkbGA8ASunRWtC0SZxKNOwD6GA9r4kuN8Zdr
	P3jOn0Z9LIYV3l+5CbNKGlxhCJm2wcAPw+BkAPfkoD1fkCybSSCDQLTWN889hZ8myxwZXpsYnq7
	9s6t1gxALXB61MfLi+VTPYTic3c3ugGBm2hKrrGcyWRwPtejyhErj2IPsDaNOMdrLho8E/zaKlg
	xCju3B3CegCDrP6Y0DiZPSTNhO+28WupmGb0vY4261573ssNMqdjSWpELzi9S8iRm3rb3EBeSWp
	YCnj5G4llBOeDFYbesj8LIx+Ss+XXquMxMfnx/Ie5b3QVzqzaF9D2IeTZhDl/i94SGbzYjJPMtv
	+EMy0M5kzAl8zGWyOibbYs+joy1UeLW0TXqHIijVzk2BFwlNwUvZTz49tDkafhgP7YuBF3I+25L
	8u7/XblX3rDEJFEtXNZfVkmoCym8B3QdutwsdcstNZkvlwttOLZ0W1D5NRQbChkl22BGcPbB4T8
	MqiybKSM11L0pCJx16dQ+YEshRwoQNCy1qU+iEK7YcGa1rcGxLoAvNzhRxfxv4kdAd3TaZoxC0G
	x5iZfNIRRNTgsdPBbJmqMDvxuLPD95u+ysA6aFFI=
X-Received: by 2002:a05:600c:4f48:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bb8893ab9cmr804991025e9.29.1796143865248;
        Tue, 01 Dec 2026 08:51:05 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa0020b0c7d5d76130ef.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:20b0:c7d5:d761:30ef])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbcf2c9e64sm23568335e9.3.2026.12.01.08.51.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:51:04 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 17:51:04 +0100
Message-Id: <DN9JV07LOADU.ZNFZ8JAPAQ3@smile.fr>
Subject: Re: [OE-core] [RFC wrynose][PATCH 0/5] yocto-check-layer runtime
 improvements
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <jose.quaresma@oss.qualcomm.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261124171356.951415-1-jose.quaresma@oss.qualcomm.com>
In-Reply-To: <20261124171356.951415-1-jose.quaresma@oss.qualcomm.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:51:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251761

On Tue Nov 24, 2026 at 6:13 PM CET, Jose Quaresma via openembedded-core wro=
te:
> Recently, features have been introduced that significantly reduce the
> execution time of the yocto-check-layer on master.
>
> This is done using the new argument "--run-tests" which can take the
> values =E2=80=8B=E2=80=8Bof: "bsp common distro" to achieve the same resu=
lts as without
> the argument at all. In my tests, using the argument reduces the time
> required by half in a layer with 25 machines.
>
> Otavio Salvador (3):
>   yocto-check-layer: Add --run-tests to select the tests to run
>   yocto-check-layer: Skip initial signatures unless test_signatures runs
>   checklayer: Share each world signature dump between the tests needing
>     it
>
> Richard Purdie (1):
>   checklayer: Improve debug output
>
> Vinicius Pedrosa (1):
>   yocto-check-layer: don't skip entries when dropping invalid layers
>
>  scripts/lib/checklayer/__init__.py     | 31 +++++++++--------
>  scripts/lib/checklayer/cases/bsp.py    | 15 +++++---
>  scripts/lib/checklayer/cases/common.py | 20 +++++++----
>  scripts/yocto-check-layer              | 47 ++++++++++++++++----------
>  4 files changed, 70 insertions(+), 43 deletions(-)

Hello Jose,

The exception for feature inclusion aside, this must also be in
blacksail before being considered for wrynose.

Specificaly, commit a72b58e99fc (yocto-check-layer: Add --run-tests to
select the tests to run, 2026-10-19) is not on blacksail.

Could you send the equivalent series for blacksail? (some patches are
already there)

Regards,
--=20
Yoann Congal
Smile ECS

