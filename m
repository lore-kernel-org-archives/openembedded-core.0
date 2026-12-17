Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19672.1797511395345175004
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 04:43:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=knxnyjgE;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C866AC072A3
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:43:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 20D74604ED
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:43:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E2E2D103C1A9D;
	Thu, 17 Dec 2026 13:43:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797511391; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=Ak7xrl2G7hijvK36tTREE1/VZp7ZVD2YEA7zVBf3BuY=;
	b=knxnyjgEMQd/FKFV1v065i+fkggZK4KQh91rWS9aUs/aThv5fZTvFXruD3/UNu/foqzCb9
	+AZmGuooSSgl3XLzeiYDrGPBHpExFCrM8VQJWPArXFHepSA4ilr4bIgjLbdWBqgPtV8mdl
	K41FzCIky22iv/bY9A+V+Jj1LJRVYvJY0Somd6Wr9seXRV6QL9+NLhUHFycHLANBdwXtqb
	GpVk//HDUcQ9FaJo4Fe/ToF72QjZ44ZsZQglCcrP/+LUC+zwHvMpC6l4sXQRUfY4T710fS
	lPJdSdg+blri0Bd8EA+yFuDVTXFzG9bdo3vW+USVUqoSatMywaAA7li+USyJmQ==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Thu, 17 Dec 2026 13:43:05 +0100
Subject: [PATCH v4] zstd: add bench, compress, dict, trace to PACKAGECONFIG
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-zstd-1-6-0-v4-1-00fa567a5000@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQWrDMBBFrxK0rsJoJI1xV71H6CKSxo1KYhXJM
 U2N717ZoWDTzfA//PdmEoVz5CJeD5PIPMYSU1+LeTkIfzn3HyxjqF0gICmFRv6UIUglSYIkVEx
 kEdgEUYGvzF38XmWn92cvd/fJflgMy+ISy5DyY/02qmX3J7Zb8ajqaW1nwZNrA9ObS2m4xv7o0
 00s6hG3cLODsQbdoIKAnQeD/2G9gTXsYF2D00TGNuACtHt4nudfU7x44jIBAAA=
X-Change-ID: 20261124-zstd-1-6-0-621e66520e4d
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3336;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=li9FFTnAjDZlMQwrUzXgzXnUR8np2AtSnUUMJzQghI0=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI9jZ08aqf0jiR8bYqYCDapgSn/vtU0TkR7317
 SmMB4IIl4mJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayPY2QAKCRDRgEFAKaOo
 NvfsD/9Lm6mSMeKqvcpUemIHg8VucfVsTAAonVSpqeEPOXfRUYeDFLq8bNUSJ84yWO5wl11v5eB
 O4h86CdJJifaTqAwh78bhC5Eq/u27Da97cbdxhCFQ6n4DqQLtOFLW/lHwCfAtGA8fOZzAIIZr83
 A8rvt/luchd49LZc1JezDGCKJVuxKC17hIHASVIxoB2y7m5eqhKpkzMdMr2jAgp7+H2hidmcd0a
 3aFKUr2dgbKb1psN+Yab/1zFbofCP3Ug/fBIZnq3N9nErqmYLMX94HdWBvXWleWA+a9DSl3SEI7
 ysWfhJOJdy1sy7cb3GZP1htiUHzFgvgnGSII4sxJZICCTdG9kxSg/WmVCn0knnB8snIDuCkYVTl
 tG6qFvgrpLlFeio6D+iQ8u8A4N2V2GYzLES8oUk+P9DhHh7lAIHdrFVo4OtvcR1i7bx0SHxepu6
 vyKPOvKhsO3BuKBJ2cOjLVSPJNrK/A+SHRZxLZgxtb8cRpv5QqusXNJQzU51pZtsb5s4LOEKU0z
 CLZi1Jjlbs83Hjl4GLeXnSz3m8ulayGG6GdyGeYPUm4lJwu0dzDMTR2aOwEpIY//Hyc62ftYDTl
 vRJu0sTgjYj/jcK9zJLNUZ+W35TPnEaaf034Hg0Pl/nYZyID5aooxKv9kT95pl/RHqpII/jCZe6
 q8Zfus4IAMPuOVA==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:43:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253194

Add some PACKAGECONFIG knobs matching zstd's configuration knobs:

- bench toggles the integrated benchmark module (now disabled by default)
- compress toggles zstd compression support (enabled by default)
- dict compiles zstd with support for the integrated dictionary builder
  (now disabled by default)
- trace can display a stack backtrace when execution
  generates a runtime exception (now disabled by default)

The bench and dict options are required for the ptest suite: enable them
for targets when the ptest distro feature is enabled, native build don't
need it.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Changes in v4:
- use ${@bb.utils.contains("PTEST_ENABLED", "1"... as suggested by Peter
  and Ross
- Link to v3: https://patch.msgid.link/20261130-zstd-1-6-0-v3-1-b3664570bd09@bootlin.com

Changes in v3:
- add back bench + dict for ptests
- Link to v2: https://patch.msgid.link/20261127-zstd-1-6-0-v2-1-37210d2fc042@bootlin.com

Changes in v2:
- Patch 1/2 was merged.
- Adjust PACKAGECONFIG options names and the ones enabled by default.
- My mistake, but some options have to be passed in MOREFLAGS with Zstd,
  so define it at the recipe-level and set it based on PACKAGECONFIG.
- Link to v1: https://patch.msgid.link/20261125-zstd-1-6-0-v1-0-95f50c6b9de6@bootlin.com
---
 meta/recipes-extended/zstd/zstd_1.6.0.bb | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-extended/zstd/zstd_1.6.0.bb b/meta/recipes-extended/zstd/zstd_1.6.0.bb
index 249d9b84fb..0d838e0774 100644
--- a/meta/recipes-extended/zstd/zstd_1.6.0.bb
+++ b/meta/recipes-extended/zstd/zstd_1.6.0.bb
@@ -23,9 +23,14 @@ UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 CVE_PRODUCT = "zstandard"
 
-PACKAGECONFIG ??= ""
+PACKAGECONFIG ??= "compress"
+PACKAGECONFIG:append = "${@bb.utils.contains("PTEST_ENABLED", "1", " bench dict", "", d)}"
+PACKAGECONFIG[bench] = ""
+PACKAGECONFIG[compress] = ""
+PACKAGECONFIG[dict] = ""
 PACKAGECONFIG[lz4] = "HAVE_LZ4=1,HAVE_LZ4=0,lz4"
 PACKAGECONFIG[lzma] = "HAVE_LZMA=1,HAVE_LZMA=0,xz"
+PACKAGECONFIG[trace] = ""
 PACKAGECONFIG[zlib] = "HAVE_ZLIB=1,HAVE_ZLIB=0,zlib"
 
 # See programs/README.md for how to use this
@@ -33,8 +38,18 @@ ZSTD_LEGACY_SUPPORT ??= "4"
 
 EXTRA_OEMAKE += "V=1"
 
+# Extra configuration tweaks have to be passed in MOREFLAGS when compiling
+# zstd, which we define using our PACKAGECONFIG definition. Passing them
+# directly via make -D... is a no-op.
+ZSTD_MOREFLAGS = "\
+    ${@bb.utils.contains("PACKAGECONFIG", "bench", "", "-DZSTD_NOBENCH", d)} \
+    ${@bb.utils.contains("PACKAGECONFIG", "compress", "", "-DZSTD_NOCOMPRESS", d)} \
+    ${@bb.utils.contains("PACKAGECONFIG", "dict", "", "-DZSTD_NODICT", d)} \
+    ${@bb.utils.contains("PACKAGECONFIG", "trace", "", "-DZSTD_NOTRACE", d)} \
+"
+
 do_compile () {
-    oe_runmake ${PACKAGECONFIG_CONFARGS} ZSTD_LEGACY_SUPPORT=${ZSTD_LEGACY_SUPPORT}
+    oe_runmake ${PACKAGECONFIG_CONFARGS} ZSTD_LEGACY_SUPPORT=${ZSTD_LEGACY_SUPPORT} MOREFLAGS="${ZSTD_MOREFLAGS}"
     oe_runmake ${PACKAGECONFIG_CONFARGS} ZSTD_LEGACY_SUPPORT=${ZSTD_LEGACY_SUPPORT} -C contrib/pzstd
 }
 

---
base-commit: 2351ed5c6d4cfc44f3501a3613f99a195bc13ebe
change-id: 20261124-zstd-1-6-0-621e66520e4d

