Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5640.1798009638140345499
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:07:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=JmML2bnN;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efce145bdbso874703f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 23:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798009636; x=1798614436; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHBlRLO2jVsNKZSI7427UP8A0BiNs1pvfYAwKdencjY=;
        b=JmML2bnNrOK9uPC5KmAeZ3wL+5WNAqvE8OLvKXKhia4r+1MU9aDzSFcXInatDUlSck
         eoDCFjeNWwBYjQ5knmVVPjX5dofz04P1FOyhirtKn8X+zUIkXeof295k92LXLYGyokqp
         cnhuMYo464L2naEpzctW2iFldGHhEst87WFD0eJ9xH4/X63iXOpaX8TChdQQYqFvnbLK
         +ZbEJNrZeeKYJndUx+4wKCtx917pKZnF12rzvkBxuniMjrkZQnguPzLPwk/G633VCKAm
         3BRTZKgJmc2k0QY/az5N1grpmoNnU/+d+FGBt6Ki9ih0lxivsaQiEv+nmV58ljZAya1n
         BA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009636; x=1798614436;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fHBlRLO2jVsNKZSI7427UP8A0BiNs1pvfYAwKdencjY=;
        b=f0AQj29egNKxyXgoj3Q+x0wdPlbDaNK0nAlwt4gBxMW6c6Q0QmbCuKLlVVoe2oNltL
         5jX11DaHM32uKa2tKZqMAfepwPXa+Sd0AdNP2XBIWYCfizqRm7tidhos55MGuY0br1bp
         cYyAGR64bNFFMdsc87QVeFbFZgRtjFEXcHQxRDX/MM1vg4JyQsu2Y0TmG/tXA0jmWNRW
         juZdj3NJrDgBSHGzksDfBTw3CkGhs+i6MAUd3OyIxewnmu6n3r9KXG4knLD4od0RKmb8
         czU2G1fU8zjTJ7lPiyoIijBi6+QjDjvaJ2++GtnoWbU3mKOTF5r84Qmkhi7Bj5J6Xprk
         cHrw==
X-Gm-Message-State: AB4q+uHxnhRUinmBpjKPFFSpYc5KU8a8wpeUTsypATqPhcPVPMG1HjB2
	phJXWB3MHAX0Dla6E5Wrzv8VxCPWztmbfyOAKD8X9EGCkMXN+z6dQLkt4Mqo9ihiX10xc85xEpw
	QH5V2skA=
X-Gm-Gg: AZFdTZeCFtR5mQ8eOJK/JJJQupUEbKVd1aL8a12rlxcrNB/PgpglNk3ozLSboF0BA49
	aTMnOtEteB1VAqE+Ea9gwDVV1YhOW9zL3nxWTeVuPvR83+aaBSYeaRQEOCKD5JwDUFqgatUrdhw
	0MPlGQNpptwj8HmlJIGTq8WD8JLYWKaNVq+lzvvrbuBJ4FTZ3OQbi1w/PW1TiuG4j190wC8EGe9
	K7G7W9Cs87btuiX3EvNITv4nQTb0Y13zwj1s3+zouhGs/9Rs/8+vrWpo3gtfxA/DrIzXJkhtTgq
	ntTq/TV3xBsFACB2RMKsapSSsuFpob6LCUD5H/bMm4e68ltiogj0aCmBkUveqLeLEuHLSnbC7Ql
	9XrwnWayqPi4ZX+FohGmDP0GhH9WWu1kkKfbng0pUlWt/TV9hGm2oeWj08afj31kE/bKJpe18zd
	vLvxPlOrcR75++q9b4C5CkD4NsjnN5cZgOoRJ4iOR6I4uQSdCjIvzJS4glXQPjb8eO7S+1nxOwI
	Rd+NEFGNDea70FO+jcyvpwYDTI6NMHaGMy5PwdNFQ/hlpofulL5z5KI4cAHnJHW1jeD/0GtEV97
	f7Ev2Rn/NnHxFOqjPRjMIakoIppSEvirw8bIS5Ksmlarv7ed26IdkeK42c/53aCP7C5+acqwHSL
	OBFqUqZLYjXjBttaNehD30iD5IpY13m1ONIphFbOf/Lb+Oa3rXA==
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id 5b1f17b1804b1-4bdcf8dba74mr80581185e9.27.1798009636391;
        Tue, 22 Dec 2026 23:07:16 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm299063315e9.2.2026.12.22.23.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:07:15 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [OE-core][wrynose 00/25] Pull request (cover letter only)
Date: Wed, 23 Dec 2026 08:07:03 +0100
Message-ID: <cover.1798009536.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 07:07:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253580
Content-Type: text/plain; charset="utf-8"

Those are the patches from the last patch review:
https://lore.kernel.org/all/cover.1797702304.git.yoann.congal@smile.fr/
(no review, no change)

Passed a-full on autobuilder:
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5352
* qemuarm64-armhost failed on 16415 – AB-INT: github infrastructure issues
  retried https://autobuilder.yoctoproject.org/valkyrie/?#/builders/8/builds/5278
* qemuarm64-ptest failed with 16201 – AB-INT PTEST: python3 test_remote_pdb failure: in test_attach_to_process_with_colors
  retried https://autobuilder.yoctoproject.org/valkyrie/?#/builders/61/builds/5133

The following changes since commit 005751ae88bc419529d88956863050e51c0d4336:

  libXi: upgrade 1.8.3 -> 1.8.4 (2026-12-16 10:38:25 +0100)

are available in the Git repository at:

  https://git.openembedded.org/openembedded-core-contrib stable/wrynose-next
  https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-next

for you to fetch changes up to 85c7220a16f59fa95e741509a02da084691b2e51:

  expat: fix CVE-2026-118370 (2026-12-19 00:32:00 +0100)

----------------------------------------------------------------

Alex Kiernan (1):
  image_types: keep the rootfs mtimes in ext2/3/4 images

Ankur Tyagi (1):
  apt: upgrade 3.0.3 -> 3.0.4

Darsh Kelaiya (3):
  curl: fix CVE-2026-87865
  expat: fix CVE-2026-113351
  expat: fix CVE-2026-118370

Deepak Rathore (1):
  ruby: upgrade 4.0.7 -> 4.0.9

Devansh Patel (1):
  ovmf: Fix CVE-2026-111497

Jaipaul Cheernam (7):
  libx11: upgrade 1.8.13 -> 1.8.14
  libxrender: Upgrade 0.9.12 -> 0.9.13
  libxtst: Upgrade 1.2.5 -> 1.2.6
  python3-pyasn1: upgrade 0.6.4 -> 0.6.5
  binutils: Patch CVE-2026-91781
  binutils: Patch for CVE-2026-90828
  binutils: Patch for CVE-2026-91782

Jonas Juffinger (1):
  kernel-fit-image: Skip sign key check for PKCS #11 URI

Juan Alfonso Reyes Ajenjo (1):
  libinput: correct CVE IDs in backport headers

Peter Marko (3):
  graphene: set status for CVE-2026-17025
  gstreamer1.0*: upgrade 1.28.5 -> 1.28.9
  gstreamer1.0: set status for CVE-2026-111183

Richard Purdie (1):
  ruby: upgrade 4.0.6 -> 4.0.7

Ross Burton (1):
  ruby: upgrade 4.0.5 -> 4.0.6

Stefano Tondo (3):
  spdx30: Make source download enrichment part of the task signature
  spdx30: Enrich gitsm source downloads like git ones
  oeqa/selftest: Add tests for source download enrichment

Yoann Congal (1):
  scripts/install-buildtools: Update to 6.0.5

 meta/classes-recipe/image_types.bbclass       |   6 +
 meta/lib/oe/fitimage.py                       |  18 +-
 meta/lib/oe/spdx30_tasks.py                   |  10 +-
 meta/lib/oeqa/selftest/cases/spdx.py          |  47 ++
 .../expat/expat/CVE-2026-113351_p1.patch      |  39 ++
 .../expat/expat/CVE-2026-113351_p2.patch      |  65 +++
 .../expat/expat/CVE-2026-113351_p3.patch      |  80 ++++
 .../expat/expat/CVE-2026-113351_p4.patch      |  95 ++++
 .../expat/expat/CVE-2026-113351_p5.patch      |  70 +++
 .../expat/expat/CVE-2026-118370_p1.patch      |  29 ++
 .../expat/expat/CVE-2026-118370_p2.patch      |  58 +++
 meta/recipes-core/expat/expat_2.8.3.bb        |   9 +-
 .../ovmf/ovmf/CVE-2026-111497_p1.patch        | 239 ++++++++++
 .../ovmf/ovmf/CVE-2026-111497_p2.patch        | 239 ++++++++++
 meta/recipes-core/ovmf/ovmf_git.bb            |   2 +
 .../apt/{apt_3.0.3.bb => apt_3.0.4.bb}        |   2 +-
 .../binutils/binutils-2.46.inc                |   7 +
 .../binutils/binutils/CVE-2026-90828.patch    |  29 ++
 .../binutils/binutils/CVE-2026-91781.patch    |  36 ++
 .../binutils/binutils/CVE-2026-91782-1.patch  |  79 ++++
 .../binutils/binutils/CVE-2026-91782-2.patch  | 423 ++++++++++++++++++
 .../binutils/binutils/CVE-2026-91782-3.patch  | 129 ++++++
 .../binutils/binutils/CVE-2026-91782-4.patch  |  49 ++
 .../binutils/binutils/CVE-2026-91782-5.patch  |  67 +++
 ...yasn1_0.6.4.bb => python3-pyasn1_0.6.5.bb} |   2 +-
 ...save-the-original-name-and-timestamp.patch |   2 +-
 ...x-cross-compilation-of-external-gems.patch |   2 +-
 ...ine-REG_S1-and-REG_S2-for-musl-riscv.patch |   4 +-
 ...Obey-LDFLAGS-for-the-link-of-libruby.patch |   2 +-
 ...doc-build-reproducible-documentation.patch |   2 +-
 ...-list-of-object-files-in-generated-M.patch |   2 +-
 ...eproducible-change-fixing-784225-too.patch |   6 +-
 .../0006-Make-gemspecs-reproducible.patch     |   2 +-
 ..._rm_r_no_permissions-test-under-root.patch |   2 +-
 .../ruby/{ruby_4.0.5.bb => ruby_4.0.9.bb}     |   2 +-
 .../graphene/graphene_1.10.8.bb               |   1 +
 .../wayland/libinput/CVE-2026-35093.patch     |   2 +-
 .../wayland/libinput/CVE-2026-35094.patch     |   2 +-
 .../xorg-lib/libx11/disable_tests.patch       |   2 +-
 .../{libx11_1.8.13.bb => libx11_1.8.14.bb}    |   2 +-
 ...xrender_0.9.12.bb => libxrender_0.9.13.bb} |   2 +-
 .../{libxtst_1.2.5.bb => libxtst_1.2.6.bb}    |   2 +-
 ...ct-has-a-different-signature-on-musl.patch |   2 +-
 ...tools_1.28.5.bb => gst-devtools_1.28.9.bb} |   2 +-
 ...001-Make-player-examples-installable.patch |  18 +-
 ...mples_1.28.5.bb => gst-examples_1.28.9.bb} |   4 +-
 ...1.28.5.bb => gstreamer1.0-libav_1.28.9.bb} |   2 +-
 ...ialized-warnings-when-compiling-with.patch |   6 +-
 ...-avoid-including-sys-poll.h-directly.patch |   2 +-
 ...issing-opencv-data-dir-in-yocto-buil.patch |   6 +-
 ...added-buffers-in-wl_shm-buffer-creat.patch |   6 +-
 ....bb => gstreamer1.0-plugins-bad_1.28.9.bb} |   2 +-
 ...et-caps-from-src-pad-when-query-caps.patch |   2 +-
 ...parse-enhance-SSA-text-lines-parsing.patch |   2 +-
 ...iv-fb-Make-sure-config.h-is-included.patch |   2 +-
 ...bb => gstreamer1.0-plugins-base_1.28.9.bb} |   2 +-
 ...bb => gstreamer1.0-plugins-good_1.28.9.bb} |   2 +-
 ...bb => gstreamer1.0-plugins-ugly_1.28.9.bb} |   2 +-
 ....28.5.bb => gstreamer1.0-python_1.28.9.bb} |   2 +-
 ....bb => gstreamer1.0-rtsp-server_1.28.9.bb} |   2 +-
 ...spect-the-idententaion-used-in-meson.patch |   2 +-
 ...ts-add-support-for-install-the-tests.patch |   6 +-
 ...s-use-a-dictionaries-for-environment.patch |   2 +-
 ...er-script-to-run-the-installed_tests.patch |   2 +-
 ...er1.0_1.28.5.bb => gstreamer1.0_1.28.9.bb} |   3 +-
 .../curl/curl/CVE-2026-87865.patch            | 224 ++++++++++
 meta/recipes-support/curl/curl_8.19.0.bb      |   3 +
 scripts/install-buildtools                    |   4 +-
 68 files changed, 2103 insertions(+), 77 deletions(-)
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p1.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p2.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p3.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p4.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-113351_p5.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-118370_p1.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-118370_p2.patch
 create mode 100644 meta/recipes-core/ovmf/ovmf/CVE-2026-111497_p1.patch
 create mode 100644 meta/recipes-core/ovmf/ovmf/CVE-2026-111497_p2.patch
 rename meta/recipes-devtools/apt/{apt_3.0.3.bb => apt_3.0.4.bb} (98%)
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-1.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-2.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-3.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-4.patch
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91782-5.patch
 rename meta/recipes-devtools/python/{python3-pyasn1_0.6.4.bb => python3-pyasn1_0.6.5.bb} (83%)
 rename meta/recipes-devtools/ruby/{ruby_4.0.5.bb => ruby_4.0.9.bb} (98%)
 rename meta/recipes-graphics/xorg-lib/{libx11_1.8.13.bb => libx11_1.8.14.bb} (92%)
 rename meta/recipes-graphics/xorg-lib/{libxrender_0.9.12.bb => libxrender_0.9.13.bb} (87%)
 rename meta/recipes-graphics/xorg-lib/{libxtst_1.2.5.bb => libxtst_1.2.6.bb} (86%)
 rename meta/recipes-multimedia/gstreamer/{gst-devtools_1.28.5.bb => gst-devtools_1.28.9.bb} (95%)
 rename meta/recipes-multimedia/gstreamer/{gst-examples_1.28.5.bb => gst-examples_1.28.9.bb} (92%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-libav_1.28.5.bb => gstreamer1.0-libav_1.28.9.bb} (91%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-plugins-bad_1.28.5.bb => gstreamer1.0-plugins-bad_1.28.9.bb} (99%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-plugins-base_1.28.5.bb => gstreamer1.0-plugins-base_1.28.9.bb} (98%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-plugins-good_1.28.5.bb => gstreamer1.0-plugins-good_1.28.9.bb} (97%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-plugins-ugly_1.28.5.bb => gstreamer1.0-plugins-ugly_1.28.9.bb} (94%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-python_1.28.5.bb => gstreamer1.0-python_1.28.9.bb} (91%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0-rtsp-server_1.28.5.bb => gstreamer1.0-rtsp-server_1.28.9.bb} (90%)
 rename meta/recipes-multimedia/gstreamer/{gstreamer1.0_1.28.5.bb => gstreamer1.0_1.28.9.bb} (95%)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-87865.patch

