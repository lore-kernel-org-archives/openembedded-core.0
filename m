Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51716.1797866311711918221
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:18:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm3 header.b=P8atV2jY;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=zXbIlVFo;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.147, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id C2A1DEC0248
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:30 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 10:18:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797866310;
	 x=1797952710; bh=0HpwvcUoC+8P3pnNOJDn9mp9jMxZD2IdfmnVy8nEaxg=; b=
	P8atV2jYRaakZEpcm4ZeNLOnykR9kdt0zzTH1rtAP6d68cHjhsvCyAwTaGW6bF+t
	l3h9KTrADMjL/pxEUfAY5wsLoAIUTj0KEewUjrhZP5ApIkPiNX4xkLXKIKp3EJ7c
	tBweK2WoSv07YN5+mbgxK71KXljsJxrFdlkicEUj/3ixRM+4BMyKL1JsgnKk1iUq
	edY2y0DyRwy1FrLf5yQzWUS4P9rOGEFMKFgsR6H4KYQK5x7kTZOsxp0ttSW3TS1d
	D5ZojQpLE9GjwkVShjkfKX2JUjq+NXvtCUmYKUQYKIhjz4U8OgOXhgeFIHdpn9B9
	Azhk11Sr3rUHcfdbrZCbLw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797866310; x=
	1797952710; bh=0HpwvcUoC+8P3pnNOJDn9mp9jMxZD2IdfmnVy8nEaxg=; b=z
	XbIlVFoTOS5BVf3RLuMtVqRy026zXG55rTCN0DzCKp/KZ3pf446r7qQH5DLM33LP
	NwqVtlAsmoKTZCe1Xktlk3rSbBGi5JzJ08MHnYbpCDsBdUruHe5nCFX+O8gIUUGK
	eNQmyLQIfr7NZS48DRPCUm5/9iOZFEXMVMAZpeFfASL10Aq4fT4EM3YmEeQMwqMK
	0A5X2PuKN2hzC5wOnVNuLfE77Seok2ZpX5MhAEh+LQbjt1Tw9GKMD0xlN29NsqxX
	WIXiHdao1KrRaxXLKqoCKMHFC4scXmwB8owf6jh8n6MhOr1Pl51Fo6RQjVqJU2Ev
	Ofp1kuEMMnzfeqKXVG8RQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797866310; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm3:rsa-sha256:d+w20oQ/vKhKw2iovxAMQZlnM2XhoxzuB8RV+SG6gaj/mJr
	G4aC0NxLc0xOgduNPfJhbBQj5bDi3hFreY5vN+YLkA9rjT2H3f1EFmYdMZubCKhF
	xSF5irdKHfQ2rrCYuKs8budSAQIpsAWyHmyrIZU+Mjt6qjv4lh0OJ5wOj1bsVST6
	GjvnQ9CCX432XoiFdB8tCAKfvIG6uFFZDkrhlZUhod1h1CQIxVf0H4K7DMDptdzj
	x/fRMFpyEovPymnJMv7OH/NCmJyxLpGX/2Etu4AGWa3wn3oReB5I9iM/23BxH1Rz
	DHB3R9NWo11we7TGx9qvVsdMCv9qmRwWy0iPqhg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:B/4+Ovr0rLFZ5vtJtQrUUyZf/HqxUOGBMb86vTeizlE=:eYrUEb3gn2qnhXuKfUP7G1FMzFSoLNeaPuMpIB1y7w4=;
X-ME-Sender: <xms:RkMpa3GsN0s8Se9SdjcGhBwFxJ2m-Kek5__EizauOP3g2kN2_Eyd-w>
    <xme:RkMpa7PY-hw3f0Q2u62pzv6cOu3bc17YGXchzzWApHGAtL_qB7xT_b11s1CwN8e7j
    fKF6fxmDL1f2gwCzMyRqsbnDK6BEO0nLbsr_OugtnBGrVhA06gZUS1o>
X-ME-Received: <xmr:RkMpaxeplVfleCqfHvcWY2jD0rwMT2i3lPRduSieBfQaxHovw8m8S2x8L6RsPd6Yu87M5n7S8TCfTSZMaOOzsmgsnQ>
X-ME-Proxy-Cause: dmFkZTGV/aDBOML4Wy7pfiOsFtUy3PS278E3VPfXNFVUydkmRr5MnP66CZtoeiKHSPbw9q
    IjEssRZExUBiNY4Gtb4+eYtAD91g/BiHJoDj8MIVJn8k+t3eoNERtJhqZDN9JzvnQhteSE
    kvQOIKOl8kdTVaFutou1iNHILvcildbWZN50i4XeV/TJo8SDXB9Wo+6f59JXmd27aO7Etn
    tN9TWaE4Y+E2+hotU6XI5rL6MMK51apT1BMHI8C4BasBfU961O0jlGvYZiyM7tarC57TW0
    wGIwUmjlJG7S5jxDxdu3UZ6Xa86h5yJC0zTYlgdJ7xUIwFeLWiH2QU87EvgzU6figtkmD5
    +r6qVWK5u6vDMXbpxwWOqVrghKn4zn/s1CN/SMSpCT56+7iXazEf27seGU4at4EV4/bjWR
    GAtJ3CDWX6GROu6vweRc9H2jaBhTFMc2m6qFcvuTms4a2kxU+pDsifnWygnwhk7zL0zkS4
    7ElM2r3cDc9Ew0aMymuFGrHni37trcRP8GxA85M8YhLvhjnjdvfd7+df8eLSaCxnESnYjT
    JCdszUq51UgM8OjY1EW8730xMxxRWSTDyNBNgYEvK1fMFxpa6doocrkjPIQR5rryl8uLf+
    p5cVTvFYsyZMwpofsTxPQ1esemJoVRKwlpXzZWlvD8UB9saUxZpedK2EZiIQ
X-ME-Proxy: <xmx:RkMpawvTeBmgl9KGQcobQWz3MdU43VXOu9_VkHKIDy0CmgghtOqfIQ>
    <xmx:RkMpa6l6R7O9GWcctMXICzsxUqCkkhYbCW_1D2tTjBGLi0nnfsfDGQ>
    <xmx:RkMpa6xpazPMTTo4Arf2y_c3RcyjgA2aClUtcJX9SerLusBcILl7KQ>
    <xmx:RkMpa0POdU4U9ykdhlgnqXfaPFfaKca98tnP4jWNITM3Uss7E-YxSA>
    <xmx:RkMpa_IBtj_SXNo-g7VGni36kmr4lfZIn9TuKH1frgHdXEg2sMNOqN0J>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 10:18:29 -0500 (EST)
Message-ID: <84434919389638189fe12b7f6ee2841aef58dc37.camel@pbarker.dev>
Subject: Re: [PATCH 1/3] busybox: fix CVE-2026-38752
From: Paul Barker <paul@pbarker.dev>
To: =?ISO-8859-1?Q?Jo=E3o?= "Marcos Costa (Schneider Electric)"
	 <joaomarcos.costa@bootlin.com>, openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com, yoann.congal@smile.fr,
 fabien.thomas@smile.fr
Date: Mon, 21 Dec 2026 15:18:28 +0000
In-Reply-To: <20261217164313.2858659-2-joaomarcos.costa@bootlin.com>
References: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
	 <20261217164313.2858659-2-joaomarcos.costa@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.52.3-0ubuntu1.1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 15:18:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253482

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
> [1] https://lists.busybox.net/pipermail/busybox/2026-June/092351.html
> [2] https://nvd.nist.gov/vuln/detail/cve-2026-38752
> [3] https://security-tracker.debian.org/tracker/CVE-2026-38752
>=20
> Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
> ---
>  .../busybox/busybox/CVE-2026-38752.patch      | 85 +++++++++++++++++++
>  meta/recipes-core/busybox/busybox_1.38.0.bb   |  1 +
>  2 files changed, 86 insertions(+)
>  create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.patc=
h
>=20
> diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-38752.patch b/met=
a/recipes-core/busybox/busybox/CVE-2026-38752.patch
> new file mode 100644
> index 0000000000..a1f6d457a0
> --- /dev/null
> +++ b/meta/recipes-core/busybox/busybox/CVE-2026-38752.patch
> @@ -0,0 +1,85 @@
> +From e06931d982c4e681fe4dac9da94f34f09c95e137 Mon Sep 17 00:00:00 2001
> +From: =3D?UTF-8?q?Jo=3DC3=3DA3o=3D20Marcos=3D20Costa?=3D <joaomarcos.cos=
ta@bootlin.com>

Hi Jo=C3=A3o,

For all 3 patches in this series, please could you reset the 'From' line
in the patch files to match the original author?

Best regards,

--=20
Paul Barker

