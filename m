Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8062.1796390607115369046
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:23:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=Exz5/hLH;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=MzSipu4F;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.154, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 48B4C1400123
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 08:23:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 08:23:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796390606;
	 x=1796477006; bh=aKE34DJcAO6tLiqzmrdoXT+knBLWJKP/pxftJaipDek=; b=
	Exz5/hLH/r1NpvMWGmGIHHz7kyOQl2TMmqhtt4DJtPg3c6Rr2IQbo+Vaww6keIyO
	7VjzAW+WcLuADbhviTQasDU/jqk5eZ+64Jq8GVHduNa8VoaD4EAW+kaLIafAFeGE
	Go3A0RKWRiFDHef5mzbCbLjHjkYWacNSxxctvkki7sww+RDkjQ0pL9VBhjv/cQvc
	IlLEF7UvOPYuiSZwLCCaDA1hQlAlgFizrPLVfmXOnn7S6B3IAD6lyar7GDms0d/7
	GwlQIA1Z1iuzeCt7DcRVSbaXQ8JyoqHdue6Mg/HQ0hlZOSpP04PP0+5IMrslZ3Aq
	I1CuNY56yk1nZgRcRX6uAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796390606; x=1796477006; bh=a
	KE34DJcAO6tLiqzmrdoXT+knBLWJKP/pxftJaipDek=; b=MzSipu4Fq85eIW8ex
	RpgvCNLjyqBdRr+qTjZBXTeTwS35WcKGZhJA5unHD2Guc78sYQ/tT4wH5JOfTV1K
	a2uNOC3t8nPHyRnfvzuTIec85hQKaDY/eZ7wlnRx6CFTojdQeKOxBsKqPkbhHZQ/
	wrz6/M2Bh0IC2b6/UpE8btGcSKI59Fpwic925fTzUJgIgarS4RqNQ5II/9snvrgn
	HMCekmmasZpSzQoSi8zz7Pylzt6zD4MmpvpfL/0NvkxycsjlNVjrX2J9Ax7zsaGO
	g+lGF6SGMrAJ5N2MjYOUmPNZVVNWyMPUE4/T/247iWqaT1SwLhl36X4CyIBG8nLW
	ZAS1Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796390606; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:NEUbg8HgjXVPmF9eN8rOAogjJ20SKJsJee4WfI1sfPP0DkZ
	T0hml0r+E9knpT8r4/2iZfqkpL6EX1C6AYOOV/BU5il2YRmCsJ83wCDnJ2Ub1yu0
	AJiwi6nY1BJlOkJDFYf/h3qyAFPFtT4xZS60GQGyL+AbFOvPHURCeBkAmia7dVIG
	onQ1F46I/ouoNTn/pa65kNzOmVjUVVXl8EfUuwx7LhakO4fb2eBVj/ktQ7pjQqf5
	2sZ4QxZSh+7OlqKDECRwKumW5yJTELi/S6759RGJZOyyCx7P3ahCKH6k78Gp/E3d
	vGIR9vDZvruKrufOWCI3xmI623uJXkS+B+8O6QA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2Rgzvx8VwKw0W7W/l+e62aroEbYN5HLjrSUOJ6qLa5M=:PtZCc5rOJ6PqlYE0HoJEDSJsJDx5Q9DuiO/PRlagIRA=;
X-ME-Sender: <xms:zr4Sa3LVw3IXcwQ6GPUZiEDrnsjsVcIkhf_axbxroxKL13riVqgjgw>
    <xme:zr4SaxLt0Ug7TGKlTDjHJQxHPHJF4BGrcTsc0FBYjiP0ZHoq6wxNn6f6-VFKyADsu
    BQy-wNr2oKY_zg_o0ivCu8EzI2P8jtgfpELRc4B12Ge4KgPss9ZtTUAJQ>
X-ME-Received: <xmr:zr4Sa9USQflO5NPU7qWYsIrzvfUTwGnn53BM02LbjKGSBTz18XF7e8Pf4zQMdKjW4eTcRhreVVbrIY-Ktj2mhf31mNmy>
X-ME-Proxy-Cause: dmFkZTGkgadC3B1BWKyCAYhFJ5txSAtNKLc33jG2onA5csm2x95MisaR4TAR4X63DNTUca
    ZkASxBkK7RXxLW3GCn0Z9ElpM+pV/01dHREqGE5ANgVPpLqveipqeUrBi4BkQrLcqvIBIY
    ypbN1PZxGW9ODlNJQFDPhNVyxCcLv1MegDKcOBjP7lK8nezd4QSWf398qeYNvBnVEI+Zm4
    3pRwvyI5ib472QZLbqHxlXx6yteFVSbVMYs4syqnZzyreXRb+O1ZWVCtwIdglqEIUWYS72
    Pu3CrMeI56OgWkAzppsZoXy4WTLlirWy4lVpz3rNUYDXFHkAun5kNSQsXCETnSCBxgvYZz
    nxNHBhbdoBRLSG9fzxEF6ocS8t77mRMTkSsoRQx98TdzvTZzlOnqimiZe3pyHHdTZydmGo
    5zddnVG8YQEbWG6UR89JuADz4RtCua4zix6HX2xTLLfSX+W+9782+VIdiUbDCrnlQbsFZp
    dE58kwz941V0DTCknU2/KywZwRqQtKHDQ8XMNHPIdd4VcfpwguusWPkt7apIuIuXC5XFJs
    NX+BWyYed1NsEzScatSMRSb2YRSAqCpyE+TfHmRkgltf+PTsONcBECI0/JeMvHziSmZyiX
    OcH0dMV/dljlsVicQwVJDu1cFBaNvSSgU6ErX5gDvM90hcnDMW/zeNdYONDg
X-ME-Proxy: <xmx:zr4Sa7ir1tHoP6_LtHLVoxbQM0ru0IAEptTWD5GktvGcXN0AIBfF2w>
    <xmx:zr4Saw_rFP7TLx_tM5mjoMQMR0RKs2z_HFMYBY1l97zi3hsn2rpsAA>
    <xmx:zr4Sa9B6g0sjJnNvSjnnVsXvBv4cObEKYjbIHCYs4FyOsetA18ILkw>
    <xmx:zr4Sa1LdprrtZftjJCrY7xQDMG-qXxW2N2X6-kXtPE28gdUeVNdZKQ>
    <xmx:zr4SawSLm_yOi5RwC3Y1yTNfCvUWe8yiQHmHg1CyFV2AaBob1HgBMPMn>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 08:23:25 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:23:24 +0000
Message-Id: <DNBZBMUMV113.1543D3ODQXYE9@pbarker.dev>
Subject: Re: [PATCH 5/7] tcf-agent: upgrade 1.11.1 -> 1.11.2
From: "Paul Barker" <paul@pbarker.dev>
To: "Jaipaul Cheernam" <jaipaul.cheernam@est.tech>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
 <20261201121106.51697-6-jaipaul.cheernam@est.tech>
In-Reply-To: <20261201121106.51697-6-jaipaul.cheernam@est.tech>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:23:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251977

On Tue Dec 1, 2026 at 12:11 PM GMT, Jaipaul Cheernam wrote:
> git log --oneline 1.11.1...1.11.2
> 7bf4e030d (HEAD -> master, tag: 1.11.2, origin/master, origin/HEAD, origi=
n/1.11) Fixed Import-Package: com.jcraft.jsch to include latest and future =
versions on the package
> 5d0838e97 Merge branch 'patch-2' into 'master'
> c5467ec5f Edit CONTRIBUTING, updated reference to ECA
> ac8c514ad Merge branch 'patch-1' into 'master'
> d786bb8e1 Edit epl-2.0.html
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---
>  .../tcf-agent/{tcf-agent_1.11.1.bb =3D> tcf-agent_1.11.2.bb}        | 0
>  1 file changed, 0 insertions(+), 0 deletions(-)
>  rename meta/recipes-devtools/tcf-agent/{tcf-agent_1.11.1.bb =3D> tcf-age=
nt_1.11.2.bb} (100%)
>
> diff --git a/meta/recipes-devtools/tcf-agent/tcf-agent_1.11.1.bb b/meta/r=
ecipes-devtools/tcf-agent/tcf-agent_1.11.2.bb
> similarity index 100%
> rename from meta/recipes-devtools/tcf-agent/tcf-agent_1.11.1.bb
> rename to meta/recipes-devtools/tcf-agent/tcf-agent_1.11.2.bb

Hi Jaipaul,

This patch doesn't change SRCREV, looks like something went wrong with
the upgrade. Could you send a v2?

Best regards,

--=20
Paul Barker

