Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16797.1798643733462033135
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:15:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WnVKtBOE;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so13644622eec.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 07:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643733; x=1799248533; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tiOkJq5+U/meRThE9VjGnmEixk3lfKiqaCcua5Qhofk=;
        b=WnVKtBOEJtUtO1t1cdFKseHVsijF4B00T+MQzJxnjlR6DDAKVS20HQI/kFjKMnHHRz
         LEONjbr+1eSTHjvbZbMepSctGUBOCeHcxldDY6q/kMR8DaYo7KBn0Itt0oW36woUFUWg
         lGK86PjK97s1iPCHue27vdPZio0ofGtQvCFZpkRn7BdNjeZhr2+R66y2W3WUEtH7wa7E
         2QYUnFjkaclIBgn88UuYl/p/PDSH1m4zZHLPK1e68sMgCO683/ScCQ+vDUCQGhNMCWEN
         OBdSx8BNpcHfmB9TU85gT1uXP1zZ1B15MG46jjD7T4euqoklACZXvBQRNVE/PKha73RD
         RfvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643733; x=1799248533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tiOkJq5+U/meRThE9VjGnmEixk3lfKiqaCcua5Qhofk=;
        b=UyfSbD1e9nVfhhZ0Gk56tKhh0GsvHVluY/qriSEr0MWt5YrpWPBSd0GDFHc+uAb9Bf
         kfwjxJWhsu+7IO751I3cyyPD66/SC6Dk2idNdbTcedUslY34MVBCIdqfpba74a6+OBH2
         lGR9fKxQWrvCHBoltX0sHYus+b/gRXkFlfstshCgwpfAiNDmdku41pT/ZuUmW5PqMUma
         Hm29k78HITJyR79wUokaWyFZLuRzcqGLmrMRz/YV9QvOQddj8Yvp0ap4Jx59v/gC+3fM
         rzwmqGRVB4g+aJiBE8gYivNhgOpn6C8wjHQ4XrEjhhff9SfvpZsgcvor1ohs2qygectT
         pUww==
X-Gm-Message-State: AB4q+uHaXtPzGc1M3Yk80hCux28uk2MVHQES8ENEmYBb2X/Z2etyRAyi
	4yx1vZXvCQQ2+LRiOcNnugMsPVWE1wg8eouq0AU9YImHq5/FVo4TQYfabTRZyy6Z
X-Gm-Gg: AZFdTZfaPz/fFqukqtF5nZKoguNlrlJp3ePoRu9Tl1v/Vzr3vqdjczc2VbTRIg4x8XO
	cTOGdTLrRIhNBM+jxXel+7lGdRWNVFu/bKywVzX0vu7fkE0lbvAcdWIw9BWiZ1fycsVf4gNhshD
	Q2bR1AWNp1G6mPLXtdBIWtkEyvIPMIaT0jtnLtuS7XHx5ZudxcCeYsET5ENCuqHc9zTghy83kPl
	zRScByPGaYp0t7aqOR6F7W14z/2WshRpkApIA9hImsiCgivDPPmnvE4pl7X88kxShV+QmB4ZZ9T
	rVqo5mVEzT8eYI2JRUKjBKjnGdBpXP/osP8KEHg/AYSp0WKDM01yBcYjzcjdnG5A2OizX8raukd
	LsSsS04O9epzD8FXwf28K9ysMAenmNvaCukFkpzK5r6ZJOfuSBDreorZvl1tIoYWEz/E/eySh8v
	Jc0OSln3Abqeu2aDGScs0Wzf28m6PRmpmAMGQMACNzdH/3Si6uq5LoKFh8jiRVruO0lwXlxnd2k
	p+uI3iZ+xbp9Pt3+/utH+WyMxPR4yRrNM/TGY0oJfeVGjUWuFFj+bSdOad7WmBfvtyoJE7GpiWo
	KnUtJ37mDW6tyrp/IWFOAbtljJM7ocU6JDRBqGKsbsPRdQukdCZZLlPBfoVtmMvQjFz5IQxkf+U
	7n+LsE8T+4s+M95X17w==
X-Received: by 2002:a05:693c:8942:20b0:38d:176f:7bae with SMTP id 5a478bee46e88-38d176f7bcemr21220300eec.7.1798643732617;
        Wed, 30 Dec 2026 07:15:32 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm48484177eec.6.2026.12.30.07.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:15:32 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 1/8] classes/cross: use the objdump of the build host
Date: Thu, 31 Dec 2026 00:15:20 +0900
Message-ID: <20261230151527.1135568-2-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151527.1135568-1-yamane07ynct@gmail.com>
References: <20261230151527.1135568-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:15:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253855
Content-Type: text/plain; charset="utf-8"

With TOOLCHAIN = "clang", OBJDUMP was llvm-objdump for cross recipes too,
but they do not depend on llvm-native, which provides it. Use the objdump
of the build host, as native.bbclass does. The host-libs QA check in the
next commit needs it.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 meta/classes-recipe/cross.bbclass | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/classes-recipe/cross.bbclass b/meta/classes-recipe/cross.bbclass
index 7eff0c75e1..fff7e4bc94 100644
--- a/meta/classes-recipe/cross.bbclass
+++ b/meta/classes-recipe/cross.bbclass
@@ -91,6 +91,7 @@ AS = "${BUILD_AS}"
 RANLIB = "${BUILD_RANLIB}"
 STRIP = "${BUILD_STRIP}"
 NM = "${BUILD_NM}"
+OBJDUMP = "${BUILD_OBJDUMP}"
 
 inherit nopackages
 
-- 
2.43.0

