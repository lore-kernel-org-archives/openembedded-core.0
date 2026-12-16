Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10369.1797427822025421215
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 05:30:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@schnwalter.eu header.s=fm2 header.b=sUtYbcfS;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=YGNZ8pqu;
 spf=pass (domain: schnwalter.eu, ip: 103.168.172.155, mailfrom: contact@schnwalter.eu)
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0249314001D0
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 08:30:20 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 08:30:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schnwalter.eu;
	 h=cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797427820;
	 x=1797514220; bh=q7nQ7omZXB2xAB93BQiRcz1bpOZTLhK1h61KA6YAytM=; b=
	sUtYbcfSzJKZz5kuagqQUczyMBRM2KqJE4DVV3IjdD8JnHCB1iwGHLVSrJeXaSab
	oKnqtLj10DE6Q33e9YHYD8BLSAs5QPmEZR3sbtSD28yQuX/p0AgTLy5Pw6DTkuxt
	6mYgX2xtB9VUhQlNTU4uPzOrInMGSA9uW1q10jB9Uy5t5sdOZTkCt5Evk+YbhM6H
	NkJAOcePumxGQPsrQi6XHMKTShHR0K4MC8rm8aiiP+wcYvGAer24JQJ+Tje15R84
	LWdOpUoBwyvjFCr53mstEFSAcL9z5vw7ffKrcZ9xz2ILvMBqfwLRQMdAdNjU5gtB
	NgK9cDGwSlSLlsh6OlgRnQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797427820; x=1797514220; bh=q
	7nQ7omZXB2xAB93BQiRcz1bpOZTLhK1h61KA6YAytM=; b=YGNZ8pquDvZeLfveK
	Zi4Me+1dkP7Hu/BZ6KucCetEQe/jvED2u0QGOoDNbhEpOb/F+3aXJUOzDIpYh7NC
	9xsakxXlk/wfoZJAyagHOrBNUmgA4NAwR2CLMjVuriBfTqAhkD6zbSuFd4mgFNCi
	RZ2wjXJAYCsqAIMPb2kkwDbxTtSRmfI/LPra8bhN43/Y698o8d9oI1lejHHaGlaV
	4+lApV8npZDU1+1wGcOfY3sgdf4YDcwHBpCD3mKCavPV6MlzLT7zgv83HAtNtYiB
	tDF6osy2i97WSYPrTeA3J9oXTHBpLoLF28cA62eLoq4YRE5knuBH2s72nTSwCz8r
	DbySg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=schnwalter.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797427820; d=schnwalter.eu;
	mf=PGNvbnRhY3RAc2NobndhbHRlci5ldT4=;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:l6zTO4daqCBK1k1ZZBKKT7w6xFLOs2Fi6GA48siy+lnS65z
	/m4E0M0Bnnhc35fEn35dzIcf6iaGR28s6rC7cXf+b0fLjvbb/tB4oZWIpOpi9W4y
	JYKbawZlp94HV/cuHuflPyTbkkA0KApTiJDJ1+6M0UanC9X2cxxi9SS6fzLg1w9D
	GawpRUa/JH2Ed2f8TFhn1Jsiy+KY39mPKIHuDCjT6m17XCWcPsFEiQ4F0+88KcEu
	NnMWdQjxABsJpFeiA0WyVetRLiSHW32xRlGElb8HEDl91SAA5Ik5sZjR0BtbLyUj
	WgBWBvFxtnN0pDe6Ebgkj2ijO22qHXFAu1ebgIg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IxjAex8myZWinbuiHgTRt/luhaWUCCz782C6pb0oR+s=:m/cIccevZEgu2ylyInwOheiJKB1SJSHXGMke8RuJF0Y=;
X-ME-Sender: <xms:aZIia_VHiP9tEFqcSYas1Y1tH5eQ5yjB-qwLdak5Ti_K9tDYeA5uLQ>
    <xme:aZIiayaVF-U5jSoxRrSuOiXtQXZFlUALs1FzrySaW38yp2AIZSl-nCBt0UTSSr7MW
    _HF_s6BwySRUtsi5Z1IXSs676NlZF-KlLwIJtOKqZV6xjm_S5TchBA>
X-ME-Proxy-Cause: dmFkZTEvyg1bteikOYOt7u3J9RwKJaOTbnXDbZ03M6JkgPZmMQjfljaR7uQ8FyvpOABWjY
    X+jb96gxSWP+KYQd6Yl0yMHLJ/A7KaRi3JgvXY1kF3sCeHlBFfslfEr/1pMqabMJApv3HB
    50lq+d8YNiTVr6PbZ4qV0NsZ4HTGxgghzWEBw+Ih1MiCAv9wxIY2OWt+sIv/AojK8LILys
    HSdokV1UZxg/u4zi0rgBoEdkn0473K+uE+0HhiMX9Ta1mXcQmIZoutrX3dpHJGx82PDunZ
    nGoKFvckKLGJSnrk/b/k+SlqbFT9PQ9H2cjzraMWRrx+25ulXKvxKQt++7vaj2LjvyfaC6
    WF7VGIWEBAXqy/EdCvJmt0zk3mvRAGEIV/thQZDI6r0UZ9ZjINtmIIpi/UCASwnTn30F7X
    +EM9PBS4u5MnZ+sY8/HrKimJlYfQ/+q+WiKLo5up1sm4JLOJLDhqANJnM2w36Mn62t7Yfm
    h+fmcSYHznCZBIAQBwRmmMdkkOE143j9oMCrjX049ohGV8nrLuFBF7w4cRv4lk2te6IPH1
    SU3aHLaMmhb0JLe8Lrhx/slqaVHGVlp/pkkTB9cesFMA+wcQQ7gb2K7y/AvI+IGPTjnwhp
    x61zD9SclQgVPiNMSEvEFzLsJ7THGnNuyX7VFQUjb/uLUjNk1HviD8WnW2Sw
X-ME-Proxy: <xmx:apIia2CWeGg-J0xY-8S4Dv_TOXDGqTs3pb4mBsYqCPc3VfIEyNpNnw>
    <xmx:apIia-ePzNop66p0HWdmMcYfahyzlV6FJvxSbHALexumuiEbDOPOBg>
    <xmx:apIiaxJNHdf6P7wTdBhiFxv7hIAGao9IXL6xRdEWI6MrOka9XlmrvA>
    <xmx:apIiaxfo5zChqG_fZwHo6fxqEI6wS1PrbZ7sVoe3f9KMmt9MYqh9EA>
    <xmx:bJIiayzQW06bHTaBRcoksKu68c3FisNv3LM91Ab5VTaobDioycfwAXuS>
Feedback-ID: i455149b6:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C6AD62F8005A; Wed, 16 Dec 2026 08:30:17 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
MIME-Version: 1.0
X-ThreadId: A0a-VGVW19Fk
Date: Wed, 16 Dec 2026 15:29:57 +0200
From: "Walter Werner SCHNEIDER" <contact@schnwalter.eu>
To: "Paul Barker" <paul@pbarker.dev>, openembedded-core@lists.openembedded.org
Message-Id: <5f63708e-e417-448f-be68-a41fd7db30ec@app.fastmail.com>
In-Reply-To: <DNM4NVX4RVAJ.2EXRDSQIDTYMX@pbarker.dev>
References: <20261214-gpt-part-guid-list-v1-0-1bb4c1380434@schnwalter.eu>
 <20261214-gpt-part-guid-list-v1-1-1bb4c1380434@schnwalter.eu>
 <DNM4NVX4RVAJ.2EXRDSQIDTYMX@pbarker.dev>
Subject: Re: [PATCH RFC 1/2] gpt-guid.conf: Add GPT GUIDs defined by vendors
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:30:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253105
Content-Type: text/plain; charset="utf-8"

Hello Paul,

> I think we need some example of how these new constants are intended to
> be used.

OE core already includes the GUID of the EFI System Partition in:

  meta/files/wic/efi-uki-bootdisk.wks.in

I'll change the file to consume the GPT_PART_GUID_ESP variable, like so:

  part /boot --source bootimg_efi --sourceparams="loader=${EFI_PROVIDER}" \
    --label boot --active --align 1024 --use-uuid --part-name="ESP" \
    --part-type="${GPT_PART_GUID_ESP}" --overhead-factor=1

Without that GUID, the produced image SHOULD not be bootable, as per specs. 
But the specs also requires a certain partition name, so the above line will 
produce an image that SHOULD not be bootable on EFI systems that follow 
the specs to the letter.

In the next version of the patch I'll provide an elaborate wks example file 
explaining how everything should be used. And some examples on how these GUIDs 
are used by u-boot, systemd-boot, MS Windows, and various tools, but I'll need 
some time to gather all the info I can find.

Thanks,
Walter S.
