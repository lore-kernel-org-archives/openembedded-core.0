Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19089.1795983307190355093
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 12:15:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=AQSPpzav;
 dkim=pass header.i=@messagingengine.com header.s=fm3 header.b=IN64vQLV;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.151, mailfrom: paul@pbarker.dev)
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id 23CAFEC0A63
	for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 15:15:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Sun, 29 Nov 2026 15:15:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1795983306;
	 x=1796069706; bh=Jgi8f313uFulNkOfnJM71vBeBefFftTSiUCsLcyknYk=; b=
	AQSPpzavmk+ZYCGGiwe4y7KyluQ0K1O6nFrUadbWCTXJha4ewVvOHQg8g6KArUoj
	ZeNmFvFjeSYXjFZYs6+ZwfPx0oxKBchpfkN/L19nqCp+QHLnbr0aUIgxOJYiYZf8
	cDNbAOM3SsE0MnPWktxNZiORhp7gumJ78rBuzSl/fZeldNP+qsWm3JRVkU2QxePl
	EP1kPm1uN31Bd4KG0YWiTKCk8E3STwM2mYVWNJsYuyLkELu6IiQjaN2ZX312X4l1
	uP3wUhrB1Khy3k4hRgtNUe8HWlxpqYrBPpe+xVGVmObLgZXO8Ddz4xD03ENKZm8f
	H8WtlvU/VpRd1l1iZG1wRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795983306; x=1796069706; bh=J
	gi8f313uFulNkOfnJM71vBeBefFftTSiUCsLcyknYk=; b=IN64vQLVsDjnAlkMf
	JIRchGJfs9ndiP+gX4XOUGF74IKaTwA8PrEdlNZpx2mgC41Eakrgsm4o4aquX4Mc
	xGCyK+hRzAV2kIZUUJepUlZQBC7Y5XB+5PyyVZ3p9Y5tI2tzvlhzD2PW2JX+4k1Q
	wrPd6gZanpd50pM/00kJqoEVvD4M0rUGoCZhW+TUYeSL1bpRdeaSNSFRAZ4dLfm5
	6MkP9BHISXON7W0rT1zu4O2YaAv2u96d72RWUDluVnOpm2qfvtCtYxS31hSXl6se
	BdMPK7ERPpWi33bHS7HsNh/Mj8ZCF/InrPaZWwAB7wijUhNSXPfgcy7YbLPiHuRk
	SU/Sg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795983306; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:O1BjjR63tTdsUeujSxXnshLF3G+6PQw6KwrO9p6y0Isp2Xv
	wQcpKd5aC/5c4QHLfUQYo7/S4yX2JE45zR//cjlBI5kQnnKpq8hizNVlW1cz5DUu
	NcvN4XH9DE62gXxHL8RW0US3EDTLa4HtanoeKeIEIQzdklAPlrXRytH0bHKeTQgd
	VuOXNZsFCYCObiXKOjz91j2HXcN8HBuLL12xFtUhv6zN+WvFlFgnBF5g9AvXZjz3
	Inl45B7x/myw/FTR3m1abIekUrrQUdurSaZZFkdp3KRh0D1E6FhDGWyz9mW3OKoi
	9bGzcXqsF/5gIy8g6+aNDEhXSPGzlB4k1y0lBuA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Mwm1A2IET+k3JjGBwSoF/bdoEbuiq/hLVqwHlZ2KeR4=:Jgi8f313uFulNkOfnJM71vBeBefFftTSiUCsLcyknYk=;
X-ME-Sender: <xms:yYcMawtVsvjwVostxqxfO-f1UhZB2mqaGeWj2uQyq9lJhBWQixovhA>
    <xme:yYcMa7ZgVDRsOcqxI54bZfnXwoS8gmu38tQcfiJu6OeTRMwaMLBgnLcyQf_oVt0AL
    wE4EC85N5Qtu4M3B-CGAqpAtTuW7YW1y8rfpFE6v1DVuIPxc26kLUsR>
X-ME-Received: <xmr:yYcMazUvX_xhWE7Zs153lPxN0_K-_TBNHRcESkzpaOU7RA0s18nUlnnJwIoaKpXnD74YBARN105vN08877SmihbsA-Zf>
X-ME-Proxy-Cause: dmFkZTF4Qh88FA+2kkHHoIFCtNa+X63X8qEkzkeD71IIZMbSzr7no8L7WgIBv0616viEDM
    dZWwjyXzglkjC+EKyjOYpDrrvtzvepzlMG6WSXkohowdXASfxS1Dwb+VxosPQij17ixKhu
    a70+uEabogedooVU+dt8qEs+0EAyqLq7lPe1MRvLVR+2/xclknT/sB1148Nzu+OrCcdSsG
    Y2SAwmx00B22/zhKDjUVoogYdlErQmXwVMSiHxBSC98NZoMt/grdJZN0P2c1OMS3zNAFht
    ZtkY6GnJRFOMwH4++IvFdFt0szdkliZH1Ru4GZNntQp9r5KuLX4f8z84HoMglioNwDrzEe
    cmOBbqMaWSE6GuwqI5OdrA4OSQw0p6EiNv+pbB+1ql3yBT9u5eDfUORGJTEiIz/aBOU5LC
    jhOsTkmomaKIJXue5NjgriDsqb9Q3IEpYzj3oNwLKIOkQEt6WZOwTgIqTbvttHQdPYDimT
    F1qELdmGWoN5xdpn+jNGuLk66ENDOQZO/J3wzeJ0ezoPT0W+Wnelo9xkC2TVZCxc5hmSvW
    +A8PfacVZ+I7Yvh2wqo3eJ8Wo3ySi1BN8J/uPDX8pgM6tOVnMsRSFy5w52aJ/LEu22FHdF
    IHHJl8EV7rx4C0UPRIrb6Hwu8xvHXiGLmg7j9/mbGO7pq2i1rRLK3yiokjlw
X-ME-Proxy: <xmx:yYcMa_6iZBFy4ZM6RiNXzd54UQ4Io1rIw1DUUyhSbbkI1dS5YWWtSA>
    <xmx:yYcMa-hMBjQnfaQ6eyc72pESm_du-ImbLv4yOQ_Ck0UyNNtEcqEjRQ>
    <xmx:yYcMa2cmeZfyJc2SsE_3ThTC--ceP2QpF261il54wVX1LEkEIP3diA>
    <xmx:yYcMazfsh0Q6-eAOdnuEPY6UqwA6OVQ7f97J_r7Gy_LOQQpyGMxgBQ>
    <xmx:yocMa4xS6rENa2JxORXM7lgHBP47-EhNjFnm3I0ji4gPACS8Ge-xu4wm>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 15:15:05 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 29 Nov 2026 20:15:03 +0000
Message-Id: <DN7YY3PX9S7P.36PORXG5844CD@pbarker.dev>
Subject: Re: [PATCH] uki.bbclass: allow overriding the embedded os-release
From: "Paul Barker" <paul@pbarker.dev>
To: "Ricardo Salveti" <ricardo.salveti@oss.qualcomm.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261129165751.1606210-1-ricardo.salveti@oss.qualcomm.com>
In-Reply-To: <20261129165751.1606210-1-ricardo.salveti@oss.qualcomm.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 20:15:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251548

On Sun Nov 29, 2026 at 4:57 PM GMT, Ricardo Salveti wrote:
> systemd-boot orders type #2 entries by the version fields of the
> os-release in their .osrel section before their file names. A layer
> that names the UKIs to set the boot order therefore needs an os-release
> without those fields in the UKI, while the rootfs keeps the full one.
> UKI_CONFIG_FILE cannot provide it, as the class always passes
> --os-release and ukify prefers the command line over its configuration
> file. Add UKI_OS_RELEASE, defaulting to the os-release from the recipe
> sysroot.
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>

Hi Ricardo,

Claude may understand this commit message, but sadly I don't. It's worth
remembering that reviewers of patches to openembedded-core probably
don't have the full context of an upstream project and aren't
immediately familiar with what a "type #2 entry" is for example. Please
re-work the commit message.

Best regards,

--=20
Paul Barker

