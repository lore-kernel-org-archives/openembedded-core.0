Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72696.1797246016940710609
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 03:00:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=OORL5sWQ;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2415871f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 03:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797246015; x=1797850815; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DgWXdVlQIYqhBECg6pIJgG1Zt6C9b/8oPC1aeHCjDto=;
        b=OORL5sWQnk/asaHtbbSRBMgebAWJv7y+dSAmFGinpWqEfN9Kj07UgffyoeG4zqIZiK
         /iz30mYa8cZD9nU7WYr1bF1xNTEGnG6hJpYz1CxApigjRSZYoIVeXxpTs+x7JiKZWkgo
         x3tkATeAOEvpthj7Su2mlIlXlAA04aQLd+MLQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246015; x=1797850815;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DgWXdVlQIYqhBECg6pIJgG1Zt6C9b/8oPC1aeHCjDto=;
        b=c3NCm1nS2c6TjTAXeaXgo7dSFA8UkEQ2uNtAFmtMj53BHg5pPVb0K55GkQiSmmvAqR
         s0PnmpXYlqGStERhi9qEn/8MqTe4by12MiV7Ucui5dFKdI6sfvgT/2JIL2vkJ/bpyY5L
         ENirLx63ysUawhSOr96dbCQgJtAU2e5oXh+cWQTgQPu8r0y+l6d3yIR4lFbTpQhuV0yt
         wUpGilJiHlVJffMp4Ka3WBfDvATwzTBJcoyCI3+0v7+eYM7I8BYrM1Eek/8vgwU4jiEV
         bMx0kfI7wSm5b9saUeSU6/qAR7LujS+09A4JbccwbkVWSE1Gx3JtU/w/HN3axB1KQSo+
         Za0Q==
X-Forwarded-Encrypted: i=1; AL+hErGrIV4LcgDnVyKGrJtu0LOsC4LJeDny3uu2AW6kS4C84m5IVQ0Fb9oqJSu+6Jy79KgMAzALM2D3Enh1ipJ/F29FFA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEHG6cYVA5KX9gCzSp11Xy3aSEFF3JcgEPhOlIHVKS6zJ7fFQhc
	gmhTAU5jsGXdHltTLxdPKME7sQYANI1VIPI6y+/v9pnn1OE8Mstm7N0BLd2ACkGuzlU=
X-Gm-Gg: AZFdTZfccnNAe2/V6DF1OanjXFXc6yq7FiPvLgdxvzBtFGqBelwdkyNA4BohXEQckfU
	ebwZuPvpCURPzOJFx5YMjkhRoxZk6QHUhWGj8wZYWGSwOSK3m3QxjGHsZ1CmpyNGboIt0kf1tPu
	zDkGy0QlEPGBzAo73OsaMklyoA4ScOw1f+EdTOTaPCi9fGRkDW4Fffvxj+5dSstU66ckjXCfPfA
	HVB4P9KietXtrLLmlkKC2jriEt8prctcWDWTy2gB03Rk5LZn7Ug9ysJ98qNZj2RRQqfunHSa8pB
	A5l7GKrnWQniPoOienb3is6tMa7/yx4+tE/MrKOErKwMro+d4nTJhgY48JxgG4PJ/H3lsy5FPdg
	0kIAB3k2ysX8wldIJkT5sM70AuSIrActjqndCeoL/SihjiInxFSQu8WZSJkYpQ4XdYHynMrxYiU
	tPtnjFQSoAw7BuQIutPiQKz57rreuiNdrKjUJKKA6/AWOnX/U9+dgGpSc2KDiNHr+7OkUGI3ljG
	evhHTIrKJbI9Is0tC/Yql8DPIkOBg25bRaQ6yFZgmOirVdG6X+1LqtFz0DBcNz0m5Iu0tSxzyrX
	jAlHyDmS6U2q/ClnJXEexsYbIjBPXMO+ZQhC47mUuiCyMecS1AAYrJWh9m6HWarx933yTyA6G3T
	s
X-Received: by 2002:a05:6000:1aca:b0:48e:5d33:da5c with SMTP id ffacd0b85a97d-4e557100470mr10377243f8f.1.1797246014577;
        Mon, 14 Dec 2026 03:00:14 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:3156:10ef:b35:2278? ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm9611058f8f.5.2026.12.14.03.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:00:13 -0800 (PST)
Message-ID: <4d4d8b23db044280a5be38fbaca530de72ba2af0.camel@linuxfoundation.org>
Subject: Re: [PATCH] sstate: Skip reinstall when matching stamp and manifest
 exist
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: "William A. Kennington III" <william@wkennington.com>, 
	openembedded-core@lists.openembedded.org
Date: Mon, 14 Dec 2026 11:00:12 +0000
In-Reply-To: <179722600360.2834412.9894922236445165296.sstate-skip-reinstall-v1@wkennington.com>
References: <179722600360.2834412.9894922236445165296.sstate-skip-reinstall-v1@wkennington.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 11:00:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252758

On Sun, 2026-12-13 at 21:26 -0800, William A. Kennington III wrote:
> When multiple multiconfigs share TMPDIR and TUNE_PKGARCH (differing only
> in MACHINE_ARCH), tasks like do_package_write_ipk have identical
> taskhashes and share stamps and sstate manifests, while do_packagedata
> uses stamp-extra-info =3D "${MACHINE_ARCH}". If the first machine runs
> do_package_write_ipk as a real task, the second machine's stamp check
> walks its own missing do_packagedata stamp and schedules
> do_package_write_ipk_setscene for the same hash.

There is something that I'm still missing here. You have two
multiconfigs in the same TMPDIR and presumably two different MACHINE
values that both share a TUNE_PKGARCH.

For these two different machines, MACHINE_ARCH should differ since they
are different machines?

If MACHINE_ARCH differs, they have different manifest file paths, so
you need two different sstate installs. Your patch won't work since one
of the installs would end up skipped.

Alternatively, if MACHINE_ARCH is the same, how is that actually
happening?

So I still don't think the patch is right but I need to better
understand what you're doing to cause this as somethings still isn't
right.

Cheers,

Richard

