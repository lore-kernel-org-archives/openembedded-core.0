Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88751.1797290350717960600
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:19:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=K9PNxBpq;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so1405665e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797290349; x=1797895149; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :to:from:subject:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ja6AVZlYxeufosQ4Isn7B9saLKb+XpAXa0XndgQWa6A=;
        b=K9PNxBpqP5lcrksxCDZwI76/X6Sdepq6ySSiStXoKBwP9ZieYr+1OwFoPk5bKJ9JSZ
         vLX0GAKUE8CTA8O/yYL8tj/4xJSoD4B+RvGuDgN/Z7lTrqfOGCdXPF4A4JGv58zsB65p
         BbUBbAwMyuzMa5swTkb2IzNqkCtg4TBrJkDeM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290349; x=1797895149;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :to:from:subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ja6AVZlYxeufosQ4Isn7B9saLKb+XpAXa0XndgQWa6A=;
        b=zcAGIWS2GWGvvilkWfNjYeDKrKWsqpqmn8I0FPGb7m3ew29TKYWPe7mk3OIXzRJS+K
         HZGsjwnWaBhtyoTsJBUOqJrdfyH1t1I2kUgen0YUiwNlDGSOAiUOKnbSup1vM3KGPb43
         jhp7iFpvP97qP0Tv5eB0YY+d8XjYK7N9vCZzCLo8jUFz32Cp0OHHCC3ClFLGGCEqqDnS
         U4gD44l0a0BpF3JlThnU89TeAKbyARyuCBAu+iiJuHDW4+eT8ryBvHOU+UD0OLcgd65+
         uYAF4dK68ny9sb4heEzVBME4uyxDJGztrBtCLMM9aV2Z638MK0SvifVmRC/WOKtW+iin
         iLQA==
X-Forwarded-Encrypted: i=1; AL+hErEGRbwGg+qNXKFWCsvWRljLcOol8v7SBsgsSfMjqlkb5xUWdqahUmsdenUhEb06ST8ADi/PrKuDRQtBiCaGJJHdLA==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8yxA9FWrZtxPTeXysgeALeXIN1su/bIPEV/7gBw0ld7IIMurv3
	ZsJAjmg5+tLM+94Sbne8svQ9q38Fm3gHDp1zUJ+UdRjAddfZko8dtheg1qdN+qSMG0X7CC6w5mF
	y8xGN27k=
X-Gm-Gg: AZFdTZeVLdscRhqWVkjCapcg7NL0UowXXzmt1Wfz+yTXUE/XaduOA+d9SLYMn72+llY
	CTlUn4lxdRPqR9DzW3C2SCbUHyJwo6KYkphlHa4ccfSeS31fI29AiTuw/cZrV/RZFbfeuTMVTYi
	bmHqrN9kwbNF45T6Xhw7HQYXf484HmwelQorQG8tYYftuF9WbzWZ/zcK4G7DKwj49efoxFxGbn5
	2kyEGJ6bFks09FBRHyldfjqX9jQT26bv6tWLOAHd03qmvhZQVf3F1/Ym4uAmd9BsX40MT4rRhqY
	CZiNHnynEtt+sf70aliIA7klahd9BvkqK/ThioTxxLhVIo3HP4BSY1XAbMcwxulKZqv0VXatnkd
	lWd72H5lNOZ1Xo/gs81mgKX2trUvgt2+QY0Li30EMubJ9+hCL94VA0xKK9cCz2nubhNAaygIS33
	oY+UPiyAq9a/o4mO34RsRXpIZmXLBYVRLxZZLRdu2d2iRGYIWwiVXDZJtJPDcF7FRd0Nv5E3FH8
	tpGdkjrCkrrghhtJR5exqtjg9jOraBVDZ2NRr26EY+0LwKQ2B/3pu3d224KUxFujJqAQ+iuBqdG
	E/D6qjnR49CNX0lvXTZzTQfLJhpp86pyaY/d1B589XzTuRUvLleQVCDmkhty8uPJmMEbNKsMGPN
	BSpaH+Fv3CRrtRH90Sw==
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id 5b1f17b1804b1-4bc88d50af8mr121377295e9.17.1797290348928;
        Mon, 14 Dec 2026 15:19:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11? ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm33054635e9.7.2026.12.14.15.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:19:08 -0800 (PST)
Message-ID: <6cc327ad84c8ab100f979eaa14185e4099d144c8.camel@linuxfoundation.org>
Subject: Boolean values changes merged
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel <bitbake-devel@lists.openembedded.org>, openembedded-core
	 <openembedded-core@lists.openembedded.org>, openembedded-architecture
	 <openembedded-architecture@lists.openembedded.org>
Date: Mon, 14 Dec 2026 23:19:07 +0000
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 23:19:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252853

Hi All,

I just wanted to let people know, I merged the boolean type support
into bitbake and updated OE-Core to use boolean values in many places.

It has been under discussion for a while, things felt ready. I wanted
to do it now, before we get any closer to the holidays, rather than
wait and then have to defer until January.=C2=A0

I also wanted to keep it close to the layer changes, we may as well
migrate these things together.

The biggest impact is on task flags like nostamp and noexec. Hopefully
things shouldn't be too hard to convert and core had the significant
share of references. I did send migration patches for meta-openembedded
and meta-virtualization since I had them from testing.

Cheers,

Richard
