Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.103580.1797350921624855625
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:08:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=23CQXlAf;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7BC0B1A1ADC
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:08:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 508EC60080;
	Tue, 15 Dec 2026 16:08:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C7DF3103C17FA;
	Tue, 15 Dec 2026 17:08:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797350914; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=oxUoot+wm3PDoJDKG55HFw1JkSXz3ve5+kXo89+Rh8U=;
	b=23CQXlAfGZS+tHACnVkUTjH4XHYMfIgHJMxXq/SPYpkdioEOZQmJvGO5XJt9lS6rSv/7lR
	JCnm7mTesTSgPzUmNhxiabbvU92tOdQXcaydLlz4XILDAatdrFBBM/B3sTut0dpLCssRIX
	037rW1/P3gTFCy1XL/G+vQIOFGHXwpp/aYdj9TUogiwE49BMCyV8lwcXNW0hXDj1/QBNnT
	RKw85u5UZMw65atuqG+xsW/Wcm4Vfdw1PINXSDxsSCqBH/5k0iOrARlWco4D/iVGlZdMtv
	NqB5XxIew0xrHn73BoWabjoueCBLjil+rxlzHsiL3JxLa9h3kH6LBUKc0dQEQw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 17:08:32 +0100
Message-Id: <DNLFQ2KNPZPQ.9VBCQHTTFL64@bootlin.com>
To: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 2/6] kea: run kea-dhcp4 unprivileged and
 harden the service
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
 <20261214-harden_kea-v1-2-a58c9f20f03e@est.tech>
In-Reply-To: <20261214-harden_kea-v1-2-a58c9f20f03e@est.tech>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:08:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252922

On Mon Dec 14, 2026 at 2:48 PM CET, David Nystr=C3=B6m wrote:
> Like Debian/Ubuntu, run the server as a dedicated kea system user, added
> by the recipe, with only CAP_NET_BIND_SERVICE and CAP_NET_RAW as ambient
> capabilities, and use a kea owned log directory. On top of what Ubuntu
> does, the capability bounding set is limited and the service gets a
> read-only system, private /tmp and /dev, kernel and cgroup protections,
> NoNewPrivileges and seccomp restrictions.
>
> The config-write control command writes the configuration to the
> directory of the config file, so make /etc/kea writable for the service
> and, as the server runs as kea, group owned by kea with group writable
> config files. The config files, which can contain database passwords
> and TSIG keys, are no longer world readable.
>
> systemd-analyze security exposure: 9.6 -> 1.8.
>
> AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
> Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
> ---

Hi David,

Thanks for your patch.

> diff --git a/meta/recipes-connectivity/kea/kea_3.2.1.bb b/meta/recipes-co=
nnectivity/kea/kea_3.2.1.bb
> index 3e98e33433..b5d84508d9 100644
> --- a/meta/recipes-connectivity/kea/kea_3.2.1.bb
> +++ b/meta/recipes-connectivity/kea/kea_3.2.1.bb
> @@ -22,7 +22,7 @@ SRC_URI =3D "http://ftp.isc.org/isc/kea/${PV}/${BP}.tar=
.xz \
>             "
>  SRC_URI[sha256sum] =3D "3478220be62b3aa361a2c7f97d5d2989b934f7864e82d4bd=
17056e1e208b9735"
> =20
> -inherit meson pkgconfig systemd update-rc.d upstream-version-is-even pyt=
hon3-dir
> +inherit meson pkgconfig systemd update-rc.d upstream-version-is-even pyt=
hon3-dir useradd
> =20
>  EXTRA_OEMESON +=3D "-Dcrypto=3Dopenssl -Drunstatedir=3D${runtimedir} -Dk=
rb5=3Ddisabled -Dnetconf=3Ddisabled"
> =20
> @@ -32,6 +32,10 @@ INITSCRIPT_PARAMS =3D "defaults 30"
>  SYSTEMD_SERVICE:${PN} =3D "kea-dhcp4.service kea-dhcp6.service kea-dhcp-=
ddns.service"
>  SYSTEMD_AUTO_ENABLE =3D "disable"
> =20
> +# The systemd services run the daemons as this unprivileged user
> +USERADD_PACKAGES =3D "${PN}"
> +USERADD_PARAM:${PN} =3D "--system --home-dir ${localstatedir}/lib/kea --=
no-create-home --shell /bin/false --user-group kea"

Please add the corresponding entry to meta-selftest/files/static-passwd.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

