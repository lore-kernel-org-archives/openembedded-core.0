Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19487.1797509891421736000
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 04:18:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linaro.org header.s=google header.b=FfJI2/pJ;
 spf=pass (domain: linaro.org, ip: 209.85.167.42, mailfrom: mikko.rapeli@linaro.org)
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso437895e87.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 04:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797509890; x=1798114690; darn=lists.openembedded.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhheYfYyJJ3XPgiBGlqzNjO6W/SsH+1ZDBQSZ7d7t8w=;
        b=FfJI2/pJbIoO1/8fOfAxem93j17KQiyl1Gdu4iLbgIv0GIKv1sSUOfjlDaDmf7iyrO
         8EJvcPNB++oZZAJA/y2BRiwXwAwQSlyMiEcDNPuXabjQQgOFO58GooQUFsIVdCtsbXkH
         blcoDWckOW9JvEaQKP03QjVqMYD8fc8/r/NiyvinL/3yJEDhQ3JnaNaVRajz0mKeL0tM
         CV0q3gpJ6YYQAYpgIVbykwVXAF7cV4hcMvsEmV0Odjyjm86r4xG5baSLLrMpkv9TVhDr
         deLR0IHaDDhXyYTTMyKktyGXV0MMxtNYQu+sdgZ8QRaqymdTwwmb/U1HSRCZXREeVbwO
         SV6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509890; x=1798114690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhheYfYyJJ3XPgiBGlqzNjO6W/SsH+1ZDBQSZ7d7t8w=;
        b=Oo8DY9gAZnE3orQJT+/79hwBdakU0j9DviW8IZeL69aqAhPPqJGYnuMzmzm1z65uW8
         5W0u2CV8Jszy7arNkl9ZEBkPRau4HQiJPGUuOFK+Xns38fPPhUWg2GDWLsdfYRqbV8Ci
         IDpuPAcBWfENjkzZxmuZZnZqA6cJpXX7mcmN2usyVD6XujrvMsdm2aKplMuvSiMgTmzQ
         r/GamRpjDgxpht+QEh3s6zBKRmQ+EkdD3uocGCigiBiSAYURu/xRZJSRmQKpqyRpHQ+a
         X6ud10ge9i0ISQEnkNrEqkmq5jKpNXWm3k6yEQs7FqXHNOKklWRAw2iTijroSg3VlJq1
         FQEQ==
X-Gm-Message-State: AB4q+uEsPCrRwy4gtToUSjL5admBdHUCaPSj+2naMfs6PYMJZcg7agwY
	QJy2JdDOD2RcWfMuhu78bdxHap6ynbCQtCQKAD4rswouxh8PkbqVDacu5JpR3jH355E=
X-Gm-Gg: AZFdTZf4iW2ZMmKRZIWAnY4ebaIcUTpunHzOITFV7XjkaArWyKxS7xTQjGTDHbBi1t7
	YMfcq+XXMmboGdJeS+BRvwYhoYFjpGIqt4FRL4Snr9Vu/fN2QyIe3drL3k/6oXnjr4BO9s5zWPb
	D6RYzKLWJEOFaDrfgH4Jr6604msh09q25pXCadOMTb2CtMPaFx2zyvw9Jb5PiVceNUUzM0qbWHu
	1NZ6dNWLG/gbCi5WYrL6gX/iZJuKsLC6+is7fmSkCeKTMQn49PDca72C1guUWuwGuRw7FK6QxvE
	cwNf32D9zqS+CfzXcADk8MXTC/wIunQoL8QGYgEtmW/GvZj9MlS8Zr7V6iQ0S60l00IuXOKdKyN
	HZ+Zr4VCtZMKC1PoRSOd1CSP9tM+9PBHKbtpgmBWWTzkK21xvhlH9qKcb0UjqR4E1nw7WhiEiLa
	0xQDS9usj7bNvDEDuT0aVNIXmVjafD6vrOUUSRrz7bb6iAjmpdqbY0BTNVYGwEq+KR66xiBPB+H
	1Tvr/GfVMkKgDFUHFm9AWg6ENBmFYBPOZVL+cXg1rYtJiz7nLgY7REmETO70BsIMcMjwuRUQh94
	x6zgU78GC7gziUWF1YVsFJRoG48VGAvm8tG2ie4CG1SkQusVl9zpSM87DJXt6ttkdS9kx+2Sj/O
	npg==
X-Received: by 2002:a05:6512:b9b:b0:5bf:b93d:a85b with SMTP id 2adb3069b0e04-5c55ae8dfe2mr524622e87.25.1797509889439;
        Thu, 17 Dec 2026 04:18:09 -0800 (PST)
Return-Path: <mikko.rapeli@linaro.org>
Received: from nuoska (78-27-71-225.bb.dnainternet.fi. [78.27.71.225])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56560647dsm88696e87.46.2026.12.17.04.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:18:09 -0800 (PST)
Date: Thu, 17 Dec 2026 14:18:07 +0200
From: Mikko Rapeli <mikko.rapeli@linaro.org>
To: nylon.chen@sifive.com
Cc: openembedded-core@lists.openembedded.org, thomas.perrot@bootlin.com,
	ross.burton@arm.com, raj.khem@gmail.com, quaresma.jose@gmail.com,
	meta-arm@lists.yoctoproject.org, peter.lin@sifive.com,
	zong.li@sifive.com, greentime.hu@sifive.com,
	michelangelo.desimone@sifive.com
Subject: Re: [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes from
 meta-arm to oe-core
Message-ID: <ayPS_8ssrqPQLAio@nuoska>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217095511.909837-1-nylon.chen@sifive.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:18:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253190

Hi,

Could you also port the oeqa runtime test wrapper for running
optee-test?

And I would also like to see the firmware TPM trusted application
optee-ftpm since that is maintained upstream by OP-TEE now.
And the matching oeqa runtime test which, granted, does not do a lot.

Then all of these are bundled and tests in meta-arm by
qemuarm64-secureboot machine. It would make sense to have
at least a selftest which builds the same config and runs
the optee-test via oeqa runtime tests on qemuarm64. Other
supported architectures could do the same.

Maybe meta-arm maintainers could chime in if the build config
and tests have been hard/easy/ok to maintain?

Cheers,

-Mikko
