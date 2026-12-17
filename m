Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18228.1797505714923442779
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 03:08:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rWga5gNy;
 spf=pass (domain: gmail.com, ip: 209.85.221.54, mailfrom: stondo@gmail.com)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so349774f8f.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 03:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797505713; x=1798110513; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKSzW1idWwiwIzfxahcZhcFSs3ndHKrvGxJkl/uwFWU=;
        b=rWga5gNy4MXDTd8VBiXPlSKBzC44IO1e+uXvrHEy7ruNkXmsiVmdlu54nTcUYVilfR
         tRWfgElsKP+BX/RUT/bguqHMCl/FeVIH4KeU48fZmUdEZoL7I5rnHii8PbcMtSIYmYn/
         cpqPgu6n2xGwbvYlOhKdo/mbfyw/wLFSa7+6YoiB+Fvo5t+jCIElvg7mnIQzm4o9HX4X
         9MiaZ/96Ri52CZ9fdOorC2CZEFiSCqivZgAceBBCtIbhCuByIbWE9Q4Her8A0jNF3C1r
         18Jai8gPn4GdroPxddjl5zzu99bQZ1DCpe3M6f7fOH8GmpNhjyeTquwwTfAIRES6RXR8
         5IZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505713; x=1798110513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKSzW1idWwiwIzfxahcZhcFSs3ndHKrvGxJkl/uwFWU=;
        b=Jo38sWfImXh2s8BG1nfmyf/EfyrGz4Z6oiDSFBYs2GE44tS1msCB77FsWkXm7cxou9
         JN1uoMo6/U3d7AL98MS19kLHGKqNc1pMo2PSCF8/jEig6er3/at/xS6XGmUb06gJZHSR
         AF9DhlqaVFwcMcWX5cEBObchlJbHzu2iRp6Z6zsyad7Lf31suXSzL1elUGSZPWy9NQ39
         B9eJVHvhh2xCajwtzJYy3G64KPQ68DwH+q7LTFNT1BqXJYFIlFHO6TC8aNImjV5/LWXO
         zOCeZAErTfS6RwCK+PTElADg0yOd2S9hK+Is5r5vHusMgLiNzxL4A9POvTXYSE8A0UUc
         Pnug==
X-Gm-Message-State: AB4q+uFLHvLRzfoSCNCqWMNuunvLj+8o1GLioPyiikg+vZVmprAVExV+
	xyN53Bq9ysC/d8EgN8YzkahN+KCtDH4VfEJFTsfLv5/guDseLKlT/gBZ
X-Gm-Gg: AZFdTZdUWtJtJAKUUOFVkU+D8FR0ghVB3CkIbgvVbe5BxZ0mvmoV0JlIn7VbhLGE+N1
	OhB/KBvt7WYSTLt7fHFZXTGfcRxAUOpaQkUxErBrf6kOR79BOoppplp0evSGDm4XroFObm3hnKz
	tbiBAuG9iMmLrSZCI460EtJwomr2J6plEwo8B/4cVFc1RJr9mWcfeYLg0RRqrihdsMGYu7uD2po
	kO2QDmxg9Q5i3Rlw5X7wIiLg+PMTDmf5kws2DPLamMjc03xKUlWKmvSwymQ9+aDL6l1wZPJ8faD
	4zEiQ7KxymfFPWkky5MgvwzM7Y61M2ozH46q8ofnAuIpO7Zkehgp1CtpS+QYV/OnfbAby1JrM9Y
	7KX7AwrT51LrVqYTMZjp0xdASewIn596meCT+FLx46B6LP2m061WFSAk5eWxC7vJyBNYr0ie9wh
	mK8F0Invea4lrhjC/R77TGLtK59BcdmEKjeACWLs3sBMSZr2tOW9a74o7L9EKt4MUaKkus3/fUQ
	RyklRruYssTC2COet9ScB7+9964mFd6cJxwJQnHzXRxBU26Av9/wOJdGNUpa/3aToow5KV1zNgm
	XKTyd2w0H4+B2sw2qcDWL8ctviB6rgO8
X-Received: by 2002:a05:600c:34d2:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bd9df4bc2cmr24599735e9.1.1797505713068;
        Thu, 17 Dec 2026 03:08:33 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm193755305e9.2.2026.12.17.03.08.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:08:32 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: Yoann Congal <yoann.congal@smile.fr>
Cc: openembedded-core@lists.openembedded.org,
	Joshua Watt <jpewhacker@gmail.com>,
	Peter Marko <peter.marko@siemens.com>,
	Adrian Freihofer <adrian.freihofer@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: Re: [OE-core] [PATCH 3/3] oeqa/selftest: Add tests for source download enrichment
Date: Thu, 17 Dec 2026 12:08:31 +0100
Message-ID: <20261217110831.613353-1-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DNMWWWH57OUE.2KKMN5FWMO1TK@smile.fr>
References: <DNMWWWH57OUE.2KKMN5FWMO1TK@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 11:08:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253180
Content-Type: text/plain; charset="utf-8"

On Thu, 17 Dec 2026 at 10:49, Yoann Congal <yoann.congal@smile.fr> wrote:
> Hello Stefano,
>
> This has merged for a long time now but in the future could you avoid
> having 2 patches with the exact same title?
> 3ca309cbd38 - oeqa/selftest: Add tests for source download enrichment
> 9a622a2062f - oeqa/selftest: Add tests for source download enrichment
> In this case, the more recent patch could have been (simply)
> "oeqa/selftest: Add more tests for source download enrichment"
>
> That's really confusing (me mostly) when backporting.
>
> Thanks!

Hi Yoann,

Fair point, sorry for the confusion. I also hit a Patchwork quirk
because of that duplicate subject, so I will make sure future follow-up
test commits use distinct titles.

Thanks for picking up the backports,
Stefano
