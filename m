Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.50482.1797861804969920796
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:03:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0gFSCu4x;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b7839816d1so6815218c88.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 06:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861804; x=1798466604; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bfMKHxbsZwPoWHVl6iEGlWExhjBRb2NQ3VhzYmowPuw=;
        b=0gFSCu4x/Uq8dpVTBTOh7a/A1D5ZZadqGVa4tmfmHKfsGWJVqztl81vRAzXicXdq8q
         h/BhSDiIn2BXc1Mif/67BOKPrFz8yvmF6gifeNazLAGIqOBjbNrzg/PdCCBZsMsEyP9s
         2c1P6deVFq5zqlNZrtTGbqW0QbpiVB7tReBOR6rTef+JJKUOZrakuyo4FT1Ow20P6zzJ
         CvPQqVwegyIgCC9c5ee365hUp7AbQL5u8hRyqCZ4BgUNhkOh7MnPmRpR7JT/cYVXtZIB
         +/hX4KAIvFlkC/qqTzOkQbiamjBDqf17zLtOq7ZqLZuxYa555qOB2CLw9nxH0TNb1N2a
         nGgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861804; x=1798466604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bfMKHxbsZwPoWHVl6iEGlWExhjBRb2NQ3VhzYmowPuw=;
        b=cLoOU2MvIegBssqa9shqoSI/EyqpLserBljxUH/925viuZZC+fsfTEPjL6lKH6DViu
         mhVJ/299uEp6GWmH+mOkkGc5icxECeCWW0cSX8T5Kj2ItBNmJlbcJfrPCVK/jDTswK8h
         IzJpVs+Rh0wNG0cw160j+fkrWh5H47pC2h/o4hZMRqvuNVwTmbKuSLKKjB6l4+R5qUUU
         MHcVeQvOyarS1H1QM2oUFvkR7eHsHOspM6U8siy9UG7BuYMXjGtqIvoPvWNCtiEr7mvS
         f9fWqfHQz9dkRqCi2Q+RUJFCDXQzgLV2pEX5j4JMhfmR2a5P/ImOgby91vktuThHGElv
         Stjg==
X-Gm-Message-State: AB4q+uFyTDqM+ev1ueViMaD/3C4zfL3NgqzJsYIpYCFAqdbS3536yg0N
	/0mYpIURfyCH+5XsDqSn+O2hyKJe/6EP6YU5MIOXapdkCYT8ZM+8U6f0Ew8HCreN
X-Gm-Gg: AZFdTZcXDzCx8+7peaqFcmRbf7QviaAvnSUVR8+DkXTUq3sn9SAklGyKFQdiwaNU4bU
	UN8n+Wb5sGlnmgaI/7WCRVH/t8bJxwtAntTmy/05tVoB/I5OO3cNc0QjS/eRVzxe2NnBgGsadOr
	v6oiHcgxjpbQ/oO9URkq+buhTEUsJfDcansrrybHOqAIcp3NOCiwMpPFMEzT2dSqxVbZdyZQzh6
	JychNp/umTA5SQd2427Oetu7qaCyJXNhnn5rMEMBOAwO+xqn1FU4l40HACgISUr7/+bdRZQyQ5A
	areUTq/hh3XhsU/rGCwbK2UG4iyaLWexzpBkOZMf6t7U/GkZvUKdapM03EsA8qjpvLhOJHz3UDo
	XuRMp16W/QNil/BYJ6PQi3GtPVIQlVcwAfmPSPsmU2Oi1be92BkIRY5AkL/2RpNA9QyZI1ectDU
	AOa3zh8YLvGI8wW5JAfGJsqxK+x4lG6ve6OgSFjWgNXfw1qI7kp6bapda3/niKQuBweXjzguxxR
	82CrmiLH1FMaid+GrsE5wQuNLMrZe2BBuKwgL5KLdCVS/RL6RycevWD1hdxGJGlOdrwApp1yBlZ
	5zG/pGGFhIDgTfBEHAS3Dxeu5XsCGT8hmqny1NZLF+BJGuImehwHwL0VIeVxvnvsflqovu5P
X-Received: by 2002:a05:701a:8157:10b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c1498d64b2mr7382256c88.4.1797861803517;
        Mon, 21 Dec 2026 06:03:23 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm26751955c88.10.2026.12.21.06.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:22 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH] libxkbcommon: upgrade 1.13.2 -> 1.13.3
Date: Mon, 21 Dec 2026 23:03:11 +0900
Message-ID: <20261221140310.2297415-2-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:03:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253471
Content-Type: text/plain; charset="utf-8"

This release fixes use-after-free bugs in the reference counters and in
xkbregistry, and rejects ill-formed UTF-8. Drop
0001-tools-Fix-info-on-macOS.patch, which is part of it.

License-Update: an ISC notice was added [1] for
src/utils-checked-arithmetic.h, which the library has used since 1.10.0,
so add ISC to LICENSE. The DEC notice is now identified as HPND [2], and
a utf8proc copyright line was added to the MIT notice [3].

[1] https://github.com/xkbcommon/libxkbcommon/commit/9c207b3d4df3f7fdc496cbba29b53dd8af119af3
[2] https://github.com/xkbcommon/libxkbcommon/commit/c9399e7d094b442c8cba3334b454fad98aa1055e
[3] https://github.com/xkbcommon/libxkbcommon/commit/a7aa1971350b95d4ce04a6817da9f90e32cf49ff

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---

Notes:
    Tested with testimage of core-image-minimal with xkbcli and
    xkeyboard-config added, on qemux86-64, qemuarm64, qemuarm, qemuriscv64
    and qemuarmv5: ping, ssh, and a local test that runs xkbcli info,
    compile-keymap, how-to-type and list. libxkbcommon-native builds too.

 .../0001-tools-Fix-info-on-macOS.patch        | 40 -------------------
 ...ommon_1.13.2.bb => libxkbcommon_1.13.3.bb} | 10 ++---
 2 files changed, 4 insertions(+), 46 deletions(-)
 delete mode 100644 meta/recipes-graphics/xorg-lib/libxkbcommon/0001-tools-Fix-info-on-macOS.patch
 rename meta/recipes-graphics/xorg-lib/{libxkbcommon_1.13.2.bb => libxkbcommon_1.13.3.bb} (86%)

diff --git a/meta/recipes-graphics/xorg-lib/libxkbcommon/0001-tools-Fix-info-on-macOS.patch b/meta/recipes-graphics/xorg-lib/libxkbcommon/0001-tools-Fix-info-on-macOS.patch
deleted file mode 100644
index f63a5c7364..0000000000
--- a/meta/recipes-graphics/xorg-lib/libxkbcommon/0001-tools-Fix-info-on-macOS.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From c34f1edf1a22b584a8d554117a9b64985ddc04b0 Mon Sep 17 00:00:00 2001
-From: Pierre Le Marre <dev@wismill.eu>
-Date: Thu, 12 Mar 2026 13:01:16 +0100
-Subject: [PATCH] tools: Fix info on macOS
-
-Alex: this also fixes failures on no-x11 builds.
-
-Upstream-Status: Backport [https://github.com/xkbcommon/libxkbcommon/commit/75b7da3f8698b3482ba6b11f3835561a3efb6a29]
-Signed-off-by: Alexander Kanavin <alex@linutronix.de>
----
- tools/info.c | 16 ++++++++++++++--
- 1 file changed, 14 insertions(+), 2 deletions(-)
-
-diff --git a/tools/info.c b/tools/info.c
-index faf0cf75..4c4f0aaa 100644
---- a/tools/info.c
-+++ b/tools/info.c
-@@ -86,8 +86,20 @@ main(int argc, char **argv)
-         { "XKB_CONFIG_ROOT", DFLT_XKB_CONFIG_ROOT },
-         { "XKB_CONFIG_LEGACY_ROOT", DFLT_XKB_LEGACY_ROOT },
-         { "XKB_CONFIG_EXTRA_PATH", DFLT_XKB_CONFIG_EXTRA_PATH },
--        { "XKB_CONFIG_UNVERSIONED_EXTENSIONS_PATH", DFLT_XKB_CONFIG_UNVERSIONED_EXTENSIONS_PATH },
--        { "XKB_CONFIG_VERSIONED_EXTENSIONS_PATH", DFLT_XKB_CONFIG_VERSIONED_EXTENSIONS_PATH },
-+        { "XKB_CONFIG_UNVERSIONED_EXTENSIONS_PATH",
-+#ifdef DFLT_XKB_CONFIG_UNVERSIONED_EXTENSIONS_PATH
-+          DFLT_XKB_CONFIG_UNVERSIONED_EXTENSIONS_PATH
-+#else
-+          ""
-+#endif
-+        },
-+        { "XKB_CONFIG_VERSIONED_EXTENSIONS_PATH",
-+#ifdef DFLT_XKB_CONFIG_UNVERSIONED_EXTENSIONS_PATH
-+          DFLT_XKB_CONFIG_VERSIONED_EXTENSIONS_PATH
-+#else
-+          ""
-+#endif
-+        },
-         { "XKB_DEFAULT_RULES", DEFAULT_XKB_RULES },
-         { "XKB_DEFAULT_MODEL", DEFAULT_XKB_MODEL },
-         { "XKB_DEFAULT_LAYOUT", DEFAULT_XKB_LAYOUT },
diff --git a/meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.2.bb b/meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.3.bb
similarity index 86%
rename from meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.2.bb
rename to meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.3.bb
index 45e1352761..6aeca52fb1 100644
--- a/meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.2.bb
+++ b/meta/recipes-graphics/xorg-lib/libxkbcommon_1.13.3.bb
@@ -2,16 +2,14 @@ SUMMARY = "Generic XKB keymap library"
 DESCRIPTION = "libxkbcommon is a keymap compiler and support library which \
 processes a reduced subset of keymaps as defined by the XKB specification."
 HOMEPAGE = "http://www.xkbcommon.org"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=70eff33050c59f900f5b83275dcf1211"
-LICENSE = "HPND AND HPND-sell-variant AND MIT AND MIT-open-group AND X11"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=3d18eb0d37827b803e36fb11c3243d88"
+LICENSE = "HPND AND HPND-sell-variant AND MIT AND MIT-open-group AND X11 AND ISC"
 
 DEPENDS = "flex-native bison-native"
 
-SRC_URI = "git://github.com/xkbcommon/libxkbcommon;protocol=https;branch=releases/v1.13;tag=xkbcommon-${PV} \
-           file://0001-tools-Fix-info-on-macOS.patch \
-           "
+SRC_URI = "git://github.com/xkbcommon/libxkbcommon;protocol=https;branch=releases/v1.13;tag=xkbcommon-${PV}"
 
-SRCREV = "d1442aaa6b635551182e83c3b55037f4c118c962"
+SRCREV = "0d62b9dd1598fae61c7432501ee038446a4f9cf8"
 
 inherit meson pkgconfig bash-completion
 
-- 
2.53.0

