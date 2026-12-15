Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.98964.1797337933394516989
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:32:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=QwDzfMhX;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.218.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5235be7be9so111693766b.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337932; x=1797942732; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VV3MK872iWMvK8/cf097pZTGJquJlJA+2V2eYnxW5aM=;
        b=QwDzfMhXG/7iupl8JgKmlJR1i2igxl7I7xroNHTs1kyhnhVFnObMy+mgyCdORYxdrr
         K23K0c5mp+yq7hnzzksJr7h4G+Bf4pB/P+9USQArl6827aZv2Ozngx7tyPp6KSXOqteQ
         GqtCqq2luJMzY4SYAsNXz6mMSKx1io+mXQ+9c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337932; x=1797942732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VV3MK872iWMvK8/cf097pZTGJquJlJA+2V2eYnxW5aM=;
        b=AptUOO97BmFilEhySd0uOyNfr5/lUMdhDGstS4+MnzNGMpGdu/xT4nY6TvZM3ixN/I
         fPhYEh5f8hB44x+uQTyiB3lt/a4VXLEF/9B2RYenO3Kd70LPYUsOymRDUhR3FHsz0ft1
         IDJdKb0Q/gaZXwfeJ4Mezg/8rD6K6fW4c0JtlNCsQB9mjS0fzzE/LaLlOPCV05LaAARo
         9jmo5nl9CGFg7k/8iS5MZfEkgQZSsXp217qhpdaZaUVc+yFj0vsyB/SkVpd4EpwxlsAJ
         gbU9BYHW+6oL1LkCqpcuc2P1McUbdzPjOTnxQPeUKf9b2FM1Sh0e6BRK59vtI7My6nvC
         z30w==
X-Gm-Message-State: AB4q+uEosvEe+DZECse2NFZV9lUVZkjDrYPw5ff1eJr0kDToS+ylvXW6
	QD/jYNSfsloGiU8qmD1Gpl1wDWnCcdWcR7lb/z+lNQKoK6qGkAvUOWOCkzO92iGyOm+V1jVcAGi
	hTHFBUIE=
X-Gm-Gg: AZFdTZfFuePyzx4TdNg3ajMGHTIHkJ0qcHx9SDWOscZik7Q7lfHYjj62jky1uw7nZUT
	QVjsr1r7/ung8wv2eOwIE+zIJmN370r+QXST/fboQSLAmGYmZh1amKBMQIbAKmuVVh8AlH/XzLO
	WVEnaZ2MfvvvWCRXc+L8fioZujZp6eMoNVWmq+NCgXbfiOCQ0excmBwqAOIpQvr2hnqZbBQNcPS
	DUNoFvJuG/+m2QmuQdvK25ZMYgeRsLYDR7W/3rC3uqG5y6vtYlL4n35l5HsoiWEHwwqI1DP+QfH
	o5fgAArDjy9zyn02RKopz0RSXUgPS/aukSUtD0+KIZKp2qI+6FtL2bmaxObV8+YqF275un0NdZn
	lJ2KaAcMeDnS0kDDMgZb98jf6ifU5xFjoHqlZTeFPfSucY5OWFtM9vikf/R3ToTKVBYtYx63K3t
	kyFreijsbLIsfv4ni0SJ0ghKBJxRMxvlx89ieLA63rdt6TdIW0YK2c9dxQ2KsdNs5WLXjbO5XCG
	gXTd4msv9go4GeujwSVSbAk1kunjxp0cTnw7YWd1DDHWrtA++fDFuG+oo18Sl4kc3Ro6f44D+K7
	DPk6Ak8FePEp2y9Gpn47Q1Cl9hPiKtzQZDJoj5MxmYnKwTyCLIBzhzJy
X-Received: by 2002:a17:906:478e:b0:c55:c939:6ddf with SMTP id a640c23a62f3a-c564b99f025mr165227566b.40.1797337931521;
        Tue, 15 Dec 2026 04:32:11 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm3364849f8f.13.2026.12.15.04.32.10
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:10 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/7] classes/recipes: Use a boolean for SSTATE_SKIP_CREATION
Date: Tue, 15 Dec 2026 12:32:03 +0000
Message-ID: <20261215123206.255801-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
References: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:32:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252890
Content-Type: text/plain; charset="utf-8"

Covert to a boolean type and access with getBool().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-devtools/rust/rust-static-musl-test_0.1.bb        | 2 +-
 meta/classes-global/sstate.bbclass                            | 2 +-
 meta/classes-recipe/baremetal-image.bbclass                   | 2 +-
 meta/classes-recipe/create-spdx-image-3.0.bbclass             | 2 +-
 meta/classes-recipe/image.bbclass                             | 4 ++--
 meta/classes-recipe/populate_sdk_base.bbclass                 | 2 +-
 meta/classes-recipe/populate_sdk_ext.bbclass                  | 2 +-
 meta/classes/create-spdx-3.0.bbclass                          | 2 +-
 meta/classes/externalsrc.bbclass                              | 2 +-
 9 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/meta-selftest/recipes-devtools/rust/rust-static-musl-test_0.1.bb b/meta-selftest/recipes-devtools/rust/rust-static-musl-test_0.1.bb
index 442c24c1da9..d99954fec1b 100644
--- a/meta-selftest/recipes-devtools/rust/rust-static-musl-test_0.1.bb
+++ b/meta-selftest/recipes-devtools/rust/rust-static-musl-test_0.1.bb
@@ -17,4 +17,4 @@ inherit cargo
 
 COMPATIBLE_HOST = ".*-musl.*"
 
-SSTATE_SKIP_CREATION = "1"
+SSTATE_SKIP_CREATION = True
diff --git a/meta/classes-global/sstate.bbclass b/meta/classes-global/sstate.bbclass
index 217d7cfafb3..0035b9b623a 100644
--- a/meta/classes-global/sstate.bbclass
+++ b/meta/classes-global/sstate.bbclass
@@ -683,7 +683,7 @@ def sstate_package(ss, d):
     d.setVar('SSTATE_BUILDDIR', sstatebuild)
     d.setVar('SSTATE_INSTDIR', sstatebuild)
 
-    if d.getVar('SSTATE_SKIP_CREATION') == '1':
+    if d.getBool('SSTATE_SKIP_CREATION'):
         return
 
     sstate_create_package = ['sstate_report_unihash', 'sstate_create_and_sign_package']
diff --git a/meta/classes-recipe/baremetal-image.bbclass b/meta/classes-recipe/baremetal-image.bbclass
index 7a6e71853b9..2359389941d 100644
--- a/meta/classes-recipe/baremetal-image.bbclass
+++ b/meta/classes-recipe/baremetal-image.bbclass
@@ -92,7 +92,7 @@ python do_rootfs(){
 # Assure binaries, manifest and qemubootconf are populated on DEPLOY_DIR_IMAGE
 do_image_complete[dirs] = "${TOPDIR}"
 SSTATETASKS += "do_image_complete"
-SSTATE_SKIP_CREATION:task-image-complete = '1'
+SSTATE_SKIP_CREATION:task-image-complete = True
 do_image_complete[sstate-inputdirs] = "${IMGDEPLOYDIR}"
 do_image_complete[sstate-outputdirs] = "${DEPLOY_DIR_IMAGE}"
 do_image_complete[stamp-extra-info] = "${MACHINE_ARCH}"
diff --git a/meta/classes-recipe/create-spdx-image-3.0.bbclass b/meta/classes-recipe/create-spdx-image-3.0.bbclass
index 64cb065632a..2aebf45e356 100644
--- a/meta/classes-recipe/create-spdx-image-3.0.bbclass
+++ b/meta/classes-recipe/create-spdx-image-3.0.bbclass
@@ -63,7 +63,7 @@ python do_create_image_sbom_spdx() {
 }
 addtask do_create_image_sbom_spdx after do_create_rootfs_spdx do_image_complete before do_build
 SSTATETASKS += "do_create_image_sbom_spdx"
-SSTATE_SKIP_CREATION:task-create-image-sbom-spdx = "1"
+SSTATE_SKIP_CREATION:task-create-image-sbom-spdx = True
 do_create_image_sbom_spdx[sstate-inputdirs] = "${SPDXIMAGEDEPLOYDIR}"
 do_create_image_sbom_spdx[sstate-outputdirs] = "${DEPLOY_DIR_IMAGE}"
 do_create_image_sbom_spdx[stamp-extra-info] = "${MACHINE_ARCH}"
diff --git a/meta/classes-recipe/image.bbclass b/meta/classes-recipe/image.bbclass
index 41d9284327b..9d3b9f91022 100644
--- a/meta/classes-recipe/image.bbclass
+++ b/meta/classes-recipe/image.bbclass
@@ -310,7 +310,7 @@ fakeroot python do_image_complete () {
 }
 do_image_complete[dirs] = "${TOPDIR}"
 SSTATETASKS += "do_image_complete"
-SSTATE_SKIP_CREATION:task-image-complete = '1'
+SSTATE_SKIP_CREATION:task-image-complete = True
 do_image_complete[sstate-inputdirs] = "${IMGDEPLOYDIR}"
 do_image_complete[sstate-outputdirs] = "${DEPLOY_DIR_IMAGE}"
 do_image_complete[stamp-extra-info] = "${MACHINE_ARCH}"
@@ -347,7 +347,7 @@ fakeroot python do_image_qa () {
 addtask do_image_qa after do_rootfs before do_image
 
 SSTATETASKS += "do_image_qa"
-SSTATE_SKIP_CREATION:task-image-qa = '1'
+SSTATE_SKIP_CREATION:task-image-qa = True
 do_image_qa[sstate-inputdirs] = ""
 do_image_qa[sstate-outputdirs] = ""
 python do_image_qa_setscene () {
diff --git a/meta/classes-recipe/populate_sdk_base.bbclass b/meta/classes-recipe/populate_sdk_base.bbclass
index e645fec424d..3f3dfb5c571 100644
--- a/meta/classes-recipe/populate_sdk_base.bbclass
+++ b/meta/classes-recipe/populate_sdk_base.bbclass
@@ -258,7 +258,7 @@ fakeroot python do_populate_sdk() {
     populate_sdk_common(d)
 }
 SSTATETASKS += "do_populate_sdk"
-SSTATE_SKIP_CREATION:task-populate-sdk = '1'
+SSTATE_SKIP_CREATION:task-populate-sdk = True
 do_populate_sdk[cleandirs] += "${SDKDEPLOYDIR}"
 do_populate_sdk[sstate-inputdirs] = "${SDKDEPLOYDIR}"
 do_populate_sdk[sstate-outputdirs] = "${SDK_DEPLOY}"
diff --git a/meta/classes-recipe/populate_sdk_ext.bbclass b/meta/classes-recipe/populate_sdk_ext.bbclass
index 4baa1be74ef..0102aecaec9 100644
--- a/meta/classes-recipe/populate_sdk_ext.bbclass
+++ b/meta/classes-recipe/populate_sdk_ext.bbclass
@@ -846,7 +846,7 @@ do_populate_sdk_ext[nostamp] = True
 SDKEXTDEPLOYDIR = "${WORKDIR}/deploy-${PN}-populate-sdk-ext"
 
 SSTATETASKS += "do_populate_sdk_ext"
-SSTATE_SKIP_CREATION:task-populate-sdk-ext = '1'
+SSTATE_SKIP_CREATION:task-populate-sdk-ext = True
 do_populate_sdk_ext[cleandirs] = "${SDKEXTDEPLOYDIR}"
 do_populate_sdk_ext[sstate-inputdirs] = "${SDKEXTDEPLOYDIR}"
 do_populate_sdk_ext[sstate-outputdirs] = "${SDK_DEPLOY}"
diff --git a/meta/classes/create-spdx-3.0.bbclass b/meta/classes/create-spdx-3.0.bbclass
index a8083b1840a..1318eddfb27 100644
--- a/meta/classes/create-spdx-3.0.bbclass
+++ b/meta/classes/create-spdx-3.0.bbclass
@@ -479,4 +479,4 @@ python do_create_deploy_sbom_setscene() {
     sstate_setscene(d)
 }
 addtask do_create_deploy_sbom_setscene
-SSTATE_SKIP_CREATION:task-create-deploy-sbom = "1"
+SSTATE_SKIP_CREATION:task-create-deploy-sbom = True
diff --git a/meta/classes/externalsrc.bbclass b/meta/classes/externalsrc.bbclass
index df86f64af46..048731f10cb 100644
--- a/meta/classes/externalsrc.bbclass
+++ b/meta/classes/externalsrc.bbclass
@@ -92,7 +92,7 @@ python () {
         d.setVar('SRC_URI', ' '.join(local_srcuri))
 
         # sstate is never going to work for external source trees, disable it
-        d.setVar('SSTATE_SKIP_CREATION', '1')
+        d.setVar('SSTATE_SKIP_CREATION', True)
 
         if d.getVar('CONFIGUREOPT_DEPTRACK') == '--disable-dependency-tracking':
             d.setVar('CONFIGUREOPT_DEPTRACK', '')
