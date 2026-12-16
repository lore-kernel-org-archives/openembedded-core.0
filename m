Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2487.1797444377792559095
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 10:06:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=GoRLREtc;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so1504343f8f.3
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797444376; x=1798049176; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bvEJw3Y8o06uog8MUKD5bvGueq7CrAgyJJbG1isu0HI=;
        b=GoRLREtckVoVPeXM0lfnHXFDrmY9iXR2+cutNZA183i8TPa6wzgsSWZEyCTQWdC+Wg
         cjVAbSkNYPnrqD6RBSK6Gi8CuBdLBssqjT1/XrOx1qIs0dzCaExXr4pfRYyDaPsRFUmb
         G3cpSXBJDOVYIF3IjLKoLraj6RHn8hWznnLDg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444376; x=1798049176;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bvEJw3Y8o06uog8MUKD5bvGueq7CrAgyJJbG1isu0HI=;
        b=jEQD5ywDLR120reuRVkZEYbpxRVH6AW0m6GrChB9rvGN51cctKpqv2HmswbJPJRJ9w
         WOTqbCuK3cg5rdvrv4jX+4ZLFwzCf885Hzm3KIKZ+FSu4hFxnwYUZKF4AhEX3WuNGYGi
         B9fNKD2TewZ6P0xuaU27MyR9kFPIWLcrg3MPNw7VzB6nYujuul9CUxuStGL4HPye5Qyg
         Oyey+4wx3U+7mg6Z6uJt2QVQk9sQignYnlIm6oRj2FlKWQDLZnDQcjfhu9paKY9fcOCl
         S51aam6o5cWAoj/uhW3JXKl1kIchUNPrCt/Ty8FtvRJMR4Q4lY/c+lerq8a01SOiwUAk
         qhqQ==
X-Forwarded-Encrypted: i=1; AL+hErFHXSsm0iXGXLpNQ7ZkV//KGkpoKpbVq1Fius/xwM9n3gIuu6U/RHT0/zEUTXapZyl1AaqvF42aqgoydlTs81gnKg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGwELrUyyJ40cWiyWQLBMto968miDdSx2eiKJf0G4Gcu3uc9kbH
	6Ssjaqqyyw9pCEr4A369gbLCpw0CRcY4OoJM8TeZPMP7g3WhJNdIWbIQDy0v1rK1q6g=
X-Gm-Gg: AZFdTZfZ8bf9U/92qcaOhR/ReQIdcOatUvMyz7CmDN4yq+mJnlpLFcuuWX8t0WGOE+n
	HhwLSWbQB+SRF9+IxcL7SG65jfUuEZ9vd5MyjQ8CAFnQEza3fPYwKs17vUCkwBz9DheaXs1xWMb
	Ue7Fye025ln3W6OYk6BDTKa7ixFq+Wa0NWgNN3Hk1XvYN9JspsP4bi9E856yH3UjSurH5ZFgMce
	RdM0MQIC/4PXMURPbrlBgwTQQkvoqB+IepJcXPpPNJ1qG64d7/D9pzh8uxlpm6H7p2L2JHONQDI
	OZPBsKH34B/YVx0XWMxQX9s3L9YR9cJxDpfTilZqYOjZcMqCjt+sBvU8bk1xJoH+MqcV+vtZov2
	5m+En4/jOwxxjMtHE/RdCAOK4F2OFLufsLyq8hjZFMMsNqtNW/d4+qAFYz1tgsnAz5nWfLDukPr
	Cv3+lJglGbTWQo5HLE5KgXQ5DGMvXYgVxD3Zd3hgT9Ail5XOEFProMgNYCoFDYqEpt6k/l4fBYN
	PKp9ZeH41STV8ru55ITqKImtE9Kn9KR0kVjPYVHsLMYFB7Lle6Bi4zVIkJ5N4yo7qqNz3r2FpM7
	qZdXOVEFsJh54q7cBP2byT8cCUTmcGNKlgXHf6P8yxUMfu4kUDFHm2fRSQQghlMi1m/WQ4H0m6F
	eUjSA58B3mOQoXxmp1W3i1kQpPhkW+HTEqMy8b2w=
X-Received: by 2002:a05:6000:604:b0:4bf:2f91:dc71 with SMTP id ffacd0b85a97d-4ea7d992cb5mr5638777f8f.42.1797444376175;
        Wed, 16 Dec 2026 10:06:16 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:5e11:811e:ed6a:deef? ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm6720798f8f.0.2026.12.16.10.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:06:15 -0800 (PST)
Message-ID: <77c198f85bc7c708ce831e3c19ce0ba308f3a8e2.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] multilib.bbclass: Check COMPATIBLE_HOST and
 abort early
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: mark.hatle@amd.com, openembedded-core@lists.openembedded.org
Date: Wed, 16 Dec 2026 18:06:14 +0000
In-Reply-To: <18F1CDE439CB176B.1002276@lists.openembedded.org>
References: <20261115221401.758706-1-mark.hatle@amd.com>
	 <18F1CDE439CB176B.1002276@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 18:06:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253114

On Wed, 2026-12-16 at 18:01 +0000, Richard Purdie via openembedded-core wro=
te:
> On Sun, 2026-11-15 at 15:14 -0700, Mark Hatle via openembedded-core wrote=
:
> > The change duplicates the base.bbclass COMPATIBLE_HOST check in the
> > multilib.bbclass, after doing a basic expansion to quickly exit if
> > there is no reason to expand this recipe into a multilib.
> >=20
> > For a baremetal SDK toolchain, there is a configuration that contains
> > 54 multilibs.=C2=A0 This causes a pathalogical case of multilib expansi=
on.
> >=20
> > To attempt to prevent unnecessary multlib expansion, the baremetal
> > distribution sets:
> >=20
> > =C2=A0 COMPATOS =3D ""
> > =C2=A0 # Set the regex for target recipes only, follow TARGET_OS defaul=
t
> > =C2=A0 COMPATOS:class-target =3D ".*-linux${LIBCEXTENSION}${ABIEXTENSIO=
N}"
> > =C2=A0 COMPATIBLE_HOST ?=3D "${COMPATOS}"
> >=20
> > Parse time still was taking almost 18 minutes.=C2=A0 It was determined =
that
> > the system was still expanding most recipes and then deciding the
> > multilib was not useful in that environment.
> >=20
> > With the change, we now detect the COMPATIBLE_HOST sooner in the
> > multilib expansion and raise an exception if it should not be expanded.
> >=20
> > This lowers the parse time down to about 90 seconds for the same
> > configuration.
> >=20
> > AI-Generated: Uses GitHub Copilot
> > Signed-off-by: Mark Hatle <mark.hatle@amd.com>
> > ---
> > The Clause via Copilot helped me determine this case.=C2=A0 In my barem=
etal
> > SDK for microblaze, I have a configuration with 54 multilibs defined.
> > This takes an exteremly long time (18 minutes or so) to parse before
> > any building begins.=C2=A0 With this change, it drops down to about 90s=
.
> >=20
> > I've looked at this change, and I understand clearly what it's doing
> > and why, but I'm not really sure if it's right.=C2=A0 Also I'm not sure
> > if there may be additional checks that should also be done at this
> > point to help reduce the number of multilibs being processed when it
> > is not necessary.=C2=A0 (i.e. SKIP_RECIPE or other reasons.)
>=20
> I had a look at this and the patch isn't ideal in its current form. I
> really don't like the duplicate data store and override change in
> particular.
>=20
> Looking at the code, DEFAULTTUNE is actually set at the end of the
> function you're changing, so perhaps if you move this check to later in
> the function, you can actually drop that entirely? I can't see that
> causing much of a performance impact compared to your version it is is
> *much* more maintainable.
>=20
> Can you try than and see if it still gives the performance boost you're
> seeing?

Sorry, and one other followup/question.

Could/should we just move the base.bbclass code to a
bb.event.RecipePreFinalise handler instead of duplicating it? The one
challenge there may be ensuring the multilib code comes first, then the
base class check.

Cheers,

Richard

