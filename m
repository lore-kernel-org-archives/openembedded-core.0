Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6518.1796809053083860016
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:37:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=UjrlkmqM;
 spf=pass (domain: konsulko.com, ip: 209.85.221.49, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e47347279so319764f8f.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 01:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796809051; x=1797413851; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+3Q9fUa2+X8/j4pQwA/9HaVaRe277qc6HtO2pKLk04=;
        b=UjrlkmqMVNKErJBbu/0L8/7IVQYXeEj9KQxpWTOj+Ku4fnNajFqeUcn+iRRK5ir3ZI
         fxNBZf0M9bSeW469bUaa4bMbZELOwyYtBLA1hfFZ6kUSwd1iGeOXMr2RqyHvnNuR4t2X
         sw51LGAc7eFucEloSWPZntHKMFbxxlcx83cfY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809051; x=1797413851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W+3Q9fUa2+X8/j4pQwA/9HaVaRe277qc6HtO2pKLk04=;
        b=eoXHniufGDUpHr3QZNIXE6KEatkUkIREl93c/Om2ag/QwSrLiTrqgON1FgnCq7JeZw
         eMix7q4eKKj39Y23zEphkXcz6ioAz9CN4ysmreo+wp5gi/pQNtKnjWALShA71dpLOxBH
         lebyfXpT4YLn2GnPudcSHzDBbGQe+4vJVugGTrmC51oeQBtWvVsenFx7WOG3pqsL85Io
         VDTfGc/zaAx2IHDWND/ekG6yyPSWxnHmYkLOignjCdcwZBCwDCNNmS/vfEChThHvy6Lo
         GKZM10Nj6jGxBWX/xrQ4kuyXjhUi6jRsLMBPjBLN1rAsEAzhMFHD/z5cWWv8L3Rey9eG
         ys+g==
X-Gm-Message-State: AB4q+uEAYpWfiEVrsrEaG1SqwW8uJ+uzIjfVG4/CN4iypWBtWlhkKwSN
	8twEjrhEWkbuk8FA0IJAav267U4SBfYCMaWjx3TR4itsjdVSYKf3P8nBq3y8yGuRpIM2OLKx+WK
	1RQ3saXemWA==
X-Gm-Gg: AZFdTZcKOmaN/nKFyrcaL1dygwJGtvDnoqpM5QhXakVgnnp4cLzPY8/VeKeapWJOzFU
	ULlU3t5wMOoSetgX2/G/vCFKl4ES1X1NyXJa9cxEUVOZSoCpqa2NMQt1bMG7bYMKGn5m5KSxkQo
	DENrD/AflaaS/b+pdjAb1gGnyKoyy2sfcnPch3YUcxB6HXS9OOLLSo8DyZRsXnIzvQU6JC0PJJk
	btdWn4M1TzNcUnVnnYSnMP3ATrNNqXJBJhmyudq+HcDSioZ+JWe+kFvGHHUaCo+PsdobiQY+QPj
	8rWq6FuHOfGuoqZ7TqVsX1WJii5D4viUDPgbUUODFKpDfLZ2r17kpGtUH0I4lzwoUWY3/Xzh1s9
	3nS7SIV30s9GSpaacKvDvGa059QjC/LhWBA/VZjHEhMNev9MVmEEg3BnLSw+s+BlwWIma1xv4SV
	AkXf+94k8c84h7BsGfuQiIF2FgEM9XoUburXDH5LkMz3KHYVCXO/QJoPQ4rfNLSfrCSvuOp4Uy6
	1Xi1tSlSwOw0+0DuC8iCVBwT4cy4FmJ+zNez5PM/cB2zapfEXC731Ydn9j/n0nH1Z3aEA/T/FLv
	OupGZhI4MOLVdV7ZJiF0+MsbMzvepClSc8s8FS9LmcuoenrLLEx0rney95YeKm7L2a1a9mu9rUA
	ZQxbJbYbeXjBetFa59HVCj510Pgk=
X-Received: by 2002:a05:6000:38a:b0:48d:ff0d:cfa5 with SMTP id ffacd0b85a97d-4e049317223mr4009795f8f.47.1796809051649;
        Wed, 09 Dec 2026 01:37:31 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan (184.87.114.89.rev.vodafone.pt. [89.114.87.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm4833431f8f.36.2026.12.09.01.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:37:31 -0800 (PST)
From: "fpires96" <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: ross.burton@arm.com,
	denis@denix.org,
	MohammedRizwan.AShaikh@windriver.com,
	Filipe Pires <filipe.pires@konsulko.com>
Subject: [PATCH 1/2] bitbake.conf: remove bzip2-native from ASSUME_PROVIDED
Date: Wed,  9 Dec 2026 09:37:28 +0000
Message-ID: <20261209093729.3447950-2-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209093729.3447950-1-filipe.pires@konsulko.com>
References: <20261209093729.3447950-1-filipe.pires@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:56:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252362
Content-Type: text/plain; charset="utf-8"

bzip2 is much less important than it used to be. Build bzip2-native
when a recipe needs it instead of assuming the host provides it.

Recipes with .bz2 sources now really wait for bzip2-native before
do_unpack. bzip2-native was already built for the users of
bzip2-replacement-native and only depends on the basic autotools
native recipes, so this does not add a bottleneck. Building
core-image-sato from scratch for qemux86-64 took 12708s before and
12790s after (+0.6%, within run to run noise), and bzip2-native was
in the sysroot after about 150s in both builds.

[YOCTO #16255]

Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 meta/conf/bitbake.conf | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index 24a0c74c..b10f5ddc 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -217,7 +217,6 @@ DATETIME = "${DATE}${TIME}"
 ASSUME_PROVIDED = "\
     bash-native \
     bash-completion-native \
-    bzip2-native \
     chrpath-native \
     diffstat-native \
     file-native \
-- 
2.49.0

