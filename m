Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12018.1796829046037482392
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 07:10:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=cDDNtoTP;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B8AD4C08C9F
	for <openembedded-core@lists.openembedded.org>; Wed,  9 Dec 2026 15:10:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7AA73601DE;
	Wed,  9 Dec 2026 15:10:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F2AD111ED1AD4;
	Wed, 09 Dec 2026 16:10:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796829038; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=QuOO58uCZX6JPRj4M/rbeP/KEuuvT09+TTp4fRmF0cU=;
	b=cDDNtoTPhBx7jQRPcNXAp9vHLC8cxGOIT4XFT7sh8nDtB0s5V2ozb52VG1GR7h/F1n6sGT
	m8M/E/3jqWQ+t2RC2M/VkcZUh6k+4AF809hWwuGLshf48eJah23jAD0iK+3tv8nbNqhsr8
	ooRtZ/pcfCrugoau/7wtZgovJ727fau4RN5llpm1Dprmy1eIcCefxzvkU42m4S6AySmdch
	1/vIQiInPtmW2qS4bP4GbSPqgl7XXirHtNC/jfM6HD4vW0poCEi1Jiog54lb9Na95UdDSL
	HJ0vuxDMTxVoIbYtKst+DX9kQo0+RE6XC3ufGmY68/GSSc9pg7XlnJR8urOwsQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 16:10:36 +0100
Message-Id: <DNGAQFV48S6J.1K9MNFMVIRKLK@bootlin.com>
Subject: Re: [OE-core] [PATCH v2] flex: upgrade 2.6.4 -> 2.7.15
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Jaipaul Cheernam" <jaipaul.cheernam@est.tech>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261207063214.5535-3-jaipaul.cheernam@est.tech>
 <20261208085939.16225-1-jaipaul.cheernam@est.tech>
In-Reply-To: <20261208085939.16225-1-jaipaul.cheernam@est.tech>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 15:10:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252391

On Tue Dec 8, 2026 at 9:59 AM CET, Jaipaul Cheernam wrote:
> ReleaseNotes: [1]
>
> Dropped patches, included in this release:
> - 0001-Match-malloc-signature-to-its-use.patch
> - 0001-ax_prog_cc_for_build-Support-ac_-cv_-build_prog_cc_s.patch
> - 0001-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch
> - 0001-build-tests-add-missing-parser-scanner-dependencies.patch
> - check-funcs.patch
>
> Dropped patches, obsolete as upstream code changed:
> - 0001-Emit-no-line-directives-if-gen_line_dirs-is-false.patch
>   (buf_linedir() was removed, line_directive_out() handles it correctly) =
[2]
>
> Replace 0001-tests-add-a-target-for-building-tests-without-runnin.patch
> with "check TESTS=3D" in do_compile_ptest.
>
> New ptests compile scanners on target, so add the toolchain to ptest
> RDEPENDS, install FlexLexer.h and fix the flex path in test-yydecl-*.sh.
>
> stage1flex runs on the build host with the target /usr/bin/m4 baked in, a=
nd
> flex 2.6.5 dropped its $PATH fallback [3], so pass M4=3D<native m4> to ma=
ke.
>
> Drop M4:class-native, as ${bindir} already is ${STAGING_BINDIR_NATIVE}
> for native.
>
> License-Update: copyright years and skeleton exception wording updated
> in COPYING, no license change. [4]
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> Testsuite summary for the fast lexical analyser generator 2.7.15
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> # TOTAL: 288
> # PASS:  288
> # SKIP:  0
> # XFAIL: 0
> # FAIL:  0
> # XPASS: 0
> # ERROR: 0
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>
> [1] https://github.com/westes/flex/releases/tag/v2.7.15
> [2] https://github.com/westes/flex/commit/64cf0328063cd97dec09536a8f2bb35=
ce7350ffe
> [3] https://github.com/westes/flex/commit/dada40b50f6b5121ce439245815216d=
52afb537e
> [4] https://github.com/westes/flex/commit/b7bc5ab40bd33d94d0d869ab03984d0=
d171b674b
>     https://github.com/westes/flex/commit/1cf6161e2f831836609c578e018720c=
554e16fe3
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---

Hi Jaipaul,

Thanks for the v2. It looks better, but now we have reproducibility
issues:

AssertionError: The following deb packages are different and not in exclusi=
on list:
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/deb/./x86-64-v3/flex-ptest_2.7.15-r0_amd64.deb
The following ipk packages are different and not in exclusion list:
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/ipk/./x86-64-v3/flex-ptest_2.7.15-r0_x86-64-v3.ipk
The following rpm packages are different and not in exclusion list:
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/rpm/./x86_64_v3/flex-ptest-2.7.15-r0.x86_64_v3.rpm

I can see two issues in diffoscope output:
- A test-suite.log file that contains the worker configuration.
- A Makefile with different CC_FOR_BUILD values.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5529
https://valkyrie.yocto.io/pub/repro-fail/oe-reproducible-20261209-zdltupt5/=
packages/diff-html/

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

