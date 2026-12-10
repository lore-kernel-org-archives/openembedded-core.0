Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19466.1796905165368818159
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 04:19:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BT+Kp/8l;
 spf=pass (domain: gmail.com, ip: 74.125.224.41, mailfrom: vgharaee@gmail.com)
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1957730d50.3
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 04:19:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796905164; cv=none;
        d=google.com; s=arc-20260327;
        b=GYWdD+bWX1dn+lXdP/4BxtwJp4roI16Oc1+OdnmYFg4+zUjScVhJZrtyuu/jllz+Z4
         TF8oiWBgR7n+7X2Ninsxru0HLp6qOiTy3jsH5HEtTC5wZVNaSGPxw4DN2HD1SFmbjq3o
         GkFOIlaQ0KihhiPfrUxdd42yJN6D2rkMNe6t4YA4MdqnYNsWy0OU9fDAq1d7/QfJm5RY
         F1D0VELD+6ZHP0GZI0+SgwhklND0GmHb0k9paILGSrlmYn1ey2114S0BFNP7LQzU0gSY
         amsAmfwNF9dlZ2xWSX8LsXbgxefTqVMN5EBqC+jU6i7xytuS9EURMk4iYK+Z78fVtV8G
         Fp7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Fiw8dQe19pEbPAYxK0USvEsE2WzXb/KLlDRQCcKbp3Q=;
        fh=K7mZQcnnEJVx51kPZnNzyVsG5LCcIs1JJWokIlvPX54=;
        b=TwOwEfnuOWjSTlaF+OB66d/R/mjvQgVqXBYo/bvSLOx4Jq0KQmnZV3qgXHQxkBBlp4
         7YQ8VEmmSbfwkBT0d/uiIvTOfI0dhgyR9gxbLcxRSUdDOlTLoTPvCygM8gLNNGt6wG4+
         /70Vi6Z1plY1E5q4Z0nZwTITExNhnvu33YxAcI/G1DyRc0Rsnc5iwuu5M+vmIIPMpPKM
         ieAwNsO7HP7Y+vxONp1IDPyoaXSzNMd6q3cqFo4KwZk3GrKwR2rtxxLAmpwipsMnibw0
         jD1iGqO0cXn8NehVTqwLyK9mmNkfE5Q6LBMdLaqBjjih4jIEG/ZgydWW8hZsgj+4mnpZ
         x9hQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905164; x=1797509964; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fiw8dQe19pEbPAYxK0USvEsE2WzXb/KLlDRQCcKbp3Q=;
        b=BT+Kp/8lhQ/2tCiJL8I+hBcovWzMbnigiybbE1cReV0YB/jfDvgtRsNcHf9wH5bW5g
         LmdvcR+EBvN2ZBVoZrekZMYO3GdeiJAu61jghphlzDirjhTV0ExyQi0LkGOoMbxqO3Z6
         NQQ2HDqqDF6pVd485s97/GY4lIccrosfeHxHYeh400KBUUhO/T7i9uhdH8iFpUVGHquk
         xQWm851XTMtdgxX2Lvm0cSstEoA3wwfe3rOuvpDZd2O9t6gsF7N7rSwoukNDSN0gR4HC
         VSTeu9WHvpRGijSnGSeucPluhrcOfrofZ5nAoTHKyef1JtKXZUmAH3Q40/yejln19Zae
         pUhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905164; x=1797509964;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fiw8dQe19pEbPAYxK0USvEsE2WzXb/KLlDRQCcKbp3Q=;
        b=WlctJ0xJ6ZHc+QBsAOw1sNJQVEjC6y5fDP59QTHWwdj6pfqowSAx0VWyYkJDotEOu7
         1TfBEByd7dGArpeLjxR0CXTPckAUOlUjZwwHvordrvSLLRlkgSlTOL+yqMOjOjSjuM8E
         kCx8lOmdYcR6bQopJ+P09w/YKzehWi5ErQMe3zOUoFVKV7yrtdXAgaNGSPQv62EtsJqr
         TQKwOW6n3lu2kMvLgjsPu8q8Y/g19CN5G+RCIL5JGu21UuJxBXI2lQUfvedZwqCer6zQ
         G6RL909EUG76Rc84jgXn99zZXKzXYe2SqGasqK7HIICVN34y898fruoH3ApERzrJcKqA
         gjTA==
X-Gm-Message-State: APuU4Z8iJLMk7KsVpumLzbJmCfsMIQo+CNICiS8fKimroUx+w1vkkFBu
	b74fojvauhV2gdlh5hEGcJZiNwKF9VCqPoP6bSn3Ebp1MfeECAjc8rnx92lheUzBqgJzomxl/QH
	2zrJ3Yi0mBM3aV7+P4N9/6HQMyJuQCQc=
X-Gm-Gg: AZFdTZfxqqQlvaAjV5hxiu08+gy1D8Ho0llSZ5If0KaTjh8PL1KuuOeRaq4JyRdFtLq
	Au5M8W46EXv68FSlyWwA3MWTnzAw+c/BPXYEfanYtjw5gDsMGcvQphMhBsLhzYVSJr1Ha4GREZE
	eMRCGhdP7X2W5Gf6+7xjy6du6ntsokY5VTlmpGcJTQWVmOfVz9F5vafdesDHv6epJ3XOARpL2FR
	qSrD9dMvk+lnqPmCFyvm1wfsge4mw0EOXJiH1/m7KwlV06VG3mAzTOTua8ArRryfRXRP4dQMxC/
	PsZ5x34txyY74XZjv1vFkF2BS+E5wkRrcDe9mpOdASn1ACVPk4PdV8wAC8AvR1MJ5IpgJSK567A
	BrL6c38bgLEwtfbYTwfMRF7tm6T66zzp7QHDv0dSyn6hlrgloBl71PGj0ZSuw0/sCXkw42j4hQk
	4avhbjuJWujksSob0=
X-Received: by 2002:a05:690e:80b:20b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-6802db2e7ccmr1398957d50.74.1796905164296; Thu, 10 Dec 2026
 04:19:24 -0800 (PST)
MIME-Version: 1.0
References: <20261105164826.1340446-1-vgharaee@gmail.com> <AM7PR10MB3745D3AAA754F10125BC8CDA8E402@AM7PR10MB3745.EURPRD10.PROD.OUTLOOK.COM>
In-Reply-To: <AM7PR10MB3745D3AAA754F10125BC8CDA8E402@AM7PR10MB3745.EURPRD10.PROD.OUTLOOK.COM>
From: "Vahid Gharaee" <vgharaee@gmail.com>
Date: Thu, 10 Dec 2026 13:19:56 +0100
X-Gm-Features: Aa3M54pV_h0jpXEf3dQt7xD2FYrh36XXqx-ExrIGAZYMti04Xh7CrZXfEUaKh9Y
Message-ID: <CANOGoQLWiK3dwU5bjtTge5kag_J6Eg3SJUp5NK4DvLCz1r985A@mail.gmail.com>
Subject: Re: [OE-core] [PATCH v4 0/6] kernel-fit-image: Add support for multiple kernels and FIT configurations
To: "Freihofer, Adrian" <adrian.freihofer@siemens.com>
Cc: "openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="0000000000000355b20662469633"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:32:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252516

--0000000000000355b20662469633
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Adrian,

Thank you for taking the time to review and rework the series. I went
through your changes and agree with the restructuring, the simplified
dependency handling, and the improvements to the selftests.

I have now completed the functional validation of your branch using the
following revisions:

   -

   OE-Core: 5a3c56984d718b259eea010cb7831db1f02fc088
   -

   BitBake: ee2e1cff02316d5b3a6af56cdf1c7ec15dff2d85

All the following tests passed:

   -

   BitBake recipe parsing
   -

   fitimage.FitImagePyTests (17/17)
   -

   test_fit_image_multiple_kernels
   -

   test_fit_image_ext_dtb_dtbo
   -

   test_fit_image_ext_dtb_vendored

Additionally, I tested the multiconfig scenario on qemuarm64 with two
different kernel providers:

   -

   kernel-a: linux-yocto
   -

   kernel-b: linux-yocto-rt

Building mc:kernel-a:linux-yocto-fitimage successfully produced a single
FIT image containing both kernels. I verified the configuration mapping and
confirmed that the SHA256 hashes of the embedded kernels matched those of
the independently deployed binaries.

I also tested the resulting FIT image using U-Boot in QEMU:

   -

   Explicit selection of conf-1: Linux 7.2.15-yocto-standard (PREEMPT)
   -

   Explicit selection of conf-rt: Linux 7.2.15-rt5-yocto-preempt-rt
   (PREEMPT_RT)
   -

   Automatic selection of the default configuration (conf-rt)

All three kernel startup tests were successful. The tests were performed
without a root filesystem, using an existing build environment and sstate
cache.

I have not observed any functional regressions.

One minor cosmetic observation is that the generated description for conf-r=
t
is "0 Linux kernel", although it references a valid kernel.

Overall, I am happy with your implementation and the structure of the
series. Please feel free to restore my Signed-off-by tags and submit the
series as v5.

Thank you again for your constructive feedback and the effort you put into
improving the series. I also learned quite a bit from your review.

Best regards,
Vahid


On Sat, Nov 28, 2026 at 3:42=E2=80=AFPM Freihofer, Adrian <
adrian.freihofer@siemens.com> wrote:

> Hi Vahid,
>
> Thanks again for working on this. I went through v4 in detail and have
> some findings as well as a proposed brach for a v5.
>
> Series structure
>
>    - The series is not bisectable. The selftests (patch 3) and the
>    documentation (patch 2) come before the API and the class changes they=
 use
>    (patch 4).
>    - The FIT_CONFIGS/FIT_CONF_DEFAULT feature is split between patch 1
>    and patch 4, and patch 4 also "hardens" code from patch 1. Fixups like=
 this
>    should be squashed into the patch that introduces the code.
>    - The vendored DTB fix (patch 6) is independent of the multi-kernel It
>    should come first, so it can also be backported.
>    - Patches 1 and 2 have no commit message body. Please explain what
>    changes and why.
>
> kernel-fit-image.bbclass
>
>    - fit_kernel_deployed_files() parses BB_TASKDEPDATA and sstate
>    manifests to find the files of the additional kernels. That depends on
>    bitbake and sstate internals. The deployed files are known from
>    FIT_KERNEL_FILENAME and the deploy directory, so I would drop it.
>    - The anonymous python mixes bb.fatal() and bb.parse.SkipRecipe for
>    the same kind of configuration error. Please use one consistently.
>    - The vendored alias for an overridden kernel DTB is emitted without
>    The configurations of all other external DTBs get the compatible strin=
g,
>    the alias doesn't.
>
> oe/fitimage.py
>
>    - Trailing whitespace (around line 636).
>    - Packing the flag values into "?"-separated strings in the selftests
>    is fragile. get_bb_vars_flags() already returns dicts.
>
> Selftests
>
>    - _python_only_test is a test-internal switch passed through bb_vars,
>    which is meant to hold BitBake variables. The python-only tests can cr=
eate
>    a temporary deploy directory with the files they need instead.
>    - Nothing tests the prebuilt-kernel path (FIT_KERNEL_FILENAME without
>    a recipe) or FIT_KERNEL_MULTICONFIG.
>    - test_fit_image_ext_dtb_vendored_override only runs on qemuarm64. It
>    largely duplicates test_vendored_dtb_with_kernel_dtbvendored and
>    test_fit_image_ext_dtb_dtbo.
>
> History check of the vendored DTB fix
>
>    - I went through the history of this code: the OE 5.0
>    kernel-fitimage.bbclass, 05d0c7342d (new class), 4297b94c37 (vendored
>    configuration names, Marek) and 3bceb2dabe (FIT_CONF_DEFAULT_DTB mappi=
ng,
>    Ryan). The fix fits in. 4297b94c37 did not cover kernel DTBs overridde=
n by
>    EXTERNAL_KERNEL_DEVICETREE, so their vendored configuration was lost. =
That
>    also broke FIT_CONF_DEFAULT_DTB and FIT_CONF_MAPPINGS entries referrin=
g to
>    it. The fix keeps the external DTB as the override (unchanged since
>    05d0c7342d) and only restores the configuration name. The commit messa=
ge
>    now references these commits.
>
>
>
> To keep things moving, I reworked the series into a proposal for v5. You
> can find it here:
> https://git.openembedded.org/openembedded-core-contrib/log/?h=3Dadrianf/f=
it-improvements-multi-kernels
> For now I dropped your Signed-off tags, but if you agree with the propose=
d
> changes I could add them back and send the patches as a v5. Alternatively
> you can send a v5, if you like.
> Would you be able to test and review these patches again and let me know
> how we should proceed?
>
> Regards,
> Adrian
> ------------------------------
> *From:* Vahid Gharaee via openembedded-core <vgharaee=3D
> gmail.com@lists.openembedded.org>
> *Sent:* Thursday, November 5, 2026 17:48
> *To:* openembedded-core@lists.openembedded.org <
> openembedded-core@lists.openembedded.org>
> *Subject:* [OE-core] [PATCH v4 0/6] kernel-fit-image: Add support for
> multiple kernels and FIT configurations
>
> From: Vahid Gharaee <vgharaee@gmail.com>
>
> These extends kernel-fit-image.bbclass
> to support multiple kernel images in a single FIT image,
> with custom configurations selecting the required kernel
> and device tree. The main use case is to package different
> kernel variants, for example a standard and a real-time kernel,
> into one FIT image. Additional kernels can be provided by
> another recipe, through BitBake multiconfig, or as prebuilt files.
> The serie also adds validation for kernel and configuration
> references, improves handling of DTB aliases,
> and extends the FIT selftests.
>
> Changes since v3:
>     - Rebased onto current OE-Core master.
>     - Adapted to the upstream removal of synthetic FIT_LOADABLE_* variabl=
e
> values.
>     - Updated FIT configuration tests to retrieve BitBake variable flags
> through get_bb_vars_flags().
>     - Preserved compatibility with existing Python-only FIT test fixtures=
.
>
> Validation:
>     - bitbake -p
>     - oe-selftest -r fitimage.FitImagePyTests (16 passed)
>     - oe-selftest -r
> fitimage.KernelFitImageRecipeTests.test_fit_image_multiple_kernels
>     - oe-selftest -r
> fitimage.KernelFitImageRecipeTests.test_fit_image_ext_dtb_vendored_overri=
de
>
> All passed.
>
> Vahid Gharaee (6):
>   oe.fitimage: Support multiple kernel nodes and configuration selection
>   oe.fitimage: add metadata for multiple kernels
>   oe.selftest: Add tests for multi-kernel FIT config
>   oe.fitimage: Add custom configurations and harden multi-kernel
>     handling
>   oe.selftest: Improve FIT DTB alias validation
>   kernel-fit-image: preserve vendored DTB aliases for external overrides
>
>  .../recipes-test/ext-dtb/test-dtbs-as-ext.bb  |  11 +
>  meta/classes-recipe/kernel-fit-image.bbclass  | 136 ++++++-
>  meta/conf/image-fitimage.conf                 |  55 +++
>  meta/lib/oe/fitimage.py                       |  95 ++++-
>  meta/lib/oeqa/selftest/cases/fitimage.py      | 359 ++++++++++++++++--
>  5 files changed, 607 insertions(+), 49 deletions(-)
>
>
> base-commit: 35d103be8b1a2346b7d0a7ff83745ad74d6817e2
> --
> 2.56.0
>
>

--0000000000000355b20662469633
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p><span>Hi Adrian,</span></p><p><span>Thank you for takin=
g the time to review and rework the series. I went through your changes and=
 agree with the restructuring, the simplified dependency handling, and the =
improvements to the selftests.</span></p><p><span>I have now completed the =
functional validation of your branch using the following revisions:</span><=
/p><ul><li><p><span>OE-Core: </span><code dir=3D"ltr"><span>5a3c56984d718b2=
59eea010cb7831db1f02fc088</span></code></p></li><li><p><span>BitBake: </spa=
n><code dir=3D"ltr"><span>ee2e1cff02316d5b3a6af56cdf1c7ec15dff2d85</span></=
code></p></li></ul><p><span>All the following tests passed:</span></p><ul><=
li><p><span>BitBake recipe parsing</span></p></li><li><p><code dir=3D"ltr">=
<span>fitimage.FitImagePyTests</span></code><span> (17/17)</span></p></li><=
li><p><code dir=3D"ltr"><span>test_fit_image_multiple_kernels</span></code>=
</p></li><li><p><code dir=3D"ltr"><span>test_fit_image_ext_dtb_dtbo</span><=
/code></p></li><li><p><code dir=3D"ltr"><span>test_fit_image_ext_dtb_vendor=
ed</span></code></p></li></ul><p><span>Additionally, I tested the multiconf=
ig scenario on qemuarm64 with two different kernel providers:</span></p><ul=
><li><p><code dir=3D"ltr"><span>kernel-a</span></code><span>: linux-yocto</=
span></p></li><li><p><code dir=3D"ltr"><span>kernel-b</span></code><span>: =
linux-yocto-rt</span></p></li></ul><p><span>Building </span><code dir=3D"lt=
r"><span>mc:kernel-a:linux-yocto-fitimage</span></code><span> successfully =
produced a single FIT image containing both kernels. I verified the configu=
ration mapping and confirmed that the SHA256 hashes of the embedded kernels=
 matched those of the independently deployed binaries.</span></p><p><span>I=
 also tested the resulting FIT image using U-Boot in QEMU:</span></p><ul><l=
i><p><span>Explicit selection of </span><code dir=3D"ltr"><span>conf-1</spa=
n></code><span>: Linux 7.2.15-yocto-standard (PREEMPT)</span></p></li><li><=
p><span>Explicit selection of </span><code dir=3D"ltr"><span>conf-rt</span>=
</code><span>: Linux 7.2.15-rt5-yocto-preempt-rt (PREEMPT_RT)</span></p></l=
i><li><p><span>Automatic selection of the default configuration (</span><co=
de dir=3D"ltr"><span>conf-rt</span></code><span>)</span></p></li></ul><p><s=
pan>All three kernel startup tests were successful. The tests were performe=
d without a root filesystem, using an existing build environment and sstate=
 cache.</span></p><p><span>I have not observed any functional regressions.<=
/span></p><p><span>One minor cosmetic observation is that the generated des=
cription for </span><code dir=3D"ltr"><span>conf-rt</span></code><span> is =
&quot;0 Linux kernel&quot;, although it references a valid kernel.</span></=
p><p><span>Overall, I am happy with your implementation and the structure o=
f the series. Please feel free to restore my Signed-off-by tags and submit =
the series as v5.</span></p><p><span>Thank you again for your constructive =
feedback and the effort you put into improving the series. I also learned q=
uite a bit from your review.</span></p><p><span>Best regards,</span><br><sp=
an>Vahid</span></p><br></div><br><div class=3D"gmail_quote gmail_quote_cont=
ainer"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Nov 28, 2026 at 3:42=
=E2=80=AFPM Freihofer, Adrian &lt;<a href=3D"mailto:adrian.freihofer@siemen=
s.com">adrian.freihofer@siemens.com</a>&gt; wrote:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid =
rgb(204,204,204);padding-left:1ex"><div class=3D"msg-7947716030739435815">




<div dir=3D"ltr">
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
Hi Vahid,</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
<br>
</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
Thanks again for working on this. I went through v4 in detail and have some=
 findings as well as a proposed brach for a v5.</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
<br>
</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
Series structure</div>
<ul>
<li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:rg=
b(0,0,0)">
<div role=3D"presentation">The series is not bisectable. The selftests (pat=
ch 3) and the documentation (patch 2) come before the API and the class cha=
nges they use (patch 4).</div>
</li><li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;col=
or:rgb(0,0,0)">
<div role=3D"presentation">The FIT_CONFIGS/FIT_CONF_DEFAULT feature is spli=
t between patch 1 and patch 4, and patch 4 also &quot;hardens&quot; code fr=
om patch 1. Fixups like this should be squashed into the patch that introdu=
ces the code.</div>
</li><li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;col=
or:rgb(0,0,0)">
<div role=3D"presentation">The vendored DTB fix (patch 6) is independent of=
 the multi-kernel It should come first, so it can also be backported.</div>
</li><li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;col=
or:rgb(0,0,0)">
<div role=3D"presentation">Patches 1 and 2 have no commit message body. Ple=
ase explain what changes and why.</div>
</li></ul>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
kernel-fit-image.bbclass</div>
<ul>
<li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:rg=
b(0,0,0)">
<div role=3D"presentation">fit_kernel_deployed_files() parses BB_TASKDEPDAT=
A and sstate manifests to find the files of the additional kernels. That de=
pends on bitbake and sstate internals. The deployed files are known from FI=
T_KERNEL_FILENAME
 and the deploy directory, so I would drop it.</div>
</li><li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;col=
or:rgb(0,0,0)">
<div role=3D"presentation">The anonymous python mixes bb.fatal() and bb.par=
se.SkipRecipe for the same kind of configuration error. Please use one cons=
istently.</div>
</li><li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;col=
or:rgb(0,0,0)">
<div role=3D"presentation">The vendored alias for an overridden kernel DTB =
is emitted without The configurations of all other external DTBs get the co=
mpatible string, the alias doesn&#39;t.</div>
</li></ul>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
oe/fitimage.py</div>
<ul>
<li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:rg=
b(0,0,0)">
<div role=3D"presentation">Trailing whitespace (around line 636).</div>
</li><li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;col=
or:rgb(0,0,0)">
<div role=3D"presentation">Packing the flag values into &quot;?&quot;-separ=
ated strings in the selftests is fragile. get_bb_vars_flags() already retur=
ns dicts.</div>
</li></ul>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
Selftests</div>
<ul>
<li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:rg=
b(0,0,0)">
<div role=3D"presentation">_python_only_test is a test-internal switch pass=
ed through bb_vars, which is meant to hold BitBake variables. The python-on=
ly tests can create a temporary deploy directory with the files they need i=
nstead.</div>
</li><li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;col=
or:rgb(0,0,0)">
<div role=3D"presentation">Nothing tests the prebuilt-kernel path (FIT_KERN=
EL_FILENAME without a recipe) or FIT_KERNEL_MULTICONFIG.</div>
</li><li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;col=
or:rgb(0,0,0)">
<div role=3D"presentation">test_fit_image_ext_dtb_vendored_override only ru=
ns on qemuarm64. It largely duplicates test_vendored_dtb_with_kernel_dtbven=
dored and test_fit_image_ext_dtb_dtbo.</div>
</li></ul>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
History check of the vendored DTB fix</div>
<ul>
<li style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:rg=
b(0,0,0)">
<div role=3D"presentation">I went through the history of this code: the OE =
5.0 kernel-fitimage.bbclass, 05d0c7342d (new class), 4297b94c37 (vendored c=
onfiguration names, Marek) and 3bceb2dabe (FIT_CONF_DEFAULT_DTB mapping, Ry=
an). The fix
 fits in. 4297b94c37 did not cover kernel DTBs overridden by EXTERNAL_KERNE=
L_DEVICETREE, so their vendored configuration was lost. That also broke FIT=
_CONF_DEFAULT_DTB and FIT_CONF_MAPPINGS entries referring to it. The fix ke=
eps the external DTB as the override
 (unchanged since 05d0c7342d) and only restores the configuration name. The=
 commit message now references these commits.</div>
</li></ul>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
<br>
</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
<br>
</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
To keep things moving, I reworked the series into a proposal for v5. You ca=
n find it here:
<a href=3D"https://git.openembedded.org/openembedded-core-contrib/log/?h=3D=
adrianf/fit-improvements-multi-kernels" id=3D"m_-7947716030739435815OWAe053=
c13e-a856-38e2-3b10-7ff5c417ec69" target=3D"_blank">
https://git.openembedded.org/openembedded-core-contrib/log/?h=3Dadrianf/fit=
-improvements-multi-kernels</a></div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
For now I dropped your Signed-off tags, but if you agree with the proposed =
changes I could add them back and send the patches as a v5. Alternatively y=
ou can send a v5, if you like.</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
Would you be able to test and review these patches again and let me know ho=
w we should proceed?</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
<br>
</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
Regards,</div>
<div style=3D"font-family:Arial,Helvetica,sans-serif;font-size:10pt;color:r=
gb(0,0,0)">
Adrian</div>
<div id=3D"m_-7947716030739435815appendonsend"></div>
<hr style=3D"display:inline-block;width:98%">
<div id=3D"m_-7947716030739435815divRplyFwdMsg" dir=3D"ltr"><font face=3D"C=
alibri, sans-serif" style=3D"font-size:11pt" color=3D"#000000"><b>From:</b>=
 Vahid Gharaee via openembedded-core &lt;vgharaee=3D<a href=3D"mailto:gmail=
.com@lists.openembedded.org" target=3D"_blank">gmail.com@lists.openembedded=
.org</a>&gt;<br>
<b>Sent:</b> Thursday, November 5, 2026 17:48<br>
<b>To:</b> <a href=3D"mailto:openembedded-core@lists.openembedded.org" targ=
et=3D"_blank">openembedded-core@lists.openembedded.org</a> &lt;<a href=3D"m=
ailto:openembedded-core@lists.openembedded.org" target=3D"_blank">openembed=
ded-core@lists.openembedded.org</a>&gt;<br>
<b>Subject:</b> [OE-core] [PATCH v4 0/6] kernel-fit-image: Add support for =
multiple kernels and FIT configurations</font>
<div>=C2=A0</div>
</div>
<div><font size=3D"2"><span style=3D"font-size:11pt">
<div>From: Vahid Gharaee &lt;<a href=3D"mailto:vgharaee@gmail.com" target=
=3D"_blank">vgharaee@gmail.com</a>&gt;<br>
<br>
These extends kernel-fit-image.bbclass <br>
to support multiple kernel images in a single FIT image,<br>
with custom configurations selecting the required kernel <br>
and device tree. The main use case is to package different <br>
kernel variants, for example a standard and a real-time kernel,<br>
into one FIT image. Additional kernels can be provided by <br>
another recipe, through BitBake multiconfig, or as prebuilt files.<br>
The serie also adds validation for kernel and configuration <br>
references, improves handling of DTB aliases, <br>
and extends the FIT selftests.<br>
<br>
Changes since v3:<br>
=C2=A0=C2=A0=C2=A0 - Rebased onto current OE-Core master.<br>
=C2=A0=C2=A0=C2=A0 - Adapted to the upstream removal of synthetic FIT_LOADA=
BLE_* variable values.<br>
=C2=A0=C2=A0=C2=A0 - Updated FIT configuration tests to retrieve BitBake va=
riable flags through get_bb_vars_flags().<br>
=C2=A0=C2=A0=C2=A0 - Preserved compatibility with existing Python-only FIT =
test fixtures.<br>
<br>
Validation:<br>
=C2=A0=C2=A0=C2=A0 - bitbake -p<br>
=C2=A0=C2=A0=C2=A0 - oe-selftest -r fitimage.FitImagePyTests (16 passed)<br=
>
=C2=A0=C2=A0=C2=A0 - oe-selftest -r fitimage.KernelFitImageRecipeTests.test=
_fit_image_multiple_kernels<br>
=C2=A0=C2=A0=C2=A0 - oe-selftest -r fitimage.KernelFitImageRecipeTests.test=
_fit_image_ext_dtb_vendored_override<br>
<br>
All passed.<br>
<br>
Vahid Gharaee (6):<br>
=C2=A0 oe.fitimage: Support multiple kernel nodes and configuration selecti=
on<br>
=C2=A0 oe.fitimage: add metadata for multiple kernels<br>
=C2=A0 oe.selftest: Add tests for multi-kernel FIT config<br>
=C2=A0 oe.fitimage: Add custom configurations and harden multi-kernel<br>
=C2=A0=C2=A0=C2=A0 handling<br>
=C2=A0 oe.selftest: Improve FIT DTB alias validation<br>
=C2=A0 kernel-fit-image: preserve vendored DTB aliases for external overrid=
es<br>
<br>
=C2=A0.../recipes-test/ext-dtb/<a href=3D"http://test-dtbs-as-ext.bb" targe=
t=3D"_blank">test-dtbs-as-ext.bb</a>=C2=A0 |=C2=A0 11 +<br>
=C2=A0meta/classes-recipe/kernel-fit-image.bbclass=C2=A0 | 136 ++++++-<br>
=C2=A0meta/conf/image-fitimage.conf=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 55 +++<br=
>
=C2=A0meta/lib/oe/fitimage.py=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 |=C2=A0 95 ++++-<br>
=C2=A0meta/lib/oeqa/selftest/cases/fitimage.py=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 | 359 ++++++++++++++++--<br>
=C2=A05 files changed, 607 insertions(+), 49 deletions(-)<br>
<br>
<br>
base-commit: 35d103be8b1a2346b7d0a7ff83745ad74d6817e2<br>
-- <br>
2.56.0<br>
<br>
</div>
</span></font></div>
</div>

</div></blockquote></div>

--0000000000000355b20662469633--
