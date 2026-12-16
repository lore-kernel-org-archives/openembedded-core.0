Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9509.1797425095525026417
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:44:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=ThbigTWc;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=tiqrt3RH;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.159, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DC6717A0165
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 07:44:54 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 07:44:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797425094;
	 x=1797511494; bh=6BjkDNrakDT3Hl3tkwA/b/EDtRyl2OXhAT7UafGHjF4=; b=
	ThbigTWcDLOgNWWOb/Bcixs9E9+kB93Ozf1D2nHJmy6pNJ9k3GVNUXN1uFYCEbie
	X8u44fGhS2X4IcvnGR2aRO8YY/f3lTi8OeksAzUxOwfQwyCrTPSi/Wr9b9sG5eqt
	mwwQPme/f1AAudNOWvT4yM8TZY+gvc3tfTk3Ffvl98qPjB7EhizThTDM/w157E3g
	6P1l1Ryy5hi5sdT1TqWZQK2HPo/sbLObqONBPW4tuXsf/vl4RzUbZV5vRZscLLv/
	g/0BLFrVcxwWE/pcnUdNOusEogipUQCzghW2Zpgw/jzw6lOYZ9Kp9W26tskk8m5o
	wMRnPqqt0RKBsKG3bg7a+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797425094; x=
	1797511494; bh=6BjkDNrakDT3Hl3tkwA/b/EDtRyl2OXhAT7UafGHjF4=; b=t
	iqrt3RHtzDZ1+vTOFtrQuV6FbvtjIGnHzkdFafgWw5/pHYABPYmVW1BCt1vuOd4n
	85wydlAJ9UGQnLd8zCKHMNfU06adnbWzKSvDlfdgzMJSibev6/kdxQNg2ZnW+lbD
	zGsirWpJ40rKB9bKvJ3fdvg/+oTDUlwdjG+QKib2hd28r+W+uaaerwfj0Y/pprWe
	6Qmn5A/iXfCfUeFt34p/n6mN3tH3tnXfTpQIkc48UKwZmyisXgZQ3f2L7feV0VmB
	P+3N+6CkGEKadCnPCIp98hmplb7xE3JB5XlFUqjPMuoTxxBmNya9AuxO7dF572uZ
	KYFkx8l4/wHynKPgRsUvg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797425094; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:WuUxfPTIkkIB4e/4DInp16/5oUCIy0ukFIOlh6soH31B/c4
	tUpVDMrnL/KkdJoNVV894GziSKdhEpWz3qAmcGCGo+QZSYa5N6Pec9uilpojfoTn
	zx3yQN0R6dkOnmlKJyvf4QPs582xDmk+gId2jyQC/LbA0veOYqVrrWEGIQkax0Kr
	oIDLHAb1acEzd6O1pRWtrD0qGCgKZWnzQ2oLagvvKpMflHmaltBegtBeyVtVLfCn
	T5JhAjx1giPzLQI4ZhmDT4xdPiSqRYrErxl2ZRwwiCI5FzFwx6XjKuzPt9pfsQRT
	yCixFsDmmwt1LsiiP08XaHY7tnDPLsres0H0PVw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:sDyZJ2ZP52OH2lGL+ZORXYJQXD3KJQ8bGTP+tqkrbik=:Ju1vflELIRRJ92y2MO5eWjldJ+5PK5v6WbnWPwJyCu0=;
X-ME-Sender: <xms:xocia06-htd6JZxdunVOEjouIz2IyQ5z3B0c5f26bsp0iY8Y-_Cxbw>
    <xme:xocia9USE5lV4hsEwW_ZtsggUC5bmKLQucp02gfc5a5yWZp096qisjapR-eTWdTUD
    _arQhO55blaAWtcohG7vCkqJUW-XqL3wmKmOphK3b6E6-fXbWLzuF41>
X-ME-Received: <xmr:xociaw1r5JbJgumwbs8c8vtkhIXtdzs7mvOwxfYMS-rTwBq_wVeGIFH8ObHLN31ni7yrdYRxlyZDZftPaNXjxUv5hJl8>
X-ME-Proxy-Cause: dmFkZTEbEUu4p5Ms63mDINh+48r/D89yPAYwptVEaKmHTS1XNXqL86lgIKQ9z+mQKw2YMc
    XLfqRDWsDMuq0ilGDN2PxbG9diUGRurCeZa7piR0N6WCD8RYsb7aU/cZrNK6H1OpqwxCew
    KzYcK0DVFwS2ZWLNroOnFwpS6GALC5/0uFZ0Ll5Y1AWZ9BTcgtO4AEvj09rpt9OTtWaelz
    INpRmuClT4OYADO2/TE0hkwg5eiIrUxyIyeY/KcUn+0itAMN/Qjxet/9CS1/j0Nk39EAZZ
    jdupZJYwjkAKgyfUqvLFqmDNkPFJAhF7tp4EEm/DAV5S9aG4pdKc//iNuW34o7z5B2SZHM
    y2upmvyXxU6pvvk47WCxw9GmMQySPeQuyQRX4n+IaLcQFjuCUSjmkur8Hv3XatLo5dPZSK
    5kTydqefjppiwaaa67X8wknwOKIt/bPQQzfidSrFFZuc7ONaMr7v12YSBA/JVPOXMShV0A
    BbMDKzQvzgDqPwgIikKh6boIpybWuf0MP+KujO84nfxDlczhyhi66Jc865i906JbU1yqp4
    8cAewHqPrYPGiwozs+5IKjT1VZ1vCJlHWiemITb7MGhq5CcSN9IvkOTTHBrD7X72+V0v2H
    aSwxIFW2iW4M8bPsiKzLPe2PlzYCsx6ADahwlC1w1cMheruDY3GseCU+wLUg
X-ME-Proxy: <xmx:xociay3GNVY3WWJq0NVCyajtKpNQBI-L9QJGovNbpFRCXB7GZKWbIQ>
    <xmx:xocia79KzyZZVkmNMcT7RmBcK9gKSyT2BxQTd4Cf8iE7y9LYykfpfw>
    <xmx:xocia33uD1gponD6kS1Jcp7nVoS5RAqi4iz5KcX-UHTWGyYCoH9pvA>
    <xmx:xociaw_jG34gp3woCwSRz7C8urHsEAg9Umaar3u3u0VhvOd3g65kXg>
    <xmx:xocia__765nAj-7-aWcD7kzBxZ9lAfqrjZ-_HaPT73O8YPbRCIt2yUx0>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 07:44:53 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 12:44:52 +0000
Message-Id: <DNM60OCOTL6T.PCOQ41FJ1P9A@pbarker.dev>
To: "Eli Gavril" <eli.gavril@gmail.com>,
 <openembedded-core@lists.openembedded.org>
Cc: <thejas.raj@windriver.com>
Subject: Re: [PATCH] ppp: Build without OpenSSL by default
From: "Paul Barker" <paul@pbarker.dev>
X-Mailer: aerc 0.22.0
References: <20261206122351.491519-1-eli.gavril@gmail.com>
In-Reply-To: <20261206122351.491519-1-eli.gavril@gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:44:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253099

On Sun Dec 6, 2026 at 12:23 PM GMT, Eli Gavril wrote:
> Since openssl stopped building its legacy provider by default, pppd
> built with OpenSSL exits at startup because it cannot load the provider.
>
> Build ppp without OpenSSL by default. This disables only EAP-TLS and
> PEAP; to keep them, enable ppp's openssl PACKAGECONFIG and openssl's
> legacy PACKAGECONFIG.
>
> [YOCTO #16538]
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
> ---
>  meta/recipes-connectivity/ppp/ppp_2.5.5.bb | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/meta/recipes-connectivity/ppp/ppp_2.5.5.bb b/meta/recipes-co=
nnectivity/ppp/ppp_2.5.5.bb
> index 4a21b94907..2e42dd742b 100644
> --- a/meta/recipes-connectivity/ppp/ppp_2.5.5.bb
> +++ b/meta/recipes-connectivity/ppp/ppp_2.5.5.bb
> @@ -29,9 +29,9 @@ SRC_URI[sha256sum] =3D "0ebbcfef906d16cfbb9cbdd19c0d92a=
a3df2fd8fdd29731f614c58d16a
> =20
>  inherit autotools pkgconfig systemd
> =20
> -PACKAGECONFIG =3D "${@bb.utils.filter('DISTRO_FEATURES', 'pam', d)} open=
ssl"
> +PACKAGECONFIG =3D "${@bb.utils.filter('DISTRO_FEATURES', 'pam', d)}"
>  PACKAGECONFIG[pam] =3D "--with-pam=3Dyes,--with-pam=3Dno,libpam"
> -PACKAGECONFIG[openssl] =3D "--with-openssl=3Dyes,--with-openssl=3Dno,ope=
nssl"
> +PACKAGECONFIG[openssl] =3D "--with-openssl=3Dyes,--with-openssl=3Dno --d=
isable-eaptls --disable-peap,openssl"

Hi,

The above change enables the legacy protocols whenever openssl is
enabled. Instead, I think we need a separate PACKAGECONFIG for the
legacy protocols.

We could also add a sanity check to ensure that the relevant protocols
were actually enabled in the openssl build if ppp is configured to use
them.

Best regards,

--=20
Paul Barker

