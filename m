Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33290.1796209469619427507
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 03:04:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=DfacfITv;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2D2012024B9;
	Wed, 02 Dec 2026 12:04:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796209467;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+M9WGQ2or2cfijiOCXACxRr1irwrDrHv/688ZYJaGys=;
	b=DfacfITvvNzS/tyo9RvWOEsZa+cg1pstIAw3JnFzPdxb9VHH+4rTvorHgw4mBtK27OqAbH
	PFam4MftS9HRlMweMQ0VZo7kcN1xR1fRHfLXJflk1wCHtxnoppBmQXXu3HGpmGmEEDpwj0
	azx5O80tw03lff01bO9FK4V62j6kec+5NCCOyk3hdgTnVjvCSB9XHm1p0C159Jhnw2vlQ+
	PzT1X8NL1YJO+Y+6ceW96XU48wgfeME5+XjW5zK4scHTWmk65y/HFNMS0jIuUOwbqiWkXj
	KA0d8jubjrMctX2DHpnG2PMghPVE3HsgPICBM7iFWS2YrnNHW8GxNca2hqfzdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796209467;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+M9WGQ2or2cfijiOCXACxRr1irwrDrHv/688ZYJaGys=;
	b=bHz2oM+VgVuDs+p9RgEf03dx/qSE3eGqj8XTS7K7sFNGnxROu2ZZtnkohzab+tXgFItr4p
	Quecy8JBlLwIhXvxR8/zC2Oz9u+/2WweRNkX7byFNNCpJCqX2c3k1S9MWjqB/SWGcITkMQ
	sPZ9Mzq/8ZpWvFcaUySVSVi5YVIFc9QU+vtGXRcZ1/MX2p8NypcWY8B7A2kwqOQ03TGCwy
	fSP4gO6zxOn8tVM/cpvGa1i5HHDrflViNI8DX3+z4hTVWILU8op/y62cwb5aJTN1WE1vth
	efq95jab/c/I+pWi6JT5zPsL+O2LISIGz/hNFA+0acvj6CvJCwzeUXkARfHDkQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796209467; a=rsa-sha256;
	cv=none;
	b=ZN9+WbsMTAiYHFMeouQIOMlnRX5162p3Fv16mOvgiEOUpjitZRN4CZOgYFan7ahcEmeVZ1
	kgh98mCJJe7jKyfrKFcbxskCcGAHhAD3AjUUkf6hAlk7KDy7gsn5NGYTZ9pRiZxqMSuAHs
	M7ibk7in2dlh1sKiQzPgkDytKRpIBJEZ5m117/SOa9lWc3CL2VZNvsP3MUbvGrVtNE/aW7
	Or9G+hZ/qtcFxQww60fK/+ghCOctepC77PosT00H9pi/yuvTQ/AYBhg49jfEWaI2zgWeF3
	2GTx+KT1x9TdOdP38NN3gPRR41on0fG+9Kzf5FLy8kqUHz7KwYTzeXz+shKsvQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 1143E1BF691; Wed, 02 Dec 2026 12:04:27 +0100 (CET)
Date: Wed, 2 Dec 2026 12:04:26 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Paul Barker <paul@pbarker.dev>
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	yocto@pengutronix.de, antoine.lubineau@tld-robotics.com
Subject: Re: [OE-core] [PATCH v4 3/3] classes/cargo-update-recipe-crates:
 support multiple Cargo.lock search directories
Message-ID: <yppxmjjh2y2ik6negolce7v2gf6nurt6v4pqppv4rfh64mea6w@4otrv6c7lwfg>
References: <20261130-mfe-multi-cargo-lock-files-v4-0-a3ebce5cc283@pengutronix.de>
 <20261130-mfe-multi-cargo-lock-files-v4-3-a3ebce5cc283@pengutronix.de>
 <DN8V1YTLDUAY.175K5IM80O2V3@pbarker.dev>
 <18ED17AB19C3015E.2226965@lists.openembedded.org>
 <nbgugqz5bhez2t4qf2udqfiobe6i632r5wcvgwntoqshy73fz7@t27zyzpjxuxg>
 <DNA62HRJIUZY.GGJZCI0MWYCQ@pbarker.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNA62HRJIUZY.GGJZCI0MWYCQ@pbarker.dev>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:04:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251815

On 26-12-02 10:15, Paul Barker wrote:
> On Tue Dec 1, 2026 at 4:25 PM GMT, Marco Felsch wrote:

[...]

> > Sorry for pushing so fast, but I wanted to get this done because other
> > recipes rely on this mechanism for possible static builds.
> 
> No problem, v5 looks good to me.

:-)

FYI: This cargo change and 

 https://lore.kernel.org/all/20261130-mfe-rust-static-glibc-v1-1-5c24d978d5ef@pengutronix.de/

is used for our optimized static builds.

Regards,
  Marco

> 
> Best regards,
> 
> -- 
> Paul Barker
> 
