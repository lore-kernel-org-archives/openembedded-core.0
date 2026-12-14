Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71344.1797239272270439607
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 01:07:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=vWEc1L3W;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4D95DC0A2B1
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0454360223;
	Mon, 14 Dec 2026 09:07:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F1A5011ED194E;
	Mon, 14 Dec 2026 10:07:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797239268; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=sgexBSy/l97KEh55AZ4nxQwInxEVTzsEvE21PWkYqCQ=;
	b=vWEc1L3WTffd/hyjO8lYRJYZm2L37INkWihYUcIC++qRa5m1Oj+Tn9iX/Tu30lDxFO9Fm6
	owbCO1qONhL4iyPK3HsDr0yLOorSfJZPOueSiRD9yBkF/G1nAEiTgxxKlF3xXdElT9vNF9
	80rKE9LLjk5oHr1NylutseXbnNjjgpK0vvbjVR0cIuiPQZ8VSeXJaciDB5GHJKiQYKrazt
	TcGduf1i23wGd8duLLcaXCqywNZnJNbXCUnWRuqxySagyM9Hxgu6tQr2ZRVYwfvOmWvb1g
	szs/UwS5CTGKONmpLs6dQbGzb92kbuUXSUTqnQWvcGvopw+sAHfANeNUEr02ag==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:07:44 +0100
Message-Id: <DNKC5BSNSMLR.2N2VZZL5JS0W2@bootlin.com>
Subject: Re: [OE-core] [PATCH v2 3/3] cargo-c: keep host-kind dependency
 metadata out of target -C metadata
Cc: <randy.macleod@windriver.com>, <sundeep.kokkonda@windriver.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <SunilKumar.Dora@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261210160420.2815602-1-sunilkumar.dora@windriver.com>
 <20261210160420.2815602-4-sunilkumar.dora@windriver.com>
In-Reply-To: <20261210160420.2815602-4-sunilkumar.dora@windriver.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 09:08:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252750

On Thu Dec 10, 2026 at 5:04 PM CET, Sunil Kumar via openembedded-core Dora =
wrote:
> From: Sunil Dora <sunilkumar.dora@windriver.com>
>
> Same fix as rust/files/0007-cargo-keep-host-deps-*.patch
> (rust-lang/cargo#17522)[1], for the cargo crate that cargo-c links.
>
> Without it cargo-cbuild still mixes the hashes of the host side
> dependencies (build script, proc-macros) into the -C metadata of target
> crates, so the symbol names depend on the build host. Only the paths
> differ from the rust copy.
>
> Same as with the rust copy, this one should stay as long as
> rust/files/0007-cargo-keep-host-deps-*.patch is carried, and go away
> together with it on the rust / cargo-c upgrade that has the upstream
> fix.
>
> [YOCTO #16376]
>
> [1] https://github.com/rust-lang/cargo/pull/17522/
>
> Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
> ---

Hi Sunil,

Thanks for the new version.

I suspect some changes in this last patch are responsible of some
intermittent reproducibility issue we can see:

AssertionError: The following deb packages are different and not in exclusi=
on list:
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/deb/./x86-64-v3/librpm-sequoia-dbg_1.10.3-r0_amd64.deb
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/deb/./x86-64-v3/librpm-sequoia-ptest_1.10.3-r0_amd64.deb
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/deb/./x86-64-v3/librpm-sequoia1_1.10.3-r0_amd64.deb
The following ipk packages are different and not in exclusion list:
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/ipk/./x86-64-v3/librpm-sequoia-dbg_1.10.3-r0_x86-64-v3.ipk
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/ipk/./x86-64-v3/librpm-sequoia-ptest_1.10.3-r0_x86-64-v3.ipk
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/ipk/./x86-64-v3/librpm-sequoia1_1.10.3-r0_x86-64-v3.ipk
The following rpm packages are different and not in exclusion list:
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/rpm/./x86_64_v3/librpm-sequoia-dbg-1.10.3-r0.x86_64_v3.rpm
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/rpm/./x86_64_v3/librpm-sequoia-ptest-1.10.3-r0.x86_64_v3.rpm
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/rpm/./x86_64_v3/librpm-sequoia1-1.10.3-r0.x86_64_v3.rpm

https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5567

The diffoscope output can be seen here:

https://valkyrie.yocto.io/pub/repro-fail/oe-reproducible-20261213-0f3f8klj/=
packages/diff-html/

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

