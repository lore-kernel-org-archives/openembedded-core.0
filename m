Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8692.1797421654271531184
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 03:47:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=ZFqTFRJN;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=GuSsdIp7;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.158, mailfrom: paul@pbarker.dev)
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 72BF17A0147
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:47:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 06:47:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797421653;
	 x=1797508053; bh=w48V/1AMssWTJUmJFyR1Bq0dNOjI6ipn7epON/ikg6w=; b=
	ZFqTFRJNU7LYinJngdmUIPshiUQOyaQWF06lIYsFTafHgLV4+izaWgr3sS3cgTfr
	KSohK4PfVWSkpijXoC7yHVU/dZlt3/iW/4lTTrQ6eBVQqepXOnF0jWJprxcITa7W
	Xocblkg071k037HyQm7J4d14g4OxxtincSzYBNTe0lYfGhjfI3BHHoV1G+YSnRgo
	SgS/hMqZcseA/TmU5cbZcc7//TFDZ5FxHbxjQXy0tEdnRYIiMU2vU17gF16hCqTt
	F/Tz5sSuHPtathDOpkQjQaBLpysucAF6Y+7qWc1xUK1k4AG/HTlFQWiFh+RuH+HB
	XMGTZeiK2nXPhx18d1dKgg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797421653; x=1797508053; bh=w
	48V/1AMssWTJUmJFyR1Bq0dNOjI6ipn7epON/ikg6w=; b=GuSsdIp7pG2mm/bKA
	DJ+kc1K5HJ8tPTuYQvuY33k+m8lJOPsdEgK+gRnfBUROcysY8vyprftHlXqhk5Ao
	g9DHIoTThYRNRekcE7DuA/bVpQZAQthGxJr0Er3CiVE11EqlVlnO48FBsdN9eYgZ
	oQ0qg0s7/1dZWvKGne6s/lKWWqhXw21is4BdkV4njc3GPC2cDLZKYW4djkcI4fgF
	yxp0ivEdqqtP2IgztBIOqQqQOaM+gX+NzZgmF/m+f4PfX4axdH/+7GqAgxCrUcFp
	Ww39wMYe+glhMip9TPAMYwGU9CGVRtBFOzlycpmJT7/W3OgYLsHj8LC+H4WJ4jRn
	wBDFw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797421653; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:AQ7n1bZ2+2ECEF5z0aw6X5qKZVKPEXxJyKggKIoNfdY1xwr
	1LjoN0TZWvOtr6vyvxifzLZWIn3tRH4abK5zhRmgca0reXc1kr8Qvr26QhNaaaNb
	JQVxrkNWRA+gmYjZwbIn3bF2rW+gRWuhPWmlIbwNOGzDqWrpr+D0SlfD+CVJJPlp
	qJdE5rf35/sKGNiD1xHJtNECBluCBd2NrS/G5MFPgTGkCKfEt6PlTMMfBaKHuz6m
	8jRPgqlxmSZeK0BXnvtT1jppUyqs9t1XPlHB9yjD7Ub4mlX/SrNS6vb5flnWiurT
	eQzwwIQvRJO7hSX3J6nT78NBpYnr7rDRkCZGhbw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m9J7V5zoKM6d81Ihm+UK1H5hO+yZJjqbgyXaOBi2DRg=:Ob0zPkPxlaHKnplbentdjXalyKSaEfh2i3h8Z9JQeec=;
X-ME-Sender: <xms:VXoia30-OccJ9f-HJXbpkCklxbHYMiGlNjSTNxDqo15Ab6QuB9vthg>
    <xme:VXoia8GIUxvY_745wVaovMnkqF0AoIS6qK4OhdPtuDJkQ1_u9lCsVjlo9MoUZmdeW
    CHHZHUGiB71fE7q2ZbuRDRNKmrs7fcb0YlODIKCQWB9BTwS74pEocw>
X-ME-Received: <xmr:VXoia1iWo1OCNH0tzLQxQ4dA4VwjLehG-sW2zfDcZVWqtfGz9MR2i-43WgeyxriP_tOHICJylrcPi8c01fGVgA9Aijki>
X-ME-Proxy-Cause: dmFkZTE75XkdMCXjk02k7bdh1KzmoGwcQOcNJdz6lxsYbiuKmnY9uFzbKihRT7q7ffssK5
    UJzXzwSZXdl4O63KYjRLPGzCRWkDpPy6hVEF1tvVvmEgyMJXw3xDtAKfhp3N5gUJ5e3dJE
    Lpn7N+EpSlvh3D2K6GWSEAbHC91tOuAo6lhEFGOun8ZlgjkxJoGqgBY8uQrzoaKg0+m5sl
    /q0dlDFOw7tDIpzGAFTU14ejO/RAMxk6aWr3VmiG+oJdteMRR4CqSmR/OLN8hluvyRWQrj
    MFypv8vUmvrTmRcECoV88qXvjhhAHzvUj2Q+x2XIld3KKoKUcZ9mOF6STaTYq6zCA8mkCz
    64Naw38KwvJapM1jK71pAbj4dTbrpJ4cxy0CcMlV59ElvuVO2QcKifaFJXYeyKY2Nll5KS
    uyCX8K2QoAbz+Jq4pVDySF4ts2GwQNYY5qrMYnm9ubo9swr7yK+n4AyJV6Cgr1ouLs2k7r
    4M9TjRztrjaDp0rTLVGffK6O7BEvTMXVhZjs9b4/5zt3BW5HJOxbAk5RGcqgjWrxG92dEJ
    W6rj/dYHaRU5KNDGjkG9AosJFCmr9aT7w02eJZefCtdvC2Af7+rM9tmdzQRoIk317hWSQs
    TxIIKfZA0g+K8kbTteLv5q8jRtxDbggvYw8I5qG0oMlO/a0fUjbngKQHWoig
X-ME-Proxy: <xmx:VXoia39ctKaK3q2W6OemFDEGNjyNj13wPS4jeCpnwJI7o1KJRwL43w>
    <xmx:VXoia8r5v1YdrLkm5ziwhY4h0cB11KhawxRCK-aoN4oV95bsbi0ALA>
    <xmx:VXoia2_C-HnZdlSc1QUmuDBLyzkMzQkS7oqV-SsTOQBjZr3OM8BgMQ>
    <xmx:VXoiawU2g8mdfMY0K1KhTb716aDuQDCP3pc7g7S5lAkDGp2YYSk8lQ>
    <xmx:VXoiaxbvWHtAC3f8oS1DmCds3AmnKW-EhIz71eS02ABXVA7I_HXDrTJf>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 06:47:32 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:47:31 +0000
Message-Id: <DNM4SRHSTTA7.2WQB0H4S7M3TT@pbarker.dev>
Subject: Re: [PATCH RFC 2/2] gpt-guid.conf: Define an OE specific GPT GUID.
From: "Paul Barker" <paul@pbarker.dev>
To: "Walter Werner Schneider" <contact@schnwalter.eu>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
 <20261214-gpt-part-guid-list-v1-2-1bb4c1380434@schnwalter.eu>
In-Reply-To: <20261214-gpt-part-guid-list-v1-2-1bb4c1380434@schnwalter.eu>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 11:47:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253088

On Mon Dec 14, 2026 at 11:43 AM GMT, Walter Werner Schneider wrote:
> The UEFI 2.11 GPT Disk Layout Specification states: "OS vendors need to g=
enerate their own Partition Type GUIDs to identify their partition types."
>
>   https://uefi.org/specs/UEFI/2.11/05_GUID_Partition_Table_Format.html
>
> Since no other vendor has defined a GUID for storing generic binary data =
inside a partition without using a file system, this commit introduces one =
that is meant to be used for that purpose.

Hi Walter,

I don't see OpenEmbedded as an OS Vendor in this context. Instead,
individual distros or downstream OS Vendors should be allocating any
additional GUIDs that they need.

I also think we should avoid defining a single "generic" GUID as that
would be likely to be misused across the ecosystem where more
appropriate GUIDs should actually be defined for different use cases.

With that said, do we need to define any GUIDs in the context of poky as
a reference/testing distro?

Thanks,

--=20
Paul Barker

