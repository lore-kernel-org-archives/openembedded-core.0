Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28001.1798453632077990393
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:27:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DIBECIMu;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so7933155eec.0
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453631; x=1799058431; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tiOkJq5+U/meRThE9VjGnmEixk3lfKiqaCcua5Qhofk=;
        b=DIBECIMu8tS+DlG0Pp2zllz0Xx+fpLexBhp1XL2bFWGSMNG3E1HKa3imWb3OtrueSW
         2tVS96U+3KFczX3aEZP9Nwrz4wWhJtNMI/DdnMDOE8MQQwhPirCFD6cHOgHJMwcwRoWp
         w4JsAxc8bM6O6LPpcdEiW31MoDYfcgTpULtFg60Cf2EEHna2tHDxEyQZu6r22fsZHvyQ
         ts2Qa2BDCu1bxwBlARKr+vPXTISUTYL1FFsP4kOPm4LuhWT3CzIdhSrVkax+AMvJ10f+
         PoYBhypdfL1pm47ors1+OsBNh5xpoC6kCNiftr64DA0HJw4opRKEPkPFIDmCEvdRObY4
         PmXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453631; x=1799058431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tiOkJq5+U/meRThE9VjGnmEixk3lfKiqaCcua5Qhofk=;
        b=IfLvazQMlke4IUv7BwLQb5NVhcd5T72PiiIZcbxitC0WLria821q5Ntqm6BPNadVDQ
         91n33XZLjthC5NSC8MAmRuS+HoxaL3a7+34SUglt7Pp/X7QmnI+ladrpOHXewVtWP4Uz
         MJ2psPMxSrwBkBDK8rJhkckxiMjytPPHTkFhFRxa1Q+jHExfh7qoigBaR4ifrIBQiicH
         j1zlnTTlj84vvRUYC8BhQlvrm9CeiyFVnKSHISmxPL3Nt06o6dNzeZ8+Cj7HvoSuJrW7
         H7RJ1vfxOpojbqkvY60Rh9xzTGu66F3eRel5HHjADYPw+fCl0rY1VFcVWlpjKPoPOmzb
         k8pQ==
X-Gm-Message-State: AB4q+uGPhuIHEyNTyA/9WPbsqp5f90IGcA3PkL1TRM4RoS3pc2Fp0JCo
	lUb3L/Pf6jOc44KJyLtg9WXvjD1yQzvSVBKmbwAs9H4bXQXIzekBoY519hns8VzX
X-Gm-Gg: AZFdTZc9zTD/WIDhPCMNY5z68KP/v+0DYoWr26Cqg8c7Y2PMKPasSiHl1PZjb1NCIcl
	83uX2kb130pL3/hBrLnc48vGsediZpmQ2NvgKqU54UpcJQuO/AqDbBCgvcP40sGmUyGTjVm5tsf
	6Ek27kc1BJZwM1faoSWcU5t70Qhy+rxrWPJz7LZ/ZOP0C6tScsYXoLQ2OpphMyAn9Sv90HpAGAP
	GhdNUcW9iRJG2DNN4XyY66HdCo5KGxDGstfPfeX32khM52vHbFJtyamaMwtiJg3v6VAe17EnNLU
	usyEvc05oDw9cJBgzZUx0xDU1skX4QSckofAL1iVoU41Z7wY4hJKAPUsG5Uc7hClY3zGuE7VcDx
	7i0mqeYyV/YUIryRJlobbOXNrDLwDiDamBM5qliirnmsp0uaPkCkWbUCWXvPfoVFZ4WXF9dwsDF
	EerWZkqmh30oE6u2kCsD0SgZ6GIbcn5qWkCulW5aAG0KSRxzDEANqNfqk9gdmf+D/VfJeVM4EZk
	WKe6AmWWg+a8ZOpRvcNs5wV+A1hoAjr8qxR6EuM1Ia6fwEV/XM2yLS/8EVvNNID397u+29qzxsy
	vcQcubEvbmR2MtipuSZfUd3fzIx7dInKCUuXMioQOjFRkEQa/fFbqzX4YLQbOGmCMtksiEej
X-Received: by 2002:a05:7300:a94e:b0:386:a193:7eeb with SMTP id 5a478bee46e88-38b27904de0mr30002422eec.30.1798453631295;
        Mon, 28 Dec 2026 02:27:11 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25811306eec.10.2026.12.28.02.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:27:10 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 1/8] classes/cross: use the objdump of the build host
Date: Mon, 28 Dec 2026 19:26:53 +0900
Message-ID: <20261228102700.758394-2-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228102700.758394-1-yamane07ynct@gmail.com>
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:27:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253749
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

