Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62574.1797898956144520043
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=pO2SYs3v;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so1754895e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898955; x=1798503755; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=10rsmWbGlANnCymMQG5ucSVPrO3A+aGTmT24x0grVIc=;
        b=pO2SYs3vEsrkKl8I25RM6Y2krKi5EnzZ6P/m4C6uTzuF10/qGdHCoMQjRAILwifDlA
         m9dOAXiqK+zOHhiqRP+G7mBLODqujDXdo+ttJViKdfliwcDHnea1smz+fwMyLFrDsmCQ
         t68I1RPmzxMakHZQN6YxgP3hfazb+VY+2dEh7ggQWH2ZMkRfUwyLi37FDVpf0yr/DCAH
         PgYZbm22E0zwpzVQpI79mjNxNNHqXrfA4p1sowEosj6uSrIe7s1k7Jej5idByi6cn3Wz
         1pwLiO3U02ZHQO9AvkScZzH0aIwDM1LmKv+YfIw3Fal8wvoj4wiKSu5hbckpEHvfhEpn
         0c/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898955; x=1798503755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=10rsmWbGlANnCymMQG5ucSVPrO3A+aGTmT24x0grVIc=;
        b=XNT8cWdjMx18TES2yK6PH+EBm/LQVAvaxUcV2LK8+Wrro+GRjIML1DIqBd/KJd3sOB
         EI3cEMeavCGPu3f0kAlXuxMKACt8Qoq/olJlv42tLMHJvKyFsG5D3/VGqcu/G2kpHC0u
         kQc9mtfdQYu0bNeV3FXrDj9qEaBWkods0A/JJ05bqgPbBU6G+tB3nTuk+vi7e3PIhNfL
         /Th24WOT6RyUJLdddgMu8PbSQjkgQR4mps3bvi+ATdSuTh6d6+zyoKvQhPQ/aPbRUELz
         muiSjcHtZX6ZYu+bvv9Q1BpZSM7Yak0aA/eRakqt9XL+UcLHu9D7k4qAQ/OICwvn4wV6
         7iHQ==
X-Gm-Message-State: AB4q+uFsPiG2WwSf3PN2VQCL82Dg+UscET8cWKRI2clUppr4fHr4sIEW
	NMxg4BYf5j5l/mfoQrChoKBVAJGUKxvNzjUpR9IEey9s28RDtZkqubQB6G04PXUSetFx6ktCmiD
	5hXe4d0U=
X-Gm-Gg: AZFdTZf3MOgaKOSbmRDzLeITV7AbcG5Khm+KngjGe4EHG41u6n4QWIRGYV5Dl1DsOfT
	YuPDrQ5+AT9JAW5GGWFjEXOHF/Y5AV+AvW3Vxu2vkUndNOFBdexqx9dqBROE4S5Htvw7mZvCFxE
	M+xwu2epd7oAJBblCIONcZdz+ec0VdEzheS8pVN/5OUSXUhMpkGf8dWvzrqUwQDnWmuzh2Y09KY
	dOF00+qI/Zij7nJ/3Gc8/b8eMitzZGJzmBWYfhicKYaG0X7FL6ugYH/+QMgAvJ4auBQATdZUiBX
	jbwLyz9MST5BNCyK5GTFD59Vas0m8V7FFgt0A27PeKEEvmXnCWck3eFqQqUyWUp3CUZObNVi4gy
	/gClB2UJCQGvKub8ehRXexie6OwdNH7aCyp/Ks7gUsQabsISS+T5DQlxzCPIzZ9aNVxZkhUhBZt
	7YTepSS46/ecsZMvmUdKYQUt6K3XcXG/gbX5D5G3TEJtAD1YBzUMB/3ET7pB9DViuYKEGUoCVal
	Ke1DVTir8fB2R16qYPrIyRw7fsY/hwbbttm03wrRAY3oBiJiUy6paGoRb3apQ/sgZOmXIWvp4Kr
	yjZmhilXaAGA+M7/qwWpRtN8dd60hSnM3nOLiYY1oKW4VOIc0sBGSC6s0Dc7mNbaKa90Qw+QSBw
	Az0kZnfdlqIwcXsMPDdkEXShc1xQJ6eMEKYzUjXVyv1lJNXa2Vg==
X-Received: by 2002:a05:600c:4e91:b0:4bd:a2ff:c0c6 with SMTP id 5b1f17b1804b1-4bdcf8bfc73mr5414245e9.32.1797898954640;
        Mon, 21 Dec 2026 16:22:34 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.33
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:33 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 16/34] sqlite3: fix CVE-2026-50813
Date: Tue, 22 Dec 2026 01:21:48 +0100
Message-ID: <e5062f7dc33a46ae3d3183506b590111ce86f665.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253521
Content-Type: text/plain; charset="utf-8"

From: Jakub Szczudlo (Nokia) <jakub.szczudlo@nokia.com>

Backport patch to fix CVE-2026-50813.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-50813

Upstream fix:
  https://github.com/sqlite/sqlite/commit/c597ed79d1bd03f57198d10d1f431adda293cf2e

Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../sqlite/sqlite3/CVE-2026-50813.patch       | 48 +++++++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.53.4.bb |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch

diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch b/meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch
new file mode 100644
index 00000000000..ec99bc7dd69
--- /dev/null
+++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch
@@ -0,0 +1,48 @@
+From c597ed79d1bd03f57198d10d1f431adda293cf2e Mon Sep 17 00:00:00 2001
+From: dan <Dan Kennedy>
+Date: Thu, 21 May 2026 14:58:36 +0000
+Subject: [PATCH] Fix a buffer overread in the session module that could occur when
+ processing a corrupt changeset.
+
+FossilOrigin-Name: 869a51ae84dfaaf824c872e4b3024f35eea7fa67bb584759a2d42ebf8404ef6e
+
+CVE: CVE-2026-50813
+Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/c597ed79d1bd03f57198d10d1f431adda293cf2e]
+
+Backport Changes:
+- Regenerated the hunks against the sqlite3.c of the 3.53.4 autoconf
+  tarball; unlike 3.45.3/3.51.3, 3.53.4 already contains
+  sessionVarintGetSafe() (added in 3.52.0), so both hunks of the
+  upstream commit apply.
+- Omitted ext/session/sessionC.test, manifest and manifest.uuid because
+  the autoconf tarball does not carry them
+
+Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
+---
+ sqlite3.c | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/sqlite3.c b/sqlite3.c
+index 0644a39..79b517e 100644
+--- a/sqlite3.c
++++ b/sqlite3.c
+@@ -234100,7 +234100,9 @@ static int sessionVarintLen(int iVal){
+ ** bytes read.
+ */
+ static int sessionVarintGet(const u8 *aBuf, int *piVal){
+-  return getVarint32(aBuf, *piVal);
++  int ret = getVarint32(aBuf, *piVal);
++  *piVal = (*piVal & 0x7FFFFFFF);
++  return ret;
+ }
+ 
+ /*
+@@ -234115,7 +234117,7 @@ static int sessionVarintGetSafe(const u8 *aBuf, int nBuf, int *piVal){
+     memcpy(aCopy, aBuf, nBuf);
+     aRead = aCopy;
+   }
+-  return getVarint32(aRead, *piVal);
++  return sessionVarintGet(aRead, piVal);
+ }
+ 
+ /* Load an unaligned and unsigned 32-bit integer */
diff --git a/meta/recipes-support/sqlite/sqlite3_3.53.4.bb b/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
index ea5d690c74b..5df951aaaf4 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.53.4.bb
@@ -34,6 +34,7 @@ SRC_URI += "file://0001-Add-option-to-disable-zlib.patch \
 	file://CVE-2026-119376.patch \
 	file://CVE-2026-119371.patch \
 	file://CVE-2026-119591.patch \
+	file://CVE-2026-50813.patch \
 "
 SRC_URI[sha256sum] = "0e9483900e92cd5de8fd48d16bf9200145a61f7fd5be542a5ac81d8a9516eb9c"
 
