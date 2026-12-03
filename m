Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11503.1796295142071163127
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 02:52:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=Yzmd7Mxg;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C8E19201E6E;
	Thu, 03 Dec 2026 11:52:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796295139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ewa+QcwhMe5jCwmVpiKq5doxdGww8VkBffGKhCxV4jM=;
	b=Yzmd7MxgqWqRRp92JoX/Tszanl3U4/Sivt2KRR45voxZDC7t7nQBPni8RaqYfYjXdAlO9o
	6FK5gP1+4YeiWlYSEJyVfV+R6KO62SY+Bcc+BRP+5NWMrapshuDM+Hss1msRWE9Lq+7ueB
	IW+S1t+Zxg6iSuo8/7j8k7EU4yNOq9gNUJbVgruE4Ftg2z+vt/kTu0JpcIWIX3i+WbO6+z
	uNahR8uqwzrc9S/ZqDibVQAnjIzkSqQ6459j2ByMYIXpM30LmBzQx2WjnrLmWq8URlQ3vg
	6q81AYrW7dytsy2oxQ2lxzy3/6QgX11L2ZzgYz7zz/MbP+nHG+qmb3H4XxrudA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796295139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ewa+QcwhMe5jCwmVpiKq5doxdGww8VkBffGKhCxV4jM=;
	b=Uz0qACLkd68oBX1PUEZ6VPmkXz1aUM/K1JSPtGYMgKnXoCSgFAE0229LTXwik0OicG7SVB
	Amq6KqIn4ZCMPeFT0NnyKtXJEHpgTfY6lxBgp+VjaqgGJqiNS9pbKnPng9YYdCaL2K3M3V
	fz0onUQtb1SC7EvGvGxghpe9jRIE1+0lmzSBmTSrdTfbfWRVP59QV+drf4VkEVGlV31Iu6
	UaB8p2poUU8Yvz927BvYJQ4zCpEeseoHDg5vlpVONHsDqBCAzsjDOP2ZBSG896Y9kZ7q4E
	qhtcYjwD0jYE2v+iV9mCl8HMmq8ToRCTsRbfltdnIX/RhLS3ZBng2qFHvb+7Mw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796295139; a=rsa-sha256;
	cv=none;
	b=IL4Ucuw0SKc70LROfQGkQGSg5DXsxCemqSiLGUIhWaYkgtA1siQOTvM/6JQJGATYYspX/O
	uJzfMINbQW6XaatplsF9W4osD6LSEOl35fMgnxuJT1kSAq+zN5wZn+fibNSbxHx6qmN2gj
	2XVu0vPIFgNlrg9cYUoe9Gg8WYQTCDvK5IBpOS3FVjbIkcZiajLE+wOCP2Hbol88L+r8yX
	r1RNpwTPFsi9ZInGTDV5sul/o4BKPATynC/eMEEf0mKrd2eMedvpekT3wav1qbSSQmzLut
	Z6ihaCu1tow5s8oa6d5xVJP0NVnu3U+WSBrSf8tZnoSfOkY9MfojRL1/Ln//sg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id A8BA71BF334; Thu, 03 Dec 2026 11:52:19 +0100 (CET)
Date: Thu, 3 Dec 2026 11:52:19 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: openembedded-core@lists.openembedded.org, yocto@pengutronix.de, 
	Marco Felsch <marco.felsch@gmail.com>
Subject: Re: [OE-core] [PATCH] rust: enable fully static linking with
 TCLIBC=glibc
Message-ID: <z5tkdzvhfzwrvkuu6uhkyt44t2mnehuhjexkevbeaelibz73dd@paycntgehwmn>
References: <20261130-mfe-rust-static-glibc-v1-1-5c24d978d5ef@pengutronix.de>
 <DNAW356KT35W.ANDV5EU04RRO@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNAW356KT35W.ANDV5EU04RRO@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 10:52:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251883

On 26-12-03 07:38, Mathieu Dubois-Briand wrote:
> On Mon Nov 30, 2026 at 9:29 PM CET, Marco Felsch wrote:
> > From: Marco Felsch <marco.felsch@gmail.com>
> >
> > Rust binaries built with TCLIBC=glibc and -C target-feature=+crt-static
> > were still dynamically linked, because the generated target spec only set
> > crt-static-respected for musl, so rustc ignored +crt-static. Upstream rustc
> > sets it for all Linux targets (base/linux.rs), so do the same. No other
> > change is needed: with crt-static the libc and unwind crates statically
> > link libc, libm, libpthread, libdl, librt, libutil, libgcc_eh and libgcc,
> > which glibc and libgcc already provide in the target sysroot.
> >
> > Rename rust-static-musl-test to rust-static-test and RustStaticMuslTest to
> > RustStaticTest with a musl and a new glibc test, as the same check applies
> > to both.
> >
> > Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
> > ---
> > Add the moment only musl supports static builds albeit everything is in
> > place to static link against glibc as well. Of course the static linked
> > binary is not as small as musl builds, but a BSP can avoid multiconfig
> > setups.
> >
> > I've tested this with rsinit, a Rust based initrd application which
> > requires only a dm-verity params file in addition to the static linked
> > Rust binary bundled as CPIO.
> >
> > Regards,
> > Marco
> 
> Hi Marco,
> 
> It looks like the added test is failing on ARM host:
> 
> 2026-12-02 22:03:55,845 - oe-selftest - INFO -  ... FAIL
> 2026-12-02 22:03:55,845 - oe-selftest - INFO - 1: 49/54 804/840 (46.30s) (1 failed) (rust.RustStaticTest.test_static_glibc_linking)
> 2026-12-02 22:03:55,845 - oe-selftest - INFO - testtools.testresult.real._StringException: Traceback (most recent call last):
>   File "/srv/pokybuild/yocto-worker/oe-selftest-armhost/build/layers/openembedded-core/meta/lib/oeqa/selftest/cases/rust.py", line 184, in test_static_glibc_linking
>     self.check_static_linking("glibc")
>   File "/srv/pokybuild/yocto-worker/oe-selftest-armhost/build/layers/openembedded-core/meta/lib/oeqa/selftest/cases/rust.py", line 167, in check_static_linking
>     self.assertEqual(result.status, 0,
>   File "/usr/lib64/python3.12/unittest/case.py", line 885, in assertEqual
>     assertion_func(first, second, msg=msg)
>   File "/usr/lib64/python3.12/unittest/case.py", line 878, in _baseAssertEqual
>     raise self.failureException(msg)
> AssertionError: 1 != 0 : bitbake rust-static-test failed:
> 
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/23/builds/5420
> 
> Can you have a look at the issue?

Sure, already did and will send a v2.

Appreciate the heads-up :)

Regards,
  Marco



> 
> Thanks,
> Mathieu
> 
> -- 
> Mathieu Dubois-Briand, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
> 
