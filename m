Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10340.1797600583634763257
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:29:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ksxHqnEp;
 spf=pass (domain: smile.fr, ip: 209.85.221.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed3146c1c5so511665f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 05:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797600582; x=1798205382; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gjV2HaDr6LNyk1jlSB0Wh2+rKY/+9QELP5Sb6hW01NQ=;
        b=ksxHqnEpSGUu3l0sKxe9qWnGW3hnRb2cjHl8yQctuy/BCN7iuO7qMNERNV+dU0xllw
         8DuIAML5nLYd0cTBe0aCK+92AC99fA4SL8mkbBRN60PLraUPsoPXiuP3CL0Mdj4yWrwb
         pFi1lNYxgrCSJ43BbGDJ9pt4wiZArFJlwgbyTmGkJiTJZ0icdUu3WCAe+miTzJfRj7Fd
         zlGwqtUJSh2jcy4csFogLRbwsEtbWB/3HCWYV4b7NLlmPZZ/adesZJhqPW7VYFVxwpD8
         fxYxHQRbAtAOX4syyFow1FdA729C+w5/ybWQuhWtzefdeG+YAL4bZp2+h5PEvZqJVP1e
         AwKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600582; x=1798205382;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjV2HaDr6LNyk1jlSB0Wh2+rKY/+9QELP5Sb6hW01NQ=;
        b=FmXtpRFpw/3XGwIfp410sLVVYsZSaT+7E/9X3qEiI4l7+Z38BJEHlHCXTCjTDUAThi
         ZOJEyrkDfebIsowjyaNMrL+VdVFFfpjAWvf5Qb/iqgKJMQ9UcFzhJpaYzVy5+loAo9Mq
         ydVk4dpc/icy/LOnK4LwMY2wbXVSxmq3OQBpyYe0O2CgQ3CGIf3mClEp/RxWEC5I1cvo
         RV9Hq2+eZO1WsA5gv6r0Tp0GD1YnyyQJX4DsUNGku01wxeK0N36/FfAg8yBgAeqfboHf
         exvhs6CbjRxN0XU3hdN05agp7DKIJ1cRgAaU6IrQWE/IdAqZLJ3Tmhe/Djeb0fgTx7nl
         3yag==
X-Forwarded-Encrypted: i=1; AL+hErGBOaI0mdePMBo1UfoaIhMZKxGQVeRgV3ZNdrKnsXrbBbv2VrYmZy/rGC+F5n0L20kF4AOKYLsGMS6fPJkuokIopg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGCZIwpVPkEKrfoFUaNpK0/4DqywEd4JefjA89KEoovc7/hZaTR
	vUU+GfC4qFgs+uJH12URaS0C70fsY5md84A4S+wo0RnrWerfG/WBcfeDRn11RwuO3lH+TqLmy9k
	im0OHcRc=
X-Gm-Gg: AZFdTZexfFVG+96va+s5m++ytFL1j89rH43852l+F5xFZOh9eQ6N86u9MeeiGEvTlQG
	Vj5perR/TiWtlhx+d0vUBs4Vo/VqNI/0rrGf0B9ba9hj6uvJ/Ap+vDFDZwPZeNbK2HSNJAHsKnU
	Uzg5s3uCPUsR+PJ0nrt9JWyIX+SK7S6ptrcIQ/S/bbP60JtFU/10GqghOGtorZlzUKxiMlKI7Xs
	TSt7mh1r8NzSlqrjLOOALhLLCkl5sQkBxLD59Zg/pifpnUsrLMU71wrQ0XA8kXIJgYeiS5LCufe
	xYySkmtXLvrFAIUFPPcifHH4BAzbXEwnAaJv12GU5jljW84vInl9z2FNgPGxxCIZlCqx9uWnoHM
	ibnNAU3sVipLNGGRv0x3C3R1SRpvxgE50EScCZ7h2S5UXyfVfgPRSIjjsi2sFkrdLzcSDNQ1RHH
	NeuKgGofQtKGiibtyME1rE/oYAvQTRxD5QwOBENxSNrIFuZ+WN0bJbc3iwM3V8ETzLfsRUx8YBu
	VlfCNQxAINjQbex1bhYG93LXTzDAdUwrpPbNaFdhQKBSvwhRnNsXLD6+ly2pjLo44vMSIe4GIPP
	G8t7d9E8UNNSaJlodUAccrGSI8aSPGogwKhtYW8yO4lE0zPVGmGU2MgPC/QGiJ5+xzC5wQd4Ihb
	SvOGIaOc5Sthv5EGIHN8/1qiNh07d0LbgTskitw==
X-Received: by 2002:a05:6000:4504:b0:4d3:ef3f:34b9 with SMTP id ffacd0b85a97d-4ec1d79d24cmr6560857f8f.20.1797600582042;
        Fri, 18 Dec 2026 05:29:42 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm15417872f8f.47.2026.12.18.05.29.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:29:41 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 14:29:41 +0100
Message-Id: <DNNW82L08834.1PV85VZYZNNBM@smile.fr>
Subject: Re: [PATCH 2/3] busybox: fix CVE-2026-38753
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <thomas.petazzoni@bootlin.com>, <fabien.thomas@smile.fr>
To: =?utf-8?b?Sm/Do28gTWFyY29zIENvc3RhIChTY2huZWlkZXIgRWxlY3RyaWMp?=
 <joaomarcos.costa@bootlin.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
 <20261217164313.2858659-3-joaomarcos.costa@bootlin.com>
In-Reply-To: <20261217164313.2858659-3-joaomarcos.costa@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 13:29:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253302

On Thu Dec 17, 2026 at 5:43 PM CET, Jo=C3=A3o Marcos Costa (Schneider Elect=
ric) wrote:
> A patch [1] to fix this vulnerability, marked as High [2], was submitted =
to
> Busybox's mailing list, but not yet merged.
>
> See 'Notes' section in Debian's Security Tracker [3].
>
> Backport the fix to busybox 1.38.0, and mark it as 'Submitted'.
>
> [1] https://lists.busybox.net/pipermail/busybox/2026-June/092352.html
> [2] https://nvd.nist.gov/vuln/detail/cve-2026-38753
> [3] https://security-tracker.debian.org/tracker/CVE-2026-38753
>
> Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
> ---
>  .../busybox/busybox/CVE-2026-38753.patch      | 56 +++++++++++++++++++
>  meta/recipes-core/busybox/busybox_1.38.0.bb   |  1 +
>  2 files changed, 57 insertions(+)
>  create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38753.patc=
h

Patch does match the submitted patch referenced by Debian and look sane.
Redhat uses it:
https://gitlab.com/redhat/hummingbird/rpms/-/blob/main/rpms/busybox/busybox=
-1.37.0-CVE-2026-38753-awk_sub-use-after-free.patch

Reviewed-by: Yoann Congal <yoann.congal@smile.fr>

Regards,
--=20
Yoann Congal
Smile ECS

