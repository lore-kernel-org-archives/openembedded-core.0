Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24597.1796005317925388174
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 18:21:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WcYsb9sI;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so13297686eec.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 18:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796005317; x=1796610117; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VUb8UKmyO4YLnWbUE0HcHd1IfEsSYsPI0DnQIVg/njM=;
        b=WcYsb9sIj9DvsWW5HRw3cODvOAnSBgZWBu/jX4WfY+RJPr2Y95SY2911M+nZNZcB+J
         4xoLAdBv6r8umATZhEAQiGWtrBDJKrryJgRSKydcCwtzetZCbtDIpJTdYqRv8gZGNQKI
         CzvQtQioYEajhk1CKR45+vOCaJUCneJHvCKDvgdKl3AODwrGDqVD0vFkQE8E33U+MxIF
         7TX1GUsLQj1PJl3xxr1GDqyNB7WWeMX8prNm4E1747rtnSoQo/mhLpmKD2wsFIXUngM1
         pgsJqQn+Soin++S+sbZjdppKGnZj1Zx4QI2skO9xBSXBO+gniMySN15HxrOhlsEWbKC0
         bxgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005317; x=1796610117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUb8UKmyO4YLnWbUE0HcHd1IfEsSYsPI0DnQIVg/njM=;
        b=gHYjZkIH/2iVBkMLq79TK/AtKvRV94RSoWsr61u5PCNacRKbbb41f8ZEhWT22ZoaPj
         6uqEytumFNfoQ5NlToDSAbl2EbYux0l2GJmPDBrcLMLdo3Hll1lal5BLDJ+ewHJ6bW5i
         YgyEj+zAxt0RUO18WfZUZC7bhP17bcb1gFdKbm5op4sXALMlhKHh7EJkNOam8x3Ttog2
         CMlHndoET8VfzEA7NahXyVL0nh+enOG7BZWgYSobksfS+/czDzgWvDEuE2sVcGr16WcZ
         kReFFsEbDsNO9jrQQkACX0VxOBtPsMd0ZclAt5sllNbZAAEcbJwT1OIVV/oB3/5ym9+4
         9bxg==
X-Gm-Message-State: APuU4Z/+g21cPnrHuedZjpIhNTsDMojGqnJLBXRHQnPWl/zJN142epQZ
	WtUHnvy086/sX9NqAKVG0OEo3PKi6jaGcFYbcBIQ5F6CKCRUXuGe4dbn1UuBPSi5
X-Gm-Gg: AZFdTZcPsl+16uGiQRPptnyBDXgTavl25TZk1IwwAefiqnJKVTLPnSqoqjSsCi8WvZS
	x+VlHubDqHn2Ffa6UvKa+sBMD72iTC5KLZMIWg77hpJkego6ov3uyrTwJWEpLCg/LXHvfsRYlsi
	hozFmknIkFjpoJAvFHF2W14togQ77DKXutUeTT/sCTu/SJCELB1Z5/fCH83seyjx8RL/NilTvy+
	FTQfyrXRfi2Lb852Z8GSCmZnH6JG1roibz8FoDYwzyi6qeyfIz9+BN8YPI437b3Yx9EbLVw97Yl
	5bQJOrT0/MJpzfPvV2Zk+OqwYij99+wa7CE64auxjH7GqimyHDOZGfTsSlWJp22875G1jBLu/7O
	WE5yBkZYj9kBj5Qbg/tMbH2UaJUAKlbMsg/oK2ex+Q4bFv5k+sm8stxWmF4IqhT4dEtUBSW2hWb
	dItQ9eKBmRhq+ZvImW6NvqFUQJKz8Mp56VfZR2WBrd7BOh+4QZJ9hgBt4tFVhZhw1eNpxonn12z
	lc9ekjM9EOl6spziiTUFb6dzrxbJdKTqxtPnThb2jSPGeihG42M/Dm3tBQPO++6aH+Ht5o8XBQH
	VBV4/hbvMGlTCl9ts4ZuphQEEVpVD2MKM6gegSjBi3MPWZoEuI+UNlogm91p5KMnfNQISKrjT5c
	HDqqJghe/+a54fkoCz5wADIXSQFdfReC9xXLaBDHGy+U+X7PMAMtqTbbjr21bqLLABEgahb5+rV
	GrvRbgFmnPFRsR9+wGc7ZWxcTOrBkP2QWxgELoVhPJ0zJE4dDPEYWi7+q84mMbJZHxEdrfrG5ZM
	YSfY0Q87+IeZ5JeGe9pWY6dd19rCxAqymPRBakeCJb1ckqvnBTiRUxy/8BuiWFUa5Nnr7MWaOIZ
	7kuD
X-Received: by 2002:a05:7301:1a02:b0:376:b957:c08 with SMTP id 5a478bee46e88-3856fe5acd0mr30668218eec.9.1796005316922;
        Sun, 29 Nov 2026 18:21:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm110103069eec.5.2026.11.29.18.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:21:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH 1/2] ovmf: Use SPDX operators in the secureboot LICENSE
Date: Sun, 29 Nov 2026 18:21:52 -0800
Message-ID: <20261130022153.3374969-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 02:22:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251567
Content-Type: text/plain; charset="utf-8"

With PACKAGECONFIG secureboot, LICENSE became "BSD-2-Clause-Patent &
OpenSSL", which bitbake warns about as old syntax. Use AND instead.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta/recipes-core/ovmf/ovmf_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-core/ovmf/ovmf_git.bb b/meta/recipes-core/ovmf/ovmf_git.bb
index af43fafbd4..07ae25c8ed 100644
--- a/meta/recipes-core/ovmf/ovmf_git.bb
+++ b/meta/recipes-core/ovmf/ovmf_git.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "OVMF is an EDK II based project to enable UEFI support for \
 Virtual Machines. OVMF contains sample UEFI firmware for QEMU and KVM"
 HOMEPAGE = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF"
 LICENSE = "BSD-2-Clause-Patent"
-LICENSE:class-target = "${@bb.utils.contains('PACKAGECONFIG', 'secureboot', 'BSD-2-Clause-Patent & OpenSSL', 'BSD-2-Clause-Patent', d)}"
+LICENSE:class-target = "${@bb.utils.contains('PACKAGECONFIG', 'secureboot', 'BSD-2-Clause-Patent AND OpenSSL', 'BSD-2-Clause-Patent', d)}"
 LIC_FILES_CHKSUM = "file://OvmfPkg/License.txt;md5=06357ddc23f46577c2aeaeaf7b776d65"
 
 # Enabling Secure Boot adds a dependency on OpenSSL and implies
