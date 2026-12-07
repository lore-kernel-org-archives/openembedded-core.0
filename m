Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18881.1796657290404228184
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:28:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=dDrawXfi;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.54, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2905580f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 07:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796657289; x=1797262089; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oxjGepExk1+qNYK+lRxLSWtvA8FbMMjHQlRGaUVJmxM=;
        b=dDrawXfiecNY+J1ekn0ofqnTKmLyuCQHfYhQ0UPTsAw1pIdTpJ0YCOfCozXK1eHWmQ
         qbfpG+d6BQKj+LbkgxnALNfDqu7IUWEw6BalNaoFOe4Hw/H2vk/ikdPzgCN/mCa3utKl
         dIsDK1Haie+cnaYlppUb7U1icW4w1F/ANNmcA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657289; x=1797262089;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oxjGepExk1+qNYK+lRxLSWtvA8FbMMjHQlRGaUVJmxM=;
        b=xSxcA4AJZyey8SvlPoLYchOoNrBjNknKGqwwb1Pdn7EMowrCSKNzLBQmhzOaBjOerQ
         ULCf4Ko+fAMntSq+OJ/P48D/qvb9SlCTQ0h2EhaexMCm5vOEY31Yh7pXeEn+2TuKl7va
         8jHsBFn4uVZud7osfxAp6FDYwn25A2eqAHSzdv0MUfaiflSDBLPJZcSv+FjkUuz3H4PS
         MqyxqHunIRhgvJp3GPEXNE+mXXPRR1YcJwv5DAoM/r8Efw180AjxTFfMACbJ6Gyb4Lgh
         Itjsvbz0prCz8Wk81AlaD9rboD5a9kku4AlT4QYzwoy+j33zL37PXeZWGBxnOCIK/pqN
         umeQ==
X-Forwarded-Encrypted: i=1; AL+hErEfgK8yRmY4KTJgb3FourawHR/NabwLKC17POG5PqJkn7KASO+lD4jB0LkvrFLW3jO3/g0Np9hjEdME0kCWlrfDLg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGodmR1NZOtxAmdimlGp806hU+JRJcLBQ8KmrWYspW/zBnSDuNU
	c+2nxM/FwahX7S4A7rWwDe9CTXLHPeNGwllOb+HR9hVizoXGomblc74inkNEkmH/8LQ=
X-Gm-Gg: AZFdTZetQXK+LCL44z5eJZoLImG4GRY8JF0Fm1bT3pYNUIS5fYUtF5Vs9aLBvKn57My
	v9LNaQGii5/4wkKQqCVstPgitAFAIz1Q99YbfMST3jZgBDYMuwklLEgYemMPP8hQ4iiSRWwabY4
	PciadlUnyt7dDNfOeyGKcqFsEvt2cKqeplqvGrH+FzafFi1RnpixVGLANDUTtP1u2H4OWXUPHZ4
	xyVHLap7SkceyvYxh3k9UkIaY5TyPlFWiPUo3L8hDdAMPV92wj3Q6edMNBXIGcUak6r9/0zlHjm
	8K8D/rv3Qnfd6lQYCFXBlUd2jlDS7fgZ5cba9PDW2pz6QCQMtczAHtJQVZdr3layzmUksVDd0ei
	lvI/k9tEgh3Q/w95hyRoR+cX1U7qE4ToueKn9+PFxw7w8w4LeWoW/N407nzbMDKR2o6L3TdUL+/
	iba4vGxfOFr8HQQVkSIMScM7jRckfmjjyfb2jg08eX5QeSK3Gdol+0vlI+KsNyTIXGJH98ov9vS
	Gw3EQDFNspWQQkXvG1KaebtmbMiIQ6NTjQbI/VViAVaypGXmlxPLlW8MmakUoM8/+tOJAsc/Yz0
	N4J03gtf5+cwcR+S8yjt/+q+k5Y/2vnQi9dBWn1sn+Y3kukvRISLG5J8VfpFpiWFdEZknQ02MDO
	jKO9bFlDEmxlvJSyNoQ==
X-Received: by 2002:adf:e009:0:10b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4d1e974de7fmr15266991f8f.23.1796657288813;
        Mon, 07 Dec 2026 07:28:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:4358:6f01:a2c3:f6a4? ([2001:8b0:aba:5f3c:4358:6f01:a2c3:f6a4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm25186632f8f.27.2026.12.07.07.28.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:28:07 -0800 (PST)
Message-ID: <258ec1fd29f26cd3621bcd32af73030dbadebaed.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] testimage.bbclass: remove stale comment
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: antonin.godard@bootlin.com, openembedded-core@lists.openembedded.org
Date: Mon, 07 Dec 2026 15:28:06 +0000
In-Reply-To: <20261201141125.390361-1-antonin.godard@bootlin.com>
References: <20261201141125.390361-1-antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:28:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252213

On Tue, 2026-12-01 at 15:11 +0100, Antonin Godard via openembedded-core
wrote:
> BBPATH isn't used in this class to find tests - BBLAYERS is iterated
> directly in get_runtime_paths().
>=20
> Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
> ---
> =C2=A0meta/classes-recipe/testimage.bbclass | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)

We should really use BBPATH instead of BBLAYERS, this really needs to
be fixed...

Cheers,

Richard
