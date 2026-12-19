Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24241.1797723805718987922
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 15:43:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=M0VCE+ku;
 spf=pass (domain: gmail.com, ip: 74.125.224.49, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-6804a308d57so2787607d50.3
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 15:43:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797723805; cv=none;
        d=google.com; s=arc-20260327;
        b=m/Bm372KC3pZwfOgWYYUj4UUZNWv6QCjaq+WgSCRYQvNrJsMDgKfV5PYb1MzllHDJ1
         PwF7rlfh5sWqeYVcxuPC4nwh9LE71G/tR/EpPVI96r1S4zlLbzDwMbu5JifghLIZEO74
         ddtqew6GA4QtizBlp2yC2NZKH60gXi/PWXwD8c4IFj439gGANCCKThpNfPDBGdpsuvBB
         lUMu7QragnvhP3yIlh+UMi391y96vYzi5vWrELKqUz6/dPV6D1mb3Yy5JcTQ9473xLl4
         2uJa/3MOGG371Fy0eB51w/Zc7DzzJ34Xcp29RmRU0w5WgdqN+utcv3ofq/wic6lFaFAK
         rimw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=d58JuSWiqFdzQNQz67f8+HoaAXrzYrCuffbWL5khB94=;
        fh=KvEaGNOR/ScN5PJFm4obguubWY4VKGXPoBrcW5DnptQ=;
        b=GuGZGs3FRLVyuLCDg6RZE0WJTwj0wN3NBsIwkyS7q7GHPekLIY2jVa3psLGy4mnqC6
         zBBV2ZT4bmOFRAIlC9s9IY/xmEG9llu6wbirdK6pKpSGVt0WYgLSobL6Nqmu4KcEIk/Y
         dW8BUErFEO5KV6kiyU7W0oqgvJfzu713hAEhUeBeZpOzjau2KEjxuBVVwOFfMNm3q7nH
         DHLc/KwzJWM0W20c5pHKGkwZ6oMtAY7n6hE1kagOK1B8LOYM3BKI5qV5P+0VV5XUWYDV
         Q2ffRiDrkcPgseSX7kV85obFOxTLPsLoEVkAOd7JoHGP2q4i7IMqrLzDGGX2mSvl8y1n
         Q8Ng==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797723805; x=1798328605; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d58JuSWiqFdzQNQz67f8+HoaAXrzYrCuffbWL5khB94=;
        b=M0VCE+kuC+A6kn+82P9+9snD6xTqMYcjQYs3zfH6KjVAlrZ7GzS0DtCUXVTDvpFj8F
         dbiiTYzIibZBEU3UBk5EvwAH2KICp3kOeomUAwHDxgMAU9dIUOLlQ5+j/mNaw6JMwDZq
         n/gdoAv9To3l19/zZR6np12Bzg8N71VYsfFCY2BW3/H3WEoGbGEW8nTm3xh0rkzQk5Qk
         OA1ldAZyl+55BNLLlSvvtr3rte61VWfjpGQh5RTzbwjcHDZlBcjnTu5KcFPrYTK4dUu9
         t/cploDQBZjCiKLPkiSOUzNdIPAQBY9T16TxL1NAFa+Wzpn+NzuZVu04RW4pmaqEgqRt
         tuoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797723805; x=1798328605;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d58JuSWiqFdzQNQz67f8+HoaAXrzYrCuffbWL5khB94=;
        b=eyUonZwxNiwsEx1Cp8lUu21J4WayQz/VQ1LVoZ4I46GsLwLQoowMCivBpYa09CqR/O
         2Bge0vHAFgUWdV76SexX1gxlmuVX7yo4gkxykMQWqPuQwwfSI9NIRT/AfcN8KEbdpBuq
         wbbfYafix/vCw11hbE0AMdJsAcqom6EPs0VjR5Dddtv8EcRYwQW9O9h1nhv6rX50OYdU
         IJjZkHORkmXvqxzzBkuIRFB2pPhbSOK+FLM17BcMK6/sJNFYNw1I15IqY05z/ZkzZz75
         rAGKc1Oik4PsG+6RvvEMFY3S977DTZpn95ECT9Q0KbWSGMIRyRWwKF2TdQEHE5C7tR6w
         J4/Q==
X-Gm-Message-State: AB4q+uEZGewFy9nrVSeDqhTh8wLOXHuLkkGL7j93ZgjGnRw3/gCBZvJ/
	Cqtl4tqNdwn3crfzluMf/dLKsUGYXndfEjL5XxiehVurQ2t8UTrYTxlyXfPO9fTaRdn+IsLmpg9
	ndq0ZP3vEAaHRovGJyFlaYMyvdI1RANdrA7/w18Y=
X-Gm-Gg: AZFdTZdv+fDSJMKmwQjCFVKCdOe8RsQCm3m9TxMkV+A8BP3lXtaOD+GY/Cat3DIfbsE
	7DprQeQPL5cA6Rw60R90GqTqyC3VY54yCnAHlH+gj3p2DzRxKX7PXSw/pr8VV/wZcYlzo09QTSJ
	62ecast0QXkw3FDgCWLvkUJK3zQG1KIL3zUuPwZJs8i4E/a26dsHBfwnQ6u4QyREm5fYi5xBuJV
	1/OVYHT/lG+vDuvhj7Gde/ZfFoeTGdFJ6KuApl3qCA5ldTXUD84Xs89g8P6/wbRR+IRvnEUJ+Gx
	lxiO+CFKQPCMWo8n4yTQDsdozUszZjtBu2IQMuY5o/rd5pTE3utM4eGqBMfU10wzPBb0dHWer/c
	vMm1i5B7OAlZuB8hImytkn0BeZuXEAaG+1SmcxKJC+vExCcYs+RqQKv+Xhhud4cI334bROKDWQi
	PPwrjeJZc48E1fMCda4kPQhvDHcuxr/hQAlptj8jewKcRLE44wmoXIOAO6/QprsO6b3zwrNxxqA
	PJ85QeZj5+x2M5t9xUXdWBJ1wvhK7VxJEMEHgVf9fDW0CtINY46Hp5jlWl+mAaAr4CuG+/MNtPZ
	oLOZJf0LaHZfjA4Qjh0n3KUuBEVI5Y4EW8HIbYqT3uieMGJ8kMjcaePcS3rcaYGu1I1h4WhX/1+
	0M1Dzzm7y9Q==
X-Received: by 2002:a05:690e:d44:b0:67d:b155:8851 with SMTP id
 956f58d0204a3-681d9ddbfecmr806931d50.17.1797723804672; Sat, 19 Dec 2026
 15:43:24 -0800 (PST)
MIME-Version: 1.0
References: <20261218093014.2623006-1-Deepesh.Varatharajan@windriver.com>
In-Reply-To: <20261218093014.2623006-1-Deepesh.Varatharajan@windriver.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Sat, 19 Dec 2026 15:43:12 -0800
X-Gm-Features: Aa3M54pI9_OVV54QQmcgT5IK41FuOIYLzZsLPfTogVJ9LGPgrw-gSv0g0GkVRoA
Message-ID: <CAMKF1so8qVGeyd-PnQ=roRf6x=VPR1KWZKafKUZrLp0rGpukZg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] clang/llvm: Upgrade to 23.1.8 release
To: Deepesh Varatharajan <deepesh.varatharajan@windriver.com>
Cc: Patches and discussions about the oe-core layer <openembedded-core@lists.openembedded.org>, 
	"Kokkonda, Sundeep" <Sundeep.Kokkonda@windriver.com>
Content-Type: multipart/alternative; boundary="000000000000c826b00663053047"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 23:43:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253410

--000000000000c826b00663053047
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Lgtm

On Fri, Dec 18, 2026, 1:30=E2=80=AFAM Varatharajan, Deepesh via openembedde=
d-core
<deepesh.varatharajan=3Dwindriver.com@lists.openembedded.org> wrote:

> From: Chakali Aishwarya <9182aishwarya@gmail.com>
>
> Drop local patch which got merged upstream:
> 0035-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch
> 50331005d049 [PEI] Call insertZeroCallUsedRegs after materializing
> registers (#214147)
>
> https://discourse.llvm.org/t/llvm-23-1-8-released/93199
>
> Brings following fixes:
>
> 8bd1f7f0e771 [libc++] Fix deployment targets that were incorrectly demote=
d
> (#249040)
> f8fbc8bcde13 [llvm][release] Fix building of tarball for Win64 (#248380)
> 131ad20fe1ed [SLP] Skip erased extractelements when merging shuffled
> reduction groups (#243246)
> e41b3f38743e [AArch64] Don't rename fixed implicit uses when forming
> load/store pairs (#235446)
> d1ebe91a3a2b [Clang] Use class availability for ObjC category members
> b2cb921038fe [clang] Profile variable templates found through
> using-declarations by declaration (#249391)
> dc659ddf6845 Replace python 3.9 dict | operator to support older python
> versions (#236599)
> 78e64d9adb99 [libc++] Fix vector::insert_range with a sized input range
> when not reallocating (#229763)
> 568a51bb9fa5 [green-dragon] Run clang stage 1 jobs on macos-arm64-xcode-2=
7
> nodes (#248193)
> 01821616439d [Hexagon] 3-source HVX shift packet restrictions (#244653)
> 47309b20f0b0 [Hexagon] Use unsigned compare for unsigned hwloop distance
> guard (#236824)
> 50331005d049 [PEI] Call insertZeroCallUsedRegs after materializing
> registers (#214147)
> 41f858a22b7a [CodeGen] Avoid sinking EH pad blocks (#224812)
> b43ef1791e1d [InstCombine] Fix 0.0 / x -> 0 folds when the divisor may be
> zero (#202482)
> 58e2b4a82334 [WebAssembly] Fix chunk order when reconstructing illegal
> bitmasks (#226824)
> 0e4e2bbfd178 [X86][FastISel] Don't look through bitcasts when forming an
> address (#242973)
> 2e33c6f27bbf [X86] Fix f64 mask encoding in demanded-elts VPERMV to
> VPERMILPV narrowing (#238829)
> 07d1eed783f3 Bump version to 23.1.8
>
> Signed-off-by: Chakali Aishwarya <9182aishwarya@gmail.com>
> Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
> ---
>  meta/conf/distro/include/maintainers.inc      |  2 +-
>  ...eroCallUsedRegs-after-materializing-.patch | 72 -------------------
>  ...rinting-policy-for-declaration-temp.patch} |  0
>  meta/recipes-devtools/clang/common-clang.inc  |  2 +-
>  meta/recipes-devtools/clang/common.inc        |  5 +-
>  5 files changed, 4 insertions(+), 77 deletions(-)
>  delete mode 100644
> meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCallUsedRegs-af=
ter-materializing-.patch
>  rename
> meta/recipes-devtools/clang/clang/{0036-clang-Honor-the-printing-policy-f=
or-declaration-temp.patch
> =3D> 0035-clang-Honor-the-printing-policy-for-declaration-temp.patch} (10=
0%)
>
> diff --git a/meta/conf/distro/include/maintainers.inc
> b/meta/conf/distro/include/maintainers.inc
> index bb62a7efcc..37d41fe8f5 100644
> --- a/meta/conf/distro/include/maintainers.inc
> +++ b/meta/conf/distro/include/maintainers.inc
> @@ -487,7 +487,7 @@ RECIPE_MAINTAINER:pn-linux-yocto-tiny =3D "Bruce
> Ashfield <bruce.ashfield@gmail.co
>  RECIPE_MAINTAINER:pn-lld =3D "Khem Raj <raj.khem@gmail.com>"
>  RECIPE_MAINTAINER:pn-lldb =3D "Khem Raj <raj.khem@gmail.com>"
>  RECIPE_MAINTAINER:pn-llvm =3D "Khem Raj <raj.khem@gmail.com>"
> -RECIPE_MAINTAINER:pn-llvm-project-source-23.1.7 =3D "Khem Raj <
> raj.khem@gmail.com>"
> +RECIPE_MAINTAINER:pn-llvm-project-source-23.1.8 =3D "Khem Raj <
> raj.khem@gmail.com>"
>  RECIPE_MAINTAINER:pn-llvm-tblgen-native =3D "Khem Raj <raj.khem@gmail.co=
m>"
>  RECIPE_MAINTAINER:pn-log4cplus =3D "Unassigned <unassigned@yoctoproject.=
org
> >"
>  RECIPE_MAINTAINER:pn-logrotate =3D "Venkatasainath Ravikanti <
> venkatasainath.ravikanti@windriver.com>"
> diff --git
> a/meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCallUsedRegs-=
after-materializing-.patch
> b/meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCallUsedRegs-=
after-materializing-.patch
> deleted file mode 100644
> index d2b27deb5b..0000000000
> ---
> a/meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCallUsedRegs-=
after-materializing-.patch
> +++ /dev/null
> @@ -1,72 +0,0 @@
> -From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
> -From: Lucas Chollet <lucas.chollet@free.fr>
> -Date: Thu, 3 Sep 2026 21:31:08 +0200
> -Subject: [PATCH] [PEI] Call insertZeroCallUsedRegs after materializing
> registers
> - (#214147)
> -
> -As insertZeroCallUsedRegs only operates on physical registers, we need
> -to call after all registers are materialized, so after
> -scavengeFrameVirtualRegs.
> -
> -This fixes a crash that occurs when virtual registers reach
> -insertZeroCallUsedRegs. Virtual registers can be introduced during the
> -pass by emit{Prologue,Epilogue}. For example, RISC-V uses a virtual
> -register to hold the size of a large alloca.
> -
> -Upstream-Status: Backport [
> https://github.com/llvm/llvm-project/commit/7a27b9779e73d3bcb0cf2deb1f74f=
68ec725595b
> ]
> -Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> ----
> - llvm/lib/CodeGen/PrologEpilogInserter.cpp      |  5 ++---
> - llvm/test/CodeGen/RISCV/zero-call-used-regs.ll | 17 +++++++++++++++++
> - 2 files changed, 19 insertions(+), 3 deletions(-)
> -
> -diff --git a/llvm/lib/CodeGen/PrologEpilogInserter.cpp
> b/llvm/lib/CodeGen/PrologEpilogInserter.cpp
> -index 43c7e89..d3ad107 100644
> ---- a/llvm/lib/CodeGen/PrologEpilogInserter.cpp
> -+++ b/llvm/lib/CodeGen/PrologEpilogInserter.cpp
> -@@ -285,6 +285,8 @@ bool PEIImpl::run(MachineFunction &MF) {
> -   if (TRI->requiresRegisterScavenging(MF) && FrameIndexVirtualScavengin=
g)
> -     scavengeFrameVirtualRegs(MF, *RS);
> -
> -+  insertZeroCallUsedRegs(MF);
> -+
> -   // Warn on stack size when we exceeds the given limit.
> -   MachineFrameInfo &MFI =3D MF.getFrameInfo();
> -   uint64_t StackSize =3D MFI.getStackSize();
> -@@ -1179,9 +1181,6 @@ void
> PEIImpl::insertPrologEpilogCode(MachineFunction &MF) {
> -   for (MachineBasicBlock *RestoreBlock : RestoreBlocks)
> -     TFI.emitEpilogue(MF, *RestoreBlock);
> -
> --  // Zero call used registers before restoring callee-saved registers.
> --  insertZeroCallUsedRegs(MF);
> --
> -   for (MachineBasicBlock *SaveBlock : SaveBlocks)
> -     TFI.inlineStackProbe(MF, *SaveBlock);
> -
> -diff --git a/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll
> b/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll
> -index 46b0cba..78198b4 100644
> ---- a/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll
> -+++ b/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll
> -@@ -335,5 +335,22 @@ entry:
> -   ret double %mul2
> - }
> -
> -+define void @huge_stack() #0 "zero-call-used-regs"=3D"used-gpr" {
> -+; CHECK-LABEL: huge_stack:
> -+; CHECK:       # %bb.0:
> -+; CHECK-NEXT:    lui a0, 10
> -+; CHECK-NEXT:    addi a0, a0, -944
> -+; CHECK-NEXT:    sub sp, sp, a0
> -+; CHECK-NEXT:    .cfi_def_cfa_offset 40016
> -+; CHECK-NEXT:    lui a0, 10
> -+; CHECK-NEXT:    addi a0, a0, -944
> -+; CHECK-NEXT:    add sp, sp, a0
> -+; CHECK-NEXT:    .cfi_def_cfa_offset 0
> -+; CHECK-NEXT:    li a0, 0
> -+; CHECK-NEXT:    ret
> -+  %1 =3D alloca [10000 x i32], align 4
> -+  ret void
> -+}
> -+
> - attributes #0 =3D { "target-cpu"=3D"generic" "target-features"=3D"+m,+f=
,+d" }
> - attributes #1 =3D { "target-cpu"=3D"generic" "target-features"=3D"+m,+z=
dinx" }
> diff --git
> a/meta/recipes-devtools/clang/clang/0036-clang-Honor-the-printing-policy-=
for-declaration-temp.patch
> b/meta/recipes-devtools/clang/clang/0035-clang-Honor-the-printing-policy-=
for-declaration-temp.patch
> similarity index 100%
> rename from
> meta/recipes-devtools/clang/clang/0036-clang-Honor-the-printing-policy-fo=
r-declaration-temp.patch
> rename to
> meta/recipes-devtools/clang/clang/0035-clang-Honor-the-printing-policy-fo=
r-declaration-temp.patch
> diff --git a/meta/recipes-devtools/clang/common-clang.inc
> b/meta/recipes-devtools/clang/common-clang.inc
> index c530171148..bfa488e6a3 100644
> --- a/meta/recipes-devtools/clang/common-clang.inc
> +++ b/meta/recipes-devtools/clang/common-clang.inc
> @@ -5,7 +5,7 @@ LLVM_HTTP ?=3D "https://github.com/llvm"
>
>  MAJOR_VER =3D "23"
>  MINOR_VER =3D "1"
> -PATCH_VER =3D "7"
> +PATCH_VER =3D "8"
>  # could be 'rcX' or 'git' or empty ( for release )
>  VER_SUFFIX =3D ""
>
> diff --git a/meta/recipes-devtools/clang/common.inc
> b/meta/recipes-devtools/clang/common.inc
> index ed3236e170..7159542a15 100644
> --- a/meta/recipes-devtools/clang/common.inc
> +++ b/meta/recipes-devtools/clang/common.inc
> @@ -17,7 +17,7 @@ BASEURI ?=3D
> "${LLVM_HTTP}/llvm-project/releases/download/llvmorg-${PV}${VER_SUFFI
>  UPSTREAM_CHECK_URI =3D "${LLVM_HTTP}/llvm-project/releases/"
>  UPSTREAM_CHECK_REGEX =3D "releases/tag/llvmorg-?(?P<pver>\d+(\.\d+)+)"
>  SOURCEDIR ?=3D "llvm-project-${PV}${VER_SUFFIX}.src"
> -SRC_URI[sha256sum] =3D
> "dad1251bcc0b96000c6dc68097b571b7de9794cb77c30c0adbd35d297de6923c"
> +SRC_URI[sha256sum] =3D
> "3c29e3e3f31b01df916fabbbf3590bb1901e6e88f96daa1891f9722a33916433"
>
>  SRC_URI =3D "\
>      ${BASEURI} \
> @@ -53,8 +53,7 @@ SRC_URI =3D "\
>
>  file://0032-llvm-libgcc-Fix-symlink-path-for-libcc-when-LLVM_ENA.patch \
>
>  file://0033-Consolidate-and-fix-sysroot-based-compiler-rt-search.patch \
>
>  file://0034-clang-tools-extra-Add-separate-CLANG_TOOLS_EXTRA_INC.patch \
> -
> file://0035-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch \
> -
> file://0036-clang-Honor-the-printing-policy-for-declaration-temp.patch \
> +
> file://0035-clang-Honor-the-printing-policy-for-declaration-temp.patch \
>  "
>  # Fallback to no-PIE if not set
>  GCCPIE ??=3D ""
> --
> 2.49.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253270):
> https://lists.openembedded.org/g/openembedded-core/message/253270
> Mute This Topic: https://lists.openembedded.org/mt/122822023/1997914
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--000000000000c826b00663053047
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Lgtm</div><br><div class=3D"gmail_quote gmail_quote_conta=
iner"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 18, 2026, 1:30=E2=
=80=AFAM Varatharajan, Deepesh via openembedded-core &lt;deepesh.varatharaj=
an=3D<a href=3D"mailto:windriver.com@lists.openembedded.org">windriver.com@=
lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,2=
04);padding-left:1ex">From: Chakali Aishwarya &lt;<a href=3D"mailto:9182ais=
hwarya@gmail.com" target=3D"_blank" rel=3D"noreferrer">9182aishwarya@gmail.=
com</a>&gt;<br>
<br>
Drop local patch which got merged upstream:<br>
0035-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch<br>
50331005d049 [PEI] Call insertZeroCallUsedRegs after materializing register=
s (#214147)<br>
<br>
<a href=3D"https://discourse.llvm.org/t/llvm-23-1-8-released/93199" rel=3D"=
noreferrer noreferrer" target=3D"_blank">https://discourse.llvm.org/t/llvm-=
23-1-8-released/93199</a><br>
<br>
Brings following fixes:<br>
<br>
8bd1f7f0e771 [libc++] Fix deployment targets that were incorrectly demoted =
(#249040)<br>
f8fbc8bcde13 [llvm][release] Fix building of tarball for Win64 (#248380)<br=
>
131ad20fe1ed [SLP] Skip erased extractelements when merging shuffled reduct=
ion groups (#243246)<br>
e41b3f38743e [AArch64] Don&#39;t rename fixed implicit uses when forming lo=
ad/store pairs (#235446)<br>
d1ebe91a3a2b [Clang] Use class availability for ObjC category members<br>
b2cb921038fe [clang] Profile variable templates found through using-declara=
tions by declaration (#249391)<br>
dc659ddf6845 Replace python 3.9 dict | operator to support older python ver=
sions (#236599)<br>
78e64d9adb99 [libc++] Fix vector::insert_range with a sized input range whe=
n not reallocating (#229763)<br>
568a51bb9fa5 [green-dragon] Run clang stage 1 jobs on macos-arm64-xcode-27 =
nodes (#248193)<br>
01821616439d [Hexagon] 3-source HVX shift packet restrictions (#244653)<br>
47309b20f0b0 [Hexagon] Use unsigned compare for unsigned hwloop distance gu=
ard (#236824)<br>
50331005d049 [PEI] Call insertZeroCallUsedRegs after materializing register=
s (#214147)<br>
41f858a22b7a [CodeGen] Avoid sinking EH pad blocks (#224812)<br>
b43ef1791e1d [InstCombine] Fix 0.0 / x -&gt; 0 folds when the divisor may b=
e zero (#202482)<br>
58e2b4a82334 [WebAssembly] Fix chunk order when reconstructing illegal bitm=
asks (#226824)<br>
0e4e2bbfd178 [X86][FastISel] Don&#39;t look through bitcasts when forming a=
n address (#242973)<br>
2e33c6f27bbf [X86] Fix f64 mask encoding in demanded-elts VPERMV to VPERMIL=
PV narrowing (#238829)<br>
07d1eed783f3 Bump version to 23.1.8<br>
<br>
Signed-off-by: Chakali Aishwarya &lt;<a href=3D"mailto:9182aishwarya@gmail.=
com" target=3D"_blank" rel=3D"noreferrer">9182aishwarya@gmail.com</a>&gt;<b=
r>
Signed-off-by: Deepesh Varatharajan &lt;<a href=3D"mailto:Deepesh.Varathara=
jan@windriver.com" target=3D"_blank" rel=3D"noreferrer">Deepesh.Varatharaja=
n@windriver.com</a>&gt;<br>
---<br>
=C2=A0meta/conf/distro/include/maintainers.inc=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
2 +-<br>
=C2=A0...eroCallUsedRegs-after-materializing-.patch | 72 ------------------=
-<br>
=C2=A0...rinting-policy-for-declaration-temp.patch} |=C2=A0 0<br>
=C2=A0meta/recipes-devtools/clang/common-clang.inc=C2=A0 |=C2=A0 2 +-<br>
=C2=A0meta/recipes-devtools/clang/common.inc=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 5 +-<br>
=C2=A05 files changed, 4 insertions(+), 77 deletions(-)<br>
=C2=A0delete mode 100644 meta/recipes-devtools/clang/clang/0035-PEI-Call-in=
sertZeroCallUsedRegs-after-materializing-.patch<br>
=C2=A0rename meta/recipes-devtools/clang/clang/{0036-clang-Honor-the-printi=
ng-policy-for-declaration-temp.patch =3D&gt; 0035-clang-Honor-the-printing-=
policy-for-declaration-temp.patch} (100%)<br>
<br>
diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/in=
clude/maintainers.inc<br>
index bb62a7efcc..37d41fe8f5 100644<br>
--- a/meta/conf/distro/include/maintainers.inc<br>
+++ b/meta/conf/distro/include/maintainers.inc<br>
@@ -487,7 +487,7 @@ RECIPE_MAINTAINER:pn-linux-yocto-tiny =3D &quot;Bruce A=
shfield &lt;<a href=3D"mailto:bruce.ashfield@gmail.co" target=3D"_blank" re=
l=3D"noreferrer">bruce.ashfield@gmail.co</a><br>
=C2=A0RECIPE_MAINTAINER:pn-lld =3D &quot;Khem Raj &lt;<a href=3D"mailto:raj=
.khem@gmail.com" target=3D"_blank" rel=3D"noreferrer">raj.khem@gmail.com</a=
>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-lldb =3D &quot;Khem Raj &lt;<a href=3D"mailto:ra=
j.khem@gmail.com" target=3D"_blank" rel=3D"noreferrer">raj.khem@gmail.com</=
a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-llvm =3D &quot;Khem Raj &lt;<a href=3D"mailto:ra=
j.khem@gmail.com" target=3D"_blank" rel=3D"noreferrer">raj.khem@gmail.com</=
a>&gt;&quot;<br>
-RECIPE_MAINTAINER:pn-llvm-project-source-23.1.7 =3D &quot;Khem Raj &lt;<a =
href=3D"mailto:raj.khem@gmail.com" target=3D"_blank" rel=3D"noreferrer">raj=
.khem@gmail.com</a>&gt;&quot;<br>
+RECIPE_MAINTAINER:pn-llvm-project-source-23.1.8 =3D &quot;Khem Raj &lt;<a =
href=3D"mailto:raj.khem@gmail.com" target=3D"_blank" rel=3D"noreferrer">raj=
.khem@gmail.com</a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-llvm-tblgen-native =3D &quot;Khem Raj &lt;<a hre=
f=3D"mailto:raj.khem@gmail.com" target=3D"_blank" rel=3D"noreferrer">raj.kh=
em@gmail.com</a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-log4cplus =3D &quot;Unassigned &lt;<a href=3D"ma=
ilto:unassigned@yoctoproject.org" target=3D"_blank" rel=3D"noreferrer">unas=
signed@yoctoproject.org</a>&gt;&quot;<br>
=C2=A0RECIPE_MAINTAINER:pn-logrotate =3D &quot;Venkatasainath Ravikanti &lt=
;<a href=3D"mailto:venkatasainath.ravikanti@windriver.com" target=3D"_blank=
" rel=3D"noreferrer">venkatasainath.ravikanti@windriver.com</a>&gt;&quot;<b=
r>
diff --git a/meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCall=
UsedRegs-after-materializing-.patch b/meta/recipes-devtools/clang/clang/003=
5-PEI-Call-insertZeroCallUsedRegs-after-materializing-.patch<br>
deleted file mode 100644<br>
index d2b27deb5b..0000000000<br>
--- a/meta/recipes-devtools/clang/clang/0035-PEI-Call-insertZeroCallUsedReg=
s-after-materializing-.patch<br>
+++ /dev/null<br>
@@ -1,72 +0,0 @@<br>
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001<br>
-From: Lucas Chollet &lt;<a href=3D"mailto:lucas.chollet@free.fr" target=3D=
"_blank" rel=3D"noreferrer">lucas.chollet@free.fr</a>&gt;<br>
-Date: Thu, 3 Sep 2026 21:31:08 +0200<br>
-Subject: [PATCH] [PEI] Call insertZeroCallUsedRegs after materializing reg=
isters<br>
- (#214147)<br>
-<br>
-As insertZeroCallUsedRegs only operates on physical registers, we need<br>
-to call after all registers are materialized, so after<br>
-scavengeFrameVirtualRegs.<br>
-<br>
-This fixes a crash that occurs when virtual registers reach<br>
-insertZeroCallUsedRegs. Virtual registers can be introduced during the<br>
-pass by emit{Prologue,Epilogue}. For example, RISC-V uses a virtual<br>
-register to hold the size of a large alloca.<br>
-<br>
-Upstream-Status: Backport [<a href=3D"https://github.com/llvm/llvm-project=
/commit/7a27b9779e73d3bcb0cf2deb1f74f68ec725595b" rel=3D"noreferrer norefer=
rer" target=3D"_blank">https://github.com/llvm/llvm-project/commit/7a27b977=
9e73d3bcb0cf2deb1f74f68ec725595b</a>]<br>
-Signed-off-by: Khem Raj &lt;<a href=3D"mailto:khem.raj@oss.qualcomm.com" t=
arget=3D"_blank" rel=3D"noreferrer">khem.raj@oss.qualcomm.com</a>&gt;<br>
----<br>
- llvm/lib/CodeGen/PrologEpilogInserter.cpp=C2=A0 =C2=A0 =C2=A0 |=C2=A0 5 +=
+---<br>
- llvm/test/CodeGen/RISCV/zero-call-used-regs.ll | 17 +++++++++++++++++<br>
- 2 files changed, 19 insertions(+), 3 deletions(-)<br>
-<br>
-diff --git a/llvm/lib/CodeGen/PrologEpilogInserter.cpp b/llvm/lib/CodeGen/=
PrologEpilogInserter.cpp<br>
-index 43c7e89..d3ad107 100644<br>
---- a/llvm/lib/CodeGen/PrologEpilogInserter.cpp<br>
-+++ b/llvm/lib/CodeGen/PrologEpilogInserter.cpp<br>
-@@ -285,6 +285,8 @@ bool PEIImpl::run(MachineFunction &amp;MF) {<br>
-=C2=A0 =C2=A0if (TRI-&gt;requiresRegisterScavenging(MF) &amp;&amp; FrameIn=
dexVirtualScavenging)<br>
-=C2=A0 =C2=A0 =C2=A0scavengeFrameVirtualRegs(MF, *RS);<br>
- <br>
-+=C2=A0 insertZeroCallUsedRegs(MF);<br>
-+<br>
-=C2=A0 =C2=A0// Warn on stack size when we exceeds the given limit.<br>
-=C2=A0 =C2=A0MachineFrameInfo &amp;MFI =3D MF.getFrameInfo();<br>
-=C2=A0 =C2=A0uint64_t StackSize =3D MFI.getStackSize();<br>
-@@ -1179,9 +1181,6 @@ void PEIImpl::insertPrologEpilogCode(MachineFunction=
 &amp;MF) {<br>
-=C2=A0 =C2=A0for (MachineBasicBlock *RestoreBlock : RestoreBlocks)<br>
-=C2=A0 =C2=A0 =C2=A0TFI.emitEpilogue(MF, *RestoreBlock);<br>
- <br>
--=C2=A0 // Zero call used registers before restoring callee-saved register=
s.<br>
--=C2=A0 insertZeroCallUsedRegs(MF);<br>
--<br>
-=C2=A0 =C2=A0for (MachineBasicBlock *SaveBlock : SaveBlocks)<br>
-=C2=A0 =C2=A0 =C2=A0TFI.inlineStackProbe(MF, *SaveBlock);<br>
- <br>
-diff --git a/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll b/llvm/test/Co=
deGen/RISCV/zero-call-used-regs.ll<br>
-index 46b0cba..78198b4 100644<br>
---- a/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll<br>
-+++ b/llvm/test/CodeGen/RISCV/zero-call-used-regs.ll<br>
-@@ -335,5 +335,22 @@ entry:<br>
-=C2=A0 =C2=A0ret double %mul2<br>
- }<br>
- <br>
-+define void @huge_stack() #0 &quot;zero-call-used-regs&quot;=3D&quot;used=
-gpr&quot; {<br>
-+; CHECK-LABEL: huge_stack:<br>
-+; CHECK:=C2=A0 =C2=A0 =C2=A0 =C2=A0# %bb.0:<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 lui a0, 10<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 addi a0, a0, -944<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 sub sp, sp, a0<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 .cfi_def_cfa_offset 40016<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 lui a0, 10<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 addi a0, a0, -944<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 add sp, sp, a0<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 .cfi_def_cfa_offset 0<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 li a0, 0<br>
-+; CHECK-NEXT:=C2=A0 =C2=A0 ret<br>
-+=C2=A0 %1 =3D alloca [10000 x i32], align 4<br>
-+=C2=A0 ret void<br>
-+}<br>
-+<br>
- attributes #0 =3D { &quot;target-cpu&quot;=3D&quot;generic&quot; &quot;ta=
rget-features&quot;=3D&quot;+m,+f,+d&quot; }<br>
- attributes #1 =3D { &quot;target-cpu&quot;=3D&quot;generic&quot; &quot;ta=
rget-features&quot;=3D&quot;+m,+zdinx&quot; }<br>
diff --git a/meta/recipes-devtools/clang/clang/0036-clang-Honor-the-printin=
g-policy-for-declaration-temp.patch b/meta/recipes-devtools/clang/clang/003=
5-clang-Honor-the-printing-policy-for-declaration-temp.patch<br>
similarity index 100%<br>
rename from meta/recipes-devtools/clang/clang/0036-clang-Honor-the-printing=
-policy-for-declaration-temp.patch<br>
rename to meta/recipes-devtools/clang/clang/0035-clang-Honor-the-printing-p=
olicy-for-declaration-temp.patch<br>
diff --git a/meta/recipes-devtools/clang/common-clang.inc b/meta/recipes-de=
vtools/clang/common-clang.inc<br>
index c530171148..bfa488e6a3 100644<br>
--- a/meta/recipes-devtools/clang/common-clang.inc<br>
+++ b/meta/recipes-devtools/clang/common-clang.inc<br>
@@ -5,7 +5,7 @@ LLVM_HTTP ?=3D &quot;<a href=3D"https://github.com/llvm" re=
l=3D"noreferrer noreferrer" target=3D"_blank">https://github.com/llvm</a>&q=
uot;<br>
<br>
=C2=A0MAJOR_VER =3D &quot;23&quot;<br>
=C2=A0MINOR_VER =3D &quot;1&quot;<br>
-PATCH_VER =3D &quot;7&quot;<br>
+PATCH_VER =3D &quot;8&quot;<br>
=C2=A0# could be &#39;rcX&#39; or &#39;git&#39; or empty ( for release )<br=
>
=C2=A0VER_SUFFIX =3D &quot;&quot;<br>
<br>
diff --git a/meta/recipes-devtools/clang/common.inc b/meta/recipes-devtools=
/clang/common.inc<br>
index ed3236e170..7159542a15 100644<br>
--- a/meta/recipes-devtools/clang/common.inc<br>
+++ b/meta/recipes-devtools/clang/common.inc<br>
@@ -17,7 +17,7 @@ BASEURI ?=3D &quot;${LLVM_HTTP}/llvm-project/releases/dow=
nload/llvmorg-${PV}${VER_SUFFI<br>
=C2=A0UPSTREAM_CHECK_URI =3D &quot;${LLVM_HTTP}/llvm-project/releases/&quot=
;<br>
=C2=A0UPSTREAM_CHECK_REGEX =3D &quot;releases/tag/llvmorg-?(?P&lt;pver&gt;\=
d+(\.\d+)+)&quot;<br>
=C2=A0SOURCEDIR ?=3D &quot;llvm-project-${PV}${VER_SUFFIX}.src&quot;<br>
-SRC_URI[sha256sum] =3D &quot;dad1251bcc0b96000c6dc68097b571b7de9794cb77c30=
c0adbd35d297de6923c&quot;<br>
+SRC_URI[sha256sum] =3D &quot;3c29e3e3f31b01df916fabbbf3590bb1901e6e88f96da=
a1891f9722a33916433&quot;<br>
<br>
=C2=A0SRC_URI =3D &quot;\<br>
=C2=A0 =C2=A0 =C2=A0${BASEURI} \<br>
@@ -53,8 +53,7 @@ SRC_URI =3D &quot;\<br>
=C2=A0 =C2=A0 =C2=A0file://0032-llvm-libgcc-Fix-symlink-path-for-libcc-when=
-LLVM_ENA.patch \<br>
=C2=A0 =C2=A0 =C2=A0file://0033-Consolidate-and-fix-sysroot-based-compiler-=
rt-search.patch \<br>
=C2=A0 =C2=A0 =C2=A0file://0034-clang-tools-extra-Add-separate-CLANG_TOOLS_=
EXTRA_INC.patch \<br>
-=C2=A0 =C2=A0 file://0035-PEI-Call-insertZeroCallUsedRegs-after-materializ=
ing-.patch \<br>
-=C2=A0 =C2=A0 file://0036-clang-Honor-the-printing-policy-for-declaration-=
temp.patch \<br>
+=C2=A0 =C2=A0 file://0035-clang-Honor-the-printing-policy-for-declaration-=
temp.patch \<br>
=C2=A0&quot;<br>
=C2=A0# Fallback to no-PIE if not set<br>
=C2=A0GCCPIE ??=3D &quot;&quot;<br>
-- <br>
2.49.0<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253270): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253270" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">https://lists.openembedded.org/g/openembedded-core/message/253270</a><=
br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122822023/199=
7914" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.openemb=
edded.org/mt/122822023/1997914</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank" rel=3D"noreferrer">openembedded-core+owner@lists.op=
enembedded.org</a><br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.openem=
bedded.org/g/openembedded-core/unsub</a> [<a href=3D"mailto:raj.khem@gmail.=
com" target=3D"_blank" rel=3D"noreferrer">raj.khem@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--000000000000c826b00663053047--
