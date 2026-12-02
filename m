Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32602.1796205938999714209
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 02:05:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=NDZUPLv0;
 dkim=pass header.i=@messagingengine.com header.s=fm3 header.b=lGopnOad;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.152, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5A1D67A00C0
	for <openembedded-core@lists.openembedded.org>; Wed,  2 Dec 2026 05:05:38 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 05:05:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796205938;
	 x=1796292338; bh=olEAPmDnFGZSjES0efv4EzQ+hjYlAarpHdm3erPcZBg=; b=
	NDZUPLv0ZiMjsbEQrldzq7fF4SwPF3GeE7YCboVi7sRmevhaEAyJ8h7A+/GuIpNY
	GRVkYXe5XVe5+LElVWDSIeJAJs4JI+S5oyBoNNg4LWSgaduyRcjg50TWYcWMGPGz
	Y7mqw/44mzCsmllcYDqEqu4HjVnFwTMpcM9VcU8Rzx+JwjZ7wYw/+F/hUyn4u3IF
	72GmNB4PORAVtXtbwMFjHmmlojDUJMlN/h4MxBsgSG8uqMXM33i40cqTwu2wY6dI
	+pBFElWhJIgeuH5X5M9oopECxOSKyaS2tkqCPb24/mMD4t4Pht0ZKHdZTzVYeUQg
	L0OJGEreAjz+Ntu6ucRyFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796205938; x=
	1796292338; bh=olEAPmDnFGZSjES0efv4EzQ+hjYlAarpHdm3erPcZBg=; b=l
	GopnOad78yUagmOiuACrjEV/+hlXvZZQiwnB1a1XnfrnjVJkGdF3KaYp5nmLcBCJ
	FU2VIe7wxj2vFtLUepzP2Ymhp0s98GtySuQL4ih0ZGP9I9srtSyWY/KJztQpG6Sl
	RbeDEezBiExFrfVIYu70qg+M1z0CGhFgsgrQggdfv7R0Ny+hBh0okr87z/ME2eDU
	OFbo7G6d0SJP26I+8EG2zc5quw3POa/tuqGpU/NDaUvj7y293F+RNEIZxdji1zk2
	wCaI1SAl/C4fkWNY3WexVxQ2qGV24FrLCWxUGcbZieaWz0ThpUm+C9wCJuyHAmMA
	nni9A/XkpVZU8HnxywOVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796205938; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:Wp+yGW84Wa+cf/JM0bTuc5ypTRsnLngQt3C4hzptFY5x+34
	D6Fh2GpWj5dfPVQi1EfP3Z+/ipyCdEovqBHIsb5XFRZV8kXN6YAo9FYdmIc4WzeY
	cvjkbql9KqYMKJofN0nys96QmLGVR5FQgSj4qtcGdhQvjfRdZzPVqoArDsk1SjGi
	mx/t9/KSrWMivINmMDXOdzSkK+pcNmjotLzjARIXJ60z9fqcRirwgrulvsGd+qKz
	TLy/PCm5oCJaNrtAFj7Ek2ZZz1J0FOaLcCiuBHf8YLebNvQx1er6VFaibyymlyPf
	qewEsql7iWvI51QZM/LBPPiLhMNfhQPlxtyAlIA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:r9ZYENmNbIKqmLYtwWePDvHaAS3t7ON1LUCCTsnZ0kA=:Omd7d5l4K7+AJd0UFkBqMliO1G/r3139hvDCi/xpnXM=;
X-ME-Sender: <xms:ce0PazIh6I86YRMQ1qvoZqnPxTOPy8IzgWiYGrqmkD6jMPLvmngEBg>
    <xme:ce0Pa-kFk3usPLRfNt6LoUP9e10BNTeFdUFaE8x-KRY_XSOScIz6Tq7X9KxUR8v_J
    5MXyPf6XZpFwcTd5t2fYO4UqiP9ReKOfF2HKA0IsLWeiN7MZAAuLAs>
X-ME-Received: <xmr:ce0Pa5HiMmpoMZugAVop2yJ4RRwmPGgiiRhoAQ0D9m4Uu6zmn1rNDMx7bIAj3DT3z4oj7obmWYN5-5FyVDmtG7oMSyq2>
X-ME-Proxy-Cause: dmFkZTFKOW0wwlGh7D3AUcGEEhr0baqCcF4MN8vxzfaHisCKJo5cjDgYf11fAFpELD+sx9
    rf8EPO/R2ne9k6JxVOpWgqS6glPOoc1wmfBy5+JsJkJ2ar9bWSwLm10HZrUyfTPM6oo5vW
    qZHeWEUVKGtn09LE+jmUvsInqzpCI//7xdbaqYWwWEOTxkNjHjXpRD5WPiCuMa11vaxlZt
    sB7EhSCY9OUapyEJR8z7u4CUrjvTz1nFVerm4zZCfkvY9cxLnQS3c+llS3zmmQV2j/3rrO
    s9sZgPtaM6ROMJLiGBejKBw84Ka9lXqbcYF+lXyUMgnEZVPvQRwEApCQlcZjrzpYshlsgM
    GnUrpAPKmFufR4ic8vfQe8qwrqkgTQCLOXrrQpaB0ssftCda+DrhET59xp4GY7L3QYtPXy
    9MhsqWg3cZedwxhYDulxHI5g9FSz2iPs5aBTVEnEh6uY/q6Pdjyb/WjOaU/XL0xgVdQnAc
    0sJU6vdV9CSPVMODQZKCKqvzQlKshFPD94gch3RUHWi9G3+tnkWKKR5KSv2ltmHJbv1NEI
    O5Ttiont4oqhexdHCz/4WxBKIRNwKq7fkL0vIhqTjNeblZFGi/NuBqYIpIFgwinaTe9INE
    BUDohOP5X4Dt8ntvd3Owty9JmG0+iDnwkT8WPs+G6fK6UO5E05kqnqSIwvQQ
X-ME-Proxy: <xmx:ce0Pa2FBr3P_tOjHMq3qLRag7ou4rh6QDsF8Pas7LVoXpe5sfWoWRg>
    <xmx:ce0Pa-N3KYRt28p66IV9FDDELjUM3If-UWiVS21lrMmKHSUKTIebww>
    <xmx:ce0Pa9F-M_GYbMGqEbs8NL_tHu1oxGiKLDsx9PcAezJOY06nD2qenA>
    <xmx:ce0Pa9POW4s57Y-Fp2VjLfVKnEfnHOQpDVj44xzaZZm51-QhQxZlIA>
    <xmx:cu0Pa6RPy4HriKEJ9rMZLQBrYLFn2H_B9dtyf9teb-cMx92_h3pumFgM>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 05:05:37 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 10:05:35 +0000
Message-Id: <DNA5V3B0GJB0.2EAV25I7WNMJT@pbarker.dev>
From: "Paul Barker" <paul@pbarker.dev>
To: "Prasanth R" <ragaprasanth@gmail.com>,
 <openembedded-core@lists.openembedded.org>
Cc: "Fabio Estevam" <festevam@gmail.com>
Subject: Re: [PATCH 1/2] u-boot: fix CVE-2026-29007 and CVE-2026-29008
X-Mailer: aerc 0.22.0
References: <20261202062803.3544411-1-ragaprasanth@gmail.com>
In-Reply-To: <20261202062803.3544411-1-ragaprasanth@gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 10:05:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251806

On Wed Dec 2, 2026 at 6:28 AM GMT, Prasanth R wrote:
> Backport my fixes for the legacy TCP stack from U-Boot main.
>
> AI-Generated: Uses Claude
> Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>

> diff --git a/meta/recipes-bsp/u-boot/u-boot_2026.10.bb b/meta/recipes-bsp=
/u-boot/u-boot_2026.10.bb
> index eed5127004..5132a81b9b 100644
> --- a/meta/recipes-bsp/u-boot/u-boot_2026.10.bb
> +++ b/meta/recipes-bsp/u-boot/u-boot_2026.10.bb
> @@ -3,6 +3,10 @@ require u-boot.inc
> =20
>  DEPENDS +=3D "bc-native dtc-native gnutls-native python3-pyelftools-nati=
ve"
> =20
> +SRC_URI +=3D "file://CVE-2026-29007_29008.patch \
> +            file://CVE-2026-29007.patch \
> +"

Hi Prasanth,

We should avoid unnecessary differences between u-boot & u-boot-tools.
Can we apply these patches in u-boot-common.inc instead, and drop the
second patch of this series?

Best regards,

--=20
Paul Barker

