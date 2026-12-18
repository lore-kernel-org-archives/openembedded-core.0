Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.825.1797552287417549122
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 16:04:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ZQLjnsPH;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so13351795e9.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 16:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797552286; x=1798157086; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W+xvulOW5TpjD5GkMb5F8Dd41nhXq086m3NYkiBeL7k=;
        b=ZQLjnsPHkSsraRHfxfxb5CvlA0eW1fxvGEBK4hKTGlQHsZtsF1GZBfWC2E1JwgSAIH
         JN2M+vIRS8NXS4PycwcRB3EPrUyOywySAD/wVHyOz/LvjNMTwyRsenu/JvSTXbxnGTsT
         W/ms8RkAVOjVnwoD6BIBAGCO0q1E4/AvBswGGZoFXoN1a4SpkU+tw2DtKg3uNy32RAHS
         14YoAh0pihVwkX8gCDxljNOA6+4QHoxIb2uNQcP0foU8gU9IUFXOuqQkJPh53iur0W3/
         B7s20/l+bUADFfh/vgWbWCEtYhJN5ke+SvakSUFDXBkod+5UQOx5iX2sBNM+8E911woh
         7ALw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552286; x=1798157086;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W+xvulOW5TpjD5GkMb5F8Dd41nhXq086m3NYkiBeL7k=;
        b=CFSBmPPCSSBEVmLnFq0Be9enaMLjskFdUDlyStBYfRo6QIIm4X7b4+tVpJvnqYjQFK
         fD3BnCq6lqzLB65G+jHQKPTi15iMT/DWEfdjGoqKZoSEOfGSgyCOhIEZa7gn8gmJTMcy
         puAx4P+jZVuLF3BjnnofXbPk76/gLZXYba9ACjs7SmSuuVo8K7sGINgj0+H6fMdSi7kl
         UtKMh4+mh+7r53pQhNXLneTqx4YoMPpp/zaMA59YWJY7Iolm0E1r7HWXx8CwtS0u5KFT
         YKI08wRcbiDCUy8e9XAHEQpTrQUfJESlvxXlRSCo9Uqr5Dr42BYWqJUIvSzR6jovi+hT
         fQ+w==
X-Gm-Message-State: AB4q+uFMqZZ9cG+Cw8ZrwN8uDc3MyqnskOo6kXWEeBpiAYy6jVHqgwAR
	fbgtnEO4icOi8TXVxxDClaQpFO41CzIrzWzJSBvPlUii6/UX2HoZnHvwiEBo0aq6MFwLkROkRQP
	F+RB6nl8=
X-Gm-Gg: AZFdTZdjdjQQ7BLlIHubI96e3d5vw5pDrsYM4pgvmCg6APOA3KrGkrTbqok8pt6Qjss
	pFaWOF1cpNhusbRIPRuxkcNLgz+xk3UxUo//bsWtzBPaVn8aFdXlXNZl6LROI0yGwRQ0WTWtptf
	YMRarD/rt8g5A7ujhhZfD0ZQmZ9RwapxYNNuvauKpV/sC7RHcCXmNorjzUu7Obgf6FcJiJEJzv0
	sjiExq6z6FLE1m1l4s9D2u0THIIg0QK0Jx6LxyZIKK+CgOOYfgsaaQoQG/oZWf8VJVaToka/sTI
	YQYKO9j18/1nmH2u6PDQnPs5iisezyU2NwOSvTfDVZ7LCQF44vQe1LrTWz7A178tFNh656vZ1DN
	uQ3hn1AfIiCCjbdb/KFZWxmQ0BG66ItDvtFptugMgWI3ruqzhsjxg8s4wpBsCYm4cBxDu1ri/ex
	CqL0egDH1mbqSTEhn0gx7HdSABJWgFXTvhrtmZUavXXxClLg34IcL7bPU682ZbBcuaNT3yKbLgO
	PrdYfv8QahBqZTFkVv4I0Ou+kptIz3xbic8SMGveMOKZUp7HRDe3BEXxZvVwdZWwpntDz4snPnb
	GfF0sQGL1oEuxQAa/+VefvkXRvBbRz69uP1iKbR2xU1kEXTp8lBtW7WxCmE+1FUZcsfF9HAJ5Ew
	DbT0006R32FqvZQK8mnmaI6EsSuLgNByCCe7Ibd1HicYDV0AY7mE1/6aAdkmv4n0s11lS1mU=
X-Received: by 2002:a05:600c:4ed1:b0:4bc:309e:7353 with SMTP id 5b1f17b1804b1-4bd9e0a5cddmr63234875e9.8.1797552285558;
        Thu, 17 Dec 2026 16:04:45 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm202231985e9.7.2026.12.17.16.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:04:45 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [OE-core][wrynose 00/74] Pull request (cover letter only)
Date: Fri, 18 Dec 2026 01:04:32 +0100
Message-ID: <cover.1797537807.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 00:04:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253243
Content-Type: text/plain; charset="utf-8"

Those are the patches from the last patch review:
https://lore.kernel.org/openembedded-core/cover.1797373627.git.yoann.congal@smile.fr/
Due to regressions risks, the last 4 cups CVE patches where removed[0]
* cups: Fix CVE-2026-61702
* cups: Fix CVE-2026-107888
* cups: Fix CVE-2026-107890
* cups: Fix CVE-2026-107886
[0]: https://lore.kernel.org/openembedded-core/DNM2D1FFO0MM.P0FJVHS6Z008@smile.fr/T/#u

Since these are the last cups patches of the series, I've checked that
cups still build and I don't think this removal is worth an a-full rerun.

Passed a-full on autobuilder (with the 4 removed cups patches included):
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5326
* qemux86-world failed with 16415 – AB-INT: github infrastructure issues
  retried https://autobuilder.yoctoproject.org/valkyrie/?#/builders/59/builds/5238
* qemuarm64-musl-ptest failed with 15814 – qemuarm64 musl ptest failures
  retried https://autobuilder.yoctoproject.org/valkyrie/?#/builders/109/builds/1759

The following changes since commit 1dc4b90903b014a610c753ce0cc65b343a17796b:

  python3-certifi: correct license to MPL-2.0 (2026-11-24 14:36:27 +0100)

are available in the Git repository at:

  https://git.openembedded.org/openembedded-core-contrib stable/wrynose-next
  https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-next

for you to fetch changes up to 005751ae88bc419529d88956863050e51c0d4336:

  libXi: upgrade 1.8.3 -> 1.8.4 (2026-12-16 10:38:25 +0100)

----------------------------------------------------------------

Abhishek Bachiphale (3):
  ffmpeg: fix CVE-2026-75143
  ffmpeg: fix CVE-2026-135736
  ffmpeg: fix CVE-2026-135743

Alex Kiernan (1):
  busybox: fix garbled ash tab completion

Ashishkumar Parmar (5):
  cups: Fix CVE-2026-55453
  cups: Fix CVE-2026-55467
  cups: Fix CVE-2026-55480
  python3-lxml: Fix CVE-2026-49825
  python3-pytest: Fix CVE-2025-71176

Ayoub Zaki (1):
  oeqa/selftest/devtool: handle existing patch directories in recipe
    tests

Benjamin Robin (Schneider Electric) (1):
  python3-sbom-cve-check: update to version 1.4.0

Changqing Li (1):
  libxi: upgrade 1.8.2 -> 1.8.3

Darsh Kelaiya (1):
  perl: fix CVE-2026-82560

Devansh Patel (7):
  qemu: fix CVE-2026-3195
  qemu: fix CVE-2026-3196
  qemu: fix CVE-2026-3842
  grub: fix CVE-2026-97876
  python3-mako: Ignore CVE-2026-102991
  vim: correct CVE_PRODUCT mapping
  vim-tiny: add CVE_PRODUCT mapping

Efe Can Icoz (1):
  multilib: make preferred_provider mirroring deterministic

Harish Sadineni (6):
  gcc: Fix for CVE-2026-125709
  gcc: Fix for CVE-2026-115456
  gcc: Fix for CVE-2026-114691
  toolchain-scripts: source target-specific environment setup scripts
  rust-cross-canadian: install target-specific env scripts and fix
    rustlib lookup
  oeqa/sdk/cases/rust.py: Expand test to verify cargo build builds for
    target

Hetvi Thakar (4):
  libical: fix CVE-2026-111269
  lrzsz: fix CVE-2026-105841
  lrzsz: fix CVE-2026-105840
  lrzsz: fix CVE-2026-105842

Hugo SIMELIERE (Schneider Electric) (1):
  efibootmgr: backport get_entry() fix to return entry once found

Jaipaul Cheernam (1):
  openssl: upgrade 3.5.9 -> 3.5.10

Josiah Metz (1):
  nasm: fix CVE-2025-8842

Mandar Kamble (3):
  u-boot: Fix CVE-2025-70290
  u-boot: Fix CVE-2025-70293
  u-boot: Fix CVE-2026-15390

Maxin John (1):
  insane: fix unimplemented-ptest error handling

Michael Halstead (1):
  yocto-uninative: Update to 5.2 for glibc 2.44

Niko Mauno (1):
  archiver: Fix diff mode for recipes without S

Omkar Patil (1):
  libXi: upgrade 1.8.3 -> 1.8.4

Otavio Salvador (3):
  yocto-check-layer: Add --run-tests to select the tests to run
  yocto-check-layer: Skip initial signatures unless test_signatures runs
  checklayer: Share each world signature dump between the tests needing
    it

Pascal Eberhard (1):
  spdx30_tasks: fix missing SPDX runtime dependencies

Peter Marko (18):
  zlib: patch CVE-2026-85091
  zip: patch CVE-2018-13410
  zip: patch CVE-2026-130335
  wpa-supplicant: set status for CVE-2026-137307
  m4: patch CVE-2026-107189
  glibc: stable 2.43 branch updates to c35a0335ca
  busybox: patch CVE-2026-136411
  inetutils: patch CVE-2026-95510
  gpgme: patch CVE-2026-129975
  zstd: patch CVE-2026-124851
  gnutls: patch CVE-2026-127039
  gnutls: patch CVE-2026-127040
  python3: upgrade 3.14.10 -> 3.14.11
  alsa-lib: patch CVE-2026-96674 and CVE-2026-96675
  python3: set status of CVE-2026-19672
  go: upgrade 1.26.10 -> 1.26.11
  xwayland: upgrade 24.1.13 -> 24.1.15
  xserver-xorg: upgrade 21.1.24 -> 21.1.26

Rasmus Villemoes (1):
  image-buildinfo.bbclass: add missing vardeps to buildinfo_target
    function

Richard Purdie (2):
  checklayer: Improve debug output
  oeqa/selftest/sstatetests: Work around the removal of i686 uninative

Sai Sireesha T (2):
  libsoup: fix CVE-2026-0719
  libarchive: set status for CVE-2026-4111

Vinicius Pedrosa (1):
  yocto-check-layer: don't skip entries when dropping invalid layers

Yoann Congal (1):
  pseudo: Upgrade 1.9.12+git -> 1.9.13

Yogita Urade (4):
  python3-git: fix CVE-2026-67326
  python3-git: fix CVE-2026-69097
  avahi: set status for CVE-2026-58406
  avahi: Fix CVE-2026-59987

 meta/classes-global/insane.bbclass            |   2 +-
 meta/classes-recipe/toolchain-scripts.bbclass |   5 +
 meta/classes/archiver.bbclass                 |   7 +-
 meta/classes/image-buildinfo.bbclass          |   2 +
 meta/classes/multilib_global.bbclass          |   4 +-
 meta/conf/distro/include/yocto-uninative.inc  |   9 +-
 meta/lib/oe/spdx30_tasks.py                   |  22 +-
 meta/lib/oeqa/sdk/cases/rust.py               |  37 +-
 meta/lib/oeqa/selftest/cases/devtool.py       |  65 +--
 meta/lib/oeqa/selftest/cases/sstatetests.py   |   3 +
 .../efibootmgr/0001-Update-efibootmgr.c.patch |  31 ++
 meta/recipes-bsp/efibootmgr/efibootmgr_18.bb  |   4 +-
 .../grub/files/CVE-2026-97876.patch           | 237 +++++++++++
 meta/recipes-bsp/grub/grub2.inc               |   1 +
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch | 106 +++++
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105841.patch | 267 +++++++++++++
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch |  57 +++
 meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb       |   3 +
 .../u-boot/files/CVE-2025-70290.patch         |  48 +++
 .../u-boot/files/CVE-2025-70293.patch         |  46 +++
 .../u-boot/files/CVE-2026-15390.patch         |  63 +++
 meta/recipes-bsp/u-boot/u-boot_2026.01.bb     |   3 +
 meta/recipes-connectivity/avahi/avahi_0.8.bb  |   3 +
 .../avahi/files/CVE-2026-59987_p1.patch       |  64 +++
 .../avahi/files/CVE-2026-59987_p2.patch       |  43 ++
 .../inetutils/inetutils/CVE-2026-95510.patch  |  40 ++
 .../inetutils/inetutils_2.7.bb                |   1 +
 ...ke-history-reporting-when-test-fails.patch |  13 +-
 ...1-Configure-do-not-tweak-mips-cflags.patch |   4 +-
 ...sysroot-and-debug-prefix-map-from-co.patch |   7 +-
 .../0001-extend-check_cwm-test-timeout.patch  |   4 +-
 .../{openssl_3.5.9.bb => openssl_3.5.10.bb}   |   2 +-
 .../wpa-supplicant/wpa-supplicant_2.11.bb     |   1 +
 ...printing-lines-during-tab-completion.patch |  37 ++
 ...needit-fix-left-over-print-to-stdout.patch |  33 ++
 .../busybox/busybox/CVE-2026-136411.patch     |  84 ++++
 meta/recipes-core/busybox/busybox_1.37.0.bb   |   3 +
 meta/recipes-core/glibc/glibc-version.inc     |   2 +-
 meta/recipes-core/glibc/glibc_2.43.bb         |   3 +-
 .../zlib/zlib/CVE-2026-85091.patch            |  31 ++
 meta/recipes-core/zlib/zlib_1.3.2.bb          |   1 +
 meta/recipes-devtools/gcc/gcc-15.3.inc        |   3 +
 .../gcc/gcc/0030-CVE-2026-115456.patch        | 145 +++++++
 .../gcc/gcc/0030-CVE-2026-125709.patch        | 378 ++++++++++++++++++
 .../gcc/gcc/0031-CVE-2026-114691.patch        | 295 ++++++++++++++
 .../go/{go-1.26.10.inc => go-1.26.11.inc}     |   2 +-
 ...1.26.10.bb => go-binary-native_1.26.11.bb} |   6 +-
 ....26.10.bb => go-cross-canadian_1.26.11.bb} |   0
 ...o-cross_1.26.10.bb => go-cross_1.26.11.bb} |   0
 ...ssdk_1.26.10.bb => go-crosssdk_1.26.11.bb} |   0
 ...ntime_1.26.10.bb => go-runtime_1.26.11.bb} |   0
 ...ent-based-hash-generation-less-pedan.patch |  12 +-
 ...d-go-make-GOROOT-precious-by-default.patch |   2 +-
 ...ut-build-specific-paths-from-linker-.patch |   4 +-
 ...OOT-for-func-ldShared-when-trimpath-.patch |   2 +-
 .../go/{go_1.26.10.bb => go_1.26.11.bb}       |   0
 meta/recipes-devtools/m4/m4-1.4.21.inc        |   1 +
 .../m4/m4/CVE-2026-107189.patch               |  82 ++++
 .../nasm/nasm/CVE-2025-8842.patch             |  43 ++
 meta/recipes-devtools/nasm/nasm_3.01.bb       |   1 +
 .../perl/files/CVE-2026-82560_p1.patch        | 147 +++++++
 .../perl/files/CVE-2026-82560_p2.patch        | 298 ++++++++++++++
 meta/recipes-devtools/perl/perl_5.42.3.bb     |   2 +
 .../pseudo/files/older-glibc-symbols.patch    |   4 +-
 meta/recipes-devtools/pseudo/pseudo_git.bb    |   4 +-
 .../python/python3-git/CVE-2026-67326.patch   | 107 +++++
 .../python/python3-git/CVE-2026-69097.patch   |  60 +++
 .../python/python3-git_3.1.43.bb              |   2 +
 .../python/python3-lxml/CVE-2026-49825.patch  |  42 ++
 .../python/python3-lxml_6.0.2.bb              |   3 +-
 .../python/python3-mako_1.3.12.bb             |   1 +
 .../python3-pytest/CVE-2025-71176.patch       | 127 ++++++
 .../python/python3-pytest_9.0.2.bb            |   2 +
 ...shebang-overflow-on-python-config.py.patch |   2 +-
 ...-qemu-wrapper-when-gathering-profile.patch |   2 +-
 ...sts-due-to-load-variability-on-YP-AB.patch |  10 +-
 ...kip-flaky-test_default_timeout-tests.patch |   4 +-
 ..._fileno-test-due-to-load-variability.patch |   2 +-
 ...ctive_children-skip-problematic-test.patch |   2 +-
 ...pes.test_find-skip-without-tools-sdk.patch |   2 +-
 ..._active_thread-skip-problematic-test.patch |   2 +-
 ...-test_unix_console.test_cursor_back_.patch |   2 +-
 ...t_readline-skip-limited-history-test.patch |   2 +-
 ...-test_shutdown-skip-problematic-test.patch |   4 +-
 ...kip-test_sysconfig.test_sysconfigdat.patch |   2 +-
 .../python/python3/makerace.patch             |   2 +-
 ...{python3_3.14.10.bb => python3_3.14.11.bb} |   4 +-
 meta/recipes-devtools/qemu/qemu.inc           |   4 +
 .../qemu/qemu/CVE-2026-3195_p1.patch          |  48 +++
 .../qemu/qemu/CVE-2026-3195_p2.patch          |  55 +++
 .../qemu/qemu/CVE-2026-3196.patch             |  96 +++++
 .../qemu/qemu/CVE-2026-3842.patch             |  87 ++++
 .../rust/rust-cross-canadian.inc              |   9 +-
 ...3.5.bb => python3-sbom-cve-check_1.4.0.bb} |   2 +-
 meta/recipes-extended/cups/cups.inc           |   3 +
 .../cups/cups/CVE-2026-55453.patch            |  45 +++
 .../cups/cups/CVE-2026-55467.patch            |  63 +++
 .../cups/cups/CVE-2026-55480.patch            |  32 ++
 .../libarchive/libarchive_3.8.7.bb            |   1 +
 .../zip/zip-3.0/CVE-2018-13410.patch          |  24 ++
 .../zip/zip-3.0/CVE-2026-130335.patch         | 235 +++++++++++
 meta/recipes-extended/zip/zip_3.0.bb          |   3 +-
 .../zstd/zstd/CVE-2026-124851.patch           |  98 +++++
 meta/recipes-extended/zstd/zstd_1.5.7.bb      |   5 +-
 .../{libxi_1.8.2.bb => libxi_1.8.4.bb}        |   2 +-
 ...org_21.1.24.bb => xserver-xorg_21.1.26.bb} |   2 +-
 ...wayland_24.1.13.bb => xwayland_24.1.15.bb} |   2 +-
 .../alsa/alsa-lib/CVE-2026-96674.patch        |  68 ++++
 .../alsa/alsa-lib/CVE-2026-96675.patch        |  45 +++
 .../alsa/alsa-lib_1.2.15.3.bb                 |   2 +
 .../ffmpeg/ffmpeg/CVE-2026-135736.patch       |  48 +++
 .../ffmpeg/ffmpeg/CVE-2026-135743.patch       |  52 +++
 .../ffmpeg/ffmpeg/CVE-2026-75143.patch        |  33 ++
 .../recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb |   3 +
 .../gnutls/gnutls/CVE-2026-127039.patch       |  65 +++
 .../gnutls/gnutls/CVE-2026-127040.patch       |  33 ++
 meta/recipes-support/gnutls/gnutls_3.8.12.bb  |   2 +
 .../gpgme/gpgme/CVE-2026-129975.patch         |  64 +++
 meta/recipes-support/gpgme/gpgme_2.0.1.bb     |   1 +
 .../libical/libical/CVE-2026-111269.patch     | 107 +++++
 .../recipes-support/libical/libical_3.0.20.bb |   1 +
 .../libsoup/libsoup/CVE-2026-0719.patch       | 191 +++++++++
 meta/recipes-support/libsoup/libsoup_3.6.6.bb |   1 +
 meta/recipes-support/vim/vim-tiny_9.2.bb      |   2 +
 meta/recipes-support/vim/vim_9.2.bb           |   2 +
 scripts/lib/checklayer/__init__.py            |  31 +-
 scripts/lib/checklayer/cases/bsp.py           |  15 +-
 scripts/lib/checklayer/cases/common.py        |  20 +-
 scripts/yocto-check-layer                     |  47 ++-
 129 files changed, 4701 insertions(+), 163 deletions(-)
 create mode 100644 meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
 create mode 100644 meta/recipes-bsp/grub/files/CVE-2026-97876.patch
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105841.patch
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2025-70290.patch
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2025-70293.patch
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2026-15390.patch
 create mode 100644 meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch
 create mode 100644 meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch
 create mode 100644 meta/recipes-connectivity/inetutils/inetutils/CVE-2026-95510.patch
 rename meta/recipes-connectivity/openssl/{openssl_3.5.9.bb => openssl_3.5.10.bb} (99%)
 create mode 100644 meta/recipes-core/busybox/busybox/0001-lineedit-fix-printing-lines-during-tab-completion.patch
 create mode 100644 meta/recipes-core/busybox/busybox/0002-lineedit-fix-left-over-print-to-stdout.patch
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-136411.patch
 create mode 100644 meta/recipes-core/zlib/zlib/CVE-2026-85091.patch
 create mode 100644 meta/recipes-devtools/gcc/gcc/0030-CVE-2026-115456.patch
 create mode 100644 meta/recipes-devtools/gcc/gcc/0030-CVE-2026-125709.patch
 create mode 100644 meta/recipes-devtools/gcc/gcc/0031-CVE-2026-114691.patch
 rename meta/recipes-devtools/go/{go-1.26.10.inc => go-1.26.11.inc} (90%)
 rename meta/recipes-devtools/go/{go-binary-native_1.26.10.bb => go-binary-native_1.26.11.bb} (80%)
 rename meta/recipes-devtools/go/{go-cross-canadian_1.26.10.bb => go-cross-canadian_1.26.11.bb} (100%)
 rename meta/recipes-devtools/go/{go-cross_1.26.10.bb => go-cross_1.26.11.bb} (100%)
 rename meta/recipes-devtools/go/{go-crosssdk_1.26.10.bb => go-crosssdk_1.26.11.bb} (100%)
 rename meta/recipes-devtools/go/{go-runtime_1.26.10.bb => go-runtime_1.26.11.bb} (100%)
 rename meta/recipes-devtools/go/{go_1.26.10.bb => go_1.26.11.bb} (100%)
 create mode 100644 meta/recipes-devtools/m4/m4/CVE-2026-107189.patch
 create mode 100644 meta/recipes-devtools/nasm/nasm/CVE-2025-8842.patch
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-67326.patch
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-69097.patch
 create mode 100644 meta/recipes-devtools/python/python3-lxml/CVE-2026-49825.patch
 create mode 100644 meta/recipes-devtools/python/python3-pytest/CVE-2025-71176.patch
 rename meta/recipes-devtools/python/{python3_3.14.10.bb => python3_3.14.11.bb} (99%)
 create mode 100644 meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p1.patch
 create mode 100644 meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p2.patch
 create mode 100644 meta/recipes-devtools/qemu/qemu/CVE-2026-3196.patch
 create mode 100644 meta/recipes-devtools/qemu/qemu/CVE-2026-3842.patch
 rename meta/recipes-devtools/sbom-cve-check/{python3-sbom-cve-check_1.3.5.bb => python3-sbom-cve-check_1.4.0.bb} (82%)
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-55453.patch
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-55467.patch
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-55480.patch
 create mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch
 create mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch
 create mode 100644 meta/recipes-extended/zstd/zstd/CVE-2026-124851.patch
 rename meta/recipes-graphics/xorg-lib/{libxi_1.8.2.bb => libxi_1.8.4.bb} (88%)
 rename meta/recipes-graphics/xorg-xserver/{xserver-xorg_21.1.24.bb => xserver-xorg_21.1.26.bb} (92%)
 rename meta/recipes-graphics/xwayland/{xwayland_24.1.13.bb => xwayland_24.1.15.bb} (96%)
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96675.patch
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-75143.patch
 create mode 100644 meta/recipes-support/gnutls/gnutls/CVE-2026-127039.patch
 create mode 100644 meta/recipes-support/gnutls/gnutls/CVE-2026-127040.patch
 create mode 100644 meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch
 create mode 100644 meta/recipes-support/libical/libical/CVE-2026-111269.patch
 create mode 100644 meta/recipes-support/libsoup/libsoup/CVE-2026-0719.patch

