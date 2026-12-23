Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12363.1798038996615703890
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 07:16:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=m1zdlG6p;
 spf=pass (domain: smile.fr, ip: 209.85.221.44, mailfrom: fabien.thomas@smile.fr)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1125498f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 07:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798038995; x=1798643795; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fHXRKKa1q1nG6jLEsUd0xuXK189qLofN4+l0SxebLFE=;
        b=m1zdlG6pxPA5JAlGQtmhub200Z08NlbDzKnvl4ol7mXvyO9pJIstYqg2RyacPosj0k
         D0rcsfvYleEiKJ2+9ydg5FmdpXt5p1Z99Y8STHGpi7En4+LXXl74CtGXqR4zmHjTm3If
         WUxs2LYtgLPzCVLw6HnDuuVnBcjjd+2xr98cSd9z+gE20Rh+3Cixk0nS2YkoOV5FSPs+
         iRDaBKsJEiZr3butyMxrzcs+k1TrStXALxFgYKqTyZdLg0nZiSHx9w8iDDsKxKdtdGMo
         fZioYutLQIcdWy8oxtqzT67W7XuZwfi2Jvnlv7DsySIRHXRUXWrkLLq9o3giLTohMku3
         enGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038995; x=1798643795;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fHXRKKa1q1nG6jLEsUd0xuXK189qLofN4+l0SxebLFE=;
        b=2Yj2n33TCpaesjtF6XdgJxuUsEJ1NOTkkhRrf563RD+2HaD5ufcWseE+b47XriuO+6
         FgrpDinzc8M4n4j1G+OMsdtO7KCU6spVHWWvQ8z8t4YJTdXKQGQ75Awp+01YZj69bGY2
         jedenCzJVII8WTuMTN8teyklXp640s0MIYcOYEu3NcB1BdabFmli61v1vADR7y2mlHNY
         ABWKaSoXzZlgRTClcV8BjwIlPoz5NCOaYGOTCf6siegGkfivkf2COcJvwjL6JqEAgq0n
         9ZO/HgqY44T5j3+UiEiUDiqtQ0uU1suoYIAJ9342hlPSmxCxTdeHtNNF1WZNP6WesJI1
         eJCQ==
X-Forwarded-Encrypted: i=1; AL+hErHG+4OXlRJSFwYWij5wXVkM6Tz6OJL6gUZgS1m0DoG7dGjandR85DG3LQAly9I+0ZTICJaoDo37RIIKIV7CtCX9Kw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG5F8iu8eLSdq+nHXcSRbj07/SUPW7VIT73q+udXBlclbryrwD5
	v+NW5bD2X9czR4Ax2PHMe3rD9eiukX9jWTjfvmaAbf9CYtljsJ/CW9vB/LpxLv+HYRw=
X-Gm-Gg: AZFdTZc1kcuUh6PB6WJWDtWF6aoJn9so6nVSYm56U3fSlpKjZX4qrSei7IdlNmlhnps
	vPeTFPJg2xXhAFDtjG0oHYWZE5R6bqE8JsAnYXlTHcfmSTunMR1EyMTgRG0aJbtxif/TfERAo0P
	wfrUXPhBeiEnzsL3WfM9mCurFTLY0fFvDiAzWSFr0RMlr1j3MUlsG/RPbmUURPtcYh/+1RwFLoT
	YAui3Q3jFlDmDc2CG02ybvFZxmK0yD4zLJ/GXbJVEZATS0mCHZrI7tHAD2jw9FHqxTzheAe0qpp
	codnmTVca9oCGCEbNHF9ASc0rZ/JwIzzxGqOeaeEUv2Awf1k+erGTQ3zvFNCDDV70QlIrkmFr1h
	WIxixoRg6JSYX5YMGvIo2M+t5ERtygb/wyhsHGwZzSNt20IlAzLCmmYWCerujdCRBIaLx2fCbX0
	m4lKJ10XFSw9c+P8GyJmlWd+M24d7QJ/o/eyAIu09s8Yu0P0M5GNER+L+D/gRj4wCp/R/U3MkjF
	NQc5SsZQKdWmeYbAgdAY+royu9/6m9SeExaxr0DphHLeI2ZfBpCTxQ/+kc44Q3WCufcmCYGbtqv
	+0Ey4Rqs+ft29zsASs9dbE7YQGzWRYaLNVuvejr5oWNZ7kplFdgonK/belG1iCL4T7Ii8NjnTQE
	VOTFzfgmsdI0FYNYSaLfo26CC/ARS84AyArDlEuGtXS35DcGMHWJX6Crvl9UAkN+9ttRIxXx/Jg
	RTTMc2XkEuDJntR/hZSPi7HV4dg+2MuNNYre6WptFKT1LG4XWft3X4Dg==
X-Received: by 2002:a05:6000:40e0:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4f005ffb7c2mr10898971f8f.26.1798038995062;
        Wed, 23 Dec 2026 07:16:35 -0800 (PST)
Return-Path: <fabien.thomas@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm22355423f8f.6.2026.12.23.07.16.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 07:16:34 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 16:16:34 +0100
Message-Id: <DNS7MMT5EL3S.2AXJYTMLAJW61@smile.fr>
Subject: Re: [OE-core][scarthgap][PATCH] bind: upgrade 9.18.49 ->
 9.18.50+git
From: "Fabien Thomas" <fabien.thomas@smile.fr>
To: <sdoshi@mvista.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.1
References: <20261218170047.1049054-1-sdoshi@mvista.com>
In-Reply-To: <20261218170047.1049054-1-sdoshi@mvista.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 15:16:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253613

On Fri Dec 18, 2026 at 6:00 PM CET, Siddharth Doshi via openembedded-core w=
rote:
> From: Siddharth Doshi <sdoshi@mvista.com>
>
> Bump bind9 to 9.18.50+git, latest commit as on Dec-18-26 to include all
> CVE-fixes.
>
> CVE's fixed:
> CVE-2026-10723
> CVE-2026-10822
> CVE-2026-11331
> CVE-2026-11622
> CVE-2026-11721
> CVE-2026-12617
> CVE-2026-13204
> CVE-2026-13321
> CVE-2026-19033
> CVE-2026-19630
> CVE-2026-19662
> CVE-2026-19666
> CVE-2026-19667
> CVE-2026-19941
> CVE-2026-75029
> CVE-2026-78301
> CVE-2026-80274
> CVE-2026-81563
> CVE-2026-81736
> CVE-2026-94300
> CVE-2026-96888
> CVE-2026-97313
>
> Other Changes between 9.18.49 -> 9.18.50+
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> https://github.com/isc-projects/bind9/compare/v9.18.49...bind-9.18
>
> Signed-off-by: Siddharth Doshi <sdoshi@mvista.com>
> ---
>  .../bind/{bind_9.18.49.bb =3D> bind_9.18.bb}    | 26 +++++++++++++------
>  1 file changed, 18 insertions(+), 8 deletions(-)
>  rename meta/recipes-connectivity/bind/{bind_9.18.49.bb =3D> bind_9.18.bb=
} (88%)
>

Hi Siddharth,

Moving to a git snapshot of bind-9.18 is the right approach: 9.18.50 is the
last 9.18 release, but the branch is still active (about 480 commits in the
last 6 months). This was already discussed with Yoann [1].=20

However, I can=E2=80=99t take this patch as is. The commit message lists 22=
 CVEs as
fixed, but there is no CVE_STATUS in the recipe saying so, so cve-check
will still report all of them.

I also can=E2=80=99t find the fixes themselves. NVD lists 9.18.50 as vulner=
able to all
22 CVEs, and the bind-9.18 commits after v9.18.50 don't mention any CVE fix=
.

Please add a CVE_STATUS entry for each fixed CVE, pointing to the upstream
commit that fixes it, in that way:

CVE_STATUS[CVE-2026-19666] =3D "cpe-stable-backport: fixed by 78175f9749f o=
n bind-9.18"

In the commit message, please give for each CVE a link to a reference
(NVD, Debian security tracker, ...) that explicitly says this commit fixes =
it,
so that each fix can be checked.

Finally, the CVE-2026-19667 patches were dropped from SRC_URI but the patch
files were not removed.

[1] https://lore.kernel.org/all/DN19BWWOCZOA.13CEH4B1VTDU0@smile.fr/

Regards,

--=20
Fabien Thomas
Smile
