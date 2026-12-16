Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2366.1797444105749311827
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 10:01:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Wu6O1qLo;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so22650235e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797444104; x=1798048904; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iURErclrQzuCG3NlHtPlnPXNq3sEgAY0GlY977cMcsA=;
        b=Wu6O1qLodA1vY1ZTn6Jzpbrslb3iZ4szmGj1Qqmu0GB2JoZbmaOfMXpdCWyauHspZq
         UHAqiR+mn+9OPA6oA79iCCqLjsw6BuE1RNGp+poun+3A6ooMhLIKk84eB2H2Qo7nP3+H
         VAAXM+rrRXKY6nnU8KwzpxV6ONhEZMgBPp7bw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444104; x=1798048904;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iURErclrQzuCG3NlHtPlnPXNq3sEgAY0GlY977cMcsA=;
        b=x7zIMXw2xGAxenJZcT2PZuDSexWeJsLXKNxVMS2zeiegjEuDZSbaH9v8BT0Y0gXJ97
         jraGzACA78P9DLEyWHSJTYLuI98muLjlFYSUqPm6kdMmg8aorCUokdo86dBeNvsMVEww
         7EknKI/mnWjYfy/jGjq5V9qOwv69U8Rqmg7psi+THGPRbpraWrXKi4qR7+w0bu9g1ZB2
         2cUc2dR0jJz0evX8TpZtAprh93hwIg7N/sfijXH3uAXcBJxtnVYoXPxjslY74nYvpZXt
         pZ6oFQ0sFPDfXs1x5idg5CVzXKfO4HwVZo1TqLEy+fdZGla9q6gXcN7h2ceiNRC4kKEF
         Z6Bw==
X-Forwarded-Encrypted: i=1; AL+hErH2jQq/I6lSq+Jo8DhDYBk4F0bdWC2UXj91lwIZpQl5sok+mWCKmAVrRlPMnbRhZSfP7jJW7+R2NnG33ZOrji/qIA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGkI4TpSH4sOMxyBJ0Y4F38xH/L/WyJdOYDQU0BN4X0z+xouJwD
	9O0qi0CNHkBD1VbJ/Ee9k0oTOd89tVsSud0kKQWC3H8Sh9NIqBrQpoTuCbOgO7m27p8=
X-Gm-Gg: AZFdTZc0SwNwelt2UE7m7yGgfN7fVp1j9pIDmJyzvaT0lNF6TBEp+Zlz59Ek1zXLUIK
	bfFL0gLqs3Uz8IJHrGtYYqygp0c7Lu5lcObJKCNVvDgkpkXJn/4l7syLuhrX2CMobJzD6Syif4r
	MiR/5cO9ldEwEwTqWWmZ98MmTzTZTfQPAR/JSTXarRQL1bYaKn6rZT/kPYa/X3E1q8y9y4dJeWS
	vdlhDyBA6enzWMz14hhbx/VYvPmyXxM3Uu2ABQ6h6tGOXzC7mZUxkve4H+Nqe5o3x4G8t3cz5v2
	p9rhcBN9pGIKstv8w4Vxe7PcuG0W1gPrguzV0Db3HjjofLMAJRROFnNPWsBqxIUV2HI4blWcuc+
	6nEvmwOoGPB4MCnaW72sl0XghTVphV5f9IbtXjCgPP4ZwW3FASt0GMidEKcE5j8zmiJgC2mlCWP
	5rAeY2Ytg0Vy4BPS3LOweHMf2o/Osb2OHav+0NxTNPIUAw+MAGlsg5ZZZ7+vq64/oHAQHqS3upr
	8llgbM+A2JaMjyfDVP3j9idIMWf7slVy39azTJCIr1qZRdy3i9K11X5eQYWyX8gmTFXBRjPAkiu
	n/DVZdeuvjFQcKtMZrDMZuq6Z81jF9IV1ypL9yvh6jCszcbc98s6VMPH+bo0/rvxPVOiEck7USb
	8Xy1tVqoJ2u/xFOJbZ1amiCjmd/iJkjf2CQ1Eqq4=
X-Received: by 2002:a05:600c:8b71:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bd936c3bc8mr59963275e9.23.1797444104004;
        Wed, 16 Dec 2026 10:01:44 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:5e11:811e:ed6a:deef? ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm2168037f8f.47.2026.12.16.10.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:01:43 -0800 (PST)
Message-ID: <8687a48070cf58d4302c21743a06da8328d67cc9.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] multilib.bbclass: Check COMPATIBLE_HOST and
 abort early
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: mark.hatle@amd.com, openembedded-core@lists.openembedded.org
Date: Wed, 16 Dec 2026 18:01:42 +0000
In-Reply-To: <20261115221401.758706-1-mark.hatle@amd.com>
References: <20261115221401.758706-1-mark.hatle@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 18:01:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253112

On Sun, 2026-11-15 at 15:14 -0700, Mark Hatle via openembedded-core wrote:
> The change duplicates the base.bbclass COMPATIBLE_HOST check in the
> multilib.bbclass, after doing a basic expansion to quickly exit if
> there is no reason to expand this recipe into a multilib.
>=20
> For a baremetal SDK toolchain, there is a configuration that contains
> 54 multilibs.=C2=A0 This causes a pathalogical case of multilib expansion=
.
>=20
> To attempt to prevent unnecessary multlib expansion, the baremetal
> distribution sets:
>=20
> =C2=A0 COMPATOS =3D ""
> =C2=A0 # Set the regex for target recipes only, follow TARGET_OS default
> =C2=A0 COMPATOS:class-target =3D ".*-linux${LIBCEXTENSION}${ABIEXTENSION}=
"
> =C2=A0 COMPATIBLE_HOST ?=3D "${COMPATOS}"
>=20
> Parse time still was taking almost 18 minutes.=C2=A0 It was determined th=
at
> the system was still expanding most recipes and then deciding the
> multilib was not useful in that environment.
>=20
> With the change, we now detect the COMPATIBLE_HOST sooner in the
> multilib expansion and raise an exception if it should not be expanded.
>=20
> This lowers the parse time down to about 90 seconds for the same
> configuration.
>=20
> AI-Generated: Uses GitHub Copilot
> Signed-off-by: Mark Hatle <mark.hatle@amd.com>
> ---
> The Clause via Copilot helped me determine this case.=C2=A0 In my baremet=
al
> SDK for microblaze, I have a configuration with 54 multilibs defined.
> This takes an exteremly long time (18 minutes or so) to parse before
> any building begins.=C2=A0 With this change, it drops down to about 90s.
>=20
> I've looked at this change, and I understand clearly what it's doing
> and why, but I'm not really sure if it's right.=C2=A0 Also I'm not sure
> if there may be additional checks that should also be done at this
> point to help reduce the number of multilibs being processed when it
> is not necessary.=C2=A0 (i.e. SKIP_RECIPE or other reasons.)

I had a look at this and the patch isn't ideal in its current form. I
really don't like the duplicate data store and override change in
particular.

Looking at the code, DEFAULTTUNE is actually set at the end of the
function you're changing, so perhaps if you move this check to later in
the function, you can actually drop that entirely? I can't see that
causing much of a performance impact compared to your version it is is
*much* more maintainable.

Can you try than and see if it still gives the performance boost you're
seeing?

Thanks,

Richard
