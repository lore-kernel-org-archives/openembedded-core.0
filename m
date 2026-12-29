Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3577.1798537472471334210
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 01:44:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wNtLVue4;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: akashsrocks1234@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso125562eec.0
        for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537472; x=1799142272; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WJn0cUpNfCVMiPHk9Mhvy+4yRzOc+UAopc7bY2ya6vo=;
        b=wNtLVue40R/QREukoe4CY3rZX5LtmUQ/VDZSJCIWMTREJsdxs18738+Bdju3AKxtdS
         N4FzdkvMRd0PmJS2JuBeZjPQpppezjCdL1WA3QetoZmmoYjIZTMxB73/8AMqMHGk6kVR
         1LDWj8jqG8AAMRHk6bPgEfN2zzK0ucPS039Z2kIwnXt4ED8TLHdZ3n8scGpiH5Winhr0
         IUTB5CuG2L9EPyTUrxwc91UdE/xTbhiuFQXiY1r0s8LpL+HJtmSFQDzhMiJdutzkdR9n
         lNKej98vd/HKAiHKLcfPiyVhTQC4Gm+bg9IDynKGD7pRGMpeABSGRhMMEaQ+6dTO8MKn
         pDmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537472; x=1799142272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJn0cUpNfCVMiPHk9Mhvy+4yRzOc+UAopc7bY2ya6vo=;
        b=FWBCSPNeE8JzZ8a/zUXtzf4jEiq+9Y0778dACmtW+igFjfoOFHa/EqxBB8CCRHDglO
         w6uf1wzZazKLbxfjS7TW2+4L4Smbm6q4WRnPPrNoTe4TDZlRyYyXsxQysNtVrT7qSRR0
         hStxJrKMlGMTMwomgoKVQLZ9lQXtwB12M+oq3CN51Xojh0k/wQ45YpgbOIUGB6269cPS
         MsdRvtqqe6/Eebva9TSWxqalfYemmkdO6HqQdgoNdm1wFKULPUcGLtUSJoQ408G9j1BB
         ElY6re4xqX1lrZhl/7Ok0qCLpPmMhqcaAXIG9Z+SmFEUH6XdTiTIg6j+uZFxVSsrG7OW
         m+mQ==
X-Gm-Message-State: AB4q+uFM/C/wB3+9rt0yAQVB0+t48KZIR3ciLa+fF28+rWI+gGH5DEto
	1XBWWBZq8y2DYUBRz7Brg86r9qZ8byC13hjIp9rINYODpqVWp2ijWCe4kFFxNhhH
X-Gm-Gg: AZFdTZdgiOW2uaq1is+n6jxx0OWvCZy2tgtPo9oUhsAigPXNctZfxtEpi1xtj0bftMW
	fKHPykvo53o6AgDdA/7d4KUZ7+Q1a1npha7XbhnzXa7r69QZLOct4LfsM3DE0a0cI8W44x5NhS5
	5O2k4JN3zzOGqf0zd7EV4NPopqEYH39nxJ2R0PW+PI5srgwW+gde44oh8pCJFbfNLBtZauS+uB9
	EagEXzPMNiWEiRwFRwG5taqxgOx4VA/DMYJnUgIaruS/3gGvQVkVGCD+ENKMiW+esbkGAbtVnKe
	4N+rFnXam+VOoaoqD0tdCzNLf5qAp68zN7QoxrUxDXGuj504//cSmhrQDTGgQazuJZeZvska7og
	NNWvRkLI/9cQxxMX4cMT7yLFeckH3b/xVEpAJ6qtbkaoPyEmY2jJqsR3MoEKNFqjb0vcshR6pXt
	ouXnif9dEeSwR4dkO0ohy8hfFovvcE3Nf/EoSPxeuqVIKBoNuuR+mbl02rktG0p9J43YZGtRcSN
	tC9nECTa3EoH6e3bh6x1IL5kICa7bMSqDZCyVAo0e5OvRzxFZRT9J9c+lF/6IxThvIThSScD3So
	CQZ9NKKILs/S6eh3XmsxUoRtVVIn+NI4qhUWVqy2p/+gaFFfWdsrBPHoFHcakHwwbWjd4kF+UM/
	p/PX33Ws=
X-Received: by 2002:a05:7301:4195:b0:375:50d9:474e with SMTP id 5a478bee46e88-38b148088dbmr38712678eec.4.1798537471669;
        Tue, 29 Dec 2026 01:44:31 -0800 (PST)
Return-Path: <akashsrocks1234@gmail.com>
Received: from akash-ms7e56.. ([49.207.148.130])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm55957650eec.11.2026.12.29.01.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:44:31 -0800 (PST)
From: Akash Suresh <akashsrocks1234@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Akash Suresh <akashsrocks1234@gmail.com>,
	Xiangyu Chen <xiangyu.chen@windriver.com>
Subject: [PATCH] grub-efi: fix --hint-efi usage in embedded config
Date: Tue, 29 Dec 2026 15:14:08 +0530
Message-ID: <20261229094408.144482-1-akashsrocks1234@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 09:44:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253786
Content-Type: text/plain; charset="utf-8"

The embedded grub cfg currently passes $cmdpath as a hint to the search
command:

    search --file --set=root --hint-efi=$cmdpath /EFI/BOOT/grub.cfg

$cmdpath, however, is not a valid hint, since 'search' expects a bare
device name and not a directory path. Furthermore, the device prefix in
$cmdpath is enclosed in parentheses, which results in an invalid device
name being used. The hint therefore fails silently, and search falls
back to grub_device_iterate(), which looks for the search key on each
device in order of enumeration.

For example, booting a live image on a machine with a pre-installed
system can load the installed system's grub.cfg instead, depending on
device enumeration order. The relevant state variables are then:

    cmdpath='(cd0)/EFI/BOOT'
    prefix='(hd0,gpt1)/EFI/BOOT'
    root='hd0,gpt1'

Debug logs (debug=disk,efidisk) make the error visible:

    kern/disk.c:grub_disk_open:306:disk: Opening `(cd0'...
    disk/efi/efidisk.c:grub_efidisk_open:501:efidisk: opening (cd0
    kern/disk.c:grub_disk_open:391:disk: Opening `(cd0' failed.
    kern/disk.c:grub_disk_close:409:disk: Closing `(cd0'.

Fallback iteration then looks across devices:

    [...]
    disk/efi/efidisk.c:grub_efidisk_iterate:432:efidisk: iterating hd0
    kern/disk.c:grub_disk_open:306:disk: Opening `hd0'...
    disk/efi/efidisk.c:grub_efidisk_open:501:efidisk: opening hd0

This happens because iterate_device() builds the final path as
(<hint>)<key>, which would be '((cd0)/EFI/BOOT)/EFI/BOOT/grub.cfg' here.
grub_file_get_device_name() then takes the content between the leading
'(' and the first ')' as the device name, giving '(cd0', which no disk
driver accepts due to the leading '('.

Booting from a disk like 'hd0,gpt1' leads to the same
issue, as the device name becomes '(hd0,gpt1', and find_part_sep()
splits it at the comma, leaving '(hd0' as the name. This is again
rejected by all disk drivers.

As the grub-efi recipe doesn't include a device in the -p prefix, GRUB
initializes $root to the boot device in the same function that sets
$cmdpath (grub_set_prefix_and_root()). Saving this initial value and
using it as the hint allows GRUB to check the boot device first, and
fall back to device iteration if /EFI/BOOT/grub.cfg isn't present.

Tested with qemu, by attaching multiple disks containing
/EFI/BOOT/grub.cfg.

Fixes: 42b530581f ("grub: update search parameter")
Cc: Xiangyu Chen <xiangyu.chen@windriver.com>
Signed-off-by: Akash Suresh <akashsrocks1234@gmail.com>
---

Notes:
    Found on Wrynose.

 meta/recipes-bsp/grub/files/cfg | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-bsp/grub/files/cfg b/meta/recipes-bsp/grub/files/cfg
index 8fe1a8d0c7..d23b6e421c 100644
--- a/meta/recipes-bsp/grub/files/cfg
+++ b/meta/recipes-bsp/grub/files/cfg
@@ -1,2 +1,3 @@
-search --file --set=root --hint-efi=$cmdpath /EFI/BOOT/grub.cfg
+bootdev=$root
+search --file --set=root --hint-efi=$bootdev /EFI/BOOT/grub.cfg
 set prefix=($root)/EFI/BOOT
