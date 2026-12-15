Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102247.1797347849783948202
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:17:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=alexander.sverdlin@siemens.com header.s=fm2 header.b=cw6Qdafk;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-456497-202612151517253f3156639300020701-hjrxlz@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 202612151517253f3156639300020701
        for <openembedded-core@lists.openembedded.org>;
        Tue, 15 Dec 2026 16:17:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=m+193y0INuQJ393O9Vp/LrtFLn4tFIVHFwqnsnyWUYc=;
 b=cw6QdafkYOAt1GWQqehUjTKN+J7I2jnANVSSde5c7n7xOZKkCRnQWoWl0iT0PsphG+QWh+
 G4B1Ki21Ygk0a1kweJorOQnm8XUrV9/77gXbDDBmwjQMmBh/9wLMFYEmvUQFDR6tXFcutcW9
 dv/HcYcq/jJNAA+kMhrMSIiG5IEInsAKbk43cFvdFUUpanrQvAKwAQzPkxealCndyWGxSDbz
 K+pU/LR1xZkI1/xE14/Bf7mktxPHtTa3YQq6+b14TECKT8tUFQu+w4Y7RjpKCzbNo01CiyF5
 6MK7q9rpWRpWKhRTYRw40gig5Uw+qwQxVrXx3eTMs217dkYyaZkAf0IQ==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Bruce Ashfield <bruce.ashfield@gmail.com>
Subject: [PATCH v2] make-mod-scripts: also run modules_prepare
Date: Tue, 15 Dec 2026 16:17:21 +0100
Message-ID: <20261215151723.2412905-1-alexander.sverdlin@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:17:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252905
Content-Type: text/plain; charset="utf-8"

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

No released kernel is affected; this prepares for Linux v7.5.

Kbuild commit 1b9279a567d0 ("kbuild: move scripts/mod target out of
single-build"), currently in linux-next and queued for v7.5, stops
building scripts/mod/modpost as part of "make prepare". With such a
kernel, kernel-build-artifacts lacks modpost and every external module
build fails with:

  No rule to make target '.../scripts/mod/modpost', needed by 'Module.symvers'.

Add modules_prepare, the documented target for preparing external module
builds, to the target list. It builds modpost on both old and new
kernels.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changelog:
v2:
- added modules_prepare make target independently from  CONFIG_MODULES=y
v1:
https://lore.kernel.org/all/20261214150334.4057153-1-alexander.sverdlin@siemens.com/

 meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
index 18768c1ec4..bc8397bf66 100644
--- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
+++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
@@ -32,7 +32,7 @@ export LOCALVERSION = "${KERNEL_LOCALVERSION}"
 #
 do_configure() {
 	unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
-	for t in prepare scripts_basic scripts; do
+	for t in prepare scripts_basic scripts modules_prepare; do
 		oe_runmake CC="${KERNEL_CC}" LD="${KERNEL_LD}" \
 		AR="${KERNEL_AR}" OBJCOPY="${KERNEL_OBJCOPY}" \
 		STRIP="${KERNEL_STRIP}" \
-- 
2.56.1

