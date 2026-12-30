Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12295.1798621842042487977
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pKAdDce1;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so3295982a91.2
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621841; x=1799226641; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Es6o1nqAdxvYzAB8ecb4g9TXMefD/SERS96Hl9dQK5w=;
        b=pKAdDce1KImLIB1fZJJ6j3Sj9i4cnMoRMg+Lb1vCmgAsGuCuZ2ljxCzQBRGlXaKdeX
         eitwu/tibWdMzsSWIF/8qf6P+x1ecU1/i0mkZ9UEizjbB+EfLXASl6HiUWwFGvWt28uD
         uTrAh6c2iT56Wc7IB11+XtL1DIsdFXyxKjwDJ0Eo7OdcejbODvs/EMP7hDdiQOmU28O4
         6Ju7IVgepTmLnyeU58cEA8Rsa2dvymNdMLx9P8hcALCoKTuZSACpuBofvOWT7SMQ6K0B
         Novrde/QoUIwfnjVXU0HDtKvBK2hT2qgn9CPEZeNttwgg2coElmvYB+hq02y6P9U7sb9
         iS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621841; x=1799226641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Es6o1nqAdxvYzAB8ecb4g9TXMefD/SERS96Hl9dQK5w=;
        b=FkjoZChYGghig8MAMJWi4nITAFYhZNzBo3y/CZuwMNqpnQhtqYQoqEm613U4WPQNqp
         d93ZVOp8U/Fdawm4cYEN53lAL4NCIF9YXz9nkKZ/PaZtNr97zuDhNq990dOf5ZCmQtdT
         ecW21uLoYq3XaZd2klZidv6VYjH6eVTtBnaU8f+WdjplH6lq9Uv56FAFk2mp3b5Alse/
         XIG38s+j5mKLBqZClRbZ1aHZ3QBa+4+poUyzc196QDFinLxlJdBy0SE0JCVC1W2y44fl
         hn2igEObyc6Gs7fep0Sc9CAKwxcW3kMyyDpPazz4pINbb8YVEWMIEwJ4VQJfAVfEYA6G
         GWWQ==
X-Gm-Message-State: AB4q+uEAA7al+Y/jP2Oov4ccEdQtiDq/yxxNo5gIJLSI1EhocH4wJl1t
	66pbbWarCwdZ1YtyuJtwJZNWxKgqt4KoZxHLvz5dLFec8pLuNxeOAZh/WmKkja/q
X-Gm-Gg: AZFdTZcd2EUM2QLlEqB/PJzwa9+n76XB0/rJJCEl2brs/lg7zKkDXYsXun4m29sFJT2
	q4UROWBYlGFJb+hT1vNzxqmfK1giLs5068w3Otf2RH5yb1N1IZFCY3uip2M7cQpQKDn5Snxz1oi
	Z1m/Cv6aNcTIhUSEy1Csv2LKism22ugRDRVuGdEinZimGorWp8Y2CEsrtU9WEKQkJtJcOsn9h36
	UsuKAROOpdP3b89MH14Rilyii/cEQAR+UIX5I3XYBWC7pFGxFNytljFuVOG3PHaJiIQzEjhxG5M
	iByVeRdMGfOgxUp+J6sIoIf/fAcSpDP9Ogy30Yme+Jo6VgxhMoJHozS6/VQKeQo5hWfovism3pW
	MI8mbih2csQHMTeimp7Ufjxrva4XcIIowD9+rzVzO/XQJ6JUIcZqC4f33iBOOwk6N4pEpWoXEWb
	86m90rRUeqZC1ZGNkqPOffaq/W8Dnzs+vQimDfr8kb0eP3ixdnZaHMwU2dcA1b1xB6ubGseC+QT
	NUUxaZJLP/X2uoIHwNVl2qYlJ2Pc0rPeVOe3jzny7WEvBdk2Elne9DUxriNK1K3aoHCCLYFopfd
	UkpBg23/42odhLbvcd20L4/eqzG9T5LcaS7xA7EULwaOS2dJicI5hnur6D/4XfKkVOKSXIQMFgC
	F4Gro81Nv3bJfcantwrZHAlbAdPRpGW2oPRnpZhGKZPTk
X-Received: by 2002:a17:90b:33cc:b0:3b9:48d8:46d5 with SMTP id 98e67ed59e1d1-3bbbb7d3e31mr20468491a91.42.1798621841329;
        Wed, 30 Dec 2026 01:10:41 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:41 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 04/14] utfcpp: upgrade 5.0.1 -> 5.0.2
Date: Wed, 30 Dec 2026 22:10:03 +1300
Message-ID: <20261230091013.1040055-4-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253834
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

* Mask the word in prior16 so signed 16-bit types classify surrogates
  correctly.

PTEST PASS:
END: /usr/lib/utfcpp/ptest
2026-12-30T07:25
STOP: ptest-runner
TOTAL: 1 FAIL: 0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-support/utfcpp/{utfcpp_5.0.1.bb => utfcpp_5.0.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/utfcpp/{utfcpp_5.0.1.bb => utfcpp_5.0.2.bb} (94%)

diff --git a/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb b/meta/recipes-support/utfcpp/utfcpp_5.0.2.bb
similarity index 94%
rename from meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
rename to meta/recipes-support/utfcpp/utfcpp_5.0.2.bb
index b4fb10a3520..1fa5d9b91ab 100644
--- a/meta/recipes-support/utfcpp/utfcpp_5.0.1.bb
+++ b/meta/recipes-support/utfcpp/utfcpp_5.0.2.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e4224ccaecb14d942c71d31bef20d78c \
 SRC_URI = "git://github.com/nemtrif/utfcpp;protocol=https;branch=master;tag=v${PV} \
            file://run-ptest"
 
-SRCREV = "e8d9f678e249b8553a168c5b3656231745428a33"
+SRCREV = "7cfa8e2da3fe70422d36b939ff857c24f781d6d7"
 
 inherit cmake ptest
 
