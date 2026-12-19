Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19110.1797702968573495300
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=dYPKskrf;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so24859745e9.3
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702967; x=1798307767; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vFQ45apHJsDnEaHix2rvkcZLBm11jwJZGo4EoQauNK4=;
        b=dYPKskrfMO/eRxHTqNhVK3hYvsBiE8U3KPRd8FW/3t3NQZyoOYaNEwRqQuEYXQJlmw
         6p7z/TkkWbxG11lWABBxAmdE7Hc/BW7QTHGGTiY57o0PZvaXwbgkP35e9F43p7KzB4zn
         E47p37yZas9gBUBgcPztbqkNFfSUA3Sw0IwkfgK+8APT3G9QvQvMqeM70Qt07303HrJD
         YCdT3+iRJ1c090JtLwk3ibGTR9FKRKK7pWWdi1ZbbkLk08M4rPgCXyApVewovxDkd1KZ
         ivrKBM07gw0oYz3tmvFhVAJmLB8cdFwBM+w7dkoU89Hx2nM+YSG8L0Psvq4g+0QX+nuu
         3hbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702967; x=1798307767;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFQ45apHJsDnEaHix2rvkcZLBm11jwJZGo4EoQauNK4=;
        b=niGL2nSGZfDvkwaa0gdP/SwkzWIYhpt2GeQQCwvRneeEGUTyr/lD+hPDFyStQrAgrM
         QgzM3lgq2hfvxzQWhS7NkjNfkPClkMt5dlxt4MCKH+6/v6KpkJZTuE98PbfeD+6/xWhq
         COh8HUswWL7WYNqtTTSbVV4RKX+CGvfKU7AOTTiIJZ95ReBqoCD9YFfX0WKpeqTy2pP5
         /RGq3tcTHFEO5Nlu5qXWXw1E+zDsPnljlhqTTdPNm5/P9D5G/wsqSmnd24uwxh47q2TD
         g4Xl5CJ1ygLgxIlFz4WRhE5jvbH+mmWWqcbGR6GAuX2UzDCWkCmjzkYUwV1oD0Gc2rbo
         zrOw==
X-Gm-Message-State: AB4q+uHtwJG4uJUyFc70lPxLw++FPKDJiFrFJB2DRmDADG1fPp7Xi8w5
	zB8beBdBBrUFdDirMX8smrGmnQnXfkFdjcXQJ91Y5IhkaWwQplQmZK9ciHA4U4ahBzTQcwQOa3W
	fhuNnzGc=
X-Gm-Gg: AZFdTZd9VQSnNCpbi77b0Eeodv6jztcd9PavMjwM+B4izy42K3QmfMy5Po+z1xRlqtl
	BCIm7Extx9HQqVB58913t6T9FH8kNDsSDy6mzsqjdoidc/FVCHFE5lp9fzGV8wxr0BrRBEdQucG
	oDT4BSRvCLQaZcZmJKx0fwWRUaX5is0d+VhyTwvlnU1i3rRg4k1Xu2cI6d3CpmH0GJrmHJmc80e
	LgJadsDsxz3miW/aCbS18dFgNGTTq8DUB4WTmgkKUfT8z/ODe2VgqnlFFt1AEDoGHWGPmr+XEJX
	7MNh3YWO8c/cpmVbJscfDmXvNzk0rPKV/Gh+kpakuiz0nMIYxHk6QlR6J/2tidthg7rWUwaAeI7
	i7hrJOXncM5NlRd+Kj52TWaq3TmwufbUGxV+YADgsT7imwMLB57ooFpkuYbg5nPSO6HVb17G30y
	b8Tdy9LV9C0HYlbvy2elswQSuYNPJunEG7s7mZdBIUf6fERVr5B0CI76rWHErYO/Z6O5yreoQxN
	ONBiyD+pLr5EKGLUesOERuZLVmMIdvK5IDENnn4UQr1Cc8bsGqoN9CxPRs89wz8/AdLyPemhO7H
	gEh6QXXBqSXGJz+DpKhPK/zTLGaTLwg6X15XJyI9fzWpQV6CVUIBhqzF2bl0B8bmnXhEaf5EtEt
	D3tyya9NaCAgqNHyEBuWlJYq9cQFIb36qOIj7Rrrp5JOPISmvtQ==
X-Received: by 2002:a05:600c:1990:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bdb24f0a13mr43892765e9.2.1797702966664;
        Sat, 19 Dec 2026 09:56:06 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.06
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:06 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 00/25] Patch review
Date: Sat, 19 Dec 2026 18:54:03 +0100
Message-ID: <cover.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253382
Content-Type: text/plain; charset="utf-8"

Please review this set of changes for wrynose and have comments back by
end of day Tuesday, December 22.

Passed a-full on autobuilder:
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5352
* qemuarm64-armhost failed on 16415 – AB-INT: github infrastructure issues
  retried https://autobuilder.yoctoproject.org/valkyrie/?#/builders/8/builds/5278
* qemuarm64-ptest failed with 16201 – AB-INT PTEST: python3 test_remote_pdb failure: in test_attach_to_process_with_colors
  retried https://autobuilder.yoctoproject.org/valkyrie/?#/builders/61/builds/5133

The following changes since commit 005751ae88bc419529d88956863050e51c0d4336:

  libXi: upgrade 1.8.3 -> 1.8.4 (2026-12-16 10:38:25 +0100)

are available in the Git repository at:

  https://git.openembedded.org/openembedded-core-contrib stable/wrynose-review
  https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/wrynose-review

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

