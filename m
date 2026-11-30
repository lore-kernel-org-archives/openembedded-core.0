Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34825.1796052431854885108
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:27:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=dSSVmLmP;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so109226355e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 07:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052430; x=1796657230; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=irfj7HHuWVM0l6EtUHw6Krbg+KczgXsAkd99N7N8DrA=;
        b=dSSVmLmP6j/cslDNOhBtkiOU5A/A8g/9O4RR+DMKx3s9x44Sftcyto8I/Ca8WSPQwu
         me3bI/2AYLi6PT3Hh2rOpe3FGz/MA+dIBxGr5+uOh+DB3RFk4Py1kuNVYspOamzBInO1
         OFd6vikJJnE8Z6pEqrzRjPWA86y75ljDoKi6g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052430; x=1796657230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=irfj7HHuWVM0l6EtUHw6Krbg+KczgXsAkd99N7N8DrA=;
        b=F9VbZrxnP2o0hwxdAZOqJ0qPeJCVvE8rV3r6LDyec+HH09GCw67kfnzQNhrn9np6+X
         kMvWzuXwC+njAdNkNUTDB8MNbbdmWS/qvjNILhxndSZU+zsBUbO7XyybcL0B/CWlg+ne
         gTYs23Efd2lNej7/OLWzInN3gvnU1+8TOgcHKNxTt8bEHXy173jeKdRqJr+FErXaXuGN
         vLEma2o1GXKVG2hVdxVInvRM5oHxKOeg6pvvyPEz/Ys/4953PN2XvDqsKhnQ8rPp5I3M
         LMEa8zglM/2Hmu0JMXdGWnh7of5Qf/vZwP1NeGpaEDsm0J4CVMPBiOuE4dJ+E2Ds7mMs
         A+Zg==
X-Gm-Message-State: APuU4Z/kU5qZKuXd6e9pYvLV6X8z+Fg0RkZbQVzoKAKIOQ3EzLWXHKyI
	duZ4gDA0Mh4xu+PCwhv4Yy/ggfWob0BNIHiCjOch/ZK8S+LPvrnz4yZZYwL3NeytwQR+bEiGXDY
	Qj9KxV8M=
X-Gm-Gg: AZFdTZebH2zGtWowIBuCbm5DreNbBzXMbP+Qr6q8g7aDJ6SJuf7iaChuY42+28UeJgh
	Sf5/QVzNf1XasZh0C46F8m7o0WWikpKC9/0yncblyBrIDL7RHfuoEnmJpKPA2ghbT7pGmn7Xg6L
	dbBAljtV+GgqW3BVNgruEWSBdke1xzYanx0b+xWXk/wEJLplKJshYPMyseJ5mHhiagbgYZmrZv2
	pvjMF5DesYB73gMosqzo3wZL/7RXaqmwUExx0kwzUwN7eaXZN0mWBAUS++P1nDyRAgMkIivPgC8
	VWPAs454L9wq6NwrlNzM6t9EsgSFkMrs6cQoDF72Ek9mHNYLwXALLVYpVb87NFKQjwXrgAlgaCj
	LVyEpyWOO1vh4rxnMMLRrG0at1A+KVisA4KhGRn3B0uhTvlwj840GeghBgR1FL3OMZT9UmBc0s/
	im12h61pKLruoSztwLiv+GY4FxG8TrKLbZ8yLj7vat1F6bBQLQU6mQZIObc4unSSK3G6RjQDdHM
	Lkf2yF1wpy6naMSQwDLaMbMZfeUvOqOwJRm1v55yjwRZUzzuBQVnptTyewb2kH6Z1Y3Sw075qAS
	pAEY6r9geY8VpiPmcYDpf/e+7TBkas5it6s/Kpea447rI6LnjORihHiGWQ==
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr733722345e9.24.1796052429932;
        Mon, 30 Nov 2026 07:27:09 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1704014155e9.4.2026.11.30.07.27.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:27:09 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 04/16] bitbake.conf: Merge basic HOSTTOOLS from coreutils/gzip
Date: Mon, 30 Nov 2026 15:26:52 +0000
Message-ID: <20261130152704.3471590-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
References: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 15:27:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251613
Content-Type: text/plain; charset="utf-8"

We may as well just list things from coreutils in HOSTTOOLS out the box.
Since we have and need gzip, zcat is also effectively free too.

Therefore merge the lists for cleanliness.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/conf/bitbake.conf | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 6fce0bf41b6..4cb4f9f9c6e 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -532,20 +532,17 @@ HOSTTOOLS += " \
     [ ar as awk basename bash bunzip2 bzip2 cat chgrp chmod chown chrpath cmp comm cp cpio \
     cpp cut date dd diff diffstat dirname du echo egrep env expand expr false \
     fgrep file find flock g++ gawk gcc getconf getopt git grep gunzip gzip \
-    head hostname iconv id install ld ldd ln ls make md5sum mkdir mkfifo mknod \
-    mktemp mv nm objcopy objdump od patch perl pr printf pwd \
-    python3 pzstd ranlib readelf readlink realpath rm rmdir sed seq sh \
+    head hostname iconv id install join ld ldd ln ls make md5sum mkdir mkfifo mknod \
+    mktemp mv nl nm objcopy objdump od patch perl pr printf pwd \
+    python3 pzstd ranlib readelf readlink realpath rm rmdir sed seq size sh \
     sha1sum sha224sum sha256sum sha384sum sha512sum \
     sleep sort split stat strings strip tail tar tee test timeout touch tr true truncate uname \
-    uniq unzstd wc wget which xargs zstd xz \
+    uniq unzstd wc wget which xargs xz yes zcat zstd \
 "
 
 # Link to these if present
 HOSTTOOLS_NONFATAL += "aws gcc-ar gpg gpg-agent ld.bfd ld.gold nc pigz sftp socat ssh sudo"
 
-# Temporary add few more detected in bitbake world
-HOSTTOOLS_NONFATAL += "join nl size yes zcat"
-
 # Used by bzr fetcher
 HOSTTOOLS_NONFATAL += "bzr"
 
