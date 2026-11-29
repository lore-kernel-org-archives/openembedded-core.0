Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21079.1795991658193821683
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 14:34:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=YojtHXqO;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5806412f8f.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 14:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1795991656; x=1796596456; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=irfj7HHuWVM0l6EtUHw6Krbg+KczgXsAkd99N7N8DrA=;
        b=YojtHXqOX7LvseMda8B06Qp98WzA4r/uTcmKZyb99C7DtCB0iU8oCJcc4WRhRD0ATK
         dWG8eB2eVgYu+SnbCWIkkZOuACRkh+y3B5puApG6ZE3Ktz8eC4RrWwmPDU2mjzd0yT+K
         yw05eA4NAXZQVpEGj0k9WdHd2eFkfodyR0omI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991656; x=1796596456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=irfj7HHuWVM0l6EtUHw6Krbg+KczgXsAkd99N7N8DrA=;
        b=VJz1OnsnMXHBMVgFWnuaD5S38U+c2HggXlXHla3gst/uhsWIB5RlpHvTXMSqqhhrNs
         CYfy7ld1jZ7/58m5Y9l95Jy3tTzZgG8Vdu6Hq+/h/l4V4+1l223cKgdpwb1bpO+i1Pd8
         v0tgvjIcSaMfFlJlrOgzvL9jk1uyvjyUVJjvQ73FhRM8v6f6fVopBpzHmI7foNOv4Jkv
         Zzj+HeWRjbmoLK4HMd7kMDHv7J3u11dxK6kwA3nz1uMyj0FD/mc9Ku9Q/ifm/dE56ith
         +FyYBc52mXGllxqsFoPZWunpaaNtEBRR1ghUoclWEkk+skHMK0/d2SUuy0Zyi+2xptof
         bglA==
X-Gm-Message-State: APuU4Z81hMm2hbS4553Q9mx48xUQml6p2CvDhNQYc5IE+cX1neg1ejG3
	jRwG14hE+IxLHScq/HguZni7K84DF55+wOCExIWJtpsi4Ad6e0h3ZEDaOZv1srVC1yJQlR0f/Ya
	Myp8InPQ=
X-Gm-Gg: AZFdTZcWgWd3lhETbzz8ez0oAXAaeHUPsojAv+HIvvo4pPV0x1ZfrYL1ZMlxivHxXhO
	PpvTwzwoKMtuBSsVksBDnQSBtq09Dnt3qAYkZFNaKZVd+MBPpZV/N500xiKX55suhhchdY2C2jt
	RFxV8Ufno8w6oKahEe0NfXyDDftUPGyR3bnRUegisHS2xc+wSJpVJqq2dwJrl2Tqg82ESJp4FAa
	rh0p4A1PptWvInNnYCMpZBnIJbj13H8WPkevCzHTL4rnl5ug9+y1X3FXbFvF4sSe6WmEqzl7/oa
	VlAricnsV3mzNSovexyF6iwD7pdqyZUdFtfK49nnymKjnHQFXDBj8MSrDvPEz7nz0Nj0//IeKUD
	rM6JCBPRwsM570crVxSfaIjYfdbK4+I6kY8zeTlNRSlsERHniimEeRvUb9d/vDYckpA4z+NGL4V
	ZfcwEFFbCDLbrj5yqAgQ8anMhzEGv2LbB1uaga9xhFnJXnb9gdzbwaoZI6WvRPBiNupS9WGV8dE
	NnDS2AQpd05aPfsB9bBK2hoGmnpQmw57VhwfYx3qN0S1QgUucTYx3GuwjyGFaa6TazCfAO51Qn7
	iHjLqVmnd5bQImU0FDiwSgeKl8jqjs6Ve3AZs+ndYbkS79siucAFVTs9yg==
X-Received: by 2002:a05:6000:4908:b0:4bc:38c7:aad6 with SMTP id ffacd0b85a97d-4be43dbd129mr17496484f8f.36.1795991656365;
        Sun, 29 Nov 2026 14:34:16 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:ae29:e6c2:9d28:81a7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm46002844f8f.19.2026.11.29.14.34.14
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:34:15 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/5] bitbake.conf: Merge basic HOSTTOOLS from coreutils/gzip
Date: Sun, 29 Nov 2026 22:34:06 +0000
Message-ID: <20261129223407.2976672-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129223407.2976672-1-richard.purdie@linuxfoundation.org>
References: <20261129223407.2976672-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:34:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251554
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
 
