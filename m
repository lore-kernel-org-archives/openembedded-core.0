Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.50541.1797861905642151147
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:05:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=bXm2tY12;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso9429405e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 06:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797861904; x=1798466704; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3eyXbHEOMD3hPFRPeiZg6vohA1LAH7asJUGzbcAJ9Nk=;
        b=bXm2tY12Jab5GzrrtX4Vb3JJr+P7b/4HDrVSlM2e5O7VbPNcl5X1SoKi6u+KwgdRSp
         JLTUfZo86MTsg1z8D3Aj+Wh4ttgk4Ze5scbGMDE49Hzq0CQbPUQ3VBQO9kx2wAlVP8RK
         kXmFGkBuegt9BxDLXoH+b+mlf2LULEQr4qalHgEobw6E8GgWMtjhx69ZcH3IBMsuBcLX
         TUooDPclChBM9J4S8zfZIx73T6X9cShvXnE2W6E+GtHfZYD0tubpVYKYRrl4xRDCsLrV
         e3U9AH3kV5yiNRxC7fBfYIC6TOfQQtgGCf7x3EcUlOBN3PxSG2F754uCrtkSFzSV1tjZ
         RiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861904; x=1798466704;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3eyXbHEOMD3hPFRPeiZg6vohA1LAH7asJUGzbcAJ9Nk=;
        b=reFDoES7Rkw2nScHKKAw20uQvf7fFj5+thnDgwF8PBcUJJWw4pjZYlW1DfTYWwFPq2
         GED1fWV4TilXtyKWQMo8DYvA2Dsa+J8+bP2/KKcNHh9Eb83w9ovmUc4Iis8+6U2b6NMg
         r0zV1fqUMuXsi2YiIlCt+c6Bgo4jHr0V2wXcClug75+KxDXrBzL+5W/8Rmfql4CJ1BXQ
         eV9MWHYPID9oOr962JlVlOqrN2s4enUkqFdZPXRlHgFyqm8w55fI+gxKzBy94Vgl2hP3
         X3YglFUjPbXA2J8mW6dV/8cgH21DH2AyoCpzCaorX4p9ZJttQFku+/TaalljyVFKdLEM
         ipBQ==
X-Forwarded-Encrypted: i=1; AL+hErE5M5s7xzGKORDNvw7tzqDy1GrPusJeu1kgI/ZrLLWuUkMEeai2wKl1p8xP//v5O5CPAEhM6C76+nNohGfqP0Bpiw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFPdPi947dOcdqZOxrO4T8NkRSQLLPeNsS2WWMABbNw2UKZDX27
	rY2P+U8ifRGxH+gwdIs7wcRo3Kt4cmCY7o+yGQseVxCVUb8bVIchAjnoaz7b5/2jd2g=
X-Gm-Gg: AZFdTZe8oE5pOPW9e50B+CDivI1jpeowRJaAXw9VNyuncibJg98mCu+F9W4gQ/w+5ng
	zGOGaeKTxQBP2ijXnGO24j1gI1jO1SjRnC+qBGQHTGBlzioZF7c2yKoWboKnFsXjw1FO/7KnnvJ
	dXsYyIK3gmtGu4ejC51mix/YBu755FuVXOl4GDNKbXmv/cxIHQhG+YAN+DOFVCeBflH9DBQfBAU
	EYVka/QbUGrsIiVG9QbOg1iNZo3jVRXNH6H44PdDBZvxf8uPFjLUqjozA9QrFsVw5MQFntXnnvk
	VDMVcWggt7j6ttwS+NSfuulGvcSE4UQwvYs43UM8E/lyhS2YlqgIMRL+Orq56BsMzkhje0N1V3b
	HPBYW0HXpzWiuBxbAw96if3idc0Wr7Yl3CUNhtQjdpDkkLbJhNM1jmlDhiWCtYCVrww++p63+ti
	cPPioHuxwBlNudALdHAPW5SeDSZYB5WoQpNXfnj+nxCOlFd2uBePFmIqprAUJD+zYhuOW9hPIQ0
	pD0ol2tVqMIWaO5JtS1jNa8af1DcBwcYk0ObtipWRuz4xIOYMjSCo8a3glqZtqfXeOj80wLseZo
	58gCIcfLk3DJAfhRx1CfG6BdGlBniQvALwT3yXMA1r32dEVr8PnS9E/nTXX+1JAuR8XdPXvlChq
	BGjQLAxTCdNVSG127A4eMCdLD66J3/Qz4qwEMAw==
X-Received: by 2002:a05:600c:3111:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdb25528famr129029455e9.12.1797861903945;
        Mon, 21 Dec 2026 06:05:03 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm25394765e9.3.2026.12.21.06.05.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:05:03 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 15:05:03 +0100
Message-Id: <DNQGUS8EUHJI.2MTFB5MP8O1H6@smile.fr>
Subject: Re: [blacksail][PATCH] spdx30_tasks: include the SDK target
 packages in the SDK SBOM
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: "Prasanth R" <ragaprasanth@gmail.com>, "Prasanth R"
 <prasanth.r@lineo.co.jp>, "Mathieu Dubois-Briand"
 <mathieu.dubois-briand@bootlin.com>, "Richard Purdie"
 <richard.purdie@linuxfoundation.org>
To: "Alexandre Marques" <c137.marques@gmail.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261214101510.2897156-1-c137.marques@gmail.com>
In-Reply-To: <20261214101510.2897156-1-c137.marques@gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:05:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253472

On Mon Dec 14, 2026 at 11:15 AM CET, Alexandre Marques wrote:
> From: Prasanth R <ragaprasanth@gmail.com>
>
> The SDK target and host parts both write sdk-rootfs.spdx.json. The host
> part runs last and overwrites the target one, so the SDK SBOM lists the
> nativesdk packages but none of the target sysroot packages.
>
> Write separate target and host documents, with their own build IDs, and
> include both in the SDK SBOM.
>
> SPDX 2.2 wrote separate host and target SBOMs, so this was lost when
> the SDK SBOM moved to SPDX 3.0.
>
> AI-Generated: Uses Claude
> Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> (cherry picked from commit 06452702d0694c13534555e7097a772641c39f19)
> Signed-off-by: Alexandre Marques <c137.marques@gmail.com>
> ---
> As requested in the review of the wrynose series [1], this backports
> patch 1/2 to blacksail. Patch 2/2 (a67f44021f, "spdx30_tasks: fix
> missing SPDX runtime dependencies") is already in blacksail, so only
> this one is needed.
>
> The cherry-pick applies cleanly. Tested on top of blacksail
> (28fa337f90) by building the core-image-minimal SDK for qemux86-64
> with and without the patch and comparing the SBOMs: 458 packages,
> 20971 files and 51 vulnerabilities added, the nativesdk packages
> unchanged, and the sdk-rootfs build split into sdk-rootfs-host and
> sdk-rootfs-target.
>
> oe-selftest -r spdx passes.
>
> [1] https://patchwork.yoctoproject.org/comment/44183/
>
>  meta/lib/oe/spdx30_tasks.py | 34 ++++++++++++++++++++++------------
>  1 file changed, 22 insertions(+), 12 deletions(-)

Hello,

I have a small doubt about the stability with this patch: The missing
SBOM target components is a problem worth fixing IMHO but this patch does
change the build-id: it changes from "sdk-rootfs" to "sdk-rootfs-target"
and "sdk-rootfs-host". Tooling expecting "sdk-rootfs" would break.

Can we adapt the fix a little to put "sdk-rootfs-host" in "sdk-rootfs"
and add "sdk-rootfs-target". This way tooling expecting "sdk-rootfs"
wouldn't even notice the difference but "sdk-rootfs-target" would be
available if needed. If you want to go this way, this trick should be
explained in both the commit message and the code.

Thanks,
--=20
Yoann Congal
Smile ECS

