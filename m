Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10478.1798125224922773083
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 07:13:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wMHLPIfQ;
 spf=pass (domain: gmail.com, ip: 209.85.214.172, mailfrom: yamane07ynct@gmail.com)
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7470ce351so28533885ad.1
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 07:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125224; x=1798730024; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CQ9av7NvnUOqnXqS31MVmBDSUsCEasCtHyiMgTZa1Lg=;
        b=wMHLPIfQeSlSVR6pd4MbfPnDKfrmxcuKfRWB/QIzIOqejYlAKAw3RRCFme8JiywEOJ
         +F7MfmQqTTOwpMNFomeRVuVXX5V0APGRbjK0aPrrUY/+EnZcC2iuzeevjdvZlFF1V/8K
         4WrbbMsNc+2VmRKdA7Af6IqJuigrZBhsebbXPXoD4YOhmD8bnKVZ5sofmVtDtk6SxEGD
         e3pon/+Q1XP8i5yqE3pSWHoyIXlf/v8jscdbZ/DXSHCsClrFF3Otae3tJY5BJeswz0qC
         jPhio1JsXRYQAZ8wqC9SJpF6XguKxIj6Gqk0y5wKXei36RJFWq97qFfeekS5A07OmVVC
         maSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125224; x=1798730024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQ9av7NvnUOqnXqS31MVmBDSUsCEasCtHyiMgTZa1Lg=;
        b=xeUvDz6/QHwT2+EtOU7J1RK9bMzzXHvqAnoiqf5pwlKYZqCDt2dT1dPOayfazcjL6g
         ljw/5zxmSkffGVq40ikY41J+VyzEtfqg7iiTuhyqTvwzHt9AI5jxDyX5N0Pt4HsddtWL
         Avaw66TtynjlmRvxsicuLBQTUTxnWTR5nyE6F9GZGBoW6CrglX1RqABzYFs4EpH59pvB
         d9zBw79iTYRJmP59mN2gRjSWFxgTMP890aC1oQavb62mLAZBmCXQXLtdfoCNk1f/6xs9
         lh6LR99XGelBUNfLU3ZKdkBqnpXmaYuQo1W9MlHHOIvg7VozBqw3nhcMCX9DMOFdxbKW
         FzCw==
X-Gm-Message-State: AB4q+uFfNQGZZ3dDXbnGKW6CTRaiJ5WSm3LYBcQ2lqOUCZubkPObfltQ
	RuaL+JKuRL0HNba5LSEGJk9qfcVBN/AH8rZGQS0oPJYoeqyErBN5vzVGOI1+NxB6
X-Gm-Gg: AZFdTZfWP0sxuLTTkmQjaG8R3Dltz1Fufj/hHjPetNtKZODcAnv/CPRvJRMhhkdGuXX
	kD2H7/PtMc0Ek+1N7QX2UMHtARo630uR3K2GYHfTtspEpYpTAOXaipaAj30xbnlV3ushhKKdZMW
	TtQwohemQOJ7fU9lGvliyXvtjoaNUyHc7jp8RB2JWKuFC6I9xir+63X+UKmdw1V88k9PWo0Q2Zk
	YgdOTSlQdFDMswyfd4BhLisKbBAyH0NI1uAjbGVg2TH/NHPMnO8ZAuoNVWqK3XzWz7Su44ZzBUj
	INou9ah0hF6XEWhR6oelWzlA874G8VwLMS+joPqrQWhMRCL1Dt2msyvgbkbahvUxk/qmEzKBCLp
	mxpHu+eriCA2qXEqm6ZsbXrhbfYerGb4Q/zBJqUkQdcxTM+M7XZOILfTMk63K6J1p4uKgcSyJLi
	nGPZgkpwkXhVdriovWlvXCnbItw4OUicXna6hmX/FGJF2mrOi1MuBJ/GAya2EkPlQ4ea6OGzZar
	GAQvk+lA6ThnaF3m9ax5h/FQLGqWQ7+LALJ3T/C/lebzjcbIGdy/wO6EivKziek37Rr9m4RSclT
	+by2FUJR2wGnt4J6YHOPnJEFovoqPTefIqormDj7sY945uGk6ytcusO23cZQV/vOlIpVoaWM
X-Received: by 2002:a17:903:3d10:b0:2f5:961a:4f17 with SMTP id d9443c01a7336-2f77233b198mr88289255ad.23.1798125224352;
        Thu, 24 Dec 2026 07:13:44 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b0e0sm13279819b3a.17.2026.12.24.07.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:13:43 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 0/2] patchtest: fix the pylint test
Date: Fri, 25 Dec 2026 00:13:14 +0900
Message-ID: <20261224151313.99862-4-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 15:13:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253652
Content-Type: text/plain; charset="utf-8"

The pylint test passes for every patch, even with errors in the Python
code. Patch 1 fixes it, patch 2 adds the missing selftest cases.

[YOCTO #16566]

Daisuke Yamane (2):
  patchtest: test_python_pylint: report the errors pylint finds
  patchtest: selftest: add cases for test_pylint

 .../selftest/files/PyLint.test_pylint.1.fail  | 26 ++++++++++
 .../selftest/files/PyLint.test_pylint.1.pass  | 25 ++++++++++
 .../selftest/files/PyLint.test_pylint.2.fail  | 27 ++++++++++
 .../selftest/files/PyLint.test_pylint.2.pass  | 26 ++++++++++
 .../lib/patchtest/tests/test_python_pylint.py | 49 ++++++++-----------
 5 files changed, 125 insertions(+), 28 deletions(-)
 create mode 100644 meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.fail
 create mode 100644 meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.pass
 create mode 100644 meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.fail
 create mode 100644 meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.pass

-- 
2.53.0

