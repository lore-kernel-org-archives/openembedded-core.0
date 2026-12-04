Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8291.1796391305908403919
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:35:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=ZkSPP1Ms;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=wmk38iaE;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.154, mailfrom: paul@pbarker.dev)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 157B514001CE
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 08:35:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 08:35:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796391305;
	 x=1796477705; bh=bxHVM2JSa8bpr+d2oRqpyukCz0ggGhlR6+DDV4DSK7w=; b=
	ZkSPP1MsRlS1+v2/6sUa9nWWe/IwLpKnOUtpK+y7Hi2vIjkwjBFS5mgqVfpt8vts
	3jVQ0fKB2ra3L/5bRPFxGe9+HWzozumFD0ulFvvt7BvBvEY5ZMex4y73uWlITYOR
	HhKdDCSJ5uZXNYJHV3lrqBN99Nvqmccr7ZBQODy/NaU5aWq4KJw4bU+aAZh9vjAR
	Hc30hIB+YgCuLiZP42ctsXl9TJFWualW9imEoytOCD5043rkUFYjstpZL5fD/O4h
	Mm9xwmvGkfi2ZgJM7o9UFmrLHNRyTxfsV5/95sUlb7/AXOPCjKipsGBAADWXKWCk
	S5TsdgwhXxxugwhiW3X+Hg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796391305; x=1796477705; bh=b
	xHVM2JSa8bpr+d2oRqpyukCz0ggGhlR6+DDV4DSK7w=; b=wmk38iaEZWDaGn72s
	a9IAP4ROcoC1XiBRatxXvc5mTKaDmBl0mb/0+gbWZkuQvWow5KPWKSzkXl9z0sOI
	ORF2VBqu224UwMnjYcH9oz3LNGN+19WLu104TOqB0rGNUhxpM3tB0GN5QDFLzvhM
	8CyK4w8Mq9lIC95I8UdaONOfHRjx6yyR63wAuhuFP/0GyGlE/GLgbxj6n+O7klGa
	YMCujhz7OTvq5E5RaXJTSr+hYNCSkoPzxhVZE4VYT+uzz7VHc2SX8eUHazwUpBDd
	gPrd6eBZB5+JA3cDAb/LCDDlOwCdjQEU/D/XHSLLL+u9QLHsXXkOjPmgHYMCJVbV
	mc2GQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796391305; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:D3fQuiA1Bwr0FbAicf09nLoiyTKLDKVm5CNcdDlMoed/KUb
	EVT3s1V0hoaxgVilHHNPT1u80tc1zrJfA8WDc0uVqVEQMxvTpyxG4Zh6jvStzUum
	roeuOrytewNglu1AF7Nuw+EStKRxVd3ryDLdKpulyubrwnBQsUUomaJ41ZVy2ddg
	MGxjytGpKcRBsdQamtQKWCE+/08902ZD1nEbEzHAR+htCOpO7V5yn6wsd6+GY1yY
	3e+ffhlF1K+EH51mSDE/39Sr7tdfWOsIjWFnKjqwbEQku0D1wP1e5AhDS6/q3hY3
	y9tiKzCZcbmUw2aoC5iZgPYRZaE4EtDy6Np69fQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gU/cuqGT3XV7xHfulyudQKdbwZbwZINUilvCdmUj044=:6eSjB3Qk9Yo3quHDURa9XtEusXnW8/jCYA4CWel22so=;
X-ME-Sender: <xms:iMESa59NTWbVi34Q0IVgYmXy7DY8N_z9aTpiN-WMscNklgIJNt2qcA>
    <xme:iMESazuGzkt1xt-LI6WVLeWIHSUzVUojU7mtBuGRsXQ5PNxRc441GWj4X6UBQj6J_
    9kXlA-qcdH0ZGwvVYR5H9bbNm4lSGMLcI4T7ZX6eJOhb8g9rn-F5yzD>
X-ME-Received: <xmr:iMESa0ofNfD7VZi7n4n75aMCB4iquq124ec9tjWndLPatGKFuuZNUhJQEHO220ncwqdGfi72Q-INEfXU3r9A9KNVOUaN>
X-ME-Proxy-Cause: dmFkZTFbL+vI4oV9cxvJAR2mlC8YI0YJyrnRAVsVYRTwdSSGhvEBU7l/+RLzjkXzHeMzN2
    T6AfoWa48fqy4FYp3wT6V7N9is8v3h7nJEoBuiSEJO0MzFtYBQHNRnKDxwPdzmlWxEM9uo
    4eKnMJ4EcvRl0yKMB+4wZNIcsZFclmHvs4KAzSPNfZ96h1S1AoEcwJccV6VKB09V+uREOs
    4zI+bLaK3nZzs45b1Mj1txfKtR8O4//6buaCk/srFOWaieumsCS5xfhfBGz4Sq4f21hjxJ
    zYSxudKGJx6YqMENm9KEo+foSauS79IXU8hNkOB/2hXpDTLz47PtxUleYtnJTveaq+bTmL
    WAhEEsVObDltinnX5lbnvzU4JC+T22ZB0dwxcDPanTQVhxkUnURwCT7vJUh/oTA4SNAh1N
    qB+GUdeLlObu5YwqoNsPbEU/QQ78TlUOUnLUGejV+JlE6Nw0jXr9m1oabkbwIQGrbzJkUU
    vGLbe2uNhxJ5pBm9pcnwNvyG6RRqHziLfhRh0RcoEIQjpUVvQpydFQ2wzXYvT6jYenjDdT
    YA8kjNnj8N268/99lRejilejjRE92XRHpscDe0YCtKmjgNzcNhdLJijE6cpvCNZbyUeJfx
    0OrxfcgwWTftelV1feVJLI7/gcsMfBN6I52ucE0hwa4EshjO0cRa1XYx9xdw
X-ME-Proxy: <xmx:iMESa4kXzSxJLpcJ9hiJstluty3ZmMYNx5G9imsjQ4tpUxEBnwklqA>
    <xmx:iMESawyZisDgEFG9QuB6gQUazFPkQg-sd_4aukZliS5n8k6Cnl5hNg>
    <xmx:iMESa4ndK52L5HJh2vo0Lk-CyB42l8BChIAb9Ux43q3mBTIzKxKisg>
    <xmx:iMESaxcclziEFGivXZbRVFfGnkHfFszIqqN_2IOGUG5SN3uYtVm4cg>
    <xmx:icESa1hX_iJvc0Ck7IUqcqrtNP4eqIEdLxKr12MN_GcShw_cOVt9r9bD>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 08:35:04 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:35:03 +0000
Message-Id: <DNBZKJXOGF60.CX6AUK6Y1PFK@pbarker.dev>
To: "Sean Nyekjaer" <sean@geanix.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [PATCH 0/2] rm_work: remove work directories for
 do_populate_sdk
From: "Paul Barker" <paul@pbarker.dev>
X-Mailer: aerc 0.22.0
References: <20261127124657.769093-1-sean@geanix.com>
In-Reply-To: <20261127124657.769093-1-sean@geanix.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:35:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251984

On Fri Nov 27, 2026 at 12:46 PM GMT, Sean Nyekjaer wrote:
> With rm_work enabled, "bitbake <image> -c populate_sdk" leaves the work
> directories of all recipes the SDK depends on behind, as do_rm_work_all
> only runs before do_build. Patch 1 fixes this, patch 2 documents the new
> task.
>
> Before this series:
> % du -csh sstate-cache tmp
> 16G     sstate-cache
> 129G    tmp
> 144G    total
>
> After this series:
> % du -csh sstate-cache tmp
> 16G     sstate-cache
> 31G     tmp
> 47G     total
>
> [YOCTO #15824]
>
> Sean Nyekjaer (2):
>   rm_work: also remove work directories for do_populate_sdk
>   documentation.conf: add do_rm_work_populate_sdk doc
>
>  meta/classes-global/staging.bbclass |  3 +++
>  meta/classes/rm_work.bbclass        | 14 ++++++++++++++
>  meta/conf/documentation.conf        |  1 +
>  meta/lib/oe/sstatesig.py            |  5 +++++
>  4 files changed, 23 insertions(+)

Hi Sean,

We discussed these patches during the patch review call yesterday. We
don't want to add more special cases for do_populate_sdk, and even if we
do so there would be other tasks which need this handling - including
some defined outside OE-Core which we can't fix in this way.

Instead we plan to re-implement the way rm_work is triggered to fix this
and other edge cases. This has been planned for a while, we wanted to
get the layer changes completed and merged first. We'd prefer to leave
things as-is for now until those changes are made.

Hope that makes sense.

Best regards,

--=20
Paul Barker

