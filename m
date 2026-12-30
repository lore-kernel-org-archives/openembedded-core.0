Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16763.1798643732316060719
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:15:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XaFspTCW;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso3370256eec.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 07:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643732; x=1799248532; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9WAh7lchyX4vm+LoSS6wBPQs3z4LSmCPve8gtTUDIXE=;
        b=XaFspTCWZR6QJfwCRx7QCN/qhwZCS0sNvD6+BFPkPsjm8kKMc0CQBhZtNmarIQAyYc
         4AbegVd9KHbCVI+yPf59OyNLauOT+w6YYwVmDnVhqSQkTxpoYilfyupGNUSpfGEHmng7
         +TSPbtJ8HyvsUwigD96lpCyFiMuP9giAmqo2fzdplWCMK5WQWhL7WOmA2396j1FtltwU
         GB23CRRrFQIiwX56mSCuI2sHLAvbSyn7oB44879w/lJaGjWAYsTo7RNi9EUi6WniPAS0
         tnTee7zCCJ9DLnn3J/j8pkXsnNRqyL8GN1GmseCg6xkbxKT5JybcPbNUG7yUatQpibgc
         tPRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643732; x=1799248532;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WAh7lchyX4vm+LoSS6wBPQs3z4LSmCPve8gtTUDIXE=;
        b=NptAPWHUbr12Dak4Mfop1g0+YUD3neO/1weWZcZ9DXjTLxXfLDlX9OqWkhafGab359
         zHpBXBT6Yj7N/gpS8gyPKZg1Jgq+CicaO/y+J7EGzYxLoNbo3nHGzAr7z6bOM8MMNqbK
         9ybBM3gzf1ukBE4U4dM4PGoJYWHNifp02vSOGI/ppCHD/VwV4es5eh6pRqdKmp/CNf2x
         EzDlz7M3tMFzYBorg/ZUFQEEy5tIk3PQ15ypsxfvdxkh1y2ua3hiwjJQNAGqa3YAuYOz
         d/NPUu2LKOSzzD8m0w/lXaEo4ccacxcm9rTfyegMhMT88hqpph8m/KpHsDfj2Sg7+MLI
         FJkw==
X-Gm-Message-State: AB4q+uEhgZ7SbPfhGKmWk535mGp3eVTZkj7R+Y/oTTZEYXM/wqfiTKGi
	2pEqnPHqFN+jfkDWv3fp3Xfa4O8GOIT3TA8zzXQifEOnaum2Ad3ypiuOe/Bv+kr2
X-Gm-Gg: AZFdTZcN2ab4qQ6EfUZZkZ7TVzdGvRUUCm/EEZAQWQT8SyzW0BgDDzIdZWK+z+P4Zo+
	b8l2ATz496cYCM79xRvA2PAro7EVwyFptICX6ImRxYW7NqaHVlarbGzJgw/cXdxtmBZF5WXxb+f
	34ygxJ+5sucRdlfoOiEKQGooJKBgIVnqHpoMbchfIel+MJemDVHHldhWWyukGvT1jAlI0HND3hs
	RanCBbyCt3HIAk13zKKpi+rrSWU9HRoCha8ZD2TrRfT9fL1EbiW2wsjmtoynFync4nUfopORkM3
	jhDo+BNjByjSDRqVlfTDUUtEJfvi2XMZtkW+u6Pe//koH7ip2+/onLWKK03EC17PvnGd/sLwSqw
	5kd1nkqIa/mmFcXXgTNjvsHnVw5IW03iku2ENB0mSMYsfN0N/qhYR9vWk+nuCabtdJhHDmB3k5L
	gztNt7SGyBKu40c0eS4mFeQ+l0Kp5IlLvI62qCbEIB9lcZIbmd980RLkPUp++1AWR099dNUebb+
	/T/Tl/mBkm+XvRfrkr3V5Q5tg27c6X3M3qkuQ7xuw+x4hlhsYQttN8zlGbjvELKGxN/4oAuR2QW
	CTQC3xTGbgkStPstrH24K5mOn897W5KwLnzDMs2gkXcA3gl0iPzZC1h710UCF/63v5nnQNTBSvZ
	U5xj4G0MFc/pDhqdWBQ==
X-Received: by 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr38433344eec.21.1798643731429;
        Wed, 30 Dec 2026 07:15:31 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm48484177eec.6.2026.12.30.07.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:15:31 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 0/8] Check native and cross recipes for libraries of the build host
Date: Thu, 31 Dec 2026 00:15:19 +0900
Message-ID: <20261230151527.1135568-1-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:15:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253854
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

Changes since v1:
- Patch 3: use a plain += for QA_HOST_LIBS_ALLOWED instead of
  :append:class-native.
- Patch 7: the gettext patch was sent upstream, use the version sent there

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
 ...-gettext-tools-add-disable-spit-in-c.patch | 39 +++++++++
 meta/recipes-core/gettext/gettext_1.0.bb      |  5 +-
 .../elfutils/elfutils_0.197.bb                |  3 +
 meta/recipes-devtools/gdb/gdb-common.inc      |  2 +
 meta/recipes-devtools/qemu/qemu.inc           |  3 +
 meta/recipes-devtools/rpm/rpm_6.1.1.bb        |  4 +
 .../libarchive/libarchive_3.8.11.bb           |  1 +
 15 files changed, 235 insertions(+), 2 deletions(-)
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs-exe-cross.bb
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs-exe-native.bb
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs-lib-native.bb
 create mode 100644 meta-selftest/recipes-test/host-libs/host-libs.inc
 create mode 100644 meta/lib/oeqa/selftest/cases/insane.py
 create mode 100644 meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch

-- 
2.43.0

