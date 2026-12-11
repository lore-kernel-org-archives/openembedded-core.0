Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13143.1796999244851996882
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 06:27:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=NzVAkkng;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DB48D1A1A4E;
	Fri, 11 Dec 2026 14:27:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A880760223;
	Fri, 11 Dec 2026 14:27:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E3CEE11ED0B43;
	Fri, 11 Dec 2026 15:27:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796999238; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0kr/hVdpczJBMDtFixzC9YxHkAKffFrM1Sjqx0tqeG4=;
	b=NzVAkkngyqT2Qm+JJwic3burzqPkRYtfY7XDLN+aIgKRXQU8uK09JclmEcD3c9+PKEawqu
	vhJEnfNQOo3/DDFIz67NZXH8i6HgtmIlBvaC4sXK9wTHNosXBSZHn/sd8PBmy1IHHGOOuG
	rrLYARHqvuAyfzLjjdOqdSKGoB/Rgo+Ug4fnrV2HcHVVWMz0QEwT4XjzwKZjFr3qOyKEiJ
	0xfM9BcmCJL2SB8POe5bM1JL0DQzcHi4CrjhrMy3YUxprOP1Im8MzDN+uVedO3WOgxWlHn
	ueFsaAlT0YSrF18zzN3VapyaQoKC37PKR7ohSiFm25gdhcP+Mt6waGeUsJmxsg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:27:12 +0100
Message-Id: <DNHZ2AVL85BP.2MLPQ1ZSWCUKJ@bootlin.com>
Cc: <ross.burton@arm.com>, <denis@denix.org>,
 <MohammedRizwan.AShaikh@windriver.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <filipe.pires@konsulko.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 1/2] bitbake.conf: remove bzip2-native from
 ASSUME_PROVIDED
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261209093729.3447950-1-filipe.pires@konsulko.com>
 <20261209093729.3447950-2-filipe.pires@konsulko.com>
In-Reply-To: <20261209093729.3447950-2-filipe.pires@konsulko.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:27:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252634

On Wed Dec 9, 2026 at 10:37 AM CET, fpires96 via openembedded-core wrote:
> bzip2 is much less important than it used to be. Build bzip2-native
> when a recipe needs it instead of assuming the host provides it.
>
> Recipes with .bz2 sources now really wait for bzip2-native before
> do_unpack. bzip2-native was already built for the users of
> bzip2-replacement-native and only depends on the basic autotools
> native recipes, so this does not add a bottleneck. Building
> core-image-sato from scratch for qemux86-64 took 12708s before and
> 12790s after (+0.6%, within run to run noise), and bzip2-native was
> in the sysroot after about 150s in both builds.
>
> [YOCTO #16255]
>
> Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
> ---

Hi Filipe,

Thanks for your patch.

I suspect this is breaking the test_image_minimal_vs_base_do_configure
selftest:

2026-12-11 08:03:40,016 - oe-selftest - INFO - sstatetests.SStatePrintdiff.=
test_image_minimal_vs_base_do_configure (subunit.RemotedTestCase)
2026-12-11 08:03:40,016 - oe-selftest - INFO -  ... FAIL

Stderr:
NOTE: Reconnecting to bitbake server...
2026-12-11 08:03:40,016 - oe-selftest - INFO - 6: 59/62 834/882 (543.50s) (=
1 failed) (sstatetests.SStatePrintdiff.test_image_minimal_vs_base_do_config=
ure)
2026-12-11 08:03:40,017 - oe-selftest - INFO - testtools.testresult.real._S=
tringException: Traceback (most recent call last):
  File "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openemb=
edded-core/meta/lib/oeqa/selftest/cases/sstatetests.py", line 1074, in test=
_image_minimal_vs_base_do_configure
            self.run_test_printdiff_changeconfig("core-image-minimal",chang=
e_bbtasks,
            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^=
^^^^^^^^^^
    """
    ^^^
    INHERIT +=3D "base-do-configure-modified"
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    """,
    ^^^^
    expected_sametmp_output, expected_difftmp_output)
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openemb=
edded-core/meta/lib/oeqa/selftest/cases/sstatetests.py", line 1010, in run_=
test_printdiff_changeconfig
    self.assertIn(item, result_sametmp.output, msg =3D "Item {} not found i=
n output:\n{}".format(item, result_sametmp.output))
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^=
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.14/unittest/case.py", line 1192, in assertIn
    self.fail(self._formatMessage(msg, standardMsg))
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.14/unittest/case.py", line 750, in fail
    raise self.failureException(msg)
AssertionError: "Task ldconfig-native:do_configure couldn't be used from th=
e cache because:" not found in 'NOTE: Reconnecting to bitbake server...\nLo=
ading cache...done.\nLoaded 0 entries from dependency cache.\nParsing recip=
es...done.\nParsing of 1056 .bb files complete (0 cached, 1056 parsed). 213=
3 targets, 55 skipped, 0 masked, 0 errors.\nNOTE: Resolving any missing tas=
k queue dependencies\n\nBuild Configuration:\nBB_VERSION           =3D "2.2=
1.0"\nBUILD_SYS            =3D "x86_64-linux"\nNATIVELSBSTRING      =3D "un=
iversal"\nTARGET_SYS           =3D "x86_64-poky-linux"\nMACHINE            =
  =3D "qemux86-64"\nSDKMACHINE           =3D "x86_64"\nDISTRO              =
 =3D "poky"\nDISTRO_VERSION       =3D "6.1.99+snapshot-118d4c54d09bee3fb774=
d3d6a755c64c73d437eb"\nTUNE_FEATURES        =3D "m64 x86-64-v3"\nmeta      =
           =3D "mathieu/master-next:118d4c54d09bee3fb774d3d6a755c64c73d437e=
b"\nmeta-yocto-bsp       \nmeta-poky            =3D "contrib/mathieu/master=
-next:feaa49282f3da1e39194d78ee12258e536afecdb"\nmeta-selftest        =3D "=
master:600d59cde339c2b434b16763802be0e18096b0cc"\n\nInitialising tasks...Ss=
tate summary: Wanted 1214 Local 1 Mirrors 0 Missed 1213 Current 1079 (0% ma=
tch, 47% complete)\ndone.\nRemoving 27 stale sstate objects for arch allarc=
h...done.\nRemoving 139 stale sstate objects for arch qemux86_64...done.\nR=
emoving 431 stale sstate objects for arch x86-64-v3...done.\nRemoving 517 s=
tale sstate objects for arch x86_64...done.\nThe differences between the cu=
rrent build and any cached tasks start at the following tasks:\nvirtual:nat=
ive:/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedde=
d-core/meta/recipes-devtools/unifdef/unifdef_2.12.bb:do_configure\nvirtual:=
native:/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembe=
dded-core/meta/recipes-extended/pigz/pigz_2.8.bb:do_configure\nvirtual:nati=
ve:/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded=
-core/meta/recipes-devtools/gnu-config/gnu-config_git.bb:do_configure\n/srv=
/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded-core/m=
eta/recipes-core/gettext/gettext-minimal-native_1.0.bb:do_configure\nvirtua=
l:native:/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openem=
bedded-core/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_configure\n=
/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded-co=
re/meta/recipes-extended/texinfo-dummy-native/texinfo-dummy-native.bb:do_co=
nfigure\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debian/buil=
d/layers/openembedded-core/meta/recipes-devtools/makedevs/makedevs_1.0.1.bb=
:do_configure\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debia=
n/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:d=
o_configure\n/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/op=
enembedded-core/meta/recipes-extended/timezone/tzcode-native.bb:do_configur=
e\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debian/build/laye=
rs/openembedded-core/meta/recipes-extended/scdoc/scdoc_1.11.5.bb:do_configu=
re\nNOTE: Writing task signature files\n\nTask unifdef-native:do_configure =
couldn\'t be used from the cache because:\n  We need hash 53f0c6e5099e6f3b0=
6123afa5312e9adb8d39ee4eac0cfa8a8b7fee5e12165a8, most recent matching task =
was 910df1394ae31b19be864dff9e1cac4ecf0e51eca7314b35e00fadf4c79ba931\n  bas=
ehash changed from 7eb93e8c9e6130609907c89888811c7f2f673ffc89a69050daf75d16=
80c8302c to 31c3d44bc1df50d7b9accf8c1061e3cf5aaa8a8bf05713a1f277bddb7087cc7=
0\n  Variable base_do_configure value changed:\n@@ -13,3 +13,4 @@\n \t\tmkd=
ir -p `dirname ${CONFIGURESTAMPFILE}`\n \t\techo ${BB_TASKHASH} > ${CONFIGU=
RESTAMPFILE}\n \tfi\n+\techo "this changes base_do_configure() definiton "\=
n\nTask pigz-native:do_configure couldn\'t be used from the cache because:\=
n  We need hash 6f7ddf7e93b8093ccc397947d7d900e0f7978411d9a7a430474e2beb5ab=
709b1, most recent matching task was b8a091400d315a61430bcc24527d69ff7dfe0a=
7864137701edbb02a3cc39a8d0\n  basehash changed from 86520dd175fd7f2833b4325=
f7ba840ce386d339895eec068c9ec7e247c3daf1b to 137419cc13b5ec6c1017a924

n "\n\nTask tzcode-native:do_configure couldn\'t be used from the cache bec=
ause:\n  We need hash 27a3e593f91e7d13d78060c201b1746385da29b763ac67885d939=
567b222500a, most recent matching task was 32ac853b7765a9f8a199c2d5fc7a96d5=
e235a213edfd917ddf83148845253182\n  basehash changed from b310bae9e686b9596=
f7c1aca7525d047372028f4e015a36d990ee472017a82dd to ae18a6b102fb3fe60c06c30f=
15b1c040e97bd0e3af37f0b1f3232d4fece42aff\n  Variable base_do_configure valu=
e changed:\n@@ -13,3 +13,4 @@\n \t\tmkdir -p `dirname ${CONFIGURESTAMPFILE}=
`\n \t\techo ${BB_TASKHASH} > ${CONFIGURESTAMPFILE}\n \tfi\n+\techo "this c=
hanges base_do_configure() definiton "\n\nTask scdoc-native:do_configure co=
uldn\'t be used from the cache because:\n  We need hash 0b5789680816a9e58ff=
840b6c49fd8cdbc1426952fb9e7f00c8870c2eb804ed5, most recent matching task wa=
s 1d94578cc52081387a08ce3ab0cb37830d1f6025086c17777db1cc27eb1bafe6\n  baseh=
ash changed from 3ad0dde196441d334453954be0f3d3e7e45dcdcecaf9fc7449542a7022=
e26450 to 2ecb0aff304d4422937d83ad71490c6677475cd93bb319b8a90438371a7e56af\=
n  Variable base_do_configure value changed:\n@@ -13,3 +13,4 @@\n \t\tmkdir=
 -p `dirname ${CONFIGURESTAMPFILE}`\n \t\techo ${BB_TASKHASH} > ${CONFIGURE=
STAMPFILE}\n \tfi\n+\techo "this changes base_do_configure() definiton "\nN=
OTE: Tasks Summary: Attempted 0 tasks of which 0 didn\'t need to be rerun a=
nd all succeeded.' : Item Task ldconfig-native:do_configure couldn't be use=
d from the cache because: not found in output:
NOTE: Reconnecting to bitbake server...
Loading cache...done.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/35/builds/5451
https://autobuilder.yoctoproject.org/valkyrie/#/builders/23/builds/5471
https://autobuilder.yoctoproject.org/valkyrie/#/builders/48/builds/5253

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

