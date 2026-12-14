Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77057.1797260622451662336
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:03:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=alexander.sverdlin@siemens.com header.s=fm2 header.b=aj9TwuCq;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.227, mailfrom: fm-456497-20261214150338451bc4c91200020786-n2c_8i@rts-flowmailer.siemens.com)
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 20261214150338451bc4c91200020786
        for <openembedded-core@lists.openembedded.org>;
        Mon, 14 Dec 2026 16:03:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=g/3SgjrMLfEUchpoHZetu3ARXFWi0bsRsM7OkCHIdo0=;
 b=aj9TwuCqpmch17D1RUWjNthazYBOQsWoJcH2z+gBGZn2/EVBJ9iGgM84zA2+VdNWPq3JX3
 Oxv89449QztIs8BcEjQybFqHPL7U+VpHDXfZDtIkpMA7wPcj8+aT911dJ6oHEmVwMMuEtPIh
 Bq8B+BMyLAut5H+uodQibmTik45w5FuiCBKK+iFMLdxhLAbbvSBKAnCOuCWnNg6m82V1bOf6
 yHfSe+lZeg0LWbPWG9E53cV3iQJbI7IpIsAUKBy28zGAbm30LaQxWyNSX3J+ciTswtK+sOLp
 NWdsadJXrBoM6p090WEU0oPL9QGwueMgS4+O2wGG2jwbu1Q0X8FCR5ZA==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Bruce Ashfield <bruce.ashfield@gmail.com>
Subject: [PATCH] make-mod-scripts: also run modules_prepare
Date: Mon, 14 Dec 2026 16:02:50 +0100
Message-ID: <20261214150334.4057153-1-alexander.sverdlin@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:03:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252808
Content-Type: text/plain; charset="utf-8"

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

Since linux-next commit 1b9279a567d0
("kbuild: move scripts/mod target out of single-build"),
scripts/mod/modpost is no longer built by the "prepare" target but by the
new "modpost_prepare" target, which only "modules_prepare" and "modpost"
depend on. As a result kernel-build-artifacts lacks modpost and all
out-of-tree kernel modules fail to build with:

  No rule to make target '.../kernel-build-artifacts/scripts/mod/modpost',
  needed by 'Module.symvers'.  Stop.

"make modules_prepare" is the target documented in
Documentation/kbuild/modules.rst for preparing a kernel tree for external
modules, and has been available since long before any kernel version still
in use. Run it in addition to the existing targets. It is only defined if
CONFIG_MODULES=y, so skip it otherwise.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 .../make-mod-scripts/make-mod-scripts_1.0.bb           | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
index 18768c1ec4..981eb05d6a 100644
--- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
+++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
@@ -30,9 +30,17 @@ export LOCALVERSION = "${KERNEL_LOCALVERSION}"
 # Build some host tools under work-shared.  CC, LD, and AR are probably
 # not used, but this is the historical way of invoking "make scripts".
 #
+# modules_prepare is the documented target for preparing external module
+# builds and the only one that builds scripts/mod/modpost on newer kernels.
+# It is only defined with CONFIG_MODULES=y.
+#
 do_configure() {
 	unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
-	for t in prepare scripts_basic scripts; do
+	targets="prepare scripts_basic scripts"
+	if grep -q '^CONFIG_MODULES=y$' ${STAGING_KERNEL_BUILDDIR}/.config; then
+		targets="$targets modules_prepare"
+	fi
+	for t in $targets; do
 		oe_runmake CC="${KERNEL_CC}" LD="${KERNEL_LD}" \
 		AR="${KERNEL_AR}" OBJCOPY="${KERNEL_OBJCOPY}" \
 		STRIP="${KERNEL_STRIP}" \
-- 
2.56.1

