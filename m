Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2758.1797560447595995764
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 18:20:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=JPPVWbjS;
 spf=pass (domain: sifive.com, ip: 209.85.217.48, mailfrom: nylon.chen@sifive.com)
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7dd7b3ba458so110077137.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 18:20:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797560446; cv=none;
        d=google.com; s=arc-20260327;
        b=DwuoNsbv84ZPAJ5tl9RAnxwQGaWgvUQtDy81Fx8mCkPlHSe+cTcyWmo2wkZFL4ggF0
         YpOXNOrfDdlwCv459LH2CagMO7EXl1HsKyUAtIe2EqueKikzKS+zQNQfpQ1uHBvTQiU1
         VEaXEpPNHbHY2qQaYELRM13Zc1RQ2pm0cAFcPtahP9oUmrCxFApNWWo0iBPbUir2nX0Y
         TVlcAHvU63M9iL1wJeSgfmkyvzlzd2D1wzfKeikSfP5hrqm97GbhFyX3dUAoEU2POB/r
         VNLQj9b6hZe+ToMBIV0NYNSu/p0NWlxhMXgUcS95pY5Iq83ivHDOAzO74PThqoQMswYL
         fKMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wr2KjdFJnyDkcR0TkzV7STbgdS7zLCTFHZjwTvrkbXk=;
        fh=CmDIM2/cD3+btxBFnVmUeSjDmW6a0rl0BKfDvH3KACU=;
        b=Ko49+v29zl49tayd4N05ByqXh5u/3icrYLWql9RoJRDPOv1Lpv+givU+jR7F29xfCJ
         TbLHDbWiajadLklytHWfjl98MhRwX0B74Qgz5On+OZ6slbJfovbLTc9s60fFz73yFzg8
         ITwIom6c7tuFXIEvj5NVU5HsKvRXZrEsNKDbbQPClooy11CfDOP7RaZY31ylJFPfJ69F
         M/5KT3R91o9SZa4CjTHm7D4pN0E1tNzeUzQ36vLMtKEs8PY1+JXHNxQ76bZuRIXHcsaH
         dr0CwFPnOx+8boSmwBsW13AHz+VoGndvQAhf9MO56TiVByI9SLFcKM2I5gzZA5Y4eXpj
         +4wA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797560446; x=1798165246; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wr2KjdFJnyDkcR0TkzV7STbgdS7zLCTFHZjwTvrkbXk=;
        b=JPPVWbjS3aiNOd5WynuXwXgf01pcSiZlaCRykBkR6MrLip/hCHqfw+7Z0PJkqx+uSV
         GPJHs6agfYxem4JMf3vyBdYxTldmgRn/xg95vdieeCcRzA6Hz5g+p2uDaFzQb6tf2v0V
         vgqHSqGmcurD0mxjOJ5hGFCLXD66mG+RMPAcgz5qjPJz9tPMB+blG9HPUuAM9KhD30d1
         CJa8/95lvUnP1MqwJy1lQByQ8redtwZXk4nhElgO41h7RtCXPN+bEYFesjZmuIfMBlWx
         0bD93pBVhXC9kX0CVAbq0y1sWMRIJD58Nkzo697WW5xS/EfxrMNWbV1pWQp9KN/nHu6s
         Jy/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560446; x=1798165246;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wr2KjdFJnyDkcR0TkzV7STbgdS7zLCTFHZjwTvrkbXk=;
        b=FsxM7tEFfiLJ76xFPjPQQMFSmxXg1J17dB71o1OkolkYXDKwlwC3Cdetyk5qQyWYAn
         VU1uOAxZRLN5Njy0LYkt6M0y6EePjIJr1iLlpIoZQW3xUnGQjBJBSIKK8e35CyivklGF
         K8MOy5T04hIPNPoHdUcsgkYdP8ujJWXnSW4J/K+BriYXCqEJpT/aKjiP2uxoE8sC1I2I
         NytC2NcAzunkKGcWrnjtoHfQuhuISgKHsWzv4pS/JStmtP65vT0k6WGSFDKYTRF53yyF
         JtoVazQyPrQNQfagSlXvTpuXxgLIj6tUbZgdVA0zmKzVDnsOqOWpLrG0q++tgjneeeBQ
         Gy3A==
X-Gm-Message-State: AB4q+uH4GzyYQm9oahP22ek3CqB91w7Xa+STV5uuDIl5E807gBQvPTAr
	TW49Bw4HdplcJHjHnjb6iFuoUg0Eztpj8y3KDRkAhD1+THJ2TID7luV3UXE+BQ5eIisoZ+5GEGX
	TBxjk6hszfcp2LhW054QXyWBr1a7Zwc76oJRTlO1Hgg==
X-Gm-Gg: AZFdTZc9W/+wHqk9wx55cWtWZfQaOghtO0GIy9Q6hY8F203h6n5iEq7gw+ODX/WXtSo
	vSOOYYK1CwD8AK/FObii9E2RXPZMOIL6MqO8yGWRruTILj0Ebho9pTGdPGrkOLkDOmm4FJi/RE4
	pjVK5HzjLkq7v7JyfJrhtjhjCUGZaIxcZM8ljwaCjmuREcyzS4wy3ifbDdst0goaxXCKNUij5Vo
	6meO6hvI5HyxLAjA5mrKrbwmbYWwISizKkzvw2/ZCOv5Wy+Z6yUmVce/78mvFNM8/CHK28LmKHI
	PSTJ5rRh0eRQ28WdtWYO08JstXKJSsGGXHsiO5y4Gm/uKSYz1B1wNANS85MWfuUyUgfNfe/N9CD
	kvoqCc2Xo6M9dY0CRzL+nOtUAnmsh8swN5tvFnLaUVQqrCvD222VkanWcS+p+WV6g3ITkTw9nJv
	WjefiJ/A==
X-Received: by 2002:a67:e7c4:0:b0:7d2:ca2b:ad5b with SMTP id
 ada2fe7eead31-7dd5fd37a4cmr1829284137.42.1797560446590; Thu, 17 Dec 2026
 18:20:46 -0800 (PST)
MIME-Version: 1.0
References: <20261217095511.909837-1-nylon.chen@sifive.com>
 <20261217095511.909837-2-nylon.chen@sifive.com> <CADWMC-bKd-mMunBYxg6xki+QVfF84+7_BVHNjKjebh-rYaOYug@mail.gmail.com>
In-Reply-To: <CADWMC-bKd-mMunBYxg6xki+QVfF84+7_BVHNjKjebh-rYaOYug@mail.gmail.com>
From: "Nylon Chen" <nylon.chen@sifive.com>
Date: Fri, 18 Dec 2026 10:20:34 +0800
X-Gm-Features: Aa3M54qvzFvceDaK8LBTCPYb0xRkM9HipJ3yPi1b3-jTNx-oEGbvrD0dgagERA8
Message-ID: <CAHh=Yk-jEB0cC0RKNRnu5Mw5sAxQN7PdG5htXFAK=p8Du1dZEw@mail.gmail.com>
Subject: Re: [OE-core] [RFC PATCH 1/4] optee-os: add recipe for OP-TEE Trusted OS
To: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Cc: openembedded-core@lists.openembedded.org, thomas.perrot@bootlin.com, 
	ross.burton@arm.com, raj.khem@gmail.com, quaresma.jose@gmail.com, 
	meta-arm@lists.yoctoproject.org, peter.lin@sifive.com, zong.li@sifive.com, 
	greentime.hu@sifive.com, michelangelo.desimone@sifive.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:29:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253261

Hi Jose,
Thanks for the review. I will restructure the series as you suggested
and send v2 soon:

- The first commit will be a verbatim copy of the recipes from
meta-arm, referencing the source commit in the commit message.
- The RISC-V changes (and any Arm-specific adjustments) will follow in
separate commits so the diffs are easy to review.

Nylon Chen

Jose Quaresma <jose.quaresma@oss.qualcomm.com> =E6=96=BC 2026=E5=B9=B412=E6=
=9C=8817=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=886:36=E5=AF=AB=E9=81=
=93=EF=BC=9A
>
> Hi Nylon,
>
> Thanks for the series proposal.
>
> On Thu, Dec 17, 2026 at 9:59=E2=80=AFAM Nylon Chen via openembedded-core =
<nylon.chen=3Dsifive.com@lists.openembedded.org> wrote:
>>
>> Move the generic optee-os recipe out of meta-arm so that non-Arm BSPs
>> (RISC-V in particular) can build OP-TEE OS without depending on
>> meta-arm. The shared optee.inc base (COMPATIBLE_MACHINE, OPTEEMACHINE,
>> OPTEE_ARCH) is generalized: it now maps riscv64 to OP-TEE's "rv64"
>> arch and "virt" QEMU platform in addition to the existing arm/aarch64
>> mappings, and drops Arm board-specific machines (e.g. genericarm64)
>> that belong to meta-arm, not oe-core. Arm-only logic (BTI/PAuth,
>> FF-A/Secure Partition support) is left out of this generic recipe.
>
>
> I think we should first copy what exists as is in meta-arm without change=
s and
> mention the git sha reference for where it was copied from.
>
> The changes required to support  RISC-V should be introduced in
> a second commit, so that the modifications made are clearly visible.
> In my opinion, this makes the review process easier.
>
> Jose
>
>>
>> Pinned to upstream release 4.11.0; SRCREV verified against the
>> upstream 4.11.0 git tag.
>>
>> Tested by building optee-os and optee-os-tadevkit for MACHINE=3Dqemuarm6=
4
>> and MACHINE=3Dqemuriscv64.
>>
>> AI-Generated: Claude Code, Claude Sonnet 5.5
>> Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
>> ---
>>  meta/conf/distro/include/maintainers.inc      |  2 +
>>  .../optee/optee-os-tadevkit_4.11.0.bb         | 27 ++++++
>>  meta/recipes-security/optee/optee-os.inc      | 95 +++++++++++++++++++
>>  .../recipes-security/optee/optee-os_4.11.0.bb |  6 ++
>>  meta/recipes-security/optee/optee.inc         | 45 +++++++++
>>  5 files changed, 175 insertions(+)
>>  create mode 100644 meta/recipes-security/optee/optee-os-tadevkit_4.11.0=
.bb
>>  create mode 100644 meta/recipes-security/optee/optee-os.inc
>>  create mode 100644 meta/recipes-security/optee/optee-os_4.11.0.bb
>>  create mode 100644 meta/recipes-security/optee/optee.inc
>>
>> diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro=
/include/maintainers.inc
>> index 86074ebb5d..03e3afc1c2 100644
>> --- a/meta/conf/distro/include/maintainers.inc
>> +++ b/meta/conf/distro/include/maintainers.inc
>> @@ -583,6 +583,8 @@ RECIPE_MAINTAINER:pn-opkg =3D "Alex Stewart <alex.st=
ewart@ni.com>"
>>  RECIPE_MAINTAINER:pn-opkg-arch-config =3D "Alex Stewart <alex.stewart@n=
i.com>"
>>  RECIPE_MAINTAINER:pn-opkg-keyrings =3D "Alex Stewart <alex.stewart@ni.c=
om>"
>>  RECIPE_MAINTAINER:pn-opkg-utils =3D "Alex Stewart <alex.stewart@ni.com>=
"
>> +RECIPE_MAINTAINER:pn-optee-os =3D "Unassigned <unassigned@yoctoproject.=
org>"
>> +RECIPE_MAINTAINER:pn-optee-os-tadevkit =3D "Unassigned <unassigned@yoct=
oproject.org>"
>>  RECIPE_MAINTAINER:pn-orc =3D "Unassigned <unassigned@yoctoproject.org>"
>>  RECIPE_MAINTAINER:pn-os-release =3D "Ross Burton <ross.burton@arm.com>"
>>  RECIPE_MAINTAINER:pn-ovmf =3D "Unassigned <unassigned@yoctoproject.org>=
"
>> diff --git a/meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb b/m=
eta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb
>> new file mode 100644
>> index 0000000000..fff5bf5669
>> --- /dev/null
>> +++ b/meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb
>> @@ -0,0 +1,27 @@
>> +require recipes-security/optee/optee-os_${PV}.bb
>> +
>> +SUMMARY =3D "OP-TEE Trusted OS TA devkit"
>> +DESCRIPTION =3D "OP-TEE TA devkit for build TAs"
>> +HOMEPAGE =3D "https://www.op-tee.org/"
>> +
>> +DEPENDS +=3D "python3-pycryptodome-native"
>> +DEPENDS:append:toolchain-clang =3D " lld-native"
>> +
>> +do_install() {
>> +    #install TA devkit
>> +    install -d ${D}${includedir}/optee/export-user_ta/
>> +    for f in ${B}/export-ta_${OPTEE_ARCH}/* ; do
>> +        cp -aR $f ${D}${includedir}/optee/export-user_ta/
>> +    done
>> +}
>> +
>> +do_deploy() {
>> +       echo "Do not inherit do_deploy from optee-os."
>> +}
>> +
>> +SPDX_DEPLOY_ALLOW_EMPTY:task-deploy =3D "1"
>> +
>> +FILES:${PN} =3D "${includedir}/optee/"
>> +
>> +# Build paths are currently embedded
>> +INSANE_SKIP:${PN}-dev +=3D "buildpaths"
>> diff --git a/meta/recipes-security/optee/optee-os.inc b/meta/recipes-sec=
urity/optee/optee-os.inc
>> new file mode 100644
>> index 0000000000..b90e379a50
>> --- /dev/null
>> +++ b/meta/recipes-security/optee/optee-os.inc
>> @@ -0,0 +1,95 @@
>> +SUMMARY =3D "OP-TEE Trusted OS"
>> +DESCRIPTION =3D "Open Portable Trusted Execution Environment - Trusted =
side of the TEE"
>> +HOMEPAGE =3D "https://www.op-tee.org/"
>> +
>> +LICENSE =3D "BSD-2-Clause"
>> +LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Dc1f21c4f72f372ef38a5a4aee55e=
c173"
>> +
>> +inherit deploy python3native
>> +require optee.inc
>> +
>> +CVE_PRODUCT =3D "linaro:op-tee \
>> +               op-tee:op-tee_os \
>> +               trustedfirmware:op-tee"
>> +
>> +DEPENDS =3D "python3-pyelftools-native python3-cryptography-native"
>> +
>> +DEPENDS:append:toolchain-clang =3D " lld-native compiler-rt"
>> +
>> +SRC_URI =3D "git://github.com/OP-TEE/optee_os.git;protocol=3Dhttps;${OP=
TEE_SRC_URI_BRANCH_OR_TAG}"
>> +
>> +B =3D "${WORKDIR}/build"
>> +
>> +EXTRA_OEMAKE +=3D " \
>> +    PLATFORM=3D${OPTEEMACHINE} \
>> +    CFG_${OPTEE_CORE}_core=3Dy \
>> +    CROSS_COMPILE_core=3D${HOST_PREFIX} \
>> +    CROSS_COMPILE_ta_${OPTEE_ARCH}=3D${HOST_PREFIX} \
>> +    AFLAGS=3D"${CFLAGS}" \
>> +    ta-targets=3Dta_${OPTEE_ARCH} \
>> +    O=3D${B} \
>> +"
>> +EXTRA_OEMAKE +=3D " HOST_PREFIX=3D${HOST_PREFIX}"
>> +EXTRA_OEMAKE +=3D " CROSS_COMPILE64=3D${HOST_PREFIX}"
>> +
>> +# Enable BTI in optee
>> +EXTRA_OEMAKE +=3D "${@bb.utils.contains('MACHINE_FEATURES', 'arm-branch=
-protection', ' CFG_TA_BTI=3D1 CFG_CORE_PAUTH=3Dy CFG_TA_PAUTH=3Dy', '', d)=
}"
>> +
>> +# If several .bbappends wants to add an early TA, and they both do
>> +# EXTRA_OEMAKE +=3D 'EARLY_TA_PATHS=3D"..."', only one of them will tak=
e
>> +# effect. Instead, create a bitbake variable holding the entire list,
>> +# which the .bbappends can append to, and add a single EARLY_TA_PATHS=
=3D
>> +# to the make cmdline here. Similarly for the in-tree ones.
>> +#
>> +# Note that it is not necessary to explicitly pass CFG_EARLY_TA=3Dy as
>> +# the build systems sets that itself if either list is non-empty (and
>> +# errors out if CFG_EARLY_TA was explicitly set to n).
>> +EARLY_TA_PATHS =3D ""
>> +CFG_IN_TREE_EARLY_TAS =3D ""
>> +
>> +EXTRA_OEMAKE +=3D "${@'EARLY_TA_PATHS=3D"' + d.getVar('EARLY_TA_PATHS')=
 + '"' if d.getVar('EARLY_TA_PATHS') else ''}"
>> +EXTRA_OEMAKE +=3D "${@'CFG_IN_TREE_EARLY_TAS=3D"' + d.getVar('CFG_IN_TR=
EE_EARLY_TAS') + '"' if d.getVar('CFG_IN_TREE_EARLY_TAS') else ''}"
>> +
>> +LDFLAGS[unexport] =3D "1"
>> +CPPFLAGS[unexport] =3D "1"
>> +AS[unexport] =3D "1"
>> +LD[unexport] =3D "1"
>> +
>> +do_compile() {
>> +    oe_runmake -C ${S} all
>> +}
>> +do_compile[cleandirs] =3D "${B}"
>> +
>> +do_install() {
>> +    #install core in firmware
>> +    install -d ${D}${nonarch_base_libdir}/firmware/
>> +    install -m 644 ${B}/core/*.bin ${B}/core/tee.elf ${D}${nonarch_base=
_libdir}/firmware/
>> +
>> +    #install tas in optee_armtz
>> +    install -d ${D}${nonarch_base_libdir}/optee_armtz/
>> +    install -m 444 ${B}/ta/*/*.ta ${D}${nonarch_base_libdir}/optee_armt=
z
>> +}
>> +
>> +PACKAGE_ARCH =3D "${MACHINE_ARCH}"
>> +
>> +do_deploy() {
>> +    install -d ${DEPLOYDIR}/${MLPREFIX}optee
>> +    install -m 644 ${D}${nonarch_base_libdir}/firmware/* ${DEPLOYDIR}/$=
{MLPREFIX}optee
>> +
>> +    install -d ${DEPLOYDIR}/${MLPREFIX}optee/ta
>> +    install -m 644 ${B}/ta/*/*.elf ${DEPLOYDIR}/${MLPREFIX}optee/ta
>> +}
>> +
>> +addtask deploy before do_build after do_install
>> +
>> +SYSROOT_DIRS +=3D "${nonarch_base_libdir}/firmware"
>> +
>> +PACKAGES +=3D "${PN}-ta"
>> +FILES:${PN} =3D "${nonarch_base_libdir}/firmware/"
>> +FILES:${PN}-ta =3D "${nonarch_base_libdir}/optee_armtz/*"
>> +
>> +
>> +# note: "textrel" is not triggered on all archs
>> +INSANE_SKIP:${PN} =3D "textrel"
>> +INSANE_SKIP:${PN}-dev =3D "staticdev"
>> +INHIBIT_PACKAGE_STRIP =3D "1"
>> diff --git a/meta/recipes-security/optee/optee-os_4.11.0.bb b/meta/recip=
es-security/optee/optee-os_4.11.0.bb
>> new file mode 100644
>> index 0000000000..8c1526ec5d
>> --- /dev/null
>> +++ b/meta/recipes-security/optee/optee-os_4.11.0.bb
>> @@ -0,0 +1,6 @@
>> +require recipes-security/optee/optee-os.inc
>> +
>> +DEPENDS +=3D "dtc-native"
>> +
>> +# v4.11.0
>> +SRCREV =3D "f54190f22611dd5ad5d22546fd4209aa100f56bd"
>> diff --git a/meta/recipes-security/optee/optee.inc b/meta/recipes-securi=
ty/optee/optee.inc
>> new file mode 100644
>> index 0000000000..64c4ca97ca
>> --- /dev/null
>> +++ b/meta/recipes-security/optee/optee.inc
>> @@ -0,0 +1,45 @@
>> +UPSTREAM_CHECK_GITTAGREGEX =3D "^(?P<pver>\d+(\.\d+)+)$"
>> +
>> +# Use tags for versioned recipes, but keep _git recipes on master.
>> +OPTEE_SRC_URI_BRANCH_OR_TAG ?=3D "${@'branch=3Dmaster' if d.getVar('PV'=
) =3D=3D 'git' or d.getVar('PV').endswith('+git') else 'tag=3D%s;nobranch=
=3D1' % d.getVar('PV')}"
>> +
>> +COMPATIBLE_MACHINE ?=3D "invalid"
>> +COMPATIBLE_MACHINE:qemuarm64 ?=3D "qemuarm64"
>> +COMPATIBLE_MACHINE:qemuarm ?=3D "qemuarm"
>> +COMPATIBLE_MACHINE:qemuriscv64 ?=3D "qemuriscv64"
>> +# Please add supported machines below or set it in .bbappend or .conf
>> +
>> +OPTEEMACHINE ?=3D "${MACHINE}"
>> +OPTEEMACHINE:aarch64:qemuall ?=3D "vexpress-qemu_armv8a"
>> +OPTEEMACHINE:arm:qemuall ?=3D "vexpress-qemu_virt"
>> +OPTEEMACHINE:qemuriscv64 ?=3D "virt"
>> +
>> +OPTEE_ARCH =3D "null"
>> +OPTEE_ARCH:arm =3D "arm32"
>> +OPTEE_ARCH:aarch64 =3D "arm64"
>> +OPTEE_ARCH:riscv64 =3D "rv64"
>> +OPTEE_CORE =3D "${@d.getVar('OPTEE_ARCH').upper()}"
>> +
>> +# Set here but not passed to EXTRA_OEMAKE by default as that breaks
>> +# the optee-os build
>> +TA_DEV_KIT_DIR =3D "${STAGING_INCDIR}/optee/export-user_ta"
>> +
>> +# Assume that our TOOLCHAIN matches OP-TEE's COMPILER
>> +EXTRA_OEMAKE +=3D "V=3D1 \
>> +                 COMPILER=3D${TOOLCHAIN} \
>> +                 OPTEE_CLIENT_EXPORT=3D${STAGING_DIR_HOST}${prefix} \
>> +                 TEEC_EXPORT=3D${STAGING_DIR_HOST}${prefix} \
>> +                "
>> +
>> +# optee_os needs the generic Make ARCH=3D value in addition to PLATFORM=
=3D for
>> +# architectures where it is not the implicit default (currently riscv).
>> +EXTRA_OEMAKE:append:riscv64 =3D " ARCH=3Driscv"
>> +
>> +# python3-cryptography needs the legacy provider, so set OPENSSL_MODULE=
S to the
>> +# right path until this is relocated automatically.
>> +export OPENSSL_MODULES =3D "${STAGING_LIBDIR_NATIVE}/ossl-modules"
>> +
>> +CFLAGS +=3D "--sysroot=3D${STAGING_DIR_HOST}"
>> +
>> +# See the rationale in https://github.com/f-secure-foundry/advisories/b=
lob/master/Security_Advisory-Ref_FSC-HWSEC-VR2021-0001-OP-TEE_TrustZone_byp=
ass.txt.
>> +CVE_STATUS[CVE-2021-36133] =3D "disputed: devices shipped open for deve=
lopment purposes"
>> --
>> 2.43.7
>>
>>
>>=20
>>
