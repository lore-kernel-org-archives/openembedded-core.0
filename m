Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8362.1796855559504781855
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=TJlSBLmK;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so186716f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855558; x=1797460358; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nItUg+DrmwsYs1nfsyoMKig9MkJoh4fC0pg0XJbBJI=;
        b=TJlSBLmKEGNYP2IEG5ez2X37cbsZVoSefWJsAY0qNrNG9jNtdEk40GA6MZMS+WVsjV
         0Gl+PBNrRKmMQ3Pi0lVTsCtJrGiyEC2CL6lJrZrrRFmpiDLFS7sW6dpjy5sVwsS3ontu
         /ZlxxNZ9A5wYn1u0mHI1+i25qN3nKZBS2o5fkEwgb7dmio6Vp6fLRhhu5gdQfYGXVDKw
         9VhoekSWaf48c2bdyKPvhQW2MkgpZDVgt50osn05GSnZQFSa4AGtpjYcNZ9x6ZzW+OmP
         J9JQnBDgF1dGYD5mVJWwOIeXceifq17LQabFlpE5ux/hcBAw2TlddyZHvrpNUXqawaKn
         aleg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855558; x=1797460358;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2nItUg+DrmwsYs1nfsyoMKig9MkJoh4fC0pg0XJbBJI=;
        b=lbmcHBYwVT1QHpjz4xLNvKNntL6YgvxU8D1aKk8Hd1y7XO02tKbfXFV3UwdM68HBiG
         gq8pVlHgKu+pDIfygAnIeOLh4sCJObJBsNtk7YcX4ol2JROyRuOF05wYYPzaFKbcY1NL
         VWsrT92FGOKT6WjBrvZNPCROPgsC4HAz1XK4+FUYVNBEmgiMTgc4GJwC9O2wqrQa1AQb
         TI28ZOfpiWJv17SxanEo7e4CEER5jXLTajNBB+AFCAmpweNLxg/vxWysArFS27/R+zvI
         IWafpZ3s4EoE/4J7P07C0ylNqc6f/ptFKj8LAFj+idADhsTGheH8YbYekXA7uF7PwP74
         OPpg==
X-Gm-Message-State: APuU4Z+AjYam5K6pKa4229QWbWjSuWSQ76bDNRMCOW0dyOGeE59cLDvY
	WJsKY68MMMMVyZPKRO1Si8ApeZP8XXAojN5otifELqKCZNYs0eREDznJcfsiwP3Um1YUKtD/V+Q
	Jbj9mavE=
X-Gm-Gg: AZFdTZfH+F8+leGEytWNLrAnT/o9Cci/zWFEEob1RFjD3U4mewdfKxhYZMpSMTammXC
	qh82Ec75NoTHdy+KtUuN6v6At/TAqHxl44Hsk2XCPgIAeI3V6IKrgLnI2zP5vUVw3UhsoeIyxaY
	LabWrYMvMtfwkFLLSxWEHuTW2j1INHiN/OdCVaMRLHIpBjx1seAYoCJIwmFGBdJM4ME1oJ9eW1F
	oZ1uB/eqoHjjG+LDFQawkAmX5AdDIGaCVvyGoHG6YdC1jvgtwUf9w47eENWvUn+2lCzPk9pWDA/
	S/g94DImdY1xjh/PwBC6E4w9W74Kxxqd7pu/oBYYAcnUZ/QkPisyhunAvAPybCGHP49OnXw128T
	2QYccXKoIdScwRfG4PjEuiC5NcJE9WD4tKxynH8IjCPTiLMvR9KhidqwG9CtYl7TnFClEJPQEQN
	y39Sow0AyC7mp9YXrHyyezm9SyW+C0Yt4RCLVC/X1ynUKGX58lpPxGXJEogcfXR+Nmgqf9gPw+f
	6wIE8YyGcrfZ6+PjiGNOyyOou+swAxTwlTOjOSC4bUlMw4t1j6MB14/PtJ7gohXxmkMMMPRzHsl
	/GW9BwR9HJ6AENN6mG/we6l0AwmkoNbmOfuBoBc6UFXL/B2CNyFj+QkTURPiJL/i2+aXPoUfbZm
	4HqZwINSC5+5Aw5A5pzO4ZSXO71Xp
X-Received: by 2002:a05:600c:c0d6:b0:4bc:78e:3a81 with SMTP id 5b1f17b1804b1-4bc19d5a37emr12819295e9.3.1796855557339;
        Wed, 09 Dec 2026 14:32:37 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.36
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:37 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 00/76] Patch review
Date: Wed,  9 Dec 2026 23:31:01 +0100
Message-ID: <cover.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252407
Content-Type: text/plain; charset="utf-8"

Please review this set of changes for blacksail and have comments back by
end of day Friday, December 11.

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

  https://git.openembedded.org/openembedded-core-contrib stable/blacksail-review
  https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/blacksail-review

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

