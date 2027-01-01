Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1241.1798794228895669622
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 01:03:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=vQGbxJyM;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B5599C63A0E;
	Fri,  1 Jan 2027 09:03:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A9758608D0;
	Fri,  1 Jan 2027 09:03:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8E9F311550051;
	Fri, 01 Jan 2027 10:03:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798794225; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hnv03gEqHwg0UijPDBiMSbOcImq7ueEx6l9JJtB9v7s=;
	b=vQGbxJyMg23FB2YuEiFl6eqHXT8+SgXcwu0NwLVA15tQ0YSWZLz7RSOlffJOFb5IMqCQQk
	j70IWEtyXbpv83lIN/IivdRwqdeXKyroSfE3BxU/EKWT00OOiWUhksq8dKnoW/OkPvWgw2
	yOPbd5zpGU3tcVucaGH+GJeC/vOIGi/rWnm5nOIYNiu3edtmnq+Nu4wn7g8Z4HRs/nf21m
	84Vpn9W7qwyHOZVnBDHiS/BLUkhvz3ZKUTWoNhZ0UZpArH2KNIloQ1lLYSFHxJbwC5X/gE
	h2WAPefBeGT+WyLGd58gMtWNCoiEkyqUs4mVxVwhA2s6Bg99yTVMwkl8nOGggA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 01 Jan 2027 10:03:42 +0100
Message-Id: <DNZNC1REJ5HQ.1HIHEA8OVV1XV@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <t.f.g.geelen@gmail.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] cargo-update-recipe-crates: remove
 unnecessary space
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261230143611.3456785-2-t.f.g.geelen@gmail.com>
In-Reply-To: <20261230143611.3456785-2-t.f.g.geelen@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 09:03:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253908

On Wed Dec 30, 2026 at 3:36 PM CET, Tom Geelen via openembedded-core wrote:
> This space triggers linters like oelint-adv as generally after a +=3D ass=
ignment you don't add the space.
> Remove it from the bbclass.
>
> Signed-off-by: Tom Geelen <t.f.g.geelen@gmail.com>
> ---

Hi Tom,

I believe you also need to update the
test_devtool_upgrade_recipe_upgrade_extra_tasks selftest:

2026-12-31 15:48:22,806 - oe-selftest - INFO - devtool.DevtoolUpgradeTests.=
test_devtool_upgrade_recipe_upgrade_extra_tasks (subunit.RemotedTestCase)
2026-12-31 15:48:22,807 - oe-selftest - INFO -  ... FAIL
2026-12-31 15:48:22,807 - oe-selftest - INFO - 6: 35/102 168/907 (80.90s) (=
1 failed) (devtool.DevtoolUpgradeTests.test_devtool_upgrade_recipe_upgrade_=
extra_tasks)
2026-12-31 15:48:22,807 - oe-selftest - INFO - testtools.testresult.real._S=
tringException: Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/layers/openemb=
edded-core/meta/lib/oeqa/selftest/cases/devtool.py", line 2662, in test_dev=
tool_upgrade_recipe_upgrade_extra_tasks
    self.assertEqual(desiredlines, newlines)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/buildtools/sys=
roots/x86_64-pokysdk-linux/usr/lib/python3.13/unittest/case.py", line 907, =
in assertEqual
    assertion_func(first, second, msg=3Dmsg)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/buildtools/sys=
roots/x86_64-pokysdk-linux/usr/lib/python3.13/unittest/case.py", line 1113,=
 in assertListEqual
    self.assertSequenceEqual(list1, list2, msg, seq_type=3Dlist)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/buildtools/sys=
roots/x86_64-pokysdk-linux/usr/lib/python3.13/unittest/case.py", line 1095,=
 in assertSequenceEqual
    self.fail(msg)
    ~~~~~~~~~^^^^^
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/buildtools/sys=
roots/x86_64-pokysdk-linux/usr/lib/python3.13/unittest/case.py", line 732, =
in fail
    raise self.failureException(msg)
AssertionError: Lists differ: ["# A[108 chars] +=3D " \\\n', '    crate://c=
rates.io/autocfg/1.[6623 chars]"\n'] !=3D ["# A[108 chars] +=3D "\\\n', '  =
  crate://crates.io/autocfg/1.3[6622 chars]"\n']

First differing element 3:
'SRC_URI +=3D " \\\n'
'SRC_URI +=3D "\\\n'

Diff is 7339 characters long. Set self.maxDiff to None to see it.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/48/builds/5345
https://autobuilder.yoctoproject.org/valkyrie/#/builders/35/builds/5543
https://autobuilder.yoctoproject.org/valkyrie/#/builders/23/builds/5564

Can you have a look at this issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

