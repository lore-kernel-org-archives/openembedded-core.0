Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63114.1797898945444379822
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=f+fYnmff;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so2703155e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898944; x=1798503744; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WCCkONgZjYE430CWySjt5wCXFISEoQYRdgeaXxv8eQ4=;
        b=f+fYnmffghIh6elD+0tcphDheSb53Dkg1YoGL6xZR1GpuX6yjvYHFzWxD0ucmmOe+A
         kV5sLiirHipAVrk0TyRoG2xbdagH8xmJWEqFYAT7P6vBZOeeNs+gkUBIl2pX5PcuUl5w
         8Gk2kyyJ9/204tSvbx9Qw+79OxIE+p5mMbTZiYiWwBF04bbG+YAzSSZ3m1qEdVPpkjkO
         ILbl/J1rPnEJ8rXZXEXE6FRssrCN2+YvD3c7rNQKwoPMzDLK+XSNliT9A1tfmWomsG/a
         mCtth5cILCOfEiQUu5f/zUr+N681J8n1Xjf7clQxaoPpbY5TwCHzWtTuocJa4g7toH/y
         OfZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898944; x=1798503744;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WCCkONgZjYE430CWySjt5wCXFISEoQYRdgeaXxv8eQ4=;
        b=N4IlnOSTDHr3ubZqFUWRF4/eP4PyZRnxNaxes5ypOgkLf8afSpNwaFTKUtiaNJPkN+
         MBLMTY4Wk77LJxA8ktuqL5Pow+JKelP5/W5c2sIvKPbjne+MsG2IHeQWZSwXR2BBLW1Y
         ozOmS1TbpgpVRuf+Yi5kcpbQwyImBx0IFd6QjVXIey5TYCgzVlH3dJ+3CN3C+oo9xHXa
         WPFPygOVyaQcvr2X5dRNPH9t5an6oU/DJ0F52TedfMY7mNjRSAHo83B1Wh591L8w5RSN
         hWe06b3LTx7QrOXtiRgO7Nj8XF/UF9laXcmKAtMDhFSf2VkJ1q0pMPM2EOII6uqPWp7q
         Mymw==
X-Gm-Message-State: AB4q+uFYkvhGlg86bpRu/AKFwsiDawqX8oxBEwbngbCBC7zN3W2DjeBK
	fjadcp9Mm/B5IR3Q3KazBYRVWybhaytmVIvAOJrOzZX3PvaZRWTC8RkO7OfxFdwT12ZpEtd0mAn
	YZBegJlg=
X-Gm-Gg: AZFdTZcS18thxdxMjkR+Rtm+pru1Y41vMocYB7kEiz6NOKuL2QALc2ZggreEFOXxuWW
	GutDcSfnKhqSeTES1fL5omm4ZZI1+g17TvYfKg+MzeFz9fu8oFqNME8WXeMpHDASBXbYp0IrqKO
	JKnjb5F57CIBYpCxqhmVjPBZ1eNRZkqlhG2Auths3s2uisjGDOr0QYeODpT1QC4ek7vPQA9ChFb
	x9gL3l4pWMQTu3BJG6XtuyltQ/zAghgsxb3sa01uULn6WYl87r6kZUvcTLJnAG4zrRXVyGEEn+S
	0kC9S/XEoHAdONrb3yMJ29YLkQ6TP0zjAHQany36p235nm4WvHFsBsSRN5mEpMX+7VRsILr1c3K
	u2gawTBjawsbyVFNr2uRK3JUXIcU28b9H71/FZEZwBsCM583CIHJISzGHHcaUjKYPYnILL/8OMK
	YxMt5/rwUhwLHRPW6Gg9+4zKwelU8kef2V2M87pPguMKebxuBwsJnksyRYKX6vBSL7UvFbpzcFj
	8Dwl7dDQe9w1O5+aSy2CPHk6b2LIOH07BUgr7dMQRWfLSTJingnsAmcFQzLN9a0CDklLUk4RvfI
	JSWcS/mKU6Ic0zpE5kFWj63v4zjOSowwMCwLkqG+eoma/X2rwzUAER2dxecd8rgHT2MxdxrRIf6
	rDpU1LBX7WoK2odTmVwf3RU+ozdWKFBqkiE8NUCwALGSfN7/LwQ==
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr5541155e9.32.1797898943667;
        Mon, 21 Dec 2026 16:22:23 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.23
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:23 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 00/34] Patch review
Date: Tue, 22 Dec 2026 01:21:32 +0100
Message-ID: <cover.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253505
Content-Type: text/plain; charset="utf-8"

Please review this set of changes for blacksail and have comments back by
end of day Tuesday, December 22.
Note: this is a day shorter than usual: We plan to do the 6.1.2 release
build on 23rd, CET morning.

Passed a-full on autobuilder:
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5365

The following changes since commit 0233fe4d405efeef80f8559bafd0c1f2a3b77010:

  oeqa/sdk/cases/rust.py: Expand test to verify cargo build builds for target (2026-12-09 16:45:21 +0100)

are available in the Git repository at:

  https://git.openembedded.org/openembedded-core-contrib stable/blacksail-review
  https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/blacksail-review

for you to fetch changes up to ae6c8c73d14b1a18e22e4ee595e4e0974bda82b6:

  epiphany: Fix for CVE-2026-118599 (2026-12-21 18:05:59 +0100)

----------------------------------------------------------------

Bruce Ashfield (6):
  linux-yocto/6.18: update to v6.18.63
  linux-yocto/6.18: update to v6.18.65
  linux-yocto/6.18: update to v6.18.67
  linux-yocto/6.18: riscv: add zawrs, zicboz fragments
  linux-yocto/7.2: update to v7.2.15
  linux-yocto/7.2: riscv: add zawrs, zicboz fragments

Darsh Kelaiya (1):
  sudo: fix CVE-2026-82474

Jaipaul Cheernam (2):
  apr-util: upgrade 1.6.5 -> 1.6.6
  libssh2: fix commit hash in CVE-2026-66034.patch Upstream-Status

Jakub Szczudlo (Nokia) (2):
  sqlite3: set status for CVE-2026-50812
  sqlite3: fix CVE-2026-50813

Jinwang Li (2):
  bluez5: Fix use-after-free in connection_lost
  bluez5: backport obexd phonebook-dummy and NewMissedCalls fixes

Parth Kansara (2):
  epiphany: Fix for CVE-2026-118598
  epiphany: Fix for CVE-2026-118599

Paul Barker (14):
  binutils: fix fall-through in poison system directories patch
  cpio: fix CVE tag in CVE-2026-66486.patch
  cpio: fix symlink regression from CVE-2026-66484 fix
  cpio: add file to ptest RDEPENDS
  tar: fix archive compatibility regressions from CVE-2026-5704 fix
  tar: add coreutils and xz to ptest RDEPENDS
  libsndfile1: split cve-2022-33065.patch into one patch per commit
  libsndfile1: backport remaining fixes for CVE-2022-33065
  libsndfile1: backport the real fix for CVE-2026-37555
  libsndfile1: mark CVE-2022-33064 as disputed
  libsndfile1: add upstream URL to CVE-2024-50612.patch
  libssh2: add CVE tag to CVE-2025-15661-1.patch
  xdg-utils: mark CVE-2020-27748 as fixed by CVE-2022-4055.patch
  busybox: fix Upstream-Status in CVE-2024-58251.patch

Peter Marko (3):
  go: upgrade 1.27.4 -> 1.27.5
  grub: patch CVE-2026-103945
  perl: patch CVE-2026-148636

Venkata Gariganti (1):
  libfontenc: patch CVE-2026-109908

Yoann Congal (1):
  dropbear: fix CVE-2026-146431

 .../grub/files/CVE-2026-103945.patch          | 155 ++++
 meta/recipes-bsp/grub/grub2.inc               |   1 +
 meta/recipes-connectivity/bluez5/bluez5.inc   |   4 +
 ...ix-use-after-free-in-connection_lost.patch |  43 +
 ...exd-Fix-FILE-leak-in-phonebook-dummy.patch |  47 ++
 ...ap-Fix-NewMissedCalls-parameter-size.patch | 110 +++
 ...d-pbap-Report-NewMissedCalls-for-mch.patch |  74 ++
 .../busybox/busybox/CVE-2024-58251.patch      |   2 +-
 .../dropbear/dropbear/CVE-2026-146431-1.patch |  66 ++
 .../dropbear/dropbear/CVE-2026-146431-2.patch | 122 +++
 .../recipes-core/dropbear/dropbear_2026.94.bb |   2 +
 ...-system-directories-when-cross-linki.patch |   7 +-
 .../go/{go-1.27.4.inc => go-1.27.5.inc}       |   2 +-
 ...e_1.27.4.bb => go-binary-native_1.27.5.bb} |   6 +-
 ..._1.27.4.bb => go-cross-canadian_1.27.5.bb} |   0
 ...{go-cross_1.27.4.bb => go-cross_1.27.5.bb} |   0
 ...osssdk_1.27.4.bb => go-crosssdk_1.27.5.bb} |   0
 ...runtime_1.27.4.bb => go-runtime_1.27.5.bb} |   0
 .../go/{go_1.27.4.bb => go_1.27.5.bb}         |   0
 .../perl/files/CVE-2026-148636.patch          |  34 +
 meta/recipes-devtools/perl/perl_5.44.0.bb     |   1 +
 meta/recipes-extended/cpio/cpio_2.15.bb       |   3 +-
 .../files/CVE-2026-66484-regression.patch     | 183 +++++
 .../cpio/files/CVE-2026-66486.patch           |   2 +-
 .../files/CVE-2026-82474-dependent_p1.patch   |  93 +++
 .../files/CVE-2026-82474-dependent_p2.patch   |  33 +
 .../files/CVE-2026-82474-regression_p1.patch  |  38 +
 .../files/CVE-2026-82474-regression_p2.patch  |  32 +
 .../files/CVE-2026-82474-regression_p3.patch  |  72 ++
 .../files/CVE-2026-82474-regression_p4.patch  |  34 +
 .../sudo/files/CVE-2026-82474.patch           | 616 +++++++++++++++
 meta/recipes-extended/sudo/sudo_1.9.17p2.bb   |   7 +
 .../tar/tar/CVE-2026-5704-regression_p2.patch | 165 ++++
 .../tar/tar/CVE-2026-5704-regression_p3.patch |  89 +++
 meta/recipes-extended/tar/tar_1.35.bb         |   4 +-
 .../xdg-utils/xdg-utils/CVE-2022-4055.patch   |   5 +-
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |   2 +
 .../epiphany/files/CVE-2026-118598.patch      |  39 +
 .../epiphany/files/CVE-2026-118599.patch      |  39 +
 .../xorg-lib/libfontenc/CVE-2026-109908.patch |  62 ++
 .../xorg-lib/libfontenc_1.1.9.bb              |   2 +
 .../linux/linux-yocto-rt_6.18.bb              |   6 +-
 .../linux/linux-yocto-rt_7.2.bb               |   6 +-
 .../linux/linux-yocto-tiny_6.18.bb            |   6 +-
 .../linux/linux-yocto-tiny_7.2.bb             |   6 +-
 meta/recipes-kernel/linux/linux-yocto_6.18.bb |  24 +-
 meta/recipes-kernel/linux/linux-yocto_7.2.bb  |  24 +-
 ...-by-zero-in-sds_byterate-for-zero-fr.patch |  43 +
 .../libsndfile1/CVE-2022-33065-01.patch       |  42 +
 .../libsndfile1/CVE-2022-33065-02.patch       |  55 ++
 .../libsndfile1/CVE-2022-33065-03.patch       |  31 +
 .../libsndfile1/CVE-2022-33065-04.patch       |  57 ++
 .../libsndfile1/CVE-2022-33065-05.patch       |  36 +
 .../libsndfile1/CVE-2022-33065-06.patch       |  79 ++
 .../libsndfile1/CVE-2022-33065-07.patch       |  45 ++
 .../libsndfile1/CVE-2022-33065-08.patch       | 178 +++++
 .../libsndfile1/CVE-2022-33065-09.patch       | 232 ++++++
 .../libsndfile1/CVE-2022-33065-10.patch       |  36 +
 .../libsndfile1/CVE-2022-33065-11.patch       |  32 +
 .../libsndfile1/CVE-2022-33065-12.patch       |  37 +
 .../libsndfile1/CVE-2022-33065-13.patch       |  52 ++
 .../libsndfile1/CVE-2024-50612.patch          |   2 +-
 .../libsndfile1/CVE-2026-37555.patch          |  78 +-
 .../libsndfile1/cve-2022-33065.patch          | 739 ------------------
 .../libsndfile/libsndfile1_1.2.2.bb           |  16 +-
 .../{apr-util_1.6.5.bb => apr-util_1.6.6.bb}  |   2 +-
 .../libssh2/libssh2/CVE-2025-15661-1.patch    |   1 +
 .../libssh2/libssh2/CVE-2026-66034.patch      |   2 +-
 .../sqlite/sqlite3/CVE-2026-50813.patch       |  48 ++
 meta/recipes-support/sqlite/sqlite3_3.53.4.bb |   3 +
 70 files changed, 3289 insertions(+), 825 deletions(-)
 create mode 100644 meta/recipes-bsp/grub/files/CVE-2026-103945.patch
 create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
 create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
 create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
 create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch
 create mode 100644 meta/recipes-core/dropbear/dropbear/CVE-2026-146431-1.patch
 create mode 100644 meta/recipes-core/dropbear/dropbear/CVE-2026-146431-2.patch
 rename meta/recipes-devtools/go/{go-1.27.4.inc => go-1.27.5.inc} (91%)
 rename meta/recipes-devtools/go/{go-binary-native_1.27.4.bb => go-binary-native_1.27.5.bb} (80%)
 rename meta/recipes-devtools/go/{go-cross-canadian_1.27.4.bb => go-cross-canadian_1.27.5.bb} (100%)
 rename meta/recipes-devtools/go/{go-cross_1.27.4.bb => go-cross_1.27.5.bb} (100%)
 rename meta/recipes-devtools/go/{go-crosssdk_1.27.4.bb => go-crosssdk_1.27.5.bb} (100%)
 rename meta/recipes-devtools/go/{go-runtime_1.27.4.bb => go-runtime_1.27.5.bb} (100%)
 rename meta/recipes-devtools/go/{go_1.27.4.bb => go_1.27.5.bb} (100%)
 create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-148636.patch
 create mode 100644 meta/recipes-extended/cpio/files/CVE-2026-66484-regression.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-dependent_p1.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-dependent_p2.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p1.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p2.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p3.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474-regression_p4.patch
 create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-82474.patch
 create mode 100644 meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.patch
 create mode 100644 meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p3.patch
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-118599.patch
 create mode 100644 meta/recipes-graphics/xorg-lib/libfontenc/CVE-2026-109908.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/0001-sds-avoid-divide-by-zero-in-sds_byterate-for-zero-fr.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-01.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-02.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-03.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-04.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-05.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-06.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-07.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-08.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-09.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-10.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-11.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-12.patch
 create mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/CVE-2022-33065-13.patch
 delete mode 100644 meta/recipes-multimedia/libsndfile/libsndfile1/cve-2022-33065.patch
 rename meta/recipes-support/apr/{apr-util_1.6.5.bb => apr-util_1.6.6.bb} (97%)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch

