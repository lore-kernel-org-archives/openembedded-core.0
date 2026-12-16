Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12444.1797433849124514172
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 07:10:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=Po7TyRNZ;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=ZBYorzHn;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.152, mailfrom: paul@pbarker.dev)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6D4457A00A5
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:10:48 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 10:10:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797433848;
	 x=1797520248; bh=axHpRwF/0nEBVYEYUyvJvlvYw4p2lOVWqRQWDhudin0=; b=
	Po7TyRNZf+7z2s9WrBYZcyb2gmWaifFjYHahqMVrJ3AyctCY12cXBCVuZ8kgAA7l
	UU/y7UjA+EOhy5usnEYvsbE/+5F3MQuC9BxuQY8HzqyLxwNrxRtUbbJXFzkLDwdw
	wuvYqVgmu+mme98B/0006uKvmeVfEX4Ss0mxyUFOVXo4bygWMmUt/7sjXpX9GYCB
	aPiSKdhUm6AKs8uFghANL+6VBrV/aehMdZRFZEcntzRoyqP7SjJoLnBVvNFYCWO7
	TrULXwTWRiYkp2fA5ZZGVQuwWPoXq5TZFFgm291Pdw3/THq2267u1xk6uRR5dI5/
	UcVeu8F4ZrZVIvgjmUERsg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797433848; x=1797520248; bh=a
	xHpRwF/0nEBVYEYUyvJvlvYw4p2lOVWqRQWDhudin0=; b=ZBYorzHncfvH8yk8G
	OEsaRsI+8tZv306WKGz464Y6eA0bKNOUi2jsR0wRSySIWweTias7Gp/p7gTsTJdq
	RKW9KWltYH1FlPSbxh2LmfQjiApJFwYj9HN2RgsmN2ReHWv5PtDE6WfsACIQiEGq
	VvQDoSETe/SGftbd42G0D1/+Dj/h7wXPlAQjT+4qmEOtj+iiwv6k7dswfmWLQb9V
	sSHs87e0KKmUSRfWYbhh2WpUXOOT4MA74cpnP0NO5I7F8vQW5Xs0qCKcDKjtwnug
	8Nossj6ind/b4WQQKdYSJpqt5KVQkMFd8WVcOkgP/C3R0oDrSWlujAtKBzMB9OTr
	/VChQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797433848; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:Ega5Izeby+AruenpzFpnEst4bTrYP5ax/2l/HxB7x3IA4W6
	tRFBjplBZYpvIQlPLyUNF3FnwZ8+UyqhgK9lMzVau1ww4RFuVg0MyAM7Ji38Sife
	URnl70X+9w/kC14+sHAPjN+FKIBaG6ds/jwozzt2jP1avPN0MlkWE2BlTF/dyZzO
	b2oSHf/gTT+qqd2bNrn9u73Ow/WOibBCFJQ4A9pwvChXnBgP+CFPvmViz2xttyX4
	ITQJKzuNlqK/wdJsSts7tYJKwnfzNTbrAdrGJFREaz+O3OzgIUybkZNRCGh4n7Gn
	MQ0vLTn1JsELkLw3BmGctiy1+BI3VzmUszhN74Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:I3MGMbhBEt3UX+3aXsqy8DP607uDCBVooMRqxUTNhlw=:Lj2jF0MbpMqWX1qwnV7zjbItHHuqyk4i7g7gatmRaGo=;
X-ME-Sender: <xms:96kia4UIRHI77DdiSt8GwOsoXMqhx1DR_SqYWiC8bA2MhJzcj29vcg>
    <xme:96kiaym-zs8cwcchLd9EyPgkLxBWPG_9YrXvJqWvpF5ISG66q821BVFOLuRxPui-8
    eZ_x0tmTiXDrV_nqlE9F_vPgsjCFmPlZpCUj3tkjqHOx6BqXdyhlQ>
X-ME-Received: <xmr:96kia6DD9Ek3nUGAaoiEwrbMn1IWupy5qoNbaIC0WaHxGE10ukRNgohy-53U5Usl5afdyeE_xMm0mhmyYthasNQwyk6G>
X-ME-Proxy-Cause: dmFkZTGpXtsCZXYyhCov70XJdZHatfNyAbcBP2lNEFoDYX//yjb7pGrwf4AQttVdgLBwar
    z9KEBx5CMZTBxY+Xi3z0xlle4B4lEbPjAe2MzdUeVAl8G96k5dHIw4S8M8vxrvLGmIrEXG
    FG45pNI/BV00ntLVYYePWUik6Fi4/1hkx5COf2afhccXK3Ge1j5hfGuKlglm9zbOLbKHLQ
    muu/Jgu5ANWfbczT7bELytJIIP2iMlnQ121Ot4RJRoUqOFrLohooN93OtAIVZod9iBICiD
    bM9qlWkeTVHnz9wgMGLAvaEfiu04afFarc8eeC6lNmgBLhXwsN+3CF479/Vh5rWoSQOxX5
    ehPpl6GElXuLFMZCKsKkej7K/NcPvAzEuD/PZb9yRvtCXXWC0cWUOACsuRWG4PoDK6C3hz
    Zt5cXC5+pDQFYb+Vo1DleAgHCPlZuh8m+zFPu1vQJrlv9DKDSdt7yHqWrSmpOl3bvSwGVE
    gthbtsyp+UtpSvRmIby9/UF7MkX8VDhdu0LS7pG/4y6K8xpaa1aGD+yzPk9rxDAkrLIHfm
    esss6BigwRuSkTKFnXplfsSiK5GPKKHhXNTyAy5vi6osnEPra7borMExNC9tforQsMi4NU
    vGVpVl6DfZbRfShV6jQOPw1Xycgb+RSt5ornpFTfvtlDH3Qt6ZeSOKgJcYIA
X-ME-Proxy: <xmx:-KkiaydUU6Tti-KiBQ2Fv9X30elNAGBAebvMzPvTOFzgJtxiVtVUWw>
    <xmx:-Kkia1Jc0CQ4vofy7HN7ZNI-_FU1ZuqQhkc-gEmcZKeUhl79g2dFgg>
    <xmx:-Kkia1fm2LQYgwbPid-fdKb2-5fCvIH0pUrOrvj4So42UxvyX3jidw>
    <xmx:-Kkia83vFIWs4v4Iv4bhlXrreavk4OTYIm0mQzAB8zG_jxyhR9P_zg>
    <xmx:-Kkia541NSE605KDj2STlTyQyVDbwEy_dGlz1geFTmgNO5i1THKU_M8f>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 10:10:47 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 15:10:46 +0000
Message-Id: <DNM94DLHQQQA.27NRDH8XBFMXN@pbarker.dev>
Subject: Re: [PATCH RFC 1/2] gpt-guid.conf: Add GPT GUIDs defined by vendors
From: "Paul Barker" <paul@pbarker.dev>
To: "Walter Werner SCHNEIDER" <contact@schnwalter.eu>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
 <20261214-gpt-part-guid-list-v1-1-1bb4c1380434@schnwalter.eu>
 <DNM4NVX4RVAJ.2EXRDSQIDTYMX@pbarker.dev>
 <5f63708e-e417-448f-be68-a41fd7db30ec@app.fastmail.com>
In-Reply-To: <5f63708e-e417-448f-be68-a41fd7db30ec@app.fastmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 15:10:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253106

On Wed Dec 16, 2026 at 1:29 PM GMT, Walter Werner SCHNEIDER wrote:
> Hello Paul,
>
>> I think we need some example of how these new constants are intended to
>> be used.
>
> OE core already includes the GUID of the EFI System Partition in:
>
>   meta/files/wic/efi-uki-bootdisk.wks.in
>
> I'll change the file to consume the GPT_PART_GUID_ESP variable, like so:
>
>   part /boot --source bootimg_efi --sourceparams=3D"loader=3D${EFI_PROVID=
ER}" \
>     --label boot --active --align 1024 --use-uuid --part-name=3D"ESP" \
>     --part-type=3D"${GPT_PART_GUID_ESP}" --overhead-factor=3D1
>
> Without that GUID, the produced image SHOULD not be bootable, as per spec=
s.=20
> But the specs also requires a certain partition name, so the above line w=
ill=20
> produce an image that SHOULD not be bootable on EFI systems that follow=
=20
> the specs to the letter.
>
> In the next version of the patch I'll provide an elaborate wks example fi=
le=20
> explaining how everything should be used. And some examples on how these =
GUIDs=20
> are used by u-boot, systemd-boot, MS Windows, and various tools, but I'll=
 need=20
> some time to gather all the info I can find.

Hi Walter,

I don't think we need something elaborate that covers every use case. A
simple example showing how to set the part-type for a rootfs to the
appropriate GUID is probably good enough.

Best regards,

--=20
Paul Barker

