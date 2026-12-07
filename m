Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19221.1796658719536050322
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:51:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=I54EHTdK;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so1955287f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 07:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796658718; x=1797263518; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tDL290Kz69ktnLLHIQ+bdf5/jiWX1HOziyq9w/Hrtyk=;
        b=I54EHTdK9x6kuZvA3XMFB4jGHS23hfLJhTqh1zE4T6E+3w05psju1jIN9LNzX9IFoI
         10vpSrI4IYAd8CXepM90AmNl9IuIjio92zw6y/Vd3KK8BEgWTseAPxRQ+eAbo9n7cgyq
         Tm061JrnyBHEowz/KJc4/2iX/+vLtPVrLThBw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658718; x=1797263518;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDL290Kz69ktnLLHIQ+bdf5/jiWX1HOziyq9w/Hrtyk=;
        b=GR7/IkgL/Mjx6dpB1TMYBkybSZDKahGHSUD1G/AwlbH8JYX/0RPso45fr6wFfYh32a
         3Ya3/jMEYyoIoCD3C+VpWvpZinS+aw7JETRLHu6YiNStyXdCTDR5XZnLhGzBms0xN0jq
         nffLE63pQ5FUx/V+gAgkgqO3rpQTIkbo1EzEkP1xy9Di/3/JTsE6hsFjGmJS4XBgBByV
         6sSQdRm2A+5BHaxqyniof5bd5Ha1mH4WsQDyAlSLskC4sgVTBYQVbVoLC9LoXXKNcWjN
         5IvOs16RIX2nAamZIZTVNvKl+XcGpbsyeEE1/pHj1hpCME9m17VeNmzfIzsrfuBawpjZ
         5FBA==
X-Forwarded-Encrypted: i=1; AL+hErEXIj4uFrT4gDTKzoU4kKdNj8s4J267Z3M4ZChB0OHDRyZw+tGduVcCDO9qPsproQn4DDDEUEAkuNIuwvfc7z3JdQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHl/HcgDOTWzqZ5z8gNNBEykacywSSP4FaFt3eae7ZdAgOy7gzJ
	aN7B2zF4y+4KZnnl6HJFVxqMHWVDSEczR4NUcNMqYa6L7lwYd2LKDazET7jHgbDZcDQ=
X-Gm-Gg: AZFdTZf/deVX8ezT8BKCwXJdfll9JWpfOUjs9bXlWNTR/mZeGDB2yqXQA6t3w364REZ
	NtxH/bHuKs/UTbfXCh+LsOfLeqfctRVeXE+GfJRS+b0Uoo0I5NuYMs9qxbjNeBzWA1qBIFiVG8M
	s9ckA14xaoenpAcRBg9vrpI0LhTZd4fDa++I/qmE6axIu1Md6gxFRfoUcjqsPKKYxpGt63OSXgk
	IfTA32T+NIIARX5aYKI8UfXkFp6FbPA4bR1UmLGu1Rd/N/918f/o0aQcengSLqoNaI6jz0x7t/A
	Yd9ODZqRYkLjQ+VsvsCwTvjQcSzS4mbBE/SQFL4jWRgjUQU9MdkTYVlKaUHD5pCF7+bfirCsc52
	KXvLDgzdppbghLexfXvNw1lNh76peu7em2BJ9mvqDjcIAZYW+5nfFoeUroe5nR3wHF4REjIEhwA
	2TOQuyTUYfSkD1Nds+QXCe37S9SjguCAE59RmMoqRn2jJjvlDPbHnrXRx1W4QW4sSwlM719vcYh
	A1v4HxZKqP3RF+jJNPvaFaf1t/wmzDdxTYtB8kHnJBgLucLbB8SWHHYGhMXtgn21ixCGK1MA4Mj
	mIR4Bm8aWyCrvEQUbmwL/SoMe29GnnjPlDsL5c1xyj7nMR48z9yXhtMQIy31/9yRNXuE24eBu7n
	jBfKiYPH3eZE8sSA/ow==
X-Received: by 2002:a05:6000:2902:b0:48d:fd4d:7fbe with SMTP id ffacd0b85a97d-4d1e291e0ffmr23491798f8f.2.1796658718152;
        Mon, 07 Dec 2026 07:51:58 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:4358:6f01:a2c3:f6a4? ([2001:8b0:aba:5f3c:4358:6f01:a2c3:f6a4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a604csm19928037f8f.4.2026.12.07.07.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:51:57 -0800 (PST)
Message-ID: <e8ac2c2e0750f6c815696f172e7a9829dc3ce9f8.camel@linuxfoundation.org>
Subject: Re: [OE-core][PATCH] buildhistory: ignore system git config for
 local operations
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: andre.draszik@linaro.org, openembedded-core@lists.openembedded.org
Date: Mon, 07 Dec 2026 15:51:56 +0000
In-Reply-To: <20261203155706.535421-1-andre.draszik@linaro.org>
References: <20261203155706.535421-1-andre.draszik@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:52:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252214

On Thu, 2026-12-03 at 15:57 +0000, Andr=C3=A9 Draszik via openembedded-core=
 wrote:
> BitBake restricts PATH to HOSTTOOLS_DIR rather than the host's /usr/bin,
> but git still reads /etc/gitconfig. When the system git config enables
> hooks or helpers backed by host binaries outside HOSTTOOLS (for example,
> config-based hooks invoking git-secrets), git commit fails with:
>=20
> =C2=A0=C2=A0=C2=A0 git: 'secrets' is not a git command. See 'git --help'.
>=20
> Because buildhistory_commit() runs inside `(...) || true`, the failure
> is silently ignored and no buildhistory commit is created. Neither
> --no-verify (which does not skip prepare-commit-msg) nor
> `-c core.hooksPath=3D/dev/null` (which does not disable config-based
> `[hook "..."]` entries) prevents the failure.
>=20
> Export GIT_CONFIG_NOSYSTEM=3D1 for the local repository operations in
> buildhistory_commit() -- including check_git_config so it does not rely
> on user.name/user.email from /etc/gitconfig that git commit would then
> ignore -- and run git push in a separate subshell so
> BUILDHISTORY_PUSH_REPO can still use system proxy, CA, or credential
> settings.
>=20
> Tested under /bin/sh -e with a minimal PATH (without git-secrets) across
> initial and no-change runs with BUILDHISTORY_PUSH_REPO set, verifying
> GIT_CONFIG_NOSYSTEM=3D1 on all local git calls and unset on git push.
>=20
> AI-Generated: Uses Gemini
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
> =C2=A0meta/classes/buildhistory.bbclass | 11 ++++++++---
> =C2=A01 file changed, 8 insertions(+), 3 deletions(-)

I'm worried we're going to go around in circles on this. Many people
will have their user/email set from their git config and expect this to
flow through and take effect here. There are multiple other places this
is expected to work.

I think we may have to find a different way to do this...

Cheers,

Richard
