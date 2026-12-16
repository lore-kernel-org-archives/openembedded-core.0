Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9789.1797426163241061166
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 05:02:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=juCOFYUL;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EF2D64E419E3
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:02:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BF30760887
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:02:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 637E6103C1D1D;
	Wed, 16 Dec 2026 14:02:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797426156; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=ayPRrcphl1CePFEbZ+tEuyaMyc34Cf4cf5ALuWkPkIA=;
	b=juCOFYULZU5xtrx7NmAQjOVxCVq5HkEt85E+LUOiVBHNed/MVGoqy+hSmblbXD5C7/hrTQ
	LtevakdYiIeES5pz8C2tkJMW+69ZCEOiLRP5LvX3BeJzn9QzT2kjFeDEkGkLRKPGCL2QdS
	PuSmYZfofKYzYqZw5+vFAJaHjlSqS4kcOERApNDS3Bg1jWNgM+SFSjuaZ2i3NpKzRSWY0h
	vOyBmD6L9tKeSzjBCLAMgSwqTG355vK89iD2Ok1OJEZvbgIsUXDpkeBgG4ZtUU0tWjHBFb
	9v0n5MKKDuktuADu8yDS+tlkB21X2bqVRj1o4njyBd0hX47Q+SggsVFknq01mw==
From: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v2 0/2] meta-skeleton: add an example selftest + new test
 case
Date: Wed, 16 Dec 2026 14:02:06 +0100
Message-Id: <20261216-meta-skeleton-tests-v2-0-1b56be1fb808@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7RhaqhBX3sOwoDjKKLamMxIN4
 e4C7l2+5P33RxBKTAKHbIREAwvHMIPdZNB2TbgS8nlmsLndG2t2+CBtUO7Uk8aASqKCBZXe5eQ
 qbx3My2eiC7/X6qn+sbz8jVpdUovRsWhMn/V2MIv3/2EwaNAWOVFVFa50zdHHqD2HbRsfUE/T9
 AWcU+UgygAAAA==
X-Change-ID: 20261215-meta-skeleton-tests-3e7b40e48b24
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=705;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=QAhvjZrTy02dxWC8Y34vFmxBOaxGJ/sGvf1jaR+Wqpw=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrIovhwmAT7ExArvw28HaKxv0kIqXrz4VpiVl0e
 grF/3lEKL+JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayKL4QAKCRDRgEFAKaOo
 Nq8tEACJmDvpDyUfuBG3EveEp4nZATm99iXG/A1FFaa/Wg888dq0FwRRHAotdTxLhxiW55by1Mh
 U6/CWw39LXDJZ2C8NEoYT5xC3pkX1QwM0ha7ppkxPzUrz8kywBFi4u24XWyxluO/XAMhjc6CGe3
 ouCdhsvWxl97birMk7VYojhuVauFiOfpV/3QooO0nBtVhsKvJetVUO/YVMojJv8sIgcItFzId1C
 8R21Lu6zC7n6ehs0SOKk9qYJQZ96SEdMkF3F7kKpfTDIHBLcJRtSv7pXTMNm74uLVRgT2slzzn5
 t5sR+Z0cWe0WPjI9BPZzaiYgzZRfqkMLsc+Teor4LTaSEJtZnpM+9Blne1pbJzUq3U6OyTv7KHO
 qQiRgUtGc0kZSrJJcRglJq/16zTlTc4IyNoCw2qoOns/h0XzKHKmj555dScK14+0L6HNdtNvLWg
 3ojR6agDcWEywwJQUqkxAtbRlAnvfAeOnPMhzMYx8MtMsoPdoDzmsO0fuMDdLOkNA3fuiuqGhb5
 SS6MUIDigtQnnRnCWc7LCocO7AVUP8axT/Lz9XrCBbbpdnSPBy6u3EWoTbgfupJ2uWRV9uurtVl
 oeUR2srXhgtbRNKBOWbFm7pP8qu21RAzYqqUVQiMcHlgeIubNp4LVcgQEp7orF1s7V+2KDO61jA
 UnGwtjhv2ZkAktw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:02:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253101

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Changes in v2:
- Patch 1/2 unchanged
- Add a bonus test case as suggested by Alex on v1
- Link to v1: https://patch.msgid.link/20261215-meta-skeleton-tests-v1-1-230ee883474a@bootlin.com

---
Antonin Godard (2):
      meta-skeleton: add an example selftest
      oeqa: bblayers: test adding tests to selftest from another layer

 .../lib/oeqa/selftest/cases/skeleton_test.py       | 26 ++++++++++++++++++++++
 meta/lib/oeqa/selftest/cases/bblayers.py           | 14 ++++++++++++
 2 files changed, 40 insertions(+)
---
base-commit: bf210b019c507112a26cff9358486f35169d8112
change-id: 20261215-meta-skeleton-tests-3e7b40e48b24

