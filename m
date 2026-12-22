Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72623.1797935526382588386
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 02:32:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ZAH523v3;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff4679153so421202f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 02:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797935525; x=1798540325; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IcgZlmAHZYzH//5g48QBSDmmH4phu00nhjYgcstID/k=;
        b=ZAH523v3d/q4D1fntiObTuh4eSoe85Jz1s8Sr5GcwpJ95znh+uw3mADfUOBoN4d944
         q2yhe4VqK4DJOU25//6nx8U9llZv5t8b/KufofCjNl1xSDSD2YlFqatUMXjoHwosjbuS
         F0rXtKBV7PoAAn9cz7XjyGDXFzL4uIwluLlNTlROSfaBRs8uBmY2QHhDFlsCG2AD4jlB
         YvrzadnX0iFuRuW2m/DzG8V8pbTrSuXMYiVMpplvGVnE8tZkiVBwgl+HjLQmwipYQzf2
         uUl0qSxDxoM1zUQCnKP8i66clbtLT703XrQh+RPEdj3CU+vHoqsvfPTeZUgeCLOeB9oN
         TjdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935525; x=1798540325;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IcgZlmAHZYzH//5g48QBSDmmH4phu00nhjYgcstID/k=;
        b=2HGfuYmxfUDm/yDHK//wowlPpHC6sU2foxORGHyGA6FTuNfo3dHOGEaEWA5KrsHUeQ
         jvqIUuaXykOxP1uIJzLRZcgJciYsFxKdP5Rc7eo84/CAuK5Lx0XVEG3FCH88Rx/DBQ5K
         pt8VvdX6jpL91/EuPBAHnWIkus12/7/Ts1VLuk97DR99CWw/TObjG3s28EJmKnJ6aWVy
         c4EMaX3F2w0jykqk4rVBlpe4/58jKxh69EtJOqNkrzVIfjumjgiFSRjAOGR9mB5r13e3
         pcw4pLEeRaXMvZjtsxgzozatRbx7sPCaR6UqhitadgGx7r8rr/0mrNhGMm1klPg/k8Z/
         CZLw==
X-Forwarded-Encrypted: i=1; AL+hErGfCPIbIQkP6HOC1di/N7X3wmONSYsQI1fm1iExeZhjQyM6+OTduFLOZQkK0xqRFhFTsUZ7AWF9owH7rEodW+w65g==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG/ElPICQKD7ThmUj9kf93OLjgtOTC+gR0ebF+wPvJS4Wq5pZsy
	tKP+Cx6GDDKKbZ2DnLE6pTuNLEsXKJUSCCZtZCjHBcBjWmX08BAIY+4Bi81cLWoC/ss=
X-Gm-Gg: AZFdTZc1+q7QqPnr8v4Q8BEsnxfisyA9SBxyaSHQe5VAWofhOc/MQvPB6suJp14yoX2
	rosO9Hv33QdM+YR/d12IXpOxyi7KyNmx8KolPx54eEXmjL0Acp5le+lIDLzLQEJElx71JLuRUl/
	QgpCb1tSzhQbOFOOgXomP6usnXP1gvCyTRsSpnC3ulMdG3NJFQr8b6crk5Z3xqxtl2uhhwz9PCL
	xUYZ2oY1+L9+d4eLfCszlDRet6Abq3b1qXMIJ6PXtexcJmx/L/T97ueVyyDjlA8v9FrQLj1sOal
	eNG5+OXAPEaB9uyfkzejv6lgqeQJ8MCJEpom96TgrELTCKzjVob+OXVrhJ3vcrXK+EtSTmfzSXE
	/dqdbQIsqGn5VmYiFMOtOGooq82UleKfV+DlOIJU99I55ZYabClZG7khDOQ2IiJXf1TT+a2p5mk
	ZZXzOZsb3BWJL4KsTdep++wG8gFSRaS5EBRB1jFbJkpuHaziFVhRw8GJZlpMkXqUKHd8MoNyVgt
	HjAZCtgDS+o1CFGevPyZ5RUuSt1xmZELSb3QJs1kRqFetg+8LqG4Zz9VzeqxTaiqFr/mHEouei5
	FTgxuGN/WXZG1wVwu8I7jlfVLs+l0fSDlVrJyfpgQevdNc+MOhx7WT4eECXq5ewG7cJN+Jte8zD
	+lAs/U+7tZzSscJXbEIQ6yJM2qweCFOelSY0=
X-Received: by 2002:a05:6000:144e:b0:4ef:4e21:5ce with SMTP id ffacd0b85a97d-4effb74e0b1mr2435411f8f.0.1797935523137;
        Tue, 22 Dec 2026 02:32:03 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm23572267f8f.17.2026.12.22.02.32.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:32:02 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 11:32:02 +0100
Message-Id: <DNR6Y8HR5DYI.2UFPLMMTFXZUE@smile.fr>
Subject: Re: [OE-core] [PATCH 06/15] tar: fix archive compatibility
 regressions from CVE-2026-5704 fix
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <paul@pbarker.dev>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
 <20261206-patch-fixes-v1-6-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-6-e0e89182e7ae@pbarker.dev>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 10:32:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253559

On Mon Dec 7, 2026 at 12:32 AM CET, Paul Barker via openembedded-core wrote=
:
> The CVE-2026-5704 fix made tar honour the size field of hard link and
> directory entries. These should have sizes of zero, but some
> non-conforming software programs/libraries create tarballs where these
> sizes are non-zero. A hard link with a nonzero size makes tar fail with
> "Unexpected EOF in archive", and a directory with a nonzero size makes
> tar silently skip the following members while exiting with status 0.
> Both were reported against the fix, e.g. for rpm2archive output and
> VirtualBox extension packs. Backport the two upstream fixes, which treat
> these sizes as zero.
>
> AI-Generated: Claude Code (Claude Opus 5.5)
> Signed-off-by: Paul Barker <paul@pbarker.dev>
> ---
>  .../tar/tar/CVE-2026-5704-regression_p2.patch      | 165 +++++++++++++++=
++++++
>  .../tar/tar/CVE-2026-5704-regression_p3.patch      |  89 +++++++++++
>  meta/recipes-extended/tar/tar_1.35.bb              |   2 +
>  3 files changed, 256 insertions(+)
>
> diff --git a/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.pa=
tch b/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.patch
> new file mode 100644
> index 000000000000..24630442f96a
> --- /dev/null
> +++ b/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.patch
> @@ -0,0 +1,165 @@
> +From 67981bbb1587803bb1e029393d2228492cef8c4f Mon Sep 17 00:00:00 2001
> +From: Paul Eggert <eggert@cs.ucla.edu>
> +Date: Sat, 20 Jun 2026 00:28:17 -0700
> +Subject: [PATCH] tar: ignore nonzero sizes in hard links etc
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=3DUTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +Problem reported by Antonio Teixeira.
> +* src/list.c (read_header): When POSIX says a size field must
> +be zero or does not represent a data count, treat it as zero.
> +* tests/extrac32.at: Update to match new behavior.
> +We now treat hard link sizes as zero even when the size fields are
> +nonzero, and this means the =E2=80=9Cinjected=E2=80=9D file is treated a=
s valid
> +regardless of whether we list or extract.
> +* tests/extrac34.at: New test.
> +* tests/Makefile.am (TESTSUITE_AT), tests/testsuite.at: Add it.
> +
> +CVE: CVE-2026-5704
> +Upstream-Status: Backport [https://git.savannah.gnu.org/cgit/tar.git/com=
mit/?id=3D67981bbb1587803bb1e029393d2228492cef8c4f]
> +
> +Backport Changes:
> +- Omit the NEWS update.
> +- Adapt tests/Makefile.am and tests/testsuite.at context to the tar-1.35
> +  test list carried by OE-Core; extrac33.at does not exist in 1.35.
> +---

Hello Paul,

This patch is missing your "Signed-off-by".
I'm backporting this on stables, I'll continue with the current patch
state and merge the added SoB later.

Cheers,
--=20
Yoann Congal
Smile ECS

