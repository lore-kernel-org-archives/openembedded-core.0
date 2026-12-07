Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15454.1796647972917566786
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 04:52:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=jO98i5M6;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AE0BC1A19B9;
	Mon,  7 Dec 2026 12:52:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7CD9C602E2;
	Mon,  7 Dec 2026 12:52:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5235A11EA15C6;
	Mon, 07 Dec 2026 13:52:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796647966; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CLHMQj1fyC9SlyI6jg5cv5onNG/o09ALF2zSHptYHXk=;
	b=jO98i5M69YQzfZLpWt3SwgGJo4irqFC6ujAw3CCZ0GM/KQmUvOeGZ/gUZ9K1nF5p/1T99L
	od0m+ccFl3DcnQExofol2h0EP/Iu0JDng2Pvn0HRK8JDTw+Kquql3ozHlCoNKvR1DI+eJR
	SIyc2NaU61hVo9P766wsMmEt22Sx/XP6EF7NxhJFXRkoiszMzPuj8EVkZfNVWnpD0y3yVT
	Fb77g/e9LS0KyHVrwN5o6boz/xpkwfWQSIdY0MPEMhTbypLEFh+RzKxJvS0LC8P8gPn/+/
	FEDwyumqqE6NN5oRxWvEU0C00f7SCSyHwGUG0DR4kCbX6guNFx03JDNHnBfJBA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 13:52:43 +0100
Message-Id: <DNEIJS56XRU9.1NE7N97D6AFC0@bootlin.com>
Subject: Re: [OE-core] [PATCH 2/9] flex: upgrade 2.6.4 -> 2.7.15
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Jaipaul Cheernam" <jaipaul.cheernam@est.tech>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
 <20261207063214.5535-3-jaipaul.cheernam@est.tech>
In-Reply-To: <20261207063214.5535-3-jaipaul.cheernam@est.tech>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 12:52:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252196

On Mon Dec 7, 2026 at 7:32 AM CET, Jaipaul Cheernam wrote:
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
> License-Update: copyright years and skeleton exception wording updated
> in COPYING, no license change. [3]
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
> [3] https://github.com/westes/flex/commit/b7bc5ab40bd33d94d0d869ab03984d0=
d171b674b
>     https://github.com/westes/flex/commit/1cf6161e2f831836609c578e018720c=
554e16fe3
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---

Hi Jaipaul,

Thanks for the upgrade, but it looks like the build fails on the
autobuilder, at least with the poky-altcfg distro:

ERROR: flex-2.7.15-r0 do_compile: Execution of '/srv/pokybuild/yocto-worker=
/qemux86-64-alt/build/build/tmp/work/x86-64-v3-poky-linux/flex/2.7.15/temp/=
run.do_compile.2111414' failed with exit code 1
...
| /srv/pokybuild/yocto-worker/qemux86-64-alt/build/build/tmp/work/x86-64-v3=
-poky-linux/flex/2.7.15/build/src/stage1flex: fatal internal error, exec of=
 /usr/bin/m4 failed
...

https://autobuilder.yoctoproject.org/valkyrie/#/builders/95/builds/5079
https://autobuilder.yoctoproject.org/valkyrie/#/builders/65/builds/5113
https://autobuilder.yoctoproject.org/valkyrie/#/builders/20/builds/5100

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

