Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.43384.1797112152601943916
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 13:49:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=iL/F3VUm;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so18048415e9.2
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 13:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797112151; x=1797716951; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XmLkqjU6XcNc96MFkl6tr55aHOTOPPQ+fD+d0vXxXeU=;
        b=iL/F3VUmRPSA6nhUs4sOhbsFSlwzimYFql9XHO07NKq/aPm0LpJKJo2tNyXL/3u4v9
         29+Lgz7Oh0LqEr9AGviBcUTU1ohSa5tl/N6DEfQ1qv+juXn6jGFXAhgyBNlOXpk+DMPX
         9Xms/mrs5MP0F1KcToXRotTIzhUQc3WARYcr9UqJ2szVPvC3hd4GKNwYsHamOkoCK+Xs
         YGRkLLucQsHmITmhpwxpWnM6td8CUzaGEmmPOv5rQ++LMDlkFuBV9mANostonHluMrQb
         FDq+mYeqDGHPa/ZaaoBCROss0WU8oUPFbjCspFv8cUymuW0erC6T/OjDbRLGuJnVdhaf
         5JeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112151; x=1797716951;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XmLkqjU6XcNc96MFkl6tr55aHOTOPPQ+fD+d0vXxXeU=;
        b=iqMXN9nIhWcsQjR0CKclkRH5bYbB7V9hww4whgIRjykUJ6lMcEGtCBCfuAiLa0NeP8
         ITJJQQBlFDPw8+OetzGBbSpGuTzWepUbAnW676FnqJsnLQtzI/gl0XagYZUaGuilPbIj
         Lqd1cvKeszC0dDGLq+wzR+oB8SNNSugKa/KsUP91x7u+zvj2HW2XQukmvANoBJfgijSq
         cOLsrUoRQeUQHC+mZpGsRNZFi0MAUQwMDn2SiNGDXJnNQ+K2GH+Jd7UPVTc4R8DBfUc5
         qZc8q3MAft7tYbAY6JU0psyYE1cm3k2Au08M8BcYQbDfz9NshKTgmCeSTumEH/T6E7Hr
         4ydg==
X-Gm-Message-State: APuU4Z9r4DkkXB1cLM9BrZvTtAsIGSyUMgKTlX8ZDCqni8orbb8U6tIT
	x1r9x9lzFGXNI+YGuzDvppBL/8ttYrn1iaaK75JspZcs8D8Olhf04MS+xx7/DFrdv9zM/mbhkXb
	98PAa6nQ=
X-Gm-Gg: AZFdTZeb8aQKHW+aBU5KoWp785LvR3ApsWRilj20b5jkCh0W/COhFAT19ODQ3Q+qylQ
	tv4AUfJmqsc5X+Ik+ecFQpfWJSKezOJ3AOKJCs9WpLBzRoNi7uSqwbYPUjW90Lk2JxZPx7pBAZ1
	+GeNPG9Zd+wVZTjT+ZolLQDaCfOmxHU95W3HeqQE5Qc3vjYMBEw0hUl637KLDOwKkcTEBcRENu6
	fw5qrw4ej/diLMU3LKDo5qxOzJe4K9uMe4liddli7v2pRgLCDXulRgOCtug7+3npjLcrDq3J3no
	Cwujfuh63jaDwXPHpJkkopHc58aVv3nHp/XT0yjOgVpmwQvz+BGkRfIKDlrGaxLhWmt4oCQmxVn
	+nozu6gh0KTHC+ktiM2y0tCBI8SBs1JOILBrgufV3PUdpRUoqKHvrLxCYB+i8UA9YRiFadasixV
	rz9tIM4/BJsPniJ8fPA2GISm3i5fYq7w2gNhycGOxClVQaYstfIrSrJVHtaq0LLMPwWEpPg+k44
	lWv7FlXX5YWURQSL1C274YBvY6QR0PiJj9xpVE+Q5Fmjaw6PmQzaOPfGIcQ/IHBFVX8CJZwFBRe
	kE6kiDLYsOxt02vNKc3z/ipZkAS7m6lvEIonCRhMb4U9UnGC3zx/X1e50PjlsFVvQsibPv08ffn
	Ee82DhdkJJ2o8BG7AHaCHz1idzlXPBbioYJ0iwqEPcmJNvZn2tw==
X-Received: by 2002:a05:600c:b8d:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc36816e5emr38544895e9.4.1797112150885;
        Sat, 12 Dec 2026 13:49:10 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2fea6762sm95050225e9.11.2026.12.12.13.49.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:49:10 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [OE-core][blacksail 00/76] Pull request (cover letter only)
Date: Sat, 12 Dec 2026 22:48:45 +0100
Message-ID: <cover.1797111997.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 21:49:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252703
Content-Type: text/plain; charset="utf-8"

Those are the patches from the last patch review:
https://lore.kernel.org/all/cover.1796836614.git.yoann.congal@smile.fr/

Highlighted patches for extra attention: Backported fixes for
yocto-check-layer:
* yocto-check-layer: don't skip entries when dropping invalid layers
* yocto-check-layer: Add --run-tests to select the tests to run
* yocto-check-layer: Skip initial signatures unless test_signatures runs
* checklayer: Share each world signature dump between the tests needing it
See: https://lore.kernel.org/all/20261124171356.951415-1-jose.quaresma@oss.qualcomm.com/

Passed a-full on autobuilder:
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5291

The following changes since commit 28fa337f9075c8f991441e713cbf5a56d66737af:

  python3-certifi: correct license to MPL-2.0 (2026-11-24 14:29:24 +0100)

are available in the Git repository at:

  https://git.openembedded.org/openembedded-core-contrib stable/blacksail-next
  https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/blacksail-next

for you to fetch changes up to 0233fe4d405efeef80f8559bafd0c1f2a3b77010:

  oeqa/sdk/cases/rust.py: Expand test to verify cargo build builds for target (2026-12-09 16:45:21 +0100)

----------------------------------------------------------------

Abhishek Bachiphale (2):
  ffmpeg: Fix CVE-2026-135736
  ffmpeg: Fix CVE-2026-135743

Alex Kiernan (1):
  image_types: keep the rootfs mtimes in ext2/3/4 images

Alexander Kanavin (1):
  acl: restore ptest

Ankur Tyagi (2):
  python3-pytz: upgrade 2026.4 -> 2026.6
  apt: upgrade 3.0.3 -> 3.0.4

Antonin Godard (1):
  python3-sphinx: update 9.1.0 -> 9.1.1

Ayoub Zaki (1):
  oeqa/selftest/devtool: handle existing patch directories in recipe
    tests

Benjamin Robin (Schneider Electric) (1):
  python3-sbom-cve-check: update to version 1.4.0

Darsh Kelaiya (4):
  perl: fix CVE-2026-82560
  expat: fix CVE-2026-113351
  expat: fix CVE-2026-115506
  expat: fix CVE-2026-124317

Deepak Rathore (1):
  ruby: upgrade 4.0.7 -> 4.0.9

Devansh Patel (2):
  grub: fix CVE-2026-97876
  ovmf: Fix CVE-2026-111497

Harish Sadineni (7):
  gcc: Fix for CVE-2026-125709
  gcc: Fix for CVE-2026-115456
  gcc: Fix for CVE-2026-114691
  gcc: Fix for CVE-2026-115455
  toolchain-scripts: source target-specific environment setup scripts
  rust-cross-canadian: install target-specific env scripts and fix
    rustlib lookup
  oeqa/sdk/cases/rust.py: Expand test to verify cargo build builds for
    target

Hetvi Thakar (3):
  lrzsz: fix CVE-2026-105841
  lrzsz: fix CVE-2026-105840
  lrzsz: fix CVE-2026-105842

Hugo SIMELIERE (Schneider Electric) (1):
  efibootmgr: backport get_entry() fix to return entry once found

Jaipaul Cheernam (7):
  libx11: upgrade 1.8.13 -> 1.8.14
  libxrender: Upgrade 0.9.12 -> 0.9.13
  libxtst: Upgrade 1.2.5 -> 1.2.6
  python3-pyasn1: upgrade 0.6.4 -> 0.6.5
  binutils: Patch CVE-2026-91781
  binutils: Patch for CVE-2026-90828
  binutils: Patch for CVE-2026-91782

João Marcos Costa (Schneider Electric) (5):
  expat: fix CVE-2026-118370
  expat: fix CVE-2026-117610
  curl: fix CVE-2026-92386
  curl: fix CVE-2026-92391
  curl: fix CVE-2026-94266

Niko Mauno (1):
  archiver: Fix diff mode for recipes without S

Omkar Patil (1):
  libXi: upgrade 1.8.3 -> 1.8.4

Otavio Salvador (3):
  yocto-check-layer: Add --run-tests to select the tests to run
  yocto-check-layer: Skip initial signatures unless test_signatures runs
  checklayer: Share each world signature dump between the tests needing
    it

Peter Marko (23):
  go: upgrade 1.27.3 -> 1.27.4
  xwayland: upgrade 24.1.13 -> 24.1.15
  xserver-xorg: upgrade 21.1.24 -> 21.1.26
  avahi: set status of 10 pre-rc5 CVEs
  graphene: set status for CVE-2026-17025
  zlib: patch CVE-2026-85091
  python3: set status of CVE-2026-19672
  gstreamer1.0*: upgrade 1.28.7 -> 1.28.9
  gstreamer1.0: set status for CVE-2026-111183
  zip: patch CVE-2018-13410
  zip: patch CVE-2026-130335
  zstd: patch CVE-2026-124851
  gnutls: patch CVE-2026-127039
  gnutls: patch CVE-2026-127040
  gnutls: patch CVE-2026-127231
  openssl: upgrade 4.0.3 -> 4.0.4
  m4: patch CVE-2026-107189
  glibc: stable 2.44 branch updates to a19add984c
  busybox: patch CVE-2026-136411
  inetutils: patch CVE-2026-95510
  gpgme: patch CVE-2026-129975
  wpa-supplicant: set status for CVE-2026-137307
  python3: upgrade 3.14.10 -> 3.14.11

Prasanth R (1):
  alsa-lib: patch CVE-2026-96674 and CVE-2026-96675

Rasmus Villemoes (1):
  image-buildinfo.bbclass: add missing vardeps to buildinfo_target
    function

Sai Sireesha T (2):
  libarchive: set status for CVE-2026-4111
  libsoup: fix CVE-2026-0719

Stefano Tondo (3):
  spdx30: Make source download enrichment part of the task signature
  spdx30: Enrich gitsm source downloads like git ones
  oeqa/selftest: Add tests for source download enrichment

Vinicius Pedrosa (1):
  yocto-check-layer: don't skip entries when dropping invalid layers

Yoann Congal (1):
  pseudo: Upgrade 1.9.12+git -> 1.9.13

 meta/classes-recipe/image_types.bbclass       |   6 +
 meta/classes-recipe/toolchain-scripts.bbclass |   5 +
 meta/classes/archiver.bbclass                 |   7 +-
 meta/classes/image-buildinfo.bbclass          |   2 +
 meta/lib/oe/spdx30_tasks.py                   |  10 +-
 meta/lib/oeqa/sdk/cases/rust.py               |  37 +-
 meta/lib/oeqa/selftest/cases/devtool.py       |  65 +-
 meta/lib/oeqa/selftest/cases/spdx.py          |  47 +
 .../efibootmgr/0001-Update-efibootmgr.c.patch |  31 +
 meta/recipes-bsp/efibootmgr/efibootmgr_18.bb  |   4 +-
 .../grub/files/CVE-2026-97876.patch           | 237 +++++
 meta/recipes-bsp/grub/grub2.inc               |   1 +
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch | 105 +++
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105841.patch | 266 ++++++
 .../lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch |  56 ++
 meta/recipes-bsp/lrzsz/lrzsz_0.12.20.bb       |   3 +
 meta/recipes-connectivity/avahi/avahi_0.9.bb  |   6 +
 .../inetutils/inetutils/CVE-2026-95510.patch  |  40 +
 .../inetutils/inetutils_2.8.bb                |   1 +
 .../{openssl_4.0.3.bb => openssl_4.0.4.bb}    |   2 +-
 .../wpa-supplicant/wpa-supplicant_2.12.bb     |   1 +
 .../busybox/busybox/CVE-2026-136411.patch     |  84 ++
 meta/recipes-core/busybox/busybox_1.38.0.bb   |   1 +
 .../expat/expat/CVE-2026-113351_p1.patch      |  40 +
 .../expat/expat/CVE-2026-113351_p2.patch      |  64 ++
 .../expat/expat/CVE-2026-113351_p3.patch      |  77 ++
 .../expat/expat/CVE-2026-113351_p4.patch      |  94 ++
 .../expat/expat/CVE-2026-113351_p5.patch      |  71 ++
 .../expat/CVE-2026-115506-dependent_p1.patch  | 296 +++++++
 .../expat/CVE-2026-115506-dependent_p2.patch  |  63 ++
 .../expat/CVE-2026-115506-dependent_p3.patch  |  97 ++
 .../expat/CVE-2026-115506-dependent_p4.patch  | 240 +++++
 .../expat/expat/CVE-2026-115506_p1.patch      | 815 +++++++++++++++++
 .../expat/expat/CVE-2026-115506_p2.patch      | 255 ++++++
 .../expat/expat/CVE-2026-115506_p3.patch      | 833 ++++++++++++++++++
 .../expat/expat/CVE-2026-117610.patch         |  30 +
 .../expat/expat/CVE-2026-118370-01.patch      |  58 ++
 .../expat/expat/CVE-2026-118370-02.patch      |  29 +
 .../expat/expat/CVE-2026-124317_p1.patch      |  56 ++
 .../expat/expat/CVE-2026-124317_p2.patch      | 108 +++
 meta/recipes-core/expat/expat_2.8.5.bb        |  17 +
 meta/recipes-core/glibc/glibc-version.inc     |   2 +-
 meta/recipes-core/glibc/glibc_2.44.bb         |   3 +-
 .../ovmf/ovmf/CVE-2026-111497_p1.patch        | 239 +++++
 .../ovmf/ovmf/CVE-2026-111497_p2.patch        | 239 +++++
 meta/recipes-core/ovmf/ovmf_git.bb            |   2 +
 .../zlib/zlib/CVE-2026-85091.patch            |  31 +
 meta/recipes-core/zlib/zlib_1.3.2.bb          |   1 +
 .../apt/{apt_3.0.3.bb => apt_3.0.4.bb}        |   2 +-
 .../binutils/binutils-2.47.inc                |   7 +
 .../binutils/binutils/CVE-2026-90828.patch    |  29 +
 .../binutils/binutils/CVE-2026-91781.patch    |  36 +
 .../binutils/binutils/CVE-2026-91782-1.patch  |  80 ++
 .../binutils/binutils/CVE-2026-91782-2.patch  | 424 +++++++++
 .../binutils/binutils/CVE-2026-91782-3.patch  | 130 +++
 .../binutils/binutils/CVE-2026-91782-4.patch  |  50 ++
 .../binutils/binutils/CVE-2026-91782-5.patch  |  65 ++
 meta/recipes-devtools/gcc/gcc-16.2.inc        |   4 +
 .../gcc/gcc/0027-CVE-2026-115456.patch        | 146 +++
 .../gcc/gcc/0027-CVE-2026-125709.patch        | 378 ++++++++
 .../gcc/gcc/0028-CVE-2026-114691.patch        | 296 +++++++
 .../gcc/gcc/0029-CVE-2026-115455.patch        | 147 ++++
 .../go/{go-1.27.3.inc => go-1.27.4.inc}       |   2 +-
 ...e_1.27.3.bb => go-binary-native_1.27.4.bb} |   6 +-
 ..._1.27.3.bb => go-cross-canadian_1.27.4.bb} |   0
 ...{go-cross_1.27.3.bb => go-cross_1.27.4.bb} |   0
 ...osssdk_1.27.3.bb => go-crosssdk_1.27.4.bb} |   0
 ...runtime_1.27.3.bb => go-runtime_1.27.4.bb} |   0
 ...ent-based-hash-generation-less-pedan.patch |  12 +-
 ...d-go-make-GOROOT-precious-by-default.patch |   2 +-
 ...ut-build-specific-paths-from-linker-.patch |   4 +-
 ...OOT-for-func-ldShared-when-trimpath-.patch |   2 +-
 .../go/{go_1.27.3.bb => go_1.27.4.bb}         |   0
 meta/recipes-devtools/m4/m4-1.4.21.inc        |   1 +
 .../m4/m4/CVE-2026-107189.patch               |  82 ++
 .../perl/files/CVE-2026-82560_p1.patch        | 147 ++++
 .../perl/files/CVE-2026-82560_p2.patch        | 298 +++++++
 meta/recipes-devtools/perl/perl_5.44.0.bb     |   2 +
 .../pseudo/files/older-glibc-symbols.patch    |   4 +-
 meta/recipes-devtools/pseudo/pseudo_git.bb    |   4 +-
 ...yasn1_0.6.4.bb => python3-pyasn1_0.6.5.bb} |   2 +-
 ...-pytz_2026.4.bb => python3-pytz_2026.6.bb} |   2 +-
 ...phinx_9.1.0.bb => python3-sphinx_9.1.1.bb} |   4 +-
 ...shebang-overflow-on-python-config.py.patch |   2 +-
 ...-qemu-wrapper-when-gathering-profile.patch |   2 +-
 ...146207-Add-support-for-OpenSSL-4.0.0.patch |  12 +-
 ...Update-_ssl._SSLSocket-for-OpenSSL-4.patch |  14 +-
 ...utdown-test-in-test_ssl.test_got_eof.patch |   2 +-
 .../python/python3/makerace.patch             |   2 +-
 ...{python3_3.14.10.bb => python3_3.14.11.bb} |   4 +-
 ...-race-condition-when-cross-compiling.patch |   2 +-
 ...save-the-original-name-and-timestamp.patch |   2 +-
 ...x-cross-compilation-of-external-gems.patch |   2 +-
 ...ine-REG_S1-and-REG_S2-for-musl-riscv.patch |   2 +-
 ...Obey-LDFLAGS-for-the-link-of-libruby.patch |   2 +-
 ...doc-build-reproducible-documentation.patch |   2 +-
 ...-list-of-object-files-in-generated-M.patch |   2 +-
 ...eproducible-change-fixing-784225-too.patch |   2 +-
 .../0006-Make-gemspecs-reproducible.patch     |   2 +-
 ..._rm_r_no_permissions-test-under-root.patch |   2 +-
 .../ruby/{ruby_4.0.7.bb => ruby_4.0.9.bb}     |   2 +-
 .../rust/rust-cross-canadian.inc              |   9 +-
 ...3.5.bb => python3-sbom-cve-check_1.4.0.bb} |   2 +-
 .../libarchive/libarchive_3.8.9.bb            |   1 +
 .../zip/zip-3.0/CVE-2018-13410.patch          |  24 +
 .../zip/zip-3.0/CVE-2026-130335.patch         | 235 +++++
 meta/recipes-extended/zip/zip_3.0.bb          |   3 +-
 .../zstd/zstd/CVE-2026-124851.patch           |  98 +++
 meta/recipes-extended/zstd/zstd_1.5.7.bb      |   1 +
 .../graphene/graphene_1.10.8.bb               |   1 +
 .../xorg-lib/libx11/disable_tests.patch       |   2 +-
 .../{libx11_1.8.13.bb => libx11_1.8.14.bb}    |   2 +-
 .../{libxi_1.8.3.bb => libxi_1.8.4.bb}        |   2 +-
 ...xrender_0.9.12.bb => libxrender_0.9.13.bb} |   2 +-
 .../{libxtst_1.2.5.bb => libxtst_1.2.6.bb}    |   2 +-
 ...org_21.1.24.bb => xserver-xorg_21.1.26.bb} |   2 +-
 ...wayland_24.1.13.bb => xwayland_24.1.15.bb} |   2 +-
 .../alsa/alsa-lib/CVE-2026-96674.patch        |  68 ++
 .../alsa/alsa-lib/CVE-2026-96675.patch        |  45 +
 .../alsa/alsa-lib_1.2.16.1.bb                 |   2 +
 .../ffmpeg/ffmpeg/CVE-2026-135736.patch       |  48 +
 .../ffmpeg/ffmpeg/CVE-2026-135743.patch       |  52 ++
 .../recipes-multimedia/ffmpeg/ffmpeg_9.0.2.bb |   2 +
 ...ct-has-a-different-signature-on-musl.patch |   2 +-
 ...tools_1.28.7.bb => gst-devtools_1.28.9.bb} |   2 +-
 ...001-Make-player-examples-installable.patch |   6 +-
 ...show-player-warnings-in-a-dialog-box.patch |   4 +-
 ...mples_1.28.7.bb => gst-examples_1.28.9.bb} |   2 +-
 ...1.28.7.bb => gstreamer1.0-libav_1.28.9.bb} |   2 +-
 ...ialized-warnings-when-compiling-with.patch |   6 +-
 ...-avoid-including-sys-poll.h-directly.patch |   4 +-
 ...issing-opencv-data-dir-in-yocto-buil.patch |   4 +-
 ...added-buffers-in-wl_shm-buffer-creat.patch |  12 +-
 ....bb => gstreamer1.0-plugins-bad_1.28.9.bb} |   2 +-
 ...et-caps-from-src-pad-when-query-caps.patch |   4 +-
 ...parse-enhance-SSA-text-lines-parsing.patch |   4 +-
 ...iv-fb-Make-sure-config.h-is-included.patch |   4 +-
 ...bb => gstreamer1.0-plugins-base_1.28.9.bb} |   2 +-
 ...bb => gstreamer1.0-plugins-good_1.28.9.bb} |   2 +-
 ...bb => gstreamer1.0-plugins-ugly_1.28.9.bb} |   2 +-
 ....28.7.bb => gstreamer1.0-python_1.28.9.bb} |   2 +-
 ....bb => gstreamer1.0-rtsp-server_1.28.9.bb} |   2 +-
 ...spect-the-idententaion-used-in-meson.patch |   2 +-
 ...ts-add-support-for-install-the-tests.patch |   4 +-
 ...s-use-a-dictionaries-for-environment.patch |   2 +-
 ...er-script-to-run-the-installed_tests.patch |   2 +-
 ...er1.0_1.28.7.bb => gstreamer1.0_1.28.9.bb} |   3 +-
 meta/recipes-support/attr/acl/run-ptest       |   2 +-
 meta/recipes-support/attr/acl_2.4.0.bb        |   6 +-
 .../curl/curl/CVE-2026-92386.patch            |  33 +
 .../curl/curl/CVE-2026-92391.patch            | 200 +++++
 .../curl/curl/CVE-2026-94266.patch            | 220 +++++
 meta/recipes-support/curl/curl_8.22.0.bb      |   3 +
 .../gnutls/gnutls/CVE-2026-127039.patch       |  65 ++
 .../gnutls/gnutls/CVE-2026-127040.patch       |  33 +
 .../gnutls/gnutls/CVE-2026-127231.patch       |  57 ++
 meta/recipes-support/gnutls/gnutls_3.8.13.bb  |   3 +
 .../gpgme/gpgme/CVE-2026-129975.patch         |  64 ++
 meta/recipes-support/gpgme/gpgme_2.1.2.bb     |   1 +
 .../libsoup/libsoup/CVE-2026-0719.patch       | 191 ++++
 meta/recipes-support/libsoup/libsoup_3.6.6.bb |   1 +
 scripts/lib/checklayer/__init__.py            |  28 +-
 scripts/lib/checklayer/cases/bsp.py           |  15 +-
 scripts/lib/checklayer/cases/common.py        |  20 +-
 scripts/yocto-check-layer                     |  47 +-
 165 files changed, 8686 insertions(+), 194 deletions(-)
 create mode 100644 meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
 create mode 100644 meta/recipes-bsp/grub/files/CVE-2026-97876.patch
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105840.patch
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105841.patch
 create mode 100644 meta/recipes-bsp/lrzsz/lrzsz-0.12.20/CVE-2026-105842.patch
 create mode 100644 meta/recipes-connectivity/inetutils/inetutils/CVE-2026-95510.patch
 rename meta/recipes-connectivity/openssl/{openssl_4.0.3.bb => openssl_4.0.4.bb} (99%)
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-136411.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p1.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p2.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p3.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p4.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p5.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-dependent_p1.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-dependent_p2.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-dependent_p3.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506-dependent_p4.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506_p1.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506_p2.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-115506_p3.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-117610.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-118370-01.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-118370-02.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-124317_p1.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-124317_p2.patch
 create mode 100644 meta/recipes-core/ovmf/ovmf/CVE-2026-111497_p1.patch
 create mode 100644 meta/recipes-core/ovmf/ovmf/CVE-2026-111497_p2.patch
 create mode 100644 meta/recipes-core/zlib/zlib/CVE-2026-85091.patch
 rename meta/recipes-devtools/apt/{apt_3.0.3.bb => apt_3.0.4.bb} (98%)
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-1.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-2.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-3.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-4.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-5.patch
 create mode 100644 meta/recipes-devtools/gcc/gcc/0027-CVE-2026-115456.patch
 create mode 100644 meta/recipes-devtools/gcc/gcc/0027-CVE-2026-125709.patch
 create mode 100644 meta/recipes-devtools/gcc/gcc/0028-CVE-2026-114691.patch
 create mode 100644 meta/recipes-devtools/gcc/gcc/0029-CVE-2026-115455.patch
 rename meta/recipes-devtools/go/{go-1.27.3.inc => go-1.27.4.inc} (91%)
 rename meta/recipes-devtools/go/{go-binary-native_1.27.3.bb => go-binary-native_1.27.4.bb} (80%)
 rename meta/recipes-devtools/go/{go-cross-canadian_1.27.3.bb => go-cross-canadian_1.27.4.bb} (100%)
 rename meta/recipes-devtools/go/{go-cross_1.27.3.bb => go-cross_1.27.4.bb} (100%)
 rename meta/recipes-devtools/go/{go-crosssdk_1.27.3.bb => go-crosssdk_1.27.4.bb} (100%)
 rename meta/recipes-devtools/go/{go-runtime_1.27.3.bb => go-runtime_1.27.4.bb} (100%)
 rename meta/recipes-devtools/go/{go_1.27.3.bb => go_1.27.4.bb} (100%)
 create mode 100644 meta/recipes-devtools/m4/m4/CVE-2026-107189.patch
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p1.patch
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-82560_p2.patch
 rename meta/recipes-devtools/python/{python3-pyasn1_0.6.4.bb => python3-pyasn1_0.6.5.bb} (83%)
 rename meta/recipes-devtools/python/{python3-pytz_2026.4.bb => python3-pytz_2026.6.bb} (86%)
 rename meta/recipes-devtools/python/{python3-sphinx_9.1.0.bb => python3-sphinx_9.1.1.bb} (85%)
 rename meta/recipes-devtools/python/{python3_3.14.10.bb => python3_3.14.11.bb} (99%)
 rename meta/recipes-devtools/ruby/{ruby_4.0.7.bb => ruby_4.0.9.bb} (98%)
 rename meta/recipes-devtools/sbom-cve-check/{python3-sbom-cve-check_1.3.5.bb => python3-sbom-cve-check_1.4.0.bb} (82%)
 create mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2018-13410.patch
 create mode 100644 meta/recipes-extended/zip/zip-3.0/CVE-2026-130335.patch
 create mode 100644 meta/recipes-extended/zstd/zstd/CVE-2026-124851.patch
 rename meta/recipes-graphics/xorg-lib/{libx11_1.8.13.bb => libx11_1.8.14.bb} (92%)
 rename meta/recipes-graphics/xorg-lib/{libxi_1.8.3.bb => libxi_1.8.4.bb} (88%)
 rename meta/recipes-graphics/xorg-lib/{libxrender_0.9.12.bb => libxrender_0.9.13.bb} (87%)
 rename meta/recipes-graphics/xorg-lib/{libxtst_1.2.5.bb => libxtst_1.2.6.bb} (86%)
 rename meta/recipes-graphics/xorg-xserver/{xserver-xorg_21.1.24.bb => xserver-xorg_21.1.26.bb} (92%)
 rename meta/recipes-graphics/xwayland/{xwayland_24.1.13.bb => xwayland_24.1.15.bb} (96%)
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96675.patch
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736.patch
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743.patch
 rename meta/recipes-multimedia/gstreamer/{gst-devtools_1.28.7.bb => gst-devtools_1.28.9.bb} (95%)
 rename meta/recipes-multimedia/gstreamer/{gst-examples_1.28.7.bb => gst-examples_1.28.9.bb} (97%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-libav_1.28.7.bb => gstreamer1.0-libav_1.28.9.bb} (91%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-plugins-bad_1.28.7.bb => gstreamer1.0-plugins-bad_1.28.9.bb} (99%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-plugins-base_1.28.7.bb => gstreamer1.0-plugins-base_1.28.9.bb} (98%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-plugins-good_1.28.7.bb => gstreamer1.0-plugins-good_1.28.9.bb} (97%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-plugins-ugly_1.28.7.bb => gstreamer1.0-plugins-ugly_1.28.9.bb} (94%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-python_1.28.7.bb => gstreamer1.0-python_1.28.9.bb} (91%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-rtsp-server_1.28.7.bb => gstreamer1.0-rtsp-server_1.28.9.bb} (90%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0_1.28.7.bb => gstreamer1.0_1.28.9.bb} (95%)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92386.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92391.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-94266.patch
 create mode 100644 meta/recipes-support/gnutls/gnutls/CVE-2026-127039.patch
 create mode 100644 meta/recipes-support/gnutls/gnutls/CVE-2026-127040.patch
 create mode 100644 meta/recipes-support/gnutls/gnutls/CVE-2026-127231.patch
 create mode 100644 meta/recipes-support/gpgme/gpgme/CVE-2026-129975.patch
 create mode 100644 meta/recipes-support/libsoup/libsoup/CVE-2026-0719.patch

