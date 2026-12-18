Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12363.1797606326840674099
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 07:05:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=gsk1Wyf0;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso6690565e9.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797606325; x=1798211125; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zqbPc+Pp3+RfBZMxljK8AUE4s8QidnxD7N/Ft7e2qY=;
        b=gsk1Wyf09rfd98UQUf5RWc+Nomsfok6n5HQObncBIpE3+wmZAhYnIra3mz8P5Wg8KC
         uLFCDaPGACM3pHi/PT5z/w1YSwM6g8DSNfh5EwgWZ6EAt2775mtM1DpWl4qPhTXWJkYY
         CrJMzHEJSKkGLMxpK2+OEzjiBqGNDlTDhFuyaLE6zdQYY35mKHois5BpGbh/nanfB2Or
         KrJO3dBK/02zdtBeBZjuBqS0HmDThPi1I8OMxeVsmPUceUEZOhGeoUO+nw4jxm0AyZ9P
         mBYRjqgqLrWC70U+GAAuy/ppkjzjGxpZ/12LqWqIgqeHZ8dYpeCcjzYYS88yhbqXbIEE
         BHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606325; x=1798211125;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/zqbPc+Pp3+RfBZMxljK8AUE4s8QidnxD7N/Ft7e2qY=;
        b=v1ZRP6Yw0eR/H75ScZlFgwTb/ARhfIsH3mVBQ80JYDunLjnKRiG6jdsJHgx863hpTm
         hASt6+h2230uBzLScpF8SkeuEFLUp5K19/S/ennEpjw4laEZIuDj45sS6rwnv7cFD7IJ
         oDGv60TC1WK9Zv3QyhtQlpuIO+oMnN9vi273aD8RbyG8oIpv93P8Hutes5JbTCcMniX2
         jZ0jKURR/BqkkgnUZ+Sa2q33m0gOSFvsbNoFATmnad9CLodlDHyT2EVVahrZoi70WxMP
         JUtgNZrFF8gjqF0WZYoU0KJr1N0d1IYmBb/QittBU9VhRc/MujlO7YkaVDJ3JZ7qxp9N
         T8CQ==
X-Forwarded-Encrypted: i=1; AL+hErERuirUTt4lLOdDTvcc+fvPg5AkgtJnopeFdDUmIcBma8zJ7x72DvhM3AyFPw7Cn09leE/XUgWBrTbxrb6vg86Few==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGDVcgeMNSChsCyiAAS+dCAsXZg/c21HtXmY3w0f0B+7AWdizxl
	gG1AAOIt3qCaTD5I+SAuNgoghwNZejB7qy/KjisiKjFYLh3utZT/cn3o4RbWcnU6wgQ=
X-Gm-Gg: AZFdTZdHv01XhEbqnGFk1AAHl6GwbNFUgZGSfcXf4tSgrWPWotyhf9qY1h+nmgrz82B
	4xF/vzhpM1BBVCtLTXZ7vjttn+VdmkdAEbluLW7EO/OCrlB2UZYo48XoEuniVNoeU9wRefr0lh3
	DNWXNA/9IeLHfE3Cyn3MiGaX/J+nr9aizcF3ZrZ97gVHcnabyH3gBBVyFLeNJqUMTnvDKXcERLF
	pcVvd7o34RtQFaHo6C/fd/uvBGLdzBOdhdp/ilt7LLo1kUcJCq9GzhhSdWL/YkMp/Y/qiG/ZP5w
	YyjMnpGXS5rkZCoakRnMUlz77+0c0V6F0jFCNSR9rSqfwq4I8yAOcGJQ0ZbmJ62bE+9Xcw2Kd5D
	Vy5KL2HCXYTF/zhP0XzKoMgoIGs4eYlq7hsJH/78dNE8Vw42hDHkLe3dAJwvdcf/+0z8l/3LGYO
	8NOnb/GRB6+pFydJFCvp4sC3raxe0GaM3Oys1en2nujqlM5aFRaq5w4TmSVm7g7CZjLnScqUuzu
	bDaE0F0eGmtFSSqjxvH0/1d9N8z3wOUAhHHi+yYRaXzaE82a/v7HYd4lhcl+pfrxbN11IfjiqZL
	MhEyt4f1yO1ox8wOvef/2TgcY8b8XFy4R5Pu2kFdDXbIPex7bqdFIzCoeEBspexv4JU8P65PVb9
	JS0oOD+Y2rueMkFinrP7Q03OE+SNjhHnvgkjWv12kdbR/XCl4GZuvnFQtlyc=
X-Received: by 2002:a05:600c:45c3:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdaddcd571mr4063575e9.2.1797606325169;
        Fri, 18 Dec 2026 07:05:25 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf5d87csm2035445e9.0.2026.12.18.07.05.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:05:24 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 16:05:24 +0100
Message-Id: <DNNY9D2XJL3V.3Q1PE847ZPCHR@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH v4 0/3] Systemd 259.10 upgrade
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <jaipaul.cheernam@est.tech>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261117115126.14374-1-jaipaul.cheernam@est.tech>
 <20261216103633.20201-1-jaipaul.cheernam@est.tech>
In-Reply-To: <20261216103633.20201-1-jaipaul.cheernam@est.tech>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 15:05:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253318

On Wed Dec 16, 2026 at 11:36 AM CET, Jaipaul Cheernam via openembedded-core=
 wrote:
> This series upgrades systemd from 259.5 to 259.10 (v259-stable).
>
> The upgrade on its own breaks image creation. With only the
> 259.10 upgrade applied, core-image-minimal fails in do_rootfs when
> the update_udev_hwdb postinst intercept runs systemd-hwdb under
> qemu-user:
>
>   Failed to write database /usr/lib/udev/hwdb.bin: Bad address
>   ERROR: The postinstall intercept hook 'update_udev_hwdb' failed
>
> The two hwdb backports from master are needed to fix this:
>
> * systemd-systemctl-native: add systemd-hwdb
>   Builds a native systemd-hwdb so hwdb.bin can be generated at
>   rootfs time without qemu-user. The hwdb.bin format is word-size
>   and endian agnostic, so the output is the same.
>
> * systemd: no need to use qemu for hwdb update
>   Makes the update_udev_hwdb intercept use the native systemd-hwdb
>   instead of running it under qemu-user.

Hello Jaipaul,

Sorry, the bar is quite high to accept patches such as 1-2/3. I need to
make sure we have no other way: Have you investigated why the "Bad
address" happens? Can we fix this instead of changing the whole
generation process?

Regards,
--=20
Yoann Congal
Smile ECS

