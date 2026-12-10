Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1865.1796940105653647134
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 14:01:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=f5VvwpD6;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb549so164638f8f.1
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796940104; x=1797544904; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sp32W6QHsbhSvdet5dHr4xaTuaUnilsF3lSDu+gHhug=;
        b=f5VvwpD6FCLdCQGZll0mzxIAF9zGtkubU8Z331+S4W3yFJVM21Ct/n4BMjNgK1BgnW
         R4pidFAe9ayBvBHI/1r2aGVn6aGS8WizLWSfll1Xn7640FGs7flAzDToYGYQ+Ns9gvgY
         u2aj1rJRPFaqmwufO497+3c9OO0FcCYIvgRxk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796940104; x=1797544904;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sp32W6QHsbhSvdet5dHr4xaTuaUnilsF3lSDu+gHhug=;
        b=X0AxSKo2ViB+J1cxXylTXngxRu7itSWN+f1rcLdeUNyUzmAPpSoitoWl9L5pSJsGky
         BEGFNLjhoneMvHO+I1nvCF17wQFFIb8pCl8Ai8uXdXninMK+t/3jpr10QZBJ9BVBut9W
         YtKSVt61bdxYNIkFWKQEIhhtXWV/lLsz1V9IYEqVCCI3k8kWK5JU4SeCY850Ukx/LQFj
         oFjZQNKBZ20R0Wx4sl8zRFJ/1ClM1BMw/c2mtkEcqvJLh6pqZa6TRd8qDC/n/w5JkKjX
         heiSXW7v2TFNGV2HUmPTMi7RthTh2/7DXPSB0Wh7OtpD772F4mN01/ZvnAKmqgQhk74Y
         Kpxw==
X-Forwarded-Encrypted: i=1; AL+hErEhrVsuAbxds7i8RBXWOW8GY7s3BHNVPDuPYeM4eAUN2XC0lBzT0xM8Z6ePEK+Fc/UBTpwwSYtCYFQ275dfOL8KUA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uH2NXCrFooUtz2YyyltckvPVZJCM4LaPP25zIpoS1JOX2c+4CEO
	Mq0acWqssFkx1UWQGQbonVXFg7h3656CLdhh0NOpwVRlSMosvH98L7v5a81W2TXV5qg=
X-Gm-Gg: AZFdTZdjXICUrD0HW4CQFtSbhUkOjAakqe5VCe18c6e3hYTSrHGkYu7DT4zdoFvhsuL
	nD31R/mkQCksm2LErH1NWZM0alAR1U4X2SYRCtsQHou+vEWdGZdXo5FFqwI+k+JMt/7B2oN6/bf
	sjtFKns58V0VyQG6l5WCsdjgYkvN66fwlgKmGzvC3R0NQW/1jbH19K2Ne8tPMHPs4fUEiwMYJVS
	pj2gp7ofrViK0mojfkntkH6yjmn33D5mHtT3f0KEnL5J7o/ZXFoY9a3ytainbaS8nxk9+ZrV0kl
	fJeLov6rbG6i7+BJZqeAK5xbzRodmdsI5rZMqern7gsbE5aO2+sZJtMCIFPcLVV5T2JJZv6TSkN
	RD8MFTCRmPwnogsSy2Hv8w6ewNO9O8KPdYGANNCqkgG7tgjXcwDqWNVU+++HKTnhxD/0yeGbn9k
	3YNAmJGMDmEu+HawH3aHrkPibI2rcyzNJCdROlaYu5rATTMGR2zBZN5AtDEJYNfo92Xpk/hK1NX
	ij8mygRHRnHtEc1gCCEk8eYCQGAdZB1EynniKoE7U9hLFk0B/w2EdelOWsKWYJW0XoguXHdOFV1
	e8QY23AE9A8dv6c6raeID5uOp82DcYk3I6Aa7RBhirENlRnlDgAFWwra7dCx3TCXEJAIDOpI+u7
	4tjDQBOLm0w047utDLQ==
X-Received: by 2002:a05:6000:4b15:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4e33cc9ca7cmr955513f8f.11.1796940103724;
        Thu, 10 Dec 2026 14:01:43 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:86d8:593c:ef64:2d5b? ([2001:8b0:aba:5f3c:86d8:593c:ef64:2d5b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1017144f8f.33.2026.12.10.14.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:01:42 -0800 (PST)
Message-ID: <94937388dc54a083e6af1a1f1391c2522b3c473d.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] pipewire: Don't do dynamic package splitting
 for native
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: peter.kjellerstedt@axis.com, openembedded-core@lists.openembedded.org
Date: Thu, 10 Dec 2026 22:01:41 +0000
In-Reply-To: <20261210175126.2917055-1-pkj@axis.com>
References: <20261210175126.2917055-1-pkj@axis.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 22:01:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252584

On Thu, 2026-12-10 at 18:51 +0100, Peter Kjellerstedt via openembedded-core=
 wrote:
> It results in a lot of errors for various non-existent native recipes.
>=20
> This restores the behavior from when this recipe was in meta-oe.
>=20
> Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
> ---
> =C2=A0meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb b/meta/r=
ecipes-multimedia/pipewire/pipewire_1.6.12.bb
> index e31f2e2443..0361e813fd 100644
> --- a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
> +++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
> @@ -206,6 +206,7 @@ PACKAGES =3D+ "\
> =C2=A0"
> =C2=A0
> =C2=A0PACKAGES_DYNAMIC =3D "^${PN}-spa-plugins-.* ^${PN}-modules-.*"
> +PACKAGES_DYNAMIC:class-native =3D ""
> =C2=A0
> =C2=A0SYSTEMD_SERVICE:${PN} =3D "${@bb.utils.contains('PACKAGECONFIG', 's=
ystemd-system-service', 'pipewire.service', '', d)}"
> =C2=A0CONFFILES:${PN} +=3D "${datadir}/pipewire/pipewire.conf"

This does not feel like the right fix, otherwise we'd have to do this
in a lot of other native recipes. I suspect there is some other
dependency that should be fixed. What was the actual error?

Cheers,

Richard
