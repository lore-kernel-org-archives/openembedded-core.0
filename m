Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5794.1798010200323553080
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 23:16:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=edFPSzbo;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so14266445e9.0
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 23:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798010199; x=1798614999; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SX/vdpLp5sHA+e5XSEU0HKyKh6f0S2aTcs7iFHctL7g=;
        b=edFPSzbo863pYU70tqmHOHvfut9cITwA5yVrfutKaBaTLh7eyHKSgst1vdQnlUnmP2
         jVsIrqnopAKOb1XoXcj0bMYFBAxrX7pre9ort1GhgK4ryVbXqlH07I2ES77uxIchNnXr
         RGCCO/v5pq1HYVlcaM8avAHhLLTHgDTws32271ln4TOpzU5NcCRo5IzmUPB5qxRf3P6/
         /6VVEZkrlY07G8OJdtupW90h0sT4m2/zLlLOLfFr+7R2sce3e+nFmxOtKyf94my5YknQ
         FoapBpH9c8eGyFFdS28tDD5gTXXm9I+PEDOe/wAVFLQTWxTWs1YDmkuCruIrkKvWlhBM
         83mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010199; x=1798614999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SX/vdpLp5sHA+e5XSEU0HKyKh6f0S2aTcs7iFHctL7g=;
        b=S0jDoU23zX28swHKZl2Ijb7yFJoe4H88F1aGHzGoCx6jrZPKEep1McWriprQ/O38UC
         aFYlew0Imv8krnkOOygnk/E06VbLmIRfn9PYpCXOMbI0ksjZytoeuLerfuLqkTgoHi05
         cM63Q3ew+8jww7jElnMQiY/ot5UImrLfZrJzF6W0wWM/BToZ30FWJZ48NAPPl65W4Ubb
         LaLyCBWsH7elLOs5EOC1zs/zDph2fY3Lwn06pQzThE4wjAg1O1z0A4WZl0QYv2eQV6lK
         e/lhl3ZsqqyqAkeF3TI86gecDpIprqj6ExOF/AloWhEafw64+W91JDnlnsmsinH//25p
         F+Rw==
X-Gm-Message-State: AB4q+uESriimkU+IiETplwO8pVGtYySP9a2dfxG8/WDGrNLjm7tfvsiw
	Gpe3uMFzt7V1WBf2S229Ev3luiVGPA6egbVNEDWRpzFEmQW0POCc7LBQIEPW8sWQZKpmkKyy0/u
	0Vev0CUs=
X-Gm-Gg: AZFdTZfeZkuEy9504OYxdjRW6CagoFu46AAnjUTrXQUY7tyFcdUyVo3pKmpYjmR/a5r
	zcupOh3kyxtNNImdKIRSZoJS+U0u6+tq42U4eB3cFPgE0Z06+l7lJNbNfNi0ktGBHZQLN84dWHS
	Q9l7Yg+ON9b0BUHECIXcY47iwR24BOYkj29M94MeLZYECDqhz8+uZaQOv+dnXyrtBIKCN9Tjn2C
	Tr/Z5q0TYFC8p6E0+tbP38X8eIb0dv084U9EK8RfqDJkOOER596VqPnPPF7WE63mgYz9SoU9ljH
	hTsBmjxkD24lo1zeIc7vNFYcTo1tq2qcj65vyHg17pARWHyGdbgW0zGJKyGWCpThtclYW9dmXDM
	SMMlsNTntcSQpSw4DBmglKs3bjW+0CRcCB/8aMbwNzTww/7XY+5VCbWfD3g3/Ln6e2rPr4+i8Eq
	odWyBBY+qiu/vtR4Y8ZJDPA5aJnCeKPqVf3SRIjMnZA/mT1YpuOLeYsii0jJd5bb7EGjPN7x44j
	S9atsOJ3NVdMKRfcf5iDYhhMCDzBS9yi2zZtBZopxr9Ob53F4F/n9zD87lP+KZiNTC+csNul1ie
	lWH5p3H/r8fZu9qAaCFUZAQr0fCmNXB3NmrR/Y6Jp5Nshc0LFQcJ+7hs0EdQ3b+Nx/7JA5cpJjE
	YEeKH/J8z0MNsSx7MW/O6sDxOJrND2Tw8pjLHOAL/xNKgqmFYkA64ZDOsKfljH8q0fRMcnWo=
X-Received: by 2002:a05:600c:638f:b0:4bd:cbc9:5205 with SMTP id 5b1f17b1804b1-4bdcf8bea62mr76668095e9.32.1798010197289;
        Tue, 22 Dec 2026 23:16:37 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm342982425e9.11.2026.12.22.23.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:16:36 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
Subject: [OE-core][blacksail 00/34] Pull request (cover letter only)
Date: Wed, 23 Dec 2026 08:16:33 +0100
Message-ID: <cover.1798009824.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 07:16:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253581
Content-Type: text/plain; charset="utf-8"

Those are the patches from the last patch review:
https://lore.kernel.org/all/cover.1797898656.git.yoann.congal@smile.fr/
There was some patchtest issues but those were not critical:
* @github_user mention in commits from the kernel logs (known/accepted issue)
* False positive "CVE: missing tag"
* Missing SoB in patch on cherrypicked commit from master: those will to
  be fixed on master first, then, the fix backported later.
=> I think this series can be merge.

Passed a-full on autobuilder:
https://autobuilder.yoctoproject.org/valkyrie/?#/builders/29/builds/5365

The following changes since commit 0233fe4d405efeef80f8559bafd0c1f2a3b77010:

  oeqa/sdk/cases/rust.py: Expand test to verify cargo build builds for target (2026-12-09 16:45:21 +0100)

are available in the Git repository at:

  https://git.openembedded.org/openembedded-core-contrib stable/blacksail-next
  https://git.openembedded.org/openembedded-core-contrib/log/?h=stable/blacksail-next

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

