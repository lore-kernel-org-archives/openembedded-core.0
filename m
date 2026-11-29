Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15297.1795968100485069080
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 08:01:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=HDPodYW6;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so66063535e9.2
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 08:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1795968098; x=1796572898; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=padzTvBEk/YMHOuBAHcdNisvp++UIXnSfpEjmM64h2c=;
        b=HDPodYW6nnu21WR62DMJ6lfwBAx4uSVAd3i2NQfM/6vY00VTvFoOwCqRGOYGl7pOP0
         OPgnzjrrPZdbDfjR8OqvnJr2CnV314MGJv2xTuN774tVAzoHCm334cyL/kPC0pJVWqxl
         ZqpZ8k1fV8iFEXdctNIiHiahgTbNwR9JtclAc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795968098; x=1796572898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=padzTvBEk/YMHOuBAHcdNisvp++UIXnSfpEjmM64h2c=;
        b=xj/nTTlhujhGckB2bsTowWPqAN+AfJXt+8qNIGJNgWLWRCBGIfz8NgPpuBJaGJfkDg
         sCtqNJBuQ1p17U7FvVATpzeQgVkAjEwF7lXcffol7iI7jAVTI3H8IcSSK6DFor6ZMWIG
         pyvMksYZocT7nrfCh2fX0kskINp86D3L8KIz62HVJbpdr3gkzDSz6bZBUZoz9p1s0GhJ
         8iHmDxe9Vo61NcXjA2ds65gS/sG+HJabOfKf9lcuYhO6JYbfRaTgK27ZJXBUYM4w4RrY
         9OKCAsA5ILUfPexH5q/Yo7f6K6uwdbBJ8ZaDh9qz15djb+SmLmDidSw4aarLQCVNqj1t
         Qf4Q==
X-Gm-Message-State: APuU4Z9t9q5c67/l4wlSk784wrYWS9eDwH/R17+cQTMQHSZz0GxoMW1Y
	yM70P731hJPayaCutDHTeHXXZgO8VHSWPrDxja+04B/rIEwlElaCpLOUGty4/OvmiLtwpZqaeDj
	tbX/7Iv8=
X-Gm-Gg: AZFdTZe+Wijw7RvOlRtGhTBnkBJgV5w1mFWxv2AIOm1dE9ypLG3N3iAg3OQvCcMX0H4
	2CjTCh4fOV+yr6L0EsubYlUjPqmHQdzYnMBS+gbZ6WiG8V4GDuwQR3Fk+91zXeAnjFhPr61IyPv
	QGm0cTKClp1YyBHsy9sPu1e8JJc8oE8qT7dfYiBWei67WGiFUWh9d1JQdyzjlmfTuX5xm31aVp1
	3U9NFuA/W9M86lB39fkTV3ag16PNWyJG14xHpBxqxNMLzqojBXruX5tjA60sWLSCt4ZA3+kIHO4
	ENXGhlBA2bRtiR4ufL8unFPyynGLB6bDR/A2ipdecfGBOWPtj/eS3mH3VUNJ4s//etbh2IJX9nU
	QdBeC5ym9Q7uN6XT5xIuV17Z6HC7p/GeG0GjSsfnong4UySyytRixypxOiUZF4gtvIfi19Fy4ZE
	EmCnXgD5YAIJWVpp9URXmWb8WGIbZmWTEoeOAZGv2icmB0c2xBlL7zEe2C2NvtKbPMhzMJIX8sT
	SFmrrvqt1VyxCUO9d6cV0ASfaSebNLp/pxxR7it7PZJqDwjGs67RzoGHV7QsdU92iwkQKTKpBUZ
	4bDfQpg8OlVLiRJZx+GcpWxVZyrjeedkQL3fmOtNsYeGPE9SH6KscfPqIA==
X-Received: by 2002:a05:600c:3555:b0:4a1:9663:7639 with SMTP id 5b1f17b1804b1-4bb8882907fmr636506975e9.34.1795968098437;
        Sun, 29 Nov 2026 08:01:38 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:ae29:e6c2:9d28:81a7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm705808645e9.9.2026.11.29.08.01.37
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:01:37 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] nfs-utils/bitbake.conf: Drop rpcgen from HOSTTOOLS
Date: Sun, 29 Nov 2026 16:01:36 +0000
Message-ID: <20261129160136.2845368-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 16:01:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251526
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
index 3860383fca2..53f027abe6c 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -535,7 +535,7 @@ HOSTTOOLS += " \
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
