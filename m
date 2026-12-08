Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9863.1796726743176092528
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:45:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=h6LdC5xi;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso2186795e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 02:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796726741; x=1797331541; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zfz0Q2IefBXG2WPF9nD7HenSLVNSOy99GYhX+7qVAfc=;
        b=h6LdC5xiAnC5pZyAFnFCmYsugio+etXc7lViPTV0R4Dh9jB6R6NOtScTc6K0n7hxfo
         S9IrQedMZO8tWCdImFzGs1uJencNRsBU6mXzx7O/juLpUS3qsLuWYfoMJ9JGkR25S5Nm
         OnVkLlYwm0uUfP45r9XMLbN0v0QkRDt9RMJnvz1QdTauKEPNdmTf0QO2PoHNTw+7qKQc
         EM7zepDAWYxOnsjTUa3zTJtG6SDBQYeZHiGSKY+vfRkKe5Nmt6f/1ks6QdTPlag7hT+M
         plzBDktxDw7zvn54geO2qPiy+P/vfGXrwcvzopC1RG5U3tQVIhegyrs6DOfrBBJ3l5j9
         SqgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726741; x=1797331541;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfz0Q2IefBXG2WPF9nD7HenSLVNSOy99GYhX+7qVAfc=;
        b=BcpnW5A9/tOCTsxer+z1SXPvKgVp2xhh0E7/ipDQKlMTDqyvwdIPv461fCDjc4zQa6
         WjXdfQZYcWCeh3zDWSqabJ7XrPo/pwHIZJ6KqUDnly6VGAwDa2kOcRILKku7+plpfuZR
         mdTG2CY0I5pio+HRLj4uv8ay1Wl0pQ0PBxtJ915CqzsaXnJZ0T/ffwxTFxaCFp4YJRqW
         Hqm1S1xqiQEBfQf540UO+SuDW7gYEdB8YBqA+AaI1+FYemFejPZfEC+biM1laui/gfaX
         tFPsqwTZV0OwdTly9gWr1iIS5GTQ1RQPCyM+nOGc9cOzSBFhDNtQojX3J3AEOZBdMeEK
         tFSA==
X-Gm-Message-State: APuU4Z8OW3HzfJFjrpd5pK3PiUWVv4xhau/vc6JWC7IRuw1LzPL/RNfk
	kw1tjhR7I9YSaOURI2Ef5CppOiwbyj38bZaI5YMkr66D1pSHM+LyDurRSQT8Osc/2Ts=
X-Gm-Gg: AZFdTZfZVHiwUYbwUE20YdqlZIeu0rLzptEkLLE8UJwTrLIRMvuRAEp29NkwUYNsmD2
	mO3VP+ogk9JhhthVL/4Os6zDc+OgGMbQOB9lXEN4vRcYGW9iAz/NFyOAZH7GEA5jzx2R/8xv7xK
	epwDZziEBn3z6dIj/s5Ok8aV9vIYxmwp3tc/pw+q7Q8WdQRXVnXAB/vZ/gdBwW7rBFi8xqCosVS
	qzeKolqNHkvwvGq0le5B7Ysf1SS8NllkSzYG2vdG2eCzUY2SX3rBcTV2nwgAuaggQSB4zaDeLTB
	rRqFZLtS/xjik54yl5NcwvpbR2oYc8PLzTz+36QTRB5h3TmDd3UCp7ibFsE28kKwCfXnjlY2tiF
	uKVVmL9DO0psaDQnp5I1kQ0c47ehr4TSZYonV4Xmv1LsRt3HOC47Kul/oSUTCzPe0BfOKfq457p
	u8OPuw13zDB/RzE1X8Sxld2pX67b7IDwpAexoyoCbOv4a5M1phnujE0Z/zaw4QtUZrUwN+XEgz7
	G5mVxxUJIBZ3rqvGZoEOLmm5OoURJ+d/QyKHwDC5y9i+pL3nMb/ZrSem2ICsRjKbEGp/mfslerg
	SdrF109QD8Zbd07gnUsjIot0td9nidlbWhL59DGPq9gPZPO2bkd4tq93jciQV08znjCcmiutb5f
	fQH8oiasjZz59fxVBtUBDOgTaZ85Kb8RQBt/hBPJfWClI4H8D
X-Received: by 2002:a05:600c:1f8d:b0:4bb:f0eb:cfe with SMTP id 5b1f17b1804b1-4bbf0eb0d1cmr232595675e9.29.1796726741616;
        Tue, 08 Dec 2026 02:45:41 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c13d36sm71195175e9.3.2026.12.08.02.45.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:45:41 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 11:45:40 +0100
Message-Id: <DNFAH1QL7YMR.2XBC8YQE7NVLV@smile.fr>
To: <alex.kanavin@gmail.com>, <UpStream_IP-SK@bmwtechworks.in>
Cc: <openembedded-core@lists.openembedded.org>, "Sana Kazi"
 <Kazi.S@bmwtechworks.in>
Subject: Re: [oe-core][wrynose][PATCH] gettext: Fix falsely flagged static
 linking issue
From: "Bastien Jauny" <bastien.jauny@smile.fr>
X-Mailer: aerc 0.17.0
References: <20261120121359.11514-1-UpStream_IP-SK@bmwtechworks.in>
 <CANNYZj8CVnY15dz4n=PDDkNWWTxB72uyhh1fX3pJCO34pcsotA@mail.gmail.com>
In-Reply-To: <CANNYZj8CVnY15dz4n=PDDkNWWTxB72uyhh1fX3pJCO34pcsotA@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 10:45:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252255

On Mon Nov 23, 2026 at 11:47 AM CET, Alexander Kanavin via openembedded-cor=
e wrote:
> On Fri, 20 Nov 2026 at 17:16, Sana Kazi via openembedded-core
> <UpStream_IP-SK=3Dbmwtechworks.in@lists.openembedded.org> wrote:
>
> > touch <file> just updates a file's "last modified" time
> > to right now, so that when make runs it knows that those
> > files are not stale and need not run config.status --recheck
> > which throws the false positive
> >
> > +do_configure:append() {
> > +    touch "${S}/gettext-runtime/intl/aclocal.m4"
> > +    touch "${S}/gettext-runtime/intl/configure"
> > +    touch "${S}/gettext-runtime/intl/config.h.in"
> > +    touch "${S}/gettext-runtime/intl/Makefile.in"
> > +    touch "${B}/gettext-runtime/intl/config.status"
> > +    touch "${B}/gettext-runtime/intl/config.h"
> > +    touch "${B}/gettext-runtime/intl/Makefile"
> > +}
>
>
> I read the commit message several times and I still don't understand the
> problem. What is the specific issue you have that this fixes? Can we find=
 a
> better fix than forcing timestamps after configuration? Is some file
> supposed to be deleted instead? Should you talk to upstream first about i=
t?
>
> Alex

Hi,

Despite the fact that I'm also not sure if this should be in stable branche=
s,
it would need to be submitted to blacksail first.

Thanks,
--=20
Bastien Jauny
Smile

