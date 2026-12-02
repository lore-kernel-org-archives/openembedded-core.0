Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36505.1796220784198753346
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:13:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Q73UwbH+;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so69438475e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 06:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796220782; x=1796825582; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZfB+V/mF2IqNspbHnMmlh5BBvWpaVEVMX9x7ju742ic=;
        b=Q73UwbH+sbyGW0oFEC8qfGPw+ysjKz5NKvMD2W0SELP2wF13gesh3q/Ns7Kv08MSMn
         VOS1HH/cNtqCCwDQPqgsjSKO9GnghRfbdGVLi7QSQ5UdvrrI3IwG8GNuSWtrr/oxBkya
         CUrlL7zXWr1GfE4ivOMmnajYzAlTeIWT1GGIySsWzHeoMm5DEggHbdgPeadMtIm+XqPP
         Cy1MW4HdTzU5WdbwFoXHLfc+bWANT4H9OsJqBpicnU4NGkqCQLFjxZw0xVyoy1JHaXt0
         JcEh/y+jGH2Sttvy0xu5hYEaQb/lcQ6ybU/ZSmCpEtdZDSVaRUAHZpf14ZWCZJyHL7O+
         YZfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220782; x=1796825582;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZfB+V/mF2IqNspbHnMmlh5BBvWpaVEVMX9x7ju742ic=;
        b=AzePsSgiyiRiDToJZRwUPnsmuDugjosa9FYFl7+R8p76PfJNCVPJCAFdsV3Uyvc10F
         pQgrnFiaIaUTEBzAoVtWawNZ175VdOqTJWHgxosOmzRUhSvg4vqWYM6CKcxtSK1FcH6W
         Koys8Q2E2KJCx9poTSmKdGAPyCIdSZDUQvPplvmidXaeOwhqygWsbp+FjEMBsG3HxjnE
         PHYOZMRVaY+EJpmo9qKnE2+7jyq2ma6zI1N1StxBKvZPqV0yYcNZEZBHJKgW8qfEWj7j
         nwFNJyGZxsmLkw44mupJh9q1wva4Z7igqIf8xQJz+wt+D0uli08+levDRyRW8TID69ax
         eoDw==
X-Gm-Message-State: APuU4Z+DkLtb9rtXVLwPnp8NG4Dq0RFlIuRP1meBGlwaYTNK8tWFeQj/
	5kyvCB6nDdeFl6N0KiOjh7sIgKgWDJ5DYDe5I8AtAQtbKNIBiE3zIHZmadtLec3pBebOVdPLpNA
	WXKmd3M4=
X-Gm-Gg: AZFdTZeq5UpVKae5MLPv0RNKn83tF84CrtNgelcTMKgqMbkwAuynlW4+bANjqCE9sZb
	1yg0XrG7MqafLYzk0rdW2G3o2Hf66sB4U6mkk4ibJ7t3+FO+5GFfpyd5j36ZkGHWU0psxtr06/H
	w0EGJtgseZhFAsldhKtclOTMKVih9BG4+Ee0LA1/ucUBMu0L6FpZno8BYPjuC2lqc54io12kGIQ
	+RBmTVxjotTlnuZjg+5OIksv1gDNbXROy592EsoyndZjJWkyGoViu02Roi+N6EWBtHn9NFmoi/r
	2lt080xHLYk1U4RtrPD+KyXbQTOt7FK35c2H8vJwZH1ko1KIIYiqAmUt4cSFyRlgiY3RkZDi2eW
	eJ4o5RLSATz41YREmC2pA8D4g/PLKMXyKSvwKmyb+IZK9cPIxpbVBxzaoSCGecW2xRcrNpw4n5e
	Ij1fV/l4ey2YC9fzbKwxxmTY2iAQceFOcQTR9xVju6Rj14l4VRDRQ+K2a9RGyQzv1VJZ3xbGeJh
	YcSZNcbq2pWTi+S/X4OlOlzr9sbgJIJwrFXgfEQPoDHxJFipbhsAC5VEOKSNBTdBkppb6wDBOFA
	Pa6YHfCj2oAvwaDwBwjZZ86ZvyjwXCJsxHQeqQ4tmgu3Bo2u0fLfUM7cWSlMURBA4t43kW1fMOT
	F1vJUho7CgpWQHxUx9+lOKbJD+SH2Vg==
X-Received: by 2002:a05:600d:a:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bbaa4fc151mr412352175e9.1.1796220782077;
        Wed, 02 Dec 2026 06:13:02 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00f9b2b638fc091846.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:f9b2:b638:fc09:1846])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm1014257455e9.1.2026.12.02.06.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:13:01 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [OE-core][scarthgap 00/37] Pull request (cover letter only)
Date: Wed,  2 Dec 2026 15:12:57 +0100
Message-ID: <cover.1796219865.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 14:13:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251836
Content-Type: text/plain; charset="utf-8"

This series is the last one before releasing 5.0.22.
Those are the patches from the last patch review:
https://lore.kernel.org/all/cover.1795798718.git.yoann.congal@smile.fr/
I changed
* sqlite3: fix CVE-2026-119373
* sqlite3: fix CVE-2026-119379
to their v3 version (addind only Backport info into the patches messages body).
I don't think a rebuild is needed for that.

Highlighted patches:
* dropbear: add follow-up patches for CVE-2019-6111:
  This might change user-visible behavior: a Remote to local "scp -r"
  into an existing directory will now return an error.
* Sunil Dora (2):
  rust-llvm: build and install the LLVM shared library
  rust: enable dynamic LLVM linking by default
  These change how LLVM is integrated into the rust compiler but this
  will allow us to officialy support Ubuntu 26.04 on scarthgap
  See https://lore.kernel.org/openembedded-core/DJO58J8D7X5G.2FRK2OBFYWIDO@smile.fr/

Passed a-full on autobuilder (-review version):
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5200
* buildtools/5105 failed on what is most likely a NFS glitch.
  retried in https://autobuilder.yoctoproject.org/valkyrie/?#/builders/43/builds/5108
* oe-selftest-fedora/5159 failed with what looks like an old closed
  AB-INT bug: https://bugzilla.yoctoproject.org/show_bug.cgi?id=13827
  Retried in https://autobuilder.yoctoproject.org/valkyrie/?#/builders/48/builds/5162
* qemuarm64-ptest/4991 failed with 16267 – [scarthgap] AB-INT PTEST: python3 failure (test_wrong_cert_tls13)
  retried in https://autobuilder.yoctoproject.org/valkyrie/?#/builders/61/builds/4994
I don't think any of those are related to this series.

The following changes since commit d521a7d8364fe038ce5205003170e80de218a83a:

  aspell: upgrade 0.60.8.1 -> 0.60.8.2 (2026-11-20 16:25:55 +0100)

are available in the Git repository at:

  https://git.openembedded.org/openembedded-core-contrib stable/scarthgap-next
  https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/scarthgap-next

for you to fetch changes up to 5ea06f220f7dfbdafc79f81e4904c2ddd8f9fdd8:

  rust: enable dynamic LLVM linking by default (2026-12-02 14:15:21 +0100)

----------------------------------------------------------------

Anders Heimer (1):
  python3-certifi: correct license to MPL-2.0

Ankur Tyagi (2):
  aspell: upgrade 0.60.8.2 -> 0.60.8.3
  tzdata/tzcode-native: upgrade 2026e -> 2026f

Arpit Patel (8):
  sqlite3: fix CVE-2026-119374
  sqlite3: Fix CVE-2026-119377
  sqlite3: fix CVE-2026-119375
  sqlite3: fix CVE-2026-119372
  sqlite3: fix CVE-2026-119378
  sqlite3: fix CVE-2026-119376
  sqlite3: fix CVE-2026-119371
  sqlite3: fix CVE-2026-119591

Bruce Ashfield (2):
  linux-yocto/6.6: update to v6.6.162
  linux-yocto/6.6: perf cs-etm: fix a compilation issue in
    cs_etm_decoder__set_tid()

Colin Pinnell McAllister (1):
  ffmpeg: Fix CVE-2026-40962

Deepak Rathore (1):
  ruby: Upgrade 3.3.10 -> 3.3.14

Devansh Patel (1):
  curl: Fix CVE-2026-7168

Hetvi Thakar (1):
  go: Fix CVE-2026-33814

João Marcos Costa (Schneider Electric) (3):
  glibc: fix CVE-2026-84243
  sqlite3: fix CVE-2026-119373
  sqlite3: fix CVE-2026-119379

Peter Marko (8):
  boost: patch CVE-2023-34399
  popt: patch CVE-2026-18839
  dropbear: add follow-up patches for CVE-2019-6111
  dropbear: patch CVE-2026-35385
  libsndfile1: patch CVE-2024-50613
  libsndfile1: patch CVE-2025-52194
  libsndfile1: patch CVE-2026-109828
  speex: patch CVE-2026-116741

Prasanth R (2):
  gnupg: fix CVE-2026-57062
  gnupg: fix CVE-2026-105712

Richard Purdie (2):
  populate_sdk_ext: Fix locale error handling in SDK
  rust-llvm: Disable libedit

Rohini Sangam (1):
  libxml2: Security fix for CVE-2026-74860

Sunil Dora (2):
  rust-llvm: build and install the LLVM shared library
  rust: enable dynamic LLVM linking by default

Yoann Congal (1):
  linux-yocto/6.6: update CVE exclusions (6.6.162)

Yogita Urade (1):
  bison: fix CVE-2026-56390

 meta/classes-recipe/populate_sdk_ext.bbclass  |    2 +-
 meta/lib/oeqa/selftest/cases/rust.py          |    2 +-
 ...2019-6111.patch => CVE-2019-6111-01.patch} |    0
 .../dropbear/dropbear/CVE-2019-6111-02.patch  |  364 +++++
 .../dropbear/dropbear/CVE-2019-6111-03.patch  |   43 +
 .../dropbear/dropbear/CVE-2019-6111-04.patch  |   34 +
 .../dropbear/dropbear/CVE-2019-6111-05.patch  |   43 +
 .../dropbear/dropbear/CVE-2026-35385.patch    |   42 +
 .../recipes-core/dropbear/dropbear_2022.83.bb |    7 +-
 .../glibc/glibc/CVE-2026-84243.patch          |  193 +++
 meta/recipes-core/glibc/glibc_2.39.bb         |    1 +
 .../libxml/libxml2/CVE-2026-74860.patch       |   35 +
 meta/recipes-core/libxml/libxml2_2.12.10.bb   |    1 +
 .../bison/bison/CVE-2026-56390.patch          |  230 +++
 meta/recipes-devtools/bison/bison_3.8.2.bb    |    1 +
 meta/recipes-devtools/go/go-1.22.12.inc       |    1 +
 .../go/go/CVE-2026-33814.patch                |   44 +
 .../python/python3-certifi_2026.10.19.bb      |    2 +-
 ...x-cross-compilation-of-external-gems.patch |   11 +-
 ...ine-REG_S1-and-REG_S2-for-musl-riscv.patch |    7 +-
 ...doc-build-reproducible-documentation.patch |   16 +-
 ...-list-of-object-files-in-generated-M.patch |    7 +-
 ...eproducible-change-fixing-784225-too.patch |    7 +-
 .../0006-Make-gemspecs-reproducible.patch     |    5 +-
 ..._rm_r_no_permissions-test-under-root.patch |    5 +-
 .../ruby/{ruby_3.3.10.bb => ruby_3.3.14.bb}   |    2 +-
 .../recipes-devtools/rust/rust-llvm_1.75.0.bb |   16 +-
 meta/recipes-devtools/rust/rust_1.75.0.bb     |    4 +
 meta/recipes-extended/timezone/timezone.inc   |    6 +-
 .../linux/cve-exclusion_6.6.inc               | 1322 +++++++++++++++--
 .../linux/linux-yocto-rt_6.6.bb               |    6 +-
 .../linux/linux-yocto-tiny_6.6.bb             |    6 +-
 meta/recipes-kernel/linux/linux-yocto_6.6.bb  |   28 +-
 .../ffmpeg/ffmpeg/CVE-2026-40962.patch        |   61 +
 .../recipes-multimedia/ffmpeg/ffmpeg_6.1.4.bb |    1 +
 .../libsndfile1/CVE-2024-50613.patch          |  348 +++++
 .../libsndfile1/CVE-2025-52194.patch          |   27 +
 .../libsndfile1/CVE-2026-109828-01.patch      |  234 +++
 .../libsndfile1/CVE-2026-109828-02.patch      |   26 +
 .../libsndfile/libsndfile1_1.2.2.bb           |    4 +
 .../speex/speex/CVE-2026-116741.patch         |   29 +
 meta/recipes-multimedia/speex/speex_1.2.1.bb  |    5 +-
 ...{aspell_0.60.8.2.bb => aspell_0.60.8.3.bb} |    2 +-
 .../boost/boost/CVE-2023-34399.patch          |   35 +
 meta/recipes-support/boost/boost_1.84.0.bb    |    1 +
 .../curl/curl/CVE-2026-7168.patch             |   83 ++
 meta/recipes-support/curl/curl_8.7.1.bb       |    1 +
 .../gnupg/CVE-2026-105712-regression.patch    |   40 +
 .../gnupg/gnupg/CVE-2026-105712.patch         |  194 +++
 .../gnupg/gnupg/CVE-2026-57062.patch          |   43 +
 meta/recipes-support/gnupg/gnupg_2.4.9.bb     |    3 +
 .../popt/popt/CVE-2026-18839-01.patch         |   89 ++
 .../popt/popt/CVE-2026-18839-02.patch         |  419 ++++++
 meta/recipes-support/popt/popt_1.19.bb        |    2 +
 .../sqlite3/CVE-2026-119371-dependent.patch   |  109 ++
 .../sqlite/sqlite3/CVE-2026-119371.patch      |  104 ++
 .../sqlite/sqlite3/CVE-2026-119372.patch      |   56 +
 .../sqlite/sqlite3/CVE-2026-119373.patch      |   58 +
 .../sqlite/sqlite3/CVE-2026-119374.patch      |   78 +
 .../sqlite/sqlite3/CVE-2026-119375.patch      |   47 +
 .../sqlite/sqlite3/CVE-2026-119376.patch      |   75 +
 .../CVE-2026-119377-dependent_p1.patch        |   86 ++
 .../CVE-2026-119377-dependent_p2.patch        |   59 +
 .../sqlite/sqlite3/CVE-2026-119377_p1.patch   |   52 +
 .../sqlite/sqlite3/CVE-2026-119377_p2.patch   |   51 +
 .../sqlite/sqlite3/CVE-2026-119378.patch      |   52 +
 .../sqlite/sqlite3/CVE-2026-119379.patch      |   80 +
 .../sqlite/sqlite3/CVE-2026-119591.patch      |   40 +
 meta/recipes-support/sqlite/sqlite3_3.45.3.bb |   14 +
 69 files changed, 4951 insertions(+), 150 deletions(-)
 rename meta/recipes-core/dropbear/dropbear/{CVE-2019-6111.patch => CVE-2019-6111-01.patch} (100%)
 create mode 100644 meta/recipes-core/dropbear/dropbear/CVE-2019-6111-02.patch
 create mode 100644 meta/recipes-core/dropbear/dropbear/CVE-2019-6111-03.patch
 create mode 100644 meta/recipes-core/dropbear/dropbear/CVE-2019-6111-04.patch
 create mode 100644 meta/recipes-core/dropbear/dropbear/CVE-2019-6111-05.patch
 create mode 100644 meta/recipes-core/dropbear/dropbear/CVE-2026-35385.patch
 create mode 100644 meta/recipes-core/glibc/glibc/CVE-2026-84243.patch
 create mode 100644 meta/recipes-core/libxml/libxml2/CVE-2026-74860.patch
 create mode 100644 meta/recipes-devtools/bison/bison/CVE-2026-56390.patch
 create mode 100644 meta/recipes-devtools/go/go/CVE-2026-33814.patch
 rename meta/recipes-devtools/ruby/{ruby_3.3.10.bb => ruby_3.3.14.bb} (98%)
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-40962.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2024-50613.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2025-52194.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2026-109828-01.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2026-109828-02.patch
 create mode 100644 meta/recipes-multimedia/speex/speex/CVE-2026-116741.patch
 rename meta/recipes-support/aspell/{aspell_0.60.8.2.bb => aspell_0.60.8.3.bb} (93%)
 create mode 100644 meta/recipes-support/boost/boost/CVE-2023-34399.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-7168.patch
 create mode 100644 meta/recipes-support/gnupg/gnupg/CVE-2026-105712-regression.patch
 create mode 100644 meta/recipes-support/gnupg/gnupg/CVE-2026-105712.patch
 create mode 100644 meta/recipes-support/gnupg/gnupg/CVE-2026-57062.patch
 create mode 100644 meta/recipes-support/popt/popt/CVE-2026-18839-01.patch
 create mode 100644 meta/recipes-support/popt/popt/CVE-2026-18839-02.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119371-dependent.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119371.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119372.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119373.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119374.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119375.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119376.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119377-dependent_p1.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119377-dependent_p2.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119377_p1.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119377_p2.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119378.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119379.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119591.patch

