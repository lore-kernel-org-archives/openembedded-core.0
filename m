Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8666.1797420949972443395
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 03:35:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=PKtc9fph;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=EojUKP6r;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.147, mailfrom: paul@pbarker.dev)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 759731D0012D
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:35:49 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 06:35:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797420949;
	 x=1797507349; bh=2aW5s+q35QG2k6Upct7q5HixBqDpV3s9hmNZQHw2xK4=; b=
	PKtc9fphbESl1g9kulk/vA7rpdSocvB57bEVtNdE8gRI4OC919R7VhwS+GG2EOV0
	zt/VSQo3grCNXvP54l0s342JZJgAygTFOP8YQbjSJBLoHbU7KdhBXo6GW2UQ9mb5
	DGHvRWBhPtx184tNgREWCwgMuAk35IQ2Cs4fZHkgaEj6CmlzPV0dcQE8A4uitz9N
	afZhYQ5+2DYRXT5H6jKq/76tUL77zSwt4Tq5AGUIrYsfi3nzB+tQNLbRcf3akCZw
	/W5aFI54OmFLlq4UOo+zB6a2E/8yAs464LBC3+dD6l3HAq4+JjsUVOrn1bD0G4e1
	La4NsItDVY8nNRBXpGWVvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797420949; x=1797507349; bh=2
	aW5s+q35QG2k6Upct7q5HixBqDpV3s9hmNZQHw2xK4=; b=EojUKP6rVpSRsiHle
	Dfka/R9Hrk6USH20/fY5DMwJhCbhLeNLY+hkZBk/6DWvo5eH++7XAQFVUL65I7Ez
	Pk3gdxiGHicLqQFVXLezjGx0/AJPFWiw4ij/K1dFdq/AbPkhy1xS1s4Mvq8o70Q7
	n4fLrIECEZ/wzuZ29RvFm9xxgqJsJr0hswNME7ynYOeR4l7ofgghbM5YdLC6DXFM
	OzvvE6QcvTJU6JWp8tPF6gKqNxWaIWSlT1+T+yGvDm2izoX5egsFQzxEaHB4e0T/
	/oYoVmsJs+72cOM9Z1ovtbpqsfBWQy35q6/krAltBm6LKG+0459laSO7W9w6Yc5d
	hOe4Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797420949; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:S7QHupcOCoxHz6/bZ5ihtQoITn35S2AqPHRnyVaGUN0CYQw
	YGvnAf6gUVW/U5M7yASh3k93SGZj1uLeTZPY2DIcpuGzt4bA8PHWrTP7S5NPUpAe
	/+MOXKUi3ez5uVShs25GJCMlY6FgFdWCZBrU05dHO/KFhiTh4W5V8O7ANq4fyHGx
	ao2Y90d+KYfVYV4KAlWmKtO8VPAWZSB89tP6oEML7sAdAvZfqG6H+A1FE12F8GSK
	ybPI0VnFFsY39mWkUxDZd8p0cAgjB5MQRP9Xsc+3E8fia5speSR8XpZKg67c6Umq
	XLg6lkubVLxeanvoa/Z5NpKMR9SQq9Ge5SI9kaw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:k3UJpNz8eU4h86NLZZXrsTzyOWKeObERTiNfB5YLl24=:LlpyJqonzRswyd+nyvnDCn2GVcGioh3UAQN4tpIguF8=;
X-ME-Sender: <xms:lHcia5LS_pYPuTtpn-IBDO3Lz3p4cY60D3SVHtuN03TZKXAyH3Un5A>
    <xme:lHcia7Jz2s68-91Mzoocbs7uiocuPRGssEJxQYvi8jdYTyd7xS-kGY_BjiEJYcwty
    w0L-RLjtL6FGHg6rpf1_pUPm18Eu1tVxpBCBMU1DRDC8hLu62jYxkI>
X-ME-Received: <xmr:lHcia_UkVo_9i712A3rZDiQKPCiHbF9Q5hQWMLlQi_ZGK8KH9KjsTK1yBZLoKqDoCr16ulARWr7e5bfAtothtN7RrNvv>
X-ME-Proxy-Cause: dmFkZTGwWYCCs5AWeFvBZ1yRgZzfzrDCW7unPiKqS1h/NiNhXO/P0CB9hxKHY+Q2aWNjgx
    4wi9QB4vqRRm2sufX1ECAOgtAlQMG0Zd3qAlJkkMdyCwGCmKottUs3b8TCzRw3xu3j6xqN
    MkpPRYHNPs/Ti04c3yf7UdeVC1aX03S91jiHGODpwjELbZ6lveuS1X3r3z6NwOzarsxXI7
    hTxnaeRHJdfKay6a72paqllMOSK8pXyc9APNykb1euKniAlulCrwnrVsELw1WRZ+Te32Ay
    7C6MBft4/bUw8j4vu2Q7vfGJ5xuSakdnUUbdNCP3R2DlDBcOYMxtviqrpIB5mKGvkHAIVI
    wGdfZQ0FNmc4KgobG8iyJXfm35EGKfeK9CwZEGR5cIXPQcfX7WqWuKGKTiNG20Rc2edJgA
    mt++8ql4i/CPflsv++aoZorIzdGiDa+x3cMR26m6IA0HGj2mhW8pd9AD9edCHVSkiVyAaW
    xH9zMaXhSVJejeKAaV8+2zANvtPzQgsai9ZjBavTkhwlqJptFf6wYmBz9UWE74c+h8S07l
    yTkxeEBCpLD9U5cbVC3BpxtaH8EFgCWxzjHAPf3QSpAHx0MyWRNG/nwDrjBQlyOpSVSrFT
    hYdZnmhyVHjspnNZXZDwXl91WSCnfZfRIixa9tDtINuSwD2XW4MXQlvAktjQ
X-ME-Proxy: <xmx:lHcia1gjmBw60_7udKa5KrYC_ul7ffqc__trWvRLLG5ns61HOoRXkA>
    <xmx:lXciay-abqvaZlRRa-avNxvXl4lFDxLcZipaijWUnnTgKfVNgcrEfg>
    <xmx:lXcia3DLid-W_efuEzg3ZfmSeqNh--_l8nnLXQoOAcZWxZ7Cg8ZkDw>
    <xmx:lXcia3LxRoGiOcTa5BoUvGFRN84fi7pi8-vT6uBVmGkw1HSn7tbhqg>
    <xmx:lXcia0pUAUmq2yriwbBlXrGyi5by6BW10YJKI-ZokSytEmtKbqXRU_0p>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 06:35:48 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:35:47 +0000
Message-Id: <DNM4JS51TVLC.LDMCCNZ6VRPK@pbarker.dev>
Subject: Re: [PATCH v2] opkg-arch-config: provide LIC_FILES_CHECKSUM
From: "Paul Barker" <paul@pbarker.dev>
To: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261215160425.210684-1-pascal.weisser.ext@karlstorz.com>
In-Reply-To: <20261215160425.210684-1-pascal.weisser.ext@karlstorz.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 11:35:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253086

On Tue Dec 15, 2026 at 4:04 PM GMT, Pascal Weisser wrote:
> The variable LIC_FILES_CHECKSUM is mandatory for all recipes unless LICEN=
SE
> is set to "CLOSED" according to the documentation.
>
> License-Update: no change of license, just provided missing
> LIC_FILES_CHECKSUM for opkg-arch-config
>
> Signed-off-by: Weisser, Pascal <pascal.weisser.ext@karlstorz.com>
> ---
>  meta/recipes-devtools/opkg/opkg-arch-config_1.0.bb | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/meta/recipes-devtools/opkg/opkg-arch-config_1.0.bb b/meta/re=
cipes-devtools/opkg/opkg-arch-config_1.0.bb
> index 4034a6ddec..901a1656be 100644
> --- a/meta/recipes-devtools/opkg/opkg-arch-config_1.0.bb
> +++ b/meta/recipes-devtools/opkg/opkg-arch-config_1.0.bb
> @@ -1,6 +1,7 @@
>  SUMMARY =3D "Architecture-dependent configuration for opkg"
>  HOMEPAGE =3D "https://git.yoctoproject.org/opkg/"
>  LICENSE =3D "MIT"
> +LIC_FILES_CHKSUM =3D "file://${COREBASE}/meta/COPYING.MIT;md5=3D3da9cfbc=
b788c80a0384361b4de20420"
>  PACKAGE_ARCH =3D "${MACHINE_ARCH}"
> =20
>  S =3D "${UNPACKDIR}"

Apologies, I replied to v1 before I saw there was a v2. Repeated here:

LIC_FILES_CHKSUM was dropped back in 2016 for recipes which lack
SRC_URI [1]. I don't think it needs adding back here.

[1]: https://git.openembedded.org/openembedded-core/commit/?id=3Db18fa5f2f2=
f46afc6fdc58f4d29679dea9c36c43

Best regards,

--=20
Paul Barker

