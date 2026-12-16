Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8739.1797421837564592783
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 03:50:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=k08W3R6P;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=b/V2tcCy;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.147, mailfrom: paul@pbarker.dev)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id DA25B1D0014E
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:50:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 06:50:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797421836;
	 x=1797508236; bh=t2fuGlryDpcP3Dt4NJR+6uYLUAlBo7Q7shCUS/lFqJQ=; b=
	k08W3R6Pc4UgRoSOd2hn3jJ/YW/c8BpeyXvv0o32kQ5oBW0LbALumE3Vs/wET3d/
	I7H1gXnFWP5i6sDNxITM7a1rqzF6nCgMaR/DD21c5nigznrqexHoZ1uLrrHNjkGk
	mOdeWpkgnsjdYSrUkhQ9ThUBMw3etQKdeF63nPE7swv5+nwJwKXMb5Mcwueqm5xQ
	9SM6W+ZHjvq5KwY5sg2Obo8WJ+nwEtucwHmEIRN1nBpHNsVmlTo7rZhfPOi8jw7Z
	SYcbFf4gSvm4cXoQf5kloSNYQ5G9+u70UFgtfic+0dgYQor8qhdhUX1RftLZ/8rH
	tcFzMBt4SgzPRG/25Xq4yA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797421836; x=1797508236; bh=t
	2fuGlryDpcP3Dt4NJR+6uYLUAlBo7Q7shCUS/lFqJQ=; b=b/V2tcCyfqQQUcndl
	vNwEMtWMWsTTHLIUQMCVJL0cTQATevQO9Oia8BliQm1mWNsdaSlee0sNGeCjRDm7
	lHql7NLXnuN2d+2XqphCKSKuo6M0jWy7qQXVEc4z0JbKNBcJWOj8b1WhIZ5xbYcW
	4M6CtX8mT74d7YKSh9nqLYFOTjv5WVIr4Rw14i7AcMJ+E8sREDCCtN1A8YU/sbrP
	2R/gxydNZtLGeBBRexV6jDFaGBS8ymd2Vzcodgv3SV77YQvUfoTpWmNNOxH8htuR
	Lg6rN3Jz07EWZwH/NILAmw5yDx7RVHPA6h1keB9J6KjX4CWDsuiv9Ejsv8fD92O7
	Nz+/w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797421836; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:cDA3WdizlJutZ6mB0MpYpC16oq72mILAUYmB9jbRxJJQELF
	Ul74fCn2RsABd1mP8ey3QlJVRHZPzl3jC0dptMcMmIFbOylRuUgzXDUfF1AU7J0u
	OjuO8axpq70XfBv4Vom9wVS0TmrNgF/RGRGwoREjAmlwwH5rUv1cs4rvCqS7KllD
	MiCfXucdEqc08c6XBWm/LheFffmIhl1ShPJxPmWNLh6DOETLICL8lm/3wL90+m21
	DVkjv3cAD6+LkkzwHx2TgJpV9XDcvDLwoEzlaWjwxPHUa944ahTNTzg0o9xQ/tfY
	MuAIgohBFqfUQGqdNw+TvzEqPrVBJZQZPs5QLcQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4PtkCU9fHM8x/fvU33cucxJJuI6h57YfTyoxQzXgWbk=:t2fuGlryDpcP3Dt4NJR+6uYLUAlBo7Q7shCUS/lFqJQ=;
X-ME-Sender: <xms:C3sia33rirk2uQoOM8MQXXYujL6T7uQRtb3aqYx-Fe6j2UAcQGSRUg>
    <xme:C3sia_Dr8FBbnnTKwjWwcr3Ku5sJd7OYM1ul2P6SO6sHYIVtnlIfkv4Y2uWVS0Eun
    -uWY1TxvRVSwNBGxr43qngTN0X0ugMbkgMf3nDN9DturGl_ZHLjt9E>
X-ME-Received: <xmr:C3siazddB-Jo9Q3yWZbXWyvrgYgi19bBa5HA7rXpLCZhhhYdA6onnn_TGmaX5ayTHLKIvM_A0K0Zo4xWaYsN7ExVMq78>
X-ME-Proxy-Cause: dmFkZTGhKcZvuMYsFH4chI/dlTPE9Ga1b3uO56N8+5DfKzPQZVBZkM1jRDq6p9Kqh5KN3+
    fZImseoe7aApuTtwrZp1M6/QSla/AT74AtbSRYr2ACgMuNdTGMkijzbSzu/25x8NRM3RdF
    4ZOcMowu3e063auKxPFQDH1ildKumXVZOekNIhznMC9OheLIlsSUEqrV6DTzrxPcJjRFKa
    kKnuPF6NcSA29mnoO3E7oxz9e/XLJlzMIfEY2oXKLP8XIfhc1if/v5WJU18XL6s8OmO8gE
    M02RNvJig+ufvIYGuSBHNXS6rR+zU3Pvmjek1n2Fj+Z0btwQNciznBrDLUIG+3U6IoFYkA
    YeYwbj/FFork6aK4kiD6SCscTPm8ws91KSKoeptKuWF6sbP1G98M3R+eyI4s0ucMfGVxQb
    5Drq6Srk4lqFt94B0HM97CMgN41a187NoaibEa4Gd81fzfYUGLQgSwsPrTqVuqvf1WB1Q1
    MFA/dAQEn5rTEUq4VpPQiU1NaVhAoezVzAGXnLLVdy1lSOqp4K4TPO7m8T7q43At+vVTcp
    U6QXLSBsc9zdWEVw2YaJBMRYlk6iF3Y42z+5ohP8WBSFGyhvGiY/b+Sz1O7kh7YNkKhBJd
    uvTO1hI9Jk4ytnQQ1bqRrd/Gmz2P26ods7jsNcDSySdcG69IuNSmeeO3jvbw
X-ME-Proxy: <xmx:C3sia85bB3PZDmtqbNevDTa5WAQY3hlj6JGC4NcqYmrCJS_i0obf5A>
    <xmx:C3sia2WFSCVtyZi0KYGgIjQN6mixnbF_1ibtwcaQYkOn6keoJX__tQ>
    <xmx:C3sia775wnrk43pVTympFOGHaxcXx3_rmHiQz1WjXXSwW8mb3jxlJw>
    <xmx:C3siaxrZAtclwB7dwZD_koyj7BWL0baJ_FZiItmEWWRM4xPIUlQfrQ>
    <xmx:DHsia0annbWSopUssnqKyz-kaPacyWQkVPR_u0ux5eG29GCkdd-T8wrE>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 06:50:35 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:50:34 +0000
Message-Id: <DNM4V3HDAJEN.39GSMI94THEMH@pbarker.dev>
From: "Paul Barker" <paul@pbarker.dev>
To: "Ghosh, Debal" <debal.ghosh@intel.com>,
 "qa-build-notification@lists.yoctoproject.org"
 <qa-build-notification@lists.yoctoproject.org>, "Yocto-mailing-list"
 <yocto@lists.yoctoproject.org>, "OE-Core ML"
 <openembedded-core@lists.openembedded.org>, "Pokybuild User"
 <pokybuild@yoctoproject.org>
Subject: Re: [qa-build-notification] QA notification for completed
 autobuilder build (yocto-6.2_M1.rc1)
X-Mailer: aerc 0.22.0
References: <010101a25764cf6b-47c6f805-4232-49c0-bad7-0cfe5e03c0c9-000000@us-west-2.amazonses.com> <25155afb569da55ab1307fcaa25ed83a057e6788.camel@linuxfoundation.org> <DS4PR11MB3523034BA7AB196684672257CAF4502@DS4PR11MB352303.namprd11.prod.outlook.com> <DS4PR11MB352303CB78E9C5469987C2D20FF45E2@DS4PR11MB352303.namprd11.prod.outlook.com>
In-Reply-To: <DS4PR11MB352303CB78E9C5469987C2D20FF45E2@DS4PR11MB352303.namprd11.prod.outlook.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 11:50:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253089

On Wed Dec 16, 2026 at 9:59 AM GMT, Debal Ghosh wrote:
> Hi All,
>
> QA for yocto-6.2_M1.rc1 is completed. This is the full report for this re=
lease:=20
> https://git.yoctoproject.org/yocto-testresults-contrib/tree/?h=3Dintel-yo=
cto-testresults
>
> =3D=3D=3D=3D=3D=3D=3D Summary =3D=3D=3D=3D=3D=3D=3D=3D
> No high milestone defects.
>
> No new issue found.

Hi Debal Ghosh,

Many thanks for the quick turnaround on this!

Best regards,

--=20
Paul Barker

