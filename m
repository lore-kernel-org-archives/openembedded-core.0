Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5331.1797367902198690920
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 12:51:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wb1R5GvV;
 spf=pass (domain: gmail.com, ip: 209.85.222.180, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94cae523e11so140744585a.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:51:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797367901; cv=none;
        d=google.com; s=arc-20260327;
        b=Dx6GjIOk+6SLshDcqDPCRfsz9kWsVkCEWdA3+l9OKQ42K2Ve/EYTEMlH2rmLox53zo
         MgQB7HDnrMr1yfIEoN7mxRlR1KdxX8P1Sd2alEP1EBQ2EKDtF0rD9GmeYxevnFYumbZr
         p8dw+K/e6ocFv4Inl00wNy5M2OVJpSpAr2FEgT5KGX5iJBDwQWRAMwF4pKSaMBz+TxU3
         7lv2DF3fnJxYpLKDLwgA/98R4MxCKWYi+8QpSl0CptHaxHZYNAlCfDrwYN3xL3jLxBdG
         iqP0H1nlksm6DeyB3Fg/unR42kF1xnn4ZetoXn6f4NuT8blQRzDEav98ggR3THBliADy
         m5Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uB1X5W+ZG69jPr3BZLQzlzFQ25WjSqOa0UXcCVqGjsg=;
        fh=A9rIeTUHkO+IGMGeygeUBGJdvRnCl3Ok6cOI2NZIdjQ=;
        b=gP6QEFU9T/9MRsAeXvUCggOROw4YQtoKrFX/in1GWmVw9/4U3x6E23Bd32SaXyRb8q
         L4Aory2tk60kbBNE+rHTJgvyQqTnXmPim0fjjaAFep/9sydAKVopaD5gHBnq+wxULaFP
         //K+MvsD5p0XjzT0CfHZcLpSh98IkjftRt0vNHmqgp4LxW+D/eq9o4jdkvwKXGk/vuEH
         WVvNWPo8vHGqP89XS4b7BzUsQ19CSxPIGeo6ECMy1ppri0ydMFivHJC4lcOPTYqN9PY0
         IpDqgTieWGHiLS8qNrN7r/iGXruH+8IcTIr1mxpUxWE4NyikE5iHXLQq3+Q8haZVaQmB
         mMiQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367901; x=1797972701; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uB1X5W+ZG69jPr3BZLQzlzFQ25WjSqOa0UXcCVqGjsg=;
        b=wb1R5GvVbDm5s5wR4mOASlDF6dkWWz17dvFrP3tSCySM4pM5ghioU7luPhX88LO42X
         /V+2ZyZTjDYvHMn1rYXKv2r92O1kQD+B6DcCe67OAQJv2iWqUJYBRUaye0v0uEN7xc4A
         8MEhoEth0ZXomqP3XTDjWONxvWtRRe1v+7MKnq2hkDunHHhAonN7B1BXridY95Tj+Zr7
         xB09UxWo+NCC8QMJv3FruvU10EDyjXEqiB1V7nbhxnX50pueSTRsxhfzPSWSDOtiuu3O
         BMg5PFPbjgZiHDoJuKWDVZhpkS0rnulnSwMl3PmlPzNk1rnvempgrijUtjS9Ky3QGCVR
         jpeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367901; x=1797972701;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uB1X5W+ZG69jPr3BZLQzlzFQ25WjSqOa0UXcCVqGjsg=;
        b=ERZcY5/dcJk0OLh9IXRIqGuhdQTMzlXGWSJ5Ixdl71W1/WGgt+R5Uxj2/73X/giH/V
         8iCDps65XcnuH6vD8xgItOKMpIP67exTONipvlmOoFAHunpCuhlT4k/NFu751VdrdvTe
         MxaIi0ST9mX1BKd/I0RqQBMN7dcTCt6PEPixscUpH2yVcupOt1GEotb5Tqt0mHN/QrSY
         8fl+KuvN1QN4FDBxCBkAqDsb8bZy9ztnf+M1Fluyys9Rx4ZNd97tSV8SDGuoE9R/U2Nw
         mkfp4BJJT+RIAUYuwApXnTHxYOCKkRsIYsQO+i5b2+YNmC45tcdnbUDJBOM4Pv1ESwKX
         Jrew==
X-Forwarded-Encrypted: i=1; AL+hErHjtvyfJN3RC6ioVfKC7TMfauoz1C6hpNVC0x9KGxL5gAmq6k0JHJyY0muMALhVk9rv+BOJnWcpymzZoN3a00LE7A==@lists.openembedded.org
X-Gm-Message-State: AB4q+uH6Z86zamopZkN9sUo3c6EuxhUCLoj0UpQfHqZdCJlweFOSMg7B
	VuyP+YTfjfeHHtneAIo7GH63MnlWLoI4NbKxkYRPTesHeeeEWm1g5PjGkz2T+UtdfJ14XkpTUO4
	C7Ef2hELoNMVoI2c/fqwKc/SEtxTfZgU=
X-Gm-Gg: AZFdTZcaMgAqG/H4/nlP7eJWu/YigKkxnTuFCaXXdF2WtqmL7UvnLiRAmPJ0CvrxOfl
	7zoKLTg6IBO8uoGnypygV9734ghjc0KygbseRmMm44jfwT8OYDm4ZKW48YcEnurQQcOLeFBORMQ
	RFm3ZWMhOygLZRoo/Bp6rilK4fwSi7wmuiNfGvhqoIhl74clxq7t1xf3y6GvtmOWzYzwDserwgE
	PQ4ylgYhV0yzCgOtaDdnW2BdYXUUof7GsSO1/hXcEhVQ1eofWl7kQAHtxPlhzTeDi30Hk1X0Fu/
	xtrruzbnsw/A+My0cnCOBVJ+a+jOHMVmbICLJ0y9PyYnwAyuyUFELSUBxcJtlOCz2qdXuiavKAf
	N7dYacHZyp1fH25YD0/VEK/P/sZGuVezEiuSva+GbUOR+CFTcl/8dHnzPNcm/LB+ZnRBGoYA=
X-Received: by 2002:a05:620a:408e:b0:943:faab:aabe with SMTP id
 af79cd13be357-94d47349774mr76370685a.62.1797367901278; Tue, 15 Dec 2026
 12:51:41 -0800 (PST)
MIME-Version: 1.0
References: <20261215-meta-skeleton-tests-v1-1-230ee883474a@bootlin.com>
 <CANNYZj9-QAh8G-MbyNXpC6cVkRK2Hb-q9JHbVYGB6Cp-FWoaxg@mail.gmail.com> <fd97fbeb364ed5c53af91a9eaa3d5a03214ad11e.camel@linuxfoundation.org>
In-Reply-To: <fd97fbeb364ed5c53af91a9eaa3d5a03214ad11e.camel@linuxfoundation.org>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 15 Dec 2026 21:51:27 +0100
X-Gm-Features: Aa3M54oMkWZMqRDGozmjJ3EPZ7Eh09k2pwqTqHrAsrIbT-bKT2SEWieQ4oxsIYE
Message-ID: <CANNYZj_ASbMBZCK73-U_XDMBQ+ETdSiFss0OdTsUze3pDCJrpA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] meta-skeleton: add an example selftest
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: antonin.godard@bootlin.com, openembedded-core@lists.openembedded.org, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: multipart/alternative; boundary="0000000000004963800662b2536b"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 20:51:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252952

--0000000000004963800662b2536b
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 21:33, Richard Purdie <
richard.purdie@linuxfoundation.org> wrote:

>
> In theory the test reports we get from release builds will list it as
> missing on a regression report if it were not to run and had
> previously.
>

I think this selftest is not inteded to be run as is, it's a non-working
example. And it will not run in a-full, because it's in a layer that is not
enabled in oe-selftest.

Alex

--0000000000004963800662b2536b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, 15 Dec 2026 at 21:33, Richard Pur=
die &lt;<a href=3D"mailto:richard.purdie@linuxfoundation.org">richard.purdi=
e@linuxfoundation.org</a>&gt; wrote:</div><div class=3D"gmail_quote gmail_q=
uote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0=
px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><br>
In theory the test reports we get from release builds will list it as<br>
missing on a regression report if it were not to run and had<br>
previously.<br></blockquote><div><br></div><div>I think this selftest is no=
t inteded to be run as is, it&#39;s a non-working example. And it will not =
run in a-full, because it&#39;s in a layer that is not enabled in oe-selfte=
st.</div><div><br></div><div>Alex</div></div></div>

--0000000000004963800662b2536b--
