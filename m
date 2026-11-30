Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34824.1796052431036029884
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:27:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=WwPEr3yc;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so109226085e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 07:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052429; x=1796657229; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=54MVDpx7fm0e7uT6daJ/4dE7+kmLzZP7lvXK7thPzg8=;
        b=WwPEr3ycpfmVzUS8gTMLPf+Dac6YS0GPhs9Mr0YVtHw5KIrKTDYyxbrTZTVpD5XFLs
         3qLXVQsYJb3KFVUtB2/+EbyGTwvJfBSx3VqRrNcGmOyINHN9x1diEFz2Qh18C7ht6MjH
         I9re+3cVGQJALG4KgPI5FAOQ/MTUSx6GT78Ww=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052429; x=1796657229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=54MVDpx7fm0e7uT6daJ/4dE7+kmLzZP7lvXK7thPzg8=;
        b=iiE6w3Jn4U2KjXS8vsISeN4vrncb8ZsqbHw3CDzBadm7yYUQWI/nYFtL0s0FZuPyDR
         T8xn/JX+gcOlGw4HZR3ekG0pKUNaY3cgxsFFNFIjXKljSfdSRO4JOliFEXgt/uiNVkzt
         0EKZ8AlkXrqGwdFcVsLUDSFHpuZE0DpHEAh39BOHoYuR8RLVYEhuSEbTr6A1h5BtSPhJ
         jP0CfsoGZARiE9sZ60BW8iEd5qHQ8/NdTtaIxh1mr68htvC5CkhyvnECiNAt0+KknXdS
         Ogu5bRNzZP6r4uoT3BlzJ1DHyR+V9gt5R/BIOvQ5Vgsff5nTaEBJQ2LprvWO/dTAQsrM
         rXKQ==
X-Gm-Message-State: APuU4Z8wpHS9R4EBf+Xc37nnTzlj6byMta0ScUbBx9HvhemXb4ySIc23
	HwPDN8VfVpGXGJ1TyxkyiJraJDPgwHwx61B8RPWu/QoP7rV6t3dRiQG6x5h16CxbtZTMf8aW7pE
	oZM03DRU=
X-Gm-Gg: AZFdTZcEtLjGHsjGL2eYAn/Q3g9y6fWJPHZRSVH/GE+fRW8oofG8Zq5lsIDxDZXIFYv
	bJ7oCBnG4nkZGzH36pAnyVM7PgVuF0oqiEQ8Tupws+Y7Im7bObHppZa5/hzmRvJgzbWw4xNNTxW
	nSbXNVJE+CnWG9K8iQQPEQERtVIUUmpqfRLhehwu9xbtVFG0uBOl+4KgR6aFTwy2lzXzRrU6nhc
	4ETRSEld+Q93ao9QLXTCuS5gylByxfWKlsQeU9DOPAznzRvqYCR5siXXlpOmRLxEW2LxpAWwOlH
	vvwLerWhlGXGWDA7UlDRBsW6HcheLJg5a2+TUWKtHJTOdthbWoWDlDPcpTBEHa8QmHNoVdRzrY2
	2cQCEfV5eySY2UDBhvTknk0ZF8JiJJkcqrOGJGinLJRX6PYNhVnLdBchffIwX9+b18XcQY1PZDS
	+7P3k8t2BCJBVr9NrgIdsfmsN9K9aZdoQYdvUSvmySeXK9PYYYUSJ9SVSHZAnIlySpo8x8vp2/J
	BUG5kmfMHQiL30g7IiuPK2YWqe/OGqy1DOiItg7KBk9OJw8wknH53/26H5sZ2bMqaAoWmqcaJeU
	4XpNhqSx2mpvh6Cr1aQ22igtLYhChaI14wqmRep9T+nzgU3LoiWqhBK0vA==
X-Received: by 2002:a05:600c:6383:b0:4bb:c483:ec9c with SMTP id 5b1f17b1804b1-4bbc483eda4mr76537795e9.1.1796052428904;
        Mon, 30 Nov 2026 07:27:08 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1704014155e9.4.2026.11.30.07.27.07
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:27:08 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 03/16] nfs-utils/bitbake.conf: Drop rpcgen from HOSTTOOLS
Date: Mon, 30 Nov 2026 15:26:51 +0000
Message-ID: <20261130152704.3471590-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
References: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 15:27:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251612
Content-Type: text/plain; charset="utf-8"

rpggen can be built and provided by rpcsvc-proto-native so we no longer
need to have it from the host (where it used to be part of glibc).

Drop from HOSTTOOLS, add a DEPENDS and switch to using it form the
native sysroot.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/conf/bitbake.conf                                 | 2 +-
 meta/recipes-connectivity/nfs-utils/nfs-utils_3.2.1.bb | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 795c220a8e5..6fce0bf41b6 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -534,7 +534,7 @@ HOSTTOOLS += " \
     fgrep file find flock g++ gawk gcc getconf getopt git grep gunzip gzip \
     head hostname iconv id install ld ldd ln ls make md5sum mkdir mkfifo mknod \
     mktemp mv nm objcopy objdump od patch perl pr printf pwd \
-    python3 pzstd ranlib readelf readlink realpath rm rmdir rpcgen sed seq sh \
+    python3 pzstd ranlib readelf readlink realpath rm rmdir sed seq sh \
     sha1sum sha224sum sha256sum sha384sum sha512sum \
     sleep sort split stat strings strip tail tar tee test timeout touch tr true truncate uname \
     uniq unzstd wc wget which xargs zstd xz \
diff --git a/meta/recipes-connectivity/nfs-utils/nfs-utils_3.2.1.bb b/meta/recipes-connectivity/nfs-utils/nfs-utils_3.2.1.bb
index 63d68d63769..dbbd93eeda6 100644
--- a/meta/recipes-connectivity/nfs-utils/nfs-utils_3.2.1.bb
+++ b/meta/recipes-connectivity/nfs-utils/nfs-utils_3.2.1.bb
@@ -8,7 +8,7 @@ LICENSE = "BSD-3-Clause AND GPL-2.0-or-later AND MIT"
 LIC_FILES_CHKSUM = "file://COPYING;md5=95f3a93a5c3c7888de623b46ea085a84"
 
 # util-linux for libblkid
-DEPENDS = "libcap libevent util-linux sqlite3 libtirpc libxml2 libnl"
+DEPENDS = "libcap libevent util-linux sqlite3 libtirpc libxml2 libnl rpcsvc-proto-native"
 RDEPENDS:${PN} = "netbase ${PN}-client"
 RRECOMMENDS:${PN} = "kernel-module-nfsd"
 
@@ -49,7 +49,7 @@ EXTRA_OECONF = "--with-statduser=rpcuser \
                 --enable-uuid \
                 --with-statdpath=/var/lib/nfs/statd \
                 --with-pluginpath=${libdir}/libnfsidmap \
-                --with-rpcgen=${HOSTTOOLS_DIR}/rpcgen \
+                --with-rpcgen=${STAGING_BINDIR_NATIVE}/rpcgen \
                "
 
 LDFLAGS += "-lsqlite3 -levent"
