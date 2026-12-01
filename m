Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9243.1796126946382030576
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:09:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Hy70yhZ0;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so148938285e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 04:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796126944; x=1796731744; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4pRAgceTcrDRPQ0v64HcSXtUJ/d56tGxzSZePQcJON4=;
        b=Hy70yhZ0Rb77NmR+TgKZ0IjhKEU4LmkNLvOYQahevNcak/wXEYFxsPyxLPrcxF1/vY
         8zeKdO0yA+TCTYFnfK7r6dZQ18iv4jRQCmPPOW1jvWtL42g2Q7okfgaBPR8K9cTG7fIb
         J66zc8ZCOIlDhZ/b2DemZ2hKSWJ5MV8w3CliU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126944; x=1796731744;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pRAgceTcrDRPQ0v64HcSXtUJ/d56tGxzSZePQcJON4=;
        b=hRfBew169Y6b6h163kwp+1daPtCkVdOqrapsDH0VsyR30I3LMLw+CfUS319WtZhh9b
         osDAM9baelOXPFcJbmW0yNShRZWOtDVu5JzupTa2HEUoMiwUIwkyva8mVed2S4fjbEKt
         Jcz3YY/kDK3rkub8MjSDxFxxPews2d5glh56abr2ix0X6OxAPA0zfWhUZzAvaw3TC30o
         EEWjyZBjf95qYwprFyypGCnNRxcoG88AXJvbusfCW71za6Dnmv76eUoTXiAHHJGbpTGr
         bLNaRdAYA2O/THOgLD8wNos95Fhkb8x0Uqz2lE0p8JZLgWqZ1axRWfBb+MXNAEsRIXfI
         ZLzg==
X-Forwarded-Encrypted: i=1; AL+hErFosLDRr+sxVoy1E4cvD+XjE0hfvKe2g051bbKnKbOSgY9xgqprHvm7evjCfAftCwCXBxVjJFXEVzr4veCqUsvAIg==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9oksb0wKA8+6r/PtGHTg/PXJD8fV8ZIXfyTm9MEhRdvFg1gShO
	uusUHDRszGsZjjRWtbjSAkroYBMpF6h8fQ/99R2z5KFhyEhncO9YLPhux9Kh507efbc=
X-Gm-Gg: AZFdTZchpWC0WR50K7SLnaF6rdROO1d++OnXTW27a+aIadeMT8myqyDS1fGnKnEwUso
	Wra8I9Ex0waPtcS+qpXjJCRwu1Pt7i1yPNhbxhU0JFYv3tfNF8fEHbPHNBmQQinY0hPf7LtxHcU
	owUygzCnLnEtQAtrOyZTkjIE0JgAFSf3u5oa5+cUTm6ailL1Xqd/cofyhR4/2q615iOMBKk0G+4
	9VJgdHqubQ1fQlDPtS1ggzDfMtq4MDzRM6Uy1SmCVZ+FXu+MjwQ85WrA8GqVTpfb5OrYpiBqfAh
	6b0W3hLSF+Y0n3vmj/9AFFgK1HYZ7fjB2MJSHtZIy6ZUD/RHwypkaTot/a1chJ73ChTiDINsRU5
	Mz03g/bswCIz1kogzaQPUxXTDFpEzGLZt7gGAVaKaAu90WvNZnJQ67xCE/AQ7i+lvLAnOwoNrfZ
	kiUcbtGKvNOIFaXNF72362iCCJ9aNIarXYtf5/rHNWP1pBoZikEDjgc/gfdkJrEl7z9dwT2fU70
	v7YSmTZ3jDWPL6QWimuX6igKNB/mx548UdaCxnQIt35prcGS+o1+kWY/YzyWwJ9ZSOW4wYnn0ja
	nuqm79hBtAYfBaG/dqfidso39pajKuqz96LQ+t7qWqJp09GqRh/xn89OHK7bhTG1pnwLEusa/UG
	09iFLN3+1U+TNBWy6/g==
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr229980205e9.7.1796126944421;
        Tue, 01 Dec 2026 04:09:04 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:e574:34e4:fd6e:86f3? ([2001:8b0:aba:5f3c:e574:34e4:fd6e:86f3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1353082485e9.0.2026.12.01.04.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:09:03 -0800 (PST)
Message-ID: <7e247943e14faf7ff241bf59b5bbbf91dc048a12.camel@linuxfoundation.org>
Subject: Re: [PATCH 0/2] Refresh bblayers.conf.sample/sanity.conf wrt recent
 layer.conf changes
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Antonin Godard <antonin.godard@bootlin.com>, 
	openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 01 Dec 2026 12:09:02 +0000
In-Reply-To: <20261201-refresh-bblayers-conf-sample-v1-0-eef2580c99b3@bootlin.com>
References: <20261201-refresh-bblayers-conf-sample-v1-0-eef2580c99b3@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:09:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251712

On Tue, 2026-12-01 at 11:50 +0100, Antonin Godard wrote:
> Noticed this while refreshing the docs. This is to apply on current
> master-next, after the layer configuration format change.
>=20
> Patch 2/2: I'm not sure if this is what we want to do but this might
> make sense to do now with all the recent layer configuration format
> changes.

Thanks, I was meaning to track down that template tweak. I think they
both make sense, I'll queue them.

Cheers,

Richard
