Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8563.1798117715614431842
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 05:08:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=lv5D3uw3;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 507104E41A3A
	for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 13:08:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 26EB0604ED
	for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 13:08:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3FD18103C13C8;
	Thu, 24 Dec 2026 14:08:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798117712; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eO0k+4qL+mN1X1SjjUPQCKFQYSd+SE6sANLOGKOUZp4=;
	b=lv5D3uw3q82/g3hrOeampCeseIAhK7HCKIus+WcUREi295qx6NbfRgxb8AjboBn3BWe95g
	nQp8KEjtGJENqwNmOqH0jozE2CXcSAeoLteidCoAt8xC2u+cBJ4IVAyUilx8/7k9eTzQWM
	NDRltodGDt9KTGJS8Faz1aSsBNImGAK7v0cjXRcuZijtRGuI21br41Tv9wneOJ1Q4rLcmk
	aKe7gOv7W8FHPlIkEBhesmP0wwI0ngjOCYCCMCThpAiMLYvjY8DkXxJIIFoERMj2/eWEjT
	lRuRNMDxQX2CLXzD7Bu0c9XwNHvdR2RGCIOxE9bd/ZnmVQS8PmHjqe+16UqCmA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 14:08:29 +0100
Message-Id: <DNSZJ3UX2VP9.8PY2FM4QFLY8@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <antonin.godard@bootlin.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] bitbake-config-build: improve list-fragments
 output
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261223-list-fragments-output-improvements-v1-1-ae2377520062@bootlin.com>
In-Reply-To: <20261223-list-fragments-output-improvements-v1-1-ae2377520062@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 13:08:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253648

On Wed Dec 23, 2026 at 2:34 PM CET, Antonin Godard via openembedded-core wr=
ote:
> Improve the output of `bitbake-config-build list-fragments` by:
>
> - Improving indentation.
> - Having Enabled/Available sections for both built-in and standard fragme=
nts.
> - Wrapping text when terminal width is too small to print the fragment
>   summaries.
>
> Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
> ---

Hi Antonin,

Thanks for your patch.

I suspect you need to update the test_show_fragment selftest:

2026-12-24 08:01:30,049 - oe-selftest - INFO - bblayers.BitbakeConfigBuild.=
test_show_fragment (subunit.RemotedTestCase)
2026-12-24 08:01:30,050 - oe-selftest - INFO -  ... FAIL
2026-12-24 08:01:30,050 - oe-selftest - INFO - 5: 3/84 11/900 (30.04s) (1 f=
ailed) (bblayers.BitbakeConfigBuild.test_show_fragment)
2026-12-24 08:01:30,050 - oe-selftest - INFO - testtools.testresult.real._S=
tringException: Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openemb=
edded-core/meta/lib/oeqa/selftest/cases/bblayers.py", line 350, in test_sho=
w_fragment
    result =3D runCmd('bitbake-config-build --quiet list-fragments --verbos=
e')
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^=
^
  File "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openemb=
edded-core/meta/lib/oeqa/utils/commands.py", line 213, in runCmd
    raise AssertionError("Command '%s' returned non-zero exit status %d:\n%=
s" % (command, result.status, exc_output))
AssertionError: Command 'bitbake-config-build --quiet list-fragments --verb=
ose' returned non-zero exit status 1:
Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/bitbake=
/bin/bitbake-config-build", line 144, in <module>
    ret =3D main()
          ^^^^^^
  File "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/bitbake=
/bin/bitbake-config-build", line 139, in main
    return args.func(args)
           ^^^^^^^^^^^^^^^
  File "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openemb=
edded-core/meta/lib/bbconfigbuild/configfragments.py", line 111, in do_list=
_fragments
    print_builtin_fragments(all_builtin_fragments, all_enabled_fragments)
  File "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openemb=
edded-core/meta/lib/bbconfigbuild/configfragments.py", line 95, in print_bu=
iltin_fragments
    padding_frg =3D max([max([len(f) for f in enabled_builtin_fragments]),
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ValueError: max() arg is an empty sequence
Built-in fragments:

https://autobuilder.yoctoproject.org/valkyrie/#/builders/35/builds/5526
https://autobuilder.yoctoproject.org/valkyrie/#/builders/48/builds/5328

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

