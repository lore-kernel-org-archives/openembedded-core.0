Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.59239.1797186120704844570
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 10:22:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=AiI0/wl6;
 spf=pass (domain: konsulko.com, ip: 209.85.167.48, mailfrom: filipe.pires@konsulko.com)
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a4128725so1969412e87.3
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 10:22:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797186119; cv=none;
        d=google.com; s=arc-20260327;
        b=c/G2MTWDnoT9/9bgV2I4fF48W5QhTxg1oJ2SugSnE+n3yqM8hx+Ec+IKLnA6E8Ggfa
         DjD0RDlnnXJB518AyqPfO8nGmC4kuRrnZFKr6QHhtSZJelQOnR5QyXOxPqRPPvsd3b3d
         0RzdBaPmIqBG5IOxy6MPODiyzHMaWlJCG+HRgi8znJDTdHGcftHNfXNQYmBgGb8ZKXpp
         i7f+KZTB/xK8oEA6VZwXvH85T0QGtBFmEsTP5hnkROuXr/Zy1AY2ZPArl7faytg6YWu3
         c80g/3v+u7kNzdASxMWw5Y7z12cfZnbKKWNXxRPzHnDM059Mdj1t4HvG3mq1fEKNfGt9
         YWhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ngkutETj5uVVLDdhzdMjuFnIjoAE4v10mK7S0PGNf08=;
        fh=b+9mqovNYXwUZtTVWKSVvMOQOCa5/fpKybqV4tz+IiM=;
        b=JIrZMG0Gr1Fq7BtfQR0nEOKGlqCFsPTIRYfKWAOMyHD17h9shIMtZddYzfzlZdZATO
         9a4oJxgpOgsGOAYlu8WwWIlRnpjvr3kgRedW6Kg+VsWx/BBIl3xh8fhE3SRFVlBDVKdY
         MWPC6B5hL+3U4IZyGAY8CkLPNqoqupsopjphJnkoHuX1ItqZIbR5aoBLBnKvNUWApLBd
         FN/nm/PSIqgIyYCFkRcD0rsrkIOFBjuB8W7qVSRAYa2nmHsS1TX+nW4OzKm3bkTc5A6s
         DZ60yri9MTpNijQ2v+YEN8Z3AlKF0iya1y2LOCZtu4x5kwELO0tZ06ELWoMyMkCQNUvh
         /B/g==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797186119; x=1797790919; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngkutETj5uVVLDdhzdMjuFnIjoAE4v10mK7S0PGNf08=;
        b=AiI0/wl6qp/wn8GiLNG6HQHkw68O5Sr9t6Pr9SkJRv+V5ISlRN+IURG+ZEkKrglNLP
         sh6lfw0FecJVWOhqpVX95zkX/yPUZAxfzQ1hPJZoYJCxR7lovsCW02H2odxMrIpvfara
         7MfWIYoPeuRfP4hZPr65cCm3su0FWxwkORSys=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797186119; x=1797790919;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ngkutETj5uVVLDdhzdMjuFnIjoAE4v10mK7S0PGNf08=;
        b=e9iAh3TDD5P5TC6lIeCA8g6gdKjjiZ9VmxDH/3B1jxAs0wD9dc/30bLLY6Qs/wxq+M
         tq5EQuh8eIWQTHNOL0Lgu3n9i4wttbNWsCgpVif+4j6+Ql8Zk6uPvMoGiruoxni24BS2
         4CJHHamUc9jqBxbJYMUYJvJ3PPzqsf5Z9GE5Qk9QBlVqEqLt019f5AepGY9o0d+lCGjI
         RRgbXBHpFZUIt8CiXo/X3KNYmjvOUIIw0QSLMOZpqa0E9O4OgLmsRUNHx7/Ae0BZcy9z
         XcSOfK8+KAPJqC7KfPUkyjSYYYNC/6+9heQ++qgqG9O33/+mwRw3rqAMxJ6RCkNrrzPr
         lqmQ==
X-Gm-Message-State: AB4q+uG3Dc2tHwWFyxjbaryIDu22kPvhpVGa9QisvnGnKOD0GBCtZ4/R
	8kM+LmMYqOqoUYSOzCK004fEBH/3IBpaE0uMQnj/e1EKTYH5Nq8oyvpsc5DqIs+DO5I1z1Idwoj
	tIKC4tqsGQurvIV9ykrXP3SGhF+8dKLES7UWi6TDjsQ==
X-Gm-Gg: AZFdTZeYqvfyDxKsF1mbewBcez8v5ZtItweFy0kMAj8SfMb13GVcf/cJKSe0tRUbWfB
	rn6xj2bqm/8K411+akZxr0Uen8QgW/oKMjud8AzGTge2n745WY9yq23rGrn/QkvLw+K4VtdIuuy
	uQSiqZuLawBu+cy9TFizxgSxhUCQUycHyvH1g9BGsEUktzwSJot2AkqCpm2ogaDtkHxbHCP/9Jt
	MULhq/GsR9q3/ac0PWl8BQRb5INhEOqdm1iDlix1YK9AtIfFkr7QrXOmMoI9BssRcPKlic3Jm6D
	xRGtLqkmOno9+xoKxJA/MCqP/SiuXy1UA1cPDYm3mkTMYaSCOOeUHV9Xraz4xC+wLpIWMLONH6t
	4fcok57nzb/owCzGLR7aBHfGyDUFkZNMVsfoGZ9Jn8WnkWNwUXIQrcFyHWhny4L1ZXlORFKx3
X-Received: by 2002:a05:6512:104b:b0:5c3:9b39:cb4e with SMTP id
 2adb3069b0e04-5c515f59cc3mr1008445e87.24.1797186118702; Sun, 13 Dec 2026
 10:21:58 -0800 (PST)
MIME-Version: 1.0
References: <20261209093729.3447950-1-filipe.pires@konsulko.com>
 <20261209093729.3447950-2-filipe.pires@konsulko.com> <DNHZ2AVL85BP.2MLPQ1ZSWCUKJ@bootlin.com>
In-Reply-To: <DNHZ2AVL85BP.2MLPQ1ZSWCUKJ@bootlin.com>
From: Filipe Pires <filipe.pires@konsulko.com>
Date: Sun, 13 Dec 2026 18:21:46 +0000
X-Gm-Features: Aa3M54rGuiFicQ0bcsW2_VeOUtMGgyGKySSXaVP4_q2M7JE-RXalQVFU7WK2ZIs
Message-ID: <CAKbn=sCOvVk5jdMPLdvk9Z2HxXJ04hDCo+xPvnWpiOM4NWt2ZA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 1/2] bitbake.conf: remove bzip2-native from ASSUME_PROVIDED
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: openembedded-core@lists.openembedded.org, ross.burton@arm.com, 
	denis@denix.org, MohammedRizwan.AShaikh@windriver.com
Content-Type: multipart/alternative; boundary="00000000000033674a066288008c"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 18:22:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252713

--00000000000033674a066288008c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mathieu,

Thanks for catching this. ldconfig-native's source is a local .tar.bz2, so
with this change its do_unpack depends on bzip2-native.
printdiff then follows the base_do_configure change through bzip2-native
and no longer lists ldconfig-native as a starting point.
The other tasks in the test are still reported.

I've dropped ldconfig-native from the expected list, the same way
unzip-native was dropped in f027ea37, and checked that the test
passes locally. Sending v2.

On Fri, Dec 11, 2026 at 2:27=E2=80=AFPM Mathieu Dubois-Briand <
mathieu.dubois-briand@bootlin.com> wrote:

> On Wed Dec 9, 2026 at 10:37 AM CET, fpires96 via openembedded-core wrote:
> > bzip2 is much less important than it used to be. Build bzip2-native
> > when a recipe needs it instead of assuming the host provides it.
> >
> > Recipes with .bz2 sources now really wait for bzip2-native before
> > do_unpack. bzip2-native was already built for the users of
> > bzip2-replacement-native and only depends on the basic autotools
> > native recipes, so this does not add a bottleneck. Building
> > core-image-sato from scratch for qemux86-64 took 12708s before and
> > 12790s after (+0.6%, within run to run noise), and bzip2-native was
> > in the sysroot after about 150s in both builds.
> >
> > [YOCTO #16255]
> >
> > Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
> > ---
>
> Hi Filipe,
>
> Thanks for your patch.
>
> I suspect this is breaking the test_image_minimal_vs_base_do_configure
> selftest:
>
> 2026-12-11 08:03:40,016 - oe-selftest - INFO -
> sstatetests.SStatePrintdiff.test_image_minimal_vs_base_do_configure
> (subunit.RemotedTestCase)
> 2026-12-11 08:03:40,016 - oe-selftest - INFO -  ... FAIL
>
> Stderr:
> NOTE: Reconnecting to bitbake server...
> 2026-12-11 08:03:40,016 - oe-selftest - INFO - 6: 59/62 834/882 (543.50s)
> (1 failed)
> (sstatetests.SStatePrintdiff.test_image_minimal_vs_base_do_configure)
> 2026-12-11 08:03:40,017 - oe-selftest - INFO -
> testtools.testresult.real._StringException: Traceback (most recent call
> last):
>   File
> "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded=
-core/meta/lib/oeqa/selftest/cases/sstatetests.py",
> line 1074, in test_image_minimal_vs_base_do_configure
>
> self.run_test_printdiff_changeconfig("core-image-minimal",change_bbtasks,
>
> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>     """
>     ^^^
>     INHERIT +=3D "base-do-configure-modified"
>     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>     """,
>     ^^^^
>     expected_sametmp_output, expected_difftmp_output)
>     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File
> "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded=
-core/meta/lib/oeqa/selftest/cases/sstatetests.py",
> line 1010, in run_test_printdiff_changeconfig
>     self.assertIn(item, result_sametmp.output, msg =3D "Item {} not found=
 in
> output:\n{}".format(item, result_sametmp.output))
>
> ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^=
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/usr/lib/python3.14/unittest/case.py", line 1192, in assertIn
>     self.fail(self._formatMessage(msg, standardMsg))
>     ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/usr/lib/python3.14/unittest/case.py", line 750, in fail
>     raise self.failureException(msg)
> AssertionError: "Task ldconfig-native:do_configure couldn't be used from
> the cache because:" not found in 'NOTE: Reconnecting to bitbake
> server...\nLoading cache...done.\nLoaded 0 entries from dependency
> cache.\nParsing recipes...done.\nParsing of 1056 .bb files complete (0
> cached, 1056 parsed). 2133 targets, 55 skipped, 0 masked, 0 errors.\nNOTE=
:
> Resolving any missing task queue dependencies\n\nBuild
> Configuration:\nBB_VERSION           =3D "2.21.0"\nBUILD_SYS            =
=3D
> "x86_64-linux"\nNATIVELSBSTRING      =3D "universal"\nTARGET_SYS         =
  =3D
> "x86_64-poky-linux"\nMACHINE              =3D "qemux86-64"\nSDKMACHINE
>    =3D "x86_64"\nDISTRO               =3D "poky"\nDISTRO_VERSION       =
=3D
> "6.1.99+snapshot-118d4c54d09bee3fb774d3d6a755c64c73d437eb"\nTUNE_FEATURES
>       =3D "m64 x86-64-v3"\nmeta                 =3D
> "mathieu/master-next:118d4c54d09bee3fb774d3d6a755c64c73d437eb"\nmeta-yoct=
o-bsp
>      \nmeta-poky            =3D
> "contrib/mathieu/master-next:feaa49282f3da1e39194d78ee12258e536afecdb"\nm=
eta-selftest
>       =3D "master:600d59cde339c2b434b16763802be0e18096b0cc"\n\nInitialisi=
ng
> tasks...Sstate summary: Wanted 1214 Local 1 Mirrors 0 Missed 1213 Current
> 1079 (0% match, 47% complete)\ndone.\nRemoving 27 stale sstate objects fo=
r
> arch allarch...done.\nRemoving 139 stale sstate objects for arch
> qemux86_64...done.\nRemoving 431 stale sstate objects for arch
> x86-64-v3...done.\nRemoving 517 stale sstate objects for arch
> x86_64...done.\nThe differences between the current build and any cached
> tasks start at the following
> tasks:\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debian/bui=
ld/layers/openembedded-core/meta/recipes-devtools/unifdef/unifdef_2.12.bb:
> do_configure\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debi=
an/build/layers/openembedded-core/meta/recipes-extended/pigz/pigz_2.8.bb:
> do_configure\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debi=
an/build/layers/openembedded-core/meta/recipes-devtools/gnu-config/gnu-conf=
ig_git.bb:
> do_configure\n/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers=
/openembedded-core/meta/recipes-core/gettext/gettext-minimal-native_1.0.bb:
> do_configure\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debi=
an/build/layers/openembedded-core/meta/recipes-core/update-rc.d/update-rc.d=
_0.8.bb:
> do_configure\n/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers=
/openembedded-core/meta/recipes-extended/texinfo-dummy-native/texinfo-dummy=
-native.bb:
> do_configure\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debi=
an/build/layers/openembedded-core/meta/recipes-devtools/makedevs/makedevs_1=
.0.1.bb:
> do_configure\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debi=
an/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:
> do_configure\n/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers=
/openembedded-core/meta/recipes-extended/timezone/tzcode-native.bb:
> do_configure\nvirtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debi=
an/build/layers/openembedded-core/meta/recipes-extended/scdoc/scdoc_1.11.5.=
bb:do_configure\nNOTE:
> Writing task signature files\n\nTask unifdef-native:do_configure couldn\'=
t
> be used from the cache because:\n  We need hash
> 53f0c6e5099e6f3b06123afa5312e9adb8d39ee4eac0cfa8a8b7fee5e12165a8, most
> recent matching task was
> 910df1394ae31b19be864dff9e1cac4ecf0e51eca7314b35e00fadf4c79ba931\n
> basehash changed from
> 7eb93e8c9e6130609907c89888811c7f2f673ffc89a69050daf75d1680c8302c to
> 31c3d44bc1df50d7b9accf8c1061e3cf5aaa8a8bf05713a1f277bddb7087cc70\n
> Variable base_do_configure value changed:\n@@ -13,3 +13,4 @@\n \t\tmkdir
> -p `dirname ${CONFIGURESTAMPFILE}`\n \t\techo ${BB_TASKHASH} >
> ${CONFIGURESTAMPFILE}\n \tfi\n+\techo "this changes base_do_configure()
> definiton "\n\nTask pigz-native:do_configure couldn\'t be used from the
> cache because:\n  We need hash
> 6f7ddf7e93b8093ccc397947d7d900e0f7978411d9a7a430474e2beb5ab709b1, most
> recent matching task was
> b8a091400d315a61430bcc24527d69ff7dfe0a7864137701edbb02a3cc39a8d0\n
> basehash changed from
> 86520dd175fd7f2833b4325f7ba840ce386d339895eec068c9ec7e247c3daf1b to
> 137419cc13b5ec6c1017a924
>
> n "\n\nTask tzcode-native:do_configure couldn\'t be used from the cache
> because:\n  We need hash
> 27a3e593f91e7d13d78060c201b1746385da29b763ac67885d939567b222500a, most
> recent matching task was
> 32ac853b7765a9f8a199c2d5fc7a96d5e235a213edfd917ddf83148845253182\n
> basehash changed from
> b310bae9e686b9596f7c1aca7525d047372028f4e015a36d990ee472017a82dd to
> ae18a6b102fb3fe60c06c30f15b1c040e97bd0e3af37f0b1f3232d4fece42aff\n
> Variable base_do_configure value changed:\n@@ -13,3 +13,4 @@\n \t\tmkdir
> -p `dirname ${CONFIGURESTAMPFILE}`\n \t\techo ${BB_TASKHASH} >
> ${CONFIGURESTAMPFILE}\n \tfi\n+\techo "this changes base_do_configure()
> definiton "\n\nTask scdoc-native:do_configure couldn\'t be used from the
> cache because:\n  We need hash
> 0b5789680816a9e58ff840b6c49fd8cdbc1426952fb9e7f00c8870c2eb804ed5, most
> recent matching task was
> 1d94578cc52081387a08ce3ab0cb37830d1f6025086c17777db1cc27eb1bafe6\n
> basehash changed from
> 3ad0dde196441d334453954be0f3d3e7e45dcdcecaf9fc7449542a7022e26450 to
> 2ecb0aff304d4422937d83ad71490c6677475cd93bb319b8a90438371a7e56af\n
> Variable base_do_configure value changed:\n@@ -13,3 +13,4 @@\n \t\tmkdir
> -p `dirname ${CONFIGURESTAMPFILE}`\n \t\techo ${BB_TASKHASH} >
> ${CONFIGURESTAMPFILE}\n \tfi\n+\techo "this changes base_do_configure()
> definiton "\nNOTE: Tasks Summary: Attempted 0 tasks of which 0 didn\'t ne=
ed
> to be rerun and all succeeded.' : Item Task ldconfig-native:do_configure
> couldn't be used from the cache because: not found in output:
> NOTE: Reconnecting to bitbake server...
> Loading cache...done.
>
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/35/builds/5451
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/23/builds/5471
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/48/builds/5253
>
> Can you have a look at the issue?
>
> Thanks,
> Mathieu
>
> --
> Mathieu Dubois-Briand, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
>
>

--=20
Best Regards,
Filipe

--00000000000033674a066288008c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Mathieu,<br><br>Thanks for catching this. ldconfig-nati=
ve&#39;s source is a local .tar.bz2, so with this change its do_unpack depe=
nds on bzip2-native.<br>printdiff then follows the base_do_configure change=
 through bzip2-native and no longer lists ldconfig-native as a starting poi=
nt.<br>The other tasks in the test are still reported.<br><br>I&#39;ve drop=
ped ldconfig-native from the expected list, the same way unzip-native was d=
ropped in f027ea37, and checked that the test<br>passes locally. Sending v2=
.</div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr=
" class=3D"gmail_attr">On Fri, Dec 11, 2026 at 2:27=E2=80=AFPM Mathieu Dubo=
is-Briand &lt;<a href=3D"mailto:mathieu.dubois-briand@bootlin.com">mathieu.=
dubois-briand@bootlin.com</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,20=
4,204);padding-left:1ex">On Wed Dec 9, 2026 at 10:37 AM CET, fpires96 via o=
penembedded-core wrote:<br>
&gt; bzip2 is much less important than it used to be. Build bzip2-native<br=
>
&gt; when a recipe needs it instead of assuming the host provides it.<br>
&gt;<br>
&gt; Recipes with .bz2 sources now really wait for bzip2-native before<br>
&gt; do_unpack. bzip2-native was already built for the users of<br>
&gt; bzip2-replacement-native and only depends on the basic autotools<br>
&gt; native recipes, so this does not add a bottleneck. Building<br>
&gt; core-image-sato from scratch for qemux86-64 took 12708s before and<br>
&gt; 12790s after (+0.6%, within run to run noise), and bzip2-native was<br=
>
&gt; in the sysroot after about 150s in both builds.<br>
&gt;<br>
&gt; [YOCTO #16255]<br>
&gt;<br>
&gt; Signed-off-by: Filipe Pires &lt;<a href=3D"mailto:filipe.pires@konsulk=
o.com" target=3D"_blank">filipe.pires@konsulko.com</a>&gt;<br>
&gt; ---<br>
<br>
Hi Filipe,<br>
<br>
Thanks for your patch.<br>
<br>
I suspect this is breaking the test_image_minimal_vs_base_do_configure<br>
selftest:<br>
<br>
2026-12-11 08:03:40,016 - oe-selftest - INFO - sstatetests.SStatePrintdiff.=
test_image_minimal_vs_base_do_configure (subunit.RemotedTestCase)<br>
2026-12-11 08:03:40,016 - oe-selftest - INFO -=C2=A0 ... FAIL<br>
<br>
Stderr:<br>
NOTE: Reconnecting to bitbake server...<br>
2026-12-11 08:03:40,016 - oe-selftest - INFO - 6: 59/62 834/882 (543.50s) (=
1 failed) (sstatetests.SStatePrintdiff.test_image_minimal_vs_base_do_config=
ure)<br>
2026-12-11 08:03:40,017 - oe-selftest - INFO - testtools.testresult.real._S=
tringException: Traceback (most recent call last):<br>
=C2=A0 File &quot;/srv/pokybuild/yocto-worker/oe-selftest-debian/build/laye=
rs/openembedded-core/meta/lib/oeqa/selftest/cases/sstatetests.py&quot;, lin=
e 1074, in test_image_minimal_vs_base_do_configure<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 self.run_test_printdiff_changecon=
fig(&quot;core-image-minimal&quot;,change_bbtasks,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^<br>
=C2=A0 =C2=A0 &quot;&quot;&quot;<br>
=C2=A0 =C2=A0 ^^^<br>
=C2=A0 =C2=A0 INHERIT +=3D &quot;base-do-configure-modified&quot;<br>
=C2=A0 =C2=A0 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^<br>
=C2=A0 =C2=A0 &quot;&quot;&quot;,<br>
=C2=A0 =C2=A0 ^^^^<br>
=C2=A0 =C2=A0 expected_sametmp_output, expected_difftmp_output)<br>
=C2=A0 =C2=A0 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^<br>
=C2=A0 File &quot;/srv/pokybuild/yocto-worker/oe-selftest-debian/build/laye=
rs/openembedded-core/meta/lib/oeqa/selftest/cases/sstatetests.py&quot;, lin=
e 1010, in run_test_printdiff_changeconfig<br>
=C2=A0 =C2=A0 self.assertIn(item, result_sametmp.output, msg =3D &quot;Item=
 {} not found in output:\n{}&quot;.format(item, result_sametmp.output))<br>
=C2=A0 =C2=A0 ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^=
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^<br>
=C2=A0 File &quot;/usr/lib/python3.14/unittest/case.py&quot;, line 1192, in=
 assertIn<br>
=C2=A0 =C2=A0 self.fail(self._formatMessage(msg, standardMsg))<br>
=C2=A0 =C2=A0 ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^<br>
=C2=A0 File &quot;/usr/lib/python3.14/unittest/case.py&quot;, line 750, in =
fail<br>
=C2=A0 =C2=A0 raise self.failureException(msg)<br>
AssertionError: &quot;Task ldconfig-native:do_configure couldn&#39;t be use=
d from the cache because:&quot; not found in &#39;NOTE: Reconnecting to bit=
bake server...\nLoading cache...done.\nLoaded 0 entries from dependency cac=
he.\nParsing recipes...done.\nParsing of 1056 .bb files complete (0 cached,=
 1056 parsed). 2133 targets, 55 skipped, 0 masked, 0 errors.\nNOTE: Resolvi=
ng any missing task queue dependencies\n\nBuild Configuration:\nBB_VERSION=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &quot;2.21.0&quot;\nBUILD_SYS=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D &quot;x86_64-linux&quot;\nNAT=
IVELSBSTRING=C2=A0 =C2=A0 =C2=A0 =3D &quot;universal&quot;\nTARGET_SYS=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &quot;x86_64-poky-linux&quot;\nMA=
CHINE=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D &quot;qemux86-64&=
quot;\nSDKMACHINE=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &quot;x86_64&=
quot;\nDISTRO=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &qu=
ot;poky&quot;\nDISTRO_VERSION=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &quot;6.1.99+sn=
apshot-118d4c54d09bee3fb774d3d6a755c64c73d437eb&quot;\nTUNE_FEATURES=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =3D &quot;m64 x86-64-v3&quot;\nmeta=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &quot;mathieu/master-next:=
118d4c54d09bee3fb774d3d6a755c64c73d437eb&quot;\nmeta-yocto-bsp=C2=A0 =C2=A0=
 =C2=A0 =C2=A0\nmeta-poky=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D &quo=
t;contrib/mathieu/master-next:feaa49282f3da1e39194d78ee12258e536afecdb&quot=
;\nmeta-selftest=C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D &quot;master:600d59cde339c2=
b434b16763802be0e18096b0cc&quot;\n\nInitialising tasks...Sstate summary: Wa=
nted 1214 Local 1 Mirrors 0 Missed 1213 Current 1079 (0% match, 47% complet=
e)\ndone.\nRemoving 27 stale sstate objects for arch allarch...done.\nRemov=
ing 139 stale sstate objects for arch qemux86_64...done.\nRemoving 431 stal=
e sstate objects for arch x86-64-v3...done.\nRemoving 517 stale sstate obje=
cts for arch x86_64...done.\nThe differences between the current build and =
any cached tasks start at the following tasks:\nvirtual:native:/srv/pokybui=
ld/yocto-worker/oe-selftest-debian/build/layers/openembedded-core/meta/reci=
pes-devtools/unifdef/unifdef_2.12.bb:do_configure\nvirtual:native:/srv/poky=
build/yocto-worker/oe-selftest-debian/build/layers/openembedded-core/meta/r=
ecipes-extended/pigz/pigz_2.8.bb:do_configure\nvirtual:native:/srv/pokybuil=
d/yocto-worker/oe-selftest-debian/build/layers/openembedded-core/meta/recip=
es-devtools/gnu-config/gnu-config_git.bb:do_configure\n/srv/pokybuild/yocto=
-worker/oe-selftest-debian/build/layers/openembedded-core/meta/recipes-core=
/gettext/gettext-minimal-native_1.0.bb:do_configure\nvirtual:native:/srv/po=
kybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded-core/meta=
/recipes-core/update-rc.d/update-rc.d_0.8.bb:do_configure\n/srv/pokybuild/y=
octo-worker/oe-selftest-debian/build/layers/openembedded-core/meta/recipes-=
extended/texinfo-dummy-native/texinfo-dummy-native.bb:do_configure\nvirtual=
:native:/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openemb=
edded-core/meta/recipes-devtools/makedevs/makedevs_1.0.1.bb:do_configure\nv=
irtual:native:/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/o=
penembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_configure\n/sr=
v/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded-core/=
meta/recipes-extended/timezone/tzcode-native.bb:do_configure\nvirtual:nativ=
e:/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded-=
core/meta/recipes-extended/scdoc/scdoc_1.11.5.bb:do_configure\nNOTE: Writin=
g task signature files\n\nTask unifdef-native:do_configure couldn\&#39;t be=
 used from the cache because:\n=C2=A0 We need hash 53f0c6e5099e6f3b06123afa=
5312e9adb8d39ee4eac0cfa8a8b7fee5e12165a8, most recent matching task was 910=
df1394ae31b19be864dff9e1cac4ecf0e51eca7314b35e00fadf4c79ba931\n=C2=A0 baseh=
ash changed from 7eb93e8c9e6130609907c89888811c7f2f673ffc89a69050daf75d1680=
c8302c to 31c3d44bc1df50d7b9accf8c1061e3cf5aaa8a8bf05713a1f277bddb7087cc70\=
n=C2=A0 Variable base_do_configure value changed:\n@@ -13,3 +13,4 @@\n \t\t=
mkdir -p `dirname ${CONFIGURESTAMPFILE}`\n \t\techo ${BB_TASKHASH} &gt; ${C=
ONFIGURESTAMPFILE}\n \tfi\n+\techo &quot;this changes base_do_configure() d=
efiniton &quot;\n\nTask pigz-native:do_configure couldn\&#39;t be used from=
 the cache because:\n=C2=A0 We need hash 6f7ddf7e93b8093ccc397947d7d900e0f7=
978411d9a7a430474e2beb5ab709b1, most recent matching task was b8a091400d315=
a61430bcc24527d69ff7dfe0a7864137701edbb02a3cc39a8d0\n=C2=A0 basehash change=
d from 86520dd175fd7f2833b4325f7ba840ce386d339895eec068c9ec7e247c3daf1b to =
137419cc13b5ec6c1017a924<br>
<br>
n &quot;\n\nTask tzcode-native:do_configure couldn\&#39;t be used from the =
cache because:\n=C2=A0 We need hash 27a3e593f91e7d13d78060c201b1746385da29b=
763ac67885d939567b222500a, most recent matching task was 32ac853b7765a9f8a1=
99c2d5fc7a96d5e235a213edfd917ddf83148845253182\n=C2=A0 basehash changed fro=
m b310bae9e686b9596f7c1aca7525d047372028f4e015a36d990ee472017a82dd to ae18a=
6b102fb3fe60c06c30f15b1c040e97bd0e3af37f0b1f3232d4fece42aff\n=C2=A0 Variabl=
e base_do_configure value changed:\n@@ -13,3 +13,4 @@\n \t\tmkdir -p `dirna=
me ${CONFIGURESTAMPFILE}`\n \t\techo ${BB_TASKHASH} &gt; ${CONFIGURESTAMPFI=
LE}\n \tfi\n+\techo &quot;this changes base_do_configure() definiton &quot;=
\n\nTask scdoc-native:do_configure couldn\&#39;t be used from the cache bec=
ause:\n=C2=A0 We need hash 0b5789680816a9e58ff840b6c49fd8cdbc1426952fb9e7f0=
0c8870c2eb804ed5, most recent matching task was 1d94578cc52081387a08ce3ab0c=
b37830d1f6025086c17777db1cc27eb1bafe6\n=C2=A0 basehash changed from 3ad0dde=
196441d334453954be0f3d3e7e45dcdcecaf9fc7449542a7022e26450 to 2ecb0aff304d44=
22937d83ad71490c6677475cd93bb319b8a90438371a7e56af\n=C2=A0 Variable base_do=
_configure value changed:\n@@ -13,3 +13,4 @@\n \t\tmkdir -p `dirname ${CONF=
IGURESTAMPFILE}`\n \t\techo ${BB_TASKHASH} &gt; ${CONFIGURESTAMPFILE}\n \tf=
i\n+\techo &quot;this changes base_do_configure() definiton &quot;\nNOTE: T=
asks Summary: Attempted 0 tasks of which 0 didn\&#39;t need to be rerun and=
 all succeeded.&#39; : Item Task ldconfig-native:do_configure couldn&#39;t =
be used from the cache because: not found in output:<br>
NOTE: Reconnecting to bitbake server...<br>
Loading cache...done.<br>
<br>
<a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builders/35/buil=
ds/5451" rel=3D"noreferrer" target=3D"_blank">https://autobuilder.yoctoproj=
ect.org/valkyrie/#/builders/35/builds/5451</a><br>
<a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builders/23/buil=
ds/5471" rel=3D"noreferrer" target=3D"_blank">https://autobuilder.yoctoproj=
ect.org/valkyrie/#/builders/23/builds/5471</a><br>
<a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builders/48/buil=
ds/5253" rel=3D"noreferrer" target=3D"_blank">https://autobuilder.yoctoproj=
ect.org/valkyrie/#/builders/48/builds/5253</a><br>
<br>
Can you have a look at the issue?<br>
<br>
Thanks,<br>
Mathieu<br>
<br>
-- <br>
Mathieu Dubois-Briand, Bootlin<br>
Embedded Linux and Kernel engineering<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer" target=3D"_blank">https:=
//bootlin.com</a><br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature"><div dir=3D"ltr"><div style=3D"color:rgb(34,34,34)">Best Regards,=
</div><div style=3D"color:rgb(34,34,34)">Filipe</div></div></div>

--00000000000033674a066288008c--
