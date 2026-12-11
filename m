Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13818.1797001193803231876
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 06:59:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=j1NsqJ5E;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so497543f8f.1
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797001192; x=1797605992; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dFyHQV04XAxhPaS2vbeQqNDxw9WBXwp6XYN/2uofA+w=;
        b=j1NsqJ5En21EMmJg2aVQGDAgNuvF4Kdzo+1K1K9wF2h5OzXE8F9dLp+N8fZZvEQLMU
         gO+MeN14cnLgarAVhmsVi7NTcukSoQ/Gs6gXOgNEmpkopnv0icO8Pp0tFOHy/QrwHgUM
         xsiz7rRhJF/H+3xRoaIAQRCp0/Nfs1IVhmV0XJQGnmgkOLyTAJiuONF2JCJirnoKGGm/
         2Fi+yEAkK5CkHWae/45YuRcK3H4W0+kn+6s98rlDkKRVvy/ml+2aiQrYE+aZPHkxCr9p
         o6Gov4u9NwjE0DopNB7CmABZ2+WSRWz+9DevT8fJpcHOTexGBxJAS7ME/FMWZKazkl79
         f2bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001192; x=1797605992;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dFyHQV04XAxhPaS2vbeQqNDxw9WBXwp6XYN/2uofA+w=;
        b=S+I0F0UQpcwhlsrstASaWW6O9YStdV5tZOauuxsvCX5nJbQ+Uv6zzfZyNjpDpJwLSu
         yBvkJt9AKdkv+eXavyjb4i0l6NA7g8o+dhsb7tx3EIhWSUkaGbywhLDzr5C09IOILgt0
         j4hynL9i+oqLGXjyLt4UT3EMh6axNTTc7IFwWk6K8IkOD+GKLtW8Chw9m2HhINjlzUDq
         UPeKnVgkwGIRQ2FV1Wm9iC9yvMNl50Lkaag5pMQCrfIjP1wZ6+S7wBGIFRPkpSlotxWD
         jQ2P8cgRMd3wsA2StQ2mlMNJPrcNETlg/N8W3gica6xEMN96M230hwzAAgS15g+SnsNG
         EXAA==
X-Forwarded-Encrypted: i=1; AL+hErEIhq1lVhXtWRUQ7YnBZDtidvBX2yv7mWh1c+ZwrDlmDIn7IZc/zWmFIYNju01Df/3efD2nJXx7dfb3TUpcjd+itA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGkBQdJzxsBl9swGPFPtieqraH41y7TSsIGre7/tH4c+BAjNJMq
	7nRtystF1gcO9xhhM8JXwI88RcwCjiF2CG/epA2NZN/OPx9hF8NvXUyB8lK1ioQagRs=
X-Gm-Gg: AZFdTZdNtcaWA2hKzVv6DatVthxGQXsnthec7b9f8Kyv+jrvuDs5RF46CDzlM/XEMqZ
	rDmog6Hp5vjytqR8B6AkE0zzE2217n20s2iEAmDj7fNnGsMd4bkEond0yAKXZfBWySBgJosf9f6
	Lj1Nubg3+wsi9G2E8n+KAqLw87/aLeTXf76T3yTQZnN+HeGYE3rrd2daWiaPfhD7N9TzQCFLCXJ
	EDn7G1JlhbUOSjeJz3rYPfFX4SQBR1U9CDLmZyn+tJT6TRNlLDD0wJ2YPfvmy+mXSWy7gXbrQgw
	WioUh+LYmmHmsGq6kz8OuNSO+pQBDxR4cKEq14zBes1g6Y+eAjuONjXr4d1ZH4rm+Yua7Dc7u8t
	PeXBiuC2UdGf7KSWi2dl89YHmziTWSAd4Yig6ZwRlxxO8nGADeYXOjUfDjh8lG08a6RN/xaauys
	FoOtZxRvVVHH2vK/099vEnLa4ABr3Gr+QJzzrKg8huqv49W1jYjQR7kVJagW9EbI1k4fmdDfrcB
	ScxhrmJmSsl0kle2q9/REMwv7ZrgWO8EG/yC1if9VOfkkD35MRHz8khOZOvElFtgl798oZc9YMi
	E5BSdCF8lT371F3PsFeZv2JQMn3nVp4hx/mEVkqRoWxEqYYxKpHeph2lMMkFh2X8hF1IIKRWTDG
	eozJUjRSN28oF1u2rEZ480vVbx3WHHCb7OkjFjg==
X-Received: by 2002:a05:6000:2207:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e33d82b9a6mr5614203f8f.37.1797001192299;
        Fri, 11 Dec 2026 06:59:52 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341f6fed5sm5800007f8f.29.2026.12.11.06.59.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:59:51 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:59:51 +0100
Message-Id: <DNHZRAULWUJF.234S0RK07926D@smile.fr>
Subject: Re: [wrynose][PATCH 1/2] spdx30_tasks: include the SDK target
 packages in the SDK SBOM
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: "Prasanth R" <ragaprasanth@gmail.com>, "Prasanth R"
 <prasanth.r@lineo.co.jp>, "Mathieu Dubois-Briand"
 <mathieu.dubois-briand@bootlin.com>, "Richard Purdie"
 <richard.purdie@linuxfoundation.org>, "Alexandre Marques"
 <alexandre.marques@ctw.bmwgroup.com>
To: "Alexandre Marques" <c137.marques@gmail.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261128005009.4101905-1-c137.marques@gmail.com>
 <20261128005009.4101905-2-c137.marques@gmail.com>
In-Reply-To: <20261128005009.4101905-2-c137.marques@gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:59:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252638

On Sat Nov 28, 2026 at 1:50 AM CET, Alexandre Marques wrote:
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
> Signed-off-by: Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>
> ---
>  meta/lib/oe/spdx30_tasks.py | 34 ++++++++++++++++++++++------------
>  1 file changed, 22 insertions(+), 12 deletions(-)

Hello,

I think the 2 patches of this series should be applied to blacksail as
well can you send the patches there please?

Thanks!
--=20
Yoann Congal
Smile ECS

