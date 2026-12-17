Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17779.1797503783872933979
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=OCwQ7D8u;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=dcw67D+H;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cTlB508765
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hsUPz7p4n/o0eINBR+IgZxYR
	PL3Jx82bxx4HNpwRTlw=; b=OCwQ7D8uWkELgdib1fLPkwRQ21cooUnkbTEOteLy
	RyUADw8Iz1H+Czy/iN1YlOG/Fn7CDeCLLSoFjq8JT5AiETQ2AmGoY15nkUMIg7sx
	+ONCQ0XCM4ENfzTzQgea/8RYExSVXot6xJ+TkFulHMKiRs0H4ZM1O1zqZVMTeogP
	XwLDjxH943Gfdz9WAk3Qb9ttvj6H4pfukvrhPkiyzCagcwG5tPgtuFiO0gKehcBH
	MPkH7yXeLxrGl+Jh+P9HveBTzvsXN0NGbjwP+hUMMOgZQWgnYlv/2R5Y5CAVBcnh
	7Q03Ol8XMJM2Uw/1A1cupn8kHv3HdfWe1q+alNvsnhDrJg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3671-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:22 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923d5f78210so10121726d6.2
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797503782; cv=none;
        d=google.com; s=arc-20260327;
        b=QBKVchSD9b66Nre/zgtI1XlIRcmRmFThoEmrWyVCXsJ6jN6MdSqpMyqjuw3Mlx2lM6
         +PJckMZlQM8rnEDNzmLeFLyw2MWX3ecE1VI7kNL3sCI+mJxkYRkpfIBGJ95WtNE8JW/B
         rhW6oNqJlKSXYxopa14G5XInuIyr9kPYPUiWP+wD+wD6rsX9AohN42VGpqRBSv1VwHu8
         72gkMW8uRKtiva57CrT4fnm3sgDCTL+BpAALMNWltsY2UE/at2TXecFIBxBrG0ZXNOsO
         GkTdkftFVIdG2OXjnHB28Vz/PPh93PQfAl4gIDtaOUmo18joerqH18nG76naYKLDoP3c
         g3kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hsUPz7p4n/o0eINBR+IgZxYRPL3Jx82bxx4HNpwRTlw=;
        fh=+xMf+AA15r/b7timP5I+LZXstWQ0xd3fY1aa12iBCL8=;
        b=Ks13oHTa6RHmlE5KC02+gz+28QzBP1GpDXDAJu0ui9XD2ItSOFF/1NxK5aWN3DIAah
         URP9KNgDQijxx41RSAaiggJuEVm1JAlpzsA/gkddAIpp7mIG+HSeEiMMWD++PlUudh97
         FiucsjhSGILiTTjzceRUL7fbpWL4Q7jBqQshHYXI7faj4gJIhrnpCV+zvTlrPTWNL80A
         GPLoY07gbf1RLji5pBzaXP1nzPIo00nUQRftX2KY+u50nB3H9opNPNHc+ztBgFaC+/Gl
         az3mNZbsoX8IEgy+a0zLIc/5Sh6m63kE7AShf2usB70fG5393McHVS2+PU3IFu2RDej/
         QKeQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503782; x=1798108582; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hsUPz7p4n/o0eINBR+IgZxYRPL3Jx82bxx4HNpwRTlw=;
        b=dcw67D+HiidJRG7tmOoRHod9A0SKfzWmvIx5t2o7zY4eypamNObY0XbSUzuYs2/+kH
         OHt0hGxZ3XVLzjXniUeNjf5p0eExU7cbV9lkkezxtoR/nJTv0i6Biv/BgwwLmL5I6S2a
         PjYNDpGBZnj1+6XKRrbmt8Qblq0u+Qfu6ZsR3t8yf+if0HkAgzQmWT7G5PJkxWig0NBW
         Ymsh9KOJWG+cEKuQgsLgbqOLWlzJsUM6JWTwj0nENhftO+tU7N9hOKCp6/H46CWGBEC7
         nm5usfqyJkGbOtE+P8eOxH5PJI1Mhj+m72wlm/msrB4GCeLOSWzASmgYj1jCcINSmCyM
         6XIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503782; x=1798108582;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hsUPz7p4n/o0eINBR+IgZxYRPL3Jx82bxx4HNpwRTlw=;
        b=jgcyhhj1JXZBgZb8uP+I2R8pjT+NPptrZEzzwmVO30pddx5JN6XTA1W0u/U7UVGn5s
         XVDGexJyvzHqy63t5/ZLaeyaLQFXhegpYcRtZKow7iy/olXc8gh8q+SQRmSfHhAz9hM9
         4oQObfPspGupx3fFVESlJ9fp2Sy5v0ACzKfO7gm9eDjbMzJWbt9GGpiNAY6iOt3zJmi7
         oVP2sEoGQFw6UOIrVPfp2H4N156VLlr3LJNYEzu91pucVCAxuZb6RgyWypISAn0ACMqx
         e+gew8/Tgtxb62JSmOEDOKuC7KTMSnnt8j0ZVryEgg4Mhmo/MQDUCatLCxZGvHhh8Y23
         G3EA==
X-Gm-Message-State: AB4q+uER+vlnn4vlLvo20689M2nu0z907wxX50g7NDJTuqC9CyPtiUyy
	67VJ6IFG4Vwm223K7HAly5I/FdJzZdhxW3UhLrQxkUusjCLXTejFPGGtcbSw+B7zgRDOKIYEM3n
	K1iUDQv4VX1nOaoh+6EssUEHDoY3PyVf8KFWrZGbIqmpfShGP+WuCxpw4On2zstQiSPFDPTXhu9
	ntvfvkrzokhvU+n9cWD4K/b+QcT2ZS/is2OObxY23TilAA6bjOmL/6D5QxiQ==
X-Gm-Gg: AZFdTZdv32J4XfhVE80YlRZ+PHRwVRdNwv0dRWEVnhFgUrcRrKna+nfBe7hu1txZv3r
	kev/Y9SykTfjrdoCFTwgKc41xgkW2gky6EV8bpgRlJb9DNMPxIl7j3QABF3mcInnfgfODlKwlUz
	I37k1FD5h1hKmlCLdmk8qq2PcpriAUSju0QKA8B9pKAJgc2EK1knIoWLSxrSlFO2NrRVNr
X-Received: by 2002:a05:6214:2467:b0:923:d1d3:225b with SMTP id 6a1803df08f44-924532d070fmr22910366d6.5.1797503781492;
        Thu, 17 Dec 2026 02:36:21 -0800 (PST)
X-Received: by 2002:a05:6214:2467:b0:923:d1d3:225b with SMTP id
 6a1803df08f44-924532d070fmr22909996d6.5.1797503780858; Thu, 17 Dec 2026
 02:36:20 -0800 (PST)
MIME-Version: 1.0
References: <20261217095511.909837-1-nylon.chen@sifive.com> <20261217095511.909837-2-nylon.chen@sifive.com>
In-Reply-To: <20261217095511.909837-2-nylon.chen@sifive.com>
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:36:09 +0000
X-Gm-Features: Aa3M54rnvId40mXBbKkuvf1HI7vwXt-0CP-ZMVFO__tgb9d-KPadi3qN78BG_qE
Message-ID: <CADWMC-bKd-mMunBYxg6xki+QVfF84+7_BVHNjKjebh-rYaOYug@mail.gmail.com>
Subject: Re: [OE-core] [RFC PATCH 1/4] optee-os: add recipe for OP-TEE Trusted OS
To: nylon.chen@sifive.com
Cc: openembedded-core@lists.openembedded.org, thomas.perrot@bootlin.com,
        ross.burton@arm.com, raj.khem@gmail.com, quaresma.jose@gmail.com,
        meta-arm@lists.yoctoproject.org, peter.lin@sifive.com,
        zong.li@sifive.com, greentime.hu@sifive.com,
        michelangelo.desimone@sifive.com
Content-Type: multipart/alternative; boundary="00000000000057403d0662d1f6c7"
X-Proofpoint-ORIG-GUID: pg_ioyBygcN4E0zdOWoAfDM2rvKwbbnU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX3F1J8Kg6/Z9L
 t/ziRL5HJrGT3yj/0QqrRalR9l/PR4K10IBmHf3/wkYpPdJSV/G2bXV2pJDosNSH4gqRsM6BRnp
 8VzKOOpIF/bZcSgIBcVKaYehPB8U+0PGhO8eEbNxhP3TRT4ZoJH5lwEQSWT7XgZ/g5PCQk0ZSDG
 KItH3YzKKcdFxWsfthUlwFeHQaYeVYMWF8+kbW+RkFcRcxp5NMskwaKy6EQSXNrYl4vUkjjt4UJ
 dR1mlTDNUSWCaq2S2FmGb+ijp8I9rxzdH2gF7MBeTLosL3ijllSFOeuzQJRaPCaSW7CUQ0EeV7o
 GP+C39UlC4+CzgDQAnZDzg/jl1eq4oWKgO+JUyB8juZVxAdXVMTLEVrZDaOtiJvjZ/rn/Ft4+/2
 jxHEkcU17iSGiGVYsUBYm73FIIfG6SbTxjJbftUdRNzgD36GIy1UGAJx75Wxkc/eTyDPSl/VZGV
 lRa5cIzKFBFOx55IIDg==
X-Proofpoint-GUID: pg_ioyBygcN4E0zdOWoAfDM2rvKwbbnU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX6r98mLb7WIGr
 PV7D/LbPWHZOqIngC1bDOm8zqlKH88QQ85AJSrLmg3+P08k3nmBJlRR8y3ZEY2TZRMBnVfgSvW2
 Jw7ead3b1gt4PkL73lEbi+iuNLRO30U=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23bb26 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ItSmiS8kAAAA:8 a=NEAV23lmAAAA:8 a=nE78HOxeAAAA:20 a=Q4-j1AaZAAAA:8
 a=pFyQfRViAAAA:8 a=gVGD3344AAAA:8 a=iGHA9ds3AAAA:8 a=7CQSdrXTAAAA:8
 a=EUspDBNiAAAA:8 a=wz6JcWjohB9xwwlsnOwA:9 a=UJkZTipH4lqSopQY:21
 a=QEXdDO2ut3YA:10 a=0zhiEtMHAAAA:8 a=mOq8aHm76nq0IGw6eRsA:9
 a=I5G7SXWBO-HXf45P:21 a=lqcHg5cX4UMA:10 a=1HOtulTD9v-eNWfpl4qZ:22
 a=Z_dOBdvtEwRpV_PUZq0s:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=oJz5jJLG1JtSoe7EL652:22
 a=xQEvYfgLW3QvObN0DhJi:22 a=nM-MV4yxpKKO9kiQg6Ot:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=v7CeC1Rd8Ef7gCqLsajQ:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253179

--00000000000057403d0662d1f6c7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nylon,

Thanks for the series proposal.

On Thu, Dec 17, 2026 at 9:59=E2=80=AFAM Nylon Chen via openembedded-core
<nylon.chen=3Dsifive.com@lists.openembedded.org> wrote:

> Move the generic optee-os recipe out of meta-arm so that non-Arm BSPs
> (RISC-V in particular) can build OP-TEE OS without depending on
> meta-arm. The shared optee.inc base (COMPATIBLE_MACHINE, OPTEEMACHINE,
> OPTEE_ARCH) is generalized: it now maps riscv64 to OP-TEE's "rv64"
> arch and "virt" QEMU platform in addition to the existing arm/aarch64
> mappings, and drops Arm board-specific machines (e.g. genericarm64)
> that belong to meta-arm, not oe-core. Arm-only logic (BTI/PAuth,
> FF-A/Secure Partition support) is left out of this generic recipe.
>

I think we should first copy what exists as is in meta-arm without changes
and
mention the git sha reference for where it was copied from.

The changes required to support  RISC-V should be introduced in
a second commit, so that the modifications made are clearly visible.
In my opinion, this makes the review process easier.

Jose


> Pinned to upstream release 4.11.0; SRCREV verified against the
> upstream 4.11.0 git tag.
>
> Tested by building optee-os and optee-os-tadevkit for MACHINE=3Dqemuarm64
> and MACHINE=3Dqemuriscv64.
>
> AI-Generated: Claude Code, Claude Sonnet 5.5
> Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
> ---
>  meta/conf/distro/include/maintainers.inc      |  2 +
>  .../optee/optee-os-tadevkit_4.11.0.bb         | 27 ++++++
>  meta/recipes-security/optee/optee-os.inc      | 95 +++++++++++++++++++
>  .../recipes-security/optee/optee-os_4.11.0.bb |  6 ++
>  meta/recipes-security/optee/optee.inc         | 45 +++++++++
>  5 files changed, 175 insertions(+)
>  create mode 100644 meta/recipes-security/optee/
> optee-os-tadevkit_4.11.0.bb
>  create mode 100644 meta/recipes-security/optee/optee-os.inc
>  create mode 100644 meta/recipes-security/optee/optee-os_4.11.0.bb
>  create mode 100644 meta/recipes-security/optee/optee.inc
>
> diff --git a/meta/conf/distro/include/maintainers.inc
> b/meta/conf/distro/include/maintainers.inc
> index 86074ebb5d..03e3afc1c2 100644
> --- a/meta/conf/distro/include/maintainers.inc
> +++ b/meta/conf/distro/include/maintainers.inc
> @@ -583,6 +583,8 @@ RECIPE_MAINTAINER:pn-opkg =3D "Alex Stewart <
> alex.stewart@ni.com>"
>  RECIPE_MAINTAINER:pn-opkg-arch-config =3D "Alex Stewart <
> alex.stewart@ni.com>"
>  RECIPE_MAINTAINER:pn-opkg-keyrings =3D "Alex Stewart <alex.stewart@ni.co=
m>"
>  RECIPE_MAINTAINER:pn-opkg-utils =3D "Alex Stewart <alex.stewart@ni.com>"
> +RECIPE_MAINTAINER:pn-optee-os =3D "Unassigned <unassigned@yoctoproject.o=
rg
> >"
> +RECIPE_MAINTAINER:pn-optee-os-tadevkit =3D "Unassigned <
> unassigned@yoctoproject.org>"
>  RECIPE_MAINTAINER:pn-orc =3D "Unassigned <unassigned@yoctoproject.org>"
>  RECIPE_MAINTAINER:pn-os-release =3D "Ross Burton <ross.burton@arm.com>"
>  RECIPE_MAINTAINER:pn-ovmf =3D "Unassigned <unassigned@yoctoproject.org>"
> diff --git a/meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb
> b/meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb
> new file mode 100644
> index 0000000000..fff5bf5669
> --- /dev/null
> +++ b/meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb
> @@ -0,0 +1,27 @@
> +require recipes-security/optee/optee-os_${PV}.bb
> +
> +SUMMARY =3D "OP-TEE Trusted OS TA devkit"
> +DESCRIPTION =3D "OP-TEE TA devkit for build TAs"
> +HOMEPAGE =3D "https://www.op-tee.org/"
> +
> +DEPENDS +=3D "python3-pycryptodome-native"
> +DEPENDS:append:toolchain-clang =3D " lld-native"
> +
> +do_install() {
> +    #install TA devkit
> +    install -d ${D}${includedir}/optee/export-user_ta/
> +    for f in ${B}/export-ta_${OPTEE_ARCH}/* ; do
> +        cp -aR $f ${D}${includedir}/optee/export-user_ta/
> +    done
> +}
> +
> +do_deploy() {
> +       echo "Do not inherit do_deploy from optee-os."
> +}
> +
> +SPDX_DEPLOY_ALLOW_EMPTY:task-deploy =3D "1"
> +
> +FILES:${PN} =3D "${includedir}/optee/"
> +
> +# Build paths are currently embedded
> +INSANE_SKIP:${PN}-dev +=3D "buildpaths"
> diff --git a/meta/recipes-security/optee/optee-os.inc
> b/meta/recipes-security/optee/optee-os.inc
> new file mode 100644
> index 0000000000..b90e379a50
> --- /dev/null
> +++ b/meta/recipes-security/optee/optee-os.inc
> @@ -0,0 +1,95 @@
> +SUMMARY =3D "OP-TEE Trusted OS"
> +DESCRIPTION =3D "Open Portable Trusted Execution Environment - Trusted s=
ide
> of the TEE"
> +HOMEPAGE =3D "https://www.op-tee.org/"
> +
> +LICENSE =3D "BSD-2-Clause"
> +LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Dc1f21c4f72f372ef38a5a4aee55ec=
173"
> +
> +inherit deploy python3native
> +require optee.inc
> +
> +CVE_PRODUCT =3D "linaro:op-tee \
> +               op-tee:op-tee_os \
> +               trustedfirmware:op-tee"
> +
> +DEPENDS =3D "python3-pyelftools-native python3-cryptography-native"
> +
> +DEPENDS:append:toolchain-clang =3D " lld-native compiler-rt"
> +
> +SRC_URI =3D "git://
> github.com/OP-TEE/optee_os.git;protocol=3Dhttps;${OPTEE_SRC_URI_BRANCH_OR=
_TAG}
> <http://github.com/OP-TEE/optee_os.git;protocol=3Dhttps;$%7BOPTEE_SRC_URI=
_BRANCH_OR_TAG%7D>
> "
> +
> +B =3D "${WORKDIR}/build"
> +
> +EXTRA_OEMAKE +=3D " \
> +    PLATFORM=3D${OPTEEMACHINE} \
> +    CFG_${OPTEE_CORE}_core=3Dy \
> +    CROSS_COMPILE_core=3D${HOST_PREFIX} \
> +    CROSS_COMPILE_ta_${OPTEE_ARCH}=3D${HOST_PREFIX} \
> +    AFLAGS=3D"${CFLAGS}" \
> +    ta-targets=3Dta_${OPTEE_ARCH} \
> +    O=3D${B} \
> +"
> +EXTRA_OEMAKE +=3D " HOST_PREFIX=3D${HOST_PREFIX}"
> +EXTRA_OEMAKE +=3D " CROSS_COMPILE64=3D${HOST_PREFIX}"
> +
> +# Enable BTI in optee
> +EXTRA_OEMAKE +=3D "${@bb.utils.contains('MACHINE_FEATURES',
> 'arm-branch-protection', ' CFG_TA_BTI=3D1 CFG_CORE_PAUTH=3Dy CFG_TA_PAUTH=
=3Dy',
> '', d)}"
> +
> +# If several .bbappends wants to add an early TA, and they both do
> +# EXTRA_OEMAKE +=3D 'EARLY_TA_PATHS=3D"..."', only one of them will take
> +# effect. Instead, create a bitbake variable holding the entire list,
> +# which the .bbappends can append to, and add a single EARLY_TA_PATHS=3D
> +# to the make cmdline here. Similarly for the in-tree ones.
> +#
> +# Note that it is not necessary to explicitly pass CFG_EARLY_TA=3Dy as
> +# the build systems sets that itself if either list is non-empty (and
> +# errors out if CFG_EARLY_TA was explicitly set to n).
> +EARLY_TA_PATHS =3D ""
> +CFG_IN_TREE_EARLY_TAS =3D ""
> +
> +EXTRA_OEMAKE +=3D "${@'EARLY_TA_PATHS=3D"' + d.getVar('EARLY_TA_PATHS') =
+ '"'
> if d.getVar('EARLY_TA_PATHS') else ''}"
> +EXTRA_OEMAKE +=3D "${@'CFG_IN_TREE_EARLY_TAS=3D"' +
> d.getVar('CFG_IN_TREE_EARLY_TAS') + '"' if
> d.getVar('CFG_IN_TREE_EARLY_TAS') else ''}"
> +
> +LDFLAGS[unexport] =3D "1"
> +CPPFLAGS[unexport] =3D "1"
> +AS[unexport] =3D "1"
> +LD[unexport] =3D "1"
> +
> +do_compile() {
> +    oe_runmake -C ${S} all
> +}
> +do_compile[cleandirs] =3D "${B}"
> +
> +do_install() {
> +    #install core in firmware
> +    install -d ${D}${nonarch_base_libdir}/firmware/
> +    install -m 644 ${B}/core/*.bin ${B}/core/tee.elf
> ${D}${nonarch_base_libdir}/firmware/
> +
> +    #install tas in optee_armtz
> +    install -d ${D}${nonarch_base_libdir}/optee_armtz/
> +    install -m 444 ${B}/ta/*/*.ta ${D}${nonarch_base_libdir}/optee_armtz
> +}
> +
> +PACKAGE_ARCH =3D "${MACHINE_ARCH}"
> +
> +do_deploy() {
> +    install -d ${DEPLOYDIR}/${MLPREFIX}optee
> +    install -m 644 ${D}${nonarch_base_libdir}/firmware/*
> ${DEPLOYDIR}/${MLPREFIX}optee
> +
> +    install -d ${DEPLOYDIR}/${MLPREFIX}optee/ta
> +    install -m 644 ${B}/ta/*/*.elf ${DEPLOYDIR}/${MLPREFIX}optee/ta
> +}
> +
> +addtask deploy before do_build after do_install
> +
> +SYSROOT_DIRS +=3D "${nonarch_base_libdir}/firmware"
> +
> +PACKAGES +=3D "${PN}-ta"
> +FILES:${PN} =3D "${nonarch_base_libdir}/firmware/"
> +FILES:${PN}-ta =3D "${nonarch_base_libdir}/optee_armtz/*"
> +
> +
> +# note: "textrel" is not triggered on all archs
> +INSANE_SKIP:${PN} =3D "textrel"
> +INSANE_SKIP:${PN}-dev =3D "staticdev"
> +INHIBIT_PACKAGE_STRIP =3D "1"
> diff --git a/meta/recipes-security/optee/optee-os_4.11.0.bb
> b/meta/recipes-security/optee/optee-os_4.11.0.bb
> new file mode 100644
> index 0000000000..8c1526ec5d
> --- /dev/null
> +++ b/meta/recipes-security/optee/optee-os_4.11.0.bb
> @@ -0,0 +1,6 @@
> +require recipes-security/optee/optee-os.inc
> +
> +DEPENDS +=3D "dtc-native"
> +
> +# v4.11.0
> +SRCREV =3D "f54190f22611dd5ad5d22546fd4209aa100f56bd"
> diff --git a/meta/recipes-security/optee/optee.inc
> b/meta/recipes-security/optee/optee.inc
> new file mode 100644
> index 0000000000..64c4ca97ca
> --- /dev/null
> +++ b/meta/recipes-security/optee/optee.inc
> @@ -0,0 +1,45 @@
> +UPSTREAM_CHECK_GITTAGREGEX =3D "^(?P<pver>\d+(\.\d+)+)$"
> +
> +# Use tags for versioned recipes, but keep _git recipes on master.
> +OPTEE_SRC_URI_BRANCH_OR_TAG ?=3D "${@'branch=3Dmaster' if d.getVar('PV')=
 =3D=3D
> 'git' or d.getVar('PV').endswith('+git') else 'tag=3D%s;nobranch=3D1' %
> d.getVar('PV')}"
> +
> +COMPATIBLE_MACHINE ?=3D "invalid"
> +COMPATIBLE_MACHINE:qemuarm64 ?=3D "qemuarm64"
> +COMPATIBLE_MACHINE:qemuarm ?=3D "qemuarm"
> +COMPATIBLE_MACHINE:qemuriscv64 ?=3D "qemuriscv64"
> +# Please add supported machines below or set it in .bbappend or .conf
> +
> +OPTEEMACHINE ?=3D "${MACHINE}"
> +OPTEEMACHINE:aarch64:qemuall ?=3D "vexpress-qemu_armv8a"
> +OPTEEMACHINE:arm:qemuall ?=3D "vexpress-qemu_virt"
> +OPTEEMACHINE:qemuriscv64 ?=3D "virt"
> +
> +OPTEE_ARCH =3D "null"
> +OPTEE_ARCH:arm =3D "arm32"
> +OPTEE_ARCH:aarch64 =3D "arm64"
> +OPTEE_ARCH:riscv64 =3D "rv64"
> +OPTEE_CORE =3D "${@d.getVar('OPTEE_ARCH').upper()}"
> +
> +# Set here but not passed to EXTRA_OEMAKE by default as that breaks
> +# the optee-os build
> +TA_DEV_KIT_DIR =3D "${STAGING_INCDIR}/optee/export-user_ta"
> +
> +# Assume that our TOOLCHAIN matches OP-TEE's COMPILER
> +EXTRA_OEMAKE +=3D "V=3D1 \
> +                 COMPILER=3D${TOOLCHAIN} \
> +                 OPTEE_CLIENT_EXPORT=3D${STAGING_DIR_HOST}${prefix} \
> +                 TEEC_EXPORT=3D${STAGING_DIR_HOST}${prefix} \
> +                "
> +
> +# optee_os needs the generic Make ARCH=3D value in addition to PLATFORM=
=3D for
> +# architectures where it is not the implicit default (currently riscv).
> +EXTRA_OEMAKE:append:riscv64 =3D " ARCH=3Driscv"
> +
> +# python3-cryptography needs the legacy provider, so set OPENSSL_MODULES
> to the
> +# right path until this is relocated automatically.
> +export OPENSSL_MODULES =3D "${STAGING_LIBDIR_NATIVE}/ossl-modules"
> +
> +CFLAGS +=3D "--sysroot=3D${STAGING_DIR_HOST}"
> +
> +# See the rationale in
> https://github.com/f-secure-foundry/advisories/blob/master/Security_Advis=
ory-Ref_FSC-HWSEC-VR2021-0001-OP-TEE_TrustZone_bypass.txt.
> +CVE_STATUS[CVE-2021-36133
> <https://github.com/f-secure-foundry/advisories/blob/master/Security_Advi=
sory-Ref_FSC-HWSEC-VR2021-0001-OP-TEE_TrustZone_bypass.txt.+CVE_STATUS%5BCV=
E-2021-36133>]
> =3D "disputed: devices shipped open for development purposes"
> --
> 2.43.7
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253173):
> https://lists.openembedded.org/g/openembedded-core/message/253173
> Mute This Topic: https://lists.openembedded.org/mt/122806018/10043485
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> jose.quaresma@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--00000000000057403d0662d1f6c7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div>Hi=C2=A0<span style=3D"background-co=
lor:transparent">Nylon,</span></div><div><span style=3D"background-color:tr=
ansparent"><br></span></div><div><span style=3D"background-color:transparen=
t">Thanks for the series proposal.=C2=A0</span></div><br><div class=3D"gmai=
l_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 17, 2026 at 9:59=
=E2=80=AFAM Nylon Chen via openembedded-core &lt;nylon.chen=3D<a href=3D"ma=
ilto:sifive.com@lists.openembedded.org" target=3D"_blank">sifive.com@lists.=
openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex">Move the generic optee-os recipe out of meta-arm so that no=
n-Arm BSPs<br>
(RISC-V in particular) can build OP-TEE OS without depending on<br>
meta-arm. The shared optee.inc base (COMPATIBLE_MACHINE, OPTEEMACHINE,<br>
OPTEE_ARCH) is generalized: it now maps riscv64 to OP-TEE&#39;s &quot;rv64&=
quot;<br>
arch and &quot;virt&quot; QEMU platform in addition to the existing arm/aar=
ch64<br>
mappings, and drops Arm board-specific machines (e.g. genericarm64)<br>
that belong to meta-arm, not oe-core. Arm-only logic (BTI/PAuth,<br>
FF-A/Secure Partition support) is left out of this generic recipe.<br></blo=
ckquote><div><br></div><div>I think we should first copy what exists as is =
in meta-arm without=C2=A0changes and</div><div>mention the git sha referenc=
e for where it was copied from.</div><div><br></div><div><span style=3D"bac=
kground-color:transparent">The changes required to support=C2=A0</span>

RISC-V=C2=A0<span style=3D"background-color:transparent">should be introduc=
ed in</span></div><div><span style=3D"background-color:transparent">a secon=
d commit, so that the modifications made are clearly visible.</span></div><=
div>In my opinion, this makes the review process easier.<span style=3D"back=
ground-color:transparent"></span></div><div><br></div><div><span style=3D"b=
ackground-color:transparent">Jose</span></div><div><br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex">
<br>
Pinned to upstream release 4.11.0; SRCREV verified against the<br>
upstream 4.11.0 git tag.<br>
<br>
Tested by building optee-os and optee-os-tadevkit for MACHINE=3Dqemuarm64<b=
r>
and MACHINE=3Dqemuriscv64.<br>
<br>
AI-Generated: Claude Code, Claude Sonnet 5.5<br>
Signed-off-by: Nylon Chen &lt;<a href=3D"mailto:nylon.chen@sifive.com" targ=
et=3D"_blank">nylon.chen@sifive.com</a>&gt;<br>
---<br>
=C2=A0meta/conf/distro/include/maintainers.inc=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
2 +<br>
=C2=A0.../optee/<a href=3D"http://optee-os-tadevkit_4.11.0.bb" rel=3D"noref=
errer" target=3D"_blank">optee-os-tadevkit_4.11.0.bb</a>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0| 27 ++++++<br>
=C2=A0meta/recipes-security/optee/optee-os.inc=C2=A0 =C2=A0 =C2=A0 | 95 +++=
++++++++++++++++<br>
=C2=A0.../recipes-security/optee/<a href=3D"http://optee-os_4.11.0.bb" rel=
=3D"noreferrer" target=3D"_blank">optee-os_4.11.0.bb</a> |=C2=A0 6 ++<br>
=C2=A0meta/recipes-security/optee/optee.inc=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 45 +++++++++<br>
=C2=A05 files changed, 175 insertions(+)<br>
=C2=A0create mode 100644 meta/recipes-security/optee/<a href=3D"http://opte=
e-os-tadevkit_4.11.0.bb" rel=3D"noreferrer" target=3D"_blank">optee-os-tade=
vkit_4.11.0.bb</a><br>
=C2=A0create mode 100644 meta/recipes-security/optee/optee-os.inc<br>
=C2=A0create mode 100644 meta/recipes-security/optee/<a href=3D"http://opte=
e-os_4.11.0.bb" rel=3D"noreferrer" target=3D"_blank">optee-os_4.11.0.bb</a>=
<br>
=C2=A0create mode 100644 meta/recipes-security/optee/optee.inc<br>
<br>
diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/in=
clude/maintainers.inc<br>
index 86074ebb5d..03e3afc1c2 100644<br>
--- a/meta/conf/distro/include/maintainers.inc<br>
+++ b/meta/conf/distro/include/maintainers.inc<br>
@@ -583,6 +583,8 @@ RECIPE_MAINTAINER:pn-opkg =3D &quot;Alex Stewart &lt;<a=
 href=3D"mailto:alex.stewart@ni.com" target=3D"_blank">alex.stewart@ni.com<=
/a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-opkg-arch-config =3D &quot;Alex Stewart &lt;<a h=
ref=3D"mailto:alex.stewart@ni.com" target=3D"_blank">alex.stewart@ni.com</a=
>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-opkg-keyrings =3D &quot;Alex Stewart &lt;<a href=
=3D"mailto:alex.stewart@ni.com" target=3D"_blank">alex.stewart@ni.com</a>&g=
t;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-opkg-utils =3D &quot;Alex Stewart &lt;<a href=3D=
"mailto:alex.stewart@ni.com" target=3D"_blank">alex.stewart@ni.com</a>&gt;&=
quot;<br>
+RECIPE_MAINTAINER:pn-optee-os =3D &quot;Unassigned &lt;<a href=3D"mailto:u=
nassigned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org</=
a>&gt;&quot;<br>
+RECIPE_MAINTAINER:pn-optee-os-tadevkit =3D &quot;Unassigned &lt;<a href=3D=
"mailto:unassigned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproj=
ect.org</a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-orc =3D &quot;Unassigned &lt;<a href=3D"mailto:u=
nassigned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org</=
a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-os-release =3D &quot;Ross Burton &lt;<a href=3D"=
mailto:ross.burton@arm.com" target=3D"_blank">ross.burton@arm.com</a>&gt;&q=
uot;<br>
=C2=A0RECIPE_MAINTAINER:pn-ovmf =3D &quot;Unassigned &lt;<a href=3D"mailto:=
unassigned@yoctoproject.org" target=3D"_blank">unassigned@yoctoproject.org<=
/a>&gt;&quot;<br>
diff --git a/meta/recipes-security/optee/<a href=3D"http://optee-os-tadevki=
t_4.11.0.bb" rel=3D"noreferrer" target=3D"_blank">optee-os-tadevkit_4.11.0.=
bb</a> b/meta/recipes-security/optee/<a href=3D"http://optee-os-tadevkit_4.=
11.0.bb" rel=3D"noreferrer" target=3D"_blank">optee-os-tadevkit_4.11.0.bb</=
a><br>
new file mode 100644<br>
index 0000000000..fff5bf5669<br>
--- /dev/null<br>
+++ b/meta/recipes-security/optee/<a href=3D"http://optee-os-tadevkit_4.11.=
0.bb" rel=3D"noreferrer" target=3D"_blank">optee-os-tadevkit_4.11.0.bb</a><=
br>
@@ -0,0 +1,27 @@<br>
+require recipes-security/optee/optee-os_${PV}.bb<br>
+<br>
+SUMMARY =3D &quot;OP-TEE Trusted OS TA devkit&quot;<br>
+DESCRIPTION =3D &quot;OP-TEE TA devkit for build TAs&quot;<br>
+HOMEPAGE =3D &quot;<a href=3D"https://www.op-tee.org/" rel=3D"noreferrer" =
target=3D"_blank">https://www.op-tee.org/</a>&quot;<br>
+<br>
+DEPENDS +=3D &quot;python3-pycryptodome-native&quot;<br>
+DEPENDS:append:toolchain-clang =3D &quot; lld-native&quot;<br>
+<br>
+do_install() {<br>
+=C2=A0 =C2=A0 #install TA devkit<br>
+=C2=A0 =C2=A0 install -d ${D}${includedir}/optee/export-user_ta/<br>
+=C2=A0 =C2=A0 for f in ${B}/export-ta_${OPTEE_ARCH}/* ; do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 cp -aR $f ${D}${includedir}/optee/export-user_=
ta/<br>
+=C2=A0 =C2=A0 done<br>
+}<br>
+<br>
+do_deploy() {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;Do not inherit do_deploy from optee-=
os.&quot;<br>
+}<br>
+<br>
+SPDX_DEPLOY_ALLOW_EMPTY:task-deploy =3D &quot;1&quot;<br>
+<br>
+FILES:${PN} =3D &quot;${includedir}/optee/&quot;<br>
+<br>
+# Build paths are currently embedded<br>
+INSANE_SKIP:${PN}-dev +=3D &quot;buildpaths&quot;<br>
diff --git a/meta/recipes-security/optee/optee-os.inc b/meta/recipes-securi=
ty/optee/optee-os.inc<br>
new file mode 100644<br>
index 0000000000..b90e379a50<br>
--- /dev/null<br>
+++ b/meta/recipes-security/optee/optee-os.inc<br>
@@ -0,0 +1,95 @@<br>
+SUMMARY =3D &quot;OP-TEE Trusted OS&quot;<br>
+DESCRIPTION =3D &quot;Open Portable Trusted Execution Environment - Truste=
d side of the TEE&quot;<br>
+HOMEPAGE =3D &quot;<a href=3D"https://www.op-tee.org/" rel=3D"noreferrer" =
target=3D"_blank">https://www.op-tee.org/</a>&quot;<br>
+<br>
+LICENSE =3D &quot;BSD-2-Clause&quot;<br>
+LIC_FILES_CHKSUM =3D &quot;file://LICENSE;md5=3Dc1f21c4f72f372ef38a5a4aee5=
5ec173&quot;<br>
+<br>
+inherit deploy python3native<br>
+require optee.inc<br>
+<br>
+CVE_PRODUCT =3D &quot;linaro:op-tee \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0op-tee:op-tee_os \<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0trustedfirmware:op-=
tee&quot;<br>
+<br>
+DEPENDS =3D &quot;python3-pyelftools-native python3-cryptography-native&qu=
ot;<br>
+<br>
+DEPENDS:append:toolchain-clang =3D &quot; lld-native compiler-rt&quot;<br>
+<br>
+SRC_URI =3D &quot;git://<a href=3D"http://github.com/OP-TEE/optee_os.git;p=
rotocol=3Dhttps;$%7BOPTEE_SRC_URI_BRANCH_OR_TAG%7D" rel=3D"noreferrer" targ=
et=3D"_blank">github.com/OP-TEE/optee_os.git;protocol=3Dhttps;${OPTEE_SRC_U=
RI_BRANCH_OR_TAG}</a>&quot;<br>
+<br>
+B =3D &quot;${WORKDIR}/build&quot;<br>
+<br>
+EXTRA_OEMAKE +=3D &quot; \<br>
+=C2=A0 =C2=A0 PLATFORM=3D${OPTEEMACHINE} \<br>
+=C2=A0 =C2=A0 CFG_${OPTEE_CORE}_core=3Dy \<br>
+=C2=A0 =C2=A0 CROSS_COMPILE_core=3D${HOST_PREFIX} \<br>
+=C2=A0 =C2=A0 CROSS_COMPILE_ta_${OPTEE_ARCH}=3D${HOST_PREFIX} \<br>
+=C2=A0 =C2=A0 AFLAGS=3D&quot;${CFLAGS}&quot; \<br>
+=C2=A0 =C2=A0 ta-targets=3Dta_${OPTEE_ARCH} \<br>
+=C2=A0 =C2=A0 O=3D${B} \<br>
+&quot;<br>
+EXTRA_OEMAKE +=3D &quot; HOST_PREFIX=3D${HOST_PREFIX}&quot;<br>
+EXTRA_OEMAKE +=3D &quot; CROSS_COMPILE64=3D${HOST_PREFIX}&quot;<br>
+<br>
+# Enable BTI in optee<br>
+EXTRA_OEMAKE +=3D &quot;${@bb.utils.contains(&#39;MACHINE_FEATURES&#39;, &=
#39;arm-branch-protection&#39;, &#39; CFG_TA_BTI=3D1 CFG_CORE_PAUTH=3Dy CFG=
_TA_PAUTH=3Dy&#39;, &#39;&#39;, d)}&quot;<br>
+<br>
+# If several .bbappends wants to add an early TA, and they both do<br>
+# EXTRA_OEMAKE +=3D &#39;EARLY_TA_PATHS=3D&quot;...&quot;&#39;, only one o=
f them will take<br>
+# effect. Instead, create a bitbake variable holding the entire list,<br>
+# which the .bbappends can append to, and add a single EARLY_TA_PATHS=3D<b=
r>
+# to the make cmdline here. Similarly for the in-tree ones.<br>
+#<br>
+# Note that it is not necessary to explicitly pass CFG_EARLY_TA=3Dy as<br>
+# the build systems sets that itself if either list is non-empty (and<br>
+# errors out if CFG_EARLY_TA was explicitly set to n).<br>
+EARLY_TA_PATHS =3D &quot;&quot;<br>
+CFG_IN_TREE_EARLY_TAS =3D &quot;&quot;<br>
+<br>
+EXTRA_OEMAKE +=3D &quot;${@&#39;EARLY_TA_PATHS=3D&quot;&#39; + d.getVar(&#=
39;EARLY_TA_PATHS&#39;) + &#39;&quot;&#39; if d.getVar(&#39;EARLY_TA_PATHS&=
#39;) else &#39;&#39;}&quot;<br>
+EXTRA_OEMAKE +=3D &quot;${@&#39;CFG_IN_TREE_EARLY_TAS=3D&quot;&#39; + d.ge=
tVar(&#39;CFG_IN_TREE_EARLY_TAS&#39;) + &#39;&quot;&#39; if d.getVar(&#39;C=
FG_IN_TREE_EARLY_TAS&#39;) else &#39;&#39;}&quot;<br>
+<br>
+LDFLAGS[unexport] =3D &quot;1&quot;<br>
+CPPFLAGS[unexport] =3D &quot;1&quot;<br>
+AS[unexport] =3D &quot;1&quot;<br>
+LD[unexport] =3D &quot;1&quot;<br>
+<br>
+do_compile() {<br>
+=C2=A0 =C2=A0 oe_runmake -C ${S} all<br>
+}<br>
+do_compile[cleandirs] =3D &quot;${B}&quot;<br>
+<br>
+do_install() {<br>
+=C2=A0 =C2=A0 #install core in firmware<br>
+=C2=A0 =C2=A0 install -d ${D}${nonarch_base_libdir}/firmware/<br>
+=C2=A0 =C2=A0 install -m 644 ${B}/core/*.bin ${B}/core/tee.elf ${D}${nonar=
ch_base_libdir}/firmware/<br>
+<br>
+=C2=A0 =C2=A0 #install tas in optee_armtz<br>
+=C2=A0 =C2=A0 install -d ${D}${nonarch_base_libdir}/optee_armtz/<br>
+=C2=A0 =C2=A0 install -m 444 ${B}/ta/*/*.ta ${D}${nonarch_base_libdir}/opt=
ee_armtz<br>
+}<br>
+<br>
+PACKAGE_ARCH =3D &quot;${MACHINE_ARCH}&quot;<br>
+<br>
+do_deploy() {<br>
+=C2=A0 =C2=A0 install -d ${DEPLOYDIR}/${MLPREFIX}optee<br>
+=C2=A0 =C2=A0 install -m 644 ${D}${nonarch_base_libdir}/firmware/* ${DEPLO=
YDIR}/${MLPREFIX}optee<br>
+<br>
+=C2=A0 =C2=A0 install -d ${DEPLOYDIR}/${MLPREFIX}optee/ta<br>
+=C2=A0 =C2=A0 install -m 644 ${B}/ta/*/*.elf ${DEPLOYDIR}/${MLPREFIX}optee=
/ta<br>
+}<br>
+<br>
+addtask deploy before do_build after do_install<br>
+<br>
+SYSROOT_DIRS +=3D &quot;${nonarch_base_libdir}/firmware&quot;<br>
+<br>
+PACKAGES +=3D &quot;${PN}-ta&quot;<br>
+FILES:${PN} =3D &quot;${nonarch_base_libdir}/firmware/&quot;<br>
+FILES:${PN}-ta =3D &quot;${nonarch_base_libdir}/optee_armtz/*&quot;<br>
+<br>
+<br>
+# note: &quot;textrel&quot; is not triggered on all archs<br>
+INSANE_SKIP:${PN} =3D &quot;textrel&quot;<br>
+INSANE_SKIP:${PN}-dev =3D &quot;staticdev&quot;<br>
+INHIBIT_PACKAGE_STRIP =3D &quot;1&quot;<br>
diff --git a/meta/recipes-security/optee/<a href=3D"http://optee-os_4.11.0.=
bb" rel=3D"noreferrer" target=3D"_blank">optee-os_4.11.0.bb</a> b/meta/reci=
pes-security/optee/<a href=3D"http://optee-os_4.11.0.bb" rel=3D"noreferrer"=
 target=3D"_blank">optee-os_4.11.0.bb</a><br>
new file mode 100644<br>
index 0000000000..8c1526ec5d<br>
--- /dev/null<br>
+++ b/meta/recipes-security/optee/<a href=3D"http://optee-os_4.11.0.bb" rel=
=3D"noreferrer" target=3D"_blank">optee-os_4.11.0.bb</a><br>
@@ -0,0 +1,6 @@<br>
+require recipes-security/optee/optee-os.inc<br>
+<br>
+DEPENDS +=3D &quot;dtc-native&quot;<br>
+<br>
+# v4.11.0<br>
+SRCREV =3D &quot;f54190f22611dd5ad5d22546fd4209aa100f56bd&quot;<br>
diff --git a/meta/recipes-security/optee/optee.inc b/meta/recipes-security/=
optee/optee.inc<br>
new file mode 100644<br>
index 0000000000..64c4ca97ca<br>
--- /dev/null<br>
+++ b/meta/recipes-security/optee/optee.inc<br>
@@ -0,0 +1,45 @@<br>
+UPSTREAM_CHECK_GITTAGREGEX =3D &quot;^(?P&lt;pver&gt;\d+(\.\d+)+)$&quot;<b=
r>
+<br>
+# Use tags for versioned recipes, but keep _git recipes on master.<br>
+OPTEE_SRC_URI_BRANCH_OR_TAG ?=3D &quot;${@&#39;branch=3Dmaster&#39; if d.g=
etVar(&#39;PV&#39;) =3D=3D &#39;git&#39; or d.getVar(&#39;PV&#39;).endswith=
(&#39;+git&#39;) else &#39;tag=3D%s;nobranch=3D1&#39; % d.getVar(&#39;PV&#3=
9;)}&quot;<br>
+<br>
+COMPATIBLE_MACHINE ?=3D &quot;invalid&quot;<br>
+COMPATIBLE_MACHINE:qemuarm64 ?=3D &quot;qemuarm64&quot;<br>
+COMPATIBLE_MACHINE:qemuarm ?=3D &quot;qemuarm&quot;<br>
+COMPATIBLE_MACHINE:qemuriscv64 ?=3D &quot;qemuriscv64&quot;<br>
+# Please add supported machines below or set it in .bbappend or .conf<br>
+<br>
+OPTEEMACHINE ?=3D &quot;${MACHINE}&quot;<br>
+OPTEEMACHINE:aarch64:qemuall ?=3D &quot;vexpress-qemu_armv8a&quot;<br>
+OPTEEMACHINE:arm:qemuall ?=3D &quot;vexpress-qemu_virt&quot;<br>
+OPTEEMACHINE:qemuriscv64 ?=3D &quot;virt&quot;<br>
+<br>
+OPTEE_ARCH =3D &quot;null&quot;<br>
+OPTEE_ARCH:arm =3D &quot;arm32&quot;<br>
+OPTEE_ARCH:aarch64 =3D &quot;arm64&quot;<br>
+OPTEE_ARCH:riscv64 =3D &quot;rv64&quot;<br>
+OPTEE_CORE =3D &quot;${@d.getVar(&#39;OPTEE_ARCH&#39;).upper()}&quot;<br>
+<br>
+# Set here but not passed to EXTRA_OEMAKE by default as that breaks<br>
+# the optee-os build<br>
+TA_DEV_KIT_DIR =3D &quot;${STAGING_INCDIR}/optee/export-user_ta&quot;<br>
+<br>
+# Assume that our TOOLCHAIN matches OP-TEE&#39;s COMPILER<br>
+EXTRA_OEMAKE +=3D &quot;V=3D1 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0COMPILER=3D$=
{TOOLCHAIN} \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0OPTEE_CLIENT=
_EXPORT=3D${STAGING_DIR_HOST}${prefix} \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0TEEC_EXPORT=
=3D${STAGING_DIR_HOST}${prefix} \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;<br>
+<br>
+# optee_os needs the generic Make ARCH=3D value in addition to PLATFORM=3D=
 for<br>
+# architectures where it is not the implicit default (currently riscv).<br=
>
+EXTRA_OEMAKE:append:riscv64 =3D &quot; ARCH=3Driscv&quot;<br>
+<br>
+# python3-cryptography needs the legacy provider, so set OPENSSL_MODULES t=
o the<br>
+# right path until this is relocated automatically.<br>
+export OPENSSL_MODULES =3D &quot;${STAGING_LIBDIR_NATIVE}/ossl-modules&quo=
t;<br>
+<br>
+CFLAGS +=3D &quot;--sysroot=3D${STAGING_DIR_HOST}&quot;<br>
+<br>
+# See the rationale in <a href=3D"https://github.com/f-secure-foundry/advi=
sories/blob/master/Security_Advisory-Ref_FSC-HWSEC-VR2021-0001-OP-TEE_Trust=
Zone_bypass.txt.+CVE_STATUS%5BCVE-2021-36133" rel=3D"noreferrer" target=3D"=
_blank">https://github.com/f-secure-foundry/advisories/blob/master/Security=
_Advisory-Ref_FSC-HWSEC-VR2021-0001-OP-TEE_TrustZone_bypass.txt.<br>
+CVE_STATUS[CVE-2021-36133</a>] =3D &quot;disputed: devices shipped open fo=
r development purposes&quot;<br>
-- <br>
2.43.7<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253173): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253173" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253173</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122806018/100=
43485" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
mt/122806018/10043485</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:jose.quaresma@oss.qualcomm=
.com" target=3D"_blank">jose.quaresma@oss.qualcomm.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>
</div>

--00000000000057403d0662d1f6c7--
