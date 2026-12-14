Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72178.1797243316888822600
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 02:15:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Xu/F/cRF;
 spf=pass (domain: gmail.com, ip: 209.85.128.42, mailfrom: c137.marques@gmail.com)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so26863625e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 02:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243315; x=1797848115; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NUmZDQ6pdysP1hNztjWLS7hJ4RGLVzwSqwsF9imu43w=;
        b=Xu/F/cRFgVJO2ahCQCQ29U88gP86y6Fd8uKNFsmv8aFnjf6CJQu9oYOCk5TmIaZukH
         fhnckZj8pnnR7ka4panBa+SVHvlFL1E5ZKPCb5vYXWGV7cF5LhyRFDhGMRHwuvdPYu3w
         UdorhqnrT87qpW/mY874nF07Z9HvGysTbZWIsgae40MxwipPaKbha4hMIr5lsnsTMLIx
         xnNZZUNiYz+KtaIsNG8P9c8YiYfLVX6a9Zwn/uyY/m+HscOEM09BSUJNM0IsHqObF1vk
         vBqpJqLhydcgdrjldozVBWka3lqySI9QxK6bxV/naXxIbQHQkzK8FLFdFIfJpjzK3lib
         dxnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243315; x=1797848115;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUmZDQ6pdysP1hNztjWLS7hJ4RGLVzwSqwsF9imu43w=;
        b=HDwXnOD9jRj7aiT0tdngahb5UriJ87hF5kQRL3aTuYa61URqoKrmKZL6iVgZ49ABGg
         wB2iFYt6QsugVneBsenJFd9VAZSGJCwSNHnupG/BrqO6VxQAcGDS/uYrL8jEo8b5aZhx
         vV2F64MRCFohMGierynWkAThCzAHxXjJY6rvAIXM4BXWQ8+DU6iHtipGe7pl9W+NFcG2
         vDMWg/T28V4+KD2Fmw8KofotrdBNN8IG8cgE4RSmv7V90ylQp5lQztXTRsSsyPv2ZL2W
         eofH+NiWaLVvAdT6HQmtIc7rwJ5TNSXnw4+ztioFL9j8zF5LS5eC0Vp8ZugSyR6oh/NN
         x7Pw==
X-Gm-Message-State: APuU4Z/xcnAeKluVoz2H00UzTzzcc5wxD3xYeZklA6ePpkhYROmCP1oL
	7klr8POspLJQHs70oOKNc3XlGtmOXzMnhpRB3B+3zYdDEtdUg3Tfcf1ajTbuyEexU3M=
X-Gm-Gg: AZFdTZcdv/ZFYBgtZz+dG55BXbTfrpMc5MGWkZOaEsaqXjBbK5T9sm1P68B1yejZ6E6
	kzwzdZkp9EGa+aU/GMP+1M+y+RTVeb13bdMv1kbYpC0b4W2rcl+2fccK/tkQslJZnRnYBD/uZDG
	HwOHCsxaqXQHlPTIcV3dwq5a23UJvLzTR3qRm/a5HXyuR++6Pld+AL1P4p/t38OA5Ltl2/VEuPu
	QO3GkQ2SEgo6jGs6ZVB3o0nSIrg8Bo7UrI/FkNzYGIbf7Zf6TYCkWYHdzlYjNMjw3MpHk1oL9HR
	zKGS9oJud7Mc5ODiJqHtdh4N7KfRKGkGjrshE4frT+ZWZgp1FtoS9E1oRFx7avly3kLca7KxbHv
	0Xsqo5yEyjDbVooAi+O/SUGZ/h/N8ffUDFqoReGj7r/RwYEQumC0RlWURh/2IBnVkDZAb+jZKjm
	CZFRzYasHwxIy9UB3Y/MkzLUOCrKqNN5k4FgREF2J7na69H6rbfNIRd59gqxMzw8YRHSDC5KJec
	R9obceyIJt7vMl+3Uj0B+a8XKsP86ItF9UfAjlsb6aATpgjbIjgpplwOPPiAywFv1kbPypol3IO
	6J7obr41ch4HJiqisi6XH7zhb+W/ceixyLFWiooL2sSObYibbb3GrrsjyA==
X-Received: by 2002:a05:600c:83c9:b0:4bc:8888:bef8 with SMTP id 5b1f17b1804b1-4bc88d50b55mr67348775e9.35.1797243315085;
        Mon, 14 Dec 2026 02:15:15 -0800 (PST)
Return-Path: <c137.marques@gmail.com>
Received: from pc ([213.205.68.220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091ecsm9427966f8f.9.2026.12.14.02.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:15:14 -0800 (PST)
From: Alexandre Marques <c137.marques@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	Prasanth R <ragaprasanth@gmail.com>,
	Prasanth R <prasanth.r@lineo.co.jp>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Alexandre Marques <c137.marques@gmail.com>
Subject: [blacksail][PATCH] spdx30_tasks: include the SDK target packages in the SDK SBOM
Date: Mon, 14 Dec 2026 10:15:10 +0000
Message-ID: <20261214101510.2897156-1-c137.marques@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 10:15:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252756
Content-Type: text/plain; charset="utf-8"

From: Prasanth R <ragaprasanth@gmail.com>

The SDK target and host parts both write sdk-rootfs.spdx.json. The host
part runs last and overwrites the target one, so the SDK SBOM lists the
nativesdk packages but none of the target sysroot packages.

Write separate target and host documents, with their own build IDs, and
include both in the SDK SBOM.

SPDX 2.2 wrote separate host and target SBOMs, so this was lost when
the SDK SBOM moved to SPDX 3.0.

AI-Generated: Uses Claude
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 06452702d0694c13534555e7097a772641c39f19)
Signed-off-by: Alexandre Marques <c137.marques@gmail.com>
---
As requested in the review of the wrynose series [1], this backports
patch 1/2 to blacksail. Patch 2/2 (a67f44021f, "spdx30_tasks: fix
missing SPDX runtime dependencies") is already in blacksail, so only
this one is needed.

The cherry-pick applies cleanly. Tested on top of blacksail
(28fa337f90) by building the core-image-minimal SDK for qemux86-64
with and without the patch and comparing the SBOMs: 458 packages,
20971 files and 51 vulnerabilities added, the nativesdk packages
unchanged, and the sdk-rootfs build split into sdk-rootfs-host and
sdk-rootfs-target.

oe-selftest -r spdx passes.

[1] https://patchwork.yoctoproject.org/comment/44183/

 meta/lib/oe/spdx30_tasks.py | 34 ++++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/meta/lib/oe/spdx30_tasks.py b/meta/lib/oe/spdx30_tasks.py
index b6456a214a..73b173e2fc 100644
--- a/meta/lib/oe/spdx30_tasks.py
+++ b/meta/lib/oe/spdx30_tasks.py
@@ -1577,7 +1577,9 @@ def sdk_create_spdx(d, sdk_type, spdx_work_dir, toolchain_outputname):
     )
     set_timestamp_now(d, sdk_rootfs, "builtTime")
 
-    sdk_build = objset.add_root(objset.new_task_build("sdk-rootfs", "sdk-rootfs"))
+    sdk_build = objset.add_root(
+        objset.new_task_build("sdk-rootfs-" + sdk_type, "sdk-rootfs")
+    )
     set_timestamp_now(d, sdk_build, "build_buildEndTime")
 
     objset.new_scoped_relationship(
@@ -1590,28 +1592,36 @@ def sdk_create_spdx(d, sdk_type, spdx_work_dir, toolchain_outputname):
     collect_build_package_inputs(d, objset, sdk_build, sdk_packages)
 
     objset.add_aliases()
-    oe.sbom30.write_jsonld_doc(d, objset, spdx_work_dir / "sdk-rootfs.spdx.json")
+    oe.sbom30.write_jsonld_doc(
+        d, objset, spdx_work_dir / ("sdk-rootfs-%s.spdx.json" % sdk_type)
+    )
 
 
 def create_sdk_sbom(d, sdk_deploydir, spdx_work_dir, toolchain_outputname):
-    # Load the document written earlier
-    rootfs_objset = oe.sbom30.load_jsonld(
-        d, spdx_work_dir / "sdk-rootfs.spdx.json", required=True
-    )
+    # Load the target and host documents written earlier
+    rootfs_objsets = []
+    rootfs = []
+    for sdk_type in ("target", "host"):
+        objset = oe.sbom30.load_jsonld(
+            d, spdx_work_dir / ("sdk-rootfs-%s.spdx.json" % sdk_type), required=True
+        )
+        root = objset.find_root(oe.spdx30.software_Package)
+        if root is None:
+            bb.fatal("Unable to find %s rootfs artifact" % sdk_type)
+        rootfs_objsets.append(objset)
+        rootfs.append(root)
+
+    rootfs_objset = rootfs_objsets[0]
 
     # Create a new build for the SDK installer
     sdk_build = rootfs_objset.new_task_build("sdk-populate", "sdk-populate")
     set_timestamp_now(d, sdk_build, "build_buildEndTime")
 
-    rootfs = rootfs_objset.find_root(oe.spdx30.software_Package)
-    if rootfs is None:
-        bb.fatal("Unable to find rootfs artifact")
-
     rootfs_objset.new_scoped_relationship(
         [sdk_build],
         oe.spdx30.RelationshipType.hasInput,
         oe.spdx30.LifecycleScopeType.build,
-        [rootfs],
+        rootfs,
     )
 
     files = set()
@@ -1658,7 +1668,7 @@ def create_sdk_sbom(d, sdk_deploydir, spdx_work_dir, toolchain_outputname):
         bb.warn(f"No SDK output files found in {sdk_deploydir}")
 
     objset, sbom = oe.sbom30.create_sbom(
-        d, toolchain_outputname, sorted(list(files)), [rootfs_objset]
+        d, toolchain_outputname, sorted(list(files)), rootfs_objsets
     )
 
     # Set supplier on root elements if SPDX_SDK_SUPPLIER is defined
