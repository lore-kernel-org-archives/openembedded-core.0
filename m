Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15489.1796745614163306674
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 08:00:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=my3Fq76Z;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2767491f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 08:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796745613; x=1797350413; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyVEYrbutJagVbp2B35xdFKYRIn8LEgmuup2jAkrT90=;
        b=my3Fq76ZmFN2DDn/iGIPDHW5qtvNmXz5zVJaFFYtONXocJDaKQeTPZI5C0tt8qXZth
         /NorC/GkGgzft2bEzhqVsrjGrbZ9Arv7rD9vJ5BfGX1uAHUqn4TKWgCEt694qWHpSv8q
         MN7sW4+VkEaC7AG7T07M/enMf+vqEO3t9EIkIH9jiEPRTyGAtPanCWciIaxpUOp2uzmx
         GTMaluAElHjOJMgd2pOXl2R9bEEe0ioxJsthNnqLREgAMvqXhNhSUkrG5ymAF/Xu3P0F
         EKd4LOJClt6LLVpy0WBO7OV+4OErPJzv0erAeiA57aKLGBoIoaFmqbI8cbLVpcwubccE
         it8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745613; x=1797350413;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyVEYrbutJagVbp2B35xdFKYRIn8LEgmuup2jAkrT90=;
        b=jrB0rNkkYNeP9e7ftxRoxfD6vgcHau9vC4lcnKIEJ2UBUrrxWhQz3pBVSsL5G1QH1h
         jZKBFGU1ZlDKt12GAv7EnRHZDQrEuE1oL+ybtg0swKcnD3l9qmarM02UVlSRx5g+/rdw
         04taX4GfMLyZyQZRlCKpd2wpyUN0sM3IsNWD6ZUMzCCH+B9DJYOJP5B8kVgvsvDviSpL
         dyqefeZFmECppRN9WWTgumoQoxxzgaRInkwy6p8efyH5zi2tVrna8Sdqq9WrfIFgjV8k
         2Rui+HmOJtQamczFP9gpqq4TmMDxz5IU5sV6n9ovT+srszWH6QVQudOoLS6qyLSq0PSI
         U7KA==
X-Forwarded-Encrypted: i=1; AL+hErFcaII5LJ9HAgwMCLu3MxiozgG7cf7Rr2ggMopGoR3/iYc8tME+Q3Q5rnIplmN6UCa6z7tgupVfh1Mdm0N/DnxpUg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHnCB/+O95ubWyQ24QTr3FUv6lFQE0DK0l0eLByo6Iykqf6/HaY
	rKoZwCtUcw+LtW1x6lKp3j88VWbG+AZWBntzalUgBj20lmcTgeJuCPlsLX+7YIuGf50=
X-Gm-Gg: AZFdTZcPCMduzl4NXhGpBQKCLCl/wE1M2X5B5dMG2aN1jSHP/wEfFVyPS4HSEZzpB+s
	33B0YNHiOOXeeYZK1o8uhYFhOtiU6NSAddbMe/QcIQVtL319gYxvUbbz6MDiGJPxm9tyB+uOneu
	oWpdoCUSC7tmItsLG66fR5vaQTArKvHO7NUftFgTbZ/0/sOXz1RnFyWZkdhb9YrWMcZFhWMuwVJ
	MTwuCARu8391HVRX7oOmDseGoSURuMjD90oVJlj9OxAY1OGS3HwrtVhMxaiqjoz74/wxRkRKVQZ
	9HdUbimpUSt4Wp3sqFsF9iqvwG61WvM+x+SbDtIDBjnP6DV3BMKdbqX/Uy/5yna5PHU1PmWe2uL
	iWOFMZ3xaG9vxynzfvc7oXJiZab8xlgzEJq+/Xu+vNbK7aftT2gMsgEYcAoKBXahU9mV/fJMtLq
	KrECiF4ZYp8+BuMkCZyPLy43SjWhyAxGKxbQvL4qhgVdypy6SmwftOS4FttbpzS6XAMM4lpwR4e
	+sWTiIqAc+NvC4uBUS7o6Hy3pe8XMMAsYXzILKexDHQE29hPEwd/YMV8iXI+5fifBG3mqJYA+Mj
	dsTEoR6X3Egb3/Q9yoH7eYtTm04Xc5+lVCKlu+DXG/i3pOohghQe74CaU5GwZfXtZCRlqL82K+L
	YrRA=
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr30038572f8f.33.1796745612457;
        Tue, 08 Dec 2026 08:00:12 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa006114273eb6a3e102.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:6114:273e:b6a3:e102])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm35073793f8f.41.2026.12.08.08.00.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:00:12 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 17:00:11 +0100
Message-Id: <DNFH5V28RJSB.GZN7OT1DZ2CV@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][blacksail][PATCH 2/2] perl: fix CVE-2026-82560
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261124172341.1626772-1-dkelaiya@cisco.com>
 <20261124172341.1626772-2-dkelaiya@cisco.com>
In-Reply-To: <20261124172341.1626772-2-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 16:00:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252298

On Tue Nov 24, 2026 at 6:23 PM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport the Pod::Text margin fix [1] for the bundled podlators 6.0.2
> modules so malformed POD cannot loop indefinitely when indentation
> leaves no usable output width. Include the required follow-up [2],
> which fixes Overstrike wrapping exposed by the new regression tests,
> and carry its four renderer fixtures and test registrations.
>
> [1] https://github.com/rra/podlators/commit/70510174f69eb54aa6d617bde4e14=
02cd9b7c61f
> [2] https://github.com/rra/podlators/commit/092070954c04cffeb6ffd57a78d79=
6eed2f66e9c
> [3] https://www.openwall.com/lists/oss-security/2026/09/19/6
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
>  .../perl/files/CVE-2026-82560_p1.patch        | 147 +++++++++
>  .../perl/files/CVE-2026-82560_p2.patch        | 298 ++++++++++++++++++
>  meta/recipes-devtools/perl/perl_5.44.0.bb     |   2 +
>  3 files changed, 447 insertions(+)
>  create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p1.pa=
tch
>  create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p2.pa=
tch

I forgot to add on 1/2 that I'll continue review with this 2/2 only.
Please follow the blacksail branch and rebase accordingly when sending a
v2.

Thanks!
--=20
Yoann Congal
Smile ECS

