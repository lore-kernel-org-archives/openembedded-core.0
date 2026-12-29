Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1474.1798509209041771958
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:53:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aoM6Amqz;
 spf=pass (domain: gmail.com, ip: 209.85.216.50, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso2342248a91.3
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509208; x=1799114008; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=czayWHB+0sce9oINEUaS3ZitVncCT4lEQVNMyt420ko=;
        b=aoM6AmqzSSVAy4epCZU1d0kSJPtmMDd1SWQJbRvNN472T0jKLorvP4XzfAUAd3AXxz
         GOLnyJ5JQgjKsXAwWwvxp1VqoeJokTreQ+9r3QnqVl014xJbG5WI2bvEV+UZS7i9Ptvn
         FJIUSjOeWip6N4rIEA/Fm9H9SvF8CL/ZadS0FmlzfN0Obe+GMkzGg3lbjvnjNpNwOhtV
         SnW4gA/8bw7HESk/d1DSwG/+W3JBspD2NKfen8dA/P4Sd6eMNK/48iBVwX/J+kJA32Gs
         S+WA7asiSDiFNt7jVzcaQNhBZfoLbwuS3uUVn3lTJKU5MmqhLdiL5wu7KRunCfQlXoli
         uXrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509208; x=1799114008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=czayWHB+0sce9oINEUaS3ZitVncCT4lEQVNMyt420ko=;
        b=IrLASN/kPwWd4KzQNmy+hdn4FERd5CeLZh3eC7F37NjI2svmsdxiylOCJxi1PbaAx5
         PRKNvXbPOtCtciC9pe6SSEDPIZ9GgDj/P9wv+KG3ZEGlu+T48X4WtxzbSY5+mBxKv85w
         +Nku+KEoHMzPa8CWy1pxpfrEpVATLB3qjCanbUi530udaO3ACBms5wNpK/px6TYCpDOw
         /71QU9siwksNEWkq5+m51PJBqC/rV2k3amS/uS05WEl5jS+bwhNn37EFeYt/aKPtuXNF
         XK6Kmbmj6T8kvuutQ8gJYHxNMmiFIbWVNg67nsiK5UcN3IDNBBfy522RrzxQxbtyfZdS
         /VOQ==
X-Gm-Message-State: AB4q+uFJLilEystLdJeag0GDa1lHOWHbXA1JdcmAqJIsktsAuqOt16v0
	3gm6n+QWq738L95fm8GSsy7n2Atb2XuN58vXdMLNsGgUGk4/b6vfF5AsPewsFDB13Lw=
X-Gm-Gg: AZFdTZfHv42w2qVWSJuwK3w6rpX0sn3PeHSyRJOfvNMGkj5M1QdQYOXLQXIcAv7OHOB
	5pZg5ZuSML2bIBFuBsXLL6lsIkIzHdNXST9QT57ivMd5FsqRDu6lLNwEQJ8B0JowomGRbfPMfRv
	oaVjp5AP0SCpMHccYXYHVdjIZt0UVvbxxwXVuckTtqikMTteg5aXfu/GDyNTwEu7W0sHRlGsPu0
	jGD7HcuwWviuvJUFhrUM3Hx1Tp21XCvNFer1Mwccq68A/z1QT4pnII/vsSx/78H6ztoSNspMeiT
	pLo1csSoRCCRuDNqK+ed7MaBvporYQvXENw35E5pwGg+pD7rGzLvI91Vd2V+iUivrDlvXuBw7Or
	VxaqnMK/dGpDexial7qNfIoKnkB9n/z+itzF6ztmjWkUmbR2+wS+D7/SxwMXdkp/6sbPYv9Rx/T
	s3kLZ/qrkNOvtTnK47wLR2KJ6BbeMoc2SVKhBdOlhamc/zB3mBDQ4/YzKO8arda8Kyke4c0kBWl
	T7ImPvE6J72PjaVmUlIWewHjLjrx8htfJYwmVO3NPvXTbmhrynIZ8nR4oWnbzF/jmT3CHpVK7zb
	nNU09s3MlOKKADWBcmgXLSaO+EsZ/NhXyaPcdHu2zZZ8/ZmJS0zBPbvfAj6lE0IVCkBMQzwkM1x
	SEAVH8E/nGChQsk4IRirJBRHbhZiKALA=
X-Received: by 2002:a17:90b:2d81:b0:3bb:af15:1bcd with SMTP id 98e67ed59e1d1-3bbbb7bffaamr16725570a91.34.1798509208419;
        Mon, 28 Dec 2026 17:53:28 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm51087706a91.0.2026.12.28.17.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:53:28 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>,
	Ross Burton <ross.burton@arm.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [PATCH v2] recipetool: create: fix git URLs that only specify a tag
Date: Tue, 29 Dec 2026 01:53:27 +0000
Message-ID: <20261229015327.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201181811.7-1-bbnpreetsingh@gmail.com>
References: <20261201181811.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:53:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253776
Content-Type: text/plain; charset="utf-8"

Hi Paul,

Gentle ping on v2. It still applies cleanly to master.

Thanks,
Baban
