Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8483.1797420821787496058
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 03:33:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=o2nCU+gh;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=d/D9ffJt;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.158, mailfrom: paul@pbarker.dev)
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0262D7A0137
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:33:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Wed, 16 Dec 2026 06:33:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797420820;
	 x=1797507220; bh=CxVc9aN+DlI7uP/Jyxqfym+4a0V+4I1U1aS+kNNScHI=; b=
	o2nCU+ghwMmbFu6Ii7DTnc1PPNiHZ1MYvvsaJdYa+o5S+FzZ9sUZxILydGvt1lFg
	dh64JWIhEeqNqWklNr7LJSW7tVXBbNRVL6KtkDivp/gkEU1FPUeTAZ/vnYp0gCzR
	QMExiCn98C1fmIvHcOKDbGuy+cMTjoW3PPxyBaOFiv3wVvELY2gxxOSNbz4FvYCj
	N0XUzvZE/kvImx4lKZ9xPacfYSVPzj2sb6CFbAEuqx0xlzigSL+8SMjN08ywp4db
	q87Ud/WdkZ3W9lVjLefWMDowAhzuApQ4R0uvyRJmhbbH94BP6CrRCQkE0IuevqZM
	R76rYPrtzLwMTQA0dvRBjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797420820; x=1797507220; bh=C
	xVc9aN+DlI7uP/Jyxqfym+4a0V+4I1U1aS+kNNScHI=; b=d/D9ffJt2X+0UNCke
	hTBhh+gdrNVKFq+MsMrHi4B+7RdR5o7ocv6fPbCNXnsjw1RmEymqULKu/qPWUMfB
	v6RpfIVeVgQ/2tMonzn+ahm0HntT6u5E/kzw8623baevVJ3M2E0U+dd3pOvleVH5
	I34o70AnI9w9vRRe0RUmT07IzGD8YYzF6kkhsMe6sTmxTUrQps+JkVpiywl65Ag/
	cMNOY8IniN4obPr+y6lut6HHjvIH9HeGxG58UTdQJl9BwQGEtDqk8/1jFbsVSVbB
	/+82Q+bVXMBqW7R/Bx/TSmVl0MYAC+iSS0VP4aSPFEUF9vKszzTAFtbqYOXpDB8t
	+guPQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797420820; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:MmlvFmFTgHMeugGekI4CVnA8EBmMylx84oPCvG7NBl9CXsh
	detC+/3PbBTwLcNUA2AoSpvUPpi/uk5qdANV9hMpdagOYX9WkCkXhZSzJG4zdqYw
	sCLO18gWXKJ6wxlmvWkWgq1lJ1KzDUl18CQM8X0YV46JgJ4tSp1UjBBER+mW3yLn
	+OhqKM9GPhdl1x88ocllW/ltKgQF8O17/FM2tlw0CbxRinpB0ENcE/Nf4vCrSSJP
	PFKwolp5S7m8K0q0ggQjofqgCxQh5nylf0GoJzmlEuMOngaIFJ9HLltV0ynFJFFG
	ZJsUhPNc27B1BYbOho9IOJpLrXyzMkNdH6unjNQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fv6+/QDRwNXOHGbMkHMMIdh5G1zHmXB3xASWP8WBP18=:X76Tfl3OjB1NMqeeMrS5EqWkjnEzbt59gneAUeioRVM=;
X-ME-Sender: <xms:FHcia-nHrnKDt0cAZ_1Q3ulw5O5FeSaCrPCkpb0viDfU3AoGkzOrew>
    <xme:FHcia70TZg3ZtOQgoCny_Fj0XTJqUinOaOquNhHdcTDw5XYEk7MjlvmmIrpecGE8c
    Gmv0wx7LchnD4aHrN4Ahvbb0ZIaOYcXTHDbgvCzBzsQoBSLZy5ULok>
X-ME-Received: <xmr:FHcia6Qrt7ayojm8Zk_S2uNc7lm_ArImVOtWWO1GFh4khZ8KM9Y3BDfSYUb6BOCvXwCju6unUT0fhDNx8e3DzKLPBDMt>
X-ME-Proxy-Cause: dmFkZTGwWYCCs5AWeFvBZ1yRgZzfzrDCW7unPiKqS1h/NiNhXO/P0CB9hxKHY+Q2aWNjgx
    4wi9QB4vqRRm2sufX1ECAOgtAlQMG0Zd3qAlJkkMdyCwGCmKottUs3b8TCzRw3xu3j6xqN
    MkpPRYHNPs/Ti04c3yf7UdeVC1aX03S91jiHGODpwjELbZ6lveuS1X3r3z6NwOzarsxXI7
    hTxnaeRHJdfKay6a72paqllMOSK8pXyc9APNykb1euKniAlulCrwnrVsELw1WRZ+Te32Ay
    7C6MBft4/bUw8j4vu2Q7vfGJ5xuSakdnUUbdNCP3R2DlDBcOYMxtviqrpIB5mKGvkHAIjZ
    1G8tcqljtdFGhYCuUC+NPfVzWq5TgPQhnvjnmAOn6yfKajK8Nn3fSBH1GpCtyDWI/+6RuT
    jZJODk0bsAgE42ekhrks7ZY4RhppJBzS2DSI4+BKrn11O0NkDWd+c43SyF+O2XWIyIXck7
    el7AbM2x9gs6Ahss5Zlklb2bu/waUJmZsLJSVjB1u7qi2qf0l0ZJJg5bGrIZN9OWMB/CdU
    gjjuESfobqyOaC4GXSxFe0E/9/23fV1XZpNLLFlsRJW16sGJyyT7DHF8YK7xxnm/DAgIzi
    e8S0WlKDsXPbHzPYkd5HaxFbbd57uOp8aJph7VbV+uHbzyr4q38kcOd6uJyw
X-ME-Proxy: <xmx:FHcia9s1Pfht9UFYVQhJTD_f1BBUiig5V54EZn6tqnRzsF1aZFrRBA>
    <xmx:FHcia_YtHSqZ5ZOwnyUB5k1xoiLVz6rHL8Mm4yrdaZnMG8FJNSaDIg>
    <xmx:FHciayuBF3bP6VKO5QjVr1t-Zxr9Kr4tWfexboFWLT0UyVCR_IOmlg>
    <xmx:FHciaxFUR5-wTerwgKTfzwMkqa13rvlGEpbOMsfTmFsdhj6UtegBxQ>
    <xmx:FHciawHlG_fapOm1nXnduY_B3ZeIiYmv2AR8QXBbLFzdCh6Cjop4U2ws>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 06:33:40 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:33:38 +0000
Message-Id: <DNM4I4XZMTHQ.2L8PKJ92M7CY2@pbarker.dev>
Subject: Re: [PATCH] opkg-arch-config: provide LIC_FILES_CHECKSUM
From: "Paul Barker" <paul@pbarker.dev>
To: "Weisser, Pascal" <pascal.weisser.ext@karlstorz.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261215153323.192373-1-pascal.weisser.ext@karlstorz.com>
In-Reply-To: <20261215153323.192373-1-pascal.weisser.ext@karlstorz.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 11:33:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253084

On Tue Dec 15, 2026 at 3:33 PM GMT, Pascal Weisser wrote:
> The variable LIC_FILES_CHECKSUM is mandatory for all recipes unless LICEN=
SE
> is set to "CLOSED" according to the documentation.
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

Hi,

LIC_FILES_CHKSUM was dropped back in 2016 for recipes which lack
SRC_URI [1]. I don't think it needs adding back here.

[1]: https://git.openembedded.org/openembedded-core/commit/?id=3Db18fa5f2f2=
f46afc6fdc58f4d29679dea9c36c43

Best regards,

--=20
Paul Barker

