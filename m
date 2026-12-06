Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4433.1796595532739892844
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 14:18:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=R8PMJkA0;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so20992195e9.0
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 14:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796595531; x=1797200331; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5uFzDS/HHKJF4jODzjLrXLWKpFwsxZdxGlvYx6aegc=;
        b=R8PMJkA0F+BKfmXZ8CeInLwMwcWxFesbOGLiGcTeXHxfpwivl6mB2uULp6Ph4/fI+y
         sgPmt8iUdMdP+PbtcNpxAnpUC6ZRxufovEW6XuB6PJeVbH21O0XjkwkducFJ3Jrz3nSI
         zEkinUsM4Uf9KKT8Zoa6CEKu2lqIN1WB3+mnJd0G2rFO6IzJFHMcSCqD2o1s4ENI33TX
         lXBk1gUSADBMdqZ0z8IQw4R3hz03ohwiLeCxRlynwVcaNq19/2Ks0wDpIvkeVp9mvmzA
         wY0p5yNkVXInz3qoZ6tYeFCJ7r0JnhSYWzQo89UZBYgO1pHlKYhQST0fWT1Mr5Vdgpyj
         EoQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595531; x=1797200331;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U5uFzDS/HHKJF4jODzjLrXLWKpFwsxZdxGlvYx6aegc=;
        b=ZwowrndJw8liMkeCWcqY9pApNjWYA4dilD61aSNEUsTzRGXLzEf0mlSNAEOBQBWEl5
         sqDscuhiZ9qPO3MOsov05fYXgymc12GNaJzDRcd4BEVR2L0tm/W0bPs5t/bOoHuXd6C0
         yI0B5+sz2uZSaeI0a7xk/AhN2sfWR8wHBBIXfEecuj3IX6E5poI/Pkve+YhmOOAShEpa
         9pqHnsbFzVJObm2RmoQnaXQklMdSHAG7id0mP1++2nVe3CeLqQuNzt9WYm6JDq01spY1
         oft+DoZMvICD7miQaxrgLfReRgFr6E7VTenN/3SwNamNlEfUNq4wJ6OtEjS3AOJxWHGV
         ORGA==
X-Forwarded-Encrypted: i=1; AL+hErFtzmJicCmoW7UCe8s/yGjOFucjhvIk2hERokP1JRZJ52SlnrRAtrNvuuv8tFDFmPUHmSNPJ0DeehKqazxKAS+DzQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/IAgwO6JQvwejovLdUOv10XhR4oMdDlYMIF67BoE2yXFSLnH7p
	LhM5E8SKD2FCB7A2lKBoH1lKV0JIjQnsmRFIw5k26Q0TzB2Cl6AycskeIsL4XuwS/iE=
X-Gm-Gg: AZFdTZfFdwwNh9UX+5+lkte2eb+NX2lXmKOhU5cq04jW+b0oP9dtydUm9RSLX6S0qXG
	SkAGw/vzr2HCb7VDiwxkZbZsRTBVKJyt8VprTHZcdRf59E5dxUSMP2N+Sj6S2EWueimVBxy2ZVG
	wx6yzedFNwKEbglWCHfJVm/cALuT2PixLqLWjD3WyBP93TdiD2vEkSmm3OSL6wlnPxdVJiEVgb+
	7LXZNyxRn1MGjfyKRSNe/IN75ggZ3z8xCpeiELGi6Qixh4fCk45SvVY82v5O+Y2L9vk9yheBD3Q
	JoqxhJ096hnsk8BNgMzOZuu4HZJkSlv0O1VdPdp2i1py+otA0Tkha1KiMfVuntjujzs1FtPN/vJ
	hY+H0PKPAncc4DLi8wu9cu+DnN6bYsELIXikvQuN8tuRkTdUAE1JDLIjxt8jBUHU4tO1XDZqbMp
	f29IabRQ0T3TuWLysSmSfSafrWX5DzgqW+5b6r+ODNGluZnyRC6qWj2aJoQzC4G1Oh9qCJIk6/B
	cRaielfCPeXsmvF78+B+h2VHZC+esqcoMvpOJcWED4JaDtmtV/l++tsxIs+k925WhkmXyxXItD1
	RVVHwiZFaGa9k4thXeRBp6zAn3BTfrmtu08F8ayys8bHI8dQVlSFsodMxTMZmzgNfMSUtFxDtSL
	B+wLflhrmcm7OA+6t
X-Received: by 2002:a05:600c:4f4d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bbeb8f5d66mr205718505e9.31.1796595531263;
        Sun, 06 Dec 2026 14:18:51 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00ca9cd3f4f87e0752.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:ca9c:d3f4:f87e:752])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2d6aa8sm194372735e9.15.2026.12.06.14.18.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:18:50 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 23:18:50 +0100
Message-Id: <DNDZYOPRQL6Q.3FIL0C5CUT5PB@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH v2 1/4] curl: fix CVE-2026-87865
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261125132619.3518022-1-joaomarcos.costa@bootlin.com>
 <20261125132619.3518022-2-joaomarcos.costa@bootlin.com>
 <1290473.1795689014694184643@lists.openembedded.org>
In-Reply-To: <1290473.1795689014694184643@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 22:18:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252142

On Thu Nov 26, 2026 at 11:30 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHI=
PS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> Hi Joao, Yoann,
>
> I noticed that test3500 invokes %SRCDIR/libtest/test3500.pl in its preche=
ck,
> but the Blacksail recipe does not install this script into the ptest pack=
age.
>
> Adding it to EXTRA_DIST includes it in the source distribution;
> the recipe still needs to install it explicitly. Otherwise, the
> precheck cannot run when libssh2/SFTP support is enabled.
>
> Could you include the following in do_install_ptest() , after
> creating the tests/libtest directory?
>
> My Wrynose v2 backport already includes this installation:
> https://lists.openembedded.org/g/openembedded-core/message/250999
>
> Thanks,
> Darsh

Hello Darsh,

I'd say yes. We can add tests for fixes, and when we do, better ensure
they run correctly.

But, this patch has merged without this fix. In this case, I asked for
reviews on this series:
https://lore.kernel.org/all/cover.1795560335.git.yoann.congal@smile.fr/
In the future, please answer on these "Patch review" threads.

For the current issue with test3500, feel free to send a patch fixing
it.

Thanks!
--=20
Yoann Congal
Smile ECS

