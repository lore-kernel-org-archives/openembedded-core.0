Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1527.1797378001401548823
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=mbyqpNBn;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so10108565e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378000; x=1797982800; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lGnXr2QkUpYqlpkfY4nprTHv5sB8+CAa1bjEJE1epqY=;
        b=mbyqpNBn822bfvIWuYr1EDp7jsN8A+A3pIXSi+GiDt695VLldosgW9362t//h6kJXN
         EVLNnVZVFavPnEFLPkJNA146jxnYJN70cxXfsd9M0CTWc0Tv58gWQFFs6wt3D2hAMIxP
         HqpyCKyW+zw4SBPqTelUGFc/m31ZiSE9xi3IXh5ub+KaCo/vlcOchNfmBISMKlHPAvfE
         vV92G629RLYVg+oS+QPKr0LPO4oqQlurZFk45hXb8GkY8nf+qiWI8lg2SOBuPT3nRDjV
         9/f54kaFyCRTQvfeGps3hdFn3qM0UjDp1rQ/yLbQNzmJPwFq7i+wbnZ9264o+tX0CVhB
         y/2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378000; x=1797982800;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lGnXr2QkUpYqlpkfY4nprTHv5sB8+CAa1bjEJE1epqY=;
        b=izCOxVjSmqJFysbqaWW3M6w8K+dSlXeDC5xt/NPkx7jVdL2yuliRtBLUh2BGdlnUbw
         GAoyHX4iXOa9qa9j7picgvdOCfzFs8QUOsqGwhde6FazcnH6pxgrBNg9SEzCB3X06PMs
         +9Us47BJiYgbR7/qPgCaC6Kdpb0k+dL4sj+KbjuD7kDxYS6/9Jpeadna1KRz0GUkT1bV
         Rh6jhNMnRX9TelhjT/Qu4tDkiRpIR1AYYARBpwhELm9gcnTLhB3sQbdsgOIRDiaN9Wae
         pbug4jp8lEI6T/7IUymcSlbCkMzt4lKjwto7AmasIvteHdrcwTDOI7SODhh+6ciSHg92
         /HCQ==
X-Gm-Message-State: AB4q+uHdtDdVhwp1GTUGR3LiCJgzRo6tTN3kD6ynalbyK2ghAsv13zCV
	s50pCQLNBkbWnpPbc/Vnlqsnz5K4WqmfWRAuvhMkCzCDk97Er2yEbDki4GOX2EpfZzl9qmxDHQ9
	aFHkm66o=
X-Gm-Gg: AZFdTZcVUX5Xg80cWzA4uPdTA/sDodWpLhChtOra/cpgN2gCHjuPmhWMu04MF+m5W0F
	cIoSw7kBbIJM2vayujcgINq+IhLnQAk2IQIEk5T3KC/krdxIMNZDIVNZVF2VT19JmHqcziey3Dl
	SqdOsXzcpK/rDRPjSDjT6nJnKreCNnpbNePIgntHXCp1aTWpMZIAGaz+N+jXjehoGLsBvq0faPv
	3gvRQfQwELM5w3EYo8oISRr+MCzl6OYzuZxyfRs7cmml7O9l9q4V0LV9YzLKQpq16VaRlsgXuHm
	9aB2Mocl5MQUKAXiKbkSOSmhAyFeH/cLsRPsAp+NQ2l6doCRxW6wWh4flB1U+WtCus5jM8/Yd1B
	+PCnWlnvaOU2vGw3nBbq+R4iKorCj6b8U6prLZT6J+gE5FshC5A4lR+TxoJipg/s5KRmp/PHBkA
	Vpzw+lb74+3og/JGkUARUQ/OgqYBQ2zrjuye7MLnj/czRV30UjEu5PScmFUz6mKx01UCQlFGMlT
	N7cL9VfyK0sOCLjFW7U8U3S3N66y6+bn0ZF0teFE4Ak1bSRR2IKO8pz7szoJfQZgX2XPhiAw8L+
	E7MjQ04V6RODXsbhnCA4bgIxtCvKSRiRMcGP8VA79cc3zX5dM+f7lpPcd6VWlhRJyfs5H4H0oa6
	ycp4i6GgGBXRpTCALQJqsrMFL/FWbDR88QZXNe0cZbeG2SfCs0Q==
X-Received: by 2002:a05:600c:1988:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd92c777cdmr14876875e9.3.1797377999849;
        Tue, 15 Dec 2026 15:39:59 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.59
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:59 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 45/78] u-boot: Fix CVE-2025-70290
Date: Wed, 16 Dec 2026 00:38:40 +0100
Message-ID: <415fc3c1e059f656eea656bd4130152a752d6226.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253002
Content-Type: text/plain; charset="utf-8"

From: Mandar Kamble <MandarMahesh.Kamble@windriver.com>

An issue was discovered in Denx U-Boot before 2026.04. An integer
overflow vulnerability in the ZFS filesystem support can be triggered by
malformed on-disk metadata. The issue may result in incorrect memory
allocation followed by out-of-bounds memory access, potentially leading
to a crash or arbitrary code execution during the boot process.

Upstream patch:
[https://git.u-boot-project.org//u-boot/u-boot/-/commit/c8f0294285f6588322363e1711bc57118e6fc9a3]

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2025-70290]
[https://security-tracker.debian.org/tracker/CVE-2025-70290]

Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../u-boot/files/CVE-2025-70290.patch         | 48 +++++++++++++++++++
 meta/recipes-bsp/u-boot/u-boot_2026.01.bb     |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2025-70290.patch

diff --git a/meta/recipes-bsp/u-boot/files/CVE-2025-70290.patch b/meta/recipes-bsp/u-boot/files/CVE-2025-70290.patch
new file mode 100644
index 00000000000..f9ae8f11ede
--- /dev/null
+++ b/meta/recipes-bsp/u-boot/files/CVE-2025-70290.patch
@@ -0,0 +1,48 @@
+From c8f0294285f6588322363e1711bc57118e6fc9a3 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Timo=20tp=20Prei=C3=9Fl?= <t.preissl@proton.me>
+Date: Fri, 9 Jan 2026 11:24:51 +0000
+Subject: [PATCH] fs: prevent integer overflow in zfs_nvlist_lookup
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+An integer overflow in nvlist size calculation could lead
+to under-allocation and heap buffer overflow.
+
+Signed-off-by: Timo tp Preißl <t.preissl@proton.me>
+Reviewed-by: Simon Glass <simon.glass@canonical.com>
+Reviewed-by: Tom Rini <trini@konsulko.com>
+
+CVE: CVE-2025-70290
+
+Upstream-Status: Backport [https://git.u-boot-project.org//u-boot/u-boot/-/commit/c8f0294285f6588322363e1711bc57118e6fc9a3]
+
+Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
+---
+ fs/zfs/zfs.c | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/fs/zfs/zfs.c b/fs/zfs/zfs.c
+index 410a61aa..c7502c34 100644
+--- a/fs/zfs/zfs.c
++++ b/fs/zfs/zfs.c
+@@ -1617,6 +1617,7 @@ zfs_nvlist_lookup_nvlist(char *nvlist, char *name)
+ 	char *ret;
+ 	size_t size;
+ 	int found;
++	size_t alloc;
+ 
+ 	found = nvlist_find_value(nvlist, name, DATA_TYPE_NVLIST, &nvpair,
+ 							  &size, 0);
+@@ -1627,7 +1628,10 @@ zfs_nvlist_lookup_nvlist(char *nvlist, char *name)
+ 	 * nvlist to hold the encoding method, and two zero uint32's after the
+ 	 * nvlist as the NULL terminator.
+ 	 */
+-	ret = calloc(1, size + 3 * sizeof(uint32_t));
++	if (__builtin_add_overflow(size, 3 * sizeof(uint32_t), &alloc))
++		return 0;
++
++	ret = calloc(1, alloc);
+ 	if (!ret)
+ 		return 0;
+ 	memcpy(ret, nvlist, sizeof(uint32_t));
diff --git a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
index 8dd15cf9cdc..409e5b67900 100644
--- a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
+++ b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
@@ -5,6 +5,7 @@ DEPENDS += "bc-native dtc-native gnutls-native python3-pyelftools-native"
 
 SRC_URI += "file://CVE-2026-46728.patch \
             file://CVE-2026-29009.patch \
+            file://CVE-2025-70290.patch \
 "
 
 CVE_STATUS[CVE-2026-33243] = "cpe-incorrect: NVD currently maps this CVE to denx:u-boot, but that mapping is incorrect for U-Boot; the U-Boot-side FIT issue is tracked separately as CVE-2026-46728 and is fixed by the included U-Boot backport."
