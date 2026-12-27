Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12143.1798372515873288886
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 03:55:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=D/avEa6U;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so31390955e9.0
        for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 03:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1798372514; x=1798977314; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6G+iNbnLJOj6kCuyV4sUSFb56oOkrPg1UWdJ+Bdyl3M=;
        b=D/avEa6UztR2qxGUxebpZm7ayHOf/yCFc4Kj8liDxSCN5NhXlV3IJnTeb7UQckmmJd
         68hNeh7SCzsRm/iKrxtwXXlmEFTxT7ChadUj47QuDRRZLfPcSSgBFEehMbFjmwMfY3pH
         y/aPWqzdvD8Bs9hU6i1jjUmA44jwLXpXPZRKY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798372514; x=1798977314;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6G+iNbnLJOj6kCuyV4sUSFb56oOkrPg1UWdJ+Bdyl3M=;
        b=1OVEK9WcWnqJNZs0cI/V0oV5BmMDv9amxXhs/J0rmMe/siNSyA6ymTIsC4DD0Lncwj
         tPTiVSoLBT5joKY26q9mjRoFJ4jslcXE48YnJOxjiDMymYYIaRDVl0XzYF46yf6qB+Cq
         +vt4/W1wy+pNF8dzLd5ifPY0Xu4MWgk56COLDLQfji6YSkO/9trHBaanZfdSzCngNO6q
         L2ZZibFr+5xt3cubPn2gDyqd5ubs+/qgilpCVyXt6X3XMqMIIX9ERPbcrzww2JHuy8Co
         Ml02/nTZkCBax9Sk28Ndt2l4SoJSgGuv0relfyOduyFaBzez+uUF0Q5zGQFxRamP5PHj
         /ORA==
X-Forwarded-Encrypted: i=1; AL+hErEoFUXd6w+ZZyF4su4hubmjVJb90QCuw7kPCgtR7ejNh6QH6kkoyGLlwNuwqWcdYox3hNKwJuD/drPgPIVAaIdZTg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHrE1SquL6JTe7kFg+6v9xYuKKb7e+0c/b0IcgWLJIlT8AwSZx6
	O9NMaacqjZbO8cHBMfyUdnUjjTM2vtuE2SMJYbKbTyKFaodjxsCeyAqWcSY3UPu8UpraCMktOB4
	cHsccrR8=
X-Gm-Gg: AZFdTZeqQjmbMib8cKFDZyCt9wmYZAFWSK6ekV7VehryvNs3iPTYBLs99uRaP9Ccnpa
	ClY0d4u9wttRpSCNYqGUdUyk/i108heYn14rkymjYvTwJLITrPb6U8lhzwpmo6Nq4FcjrQbxFbG
	C7q3yDfKpiP48+CIU4yAgXsNN3lc8aScIhJYLyYsMp6iaoKoLTYwxLxE87a1vBKyfafscNb4eeR
	cQbIAkxK8Adwn4uhIh2f4MbFyF/Q/RTrjbwqM3z0cNL43mqjLoXEgSKtCwTZErHY4reVd5qslqF
	rMr3lskVDDUC71DM1w6u2PYy1c4rd1Aipy9NJAUnFrcQBz56X3N9NOQFc+kcAmGnH8Uqdsh29Ru
	Y1inBl8VN5mA0MUdvcD624stdEcgG5WoysP/6TgECsF/4WIjL2k+CxIhq38j1DOnZiUQbW7ydgG
	mtgF1jG9FM35w/HqpDjIfDajuNli690To/drOLi6lsdIIzk439q31Ri+mzkbW23opWyeEELW9FG
	t/7NOXDk98QII+YY4O9CKktViuQPxSrOXlM15HiwlXtikcmJM9raTCliNMSmQKbspWaTEgJiBZx
	2GudnpgbWaaG6l1Usgptlt6VlHSP80PmBVu7vbHOOZV5Hkqf5/SmjI7E1Pv3C4CKvL4r2eJxxl7
	Cic5IsfgWNeaULTf8Xa+xgk9g4EZ5b4afDQYAntCE
X-Received: by 2002:a05:600c:e551:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bdcf8c0f65mr206836245e9.13.1798372514286;
        Sun, 27 Dec 2026 03:55:14 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:8970:f499:f6aa:6c68? ([2001:8b0:aba:5f3c:8970:f499:f6aa:6c68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm213395635e9.9.2026.12.27.03.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:55:13 -0800 (PST)
Message-ID: <f8720d3cca316f650798721be5f590ad7a74d5a9.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] shadow: upgrade 4.20.5 -> 4.21.1
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: sumanth.gavini@windriver.com, openembedded-core@lists.openembedded.org
Date: Sun, 27 Dec 2026 11:55:13 +0000
In-Reply-To: <20261226050609.317582-1-sumanth.gavini@windriver.com>
References: <20261226050609.317582-1-sumanth.gavini@windriver.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 11:55:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253724

On Fri, 2026-12-25 at 21:06 -0800, Sumanth Gavini via openembedded-core wro=
te:
> ChangeLog:
> https://github.com/shadow-maint/shadow/releases/tag/4.21.1
> https://github.com/shadow-maint/shadow/releases/tag/4.21.0
>=20
> Compare log: https://github.com/shadow-maint/shadow/compare/4.20.5...4.21=
.1
>=20
> 4.21.0 was withdrawn upstream ("DO NOT USE. Use 4.21.1 instead"), so this
> upgrades straight to 4.21.1.
>=20
> Security fixes (4.21.1):
> * *: "08" was accepted as a valid user name.
> * newuidmap(1), newgidmap(1): Usernames composed of digits were
> =C2=A0 interpreted as UID/GID, and allowed to modify files owned by that
> =C2=A0 UID/GID.
>=20
> Changes from 4.21.0:
> * Defaults: /etc/porttime is now disabled by default (deprecated; it
> =C2=A0 affects su(1) and login(1)). OE does not ship /etc/porttime and th=
e
> =C2=A0 recipe already comments out PORTTIME_CHECKS_ENAB, so no recipe cha=
nge
> =C2=A0 is needed.
> * passwd -k/--keep-tokens and shadow(5) .sp_lstchg are un-deprecated.
>=20
> Refresh notallylog.patch (patch header hash and line offset only).
> No license change: COPYING and the LIC_FILES_CHKSUM entries are unchanged=
.

I'll take this but please keep in mind this is probably a bit too
verbose in the commit message, we don't need to know there was no
license change and that the files were unchanged. The refresh line
could be simplifed a lot too.

Cheers,

Richard
