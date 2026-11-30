Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24598.1796005318827738760
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 18:21:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XEsywigC;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso13392424eec.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 18:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796005318; x=1796610118; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLfJMKqz0KeZI6V25QqhryXpKJUfHS1woCvZtxfxeOU=;
        b=XEsywigCXwUNEdG8N3DmCWaYgXyJuCN2URw99GDjutRYrYzxYD/xtpr3H+pu/b3TrG
         pdJE3PmguETwx5jQlMkbUop3NhNFgolHc7zv9xx1PobVkevylA0Qp5daRPhC6QLoqDNG
         tT/I9nB6qOHPiUSj1oK3PM/qMc1Kct7m/2PwotXEY0OBLC/UaAMUSGzOIWljwVQYmgat
         FmDRGgc4HTE9y85xA8mdRxcjXntvBLTMBHV3bFPF8DsGD7AWD/oGfD4PJD64MhRxjwB6
         cdZcddpTAgXdswkf36FvIpO8VSAS34ei9KBWxsj1joW0F2Px4biqqjjWMoHtqayZpIh1
         O+fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005318; x=1796610118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JLfJMKqz0KeZI6V25QqhryXpKJUfHS1woCvZtxfxeOU=;
        b=CrhDeBeNdzZrUl/EDSRvcmhjwkx9WpfXgy8uomW1N0LWGy5je4CWytgPpPE24YiPBn
         hlW9XWbug8kV3VT0xW279LJ7JRS30vgF8z+xA2OUfcFXuba4y0PJ21Ek7TT29qC/1sZx
         nexqcMz2CcG505oCbKMsfspV5FCi9ToCtgAQqKCVD5Pharq3v25OSH1J14ug9TVGmqEY
         AuACb08Pw1WYFsDS7O62VrT+x0wNK1n6LlMl/WrMBNsvrob/9f/0mcT3IX3M/gx/3zcS
         M8gkqoXFfIIXrpTHYaPXRL0NKjeX51PORAYV8LU1ckQDwAMcv4+aA06ZHcZn+tjRsGJK
         13TA==
X-Gm-Message-State: APuU4Z9hNs/HqGvuK+Ql29+T1mXmmRpU9N2H4pZT/YB+1y5n4+FkOHsm
	pK6M882jDR9aaVPSxqFJGWMy5I6TiyB4gIhxk0d5bZGdfnqbKesuOSE8Ik6fH/kK
X-Gm-Gg: AZFdTZfAlcpjA8IRrT+Xkes62WcUj2qQKHq0CNSjT4XrQIF8XINzUN6Uy+bdBREK25s
	6ZOR8zYiSEGZqYTrma+HpsXfc76CZrSaeaiEsyiTtEte5oLUPVlnxEweF48xzI9jll4mdtbMT2a
	trzZOKuUJoXPnJotarIIHzaUtk4nqrMrnSEN7BuaF3ld1qE2AjdQF+Cj6UtZCW0RkiJcycKIxbl
	lEO3QmpcJSMwgk/CVR4DLLkbo4gqg/54NDdtgkyeHUp5RMdiDAECY9Ez/DhVVbLiy7MhOyFKkif
	oVlI7TBNq0aNaLyfzTZV885HaQym4etn5Y49+UfKQe3n0c0wQ5eBfWEPDIvYKlJsRxkRLMVWsJ5
	8OvMbrXLR60+GolR688Y0mDEEsg2nViMuZ5cMA/dVOaAVoHsW5oHe+mQMgLeDKlGOdlGNMQZglP
	nfzTq09GJETbh0OZLfxKtnPW1NSVMej4OOrgiq2yX9c42wfVuLM/k6WFcYnC09kadSGxLXPYPwy
	vEk+qX5F165lSG3/4Xd06yujmHljXUTs4E5IxEyrw88EjrrlVLTnsweUoxr7dpVdfpNmdesGFzW
	NZUAPcDKJJD9UhpaYmeLOURqUGt4mwQ7yF9xeuhIPekr3xu09X5kN1c8jp8F++yblVzk8xMUfZd
	kPzQmoa0BrQyqCCY+2CZa2Ps2kgrnNndGgpF+H88G/BjhzWiwBfV0vJAOLJheL48q5lWH3Hq/1u
	M3RnNs0lY8MqMWGfv2bRWME/IPzZvqP/PSi6qkkoVxhAlmsFQ/q8KNZI7uRIBveeROFYwpO6fWK
	MfD2xaeoFf9nrdttpb76jG4IBRgsSD8HOfJf1jr92M9t+VaDgmkAOBJcbO2GV86NA/5DIdrNqJY
	NKnp
X-Received: by 2002:a05:693c:8955:10b0:386:9cae:abef with SMTP id 5a478bee46e88-386bf39f8b9mr18156755eec.36.1796005317986;
        Sun, 29 Nov 2026 18:21:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm110103069eec.5.2026.11.29.18.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 18:21:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH 2/2] gawk: Use SPDX operators in the pma-if-64bit LICENSE append
Date: Sun, 29 Nov 2026 18:21:53 -0800
Message-ID: <20261130022153.3374969-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130022153.3374969-1-khem.raj@oss.qualcomm.com>
References: <20261130022153.3374969-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 02:22:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251568
Content-Type: text/plain; charset="utf-8"

With PACKAGECONFIG pma-if-64bit, LICENSE:${PN} gained "& AGPL-3.0-or-later",
which bitbake warns about as old syntax. Use AND instead.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta/recipes-extended/gawk/gawk_5.4.1.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/gawk/gawk_5.4.1.bb b/meta/recipes-extended/gawk/gawk_5.4.1.bb
index ba28f8832a..d1a5114a4d 100644
--- a/meta/recipes-extended/gawk/gawk_5.4.1.bb
+++ b/meta/recipes-extended/gawk/gawk_5.4.1.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504 \
                     file://support/pma.h;md5=bb0026ee5e8b950e67d670dd2d60cc93;beginline=8;endline=19"
 
 LICENSE:${PN} = "GPL-3.0-or-later"
-LICENSE:${PN}:append = " ${@bb.utils.contains('PACKAGECONFIG', 'pma-if-64bit', ' & AGPL-3.0-or-later', '', d)}"
+LICENSE:${PN}:append = " ${@bb.utils.contains('PACKAGECONFIG', 'pma-if-64bit', ' AND AGPL-3.0-or-later', '', d)}"
 
 PACKAGECONFIG ??= "readline mpfr"
 # Make native builds lean
