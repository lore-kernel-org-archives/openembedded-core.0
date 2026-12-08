Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8249.1796720087903232434
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 00:54:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=IUbyD56o;
 spf=pass (domain: smile.fr, ip: 209.85.221.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so2552849f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 00:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796720086; x=1797324886; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/+XUZm4SCQSppqVOcYfyR4KdgEB7abx8g2BNwL2n9M=;
        b=IUbyD56oFR1ii+f2gQev8UqrqmdvypIaeQT/wISCJADyevGwTD85QkVBr9Tz61i5Xn
         zs2JXGd+PPLO91Np1DyCPbRv5/LC5FdAN9hlfl06oa9HQRk9GdrCqp9MqPBrxKT0AMXq
         vLRk5L61bPdzNbsQvWeFbIfUrTPVLP2osb0fHV3Knc9Ha8z/ctGg0JxBRq6qsddbhzCW
         MPhpDa5gPkd+0AU30hiKu59/+FKomrMFQASUrMh5+WOb3MyLk2i/WLwSnfYh7vqwfbAk
         uCPVHijr2VW8T4dgZ/MOA4Dd1yZhtCPn0o7r9uzIBgepPu0fej/ro9FUoBdtQ+fIHi0Y
         k4YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720086; x=1797324886;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T/+XUZm4SCQSppqVOcYfyR4KdgEB7abx8g2BNwL2n9M=;
        b=co4kNqWO/gKaH9xlhQpYX3vl3xOedQ4hwxriWWwHGx076MhAQP9JmytUyjHbkJ+dNk
         tOjgQR+pVv8sKfYA4ryxLk6vioOhSlJylcc6hz5LRSP7C+QXmGdcdToUdsUmq996Deg/
         kT6TP/IgWzmlwfEZ50fUuR6urGYQGBzCJUhmA5AzuEMTI0EgVEWm4MdWhI7emf2C5tr9
         rwXO5uHLWfHbs1xz+widbaJFtq1/AEX1nrM9GbG1L4m4TEM8R/4c5OoLKjGpemsmjaGC
         0aWpNgbsB5rQfmruv8ulLC05HvbYHlKsEwR4IyXAQCGiOKlOTdWgQH2xCcPSWRnoF4+R
         Hz5w==
X-Forwarded-Encrypted: i=1; AL+hErGBo1PPXDx73dSixGPBTwqlECpqOw+3FUXBN8bWx8VcOcSCW1wzFfWvllz3EZOQrRzqLDmy8XLhc3EhzHf6tiESgQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/fbaizOA2nnK935Or/twtaJR6F6ShIb9npHOP74Q6uzKUhIv8x
	KdrPc1Q33BdEwhKegxsaSAgBxqiz8ayN+VJl4rfV8NrI//K5L4IugQZsAiH0+WC3U8s=
X-Gm-Gg: AZFdTZfA2NMhg3uZWl6hibXsUfprCi6pd1d1s9eEIa+XpGtxDAQ8I2dPSEzz1UYh8WQ
	qjIGxTtLWQiEfvGGKTrh/kEodK1bfbQCUZZllQ9ZxlRmSeJYSaek8R50OeXorYPollxbCtmI1yF
	LTtkGLkGBAoTlv+7eNB5tOg5wJhL9j73JpPDqRX2pjWfXUHNwHlNgObxzdz+/xD37K/+d8tOTRW
	+a8KvMEV+ylmvj8x0E+Sgb1DU4wo4iaOAxVoWFIbU6FYOOziKMN2uCQ5TE91fecz01OusUUk54W
	yGL+okMNeS0yTa4tQv+9CwWDQUjrHu70kUU9W3Bfeiz4mD7kHBN6Lb+BrU3T9+TuBWQ1u88Q6RB
	YFpGhjfYmph3/0V33jVm1S83ZVxQhtAhqyFWmwMWogekpuRgT3i9HcN5DedKvcntlwqfOJU9T0P
	nZLk3l+ny/od+0rmfraA4TP2ejRp+mWELwH3TOTYwVw7VenIJj2uCWNMKVpYKpZXg/dChliKB8n
	7xV1dJ5YMVIDhTk8F4DfoqRgulqJkm7PnRLKNA0KlnwNb50UJDN+/h1Texi0FRpo26GCnar+JCz
	ntKIQD9tjIUYskGf1u573EEMQ3m3dEhkBpzKTz4Uk7crQ6p735vuj+ZFDAWt2/EPdE0SI0elWxt
	Pt+ULL3HLhpsKmoHv
X-Received: by 2002:a05:600c:e551:b0:4bb:fb24:c508 with SMTP id 5b1f17b1804b1-4bbfb24c6dcmr104888815e9.11.1796720085923;
        Tue, 08 Dec 2026 00:54:45 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm28306380f8f.46.2026.12.08.00.54.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:54:45 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 09:54:45 +0100
Message-Id: <DNF844CSXC1F.3QJPSYECRHUFK@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH] sudo: fix CVE-2026-82474
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261124102013.846922-1-dkelaiya@cisco.com>
In-Reply-To: <20261124102013.846922-1-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 08:54:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252243

On Tue Nov 24, 2026 at 11:20 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHI=
PS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> This patch applies the upstream fix as referenced in [2],
> using the commit shown in [1].
>
> The recipe enables Linux intercept support. Check execveat commands
> and log subcommands instead of allowing this syscall unconditionally.
> Resolve directory file descriptors and AT_EMPTY_PATH to paths for
> sudoers policy checks.=20
>
> Apply prerequisites [3] and [4] for proc_read_link() and fexecve paths.
> Include follow-ups [5] and [6] to reject failed pathname rewrites and
> correct relative-path moves. Keep the upstream source changes intact.
>
> Also include [7] so a failed intercepted execve/execveat returns
> its errno to the caller instead of triggering verification failure.
> Include [8] to provide the return-value helper on i686 and s390x.
>
> [1] https://github.com/sudo-project/sudo/commit/71fbe42dcd5a1c8f799540583=
a2dfb2ae6221edf
> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-82474
> [3] https://github.com/sudo-project/sudo/commit/1a312af6348594df371e6088a=
eed99685977f575
> [4] https://github.com/sudo-project/sudo/commit/e822b729da31baf9154946329=
a9d6ef569f0d182
> [5] https://github.com/sudo-project/sudo/commit/d1121181a87b2b47b4dfbb2af=
42399fcc5f1e3cd
> [6] https://github.com/sudo-project/sudo/commit/02b14c043825b52be6cd537b7=
f11bd5e7e10512e
> [7] https://github.com/sudo-project/sudo/commit/3b1617ff2f17b962bdd1d1074=
bdccca030a9dbf6
> [8] https://github.com/sudo-project/sudo/commit/1815241c464259564541cc630=
6e12f2763691d92
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
>  .../sudo/files/CVE-2026-82474-dependent_p1.patch   |  93 ++++
>  .../sudo/files/CVE-2026-82474-dependent_p2.patch   |  33 ++
>  .../sudo/files/CVE-2026-82474-regression_p1.patch  |  38 ++
>  .../sudo/files/CVE-2026-82474-regression_p2.patch  |  32 ++
>  .../sudo/files/CVE-2026-82474-regression_p3.patch  |  72 +++
>  .../sudo/files/CVE-2026-82474-regression_p4.patch  |  34 ++
>  .../sudo/files/CVE-2026-82474.patch                | 616 +++++++++++++++=
++++++
>  meta/recipes-extended/sudo/sudo_1.9.17p2.bb        |   7 +
>  8 files changed, 925 insertions(+)
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-depen=
dent_p1.patch
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-depen=
dent_p2.patch
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regre=
ssion_p1.patch
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regre=
ssion_p2.patch
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regre=
ssion_p3.patch
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regre=
ssion_p4.patch
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474.patch

Hello,

For my own tracking: this patch needs that
"sudo: fix CVE-2026-82474 intercept regression" merges on master first.
(in master-next-success as of now)

Regards,
--=20
Yoann Congal
Smile ECS

