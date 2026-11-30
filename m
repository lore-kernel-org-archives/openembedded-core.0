Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.41043.1796068366491588537
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 11:52:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=d1fDVLAJ;
 dkim=pass header.i=@messagingengine.com header.s=fm3 header.b=XWfFpnML;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.159, mailfrom: paul@pbarker.dev)
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8C316140045E
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 14:52:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 30 Nov 2026 14:52:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796068365;
	 x=1796154765; bh=gH5ynyLn0cCXgLqLMda/xNNIMPCoAEkMzrpvFsXRVK4=; b=
	d1fDVLAJxOxzIhN8xSEahmyXDw22fhlWddvVX58KB5wvJOtjrY4eU2fOOWf2ramc
	Dt3GREOy35bh40d0uxqz8zUU0xAPAeU26GYPrd2OaeW8sRyFpe8Iz3aKNdY9mqIe
	Dh/hB4j+J54v9ia+ocoapKcSOX3YEKASgKxviTIU3XklgSCy/C6Sl3v1m4Waxzht
	R8IXWZVbtjg5m0f+cv3D6vKMzF9Jr5VFNgibTnNJFZWhhhaOTCmDWz7oio4Vnpcp
	VW87ZFAe59N31Q3fFxZHjbDysV6EIXNWepRLHzvIZb9SRtAqY9vQQ4NWpp19mA9F
	am1Qijv8SE3uwxCs99NPZg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796068365; x=1796154765; bh=g
	H5ynyLn0cCXgLqLMda/xNNIMPCoAEkMzrpvFsXRVK4=; b=XWfFpnMLm6/SvHDm7
	AMMdRW7iLSL55FvmURTC1xKA6kwnN4qx5x/aDhykr2j6GT++zcGKjpiMF0oW+6Sr
	+noU1JhMvLd0zEKWi8ZColqU/lwHT4g3ae+7X6flx2vHYSiyxip0+LWmXQvw2A0q
	aEwJfnGkQGfu28YzzHf1YZM2L7ExmADLbdHPtUq487P556MIteTWMH4dXYR5wIhC
	sfviNdtwtbpY5jyLzkeBhVJSNmARrmFwiqxjCtHAi7azpzVZzhcB4GT7Fq3xIeyD
	NwmBRi7/RU4cheQ4iROmn8JoPU8GWanhDjDT99IfpUlRHUfkb07j8+q0/4oIGPrI
	W/WBw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796068365; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:AHSUq8cCtSTJmMd9KZLhM01vL983ZHkO1RiKeR2wxbHIoQj
	qaS7DDEPTY0RiSgZPngdR4cI5t5i04DXHkdlNsx6sHUs9HLeKuFZSFMyw1hQX6sH
	55b4ABKTbWU7UIMal+QkNixrPxeGGq09ZKo0fsCRfmqhpwBPfAZb0y0aTKNOWxCw
	KPlNYUKWGwnN3A8Loh5jyKqwZ8ksjbjM4hSUpDiwH6+yp8XVzGZ7Nm/IakoroQaE
	51TOHNFOV63+AiLo6bDyvDZRAHUBBgbTvPJ7hx5nmv+6yFRb3dyK+1k2mSB8K8uh
	g8FN1A196AyQ9EBkMuVzzwNWo+ZRGxe1cRdJ7Ww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CVGQjMlX6TkBBY/2OhMLxPnkfBRzYYZZ0vmn2XriOuI=:Tr7vE0FZ9SRCgTBpUoCUdMPXXWO1LSpNnFiSOI9edak=;
X-ME-Sender: <xms:DdQNayQkgae9_xz7eoj8HZT2cEjMorPqI9P1cFUo-oWD1m9swN32Gw>
    <xme:DdQNa9xaOLqggYwXQdD841tv_F9z-_knCwbXvOXagRCi8GM_hcHwpKLwSUydzOL15
    zbQl8Y4gE7I6UJGYcFHPJw1tLCBlTlwxJZS-mBhGzPhSpvN8j3bUYE>
X-ME-Received: <xmr:DdQNa9dNuapq_h4vsY-C5gNms4MTn7B-7LQ9gukYQFs7iFfoqc88E3q8F9fPJwuHAcEvmQTcOtiHEcWrjGEKWaRiE0r0>
X-ME-Proxy-Cause: dmFkZTEMHpJlQsvHbRgG5wSn1ZvqPKv4J8qj1AlktcbaXiA4aBI+YDYP9/pYBRaVVXECt+
    wONM9RcpSPMuDODSPeqFcqSQ+TxOoP7tgqXKSU1M0umxkcwzrjiQNiPN3rmFJOUjd2uM7W
    lBPZZTnTtNUhwNdXycTc9VxIyQGmYB6Ewrj+aISgWlBRhlse9H9JXOIWD23ffa8ZhWqxUY
    HJAkSCDawZNoiEmrMp1I+l2LDSSyycT+u62X1yPVdqVgo2cEPhgIi/4+pcubpn6u9O+R8x
    Ns13q6iiezXrzNhIPzMrB/YvHjTn3/+j/3GHd04ClI1+RABk1UdPzkeyR4I8AoIgM8pfZ1
    G0u0wMygzdNVnDcLa8ydj19ZGB0pGUPqiGke+Hvj9eZK5+p/Q2wTIfJrLtHmpR9IjXOBVj
    1N7WnIou9RIvV/jNUJBIY4VZu0bn1KzPJVLxZqaPsl3KHTjmGDlOsYCp8ZnPZX9cBHQaeT
    VDEcO2puxyNhUp5lhn1NbOE/Iya9fdSRvAoW7+HTDCdJf8E56sBFXUPPCZR1i02fgcUf7Q
    VVnE1TnSZnXM0gdA20E20KIFk+dvsCD3xcV+ButWigvMyglJk1+DL58o2fAtZEE9PX3yWi
    7AyzVS1PHr3sT3aP0WMFtqTvgNevveYUhnBhnFCoJkrmIdG3XJAGyjaiUHsA
X-ME-Proxy: <xmx:DdQNa5KX44gxZ2tNdFtgvLndi2ZTcUriRs7iMYTPPdGgY640muZCWA>
    <xmx:DdQNa-EycwPfpxdmvUNuJvK_iYrJaeG3rk7QPPRFzY6lx-sl5y5TKw>
    <xmx:DdQNazq7xpomYd34SKXyj-7rFkTcJKbdNFFKQDUD8tR-FNKzfLzW3Q>
    <xmx:DdQNa3SG4DMzLE9eScqmFWGzFq9TbbGn3b4nISsmqLOzj9x7oGzIYw>
    <xmx:DdQNa1oUjwItz17IQOyTpW7odS0Upc5tZKRa7LMqlgQThQzdYmB3z5Cx>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 14:52:44 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 19:52:43 +0000
Message-Id: <DN8T3JJJSXVX.3EKBZ1IP73Q6L@pbarker.dev>
Subject: Re: [PATCH] wpa-supplicant: set status for CVE-2026-137307
From: "Paul Barker" <paul@pbarker.dev>
To: "Peter Marko" <peter.marko@siemens.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261127213111.693625-1-peter.marko@siemens.com>
In-Reply-To: <20261127213111.693625-1-peter.marko@siemens.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 19:52:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251642

On Fri Nov 27, 2026 at 9:31 PM GMT, Peter Marko wrote:
> From: Peter Marko <peter.marko@siemens.com>
>
> The CVE description says:
> wpa_supplicant 2.7 through 2.12 with the wolfSSL backend ...
>
> So ignore the CVE unless somone would use wolfssl backend.
>
> Signed-off-by: Peter Marko <peter.marko@siemens.com>
> ---
>  meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12=
.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
> index 516699df46d..73a3c5312fd 100644
> --- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
> +++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
> @@ -31,6 +31,7 @@ PACKAGECONFIG[mbo] =3D ",,"
>  CVE_PRODUCT =3D "wpa_supplicant"
> =20
>  CVE_STATUS[CVE-2024-5290] =3D "not-applicable-platform: this only affect=
s Ubuntu and other platforms patching wpa-supplicant"
> +CVE_STATUS[CVE-2026-137307] =3D "${@bb.utils.contains('DEPENDS', 'wolfss=
l', 'unpatched', 'not-applicable-config: applicable only with wolfssl backe=
nd', d)}"

Hi Peter,

The wpa-supplicant recipe doesn't have any way to enable building
against wolfssl, either in OE-core or in meta-networking (where the
wolfssl recipes lives). We would also typically make CVE_STATUS
conditional on PACKAGECONFIG rather than on DEPENDS. So, I'm concerned
that we can't test this and it may not work as expected.

Should we unconditionally set the status to "not-applicable-config"?

Best regards,

--=20
Paul Barker

