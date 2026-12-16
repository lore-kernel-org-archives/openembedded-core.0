Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9713.1797425966215623287
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:59:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@schnwalter.eu header.s=fm2 header.b=kRpjvnPS;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=HtH+aXI4;
 spf=pass (domain: schnwalter.eu, ip: 103.168.172.144, mailfrom: contact@schnwalter.eu)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 324A9EC01BD
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 07:59:25 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 07:59:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schnwalter.eu;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797425964;
	 x=1797512364; bh=lOCyJx7MslhRyFD5XJhAEWqn9MtNJNq3b5vcmSocVzI=; b=
	kRpjvnPSJDpIe/I9jKfH3XeOhrtrzLQIKznkSxbSIeOj+y151Rnim6xPXXHoTVn/
	kLOrYq8NCe+zd50Wt9JTT6wXRgAK6GLNhGtRHdUIk6q6fQ1/Ex4SIWN3YxAQrYFd
	fEwz9SOYPd8tksfT+8HNu72sFwKS8lvjaCW8/LEVrolSdQfdZF6V2tSyEU5aVfdx
	bU9hpzQ7XdeKbRiIyfcYMVAUphRlbH/0jXrHKM4pXru5gPzw0h/Lf+96shg9iPRW
	X2NaA16jPAM4c95eMk5julQxscSn35rJewdCzlFiK3IaYh2bd+Fe+w95Hhi5xlD3
	UZIT32cc3Z8KTNmPS3Q8Cg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797425964; x=1797512364; bh=l
	OCyJx7MslhRyFD5XJhAEWqn9MtNJNq3b5vcmSocVzI=; b=HtH+aXI4FvbQ33i4u
	oQbE1CmYJyI1oD9RQ+Vr+hj6XZsnDzN6HmG4fa4x86xfFmjz9oCcGLL3Hi0dnFxS
	9VtHFpUDMs05fUAJ/vwVVee27I7CEC9zA85FUe/ECEph2sXcGDnGpBoFdMM2owqh
	BBAgKLunjbd8u8f4grCoswv9GcWUvjKHuD2Qkyhy3TomFZVsyk+S6vEBpt11pXPH
	tQ+JBljhAqdDvQxlHsa8Di0a4OjJ44V0/d4+BYOZBNwtQBPY4r8ZRUrgj7Lxle4D
	s8cYp+UY2ggDxE0IO2/a2PWSNiv2XoOGgFgWZJBb0bQ/3CcHC+mY/Q9wa22UFGfU
	r+Jag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=schnwalter.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797425964; d=schnwalter.eu;
	mf=PGNvbnRhY3RAc2NobndhbHRlci5ldT4=;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:kZqukvMYprOe6STQPn6iTBTYu7/fZRJ9rEQaOSo1IY56bu4
	t6ZN3O+luAKc+oTo+Pt6vNEy/1PeVN6+Ys2UGh6nzTT4GDxwz3YfCRsnlZcPGltw
	cqpP2Qh3Ayph5mWlM190MxIeh7vnPUmSBd5Yar26h+DDYH5Mnzq9TEv7DqRPqiKm
	31gx2vkUpHBLdSP/lm6iVcgKnSx90FfH1ZiPZMfpmAFju35MoxtEhyYQfdBGGAa4
	qnX8oHppLt+4H+oELA7jiahVTWy+S2kDimq16ScrMP/zJrrgWfcIsfK4oFAc0GTx
	awkNjBqHNHBnZ1XbWgpgetoeC9JPpWCOd+E6eQg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KM6JrE2I1I1i2MW5gzB3ROq7r4ljFtQ57waiQ+nUidk=:mac/6mnk05kdEZwyQSo9D2GI52WE6Qw5zvShZ3+04ck=;
X-ME-Sender: <xms:KosiazPk2-ZxCQFsUAucpEuaafBg152INN_fQRrFfPEDa86FXYOKmQ>
    <xme:Kosia4zPOE-563ydfaYeXGJx_oYj1je6wqElmV5wGsfcMjs-ctvoXXo-1gU1ScfLi
    3wQLcPnuQv1lnHDEOSSOQ1DHpASfCcucL4fksOSBbLm6jke-38o0A>
X-ME-Proxy-Cause: dmFkZTEQM10FJJKYQ0geTHd1REpadU8YBTTPSq6aaaFEEI1wae1biZ+7NsyFaGvruoerzi
    DQ6EgeOS78Tw1t3bqYruykvlhcKe1ShQzVCE2iX3yqDF3tPBXiYq+fn+02yauzSig6FQZS
    S2rJw4YMLnh0lqSq4DoJ5oOvv+cN7c6984XAqEdq50yTbikZHmSke24+muWhOySktmuU8A
    2N1CJT396GFDwLujhiytnDgDqcBHPEUrBONO5g5FxtEaWws7lGcSYwDLpTbYZ32AKgL9LW
    ag8z4w8ybyxg+PUiKcE/0DnGLw4Joak95QK044azQGKqI957puwnpODjL8zYrkIfWLnYtV
    QyKh6JQnAABVJAPMoxASzuBcfXf9jnkttGeD8YiMU04E7/EwWWHdsG7EVvV2TQtNsFQAEA
    kfjWjez40Jvl6mxk0szECYGr+MioQW6yUPKlyqReEaqoch+T7pWclEvu/zHqZc9IubDwyu
    eR3sx7Cf73wK6y/7OwQLeeEilxxGPfaQ+gadsP1lkk8KK7G40dZTSOGKdq77tWFKJy4eu9
    vMKeLgmnAOqEhY9HV84//VFVK/Xpk2jPmRoWj0v+EcTvg2kObeNe34hmwGFjsoS24uULXD
    q4p0AQdD9dHkDHPO+WHRHJaYx9cmgCZMOR99xK4g1G6yTUZnHv6rx3GmImpw
X-ME-Proxy: <xmx:K4siax6-A9hTKGvJS8BbqwOw-XlxK_-xtskn5DJJGacne7WyCnxa5Q>
    <xmx:K4sia80v6cU_BL0aUYwgG_Tgoj8160c7yHARAdlDA42SXujAeQlUnw>
    <xmx:K4siawAG_oU-EuN6fu0w_C3B4yJnORpTiT5Rseobl8Rcy7DdAIMGSw>
    <xmx:K4sia215JGx_7gefiSRANsOtXSEBzscYmlgODMxoav4iOfyj1yEWsg>
    <xmx:LIsiaxJbNIh5HmpsCmRa29h8RMSH1TCnpTl1tLseYKPwRHYGtNFdqHig>
Feedback-ID: i455149b6:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id F1A532F8005B; Wed, 16 Dec 2026 07:59:21 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
MIME-Version: 1.0
X-ThreadId: AN9RWDg8CL0g
Date: Wed, 16 Dec 2026 14:59:01 +0200
From: "Walter Werner SCHNEIDER" <contact@schnwalter.eu>
To: "Paul Barker" <paul@pbarker.dev>, openembedded-core@lists.openembedded.org
Message-Id: <8eda92cd-d375-4672-a508-8c767fac0ab9@app.fastmail.com>
In-Reply-To: <DNM4SRHSTTA7.2WQB0H4S7M3TT@pbarker.dev>
References: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
 <20261214-gpt-part-guid-list-v1-2-1bb4c1380434@schnwalter.eu>
 <DNM4SRHSTTA7.2WQB0H4S7M3TT@pbarker.dev>
Subject: Re: [PATCH RFC 2/2] gpt-guid.conf: Define an OE specific GPT GUID.
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:59:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253100
Content-Type: text/plain; charset="utf-8"

Hello Paul,

> I don't see OpenEmbedded as an OS Vendor in this context. Instead,
> individual distros or downstream OS Vendors should be allocating any
> additional GUIDs that they need.

I'll need to investigate more, but IIRC, the "OS vendor" terminology is
a bit murky in the UEFI specs and we should not treat it literally.

Though not part of the GPT Disk Layout spec, which is in chapter 5, the
Introduction chapter has the "Goals" section, and one of the entries is 
"Architecturally shareable system partition". And it ends with: "The definition 
of how this works is made clear in the specification to ensure that firmware 
developers, OEMs, operating system vendors, and perhaps even third parties can 
share the space safely while adding to platform capability."

From this and other things I've seen in the spec, I think that it's OK to 
assume OE is a vendor for the purpose of GPT GUIDs. But I'll check and update 
the next version of the patch with what I find and explain my reasoning.


> I also think we should avoid defining a single "generic" GUID as that
> would be likely to be misused across the ecosystem where more
> appropriate GUIDs should actually be defined for different use cases.

Good point, I'll try to think of something else. We could maybe still have 
this, but under a different name.

I'm thinking that it's better to have a GPT table entry with a generic GUID 
instead of "hiding" contents directly on the disk at a fixed offset. This would 
avoid the need for tools to hard-code extra offsets, think `fastboot flash`, 
which needs extra metadata to know where to flash certain "blobs"; these could 
be discoverable in the future.


> With that said, do we need to define any GUIDs in the context of poky as
> a reference/testing distro?

Yes, poky would be a good place, even if folks end up using those exact GUIDs 
in their distros, it won't hurt to have well defined GPT GUIDs. But once 
defined, they MUST stay forever, so we need to be clear about their scope, 
that's why I opted for a not so well defined "generic" GUID, so that people 
don't use it in a very particular way and they are forced to have to "analyze 
the contents" of the partition.

Thank you,
Walter S.
