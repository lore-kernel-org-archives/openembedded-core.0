Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2806.1796930486230925006
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 11:21:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=LOumkXIG;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=rGnc4mwb;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.150, mailfrom: paul@pbarker.dev)
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfout.phl.internal (Postfix) with ESMTP id F3208EC0358
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:21:24 -0500 (EST)
Received: from ams-imap-01 ([10.64.2.21])
  by ams-compute-01.internal (MEProxy); Thu, 10 Dec 2026 14:21:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796930483;
	 x=1797016883; bh=IEh227rSwGRvhJHvuxTm8HGPwv5pYR//cIbdVMZXv2o=; b=
	LOumkXIGwDdILt2HMZyCCSsjjD1aDAEpPqXeWuCBCVBAjyuxrnjODEQYbPpunE6t
	PDUUMH4xOlfctScEY72HcSS3ry8OG7UILe0WAX3OuKsvTayEjDUgHpgaN3wwDF5m
	9gHww2JqJvkfgDJIr1Ry6Tmv3ZigsYFucLDzORBLux/yhXXJZmX+qrMJSxIA2Zz+
	5RGK7iqQWDWaaCpOobtq5mOgzyqcqj9mPCwVjeeIH0O17ViKIKK/5M5QIbsZen/l
	RJwS+b1alelCzU5GTlTavMNiXMKSMfSRA34qYaglvwY+xwvlVjKvLl/ckRJ6iMMl
	xYqkRTfFSwOnCRLBlFmgKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796930483; x=1797016883; bh=I
	Eh227rSwGRvhJHvuxTm8HGPwv5pYR//cIbdVMZXv2o=; b=rGnc4mwbSQOeqx3CT
	8x4DSquH1FlTln1wnipVpgShxqxYywQ5Z5vW6f1IXW8oBmROJX08rEwr0IODst9M
	x5uxKr/dZtky3qES9rc0azshwpK9dK/iVBPpdqqtN/c+VYG+q9u90TfbXpZnFXRG
	Q2NxoIT8L0MVeHXptWY7TYPZJec3zQNSRzAfsF0HZnmYycMNyE50IUG7xMmoCpH2
	L64zsKsOIwi73anLr2EuhB6Cuq3jwRGRWwGVBzkWVjRXvEu2gEgJGjmGYk0M+BxM
	mMwDycozkbvjSiM3POhp8IAPGaKr6XVl7fuX4dop59nTO9I/DM9LlBjQFlBSyNB0
	m5DFQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796930483; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:duIISyW13Tjto8XmsotMNh+j7H7l86F2KyrAa7bZIQPGb+d
	TTQHI+eTKyTri0XT0AMG0UQ2a1rmA/1LFFc4DXadKcyy9Nl1E/hyiOYYbBYcAWVg
	rsk6RA/yK+G7S4R/OPwjE66w+A5/2fmUfLTCHVz46EQx1ihZ2wIt+pll6Rl1Drpu
	nnkMlE9GIJ1b77nRV9zErMGaaGTSjjCj7sO6g+YLj60eKW/2Lp4inkt6UpZkXroW
	tlBNVcyzxjZ7Gfhy4XgP6gga9YizKwp0gAdzaI9f2DTGtDFvdwA0XbkmAv6zyOYT
	rooufrVx7NCZ4aPkQQ6kxjVDyPXvUrfXwhGa0dw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:u6VohD3PmUL/1MC0wx1Di84hUwly51ECBTYJGmYtdbw=:EEqDwCkZxM2bVF2KpBNDQd7gMRD9wKUJw8ctzPNrupI=;
X-ME-Sender: <xms:sfsaaxR5vKp2v9Xrw5bAj1xDBfx9Xs51pNv2MTZpEz0WgRSMI5sCYA>
    <xme:sfsaa1lZBtl6Tzulvk2bN1-NkW-KxLQCBoF43NHWRnqmv5h8cpILPpwwEELdPp5aH
    DUaJEpefzNHqZYlVtq5WMVqOjOH436pL7nSSEi7EliQ0i_QhbZXmYX7KQ>
X-ME-Proxy-Cause: dmFkZTGfhMYeo30kBde6FJm4u/OueK1gynvGcU+gaa2iczbUFtvSQckspwcpnpNEJ+RMAT
    /RD33u4M+cmdF8qrLOrtJLXnTJmtdQ/IDj7rT2InzpxwWktT1jkTZhlHxoaNylu2UrNnzT
    s5JtyknZtMUCqT4yRw23+fYmuszduZI8QxQGhOqb7ZAx1HnnXFA7ZCF4kdVixMMG9T07vH
    7fNJJYtlUc/RqnZSCrbxSjn01wD29CNd1MSB3tMvQB3hg30cOG6hH//Tjfag7vMkf23CRR
    3OQIKOqir7iV9bYXEO3CTto4X5AWqbBH+oSwMCXvqe7bF6bm6XLiTfHcIpGxWy65RxWMpC
    hdjsAwa9eETrl2ygdfZx5hQQg0Crn/Ec6O0o0fpZHS0p5+BGCAoPPu7/P0jZ3yuss3xUya
    138mE1F/Bi6YMhrq1J45Znswm94TtbCxNkBkWRHpX26W7ymAVlVScFboSmbHRsXr99ITlq
    wZe8NZ5dWkgMZh/UmZG6suL5V44EarpLjOqynqvctiyGRwDRGtouZAHBlFbvSTTG9Alb8t
    Wta2lT0PekjkMdyUj/G2+MUbjgNWP67UJpf2iXMf8lWBitnOuTo64sxfk0llS0MvMGGg04
    1fcO4GZeYq32E4X+je6vX9Q+OJT0HDT/qR6BATsLsI+SA50w/0OngicuWFlw
X-ME-Proxy: <xmx:svsaaz9NJytgvK3Qr0tEcL8OG-Ntt_l-3_jk6cXNJn0SoHO5NAf1Mw>
    <xmx:svsaa9rGEK8VUpDJfYPHtLt2y6POSbQWjnzFaveYwl77s8XyC6fqoA>
    <xmx:svsaa4kEi-OiCfuA9jF-_by31VSFm_Kh39vvjTUCnJVqmTBHmqRbeQ>
    <xmx:svsaa8LvJ2KzVJ7InMqOE6boeJ4IZcaC5-rwsZid78kDd1VfH2V3pw>
    <xmx:s_saa598_TUpj0Sah9bKORZpjJRfC1HWLbkOx8qNc5kBmI6AoDr1f7_j>
Feedback-ID: i51494658:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2AE61FA0096; Thu, 10 Dec 2026 14:21:21 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 19:21:20 +0000
Message-Id: <DNHAOYNQHLEB.2G74I1LUNU7L6@pbarker.dev>
Subject: Re: [OE-core] [PATCH 09/10] oeqa/selftest: checklayer: Test common
 checks with bad layers
From: "Paul Barker" <paul@pbarker.dev>
To: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
 <20261210-checklayer-v1-9-70756034ea55@pbarker.dev>
 <DNH9SJDB6B5F.2I35XUGPSOG24@bootlin.com>
In-Reply-To: <DNH9SJDB6B5F.2I35XUGPSOG24@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 19:21:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252557

On Thu Dec 10, 2026 at 6:39 PM GMT, Mathieu Dubois-Briand wrote:
> On Thu Dec 10, 2026 at 12:42 PM CET, Paul Barker wrote:
>> Add tests covering:
>> - an empty layer
>> - a layer with a recipe which doesn't parse
>> - a layer whose layervars.conf doesn't parse
>> - a bad software layer
>>
>> Between them these make each common test case except
>> test_show_environment fail, and cover every way test_readme and
>> test_patches_upstream_status can fail.
>>
>> Check the status of each yocto-check-layer test case run. Where a test
>> case can fail for multiple reasons, check that its failure report names
>> the expected file, recipe or task. Deliberately avoid checking the
>> wording of failure messages so that we can continue to improve the user
>> experience without having to re-write all the test cases.
>>
>> AI-Generated: Claude Code (Claude Opus 5.5)
>> Signed-off-by: Paul Barker <paul@pbarker.dev>
>> ---
>
> Hi Paul,
>
> Do you recognize this error?
>
> 2026-12-10 15:07:50,694 - oe-selftest - INFO - checklayer.CheckLayerTests=
.test_bad_software_layer (subunit.RemotedTestCase)
> 2026-12-10 15:07:50,695 - oe-selftest - INFO -  ... FAIL
>
> Stderr:
> NOTE: Reconnecting to bitbake server...
> 2026-12-10 15:07:50,695 - oe-selftest - INFO - 4: 3/108 124/887 (548.85s)=
 (1 failed) (checklayer.CheckLayerTests.test_bad_software_layer)
> 2026-12-10 15:07:50,695 - oe-selftest - INFO - testtools.testresult.real.=
_StringException: Traceback (most recent call last):
>   File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/layers/opene=
mbedded-core/meta/lib/oeqa/selftest/cases/checklayer.py", line 312, in test=
_bad_software_layer
>     self.assertCheckFailed(result, 'test_world_inherit_class',
>   File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/layers/opene=
mbedded-core/meta/lib/oeqa/selftest/cases/checklayer.py", line 130, in asse=
rtCheckFailed
>     self.assertIn(e, report, msg=3D'%s failure did not report "%s":\n%s' =
% (test, e, report))
>   File "/usr/lib64/python3.12/unittest/case.py", line 1152, in assertIn
>     self.fail(self._formatMessage(msg, standardMsg))
>   File "/usr/lib64/python3.12/unittest/case.py", line 715, in fail
>     raise self.failureException(msg)
> AssertionError: 'bad-software-qa' not found in 'INFO: -------------------=
---------------------------------------------------\nINFO: Traceback (most =
recent call last):\n  File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/=
build/layers/openembedded-core/scripts/lib/checklayer/cases/common.py", lin=
e 124, in test_world_inherit_class\n    self.fail(\'\\n\'.join(msg))\nAsser=
tionError: Layer meta-bad-software failed additional checks from yocto-chec=
k-layer.bbclass\nSee below log for specific recipe parsing errors:\n\nGener=
ating signatures failed. This might be due to some parse error and/or gener=
al layer incompatibilities.\nCommand: BB_ENV_PASSTHROUGH_ADDITIONS=3D"$BB_E=
NV_PASSTHROUGH_ADDITIONS BB_SIGNATURE_HANDLER" BB_SIGNATURE_HANDLER=3D"OEBa=
sicHash" BB_ENV_PASSTHROUGH_ADDITIONS=3D"$BB_ENV_PASSTHROUGH_ADDITIONS INHE=
RIT" INHERIT=3D"yocto-check-layer" bitbake -k -S lockedsigs world\nOutput:\=
nNOTE: Reconnecting to bitbake server...\nLoading cache...done.\nLoaded 213=
7 entries from dependency cache.\nNOTE: Resolving any missing task queue de=
pendencies\nERROR: Nothing PROVIDES \'bad-software-missing-dependency\' (bu=
t /srv/pokybuild/yocto-worker/oe-selftest-fedora/build/build-st-1978116/che=
cklayer-j7phn8kf/meta-bad-software/recipes-bad/bad-software-depends/bad-sof=
tware-depends.bb DEPENDS on or otherwise requires it). Close matches:\n  ba=
d-software-depends\nERROR: Nothing RPROVIDES \'bad-software-depends\' (but =
/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/build-st-1978116/check=
layer-j7phn8kf/meta-bad-software/recipes-bad/bad-software-depends/bad-softw=
are-depends.bb RDEPENDS on or otherwise requires it)\nNo eligible RPROVIDER=
s exist for \'bad-software-depends\'\nNOTE: Runtime target \'bad-software-d=
epends\' is unbuildable, removing...\nMissing or unbuildable dependency cha=
in was: [\'bad-software-depends\']\nERROR: Nothing RPROVIDES \'bad-software=
-depends-dev\' (but /srv/pokybuild/yocto-worker/oe-selftest-fedora/build/bu=
ild-st-1978116/checklayer-j7phn8kf/meta-bad-software/recipes-bad/bad-softwa=
re-depends/bad-software-depends.bb RDEPENDS on or otherwise requires it)\nN=
o eligible RPROVIDERs exist for \'bad-software-depends-dev\'\nNOTE: Runtime=
 target \'bad-software-depends-dev\' is unbuildable, removing...\nMissing o=
r unbuildable dependency chain was: [\'bad-software-depends-dev\']\nNOTE: M=
ultiple providers are available for runtime pipewire-modules-protocol-nativ=
e (pipewire, pipewire-native)\nConsider defining a PREFERRED_RPROVIDER entr=
y to match pipewire-modules-protocol-native\n\nBuild Configuration:\nBB_VER=
SION           =3D "2.21.0"\nBUILD_SYS            =3D "x86_64-linux"\nNATIV=
ELSBSTRING      =3D "universal"\nTARGET_SYS           =3D "x86_64-poky-linu=
x"\nMACHINE              =3D "qemux86-64"\nSDKMACHINE           =3D "x86_64=
"\nDISTRO               =3D "poky"\nDISTRO_VERSION       =3D "6.1.99+snapsh=
ot-3b509cd4d190a0665a31436c9566d82e3ce63cf8"\nTUNE_FEATURES        =3D "m64=
 x86-64-v3"\nmeta                 =3D "mathieu/master-next:3b509cd4d190a066=
5a31436c9566d82e3ce63cf8"\nmeta-yocto-bsp       \nmeta-poky            =3D =
"contrib/mathieu/master-next:feaa49282f3da1e39194d78ee12258e536afecdb"\nmet=
a-selftest        =3D "master:bf2fa415557334b9df8919a4a3da73aca06f56f2"\nme=
ta-bad-software    =3D "<unknown>:<unknown>"\n\nInitialising tasks...NOTE: =
The /proc/pressure files can\'t be read. Continuing build without monitorin=
g pressure\nSstate summary: Wanted 10671 Local 7777 Mirrors 0 Missed 2894 C=
urrent 20 (72% match, 72% complete)\ndone.\nNOTE: Writing task signature fi=
les\nWriting locked sigs to /srv/pokybuild/yocto-worker/oe-selftest-fedora/=
build/build-st-1978116/locked-sigs.inc\nNOTE: Tasks Summary: Attempted 0 ta=
sks of which 0 didn\'t need to be rerun and all succeeded.\n\nSummary: Ther=
e were 3 ERROR messages, returning a non-zero exit code.\n\n---------------=
-------------------------------------------------------' : test_world_inher=
it_class failure did not report "bad-software-qa":
> INFO: -------------------------------------------------------------------=
---
> INFO: Traceback (most recent call last):
>   File "/srv/pokybuild/yocto-worker/oe-selftest-fedora/build/layers/opene=
mbedded-core/scripts/lib/checklayer/cases/common.py", line 124, in test_wor=
ld_inherit_class
>     self.fail('\n'.join(msg))
> AssertionError: Layer meta-bad-software failed additional checks from yoc=
to-check-layer.bbclass
> See below log for specific recipe parsing errors:
>
> Generating signatures failed. This might be due to some parse error and/o=
r general layer incompatibilities.
> Command: BB_ENV_PASSTHROUGH_ADDITIONS=3D"$BB_ENV_PASSTHROUGH_ADDITIONS BB=
_SIGNATURE_HANDLER" BB_SIGNATURE_HANDLER=3D"OEBasicHash" BB_ENV_PASSTHROUGH=
_ADDITIONS=3D"$BB_ENV_PASSTHROUGH_ADDITIONS INHERIT" INHERIT=3D"yocto-check=
-layer" bitbake -k -S lockedsigs world
> Output:
> NOTE: Reconnecting to bitbake server...
> Loading cache...done.
> Loaded 2137 entries from dependency cache.
> NOTE: Resolving any missing task queue dependencies
> ERROR: Nothing PROVIDES 'bad-software-missing-dependency' (but /srv/pokyb=
uild/yocto-worker/oe-selftest-fedora/build/build-st-1978116/checklayer-j7ph=
n8kf/meta-bad-software/recipes-bad/bad-software-depends/bad-software-depend=
s.bb DEPENDS on or otherwise requires it). Close matches:
>   bad-software-depends
> ERROR: Nothing RPROVIDES 'bad-software-depends' (but /srv/pokybuild/yocto=
-worker/oe-selftest-fedora/build/build-st-1978116/checklayer-j7phn8kf/meta-=
bad-software/recipes-bad/bad-software-depends/bad-software-depends.bb RDEPE=
NDS on or otherwise requires it)
> No eligible RPROVIDERs exist for 'bad-software-depends'
> NOTE: Runtime target 'bad-software-depends' is unbuildable, removing...
> Missing or unbuildable dependency chain was: ['bad-software-depends']
> ERROR: Nothing RPROVIDES 'bad-software-depends-dev' (but /srv/pokybuild/y=
octo-worker/oe-selftest-fedora/build/build-st-1978116/checklayer-j7phn8kf/m=
eta-bad-software/recipes-bad/bad-software-depends/bad-software-depends.bb R=
DEPENDS on or otherwise requires it)
> No eligible RPROVIDERs exist for 'bad-software-depends-dev'
> NOTE: Runtime target 'bad-software-depends-dev' is unbuildable, removing.=
..
> Missing or unbuildable dependency chain was: ['bad-software-depends-dev']
> NOTE: Multiple providers are available for runtime pipewire-modules-proto=
col-native (pipewire, pipewire-native)
> Consider defining a PREFERRED_RPROVIDER entry to match pipewire-modules-p=
rotocol-native
>
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/48/builds/5248
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/35/builds/5445

Hi Mathieu,

The actual failure message is:
    test_world_inherit_class failure did not report "bad-software-qa"

I believe this is due to the same underlying issue as "AB-INT:
check-layer: unexplained changed signatures" [1].

I've discussed this with Richard, I think we know what the cause of that
is now. It will need a patch to bitbake to fix it. I'll update the
AB-INT bug with some thoughts.

[1]: https://bugzilla.yoctoproject.org/show_bug.cgi?id=3D16285

Best regards,

--=20
Paul Barker

