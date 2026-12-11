Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8116.1796980576638379838
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 01:16:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=jcJxyX5c;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=Le1j1hEV;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.158, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BC7A314001AD
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 04:16:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 11 Dec 2026 04:16:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796980575;
	 x=1797066975; bh=P+KPDEnW8C3FbJFeriitS8RCRpyMpRlpiE5svzlqyOM=; b=
	jcJxyX5c5yXf7zVtXZ04YYJn8XE2+gCrF6q5J2HsFMUYL/WLzKySr+YnMtsFOFOe
	S7K6GoBNbudx5F5kmpfEkn7bu33swMoLa+/MPh+LrBuDxTlPBMbK13y7aDjpXkdn
	h4M04Inpop/4rH/2kQt/7qXKAgc5wiRJGdQu9vsTkNOBpvoggw1+p4eEwtc3j8lS
	uEGtUADvQ3cLydyIpy6xZ0lipJUa2NbJL9Ox+hmKFUJ5OcBjFU2hMXYreqX4b4ra
	IpW9o1CDW6vhjcDPU240oo8KVY2DIQC2AG3vNEUbRfcecdELbnuhV2OahjakMrL+
	8vhkXyJ/6l95CZLpQeyWcQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796980575; x=1797066975; bh=P
	+KPDEnW8C3FbJFeriitS8RCRpyMpRlpiE5svzlqyOM=; b=Le1j1hEVlaK9kZ805
	d7O747vFvA7XmqxSFdJQKNIlITQJrr/bDtC6xeqmLhsh2Vjw4t2xwv0/owBBIics
	ipNvcTcYU0LjPciMIOk3XV1jZvaNBPw79TT7LHoLMSiRrxOQixsRgGoNCC3lMx3e
	gH1HX8WlDpoepQMImmvL/6VixIHMVvgs1mrsEo8RGGX5QsL/xBOFwk/TCbQ1mdFR
	T8GE+mnBiwki5gULK+GEFYAO5/qJeo1BrHX+/AZWSwvOsugd4VKdqPiUSMGThjpq
	iGV6XFuvkYFh5/ZBDxta+pSGIZ0HLTUxbGMgcho4zPOZTSfi5+QaYcCps2rli7l7
	FocPQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796980575; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:MvxTBikXB7afz7Z7JXXgSSfbzHH51uurum7bvVf0B4mkyVx
	eZjySFpF9g7GGaC8Ms3g4P9jzgcA7+N6Plzx9Kf8V9ZqwY9G+dTeCxO5p+pk7yrk
	mO+SuSUpB3CozVNpwZKwhSHtL+ZD1ZC7xfXWkxvKs3qcIDLAveAnoQIbwy/AObRk
	hKuFkkZR20WztEiWMkyhtSfjIco/FVKrC/Jm8VCljgMXi4SBBhAXKun80bsyNxZ2
	LaIVsGYu1U83Y3sMpjH2uLJ99bNbO7qgN/ouAUTmQxK11GQPfVkt5cXNntGGguV8
	Z1L1WR3K1XttWWqI0ny2wJ/3DeaYGrs5FjLmuuQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:J1j7CMbNWIQu4JG2/CqCnbZ2I03Em+jsZhEtAKoA7Mc=:sHfsFqHKWKROmS1ttCWkE0dxgFngLElgZJrMCkYDqSQ=;
X-ME-Sender: <xms:X78bay7jRkoAurHTzGHfv4QvFqh9zqC0ZwRwyTVahXFe2oxA5SkEGQ>
    <xme:X78bazUGhFQI5JtbqHk0S-aGuODZQ83LwMXbaN1atrsfDuqepQhbKOA4hFXp19E7T
    tnZrREwq8m2_QUyXvN5wfmPqhOT071D3jlIpNIRmjXJkEifoOK-LDPw>
X-ME-Received: <xmr:X78ba-1KJH3sg6xe9O9t93bxRBCICaE7XbhYFjIjzCxnK3hEhVAmo3DF7eQCdQgrBOH__CHDPhCe7Tuv-6dLw4HBYMon>
X-ME-Proxy-Cause: dmFkZTFl3RYRlShEVrx3NLYgat/joyKjwUMW1k42S/yPcG5UJdABGzlmzCbj5BkLW8rSah
    vLQsPUwnXGkKzmgg437gabEWoh2eRgAtOCE8HtJ/7IRRjG6OG9eqiuPpm0TXeXyTyJTrqL
    rB7+012R9vFJTl1EeK+qu+aDuNh5eM2z48E/FMTaP60TaHHcgr8EONg49dBEgURSVbmL6/
    hDZuHv8R/faFsADBrwh5qJVVHQb0VgtWjtq1AGcGaWssEzuXUsAYtpeuV0NpS+TV1q8X12
    RPzRHQNKuU45YK+TOsaunl3lDZmzys0C0MuMeygPnLVYGSd5ywwwVwPGdfymg3rSm2aVQi
    xgpBGpy9wJj6mplB5zt4Y+bypyLFTrhMqQMsCchmKKnTlHXd8vD0v0clQwqsKmHC2xR6ai
    aqZ1WGd9EAMl8o4COIXrsRFLwm0KtihVMMA+3wgRwtkoKYVBQ/ynSPScpU0+kKrA1d94S6
    49aK4CEJs60x7TABfAGDVUZ20XOV6xm2JQp7lsm2r9/3TeDaPBTwyHl1rwoCI5kPyjFtjz
    lf1rEPrBH7fo2QfpBYE+tGmXoO6SOIybqClEFYbpgwPpUfviVxhGOwaj+IGi3EHn+Yt365
    dc0ql4lszRjDDv9ZLgeDrMOv8zDWPJQc07Rj/hOyK0lxBn9H/r5HxUqN05Bw
X-ME-Proxy: <xmx:X78ba41YC2UDZQF8bOdkIPBDfdsUBJ39-5OI1oUo6Aj-0Nj1HvLXMg>
    <xmx:X78ba5_dwIlenMWuJp59-_Ng7InZqnaFlOVuQL02FYH8A4XrY-9S5w>
    <xmx:X78ba923YCnFIGbdSsprPxJDtM-o_MfaZTNnLSyAnma9zUdnyVYK2Q>
    <xmx:X78ba-_g7Rb7d96Ksgl6cbqcgcpN9Vb01-d3xNGvatPoKr4cy8cw1A>
    <xmx:X78ba6COkyjEKKh-gieiv74ixYYDM_WpUIOoG2DmfZgQy_W25OJdt6Gv>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 04:16:14 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 09:16:13 +0000
Message-Id: <DNHSG6TD0ZTM.36NU33SJF3DJD@pbarker.dev>
From: "Paul Barker" <paul@pbarker.dev>
To: "Niko Mauno" <niko.mauno@vaisala.com>, "Esa Jaaskela"
 <esa.jaaskela@suomi24.fi>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] sbom-cve-check: Read the SBOM through
 IMAGE_LINK_NAME if it is set
X-Mailer: aerc 0.22.0
References: <20261204183008.1948784-1-esa.jaaskela@suomi24.fi>
 <DNH3GZPL5T4N.FR3ZDZFQKBDA@pbarker.dev>
 <94bd4607-7bc3-41f6-90dc-823852098a32@vaisala.com>
In-Reply-To: <94bd4607-7bc3-41f6-90dc-823852098a32@vaisala.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 09:16:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252609

On Thu Dec 10, 2026 at 2:44 PM GMT, Niko Mauno wrote:
> On 12/10/26 3:41 PM, Paul Barker via openembedded-core wrote:
>> On Fri Dec 4, 2026 at 6:30 PM GMT, Esa Jaaskela wrote:
>>> If the image content stays constant and only the CVE databases change,
>>> which the AUTOREV in the sbom-cve-check fragment makes common, the
>>> do_sbom_cve_check task runs again in a new build while
>>> do_create_image_sbom_spdx task is not re-run. This in turn results in a
>>> failure, as an SBOM with the full IMAGE_NAME containing the timestamp
>>> cannot be found.
>>>
>>> Read the SBOM through the ${IMAGE_LINK_NAME}.spdx.json link if it is
>>> set. It points to the SBOM of the latest do_create_image_sbom_spdx run.
>>> Fall back to ${IMAGE_NAME}.spdx.json if IMAGE_LINK_NAME is empty.
>>>
>>> Signed-off-by: Esa Jaaskela <esa.jaaskela@suomi24.fi>
>>> ---
>>>   meta/classes-recipe/sbom-cve-check.bbclass | 2 +-
>>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>> diff --git a/meta/classes-recipe/sbom-cve-check.bbclass b/meta/classes-=
recipe/sbom-cve-check.bbclass
>>> index 451595f1d7..3a9fb39df6 100644
>>> --- a/meta/classes-recipe/sbom-cve-check.bbclass
>>> +++ b/meta/classes-recipe/sbom-cve-check.bbclass
>>> @@ -14,9 +14,9 @@ python do_sbom_cve_check() {
>>>       """
>>>       Task: Run sbom-cve-check analysis on SBOM.
>>>       """
>>> -    sbom_path =3D d.expand("${DEPLOY_DIR_IMAGE}/${IMAGE_NAME}.spdx.jso=
n")
>>>       image_name =3D d.getVar("IMAGE_NAME")
>>>       link_name =3D d.getVar("IMAGE_LINK_NAME")
>>> +    sbom_path =3D d.expand("${DEPLOY_DIR_IMAGE}/%s.spdx.json" % (link_=
name or image_name))
>>>       run_sbom_cve_check(d, sbom_path, image_name, link_name)
>>>   }
>>>  =20
>>=20
>> Hi,
>>=20
>> It would be simpler to always use ${IMAGE_LINK_NAME}. Do you have any
>> actual use case where IMAGE_LINK_NAME is not set?
>>=20
>
> Hi,
>
> Regarding actual use case, we for one build with IMAGE_LINK_NAME =3D "" t=
o reduce the number of files published under DEPLOY_DIR_IMAGE, with IMAGE_N=
AME set to a value which does not contain a timestamp.
>
> Also on related note, https://docs.yoctoproject.org/ref-manual/variables.=
html#term-IMAGE_LINK_NAME states "It is possible to set this to "" to disab=
le symlink creation".

I discussed this with Richard and we probably need to change the docs to
not suggest disabling symlink creation. We rely on IMAGE_LINK_NAME being
valid in many places, and we don't want to complicate the code by adding
conditionals to every one of those.

In your use case, how much do you save by clearing IMAGE_LINK_NAME?

Best regards,

--=20
Paul Barker

