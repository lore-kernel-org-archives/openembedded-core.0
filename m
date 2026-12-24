Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10537.1798125230473879211
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 07:13:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=oJQ9m2bp;
 spf=pass (domain: gmail.com, ip: 209.85.210.177, mailfrom: yamane07ynct@gmail.com)
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f24950ad78so1330346b3a.0
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 07:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798125230; x=1798730030; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUJn5WWnKr0W1s7QVbKQ0jMY5ZV0vaoPOeJ6BSqCzZo=;
        b=oJQ9m2bpABHvARmItGUPPzbt3RgYvDbcnMCifMjRz5iQr1+0BYZUsGaiv4KWlMvLoj
         E/ZgV/bOeH6z1UEGJGtAkkZLq5u0TBZLwoEIuCzZ40hgHik91cmLLNJzWtuTD5W/UsFx
         DnzxgumCvSjiVvzL+JteCStLbXov1WrcTqrraFF6E+9ah42zkaSmnG9gEOFtkSZdfEvX
         3jrSINdfzlN1/LdoLl86YRTdTgJJXEIGE26NtqDlDDk4holSFMLS3oFkWfXk6KBmFEqh
         GJuWCNCM0FrwxiBhNX19slriOb5k/cU/Xoomeo6md/rTP7nGLMCR0VE7P+oyty0cNxKn
         ehYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125230; x=1798730030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rUJn5WWnKr0W1s7QVbKQ0jMY5ZV0vaoPOeJ6BSqCzZo=;
        b=Pt8D5xLZciQNNWlj3lnuzIuzHYfNBw+wyFPOo3Vn7IjicZdU3qNet9QuFLhg+HKe0s
         FhmBywEqhdm359OZ+QhUjCOv0GkEL4iPXn16f9mv13n7n1nnucMc2mEZKQE9I/ujXEMi
         CycwSjh00Vbs02vLbNFs7rDeV3EdjABol9uE5Jp1lA0B3v6JUWGgx7IZOaVAtZy0Iuok
         tTU3NAKVPs0AoyyEniFAeCdW0VLtpU/wxtcBL+BgbT32QGi3n112KoXpUEGVNzne83Mc
         C+TaCB3BBLggnPlwInwXlmPOwA6h3vxYDbgoNnddiUSUzhcQYNkwBBL6BKoEuym+Bs61
         ++mw==
X-Gm-Message-State: AB4q+uGbAoE4iQ9ZHCyrsjIVNOugLDA/GHgyJUcctM0mnFH1HH+3yIa3
	Bflt4YODu1lUgJ8SU0gPCP4aLxp3gKcbqGRRCFlT9HKu7X+/LGHV8M1w4b/rVKPY
X-Gm-Gg: AZFdTZdPLpUQUaZSLFgbrYjD1nGt1uUTP9aAAuavsjimvrblxC6EJzd31rORg2xc5He
	GlN3GvtJqPt3WYFGahUUQeevk5rkn14X/JJm11Pg907rdwz7d+jxU41PPeuJ4wtvtxAnqE5nSS/
	otHIW+Q0LiXVuSLyChmwbf1+XZauPB0aHXT/0Ik3ytq5hYB8pZgf3GbqfQjEB1/zklKWccyU3jN
	8/x9s0OH7fREoHL7DTq4zOg/z4NLGF3S9yFLwqJaSAV6GsIRQvCGFWrODGhQuHdp972ebrs1s/N
	Ac3jvkocISK+FQsYH24pMhdVd88X7hycoSSIlkbfNdSB7b7rPX/+Yg5tqePq1Inv1Zmk9EmR8Bg
	OyYJkgK/ivm2vCa41vQZXBF5a62xl/6ABFQV7J90yLsGSYhH7F6SxD9f+45wwUKMsWzGwz9hiHK
	tip53GQJSOTFwHDmVeKXwxnfITcMkAVOw8HMNEiB1I3KN9qfMsQC50LLe7mEtIuyGQLC525OD3y
	4w0KKrXEGzQruQtSoLxo6tTUNlOiDrQjBNdAU8NsN2TJKKSQEr+MfZaPtds27on0aOesvZz7EYI
	EtxYdEfAvAWMDclhn9u4Gf0+IVI3ezucwV08/GiN38eoyL4RgAoDjS7WCdij9ew3dLVgAkhM
X-Received: by 2002:a05:6a00:9514:b0:8e3:c5fc:8ddf with SMTP id d2e1a72fcca58-8f274bc843bmr7514393b3a.6.1798125229672;
        Thu, 24 Dec 2026 07:13:49 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b0e0sm13279819b3a.17.2026.12.24.07.13.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:13:49 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 2/2] patchtest: selftest: add cases for test_pylint
Date: Fri, 25 Dec 2026 00:13:16 +0900
Message-ID: <20261224151313.99862-6-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224151313.99862-4-yamane07ynct@gmail.com>
References: <20261224151313.99862-4-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 15:13:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253654
Content-Type: text/plain; charset="utf-8"

There were none, so it went unnoticed that the test passed for every
patch. Cover a new and a modified file, as the test compares the
messages for modified files with those from before the patch.

[YOCTO #16566]

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 .../selftest/files/PyLint.test_pylint.1.fail  | 26 ++++++++++++++++++
 .../selftest/files/PyLint.test_pylint.1.pass  | 25 +++++++++++++++++
 .../selftest/files/PyLint.test_pylint.2.fail  | 27 +++++++++++++++++++
 .../selftest/files/PyLint.test_pylint.2.pass  | 26 ++++++++++++++++++
 4 files changed, 104 insertions(+)
 create mode 100644 meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.fail
 create mode 100644 meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.pass
 create mode 100644 meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.fail
 create mode 100644 meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.pass

diff --git a/meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.fail b/meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.fail
new file mode 100644
index 0000000000..15870701cb
--- /dev/null
+++ b/meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.fail
@@ -0,0 +1,26 @@
+From 367ff4a7ea4f06c310a9226c423de09447ccb776 Mon Sep 17 00:00:00 2001
+From: Patchtest Selftest <selftest@example.org>
+Date: Thu, 24 Dec 2026 12:00:00 +0000
+Subject: [PATCH] meta-selftest: add pylint_test
+
+This should fail the test_pylint test for a new file: twice() calls
+add() with an argument missing.
+
+Signed-off-by: Patchtest Selftest <selftest@example.org>
+---
+ meta-selftest/lib/pylint_test.py | 6 ++++++
+ 1 file changed, 6 insertions(+)
+ create mode 100644 meta-selftest/lib/pylint_test.py
+
+diff --git a/meta-selftest/lib/pylint_test.py b/meta-selftest/lib/pylint_test.py
+new file mode 100644
+index 0000000000..d463ddd368
+--- /dev/null
++++ b/meta-selftest/lib/pylint_test.py
+@@ -0,0 +1,6 @@
++def add(a, b):
++    return a + b
++
++
++def twice(a):
++    return add(a)
diff --git a/meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.pass b/meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.pass
new file mode 100644
index 0000000000..6594d44767
--- /dev/null
+++ b/meta/lib/patchtest/selftest/files/PyLint.test_pylint.1.pass
@@ -0,0 +1,25 @@
+From c714c05cf3a204ad701233d1fff4269b80d8f67f Mon Sep 17 00:00:00 2001
+From: Patchtest Selftest <selftest@example.org>
+Date: Thu, 24 Dec 2026 12:00:00 +0000
+Subject: [PATCH] meta-selftest: add pylint_test
+
+This should pass the test_pylint test for a new file.
+
+Signed-off-by: Patchtest Selftest <selftest@example.org>
+---
+ meta-selftest/lib/pylint_test.py | 6 ++++++
+ 1 file changed, 6 insertions(+)
+ create mode 100644 meta-selftest/lib/pylint_test.py
+
+diff --git a/meta-selftest/lib/pylint_test.py b/meta-selftest/lib/pylint_test.py
+new file mode 100644
+index 0000000000..5a953a4da8
+--- /dev/null
++++ b/meta-selftest/lib/pylint_test.py
+@@ -0,0 +1,6 @@
++def add(a, b):
++    return a + b
++
++
++def twice(a):
++    return add(a, a)
diff --git a/meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.fail b/meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.fail
new file mode 100644
index 0000000000..128f6cb57e
--- /dev/null
+++ b/meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.fail
@@ -0,0 +1,27 @@
+From 93c26948a895061c9bf30bf99ed26e21fcf2f42f Mon Sep 17 00:00:00 2001
+From: Patchtest Selftest <selftest@example.org>
+Date: Thu, 24 Dec 2026 12:00:00 +0000
+Subject: [PATCH] pseudo_pyc_test1: add twice()
+
+This should fail the test_pylint test for a modified file: twice()
+calls add() with an argument missing.
+
+Signed-off-by: Patchtest Selftest <selftest@example.org>
+---
+ meta-selftest/lib/pseudo_pyc_test1.py | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/meta-selftest/lib/pseudo_pyc_test1.py b/meta-selftest/lib/pseudo_pyc_test1.py
+index b59abdd536..c1f59f107f 100644
+--- a/meta-selftest/lib/pseudo_pyc_test1.py
++++ b/meta-selftest/lib/pseudo_pyc_test1.py
+@@ -1 +1,9 @@
+ STRING = "pseudo_pyc_test1"
++
++
++def add(a, b):
++    return a + b
++
++
++def twice(a):
++    return add(a)
diff --git a/meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.pass b/meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.pass
new file mode 100644
index 0000000000..5968c5dc46
--- /dev/null
+++ b/meta/lib/patchtest/selftest/files/PyLint.test_pylint.2.pass
@@ -0,0 +1,26 @@
+From f8eda905474f487d58f56ddddbf74cb38460ffda Mon Sep 17 00:00:00 2001
+From: Patchtest Selftest <selftest@example.org>
+Date: Thu, 24 Dec 2026 12:00:00 +0000
+Subject: [PATCH] pseudo_pyc_test1: add twice()
+
+This should pass the test_pylint test for a modified file.
+
+Signed-off-by: Patchtest Selftest <selftest@example.org>
+---
+ meta-selftest/lib/pseudo_pyc_test1.py | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/meta-selftest/lib/pseudo_pyc_test1.py b/meta-selftest/lib/pseudo_pyc_test1.py
+index b59abdd536..509f86af63 100644
+--- a/meta-selftest/lib/pseudo_pyc_test1.py
++++ b/meta-selftest/lib/pseudo_pyc_test1.py
+@@ -1 +1,9 @@
+ STRING = "pseudo_pyc_test1"
++
++
++def add(a, b):
++    return a + b
++
++
++def twice(a):
++    return add(a, a)
-- 
2.53.0

