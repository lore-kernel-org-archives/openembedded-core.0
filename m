Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17236.1797501334495559829
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:55:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=E10pw0FH;
 spf=pass (domain: sifive.com, ip: 74.125.82.179, mailfrom: nylon.chen@sifive.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a456f1491so1433168eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797501334; x=1798106134; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X4dBY9l2VPZCPACv5lEBNbPi8ghS1QPGpStTYPAIKUs=;
        b=E10pw0FHGGdWIe4AKwjYWMX7tjfFrwya5b0u7T3QeSaOw0baTFun3fVqPSHcY9G40c
         pUfxFunlPOdMl8JONvKf635gd1UFuDgcDBtCVeWLfRfFUNKca91y15L+tfGmAfDPxPP+
         CugEgksNYU/0kk1ojXOYKoSLoar8mJwS5PjXNofWl9tfwwdHIkv4XyUQ/4jQ4n0Eleze
         BCeIMb+rzCnUUwvxbqqrm+6v43Ubq4BYPbdTdYcmgOGJ5q2ujSaJ7cOFIAV71xsJMGlh
         4U0VyO2ZE9bd5+/bQwVHMUON7jIXUrwzo2+aOS1boFepBxVxjnmfc1DOEZlx+p8P6FtR
         I7tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501334; x=1798106134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X4dBY9l2VPZCPACv5lEBNbPi8ghS1QPGpStTYPAIKUs=;
        b=H+Rxv0ikIuNrV/qnl2gkEp4buygzlo3Aao8uo5al41c6EEHU0GFFDSPs2lvH8wl34b
         Gz0KVkZ6QdVN2MlsyWDKu1jqA+fEvCYjAaKBJCM2013YSXnP8+NZdIFxsjMAxej6LblV
         xGkiWAaMp7f7nVyrlSz0ifcV2nm4R1tPxkbyf60yE8hIeCX33wh0K94dYidlKO1LR9QV
         PI5VOhmBgzb5Oa7JOqoPSFwxPULxeEdNPK11TnYP9Tv/Uel3Q+tE8AxQIDwRJvU+H7JC
         G8ekRsUyOtaCVf1H89HurNIGmGEpTlP2Drm3yclKVwhvyV8Fj881Ixp+0G7h6/ScyPp2
         AJeA==
X-Gm-Message-State: AB4q+uFxJlBgaH6HxABtCoCkGyNx8xaqa+9393swk0GY5yewA7af3yAm
	/+//FRKe8AI7tfqAtXyYAcSNT7Ch7sB1c0CVUqcsq3cyg+FtOnm7TXZi/MEldNTrjIJWk44C4/U
	CYIlKneiKaeg/q7t6IbFl8/IzTt7J4RoEL8oX6T18rJBVtpc5r4fuJsINHMD6Sw23cYhkdiGLQ9
	X40eMucyTR3rmlTEjF9wHw8skC5DUhypg3HwxEKMT1cTIv0R560RW6o3A4Absc+8Tsj0I=
X-Gm-Gg: AZFdTZfbLgux1QJ3GNtDYVLISnFjxxAZozlOEYP6V49jF6V2iizejLEd+lqzNE2pKhf
	8ndWrhce718tZVAUs5LjxkFiR4ggStTi1XMO9MJWN3XvXoalPg5tGD5q3LcrtjQAgphQDqImE26
	e/GnMx8UKpWo4TFORBAG/BHnZ6dEnvnjiIt+7Q5qN6kwoVhkMPrMIM+xTsLuhyI+Md+utsm0G1N
	RDdxfwO05tGdIO5rLRd8QfCovqt47HfWPZ4vg1XkOGzAWlaZGy1KVHEmAOGVhmW5BdSolcAvTwR
	+VvZB0jQOpUSPUIU1vI1jMDf8BR1XGBv53rODdNdUUwvireVsYXLLraAhrWAQRpetboIalLPsNc
	W7H/rHM//0wjT9BYVhTya/ez1q66b1D7ilb+8uI2ulvx6HSf108GnDDojRnDxDnekmQ96PVf85R
	SpAaS2KrBlowcmJhtTr9mPj5I2VyyIL3cLoayPwt0wvJERu+ThN0MIckfATNsJT3oux9MI/8LoG
	u4PN1nnfDdZK3ynradj8KiJI5I9c8DvzakGfBNHdP3gMVPlIOEXkOZ+GOHKJzn8MmDsgL+NwmiO
	nRn6kws9JeIQT8FrwdagUH6KC/2uhxFNcHXb33w2Kx+gpja/UgU4nc0bAqiRv8P6K4A=
X-Received: by 2002:a05:7300:8191:b0:375:50d9:474e with SMTP id 5a478bee46e88-38a721e79b1mr1674567eec.4.1797501333534;
        Thu, 17 Dec 2026 01:55:33 -0800 (PST)
Return-Path: <nylon.chen@sifive.com>
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm13406683eec.19.2026.12.17.01.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:55:33 -0800 (PST)
From: "Nylon Chen" <nylon.chen@sifive.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.perrot@bootlin.com,
	ross.burton@arm.com,
	raj.khem@gmail.com,
	quaresma.jose@gmail.com,
	meta-arm@lists.yoctoproject.org,
	peter.lin@sifive.com,
	nylon.chen@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	michelangelo.desimone@sifive.com
Subject: [RFC PATCH 0/4] Move generic OP-TEE recipes from meta-arm to oe-core
Date: Thu, 17 Dec 2026 01:55:07 -0800
Message-ID: <20261217095511.909837-1-nylon.chen@sifive.com>
X-Mailer: git-send-email 2.56.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:59:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253171
Content-Type: text/plain; charset="utf-8"

Motivation
----------

optee-os, optee-client, optee-test, and optee-examples currently live in
meta-arm, which makes them unavailable to non-Arm BSPs. Thomas Perrot
(Bootlin) raised this on the Yocto Project mailing list in January 2026
[1], pointing to the U-Boot recipes as precedent for moving generic,
architecture-independent recipes into oe-core while board-specific
configuration stays in the BSP layer. I replied on that thread
offering to take this over and send a concrete series; this is that
series.

[1] https://lists.yoctoproject.org/g/yocto/message/66178

These recipes are adapted from meta-arm's existing optee-os,
optee-client, optee-test, and optee-examples recipes (meta-arm/meta-arm/
recipes-security/optee/), not written from scratch. The real changes are:
generalizing the architecture mapping in optee.inc to cover RISC-V
alongside Arm; dropping the genericarm64 machine mapping, which is
meta-arm-specific; and dropping the FF-A/Secure Partition conditional
from optee-test.inc, since it depends on a meta-arm-only package
(arm-ffa-user) and has no place in a generic oe-core recipe. BTI/PAuth
support in optee-os.inc is kept as-is: it's gated on the
arm-branch-protection MACHINE_FEATURE and has no effect on non-Arm
machines, so there was nothing to drop there. Trusted Services and
fTPM support were never part of these recipes to begin with -- meta-arm
layers them on separately via its own .bbappend files, which this
series does not touch. meta-arm itself is not touched in this series;
removing the now-duplicated recipes there is a separate follow-up once
this lands, since pulling them out first would break meta-arm users
who haven't picked up the corresponding oe-core release yet.

This series (recipe code, build/boot verification, and this cover
letter) was produced with the assistance of Claude Code (Claude Sonnet
5.5), under my review. Each commit carries an AI-Generated tag per
the Yocto Project's AI-Assisted Contribution Policy, and all commits
carry my Signed-off-by.

Baseline
--------

Tested against:
  openembedded-core: master, 6964d42bb14e3a097d6071e4a6eae4ab7be88e75
  meta-arm:          master, 79040a256b5bfbcd8ddf3d6c6867f55204c9e70e

(meta-arm was only used for the qemuarm64-secureboot boot test below;
these patches touch oe-core only.)

Test matrix
-----------

  Target                          | Build        | Boot            | optee-test (xtest)
  ---------------------------------|--------------|-----------------|---------------------
  optee-os/-client/-test/-examples | PASS         | n/a             | n/a
    @ MACHINE=qemuarm64            |              |                 |
  optee-os/-client/-test/-examples | PASS         | n/a             | n/a
    @ MACHINE=qemuriscv64          |              |                 |
  core-image-base                  | PASS         | PASS            | PASS (xtest -t regression,
    @ MACHINE=qemuarm64-secureboot |              |                 |  1352s, via meta-arm's
    (meta-arm layer, for the full  |              |                 |  existing TF-A+OP-TEE
    TF-A+OP-TEE secure-boot chain) |              |                 |  secure-boot machine)
  core-image-base w/ optee-client, | PASS         | PASS            | not run (no secure
    optee-test installed           |              | (0 test         |  world available, see
    @ MACHINE=qemuriscv64 (plain,  |              |  failures)      |  open questions)
    no secure-boot chain)          |              |                 |

The qemuarm64-secureboot run exercises meta-arm's existing TF-A +
OP-TEE secure-boot chain, just built against this series' oe-core
recipe instead of meta-arm's own copy. It demonstrates that the
oe-core recipe is a drop-in replacement that works correctly with
meta-arm's TF-A and secure-boot setup, not just that it compiles.

The qemuriscv64 rows only validate that the recipes build and that a
plain image with optee-client/optee-test installed boots without
breaking anything. They do not exercise OP-TEE itself: there is no
secure-world boot chain for qemuriscv64 (see below), so none of the
riscv64 testing actually starts tee-supplicant against a running TEE
or runs xtest. Please don't read "PASS" for qemuriscv64 as "OP-TEE
works on RISC-V" -- only the build and generic-image-boot claims are
backed by that row.

Also ran scripts/patchtest (host mode) against all four patches;
structurally clean. The only real FAIL was a missing Signed-off-by on
each patch, flagged before this version of the series was prepared;
all four commits now carry one (verified by checking each commit's
trailer, not just asserted here).

Open questions
--------------

  - Branch target: this series is against master. Please confirm master
    is the right target rather than a named stable branch.
  - RISC-V secure-world boot (see note above the test matrix): there is
    currently no OpenSBI+OP-TEE boot-chain integration for qemuriscv64
    anywhere (not in oe-core, not in meta-arm). optee-os itself builds
    and targets upstream's existing riscv64 "virt" platform fine, but
    actually booting OP-TEE's secure world on RISC-V QEMU is out of
    scope for this series and needs separate work.
  - RECIPE_MAINTAINER for all five new recipes is set to "Unassigned"
    for now; happy to take maintainership if that's preferred, or defer
    to input from reviewers more familiar with OP-TEE in oe-core.
  - optee-examples is included in this series since it builds and has
    no Arm-specific logic; let me know if it should be split out.

Nylon Chen (4):
  optee-os: add recipe for OP-TEE Trusted OS
  optee-client: add recipe for OP-TEE Client API
  optee-test: add recipe for OP-TEE test suite
  optee-examples: add recipe for OP-TEE sample applications

 meta/conf/distro/include/maintainers.inc      |  5 +
 .../distro/include/ptest-packagelists.inc     |  2 +
 meta/recipes-security/optee/optee-client.inc  | 61 ++++++++++++
 .../optee/optee-client/tee-supplicant.sh      | 46 +++++++++
 .../optee/optee-client_4.11.0.bb              |  4 +
 .../recipes-security/optee/optee-examples.inc | 43 +++++++++
 .../optee/optee-examples_4.11.0.bb            |  4 +
 .../optee/optee-os-tadevkit_4.11.0.bb         | 27 ++++++
 meta/recipes-security/optee/optee-os.inc      | 95 +++++++++++++++++++
 .../recipes-security/optee/optee-os_4.11.0.bb |  6 ++
 meta/recipes-security/optee/optee-test.inc    | 61 ++++++++++++
 .../optee/optee-test/run-ptest                | 52 ++++++++++
 .../optee/optee-test_4.11.0.bb                | 11 +++
 meta/recipes-security/optee/optee.inc         | 45 +++++++++
 14 files changed, 462 insertions(+)
 create mode 100644 meta/recipes-security/optee/optee-client.inc
 create mode 100644 meta/recipes-security/optee/optee-client/tee-supplicant.sh
 create mode 100644 meta/recipes-security/optee/optee-client_4.11.0.bb
 create mode 100644 meta/recipes-security/optee/optee-examples.inc
 create mode 100644 meta/recipes-security/optee/optee-examples_4.11.0.bb
 create mode 100644 meta/recipes-security/optee/optee-os-tadevkit_4.11.0.bb
 create mode 100644 meta/recipes-security/optee/optee-os.inc
 create mode 100644 meta/recipes-security/optee/optee-os_4.11.0.bb
 create mode 100644 meta/recipes-security/optee/optee-test.inc
 create mode 100755 meta/recipes-security/optee/optee-test/run-ptest
 create mode 100644 meta/recipes-security/optee/optee-test_4.11.0.bb
 create mode 100644 meta/recipes-security/optee/optee.inc

-- 
2.43.7

