Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20877.1796910111528266819
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 05:41:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=FnH8YECg;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=MRY5CwKR;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.153, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 683361400238
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:41:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 08:41:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796910110;
	 x=1796996510; bh=rBjH28NzCW9Ia1RM1/btKliv3O9m8xxRHWqG7+eZhko=; b=
	FnH8YECg4RKZhKn2+QYzOMH1ULzhp94fZkAmiaoHL4uZvlc6g4MAX6DpQbX54C9G
	AeY4b9M/79SDS6dAPNw87tzOvtKQG5N5aDSP69L7AZN5W+r6LVPyNLpUM4duT3K9
	orHAJ+art+Kr1+wz6dl0oAonrAuqZUXUYIDUL3brppmVWJUVcBE/drc81yNqD8AQ
	FUfpRp3QY/WLygISph5hG1AS49IYYU+Uj6c/Tin4OmwC1bXg/vT3fkYJCFwKWanX
	a0VkyC19SOMyac1xhH5QEiS+4X0OAmOMV8zZZ1vDh2xP56DZT5JIpVhsNgW64bNn
	ayenXMlsv1oPZHBTC1TimA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796910110; x=1796996510; bh=r
	BjH28NzCW9Ia1RM1/btKliv3O9m8xxRHWqG7+eZhko=; b=MRY5CwKR3hTihXVPm
	j5NZA2v3k9id6LsxsPAmGlNXDGGsauxD2UxM8k3JFdxfYQXX8jVqd9cNgdajOv/J
	NN8kvKk/WXpxfB2otDczn91QG5Dl0QB53MIE7OI8EcFAKu9UhP9cI1vJHh1VK7Tb
	Ex//jBd+M5CR0aqCrGzBVmwrfL0slPQN07fl68OcjoCOitgiQ0tPmrBMt5o2yaGM
	aF6mhGpcSddERu4Mq2XJMreeVtDQTfnYchjThOl8qvfI0uGQKrzvUiKZKWwbSDvB
	tucdKljz3eSW49TQpqT8W2+ylbof/EIFah40svAixBgyoOqMwcF8ROchtsB2hUma
	zAcKg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796910110; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:IYAP1oumvdRX1Y0jz/6w4gn7l5LKY3GFdGdbjBtuVtxEHlJ
	pxLRMykYNKYW0kiMrblk2ojoVMb7K10BXBcz0JV4qucYqu4t/hEiHSmIaTAYPyZm
	F5wLtxqQxJu6PTWiX+l14fdClqs2w6hcF41+NjboPQso4/WTDcfwHR8yk7JNhZDi
	kG408NQgjJHxgB+4RQ+8Kjixvu6rKYNAy7nEJrGt8N4B97rBovf40dtKIv+6AW0r
	cBifPXTVq7pOGPaINlhqLCJaQ8RQpklXHcIjj0utPJAZOJAqn8G6xH0js8SCdHl9
	5QAkrnW37CgT+SAafUMTOs0LyiEaAjWe67/sGsQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hUK35JBrKIFzVTabj7C4CQFcQBbzvF5XXLgjn2+DyNQ=:LsGpYXxX6GzTcg+sDEO3hb66uiMiUr+9KAXB4XBK9C4=;
X-ME-Sender: <xms:Hqwaa6eSt31NUstANS4GKVCSo16cCC90wpPQ2nJ7HGSqVeOD0wE4kg>
    <xme:Hqwaa6Mac1G5okBb705qA91HQabu5PpR5WVq1XHm7SI50kmFiSjJSxmB4_-n3OmFq
    EzFdrokG1wVURDevMu5l-E5ApH9VHkpVOD96xCQURNkz819muS3eS8>
X-ME-Received: <xmr:Hqwaa5K_fTTcDCueEUQQLlxrQFpZr2vp-govqW2un54FE6crki2vIRSuMiM6dc4XPReV1ZiM6LP2hP_dQCqGSBNri3wh>
X-ME-Proxy-Cause: dmFkZTEx0ZGfzN6NJWr4zKyWKhpkiY586CqWkZBuTLJPcFIDTyLYwb8b/gUmcJbSo7sOLK
    tMTyz6Kc31lrNPX1SfeDjtsYjMTCTiX4FO1e4R46GYlzt8HBm9c1Co6aEXCe43ozumRlTr
    pcTyhYNxSiTuAQCL2jOfx5D1Pj20A25kAuf/7dg7iGQYDRnrQErFRA8zbJG27k9z8AAkG2
    OjAyBty2jOSCQOSqgNPFMoIvLci0G1O8oOEgSIqYrdiuekubsNzQxHmVa6hJG7uVJ0fdx9
    JjK7A8MVHRsD/c/WaPIiZJxDTyggxnBlVEL1dsz2ifxBLvhVa4cDeRkZivBGgWnyo+7oCf
    L61HAXQob25NFOXjVJG0rHTvlfhpImJRl7HY5y2ELytMi7NlmvfJju5UjK1rUSuCQpMdgU
    85TETfuIOw2UtufT2WZ5lHMcLo01Ci38nVDn/OqTiQkRsyDScEXMVLuH5x634elkySQy3X
    XqlJGOXh8N4iYSTh9WTX7LbQrsegsxc+6D16tDYX8HnHI/UF4Cth+xvbVONbQZiNlLLfCJ
    nWaZuc1A2Py7gXR5gX8hJvbe69WU3RRhsm1kedOAIkBkXFEfANj0ChAI2cgxM2YaBnFw4L
    xLTURLRlERCNM0ooFsZp0TpOv7lfRLm7YzA2JlazhP7C6OlpLqL0Yt8nhkMA
X-ME-Proxy: <xmx:HqwaazEGGrLKrO5YAFm1TAewCdSnFydgMhsDjiGL1OUV31QYbmV9fw>
    <xmx:Hqwaa5Qml1PAWdtVbpfJBXEUGVaqYYEmc-wXbd2RVhZPWeuF4B_x4g>
    <xmx:Hqwaa3FQDOqocABN6sdEZbu6xLjBuuE0z9r7MemuIc0fgyyGU3hr7A>
    <xmx:Hqwaa994RLlWmX3baX_UsIpuLwIyOcbZFdFwqPjopOSatqVF6ASRaQ>
    <xmx:Hqwaay3dQl53AJfSSH0ppRBrXKvzzKtS04vhGd3WzetT0AQgNwUkQeZT>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 08:41:49 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 13:41:48 +0000
Message-Id: <DNH3GZPL5T4N.FR3ZDZFQKBDA@pbarker.dev>
Subject: Re: [PATCH] sbom-cve-check: Read the SBOM through IMAGE_LINK_NAME
 if it is set
From: "Paul Barker" <paul@pbarker.dev>
To: "Esa Jaaskela" <esa.jaaskela@suomi24.fi>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261204183008.1948784-1-esa.jaaskela@suomi24.fi>
In-Reply-To: <20261204183008.1948784-1-esa.jaaskela@suomi24.fi>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 13:41:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252518

On Fri Dec 4, 2026 at 6:30 PM GMT, Esa Jaaskela wrote:
> If the image content stays constant and only the CVE databases change,
> which the AUTOREV in the sbom-cve-check fragment makes common, the
> do_sbom_cve_check task runs again in a new build while
> do_create_image_sbom_spdx task is not re-run. This in turn results in a
> failure, as an SBOM with the full IMAGE_NAME containing the timestamp
> cannot be found.
>
> Read the SBOM through the ${IMAGE_LINK_NAME}.spdx.json link if it is
> set. It points to the SBOM of the latest do_create_image_sbom_spdx run.
> Fall back to ${IMAGE_NAME}.spdx.json if IMAGE_LINK_NAME is empty.
>
> Signed-off-by: Esa Jaaskela <esa.jaaskela@suomi24.fi>
> ---
>  meta/classes-recipe/sbom-cve-check.bbclass | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/meta/classes-recipe/sbom-cve-check.bbclass b/meta/classes-re=
cipe/sbom-cve-check.bbclass
> index 451595f1d7..3a9fb39df6 100644
> --- a/meta/classes-recipe/sbom-cve-check.bbclass
> +++ b/meta/classes-recipe/sbom-cve-check.bbclass
> @@ -14,9 +14,9 @@ python do_sbom_cve_check() {
>      """
>      Task: Run sbom-cve-check analysis on SBOM.
>      """
> -    sbom_path =3D d.expand("${DEPLOY_DIR_IMAGE}/${IMAGE_NAME}.spdx.json"=
)
>      image_name =3D d.getVar("IMAGE_NAME")
>      link_name =3D d.getVar("IMAGE_LINK_NAME")
> +    sbom_path =3D d.expand("${DEPLOY_DIR_IMAGE}/%s.spdx.json" % (link_na=
me or image_name))
>      run_sbom_cve_check(d, sbom_path, image_name, link_name)
>  }
> =20

Hi,

It would be simpler to always use ${IMAGE_LINK_NAME}. Do you have any
actual use case where IMAGE_LINK_NAME is not set?

Best regards,

--=20
Paul Barker

