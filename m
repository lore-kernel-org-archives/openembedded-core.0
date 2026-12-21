Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51628.1797866052320573488
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:14:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm3 header.b=V3t1O5se;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=mNQCiFNd;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.154, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6D75314001E6
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:14:11 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 10:14:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797866051;
	 x=1797952451; bh=H3+wYenHt3GJ8+vUOcxFBAygHVrVRlYng7U/Y55owb4=; b=
	V3t1O5seoIdM+Q/FAZF3+djfx36Crw+/enJMyZDQonEmZLaY3h7oEQ9cYo1tCpWR
	naETUJIu6cRl7Gbn0i87pnQDKoymmon60eLqYp/3jnw8QZokocMe9SbrQzxy6hr+
	fd7onya17/zPtajMwLu/8M9kr/M8SgovjLXt9VI8HJlD4SQK+VWXKNiXDmEjV3uH
	dpucP0Wmm3JDauZzdxUX0pz0WIJMHdna/8FHinEQJIJJTqzs5UJJjSnfGJbzKZ+t
	1m2FXBVakaRvo8eHOLVVl4E6a8zWlsM3uAcdS7SrwhzreeOIFtTwz/3VxQU+hzFO
	H7kHZn5FmujjyvUIvpUe9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797866051; x=
	1797952451; bh=H3+wYenHt3GJ8+vUOcxFBAygHVrVRlYng7U/Y55owb4=; b=m
	NQCiFNdmfD6IaQ2ZvVwzuLzzgpQQt73VjoJXRiytWDv0geWXeOfIB/Toyswkw74N
	6JDT2nvSm+N9ySgrPyLm7hz4l0S5fbb9nr2XC+cIKpnNUuhssZ8bWjRNFTmPyOHE
	FZ+8WGPakrOLLzydTao/qpPPh0f1qk/A9xwpTMuaAi/6BJGlaFOc/BfvV4fVEvo5
	Pv7GlTqREKEAQeSxhMRWzzbK5CIxr8WUkChnn2UhU2xZ3HOC6UptQ1joKAfnyZYV
	5iWvdGYAu+clSdH4S4qyYhM6k7kaNZY7ipMo/6bKIfjkfovpVr/mSfIKF6cvpQoT
	7FfK4byXVe+GyrFtCJCGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797866051; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm3:rsa-sha256:eWY229kwui23ykmOti7qIjyt0bSWxFyOMNjfY3I9RTKLBAz
	I1FLPGQbpx8YxgHcNCu7xTJcQLgLKppcCu8zKpkTBIvzfzkVOmapQaSRKCtPIDPg
	8cADUSJANQFbtTNGhvzRTo5xnn+zqQOHXJftbxngXKMPxHEeB2nRA9sCIy95erim
	8KtSRDKBoyiLfOUpdS3vv6WJtnvS9r5ogWczE6EIC1zeSNnVGgVDXUUwANZK6qA8
	UotFSHPmOdjWv42F4zIdKpTBkg1H2hGW93p29pw30fRgAw71Ysg5zmmsi4JLhlgB
	llXq0lIl8Pd6a5gBi14qiphsfB5+4d7jNnZzP/g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:NHx3xWw13bRxkUV51B9D43yc5r9KMCPRhgQ5JwvB34o=:H3+wYenHt3GJ8+vUOcxFBAygHVrVRlYng7U/Y55owb4=;
X-ME-Sender: <xms:Q0Ipa3Un0DF_nUyeiYQ0EbLl_AniwYY4WWuw82NvDpHvoVpfS9GG1g>
    <xme:Q0Ipa2fRHCqCNiqWdb8sjrbyx6k4f3VV21MQ_tH_kjoin6pMVV4dGO_64NQvDxRNl
    cFtjTnukERmDE7dMLR34YuCer_iN7AbmTe0GGIXSopMGx3WYqUhkZU0>
X-ME-Received: <xmr:Q0Ipa7tFbtKWPp04lDzKCGQcglTk8IW-rTIl910WcOvvtKwMfSX8Q6TCoCi42KvQL3awKDpaSUDixRmFAwiNBQXxBQ>
X-ME-Proxy-Cause: dmFkZTGV/aDBOML4Wy7pfiOsFtUy3PS278E3VPfXNFVUydkmRr5MnP66CZtoeiKHSPbw9q
    IjEssRZExUBiNY4Gtb4+eYtAD91g/BiHJoDj8MIVJn8k+t3eoNERtJhqZDN9JzvnQhteSE
    kvQOIKOl8kdTVaFutou1iNHILvcildbWZN50i4XeV/TJo8SDXB9Wo+6f59JXmd27aO7Etn
    tN9TWaE4Y+E2+hotU6XI5rL6MMK51apT1BMHI8C4BasBfU961O0jlGvYZiyM7tarC57TW0
    wGIwUmjlJG7S5jxDxdu3UZ6Xa86h5yJC0zTYlgdJ7xUIwFeLWiH2QU87EvgzU6figtkmj3
    1t+0zya967qBGkDa7YdhZHqy6dV0fPf4XtFk+zXVpDS5OXQBxnOIQyXeLJKoyY8ty49Klu
    4Hguuc4TeglG4n2ktes8lrau10GErUpOyxiBumiznIdpkumsq+wFPKzJxvj0UzT8VC0pOt
    eACYcuaYIvkUKgy0BgpykpWGSCDcUANkrU7WageiPGBDLwtp1b4wjo0Iq+uUV+ghHk4IOK
    XOBKeCGCsJ+sWlRWhwlZZqZtSGiSiGvp/cptWtlmqYKqQl80dsVNTsShEKAcEmjScgMGtL
    uVlO9czW1U4fWUreIFwqFNqhUVU5n7iJNGaQjr1gTovJGtht5JHSHuX9W+iA
X-ME-Proxy: <xmx:Q0Ipa9_cnqOXf2HDOLlT0Ioq7zTZOQo_jlv3SzjLm9gsOKk0XDaiDw>
    <xmx:Q0Ipa-0hvplzTW9zp7dboze1Pod4x5Xd6M6wnnDB6hMD9sVDmkfmVA>
    <xmx:Q0Ipa6C55xgG7LqeZgQXDD51hGtYQs5NMxRFihH7DGnKVdbLLxkPcg>
    <xmx:Q0IpaycRKQGJQvjzzQHsNZneCy0SDNexQTD_JlBYKTlWdj21J33NaA>
    <xmx:Q0IpawajEmgDeGylgcKwuVdnQ_mthsHw34Z-C6XwwmcItGXN4aEqtX0v>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 10:14:10 -0500 (EST)
Message-ID: <86ed6547f01acffd0a83f0cc44d780c47b272df1.camel@pbarker.dev>
Subject: Re: [PATCH 2/3] busybox: fix CVE-2026-38753
From: Paul Barker <paul@pbarker.dev>
To: =?ISO-8859-1?Q?Jo=E3o?= "Marcos Costa (Schneider Electric)"
	 <joaomarcos.costa@bootlin.com>, openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com, yoann.congal@smile.fr,
 fabien.thomas@smile.fr
Date: Mon, 21 Dec 2026 15:14:08 +0000
In-Reply-To: <20261217164313.2858659-3-joaomarcos.costa@bootlin.com>
References: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
	 <20261217164313.2858659-3-joaomarcos.costa@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 15:14:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253480

On Thu, 2026-12-17 at 17:43 +0100, Jo=C3=A3o Marcos Costa (Schneider
Electric) wrote:
> A patch [1] to fix this vulnerability, marked as High [2], was submitted =
to
> Busybox's mailing list, but not yet merged.
>=20
> See 'Notes' section in Debian's Security Tracker [3].
>=20
> Backport the fix to busybox 1.38.0, and mark it as 'Submitted'.
>=20
> [1] https://lists.busybox.net/pipermail/busybox/2026-June/092352.html
> [2] https://nvd.nist.gov/vuln/detail/cve-2026-38753
> [3] https://security-tracker.debian.org/tracker/CVE-2026-38753
>=20
> Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>

Hi Jo=C3=A3o,

The upstream discussion concluded that this was not a complete fix [1],
though Sanghyun never sent a v2.

There is a new patch submitted upstream on the 16th Dec which looks like
a better fix [2] - could you take a look at that and see if we should
take that one instead?

[1]: https://lists.busybox.net/pipermail/busybox/2026-July/092395.html
[2]: https://lists.busybox.net/pipermail/busybox/2026-December/092703.html

Best regards,

--=20
Paul Barker

