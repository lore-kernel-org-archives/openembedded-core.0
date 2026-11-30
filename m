Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.41164.1796068702423609094
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 11:58:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=K4Mf0OYF;
 spf=pass (domain: gmail.com, ip: 209.85.128.44, mailfrom: alexvarming@gmail.com)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so50855745e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 11:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068701; x=1796673501; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JSrKNFCMp3TBr8UDDXy33LCWdNO4ruB6EEK4GXI+DLk=;
        b=K4Mf0OYFVe84opqkLDhhkzwV1xss25xnStpRiWmUTdae9Z2qJNkrie8oG6QztYrcyG
         BfWudBkGr/ijSqyHw4G9MxNL76Idtipao/RK6hqv2Bmitxpxzt442EP7kGGjPRdacv5B
         XrnCYEA4aS0S22O/o0bMRdG+iLAhT9mHykniSPmq0rHxZD+h3S/caaMSt4r92vOPJTzp
         IjaLHIe0EyFns0otdNBVkAH6ZM+ma9Hr/Tyf4Vq8sZ74sQuAKeFYdXi4D8EkZnV7ENJ2
         6XmNxjOvu81wYSSaEH/57ezG99h0e0+ODgh9d1DzpfVMr55dv0Ozq7yiQnxnp5e3vgV3
         eJ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068701; x=1796673501;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSrKNFCMp3TBr8UDDXy33LCWdNO4ruB6EEK4GXI+DLk=;
        b=0O0XL7nF0UxusOfHEk9/zbU/dulg+qBNW5E85FUiuvcjjseKY4SwMK9VLIuhVec17k
         jr7SENWj8imJxT9VgHksavrKlThZ12EcwFAhqIZxZIZIVy7GNw+G+82OfHzahn2EvZaD
         CTa/Ii+HwgKSIslvbhBV6VgdjrQgTpFNGEplnqgSgP1HwGF+Qm1NwbifJBuzQt4+XwBO
         0pz6p7bLA1nlLsUJFCWLqF12SmCKVyxeK23mkejkkUstFwPFkA/4FaJdgJln9wVAG+Xq
         YPuuwUfunnDJyRxwhxRZyyxSUQPXu2U4a6SIiqILOjyAo3QLEw6vSmZws9iuNbp48xiN
         nXqw==
X-Gm-Message-State: APuU4Z/qYeeCnsHp1FV9EfBveDdDDp50B56oA1+Fy+zRkK2u8Towda+p
	4MPf3aWhZ8o343IYv5hLSYu19qNm0gMk8+5Set55F85EAVgO1H6pP6Feq1OfrA==
X-Gm-Gg: AZFdTZfCb6EGRPOPcNp4hKd0MQ1/MF+sOebBzSI+64t9/9Zl2YXuMvPtEyGmlc4zF/a
	kMSe3PC6BFsj+Psjl5Kct03la5pVQYZhtTSMaYqXPlWbNTduAk6T6RVrw4bhsxzWpeeiABEYqxd
	m7Awyap0DmtbRGnPdLqavP2TGTQ0PZxzHzWutD24M0C+wW264Q5nR9zy9PhrwnSltMTJw05PZ/x
	WQEo3BlJRuyTdhOMV8tv/CGlFrnzRdrV1fqu0IavC1sAz74xCOuj45gIJNFUkHOtW7CpyyNQCTv
	xP1KVxvr5/ZXB6/7j35KpyuwibXFOIlXmdOxrpvCh3jtgjiknFUvNHpAvEXgSOeKGTdI27O6VHO
	ePcwn4OfSjf+Gl30yKYfCDYDkeuYNitWbgHcY+XfIMdlz+LXJMGktpy6PvgnQz7khG9ryY9iUtC
	OOaRNupNN1T9UDwedOwCcpb+oVCgjulOsbQJi/bJrJoR0zZjEc6eT+yl+DHpPsMmrcMLeWH9OOh
	o2eoAQWjt0HJzhMuXkwEHg2qvNBx5ZFS0Xdf/T8e6m3cGCJjNBZVgwGjSXyDKTtHrBkBwPEEQc6
	e8UqnAUA55oIfyfXeQlUvN255pHFdHUJxd2/5D0PtSiuojYyh9vlLhMnvy4SH5sU1drbtmEWReZ
	2V100eFRF1EiYtI7qjr8Xip7wHa8Ydb4SVUiodw==
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr558766565e9.14.1796068700483;
        Mon, 30 Nov 2026 11:58:20 -0800 (PST)
Return-Path: <alexvarming@gmail.com>
Received: from ip-172-31-9-199.king-mirach.ts.net (ec2-54-78-17-246.eu-west-1.compute.amazonaws.com. [54.78.17.246])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm55635255e9.7.2026.11.30.11.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:58:20 -0800 (PST)
From: Alex Varming <alexvarming@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	Alex Varming <alexvarming@gmail.com>
Subject: [scarthgap][PATCH] bitbake.conf: Remove PR glob part from STAMPCLEAN
Date: Mon, 30 Nov 2026 19:58:19 +0000
Message-Id: <20261130195819.2184447-1-alexvarming@gmail.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 19:58:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251643
Content-Type: text/plain; charset="utf-8"

From: Michal Sieron <michalwsieron@gmail.com>

Since OE-Core rev: cc83e45484656a6b577ff84817131735023daad4
the STAMP value and STAMPCLEAN glob have been mismatched. The
issue is present since the PR part was removed from the STAMP variable
in that comit.

An example use case that I found was broken due to this:

1. Have recipes foo_A.bb and foo_B.bb
2. Build foo-native with PREFERRED_VERSION_foo-native = "A"
3. ${COMPONENTS_DIR}/x86_64-linux/foo-native has version A
4. Build foo-native with PREFERRED_VERSION_foo-native = "B"
5. ${COMPONENTS_DIR}/x86_64-linux/foo-native has version B
6. Build foo-native with PREFERRED_VERSION_foo-native = "A"
7. ${COMPONENTS_DIR}/x86_64-linux/foo-native still has version B

In my case the PREFERRED_VERSION comes from different machines.
The issue showed itself when a bar-native compiled against foo-native
version A was pulled from sstate-cache and foo-native in version B was
kept in ${COMPONENTS_DIR} after previous build for a different machine.

The two variables should be in sync and this patch corrects that.

[RP: Tweak commit message]
Signed-off-by: Michal Sieron <michalwsieron@gmail.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 932be19f48735d72a72de2771911119433956f4f)
Signed-off-by: Alex Varming <alexvarming@gmail.com>
---
 meta/conf/bitbake.conf | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 3fd442e..334a340 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -402,7 +402,7 @@ LOG_DIR = "${TMPDIR}/log"
 
 STAMPS_DIR ?= "${TMPDIR}/stamps"
 STAMP = "${STAMPS_DIR}/${MULTIMACH_TARGET_SYS}/${PN}/${PV}"
-STAMPCLEAN = "${STAMPS_DIR}/${MULTIMACH_TARGET_SYS}/${PN}/*-*"
+STAMPCLEAN = "${STAMPS_DIR}/${MULTIMACH_TARGET_SYS}/${PN}/*"
 BASE_WORKDIR ?= "${TMPDIR}/work"
 WORKDIR = "${BASE_WORKDIR}/${MULTIMACH_TARGET_SYS}/${PN}/${PV}"
 T = "${WORKDIR}/temp"
