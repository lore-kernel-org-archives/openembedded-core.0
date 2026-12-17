Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17161.1797500969350109337
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:49:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=afMvhqoU;
 spf=pass (domain: smile.fr, ip: 209.85.221.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso336243f8f.0
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797500968; x=1798105768; darn=lists.openembedded.org;
        h=in-reply-to:references:subject:to:cc:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hyo1QpjSAT7ntuR4t4/8c0kgx79Gcpht/ZQ5+8X2z4s=;
        b=afMvhqoUBWRq4vHylpM6yAd0bZmff8+uYCMvQ4gMKJDhuXq2sLNHEI6AZ0G22NUy7z
         M9sppoctlqrhN9r4E1j3I4vbOMLMXUQIxzvV6wEO9ySECinbDGpZYweFw1TyF42SsxQM
         mII1r//jpvQW908wiL74Snf4nS+zTtPr0FE1E9gnHp9S9UX8BBoPv0FgR0slzRQTW1Jq
         g54sPLpyAP8Pacu40+XmVWiQ3JLWZMWeCkeZx/HAn/EJDL971q9MSIMl46y4tg6z4go9
         Uu4vOpHFA3+/f03QqU86KfjV3Y8xZ4BGcFeuLZKpgwfAsyldltpCVwfKBSIiQVCSt7dv
         +Jvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500968; x=1798105768;
        h=in-reply-to:references:subject:to:cc:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyo1QpjSAT7ntuR4t4/8c0kgx79Gcpht/ZQ5+8X2z4s=;
        b=hcHMV4edx9tc+oZmnkR/BXjrWHkDXWQIcrPbZOoW3xQLEanHeC068Zp5tO3dFF4+ah
         p4MZqr8l+cOIL6WWertXhVsWEX1aAB+nOltM5Z1hJ12lt2XfboJTxZYvBNHDvXbrflDW
         zicEC7v/uNWxUOwgCNUfFBwGN2tDxgCrXY2BwaxRadFarVP2UH5uB7EDwWA438uFiL5r
         UMvuwLVdLqQdRQ6LImDf5G10c2ai5xEuYwElEZE7uIgO7sO9OBq5WDLS69WHWa0J1LCM
         v30RsDol/Wtp4zeQMLX2MPHwKGqxrjTVcTpnI4408ThfXWroZ3hHC0vmGmNj7vh4ht6Q
         emlg==
X-Forwarded-Encrypted: i=1; AL+hErETB/8gwl5+GWSqa1qvpJ8vnUOu9DgIFOrU2oqvnD/z1Eah81DKIfCLfmTdlTn1uhkYSo57KGrLdDualbpDZp5bhA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFYoN8EZC0vlBS/ugIomNt/CoQ7+PlHwp+pRb7FNouyZ5srX1y5
	RRQ8qvFO44LKO2NDBJMCfoB9mw6Vtf3Ax+wv8Om0RbdOaHHJJ8j6jMAbkHMfLHMA4Nw=
X-Gm-Gg: AZFdTZc6RCbHMyXiEM88t3vXoWA857Nv39Og7j73HyUZZ/6OAZ9fbxacpGs/S3/gF1/
	CIbVZirWEarNLjIVbep1cw6dGGU4/DGwfR5w1BY8cd323kGeQpkTr5hlmlP0+gtoTRDoAO2EJn0
	mD2Iv8KsG2OD+x7uwLp7e7Ai40RgqgUXGMg7P+zdQdgt2GAKuYf927NDm2yDmlU8isFO/9ofZl2
	PWvXXLAZ9+Lw/CbGBUJGINUzVorM9OoY4NEgmEkdR9LM9K3tbYJMCGGENcDIIphtI8FaahhAJTy
	yfX5/h85idSwuC7cHI3JvTuxEiavGcr1DFOIYrdbvgE+8VFCZ6JrBwd3aHljfJyHosarVXeB6Qq
	HrNSHWRKajfkcuPIljNgcdl+d7O6lxLwmcET5kqBsn6Jno31igudBAfMLFsWDe6rsvoldt9tzod
	ELDA4VBqZB4jKUnaCemlDx8aAY30gQf+EnJYBi/bwhtImkmqNUfIEdnLN1oufBSo3n1gFTfxlGj
	//YSygQaa1Z2bfP3xGnX+ou9KVpP0alsg7VS+1bAehSBlSBXpu3bU9YQWapXTaPCpzBH9+oTqag
	T2VLmnqbNrU/pco7eLhVr9a7vA3AsCDNzz+/1JX8PXFN/TtCoC+g7yEYbT60wTPT/l4MInxkgDI
	OcO2ujqVKdaRekohheKgzBILZLzcZcilbcwFskg==
X-Received: by 2002:adf:e014:0:10b0:4a3:d1d0:a38a with SMTP id ffacd0b85a97d-4ec1c92bd63mr1740791f8f.14.1797500967688;
        Thu, 17 Dec 2026 01:49:27 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm12239416f8f.7.2026.12.17.01.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:49:27 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 10:49:26 +0100
Message-Id: <DNMWWWH57OUE.2KKMN5FWMO1TK@smile.fr>
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <jpewhacker@gmail.com>, <peter.marko@siemens.com>,
 <adrian.freihofer@siemens.com>, "Stefano Tondo"
 <stefano.tondo.ext@siemens.com>
To: <stondo@gmail.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 3/3] oeqa/selftest: Add tests for source
 download enrichment
X-Mailer: aerc 0.20.0
References: <20261104112257.866914-1-stondo@gmail.com>
 <20261104112257.866914-4-stondo@gmail.com>
In-Reply-To: <20261104112257.866914-4-stondo@gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:49:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253170

On Wed Nov 4, 2026 at 12:22 PM CET, Stefano Tondo via openembedded-core wro=
te:
> From: Stefano Tondo <stefano.tondo.ext@siemens.com>
>
> test_gitsm_source_version builds git-submodule-test, which uses gitsm,
> and checks that its source download carries the SRCREV as version.
>
> test_git_purl_mappings_rerun_create_spdx builds fastfloat twice, first
> with the default mapping and then with github.com mapped to another
> PURL type, and checks that the second SPDX carries the new PURL. Before
> the enrichment became part of the task signature, the second build
> restored the first SPDX from sstate.
>
> Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
> ---
>  meta/lib/oeqa/selftest/cases/spdx.py | 47 ++++++++++++++++++++++++++++
>  1 file changed, 47 insertions(+)

Hello Stefano,

This has merged for a long time now but in the future could you avoid
having 2 patches with the exact same title?
3ca309cbd38 - oeqa/selftest: Add tests for source download enrichment
9a622a2062f - oeqa/selftest: Add tests for source download enrichment
In this case, the more recent patch could have been (simply)
"oeqa/selftest: Add more tests for source download enrichment"

That's really confusing (me mostly) when backporting.

Thanks!
--=20
Yoann Congal
Smile ECS

