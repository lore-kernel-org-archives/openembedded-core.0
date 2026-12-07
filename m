Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13171.1796638257284685807
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 02:10:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Go1gy6sO;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so19703685e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 02:10:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796638256; x=1797243056; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YyAdLTofbq0mH+h4/9rSKtyUY5yjcqD3pNWSl1EcJCY=;
        b=Go1gy6sOmCWkqyZ8KrElnVc1xR0SSumIBXHizyYxz/swmmUTi2uC9Vxl8Z1HjStt5F
         cSQzisIdCmo4a61KTXcqCShtsW3OlcX7A6dz4BM7DdDxiQ0wDGVo8Tlt3yjmFtgpXm6w
         eGY3O+sAk6Ts2K2qre1uT/dMk5UpQSaRELtfhyf2njuR6SQVhNRZcBIipidWlz5TCfP9
         Y6D6d1YNju3e9eh73PucnIdtgldCi7p3tjzfGi31TYslMBhQC8dRvjwG229ZYngd2w1D
         AJeRS/CZDPgY4khLK4m0eu4gzrQ4QIQ1LN3TAS0brCNSW+wKsO03Rw7klkAMUkceZiyC
         BQuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638256; x=1797243056;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YyAdLTofbq0mH+h4/9rSKtyUY5yjcqD3pNWSl1EcJCY=;
        b=wiGiohKiYqdAIJdIITu6a1O/Iisgm7oMRTsFCWynB0Rzq8gcMaUpHH1swTUjhRbsIr
         npfh9/a4F2do/09kEQcxopHFf4cC9GGq0FPtEQV2LodJJIRZg3yJJINx+1K0zFNt4T5r
         2nBOQfe2+N9hQASncXGHWkDkT1fPKJ7gCB/oFOgH7Yv8baeejZbQuDWdBS0B1fo14tRE
         8OlulAkQDg2DHJYGFaU3QAiQ6PQtoKf5c5b7caGAMvLk7OEZQOwv7n5Q/JKPNtNedFsr
         DnriI15qOwbmO52IYKMfaczwjpvHQ2FXBD7CBUu9ETF/vNTyYIH9VFMQro5sPRnMDY0P
         IaCw==
X-Forwarded-Encrypted: i=1; AL+hErF34pYhZZHiaVkAFz0fXwpSciRPhcytNQ04KHLhEjMm5/iiDMnHlNzhDSo0FWXhtL+98fh0kwjuPb2cb5WjKgQHPg==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+U9TN3NNZhn86ANpgoNW3m8mcVvM8Fl63MXH8jbF3aJDMc50q4
	0FZaorIxx+IZhWyVvmspVIL04Zdd63D8PExuBeGjmQHrjCwx3kFoT++BKecxT0CLMkk=
X-Gm-Gg: AZFdTZdZbBLoQGripogh3NKK2AqmC0ImK/ARwr5jxDECJGMSF146DoBgIa0peZ4qt04
	EO7bc4UgUSjks9cQGWdM5tczPQ2dU8Z1lTMqjDO5zcTZ/EZPNlRM/CNQUQtJK7G2zfQaLp3wMfg
	sd6jIVf+2R0U6GPukZB/P7sd5Nu6oJt1tElx41vDkSpSiPwGQy9E4Ao06iSp/DCIk7AY9gZCgXF
	5yghlWl5wTY9UJD7pWjmuceHoyytRsnS5ec+D71bvQlxTPdaX5u/E5d3CrrdqxkEgU4XIV9XqcU
	53Of6Wd7Tm2D/qjG+6puqQFGWtmusZFedN9y4iiX1wWNsRo9Ts1aeCpMw5cANYh+4zBYqjM6Y/l
	Jtyt8m8SjtpNIT6tsd4zLKOMFwhgaPb6MkVs3v7zHw1ILy4iOq6InYEwVttTeL7Yy2eqmhYrFyi
	g9vUI/bRh1xXm4YbFelF/Q0uvPZx1Uyc4YMMmNN7Nwwvvr2hdIotZgO22KXAETu3BIAZpCPlPB6
	OlBerzvfdaXQ8MV6c/wU8rZPVK++qEWvLoljagcFZLHF4wvC58bfPrnvCt7qCdXg4hVLMpc57hB
	ByqOjrdcGP6DCDoOg5GQcxCuLQM3yjJJQo3cFNBpMjbHMwacqJmCUPmPYeMNfiUeZVXaXzjD6jB
	JGHlyHKGftuONX2QK1LqPiYxvKU6ROOu3IHmB+eeAEZSygkEpPg==
X-Received: by 2002:a05:600c:a11b:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bbefbd224cmr143246505e9.32.1796638255709;
        Mon, 07 Dec 2026 02:10:55 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (2a02-8434-bfe9-7501-e487-220c-3dc5-a943.rev.sfr.net. [2a02:8434:bfe9:7501:e487:220c:3dc5:a943])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17db8d5sm85965685e9.4.2026.12.07.02.10.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:10:55 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 11:10:52 +0100
Message-Id: <DNEF3UT7KBV9.3FPU1Z6CXBKGU@smile.fr>
Subject: Re: [OE-core][wrynose][v3 PATCH 00/27] python3-git: Security fixes
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <yurade@cisco.com>, "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.17.0
References: <20261106144331.3354811-1-yurade@cisco.com>
 <18E95787D641058A.1432118@lists.openembedded.org>
 <PH8PR11MB8107D29590A1BA2B7DE46D51DE572@PH8PR11MB8107.namprd11.prod.outlook.com>
In-Reply-To: <PH8PR11MB8107D29590A1BA2B7DE46D51DE572@PH8PR11MB8107.namprd11.prod.outlook.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:11:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252183

On Mon Dec 7, 2026 at 10:59 AM CET, Yogita Urade -X (yurade - E INFOCHIPS P=
RIVATE LIMITED at Cisco) via openembedded-core wrote:
> Hi Yoann,

Hi, I'm helping Yoann with the stable reviews.

>
> I would like to kindly follow up on the status of this patch series.
> Could you please let me know if there are any review comments, concerns, =
or additional changes required from my side?
> I would appreciate any feedback regarding the current status of the serie=
s and its suitability for merging into the Wrynose branch.
> Thank you for your time and review.
>

The series is being reviewed internally right now. We'll move it to the app=
ropriate
public review branches once we're good to go.

> Best regards,
> Yogita Urade

Regards,
--=20
Bastien Jauny
Smile

