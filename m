Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1794.1796403767912733595
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 09:02:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=RzGaomf8;
 spf=pass (domain: snapchat.com, ip: 209.85.221.45, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1064552f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 09:02:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403766; cv=none;
        d=google.com; s=arc-20260327;
        b=jJLH+8uiOUs9LwrOJBuXZv/O9i2RWI4O6XJOgoGi9emujmCLEoFvcbEWDlGgPKpw+k
         FgfajzuYqiUQp4RDZOVCXrjn9vKn9qxaDL+z7iPcI1DpQwufyGT5o6qWmNRlFK7dArbG
         Fxnu6KBaXPmm7mkPPFnTIFLbvrrRjP5a6GTovu0i7IB2ryPMkDgaHsosqPfd9eCJqpSk
         FfP4hvQLisk4fsB+qcPSy+ZXsHdbWClKEGIavLl5SsXa6m1p5UHLD0AEF1wVJp+YvcYx
         qy46vmAxU3nCxvOpEeNudnGTj2QIi0sQ8APHNSJwm+zZ9EaXuAduy7HqF4r4ckE9oO/c
         1gDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wd1DMYD0P8PfQRdjRtsW6EB9Y8Wd09ASASFftVa9N0I=;
        fh=TGF7TVa5Eshw5M6K2XLmjdIMKFhrsPaliuC+tv7wzuY=;
        b=WSartYFQxK0WzmJjvnIG3lAhGMpLFXbG0QwPn/ZYbpHbworrlPqOznJkjfw34txASB
         cZ/OLDSlIfb+wgIDO67tWtYRrLKWxTbvY6oOBEiZue1cnuq3g3Isq/7uX25OrjSGtc5B
         5KBaGcLx+0o6Rhm7zCSlXLr/M9TsyCjsipoQlI0YwuROb0fdroaunKS1ulqvISM4IE/r
         WeM/yO2JIL0bYC2GJwMHH+e86LvvF4snEL86MnkGyKj3WdKeLDLPls7wMp00gfxMepmY
         viEASHXjDSMGWQmfjZu8b6onI26ZFR6QDjECU1zH2fa/3S8PfkUZg1aMIDIJmdgBtcAu
         0JXg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1796403766; x=1797008566; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wd1DMYD0P8PfQRdjRtsW6EB9Y8Wd09ASASFftVa9N0I=;
        b=RzGaomf8cqNzkkpYVrQI88u8qQdehEUqgCY2nW7J3seCqjVbHEvru5A+yWbcazAdz/
         X+i13FVVAaYmCJq/CzlJQESOIxkt5TynDZAiFxrHAV4J7CS32AhiH+MXCqh0T7JDkI/H
         QIPIm5vr8sHt8Fnx8qbCPsnYh9KSqrTfD+ev4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403766; x=1797008566;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wd1DMYD0P8PfQRdjRtsW6EB9Y8Wd09ASASFftVa9N0I=;
        b=BcUQkJL4lt7PDhBZFGmGigpwoIWg1KYQmqUvtz+s2/bq70pp+SRstNMyGGwQJ/1UIx
         feDgP+y6esV1cy+VGzf5Xew++NXcEtnDu5gRCBJvY3SJtBsYCLgG1Zd1pLvjH8B8YnRO
         aROt5PL4cPlvsovzo9tjnol9gOqJuwZe1fHT+tTcjg58+HHeHKe/BJWIll1z/3snHxSx
         25F1xhnRSZPiARK6ng/ZeTjiMw9rVlTcXb2LOrvO/4RvnqCToVJkiyC2HnYIKzmzuT6W
         qngqbMwjRlMjwYADziFVCG0i6cRfarkDIPZkydi4qy/xsu6h7PJWuYLpIEEA9wFSetXX
         rx+Q==
X-Gm-Message-State: AB4q+uENVfiihf/EasY8CPmTtuE7OSy8dUVOkK9MD7273P5o/1gV345O
	6ZQ7hNjIFIO1QEqj3f4dNSfAjBycyI3zOTDgslweJbwEuYSF1J4+dEj35IXIj3Ma3VbURfafbDn
	q9cH70m8h/CN0yd+dVXR0+y5mVdko5TfKSCTe6AuFqg==
X-Gm-Gg: AZFdTZea8xg/wEXkTsRPN9R1+yiMKTSFI5OQZgLMuGmvCBt0Qn79+TPkLqMavttducz
	2Uxm3KU9ffz45RCCo8CJav94POiUxqwRacmsJlJhwLbjNXXHAVurWgfyCnRIrUngZZ1jq5lNqDA
	OjAucOVqjafRs/e4RYm2Hq2X/UXJE6MswewxFl3D/M8VWblOJ3RgLXjf5DK/nHNfcfAzhnwvzI1
	IGMAlGEZbJ9S2c5huqFmYe4a07D2FhremMjPQ3HQMNUDuyLz8kiejcwUi5vBwxufrXuNQ+GHR0W
	nsNt2Lue0TbAHaeFfOqyk5AHbb1DcvhY4ESPuuBbJtcdVemQdvGRf8p6VYcVhpaQ9ashVZo48jo
	0HoxxD3jY8X5GD0H6/DnICJVuLqejTo344lrN2GpjRSfPmU158ONEaN8ktNFUn8Ogo2WIjHWyA7
	kaj87YGCJnd031HXg28WbxEZBOAQuV
X-Received: by 2002:a5d:6f13:0:b0:490:a3e7:8af3 with SMTP id
 ffacd0b85a97d-4d1ea1d5fc3mr5021172f8f.35.1796403766089; Fri, 04 Dec 2026
 09:02:46 -0800 (PST)
MIME-Version: 1.0
References: <20261202205446.2442999-1-ecordonnier@snap.com>
 <20261202205446.2442999-3-ecordonnier@snap.com> <DNBR1X3O29DU.13N1NI6YVYR7N@bootlin.com>
In-Reply-To: <DNBR1X3O29DU.13N1NI6YVYR7N@bootlin.com>
From: Etienne Cordonnier <ecordonnier@snap.com>
Date: Fri, 4 Dec 2026 18:02:34 +0100
X-Gm-Features: Aa3M54pndRoG9QoICStbGUNIBb_vXI-ioeMAre6V7SF1lgyQXJq5PqdmracK3lQ
Message-ID: <CAHUKmYZx5_tAMavEa4_wohGQTMRUDeOg=gqVLaaqRTGddehnYg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH v4 2/2] archiver.bbclass: remove .git from
 original git source archives
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000005a1eaf0661d1d8ed"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 17:02:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252004

--0000000000005a1eaf0661d1d8ed
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mathieu,

in https://lists.openembedded.org/g/openembedded-core/message/251855 , I
indicated that the v4 of the oe-core patches drops the bitbake patch from
v3. The tests were run with the v4 oe-core patches and the bitbake patch
from v3, and thus fail.
Please drop the patch "fetch/git: return the shallow tarball as localpath
when there is no clone" from bitbake master-next.

=C3=89tienne

On Fri, Dec 4, 2026 at 7:54=E2=80=AFAM Mathieu Dubois-Briand <
mathieu.dubois-briand@bootlin.com> wrote:

> On Wed Dec 2, 2026 at 9:54 PM CET, Etienne Cordonnier via
> openembedded-core wrote:
> > From: Etienne Cordonnier <ecordonnier@snap.com>
> >
> > The unpacked tree of a git source includes its .git, which has no use i=
n
> the
> > archive. The .git of a clone has no objects, only a reference to DL_DIR
> via
> > objects/info/alternates, and the .git of a shallow tarball duplicates t=
he
> > sources, which roughly doubles the archive. Remove it, and the .git
> files of
> > submodules. Keep it with nocheckout (and bareclone), where the
> repository is
> > the source.
> >
> > AI-Generated: Claude Code with Claude Haiku 5.5
> > Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
> > ---
>
> Hi Etienne,
>
> Thanks for the new version.
>
> It looks like one of the tests is now failing:
>
> 2026-12-03 19:33:27,668 - oe-selftest - INFO -
> archiver.Archiver.test_archiver_mode_original_git_shallow
> (subunit.RemotedTestCase)
> 2026-12-03 19:33:27,668 - oe-selftest - INFO -  ... FAIL
>
> Stderr:
> NOTE: Reconnecting to bitbake server...
> 2026-12-03 19:33:27,668 - oe-selftest - INFO - 1: 16/57 655/844 (546.88s)
> (1 failed) (archiver.Archiver.test_archiver_mode_original_git_shallow)
> 2026-12-03 19:33:27,668 - oe-selftest - INFO -
> testtools.testresult.real._StringException: Traceback (most recent call
> last):
>   File
> "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded=
-core/meta/lib/oeqa/selftest/cases/archiver.py",
> line 213, in test_archiver_mode_original_git_shallow
>     names =3D self._get_original_git_archive_names(target)
>   File
> "/srv/pokybuild/yocto-worker/oe-selftest-debian/build/layers/openembedded=
-core/meta/lib/oeqa/selftest/cases/archiver.py",
> line 286, in _get_original_git_archive_names
>     self.assertEqual(len(archives), 1, 'Expected one source archive for
> %s, found %s' % (target, archives))
>
> ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^=
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/usr/lib/python3.14/unittest/case.py", line 925, in assertEqual
>     assertion_func(first, second, msg=3Dmsg)
>     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/usr/lib/python3.14/unittest/case.py", line 918, in
> _baseAssertEqual
>     raise self.failureException(msg)
> AssertionError: 0 !=3D 1 : Expected one source archive for gitrepotest,
> found []
>
>
> https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__autobuilder.yoctop=
roject.org_valkyrie_-23_builders_35_builds_5404&d=3DDwIFaQ&c=3DncDTmphkJTvj=
IDPh0hpF_4vCHvabgGkICC2epckfdiw&r=3DAhkbNonVuMIGRfPx_Qj9TsRih1DULJTKUkSGa66=
m67E&m=3DvG8PZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRitPY3ibuFM_v_FJEhxJZMnbZg&s=
=3DwnNCbThtVCw2hltWdi04RdExCzk3zbsCgYDG4hrUIVM&e=3D
>
> https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__autobuilder.yoctop=
roject.org_valkyrie_-23_builders_48_builds_5208&d=3DDwIFaQ&c=3DncDTmphkJTvj=
IDPh0hpF_4vCHvabgGkICC2epckfdiw&r=3DAhkbNonVuMIGRfPx_Qj9TsRih1DULJTKUkSGa66=
m67E&m=3DvG8PZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRitPY3ibuFM_v_FJEhxJZMnbZg&s=
=3DtRZ_iTLAf2_p63R9s-JPopLCuobl2swt8QS8fJuJQF8&e=3D
>
> https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__autobuilder.yoctop=
roject.org_valkyrie_-23_builders_23_builds_5427&d=3DDwIFaQ&c=3DncDTmphkJTvj=
IDPh0hpF_4vCHvabgGkICC2epckfdiw&r=3DAhkbNonVuMIGRfPx_Qj9TsRih1DULJTKUkSGa66=
m67E&m=3DvG8PZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRitPY3ibuFM_v_FJEhxJZMnbZg&s=
=3DE5AIIKY_H2Qc973ddQDhMpGrUt6pflSrQb60dcxpUI8&e=3D
>
> Can you have a look at the issue?
>
> Thanks,
> Mathieu
>
> --
> Mathieu Dubois-Briand, Bootlin
> Embedded Linux and Kernel engineering
>
> https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__bootlin.com&d=3DDw=
IFaQ&c=3DncDTmphkJTvjIDPh0hpF_4vCHvabgGkICC2epckfdiw&r=3DAhkbNonVuMIGRfPx_Q=
j9TsRih1DULJTKUkSGa66m67E&m=3DvG8PZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRitPY3i=
buFM_v_FJEhxJZMnbZg&s=3DfQXpPDMGOR8JHiKM_VZ5w3gXuTpTu_hHu33VCLSJ5W0&e=3D
>
>

--0000000000005a1eaf0661d1d8ed
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Mathieu,<br><br>in=C2=A0<a href=3D"https://lists.openem=
bedded.org/g/openembedded-core/message/251855" target=3D"_blank">https://li=
sts.openembedded.org/g/openembedded-core/message/251855</a> , I indicated t=
hat the v4 of the oe-core patches drops the bitbake patch from v3. The test=
s were run with the v4 oe-core patches and the bitbake patch from v3, and t=
hus fail.<br>Please drop the patch &quot;fetch/git: return the shallow tarb=
all as localpath when there is no clone&quot; from bitbake master-next.<br>=
<br>=C3=89tienne</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">On Fri, Dec 4, 2026 at 7:54=E2=80=AFAM Mathieu Dubois-Brian=
d &lt;<a href=3D"mailto:mathieu.dubois-briand@bootlin.com" target=3D"_blank=
">mathieu.dubois-briand@bootlin.com</a>&gt; wrote:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid =
rgb(204,204,204);padding-left:1ex">On Wed Dec 2, 2026 at 9:54 PM CET, Etien=
ne Cordonnier via openembedded-core wrote:<br>
&gt; From: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@snap.com" t=
arget=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
&gt;<br>
&gt; The unpacked tree of a git source includes its .git, which has no use =
in the<br>
&gt; archive. The .git of a clone has no objects, only a reference to DL_DI=
R via<br>
&gt; objects/info/alternates, and the .git of a shallow tarball duplicates =
the<br>
&gt; sources, which roughly doubles the archive. Remove it, and the .git fi=
les of<br>
&gt; submodules. Keep it with nocheckout (and bareclone), where the reposit=
ory is<br>
&gt; the source.<br>
&gt;<br>
&gt; AI-Generated: Claude Code with Claude Haiku 5.5<br>
&gt; Signed-off-by: Etienne Cordonnier &lt;<a href=3D"mailto:ecordonnier@sn=
ap.com" target=3D"_blank">ecordonnier@snap.com</a>&gt;<br>
&gt; ---<br>
<br>
Hi Etienne,<br>
<br>
Thanks for the new version.<br>
<br>
It looks like one of the tests is now failing:<br>
<br>
2026-12-03 19:33:27,668 - oe-selftest - INFO - archiver.Archiver.test_archi=
ver_mode_original_git_shallow (subunit.RemotedTestCase)<br>
2026-12-03 19:33:27,668 - oe-selftest - INFO -=C2=A0 ... FAIL<br>
<br>
Stderr:<br>
NOTE: Reconnecting to bitbake server...<br>
2026-12-03 19:33:27,668 - oe-selftest - INFO - 1: 16/57 655/844 (546.88s) (=
1 failed) (archiver.Archiver.test_archiver_mode_original_git_shallow)<br>
2026-12-03 19:33:27,668 - oe-selftest - INFO - testtools.testresult.real._S=
tringException: Traceback (most recent call last):<br>
=C2=A0 File &quot;/srv/pokybuild/yocto-worker/oe-selftest-debian/build/laye=
rs/openembedded-core/meta/lib/oeqa/selftest/cases/archiver.py&quot;, line 2=
13, in test_archiver_mode_original_git_shallow<br>
=C2=A0 =C2=A0 names =3D self._get_original_git_archive_names(target)<br>
=C2=A0 File &quot;/srv/pokybuild/yocto-worker/oe-selftest-debian/build/laye=
rs/openembedded-core/meta/lib/oeqa/selftest/cases/archiver.py&quot;, line 2=
86, in _get_original_git_archive_names<br>
=C2=A0 =C2=A0 self.assertEqual(len(archives), 1, &#39;Expected one source a=
rchive for %s, found %s&#39; % (target, archives))<br>
=C2=A0 =C2=A0 ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^=
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^<br>
=C2=A0 File &quot;/usr/lib/python3.14/unittest/case.py&quot;, line 925, in =
assertEqual<br>
=C2=A0 =C2=A0 assertion_func(first, second, msg=3Dmsg)<br>
=C2=A0 =C2=A0 ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^<br>
=C2=A0 File &quot;/usr/lib/python3.14/unittest/case.py&quot;, line 918, in =
_baseAssertEqual<br>
=C2=A0 =C2=A0 raise self.failureException(msg)<br>
AssertionError: 0 !=3D 1 : Expected one source archive for gitrepotest, fou=
nd []<br>
<br>
<a href=3D"https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__autobuild=
er.yoctoproject.org_valkyrie_-23_builders_35_builds_5404&amp;d=3DDwIFaQ&amp=
;c=3DncDTmphkJTvjIDPh0hpF_4vCHvabgGkICC2epckfdiw&amp;r=3DAhkbNonVuMIGRfPx_Q=
j9TsRih1DULJTKUkSGa66m67E&amp;m=3DvG8PZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRit=
PY3ibuFM_v_FJEhxJZMnbZg&amp;s=3DwnNCbThtVCw2hltWdi04RdExCzk3zbsCgYDG4hrUIVM=
&amp;e=3D" rel=3D"noreferrer" target=3D"_blank">https://urldefense.proofpoi=
nt.com/v2/url?u=3Dhttps-3A__autobuilder.yoctoproject.org_valkyrie_-23_build=
ers_35_builds_5404&amp;d=3DDwIFaQ&amp;c=3DncDTmphkJTvjIDPh0hpF_4vCHvabgGkIC=
C2epckfdiw&amp;r=3DAhkbNonVuMIGRfPx_Qj9TsRih1DULJTKUkSGa66m67E&amp;m=3DvG8P=
ZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRitPY3ibuFM_v_FJEhxJZMnbZg&amp;s=3DwnNCbT=
htVCw2hltWdi04RdExCzk3zbsCgYDG4hrUIVM&amp;e=3D</a> <br>
<a href=3D"https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__autobuild=
er.yoctoproject.org_valkyrie_-23_builders_48_builds_5208&amp;d=3DDwIFaQ&amp=
;c=3DncDTmphkJTvjIDPh0hpF_4vCHvabgGkICC2epckfdiw&amp;r=3DAhkbNonVuMIGRfPx_Q=
j9TsRih1DULJTKUkSGa66m67E&amp;m=3DvG8PZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRit=
PY3ibuFM_v_FJEhxJZMnbZg&amp;s=3DtRZ_iTLAf2_p63R9s-JPopLCuobl2swt8QS8fJuJQF8=
&amp;e=3D" rel=3D"noreferrer" target=3D"_blank">https://urldefense.proofpoi=
nt.com/v2/url?u=3Dhttps-3A__autobuilder.yoctoproject.org_valkyrie_-23_build=
ers_48_builds_5208&amp;d=3DDwIFaQ&amp;c=3DncDTmphkJTvjIDPh0hpF_4vCHvabgGkIC=
C2epckfdiw&amp;r=3DAhkbNonVuMIGRfPx_Qj9TsRih1DULJTKUkSGa66m67E&amp;m=3DvG8P=
ZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRitPY3ibuFM_v_FJEhxJZMnbZg&amp;s=3DtRZ_iT=
LAf2_p63R9s-JPopLCuobl2swt8QS8fJuJQF8&amp;e=3D</a> <br>
<a href=3D"https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__autobuild=
er.yoctoproject.org_valkyrie_-23_builders_23_builds_5427&amp;d=3DDwIFaQ&amp=
;c=3DncDTmphkJTvjIDPh0hpF_4vCHvabgGkICC2epckfdiw&amp;r=3DAhkbNonVuMIGRfPx_Q=
j9TsRih1DULJTKUkSGa66m67E&amp;m=3DvG8PZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRit=
PY3ibuFM_v_FJEhxJZMnbZg&amp;s=3DE5AIIKY_H2Qc973ddQDhMpGrUt6pflSrQb60dcxpUI8=
&amp;e=3D" rel=3D"noreferrer" target=3D"_blank">https://urldefense.proofpoi=
nt.com/v2/url?u=3Dhttps-3A__autobuilder.yoctoproject.org_valkyrie_-23_build=
ers_23_builds_5427&amp;d=3DDwIFaQ&amp;c=3DncDTmphkJTvjIDPh0hpF_4vCHvabgGkIC=
C2epckfdiw&amp;r=3DAhkbNonVuMIGRfPx_Qj9TsRih1DULJTKUkSGa66m67E&amp;m=3DvG8P=
ZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6JZRitPY3ibuFM_v_FJEhxJZMnbZg&amp;s=3DE5AIIK=
Y_H2Qc973ddQDhMpGrUt6pflSrQb60dcxpUI8&amp;e=3D</a> <br>
<br>
Can you have a look at the issue?<br>
<br>
Thanks,<br>
Mathieu<br>
<br>
-- <br>
Mathieu Dubois-Briand, Bootlin<br>
Embedded Linux and Kernel engineering<br>
<a href=3D"https://urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__bootlin.c=
om&amp;d=3DDwIFaQ&amp;c=3DncDTmphkJTvjIDPh0hpF_4vCHvabgGkICC2epckfdiw&amp;r=
=3DAhkbNonVuMIGRfPx_Qj9TsRih1DULJTKUkSGa66m67E&amp;m=3DvG8PZCHtPW8gtOfxH3NU=
Ba5IGk5BCiJ8zKy6JZRitPY3ibuFM_v_FJEhxJZMnbZg&amp;s=3DfQXpPDMGOR8JHiKM_VZ5w3=
gXuTpTu_hHu33VCLSJ5W0&amp;e=3D" rel=3D"noreferrer" target=3D"_blank">https:=
//urldefense.proofpoint.com/v2/url?u=3Dhttps-3A__bootlin.com&amp;d=3DDwIFaQ=
&amp;c=3DncDTmphkJTvjIDPh0hpF_4vCHvabgGkICC2epckfdiw&amp;r=3DAhkbNonVuMIGRf=
Px_Qj9TsRih1DULJTKUkSGa66m67E&amp;m=3DvG8PZCHtPW8gtOfxH3NUBa5IGk5BCiJ8zKy6J=
ZRitPY3ibuFM_v_FJEhxJZMnbZg&amp;s=3DfQXpPDMGOR8JHiKM_VZ5w3gXuTpTu_hHu33VCLS=
J5W0&amp;e=3D</a> <br>
<br>
</blockquote></div>

--0000000000005a1eaf0661d1d8ed--
