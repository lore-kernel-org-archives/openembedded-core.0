Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21078.1795991656048377279
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 14:34:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=FPfZHp/l;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7087254f8f.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 14:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1795991654; x=1796596454; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=54MVDpx7fm0e7uT6daJ/4dE7+kmLzZP7lvXK7thPzg8=;
        b=FPfZHp/lzw4WtU/b5eqATXjhLM39b6faDn/LA9yLUt03HxprYOuitqiUt8luC8XxSJ
         lZMDMd+aWs1j28MsIYzccd9yxHDhoMRoeVfWLUq6QojTK9BraR9Doh2vKKD9xpQW8h0e
         2UjLMIM7PpvHTATjTjemMTodE+jKfQpZ0UDuY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991654; x=1796596454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=54MVDpx7fm0e7uT6daJ/4dE7+kmLzZP7lvXK7thPzg8=;
        b=tXdrmJOR32VaxgNa7wum52Bz5QLzf6Vxl5+njM9bmx+CRVaJLKH78pRjnDlnul+dQ0
         Cj+q/yx1TgaR+mkzEIUgZ5yJxOv4D/ksgl6Pd6Lb1bHzkBQVULoVo1rSgnT4Kt/2JNz+
         zrtjxaOXX6+AZPzqjtihLZF030CwXXcmwYqoA19BCwtNYCQVDJRMdXN5jZeDUeKzYt/n
         fT6dwUoB+ue5bPc94kUyoXDfwv97shHX7YPAGHhGHNXM4pKvkycys0iWsNo6rtvwTJ3T
         4muA+9G7suwsMzev5UGGVlqjVWivKLy11OhG9h3u09E7feNkI9CCOyHtUjvlXbAezNeB
         Qn/w==
X-Gm-Message-State: APuU4Z8e5G1nxPlb832BP3YMPeFQu7PigoKR0mZxHr2rNfz/PTih8VgK
	1aNWZMzav8IIw0eONKkvc1IrGT99NIyxOalTFd+V3cwZXF2BmZYVGSuelVnMIHHulA3k3it7Idm
	kwoQZs0A=
X-Gm-Gg: AZFdTZelxYMvCc1mtxWL1ZjrUhoFl0o+BwZ7eIzV1GdaL9J+SORk/CkaNq3sPChYxtk
	XdH5UXlFrvjEaCU3vB5GO7sA//yO8w1QcU018qB+iDEqHs2iTSFn1lTUyZZl7VNf8Ik3taQSEs3
	qYLrnigqA4Sy5l4dRlfT0LLDR37i2whFkV6L+VAQircfBygGzw7H7q/wghGJfrOJtdvZLhmo7KI
	wyy4qwdXnWhzQ3UJhF7uZOWQZBcLwyzLFiDNEBx07rAHbyQ1BiwE5CnGgROo0/7roWHst4Nz5Nn
	DoujAVqouB5F1wV6D+gwtjXp2P2e4xZbrDp2TvW5Tr2vQgXHyCL0Ab8n91u9QKcGworlqdyzH1q
	h4PbS9cEna8qH+fXWGxuQjeuWK7u8rETA2xB4MAc9KSN5MC7rGFJzqs9RZN7dJnpfqEeew9zAbF
	H9h8Wyn/l/o2JEcgf0U3qpJ9C8EL8Wu7QMN6PM1o+jsjaIjuj1qq84qKRdg+Ksk74WZ7hHXQf1w
	a7HLSR0ydgcztobaph+BE6sxPvMUqyQkEHWsp71m6WOl3ivanORsxwDiQQ2JjZwaenskdJ2pAbB
	qsUS9jopaUQjOF17jGDfL9ijeNlOlVEjmFk1+0+MGF9wqnkGCXclnFf0ug==
X-Received: by 2002:a5d:5f08:0:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4abf5b0a8fcmr56073573f8f.4.1795991654366;
        Sun, 29 Nov 2026 14:34:14 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:ae29:e6c2:9d28:81a7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm46002844f8f.19.2026.11.29.14.34.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:34:13 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/5] nfs-utils/bitbake.conf: Drop rpcgen from HOSTTOOLS
Date: Sun, 29 Nov 2026 22:34:05 +0000
Message-ID: <20261129223407.2976672-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129223407.2976672-1-richard.purdie@linuxfoundation.org>
References: <20261129223407.2976672-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:34:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251553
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
