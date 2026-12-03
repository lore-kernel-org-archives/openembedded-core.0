Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7895.1796276041288039690
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 21:34:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AvUWPOin;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: ragaprasanth@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38747f42472so14467eec.0
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 21:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276041; x=1796880841; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F4QWCobdE1UGvW4V+uqRbaqh4VeCBVefARDFwOyEyJo=;
        b=AvUWPOin8GQjO1mJcQZChr6Lf+PaiK+7dNT9xhpHOl1GUOJYEbZiJsHMQtMMUNboGw
         I6J+kgvswVd8IzQb80MQoMnAR8hxlaLBq3Epy0xcrg7F37SIx6KL49fQXDBfvcP0rygA
         UIVSn4A8wNGUOXjRPWzbnx75TEqoYw0s8JGInqF/gSo/oTUkq7/hVkm/CeFW+QGRQIPg
         PLTXpWd3wjCjhMTrHCxH2CKycD8pK9YnFJPDKoECD/x/NjnkP6EwlHiVZEd2VYdJLiTn
         1dLZG1VI186G8R3+loDjrhFVpw9Z9r6RpF+UoZNn2JikbOKNUVyZDzz67RLx1krwec06
         ERew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276041; x=1796880841;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F4QWCobdE1UGvW4V+uqRbaqh4VeCBVefARDFwOyEyJo=;
        b=isVeZ3EuClB5mJus5h2kW3tcRPD+sMHCty/qRWFpxy1U/ZytoMa4ayMAnfE67CoCqQ
         akssm8+OswI6XT9BNggMubV2bMqPY2MYlV5z3EJm9EZRzZnz5a6X7SvUvNac6/sW/xSO
         LjrMZeRX0KhcH0skS6gVhkucSPy8QIMOpDxcPftYDOu35QKeiU07TMpevShic64tadot
         9A45xgVSHiMIqg1IiYTDS1t78ttAZ8bPIe8y8dATiuOHkzoLTslEK3io1s9DEXehShxE
         VAMgTr+RNnrNGq7wMEmMIR1OEzXtuoiM1rcKpU32DBNOjiknEvms6aWX+DDQ3Idf1AII
         D/VA==
X-Gm-Message-State: APuU4Z/yHGvK7JuhgmmS9prqtBvS7CZymSyHjKXbStZe523Zv1l5GdCs
	ZraC+SHUkMxv6Ox7c4JL05inI623uMrTj5CHzQu157dIGXxvqbLOtptLqyoXwut3
X-Gm-Gg: AZFdTZfwj6+HNjGmR8Tv4047Cb35Ocdd54Lle9NgG/4NWX4dcU3m6iGPkEE02os5+bx
	zrOkiuNpIQRaSZmKYf2C28IUe9x/B+ZpAxjFPaZDFWmNhyy3yxDitT8WH1qaiU/qPsL2wFcJ0TT
	3Bu/kmoRornb1LaM/Zu76db+nLSaWC/gjxoNo4VQB2qFfxoQbuUAckZhi9ipd3OFZi2yaQ4qdmc
	ZsWdAKaU6j1NKrKBrzKMZvQT4Abf0xutEjqxC+j0JFYyPfW9uTPIl8/RLyzT6uioMCv0RB4ZDUx
	0vAXTX2/6I/60p6sl8czkcVuXHlM+bzh7Zz/1xCD/RY3HJNqXleQ+G/67qeYrDSJ3VquYsjQiRc
	lFPG9CJzhpXbXuL0AAk7cZKkaiUblskGP+nZF74ZeDwOvgTHhbp6+zYxWE6ArS1PyfmNSAia7yg
	s9doF3gQ0QMpbx/IO+IbYq9vvqXg4S4zOcQVuk+LyHOmDCo8DJ7nRmOYcOr99XsFhqy6OJw0a7p
	p79/oh98gaPyeEQagoxASgFCbnYCjgsvl3zyFj3ZbCFbeEpRUenWNEwJsOoWsWv7nvysBO9yc7v
	r4cHpWCuTBcUDM5zgQQ6fko7uRnsVzqI3PxXtIDNe6b1KsyOWt8hl+C0xtnuNT++UOtL50t0T9B
	6m+cOYUgXng==
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr46968542eec.22.1796276040440;
        Wed, 02 Dec 2026 21:34:00 -0800 (PST)
Return-Path: <ragaprasanth@gmail.com>
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38744b79d1fsm2345709eec.30.2026.12.02.21.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:33:59 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH 1/2] improve_kernel_cve_report: stop when debug sources list no files
Date: Thu,  3 Dec 2026 14:33:47 +0900
Message-Id: <20261203053348.4024389-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 05:34:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251872
Content-Type: text/plain; charset="utf-8"

A kernel built without debug info (CONFIG_DEBUG_INFO_NONE) has only empty
entries in its debugsources file, and the script fails with an IndexError.
Skipping them is not enough: with no compiled files left, every CVE would
be ignored as not applicable. Skip entries without a path and stop with a
clear message if nothing is left.

Found with linux-fslc for imx6qdlsabresd.

AI-Generated: Uses Claude
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
 scripts/contrib/improve_kernel_cve_report.py | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/scripts/contrib/improve_kernel_cve_report.py b/scripts/contrib/improve_kernel_cve_report.py
index 41cbc1e222..76ba54d835 100755
--- a/scripts/contrib/improve_kernel_cve_report.py
+++ b/scripts/contrib/improve_kernel_cve_report.py
@@ -252,8 +252,14 @@ def read_debugsources(file_path):
             # We need to remove one level from the debug sources
             for source_list in json_data.values():
                 for source in source_list:
+                    # entries are empty if the kernel has no debug info
+                    if "/" not in source:
+                        continue
                     src = source.split("/",1)[1]
                     cfiles.add(src)
+    if not cfiles:
+        sys.exit(f"{file_path} lists no compiled sources: "
+                 "is the kernel built without debug info (CONFIG_DEBUG_INFO)?")
     return cfiles
 
 def check_kernel_compiled_files(compiled_files, cve_info):
-- 
2.34.1

