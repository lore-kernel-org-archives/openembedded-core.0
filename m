Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10184.1796728288530357826
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:11:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=PGpcHHad;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3588106f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 03:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796728287; x=1797333087; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b2ddyuODl2eSXVrBXEP/VRQQDQfXz5DBmXgott6ASpk=;
        b=PGpcHHaduxoKKe8KqUInmUowOmUisu2OhnYEHVAXsW9ePAWptyZ3NIcKUIIOEaIGfn
         WRy55CwWhaYuR41tlqdupvSRIZ8Lkns0gkTH9PWXW/3UXt5B7kqVI8pcc3SfMA11bVm6
         ObPm7nvBfgcK77jelLwC4h3c+NwyjP4p5XrfvaFpuaurwbwjA27JjHRO4mQ4Q1ewyQ1K
         WzfgPVuFZ/3eplhxPVpqhbSrl6MklDu9l0UOA4tFDKALNdPSf1ytj11m2AuNthgngFKm
         lzOZnjwWQWXzjnsgAzRWRMEIpmUSPEslRyC1R9q3Yye59DVk66tt5C38/7BRlBSsfq3T
         fBCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728287; x=1797333087;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b2ddyuODl2eSXVrBXEP/VRQQDQfXz5DBmXgott6ASpk=;
        b=17eaoPAXNM8bHvdry2rV7p8aoy0S5u2+RFAg0+Up34v0jiDlg4FPN/1OpL7k3ijepu
         Yso7DnVHHLlVItAiJqzioUItHZWni2T+UQjKWi0wX/taMkwuGfkaholFqRuupbVPKnRe
         gmqH5MbSdkwaisAsQ1546NW5K5gxKbgx85qI02SS31u0pl13SztaNBN/CFd7H3wET/cH
         Z8sXKUesfbo19MaL+mwiKS4C8cQJaiCJjgP26GtqrOYfVNQ0whwYiglnxiJPp1sEbC0x
         94r8zoHfX7Sjzhe0tJ9eWj+iXf9Y1ftEsnQlXkdPWgdXLBmK4G8P/noouwpCYhqoMnHT
         pl2A==
X-Forwarded-Encrypted: i=1; AL+hErEQu0SedP2O9sEoCgNjMPybXPjd9mf/Tx0HjZC7fIPms43h8K9omGtYQcsio8mk5fDJpiPx6UXFKocWyu9YgzXteQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG2zpOk5CmbJaPMN59JQ5IZz6xbdClTapoksj4arnnPa8tY9CnO
	zZvIaZHpV2A7g8zd/fBv/8tk7ZgmT/dL7ZZx9G6egIOHtNmvDty5fKaXeOrQXsLu8GI=
X-Gm-Gg: AZFdTZe0o5+UP+6tZ7k2KB4mez6TYhSB9MvB/TAPN4l1bi1pEA/D66dmklZmUDBbBeJ
	uvLZp3Wq2KlZTrgBy4dFKUqV0iSiH084F1qQKwWosqYl/0sAzWozVj/6aCUvOemv+/jQojfZkFz
	l/Uct1gA/8pe6veSLtEzXymsoLpBeWweBNKp0zOld15Vln84naKeFz7mUCXK8NMExdOzOwnTMdb
	pyTEn+7Bya5dfwJq749hQ9Is6iWSoZ/BiJC+FxfTRkAhsmBwhQPyZcqYPej59v26itLAAsXdk+n
	t7tdzQby9O7IQJJ1+c3H2leAm36dA1Fut1FnpJfeEc1FpehpuMtgOFxgKysFSo2DfUx0aLYkMM4
	Z82lpmBGxfit8UBlm5r1lryBz/f01cIfH0q69KdO8ZElNZJGtSLWSY2sirRcm3CiAU60BRvEXgY
	k92mZtjCe98qOtEl9ZyczoXHqguI8VZ/o8xu/M/ODChD8dV/D9u5YBHHF164OOFwUi0ITgRhKmu
	1smH+GgWeZRY+o4M3YkbIXeifVlJFNHn3CIUzn+oE/hTsoiXxmwKU0jOyBjFdfvs/2C+IeKCk0d
	rdsc77K3dYpCktGODvOVMBQ9FwSq94DJfQZm/6CXNUjEopFNfbKnoaV+c+kGvej3JCwWFutvPq/
	Z7iVvxjDRA7cnlFm6
X-Received: by 2002:adf:e009:0:10b0:4aa:5396:a792 with SMTP id ffacd0b85a97d-4d1e974de7fmr18955086f8f.23.1796728286892;
        Tue, 08 Dec 2026 03:11:26 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm31199062f8f.7.2026.12.08.03.11.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:11:26 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 12:11:26 +0100
Message-Id: <DNFB0RTM2V0A.25W0IWLTUUCXU@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH 01/10] openssh: Fix CVE-2026-106584
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <hthakar@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261125054711.2691239-1-hthakar@cisco.com>
 <20261125054711.2691239-2-hthakar@cisco.com>
In-Reply-To: <20261125054711.2691239-2-hthakar@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:11:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252257

On Wed Nov 25, 2026 at 6:47 AM CET, Hetvi Thakar -X (hthakar - E INFOCHIPS =
PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Hetvi Thakar <hthakar@cisco.com>
>
> This patch applies the upstream fix as referenced in [2], using the
> commit shown in [1].
>
> [1] https://github.com/openssh/openssh-portable/commit/aef20dfe30e68a4699=
11a229b9117e7134766311
> [2] https://ubuntu.com/security/CVE-2026-106584
>
> Signed-off-by: Hetvi Thakar <hthakar@cisco.com>
> ---
>  .../openssh/openssh/CVE-2026-106584.patch     | 39 +++++++++++++++++++
>  .../openssh/openssh_10.3p1.bb                 |  1 +
>  2 files changed, 40 insertions(+)
>  create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-10=
6584.patch

Hello,

For this whole series, can you look at the similar looking series from
blacksail and the reviews I did:
https://lore.kernel.org/openembedded-core/20261124105533.348654-1-asparmar@=
cisco.com/T/#rb983fd8c30b1545ec481e31e383697b2f9d420ce

If nothing applies, please answer here so I can free this series for
review.

Thanks!
--=20
Yoann Congal
Smile ECS

