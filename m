Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20199.1796907780027218891
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 05:03:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=A8iUUaae;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=sILgmb9r;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.146, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 16CEEEC011D
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:02:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 08:02:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796907779;
	 x=1796994179; bh=RUES9CWC1NhNM+Pa3l08OkCrBtwurpF3U41cqPJBrQg=; b=
	A8iUUaaeWeyUroh99mxD1MFvUKUic/avEERZ/0BQPkU0d2EW68e9C431x9iWicdW
	Ky8pQPSJlLT7xQlyTt9oXVcQDLGcJ96PZJMV6vd8xxT/8I+1mV2NY3ziKSgfHycO
	Jb2usubv1pAHIvh3lmjbZgnp0Ymo/JpnZGslg7iY0LX+xS0rjc24b+0zPnlJ76BP
	S3G82Q3VtAnE2OnSS8d1xSuW+DQG8CW2sH3cWB3+VSTppTkGQEQK1VqF+xdNvaBV
	yZd6RuMSuaxvhcW1krqzJQ5zq3yQkK/m3DwA+BY4BHlHD3mHz4tsn+Hl8CDl9XzW
	tyTb4uBIWu0+Wdyr7U1FaA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796907779; x=
	1796994179; bh=RUES9CWC1NhNM+Pa3l08OkCrBtwurpF3U41cqPJBrQg=; b=s
	ILgmb9ry4Lqm888IGEUDaW2FbEjXjazFmK5YSo/XyS9tk1zW24vt4XGkSRGwpcql
	owxim53AWySKrFRH5be7EyHgonw9YAkfnYcUiDQ7y9ipAWRIEJuSuF9HAfyMo8lJ
	BC5AN7TOxfQCbp+K3CYzfJwwLohi55WIP/JCbyq9oCeq0huTgVYLjhpAldBDPel6
	QMOkCvkEyAN5G9IzbNzn2ngUZuQQVHfw/Kb8SDFg2TYp9CAq4FCCCfFwT3ZlH7gF
	9jnIsh3A5DzKpHXc3aRhaDhxZd7sWEFZ6bm9Bqr1mAbGLbpgDqXtW0qpKeZxNy1J
	h5Ik3aJU5VXIIej1eWM1g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796907779; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:mWtkIaoAk6DfS9hQb8tLlspeXnuS1+MAiAzMgHEbIZB0dGL
	NYpCqo/VtFI3/cHJ1GW0S2k2ZewgU9+pjKUyiyQ83s0mqqrflyBGaX0U0f/EcKq6
	lNNFS7pzgX8th1ybzq8vLSYhq/v1uqzUP43ieErP7yDGPIogL2uQTS0XzSwntW+t
	l8akZW2eWldiy4EJPP0mHOPaKvrrzCZZDdvXJutLTgrT+zhxL67rjmHVRkmCG7zt
	xreT72xDqIOjLIcPYlG821wPi9hkrsMlZG7ENkWd8CllgXm92J6/MFPUR0vJVa9S
	RNvSljYGjaqvd8GmWdEeiu+UnT3cwTMrlDf4YDQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:oWGsNIwEqA49NucwucPUfE9rrPCL7AtbWLWQ+jiBTBQ=:RUES9CWC1NhNM+Pa3l08OkCrBtwurpF3U41cqPJBrQg=;
X-ME-Sender: <xms:AqMaa_Ue2uf21xQ0VNzk718jawfvjO0rNlqALYo_KpRFKcWQs0ruhQ>
    <xme:AqMaa_BDXWE4SFOsFHAh7MSu7YxbRq9UZeC5WUrE7t2JdfhWRitKfGOXpPqDfr-9Y
    Evoik9fp47i1p5wavQWaWYSbZwkDOABQg8iEEqMrFkwRILBcxKMvIyniQ>
X-ME-Received: <xmr:AqMaa4yVfTWUXAB9Ph0gl_6IBjuTnzYH2hcYdvxaMJVMeSen-gtvtY4yDAKskMx96V06zaWTAEb9FvkPMKrAXXjY29Ts>
X-ME-Proxy-Cause: dmFkZTEBfFnwerf/OiW1B68xJ0xmI2REwXR8uTTzlXxKRw9Eyioa08vlBtfeeD98/bfTXf
    pPuJZUYt9nxA5BCkTFNOa75ObaCUiVb1kQNFhA26vVGTFFNBD1pFKuycYVswLK3kft0a4n
    VlEsiiN94TZ1IhnV0GwOKYStuHmMA0B1P2cjDxMzGYH8BQ3ESeoqQX68L2ha7povpEugiW
    Z8eK9YP7jEiJ4THagR9EDUFyx6+Dw8sI790XEDvP8DpM55l7da+oQqVf1GRPi8v9DCZEWD
    yin+Ex/Pv/DGQ+AMoNbE/rw5G0bxNGxY3ojDEaIit08aV2vTh2W8qyU2ZD18Lq2bPX6Gm4
    usBdZ3u6zFP8pKmdwcxCN+pNpSFcAVMOXx72QFxZTCf9IMPyfndY9uOM4V2T0kc2wYNFLJ
    S1g3mV8v+b5AAmysEhMSv0ZZulzi/wRqh8qL5s9T7AHyqV/RGpjXZLzN+DqlaQBdlt6yeY
    hwFjOidFJd84yZ2II3mEo/LLzQPHByO27LBG4HWmd5xbZFDrMx783/oJ2gzrPfkhon16sA
    062FPhZlyG5ORppiTEqP1A88W3EAIVJ1bwnmEt8QeH8MEXx0Stsnt5g7HcB4pF42WbnWvy
    RgXVeX9D6gHShbn7bEjSVNBR/IVQsQSpTE3DuU/MIc1PR4kSU5HfYq/p3EEw
X-ME-Proxy: <xmx:AqMaa0D4rsg1MyMoNQJ1DUrgN02PuslSh4nWxWNau61fSyAflYP5PQ>
    <xmx:AqMaa9au6moZ50qNo1GAZwatJoSVkr-TImvs2LQkcAWDZoQEAAb-qg>
    <xmx:AqMaa0g22io7ASrG7kTNLr9Is_PrTDwCrj60YGBTIDqQrVoi1xLVBA>
    <xmx:AqMaa37W4DOzEyOGBpyorTRrKxhfperURlbpfuOLi09uKEFYTtwYgg>
    <xmx:A6MaazA6XfkP3vSnLZw0U_lHgmFbjHi9qVXVqq27O8EPISmcnqonQy-q>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 08:02:58 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 13:02:56 +0000
Message-Id: <DNH2N8N3G2MD.1OBMB077L43UG@pbarker.dev>
Cc: <adrian.freihofer@siemens.com>
Subject: Re: [RFC][PATCH] uboot-sign: migrate from rsa2048 to rsa3072
From: "Paul Barker" <paul@pbarker.dev>
To: "Marta Rybczynska" <rybczynska@gmail.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261209062153.7816-1-rybczynska@gmail.com>
In-Reply-To: <20261209062153.7816-1-rybczynska@gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 13:03:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252517

On Wed Dec 9, 2026 at 6:21 AM GMT, Marta Rybczynska wrote:
> Increase the default RSA key size from 2048 to 3072 bits for FIT image si=
gning.
>
> This is not (yet) a migration to post-quantum.
>
> Background:
> Security organizations recomment moving to larger RSA sizes, for example:
> - NIST SP 800-57 Part 1 Rev. 5 beyond 2030
> - ANSSI-PG-083 v3.00 considers it already the best practice
>
> Given the lifetime of embedded devices, we should already consider the si=
tuation
> beyond 2030. This length is already supported by U-Boot without changes t=
o the FIT
> format.
>
> References:
> - NIST SP800 https://doi.org/10.6028/NIST.SP.800-57pt1r5
> - ANSSI guide https://messervices.cyber.gouv.fr/documents-guides/anssi-gu=
ide-mecanismes-crypto-3.00.pdf

Hi Marta,

I know this was an RFC patch, but we decided to merge it anyway to
improve the security margin of the default settings.

Best regards,

--=20
Paul Barker

