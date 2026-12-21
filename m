Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.44932.1797833605969823963
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 22:13:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=ErKI8lvU;
 spf=pass (domain: sifive.com, ip: 209.85.217.43, mailfrom: nylon.chen@sifive.com)
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7db135ccd09so2116459137.1
        for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 22:13:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797833605; cv=none;
        d=google.com; s=arc-20260327;
        b=fyCZo0UdZcQNhsiRqxflKVrnrbhY5H1nsNi4F7cYcGAPaDjVqHCwKVzHa5/1IJyGrS
         LUEvO6qCN+imtE3w3XY6vN0PKOsN+0HUPtSFTbrNHtYDQdDx7Oi8OH/aRv9+yVKo18W8
         mBHhoZQoVp7jBSq4XRDYOURX9VGfB97ZmlhfNIf903VjpJziNXHXVWgLDX/e42lqCrgG
         mAD+KbaQcfVNImaUiOfFhccMyyhCHK/xGjnUOunM9S13GvqNjEEKZlFvbtaLLVS55IGO
         jmBA779VAw+mhklqi7+MLGred3wrpnqeJWKgLJECHxRpvtRfKwRqwAMQxvu4ggVHqI+i
         HWiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vgo2sNQiPifhan3itOGp6aQVQVqW2QFjnM9cvJAMiQA=;
        fh=why520FrguApP7TTXEAujN8iTFgLxI2dqHMR0HhA7SI=;
        b=l9qc9ObnHaAEIfJ9979Oh/9UL4QSN7Hmix4gdfsENQl2gxD0IZwkVTTWLJBvtsbasL
         9t0dkb8ZuLFKmug9EaMrWgtJPbv9PuR/bBsXGidUuCK9lDNiqcQLve/an7aaQCWP0HJD
         L8tvBFt08XSTtt4JWyu9WyweOBIkLjjncc1hHCkr1JOJbo9LgHXn8IT2dU6C/KM5QrM8
         wneH9+zWaffTQtagDQhMl78TMRHlA7MVocf3Mm5Lhz1+d74czNbHSckwy63Lh1j3dIfo
         OsSvKyeJpQJGzyz2kfJoT4weoCPUhkH0PGaG3oPD5BnavcaZVVXRxxX/z9NeEiD4CWbE
         8ulQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797833605; x=1798438405; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vgo2sNQiPifhan3itOGp6aQVQVqW2QFjnM9cvJAMiQA=;
        b=ErKI8lvUlIrGV6FiIF2McFEGZ7fWqOmlBYNxohjzKWU47xQF0AkUBJrjrW2kPeenZI
         AeIhmhrtPn9vhL7CVi2IxQevCOsfaeqXJeqN3H3rhCU6glzpIfxlMyBRo86IXIBAOg83
         Xiucx23t2ptUQBWUMR9XmTZodJXr624Fyr2WxvinkYM8yMUdwMWXRrZnA8YE4QgBgbXG
         ejqvhf8bvS9UhV/j632KBDN0syxXRbRp7Dp7D8ppfkPk2yJlUqszgCVtg+dsT0OpJoFP
         Qtrjbj3NoNphE+VyWtfGzvn1MPBFHHtSiqSctQAFMqSM0k8Bfqs0bT1yvVBqV1gU6FuJ
         SXyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833605; x=1798438405;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vgo2sNQiPifhan3itOGp6aQVQVqW2QFjnM9cvJAMiQA=;
        b=Pz+65N+RVNP+Tgny+aB3kusU7bdYRfl5GmJjGfX+dPObTjv++kx6blVaEKfU3cYoIf
         5MquwPmUGe0f6GUq6yxIXAHg5z7qlAYOAGdxl3sEeXq1HizTxlc8NPkvkqh/SfqOcsPG
         ArU+2z1VxbEtnLmhM687pVSfUGQhi6kwr7R3qZp9ynIPKsUtQTTWjcSa3gfZdAaTLLFM
         wGwoMcUlNSAeIGwhevCchSRcf0NM1r5T6javXUkOYWU8yKUCZ9eKuWIvwJGNYy75URt6
         MWTmBwYZbwtXpmxLMgSZbsxCgK/0y/QCjPyRjQvfTYnUBQhQ6wvzVmrb+fa8zPjX0UpU
         BTPQ==
X-Gm-Message-State: AB4q+uE0ho7ADbz7ImDdE7crt7bj1U2eccHBO+5srqXVuDpRHGXeAmAT
	TTadFz/R5+HX9vuKsZ4Zcb98NA1rDT+ZQ/KwxfT28oMjAYMQ+pbqHoUHrrtlfmrO81r4Ixt4M87
	7gXwPzkpHJ4NfThBqcWguyFtiuGgmJgVNyYaQ2fUAMA==
X-Gm-Gg: AZFdTZdb+lXXQaIu3orSIriiYzHmhINcEMM4nwrAMBPpgOX3Dr/ayEeIRJozEkbLOwN
	8chugwYOtiZZUVNC391xrQ8jrLA7Dl6bl57ywiyH/jCJ8CqAiHKr8HnL22SzRSzP2fERHlvf22P
	4n8DfbVGIwhetTo93cBohuxQohXeHbpLA9o3rhFFheUI1cwl1kPlR3DxzA0QKM3XBCXbM01Jbj1
	K8zw2GJRA0TrBkD4ajghfWht4/HFPwp6389d0eF9MH/BBf4q8W5GcUppYVMfhw8D1kNV0/FrBxb
	9ggJNDFdZaUdBzW818E2g1h8zYlVL2IZ53YDQUEJZ1nJGLtmHstbe64vYkCY5NatVqNyBhtydee
	uBfjwx8UQN1VdHWtwU95CXLu3YohYxt4lCJRY+JGtUi9VnmEsGHeH8jxVPCjxvQwHWRpm3+HRXV
	KMECEUTg==
X-Received: by 2002:a05:6102:918:b0:7cc:1b19:9258 with SMTP id
 ada2fe7eead31-7dd9037e403mr1822163137.3.1797833604945; Sun, 20 Dec 2026
 22:13:24 -0800 (PST)
MIME-Version: 1.0
References: <20261217095511.909837-1-nylon.chen@sifive.com> <20261219173332.504469-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261219173332.504469-1-khem.raj@oss.qualcomm.com>
From: "Nylon Chen" <nylon.chen@sifive.com>
Date: Mon, 21 Dec 2026 14:13:13 +0800
X-Gm-Features: Aa3M54o6sJ240Yx-odhl7PnNmnx0niD2F8Aee54OVZNn6AG_LfOZU8ivYATP--A
Message-ID: <CAHh=Yk-sFVEJkNiGsxAspfdq5V0d_i576tUs7+suFth1=jwJBg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] Move generic OP-TEE recipes from meta-arm to oe-core
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org, thomas.perrot@bootlin.com, 
	ross.burton@arm.com, quaresma.jose@gmail.com, meta-arm@lists.yoctoproject.org, 
	peter.lin@sifive.com, zong.li@sifive.com, greentime.hu@sifive.com, 
	michelangelo.desimone@sifive.com, mikko.rapeli@linaro.org, jon.mason@arm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 06:15:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253443

Hi Khem, Richard, Jon, Ross, and Mikko,

Thanks everyone for the detailed review and discussion.

Regarding Khem's suggestion to explore using the OP-TEE flow on
qemuriscv64 as a testing alternative: I think that is a good direction
long-term, though as Khem noted, plat-virt currently relies on OpenSBI
MPXY/RPMI domain support that is not yet in upstream OpenSBI. Once
upstream OpenSBI support is in place, we can revisit enabling that
flow for qemuriscv64.

Here is my plan for v2 based on the feedback so far:

1. Rebase and restructuring
I will rebase the series onto the latest oe-core master and meta-arm
master (picking up the boolean varflag updates so BitBake does not hit
BoolValueError). Following Jose's suggestion, the first commit will be
a verbatim copy from meta-arm master referencing the exact source
commit SHA, with subsequent cleanups and RISC-V additions split into
separate, bisectable commits. I will also list myself as the
maintainer for all five recipes in maintainers.inc.

2. Recipe fixes and cleanups
genericarm64: keep in COMPATIBLE_MACHINE and OPTEEMACHINE.
BTI/PAuth: align commit message and cover letter wording with
optee-os.inc (kept as-is).
FF-A / optee-spmc-test: split removal into separate commits with rationale.
ARCH=3Driscv: move EXTRA_OEMAKE:append:riscv64 =3D " ARCH=3Driscv" from
optee.inc into optee-os.inc.
compiler-rt and optee-test flag: I will verify upstream 4.11.0 history
and report back in the v2 cover letter; if confirmed obsolete, I will
drop compiler-rt from optee-os.inc clang DEPENDS and remove
-Wno-error=3Dunterminated-string-initialization from optee-test.
optee-examples.inc: fix EXTRA_OEMAKE overwrite in a separate commit
(use +=3D and add lld-native for toolchain-clang).
RISC-V scope: note that rv32 is not supported; I will verify the
current plat-virt / OpenSBI boot status upstream and report back in
the v2 cover letter.
run-ptest: keep verbatim for now and defer the awk EOF loop fix to the
follow-up oeqa series.
Embedded third-party code (e.g. mbedtls): I will check LICENSE /
CVE_PRODUCT implications and report back in the v2 cover letter.
Documentation: defer ref-manual (UBOOT_FIT_TEE_IMAGE) and migration
guide updates to the final non-RFC version.

3. Local build testing and CI direction
For v2, I will run local GCC and TOOLCHAIN =3D "clang" builds and report
the actual results in the v2 cover letter. As for Autobuilder / CI
coverage and how runtime tests should be structured across layers, I
will defer to Richard, Ross, Jon, and Mikko on the preferred
direction, and I am happy to follow up with the oeqa / selftest work
once that is agreed.

4. meta-arm removal coordination
Ross, Jon, Richard, and Khem: I would appreciate your view on whether
the companion meta-arm removal should go in the same cycle to avoid
meta-arm shadowing oe-core's recipes. Ross and Jon, if so, would you
like me to send the companion removal patch to meta-arm alongside v2,
or would the meta-arm maintainers prefer to handle that side? I will
not send the companion series until we agree on the timing.

Best regards,
Nylon Chen

Khem Raj <raj.khem@gmail.com> =E6=96=BC 2026=E5=B9=B412=E6=9C=8820=E6=97=A5=
=E9=80=B1=E6=97=A5 =E4=B8=8A=E5=8D=881:33=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Hi Nylon,
>
> Thanks for picking this up. I'm in favour of having these in core. Some
> things for v2, on top of what's already in the thread:
>
> Series-wide
>
> - Please base the copy on current meta-arm master, not 79040a256b.
>   meta-arm has since converted the flags to booleans (2de176a1,
>   5a86e45b). With current bitbake, LDFLAGS[unexport] =3D "1" and friends
>   in optee-os.inc raise a BoolValueError, so optee-os and everything
>   that depends on the TA devkit fails to parse its tasks. Your test
>   baseline (6964d42bb) predates that bitbake change.
> - While both layers carry optee-*_4.11.0, meta-arm's copies and .inc
>   files win, so none of the oe-core changes (RISC-V included) take
>   effect in a build that has meta-arm. qemuriscv64 with meta-arm present
>   gets meta-arm's optee.inc, which has no riscv mapping. Sending the
>   meta-arm removal alongside v2, so both land in the same cycle, would
>   avoid that window. The cover letter should spell this out.
> - You offered to maintain these. Please put your name in maintainers.inc
>   instead of Unassigned.
> - Has this been built with TOOLCHAIN =3D "clang"? clang/lld are in core
>   now, so the toolchain-clang overrides are live.
>
> 1/4 optee-os
>
> - genericarm64 is a meta-yocto machine, not a meta-arm one, and Mikko
>   already pointed out it enables OP-TEE in linux-yocto. Please keep its
>   COMPATIBLE_MACHINE/OPTEEMACHINE lines.
> - The commit message says BTI/PAuth is left out, but optee-os.inc keeps
>   the arm-branch-protection line (the cover letter says it's kept).
>   Please make them agree.
> - optee-os-tadevkit drops meta-arm's optee-spmc-test / CFG_SPMC_TESTS
>   block, which isn't mentioned anywhere. Make that its own commit with
>   the reason.
> - EXTRA_OEMAKE:append:riscv64 =3D " ARCH=3Driscv" sits in optee.inc, so i=
t
>   reaches optee-test and optee-examples too. Its comment says optee_os
>   needs it; it belongs in optee-os.inc.
> - optee_os 4.11.0 no longer links clang's compiler-rt (3d5c2dd8), so
>   compiler-rt can go from DEPENDS:append:toolchain-clang. lld-native
>   stays.
> - Please say rv32 is not supported (no riscv32 mapping), and that the
>   qemuriscv64 tee.bin has no consumer yet: plat-virt runs OP-TEE as an
>   OpenSBI domain over MPXY/RPMI, and OP-TEE's own CI still uses a forked
>   OpenSBI for that. That part needs OpenSBI work upstream before oe-core
>   can boot it.
>
> 3/4 optee-test
>
> - -Wno-error=3Dunterminated-string-initialization isn't needed for 4.11.0=
.
>   The upstream fix (758da3d) is in the 4.11.0 tag, and meta-arm's
>   optee-test_4.11.0.bb doesn't carry the flag. Please drop it.
> - run-ptest's awk loop never ends if xtest dies before printing the
>   result line, since getline at EOF leaves $0 unchanged. Fine to keep
>   verbatim now, but worth fixing with the oeqa wrapper series.
>
> 4/4 optee-examples
>
> - optee-examples.inc assigns EXTRA_OEMAKE =3D "..." after require
>   optee.inc, which throws away COMPILER=3D${TOOLCHAIN} and the export
>   paths from optee.inc. With clang the examples then build differently
>   from optee-os and optee-test, and there's no lld-native dependency. A
>   +=3D plus the clang DEPENDS in a follow-up commit would fix it (meta-ar=
m
>   has the same issue).
>
> For the final version, the docs need updating too: ref-manual's
> UBOOT_FIT_TEE_IMAGE entry says optee-os comes from meta-arm, and the
> migration guide should list the moved recipes.
>
> Thanks,
> Khem
