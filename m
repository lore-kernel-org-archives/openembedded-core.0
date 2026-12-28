Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28000.1798453630868243724
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:27:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=t43imdhY;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso8653097eec.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453630; x=1799058430; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n2bHahCVitbD0wAYS1GGQU2fGIpJekIQFUEN9hAvX44=;
        b=t43imdhYgq1hc/cuHYBCZokJ2XQwGFmmJpSc1OkK0tiP1kFcL7iVE7yCBrqA0pAZOp
         Almqq3KqyU4P3+Y3zuVMCtWNqpqBz+/ZTX49NH5/rYCAmwQaJcoKMyylLeA2kP7aypKR
         bNXcZvs8AFxQEuQQZHpM1vAAK9+aQiJnbnGVrr0iovyGShdSu09DVL6cKQC+eNS1Yo0a
         Mc5pkkiKNbhlGgVwoEGUxHeWF/euc8C+RiCrM0f4t90g0sqtC3T0oHXWzquxQ9bhiMbf
         Sn/6oSgyoTyDjPo2DW2jpSxDvgRC2WjLGDhl8JV6ZX+U2zsVOpSKH1xL/QBerhCH8Obj
         /SvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453630; x=1799058430;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2bHahCVitbD0wAYS1GGQU2fGIpJekIQFUEN9hAvX44=;
        b=Pm5X/8wYfjZkPxEgM6LDMfTKW3lm/0479SA+LCoTpOGQjF1nW6115/6ixy6bPHXv+Q
         boou3aIoXRFRbCh1/+ysEqge3R/C7LZvvK1+Ih/F30h6dhIMFTccMQMDiz5LXFU41/0Z
         9UGjh9aFJO5M5tk7zsVx6Gfs4Vx9oNeUnAnxLp1aHHSvdXCI9Jd+CztdtUustsTk55UI
         drkb4FSJZyyyV2cdb98+CtUsJu/vExPBHJ7bua/Rs9PCnSkqczal7nnq0cYXOI64xu4u
         cmkeaj5A1mMtGG7Ywv6OeByF42/ei0XcHcIYL9xUJ7j6MGssK9RvugfyHuDyE9vS0uEJ
         veWA==
X-Gm-Message-State: AB4q+uEPjCzopG3rWtKFCZY+Aqc+fD+ZxHYKI/BjW/nR5ruqVieGjNZH
	FvLZDWj40q9kKtcXorunMT78u07AAFKl3EzJUic/EkOPl2MW8erL1BwZZRV+ldq8
X-Gm-Gg: AZFdTZc4IBcNlhu8+q5zHORKAMNvAwDA+Bmz5M3hCGjgZIhoSaGcfQMk1nckIaUA1nV
	Ki5buSClA9/cCL5uBHkZREO3j7WosBrPCrNxoXSOE8Yo7ZS1EIsZeCXlw7d73v3WtZ03coCGoz9
	VQoCBQrk5rxRgQDQVWW6NxY/b+e9QMXR0VfQ1JeIlhvUJLyK8s1ADLxtNXK7IS0Au/vhIjkO1f6
	k06BzpDhQgoYnEU9RuOyNZ5hjxVZwto3H3kjgwc6SGbxnBpJd6IwqRYytdoRbW/+12m+Q6MR9xE
	Z2PRKlqrT2UTL/tWsqvGuZygHemRg397FanimhQf2xXwNRoLePEz3zaVkkvUk5M4scyHx/1hrHb
	s9KpdxWzZfA3Xt/3UJWuEfYbJiOIqeLT+6yltquTd4/7aY78kQRcDkEnp/RdYGm8vG+C5J9T8P8
	itJB6J+/Bh2xM4tuNA22ZDSLsGUHR82Vcc6sO5C32qAjRbF+hKUy6y1KYD35of5yOGraBbeNLQ8
	9hbjNUD1jBVkOXtgMd7tC03uiNhCjkl/9AYrLe0HcW7Npjsv5Po4hVb1cbMvX5lIYKkifviH6FX
	8N9v/vPfwOJFAPe5BtfRsOeCv1u6ZoAta0dtxW813GtUPG+jKRV9aAYSfYPkKfkTKrOoLi0L
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr28445914eec.17.1798453630048;
        Mon, 28 Dec 2026 02:27:10 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25811306eec.10.2026.12.28.02.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:27:09 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 0/8] Check native and cross recipes for libraries of the build host
Date: Mon, 28 Dec 2026 19:26:52 +0900
Message-ID: <20261228102700.758394-1-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:27:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253748
Content-Type: text/plain; charset="utf-8"

Native and cross recipes have no do_package_qa, so nothing notices when
configure picks up a library from the build host. The binaries then fail
on another host which reuses the sstate, as reported in [YOCTO #14986].

Patch 2 adds a QA check (a warning) for this; patch 1 prepares
cross.bbclass for it. Patch 3 allows the one intended use it found,
libgomp in rpm-native. Patches 4-8 fix the recipes it found on an Ubuntu
24.04 host with about 100 -dev packages installed:

  qemu-system-native   libpam
  libarchive-native    libmd
  elfutils-native      libpfm
  gettext-native       libattr, json-c, libcurl
  gdb-cross            xxhash, libipt

Patches 4-8 do not depend on the check and can be taken on their own.

The check does not report the C library, libxcrypt, libgcc_s and
libstdc++, as uninative provides them. A recipe which uses another library
of the host on purpose can add it to QA_HOST_LIBS_ALLOWED, as patch 3
does.

To try it, install libpam0g-dev on the host and build qemu-system-native
with patches 1-2 only. It must be built, not taken from sstate:

  WARNING: qemu-system-native-... do_populate_sysroot: QA Issue: libraries
  from the build host are used, they are neither in the recipe nor in its
  native sysroot:
    libpam.so.0: needed by /usr/bin/qemu-img ... [host-libs]

Limits of the check:
- It only finds what the host has: on a minimal host it reports nothing.
- It only notices a library once a binary is linked with it, so it cannot
  show that a recipe is safe in every configuration. For example, patch 4
  also covers lzfse and mpath, which were found by reading meson.build.
- It compares names, so a library of the host is missed when one with the
  same name is in the sysroot. dlopen() is not covered.

Tested on x86-64 with:
- oe-selftest -r insane
- builds of 181 native recipes and of the cross and crosssdk recipes
  for x86-64, with no warning left
- target builds of the recipes of patches 4-8 for qemux86-64: buildhistory
  shows the same packages before and after

Not tested: aarch64 hosts, musl and the other native recipes of OE-Core.

Daisuke Yamane (8):
  classes/cross: use the objdump of the build host
  classes/insane: add host-libs QA check for native and cross
  rpm: allow rpm-native to use libgomp of the build host
  qemu: add PACKAGECONFIGs for auth-pam, lzfse and mpath
  libarchive: add a PACKAGECONFIG for libmd
  elfutils: disable stackprof for native
  gettext: do not detect libacl, libattr, json-c and libcurl
  gdb: add PACKAGECONFIGs for xxhash and intel-pt

 .../host-libs/host-libs-exe-cross.bb          |  8 ++
 .../host-libs/host-libs-exe-native.bb         |  8 ++
 .../host-libs/host-libs-lib-native.bb         |  8 ++
 .../recipes-test/host-libs/host-libs.inc      | 16 ++++
 meta/classes-global/insane.bbclass            | 86 ++++++++++++++++++-
 meta/classes-recipe/cross.bbclass             |  1 +
 meta/conf/documentation.conf                  |  1 +
 meta/lib/oeqa/selftest/cases/insane.py        | 52 +++++++++++
 ...-gettext-tools-add-disable-spit-in-c.patch | 34 ++++++++
 meta/recipes-core/gettext/gettext_1.0.bb      |  5 +-
 .../elfutils/elfutils_0.197.bb                |  3 +
 meta/recipes-devtools/gdb/gdb-common.inc      |  2 +
 meta/recipes-devtools/qemu/qemu.inc           |  3 +
 meta/recipes-devtools/rpm/rpm_6.1.1.bb        |  4 +
 .../libarchive/libarchive_3.8.11.bb           |  1 +
 15 files changed, 230 insertions(+), 2 deletions(-)
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs-exe-cross.bb
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs-exe-native.bb
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs-lib-native.bb
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs.inc
 create mode 100644 meta/lib/oeqa/selftest/cases/insane.py
 create mode 100644 meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch

-- 
2.43.0

