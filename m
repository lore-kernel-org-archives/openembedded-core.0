Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4230.1796933722594432319
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=F96SzxIe;
 spf=pass (domain: gmail.com, ip: 209.85.128.49, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso1748985e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933721; x=1797538521; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NMXsRuHRgSGTTmv0d4AZFCbn3O9YazonGbkhUJI93cw=;
        b=F96SzxIeQGsC9NpuEts5bxp15GcNZQkHjkrOI2XS+xlYBmNtuF65Rv1M306D3uD2pL
         jqjbLY1i8P8zuoRNaNYS8btaJo/xsOZ5i0ahNwxlIUJodxh85DAVnugqjCiyVS67+nHN
         DXVkV+gKgagtK4vcRJT3NhwsNASWih476/QrkM/YtOJTn4qWw98sina1iQi8OIURzWuS
         wAqI+TwQTZsJTZtowTXqz/aMDMpVENAvvbOTrwzl6onWr4eBJgxpbgeAsS5pKlLZ4rte
         NBbFqJamdWe+eeTBQEmIrRWzf42fN2wA3ghzLTNtEwHNPYCLCocKy/d0azWJvU8/MseX
         7QGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933721; x=1797538521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NMXsRuHRgSGTTmv0d4AZFCbn3O9YazonGbkhUJI93cw=;
        b=c7YJXP08seytaSEZBjnHkvj5iaTs1pklcqULUgSTE8S4d3aOrIHccdhKoDPMOyPPiD
         QYFqkLm80/ikWuRIEVB1H2rGjccDyQAUHZKMeOQfM0jbXT6mr2eBswYEnDzCnVlY12si
         5rNTEwImXqxVJGTZBYI/EpeUe9FNvBiiKC3/LaCd3T7W/iM79ysrJahaRLMPfQM+KySa
         iH1UwEmPAfwoqiryyi9XyDNJzFviqVXzO1E9fwEhzHNBN16hXyOBSjHI58KDLPrsucZd
         J2GXPPNELIw7SLCkU0ZwWZ4H0bUmnd0JwcUgnu5YlQLYAS1wq/rdO27GtMlygixU7KUd
         jpVA==
X-Gm-Message-State: APuU4Z9zmBPbf135QUjF2U/o/yiB5Mup/ySjza6DrO0Y0Y5oiVHP/2oG
	nUqwrBXezVj8IqKRyIPuC5hPAhkgNoa/Z/yCh65t/c2icF+kVrCLjOiXLizxjQ==
X-Gm-Gg: AZFdTZfWo0MpKzYdckjYLeNeQeX5h4LH/DwZTDRIcEYGS9OmtjhRGFCXWNMfI3eTvbG
	L36TiODNO+k514F+y8UlF0n712Sg7JRB3fEItvFgANDOsx+PGSoSB6mYr3zHhre0PWlwpCIWag9
	YO8MCxkoBiQISyXFRjJE0saStVVlQoOT0m6chwoj2KdDhbGpdgIlEcj77L+KxHVElnjbrrcqCdo
	JhVLgjTfyhRtIaKhV8Zu9/lj6CUdFl0kf2JTy9EfQO3wHYAYFq22USZArhvV0aWM4l/LtLa/pl7
	YgRruMoneMNC/aJe6JTFkrqHLscwNYradoU8LujbiebEuvD7qa2iHkvDmJSi9MAEtdXza9jBtBp
	Vj3uZAw3eYONwVaripUASS/xrbdfWFT8umlCFqYKzHfKZ94fZ9BWU4wmRDwJzQG2iVwF86kGeXs
	+3vw4DRum5ZO8fkeU6mvwcj0YhqmAOwQQrapkAxYsxF4xdYTjypv0L255g23iYv1oz/ndagBXvF
	D3dIiCSCPLewoy0jESpLVLSJNOcQCkd0AuIF7czXDcu4hgHt1uDlQi6s2RwPfXA5Zq/7cV2JjSz
	MzENkWaEs1WPi393564+/iUNvTdT14GXDp2jSuAnHetS71ZWoMpoT79oHjo5M1vAok4nB5GKrMg
	hzkFAPhCTEFA=
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id 5b1f17b1804b1-4bc279fdd3amr8647915e9.7.1796933721084;
        Thu, 10 Dec 2026 12:15:21 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:20 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 02/25] less: upgrade 704 -> 710, correct a zstd ptest that is using less
Date: Thu, 10 Dec 2026 21:14:52 +0100
Message-ID: <20261210201515.809939-2-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252560
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Do not set LESSTEST=1 globally, as this build and installs the main
less executable in 'test mode' which isn't correct. Rather, build
and install test-specific less after the fact in install_ptest task
(this avoids possible confusion in main install task).

Correct a zstd ptest that is using less.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 meta/recipes-extended/less/files/run-ptest    |  2 +-
 .../less/{less_704.bb => less_710.bb}         | 11 +++----
 ...h-suppress-non-zero-exit-code-when-r.patch | 29 +++++++++++++++++++
 meta/recipes-extended/zstd/zstd_1.6.0.bb      |  1 +
 4 files changed, 35 insertions(+), 8 deletions(-)
 rename meta/recipes-extended/less/{less_704.bb => less_710.bb} (88%)
 create mode 100644 meta/recipes-extended/zstd/zstd/0001-tests-zstdless.sh-suppress-non-zero-exit-code-when-r.patch

diff --git a/meta/recipes-extended/less/files/run-ptest b/meta/recipes-extended/less/files/run-ptest
index 42a2869c844..52a231b8218 100644
--- a/meta/recipes-extended/less/files/run-ptest
+++ b/meta/recipes-extended/less/files/run-ptest
@@ -1,3 +1,3 @@
 #! /bin/sh
 
-./runtest -l /usr/bin/less -t lesstest -O d lt/*
+./runtest -l ./less_t -t lesstest -O d lt/*
diff --git a/meta/recipes-extended/less/less_704.bb b/meta/recipes-extended/less/less_710.bb
similarity index 88%
rename from meta/recipes-extended/less/less_704.bb
rename to meta/recipes-extended/less/less_710.bb
index dc841a9ae66..d0cc5f47220 100644
--- a/meta/recipes-extended/less/less_704.bb
+++ b/meta/recipes-extended/less/less_710.bb
@@ -29,25 +29,22 @@ SRC_URI = "http://www.greenwoodsoftware.com/${BPN}/${BPN}-${PV}.tar.gz \
            file://run-ptest \
            "
 
-SRC_URI[sha256sum] = "20a0b0a2bb2525fa53c7eee9beb854b4c9cf172eabb209af7020743547bfe9fb"
+SRC_URI[sha256sum] = "d1008fb78dcae1323ddab664bcb352a61f022b1b131bd8018548e021d975ec7a"
 
 UPSTREAM_CHECK_URI = "http://www.greenwoodsoftware.com/less/download.html"
 
 inherit autotools ptest update-alternatives
 
-EXTRA_OEMAKE += "LESSTEST=1"
-
 inherit autotools update-alternatives
 
-do_compile_ptest () {
-        oe_runmake -C ${S}/lesstest
-}
-
 do_install_ptest () {
+        LESSTEST=1 oe_runmake
+        LESSTEST=1 oe_runmake -C ${S}/lesstest
         cp ${S}/lesstest/lesstest ${D}${PTEST_PATH}
         cp ${S}/lesstest/runtest ${D}${PTEST_PATH}
         cp ${S}/lesstest/lt_screen ${D}${PTEST_PATH}
         cp -r ${S}/lesstest/lt ${D}${PTEST_PATH}
+        cp ${B}/less_t ${D}${PTEST_PATH}
 }
 
 RDEPENDS:${PN}-ptest:append = " perl-module-getopt-std perl-module-cwd perl-module-file-basename locale-base-en-us"
diff --git a/meta/recipes-extended/zstd/zstd/0001-tests-zstdless.sh-suppress-non-zero-exit-code-when-r.patch b/meta/recipes-extended/zstd/zstd/0001-tests-zstdless.sh-suppress-non-zero-exit-code-when-r.patch
new file mode 100644
index 00000000000..4550bf0a711
--- /dev/null
+++ b/meta/recipes-extended/zstd/zstd/0001-tests-zstdless.sh-suppress-non-zero-exit-code-when-r.patch
@@ -0,0 +1,29 @@
+From 52614a2915561e7528ce632496542d68be801757 Mon Sep 17 00:00:00 2001
+From: Alexander Kanavin <alex@linutronix.de>
+Date: Tue, 8 Dec 2026 11:00:34 +0100
+Subject: [PATCH] tests/zstdless.sh: suppress non-zero exit code when reading a
+ non-existent file
+
+Newer versions of less started returning one in this case, and the test
+started failing with an unexpected exit code:
+https://github.com/gwsw/less/commit/7c85230feb5007ec37d930f465b53fb5336a634c
+
+Force it to zero, so that all versions of less are supported (and any possible
+future lines after the failing one are still executed).
+
+Upstream-Status: Submitted [https://github.com/meta/zstd/pull/5143]
+Signed-off-by: Alexander Kanavin <alex@linutronix.de>
+---
+ tests/cli-tests/cltools/zstdless.sh | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tests/cli-tests/cltools/zstdless.sh b/tests/cli-tests/cltools/zstdless.sh
+index a0697bde6..71fa0b9e0 100755
+--- a/tests/cli-tests/cltools/zstdless.sh
++++ b/tests/cli-tests/cltools/zstdless.sh
+@@ -7,4 +7,4 @@ zstdless file.zst
+ println "+ pass parameters"
+ zstdless -N file.zst # This parameter does not produce line #s when piped, but still serves to test that the flag went to less and not zstd
+ println "+ bad path"
+-zstdless bad.zst >&2
++zstdless bad.zst >&2 || true
diff --git a/meta/recipes-extended/zstd/zstd_1.6.0.bb b/meta/recipes-extended/zstd/zstd_1.6.0.bb
index 6e4e07050a2..249d9b84fbe 100644
--- a/meta/recipes-extended/zstd/zstd_1.6.0.bb
+++ b/meta/recipes-extended/zstd/zstd_1.6.0.bb
@@ -15,6 +15,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=0822a32f7acdbe013606746641746ee8 \
 SRC_URI = "git://github.com/facebook/zstd.git;branch=release;protocol=https;tag=v${PV} \
            file://run-ptest \
            file://0001-cli-tests-skip-zstd-max-level-when-memory-is-insuffi.patch \
+           file://0001-tests-zstdless.sh-suppress-non-zero-exit-code-when-r.patch \
            "
 
 SRCREV = "916e8e70b33317d469a41ee837e47317807815c8"
-- 
2.47.3

