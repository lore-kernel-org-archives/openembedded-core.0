Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1841.1796927945149866942
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 10:39:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=SVTlyIcu;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 36B4BC026DF;
	Thu, 10 Dec 2026 18:39:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8C7B4608AD;
	Thu, 10 Dec 2026 18:39:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EA38A11ED022E;
	Thu, 10 Dec 2026 19:39:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796927942; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/ienLg9BJYiZwFbiv/GBZFuzpPq22fnDjnXtyTxSvBk=;
	b=SVTlyIcuaXRmzMYtB34TDb1JoGjGnki8BRE7MR96ZrHaDY6pftrcboXFu/5S2LYWEijzpr
	MGXHlcRSUhbW1xkRs8gm9g8ybuiTM7sDsP4lHfIULpIaUdWFa64bfpL/6gxHmQHzg/w+/+
	Zm9kb/ttamU8hTiUNgbMscOWdvQd/0QHk+iVlpNWdfdqabQufRhTduwAL/JxN9enV0TzSI
	3PAOIPeeGmRvvqpVVRYWLR6puz/TQDCMaLfgPcuwE+7ksVuUBcw8pwIKfmMA1b1l9huJj8
	bA15D/y1/v4vjSzWo5TrTwleWXZNZc4DxBIjquwPK7wFhN+Zx0AvWZHgPX5deQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 19:38:59 +0100
Message-Id: <DNH9SJDB6B5F.2I35XUGPSOG24@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 09/10] oeqa/selftest: checklayer: Test common
 checks with bad layers
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
 <20261210-checklayer-v1-9-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-9-70756034ea55@pbarker.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 18:39:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252556

On Thu Dec 10, 2026 at 12:42 PM CET, Paul Barker wrote:
> Add tests covering:
> - an empty layer
> - a layer with a recipe which doesn't parse
> - a layer whose layervars.conf doesn't parse
> - a bad software layer
>
> Between them these make each common test case except
> test_show_environment fail, and cover every way test_readme and
> test_patches_upstream_status can fail.
>
> Check the status of each yocto-check-layer test case run. Where a test
> case can fail for multiple reasons, check that its failure report names
> the expected file, recipe or task. Deliberately avoid checking the
> wording of failure messages so that we can continue to improve the user
> experience without having to re-write all the test cases.
>
> AI-Generated: Claude Code (Claude Opus 5.5)
> Signed-off-by: Paul Barker <paul@pbarker.dev>
> ---

Hi Paul,

Do you recognize this error?

2026-12-10 15:07:50,694 - oe-selftest - INFO - checklayer.CheckLayerTests.t=
est_bad_software_layer (subunit.RemotedTestCase)
2026-12-10 15:07:50,695 - oe-selftest - INFO -  ... FAIL

Stderr:
NOTE: Reconnecting to bitbake server...
2026-12-10 15:07:50,695 - oe-selftest - INFO - 4: 3/108 124/887 (548.85s) (=
1 failed) (checklayer.CheckLayerTests.test_bad_software_layer)
2026-12-10 15:07:50,695 - oe-selftest - INFO - testtools.testresult.real._S=
tringException: Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/layers/openemb=
edded-core/meta/lib/oeqa/selftest/cases/checklayer.py", line 312, in test_b=
ad_software_layer
    self.assertCheckFailed(result, 'test_world_inherit_class',
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/layers/openemb=
edded-core/meta/lib/oeqa/selftest/cases/checklayer.py", line 130, in assert=
CheckFailed
    self.assertIn(e, report, msg=3D'%s failure did not report "%s":\n%s' % =
(test, e, report))
  File "/usr/lib64/python3.12/unittest/case.py", line 1152, in assertIn
    self.fail(self._formatMessage(msg, standardMsg))
  File "/usr/lib64/python3.12/unittest/case.py", line 715, in fail
    raise self.failureException(msg)
AssertionError: 'bad-software-qa' not found in 'INFO: ---------------------=
-------------------------------------------------\nINFO: Traceback (most re=
cent call last):\n  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/bu=
ild/layers/openembedded-core/scripts/lib/checklayer/cases/common.py", line =
124, in test_world_inherit_class\n    self.fail(\'\\n\'.join(msg))\nAsserti=
onError: Layer meta-bad-software failed additional checks from yocto-check-=
layer.bbclass\nSee below log for specific recipe parsing errors:\n\nGenerat=
ing signatures failed. This might be due to some parse error and/or general=
 layer incompatibilities.\nCommand: BB_ENV_PASSTHROUGH_ADDITIONS=3D"$BB_ENV=
_PASSTHROUGH_ADDITIONS BB_SIGNATURE_HANDLER" BB_SIGNATURE_HANDLER=3D"OEBasi=
cHash" BB_ENV_PASSTHROUGH_ADDITIONS=3D"$BB_ENV_PASSTHROUGH_ADDITIONS INHERI=
T" INHERIT=3D"yocto-check-layer" bitbake -k -S lockedsigs world\nOutput:\nN=
OTE: Reconnecting to bitbake server...\nLoading cache...done.\nLoaded 2137 =
entries from dependency cache.\nNOTE: Resolving any missing task queue depe=
ndencies\nERROR: Nothing PROVIDES \'bad-software-missing-dependency\' (but =
/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/build-st-1978116/check=
layer-j7phn8kf/meta-bad-software/recipes-bad/bad-software-depends/bad-softw=
are-depends.bb DEPENDS on or otherwise requires it). Close matches:\n  bad-=
software-depends\nERROR: Nothing RPROVIDES \'bad-software-depends\' (but /s=
rv/pokybuild/yocto-worker/oe-selftest-fedora/build/build-st-1978116/checkla=
yer-j7phn8kf/meta-bad-software/recipes-bad/bad-software-depends/bad-softwar=
e-depends.bb RDEPENDS on or otherwise requires it)\nNo eligible RPROVIDERs =
exist for \'bad-software-depends\'\nNOTE: Runtime target \'bad-software-dep=
ends\' is unbuildable, removing...\nMissing or unbuildable dependency chain=
 was: [\'bad-software-depends\']\nERROR: Nothing RPROVIDES \'bad-software-d=
epends-dev\' (but /srv/pokybuild/yocto-worker/oe-selftest-fedora/build/buil=
d-st-1978116/checklayer-j7phn8kf/meta-bad-software/recipes-bad/bad-software=
-depends/bad-software-depends.bb RDEPENDS on or otherwise requires it)\nNo =
eligible RPROVIDERs exist for \'bad-software-depends-dev\'\nNOTE: Runtime t=
arget \'bad-software-depends-dev\' is unbuildable, removing...\nMissing or =
unbuildable dependency chain was: [\'bad-software-depends-dev\']\nNOTE: Mul=
tiple providers are available for runtime pipewire-modules-protocol-native =
(pipewire, pipewire-native)\nConsider defining a PREFERRED_RPROVIDER entry =
to match pipewire-modules-protocol-native\n\nBuild Configuration:\nBB_VERSI=
ON           =3D "2.21.0"\nBUILD_SYS            =3D "x86_64-linux"\nNATIVEL=
SBSTRING      =3D "universal"\nTARGET_SYS           =3D "x86_64-poky-linux"=
\nMACHINE              =3D "qemux86-64"\nSDKMACHINE           =3D "x86_64"\=
nDISTRO               =3D "poky"\nDISTRO_VERSION       =3D "6.1.99+snapshot=
-3b509cd4d190a0665a31436c9566d82e3ce63cf8"\nTUNE_FEATURES        =3D "m64 x=
86-64-v3"\nmeta                 =3D "mathieu/master-next:3b509cd4d190a0665a=
31436c9566d82e3ce63cf8"\nmeta-yocto-bsp       \nmeta-poky            =3D "c=
ontrib/mathieu/master-next:feaa49282f3da1e39194d78ee12258e536afecdb"\nmeta-=
selftest        =3D "master:bf2fa415557334b9df8919a4a3da73aca06f56f2"\nmeta=
-bad-software    =3D "<unknown>:<unknown>"\n\nInitialising tasks...NOTE: Th=
e /proc/pressure files can\'t be read. Continuing build without monitoring =
pressure\nSstate summary: Wanted 10671 Local 7777 Mirrors 0 Missed 2894 Cur=
rent 20 (72% match, 72% complete)\ndone.\nNOTE: Writing task signature file=
s\nWriting locked sigs to /srv/pokybuild/yocto-worker/oe-selftest-fedora/bu=
ild/build-st-1978116/locked-sigs.inc\nNOTE: Tasks Summary: Attempted 0 task=
s of which 0 didn\'t need to be rerun and all succeeded.\n\nSummary: There =
were 3 ERROR messages, returning a non-zero exit code.\n\n-----------------=
-----------------------------------------------------' : test_world_inherit=
_class failure did not report "bad-software-qa":
INFO: ---------------------------------------------------------------------=
-
INFO: Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/layers/openemb=
edded-core/scripts/lib/checklayer/cases/common.py", line 124, in test_world=
_inherit_class
    self.fail('\n'.join(msg))
AssertionError: Layer meta-bad-software failed additional checks from yocto=
-check-layer.bbclass
See below log for specific recipe parsing errors:

Generating signatures failed. This might be due to some parse error and/or =
general layer incompatibilities.
Command: BB_ENV_PASSTHROUGH_ADDITIONS=3D"$BB_ENV_PASSTHROUGH_ADDITIONS BB_S=
IGNATURE_HANDLER" BB_SIGNATURE_HANDLER=3D"OEBasicHash" BB_ENV_PASSTHROUGH_A=
DDITIONS=3D"$BB_ENV_PASSTHROUGH_ADDITIONS INHERIT" INHERIT=3D"yocto-check-l=
ayer" bitbake -k -S lockedsigs world
Output:
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 2137 entries from dependency cache.
NOTE: Resolving any missing task queue dependencies
ERROR: Nothing PROVIDES 'bad-software-missing-dependency' (but /srv/pokybui=
ld/yocto-worker/oe-selftest-fedora/build/build-st-1978116/checklayer-j7phn8=
kf/meta-bad-software/recipes-bad/bad-software-depends/bad-software-depends.=
bb DEPENDS on or otherwise requires it). Close matches:
  bad-software-depends
ERROR: Nothing RPROVIDES 'bad-software-depends' (but /srv/pokybuild/yocto-w=
orker/oe-selftest-fedora/build/build-st-1978116/checklayer-j7phn8kf/meta-ba=
d-software/recipes-bad/bad-software-depends/bad-software-depends.bb RDEPEND=
S on or otherwise requires it)
No eligible RPROVIDERs exist for 'bad-software-depends'
NOTE: Runtime target 'bad-software-depends' is unbuildable, removing...
Missing or unbuildable dependency chain was: ['bad-software-depends']
ERROR: Nothing RPROVIDES 'bad-software-depends-dev' (but /srv/pokybuild/yoc=
to-worker/oe-selftest-fedora/build/build-st-1978116/checklayer-j7phn8kf/met=
a-bad-software/recipes-bad/bad-software-depends/bad-software-depends.bb RDE=
PENDS on or otherwise requires it)
No eligible RPROVIDERs exist for 'bad-software-depends-dev'
NOTE: Runtime target 'bad-software-depends-dev' is unbuildable, removing...
Missing or unbuildable dependency chain was: ['bad-software-depends-dev']
NOTE: Multiple providers are available for runtime pipewire-modules-protoco=
l-native (pipewire, pipewire-native)
Consider defining a PREFERRED_RPROVIDER entry to match pipewire-modules-pro=
tocol-native

https://autobuilder.yoctoproject.org/valkyrie/#/builders/48/builds/5248
https://autobuilder.yoctoproject.org/valkyrie/#/builders/35/builds/5445

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

