Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8730.1797421272508194660
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 03:41:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=hUcq01GG;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=jAuBLurj;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.158, mailfrom: paul@pbarker.dev)
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C4B4B7A012D
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:41:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 06:41:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797421271;
	 x=1797507671; bh=2VeJ++6ASgfo5IoFeM0hYNE5+4TawUfpP8zI4b/EoiI=; b=
	hUcq01GG435JRoA62o+7XiIX3VDk9AuZp2LmvTMoj4P16+a/QXLD0swYzOb5NA7a
	7m4rhUjhZ9u4Qrl8glMgchXhMe5IGB8slXtIjthUAnhjDMTbnqzgp4A24Qi1Le9V
	XSw+qw6FFdZQxQ0Q9+ndYDA2mj+wcRhlx6INs/Zgg1uKBDTDNL5No0lAXNKAmO28
	SEsQGiYJSKSi9veN5bN6KgAJPGo1lvNeDkjCPqI2KH+xXoXJD+6D2/9FLFk+Saq8
	cH/CSpkolQ+zOltz/PSpH+FSUH7DvQrKnJezhjk3Kp4eoIjeCv1BxZyS7DI8LI+u
	WyRGV2qbPhs+nN++HvEgew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797421271; x=1797507671; bh=2
	VeJ++6ASgfo5IoFeM0hYNE5+4TawUfpP8zI4b/EoiI=; b=jAuBLurjU9CyvaAmL
	HscFVEE6ZOdEXM3tDl9pHNLIOFt8xA7T1oeP1/JPeWpqclaKf/mxGFM6DzOYFgEi
	ExVMqVybHXfJw5HgIHEvCUt6GWkHfJbA0YCyMZ7sX0FrnyMxZwIgEgyJS//rX+xl
	D6zVAY7Rv7HIuweNsto8FvutuNe0Fz0Qw22BY4b1G4qQGVAqZkNtm62z5FiA25Rh
	gambH9lwLIW+9snBs8y3nRQYhGffKXnI2iGnTkQFnuhiQPSEnvZbO0bbrWec3sMJ
	RnQ4TMYmgdRnjRbrsuE1mPHcrCwI1ZlR5u1wURvk2WQZEhmTpedHOR8dr8TPPV7U
	hfZvg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797421271; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:gY9G4PI7yTBSTfWllO/emluP96tfSs820BVzE14qvlA+44r
	YPJJ2MAS60XbIOhWQ+oSFEldf272pXaSCr8zl9BzMbZSxxQeUedLfU/0JJJBeXmh
	n7zfkHcXRbjCBYxocifJ6kOftTGKEZMxr6TdV9ld3UDTCN7so9BYXStNPYhZCLJB
	c3ilNLFABHStQswyVBVSDKG4TV7aP6Gsexvje1NDpufORa/sXjriB3KyHMQNZH6e
	pDF+hmnd48POpxJGdcBUa54QD22YDMrZc+YfOO3/VpQyElra7x93FyEuETFl2TwM
	92gHB4AmYTGIvWUC3joUG/vP04EV8/6A5vd5T6A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wgvPqBWl9FkoNNO0DsLNJDZg87q6PJfyjRw212PrmVI=:2VeJ++6ASgfo5IoFeM0hYNE5+4TawUfpP8zI4b/EoiI=;
X-ME-Sender: <xms:13gia1xapUtnuh1PGk9hNkHdH1V8ZjyiKvA2QZ-e3N184DMAt-StXg>
    <xme:13gia7TA-bGXEpEXPHL9f5xph0g6oaX4GItuMkH_T9R62ssPpySRI9fkiyj-XUL_I
    cgWDcaP_cobGosykz3dWAz9W6U8ec5eYVWWHabU8QBYAi65dC6Wjjqw>
X-ME-Received: <xmr:13gia8-6sRwYRSxhgGtK_-abHX_JPkIY7Rk0Sy_ai_gabBGfgmpx65F7QXbuCX3ucZ3bXuqhP58UTjEdwE0HqJOmkDiR>
X-ME-Proxy-Cause: dmFkZTF+iof5eIaotYcJK7kN55ho+pJP65VR8vtAQGkNtjN34GuqAuxVYKq6KVpx7B0iwl
    TuzZAdDL5xSB3XT8xG4j1Lnp9Yq6FVlMmzbhBU9NMLBF9XznRmAwJrXsutideaU5dYUVea
    c4v4hqtfdBEePgYqxwMRNTocOWfOGMwjWGYxaySqES13cA+2HrRjcj0UmdfYQP8m9xcvGs
    2NPxe8r2sTL6MiaPz78cdlOMHuJXTvJM4oi+FrT8bj5uB0DKBh5j8+50D8l/gj0Of3M1bv
    +a0c5Q7v6V10KHQjfTf7GBvZls9re3xX1HchAONFqnZYoanPoZ3bzAMJOLavSsY9Rkpbky
    fmcVDTjwFbFBKc3oHkbg5gFPcSk2cLWRI/T5qBGonDKIfUOhq3v1N2aUax0dE3T3jnfds9
    mFujtjbxlfwILsqq5Y1YpGfV+hM1mLxB8nl0Vq1cso04GKhuZxYR83e4ISASj4I7M3DqyP
    dprX/J7ZWGwgjsDvQ4QpYYbhBrSqKa77awh79ljhtq6AnOsOUpqQUXz6pTvrfQEACAR5+h
    z11MVX19kVFrevB21T2WG4wyJgOcRMV/K+anmq7yyyJs/cECPgNbUJ9xP9q0R/5F7X9OsS
    /L8wcfdn/6+q6CSjm0/nG7s85yR9neOa3LDdKL7n9EYWC4U+fiIfhG55ELwA
X-ME-Proxy: <xmx:13giayrNMMYGQfgpTjwrZoQIFmqGU_GPOdYUJqMJqGVO5G8DNw_Vdw>
    <xmx:13gia5mUmbMhzEEvB2-hGMBo_rFL1GRA4guHBNYWb46BCZTtGnQl7w>
    <xmx:13gia5KmibxqRZQ6qKor_X-VihZOvqX9VDRV25N31AAtXLOnh6PzxA>
    <xmx:13gia-zKb_hlxOWS9d0KILhXokeXnmiJl_xQClTa3TTD685VVrlP8Q>
    <xmx:13gia2Udu-xU9qIlw8EywfOnqLoWbQYofgCGsvmKNRKEi9lKiJQz-Fd6>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 06:41:10 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:41:09 +0000
Message-Id: <DNM4NVX4RVAJ.2EXRDSQIDTYMX@pbarker.dev>
Subject: Re: [PATCH RFC 1/2] gpt-guid.conf: Add GPT GUIDs defined by vendors
From: "Paul Barker" <paul@pbarker.dev>
To: "Walter Werner Schneider" <contact@schnwalter.eu>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
 <20261214-gpt-part-guid-list-v1-1-1bb4c1380434@schnwalter.eu>
In-Reply-To: <20261214-gpt-part-guid-list-v1-1-1bb4c1380434@schnwalter.eu>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 11:41:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253087

On Mon Dec 14, 2026 at 11:43 AM GMT, Walter Werner Schneider wrote:
> Added a list of GPT partition type GUIDs defined by the GPT
> specification or by vendors.
>
> Disk-management tools use these to discover and configure
> partitions or to suggest or limit available actions that can
> be performed on them.
>
> Signed-off-by: Walter Werner Schneider <contact@schnwalter.eu>

Hi Walter,

I think we need some example of how these new constants are intended to
be used.

Best regards,

--=20
Paul Barker

