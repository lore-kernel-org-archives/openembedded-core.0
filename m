Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2002.1798527117800974093
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 22:51:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=J2DqqAv0;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qti.qualcomm.com, ip: 205.220.168.131, mailfrom: bkosuri@qti.qualcomm.com)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mG941885437;
	Tue, 29 Dec 2026 06:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jhUiSZrD81K
	PZ8MKPB6/kCIQ6Y80/2awmuFu5Behwlo=; b=J2DqqAv0lr2CIxHHc3F+GT3Nyi+
	MYusD9eaBL5dXIT5D6RH1kHMvn4vHLb3MGTDQsq7x4hUnr88UKIiCNotvd/75OGz
	+OEmr99dc9ZeYkK3LY+o7cWjYEGtAtpTBlut9fCJAaWdsW5aoDISeqM8UNPyERJ8
	XOGpQ4z1AcMIEFnQfNAoz8p1iXktNltvPv6qTrpF7p/CQFoLGSFoXqrIfpIOFMRb
	csBWz6lTdNJQVrnGCYPZ1f28sL5sf5O2KUwHL0uPghk5SZjdNymkTzNxnrO/kiMs
	MEGy4hwIxI8ehbRyMNN1wTE+E3uoLjQKVAOa7ckLXMm5rudejJGFKMMdf0g==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qha8m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 06:17:47 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT6HiWB4005607;
	Tue, 29 Dec 2026 06:17:45 GMT
Received: from hu-bkosuri-hyd.qualcomm.com (hu-bkosuri-hyd.qualcomm.com [10.147.255.80])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTP id 6BT6Hiln4005590;
	Tue, 29 Dec 2026 06:17:44 +0000 (GMT)
From: Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
        Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
Subject: [PATCH v2 3/3] oeqa/sdk: add a gobject-introspection test
Date: Tue, 29 Dec 2026 11:47:44 +0530
Message-Id: <20261229061744.2507846-4-bkosuri@qti.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229061744.2507846-1-bkosuri@qti.qualcomm.com>
References: <20261216071735.90164-1-bkosuri@qti.qualcomm.com>
 <20261229061744.2507846-1-bkosuri@qti.qualcomm.com>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33508c cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=uYtyk3QKdgHuwW_EFeQA:9
X-Proofpoint-ORIG-GUID: 3PKY9E1_YYVVgefnjthtsVb_iHktgH4P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfX4LvhlANGAUvR
 Ceanqh89pe09/f17sQKkSJF5ssngVi1hPR3+H2pPieF2xH+pGTPH/F/AnQvT0r4wplTG785qoEE
 K4KsMNT5xQ+KgUE9RYWmEIR7lu7Pqj3iBFML+BhE3DoY8SmC9kvwa3A0Bbfz/0tFUfm0vuqHn+B
 CHRSRy4eI6xW3K+uhzuKkNXguaokRt3R8ygEa8QiwrY7qIZxpImQUHw0KpdJ4OybwBn4wFNl/YQ
 QGMF94BmCowTo34HurgRJLIGXyVipR+eo3SaXZdPk71QaZX7ZWlg8lTF7Gfa9b7rerfqYTVcE35
 bUHy7kaUGQmsSqhntoAkI3ionxd101uRmeZX8Dj/pn9V4MQZX0qVuC29W+11RTQijxgSPHXgNoA
 1hI3okqmBWP/IJOU1G537PJDH4J4Y+fnVf3ZN5vSxjk1gBkS44PtsKC9P9kLE88rG1X1sDceavf
 4f5p5kCd37rCO/GXXzQ==
X-Proofpoint-GUID: 3PKY9E1_YYVVgefnjthtsVb_iHktgH4P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNCBTYWx0ZWRfX15oYY8EHieCS
 al6pXve5rtP7i6ilswpUBILp/GysRvZmvzza5nCELbhbEbaTxtRt1UD1BS3dojTkq+0Yo6FmsDc
 hC1g4SF+LOJ4hWD8vpk4rSssjRGSo0s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290024
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 06:53:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253780
Content-Type: text/plain; charset="utf-8"

Build a small GObject library with the SDK and generate
GIR and typelib data from it via g-ir-scanner-wrapper
and g-ir-compiler-wrapper.

AI-Generated: Uses Claude Code
Signed-off-by: Bala Sai Kosuri <bkosuri@qti.qualcomm.com>
---
 .../oeqa/sdk/cases/gobject_introspection.py   | 79 +++++++++++++++++++
 .../sdk/files/gobject-introspection/tester.c  | 40 ++++++++++
 .../sdk/files/gobject-introspection/tester.h  | 21 +++++
 3 files changed, 140 insertions(+)
 create mode 100644 meta/lib/oeqa/sdk/cases/gobject_introspection.py
 create mode 100644 meta/lib/oeqa/sdk/files/gobject-introspection/tester.c
 create mode 100644 meta/lib/oeqa/sdk/files/gobject-introspection/tester.h

diff --git a/meta/lib/oeqa/sdk/cases/gobject_introspection.py b/meta/lib/oeqa/sdk/cases/gobject_introspection.py
new file mode 100644
index 0000000000..2835f464e7
--- /dev/null
+++ b/meta/lib/oeqa/sdk/cases/gobject_introspection.py
@@ -0,0 +1,79 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+import os
+import shutil
+import unittest
+
+from oeqa.sdk.case import OESDKTestCase
+from oeqa.sdkext.context import OESDKExtTestContext
+
+from oeqa.utils.subprocesstweak import errors_have_output
+errors_have_output()
+
+class GObjectIntrospectionTest(OESDKTestCase):
+    """
+    Test that the nativesdk gobject-introspection cross-compilation wrappers can
+    generate GIR and typelib data for a target library from within the SDK. This
+    exercises g-ir-scanner-wrapper (which runs the scanned binary through qemu)
+    and g-ir-compiler-wrapper (which runs the target g-ir-compiler through qemu).
+    """
+
+    @classmethod
+    def setUpClass(cls):
+        cls.src_dir = os.path.join(cls.tc.sdk_dir, "gobject-introspection")
+        shutil.rmtree(cls.src_dir, ignore_errors=True)
+        os.makedirs(cls.src_dir)
+        srcfiles = os.path.join(cls.tc.sdk_files_dir, "gobject-introspection")
+        for f in ("tester.h", "tester.c"):
+            shutil.copyfile(os.path.join(srcfiles, f),
+                            os.path.join(cls.src_dir, f))
+
+    def setUp(self):
+        if isinstance(self.tc, OESDKExtTestContext):
+            raise unittest.SkipTest("%s does not support the extensible SDK" % self.id())
+        # Host wrappers (g-ir-scanner-wrapper, g-ir-compiler-wrapper) live in the
+        # gobject-introspection-tools package (debian-renamed to
+        # libgirepository-1.0-tools). It RDEPENDS on nativesdk-qemu.
+        self.ensure_host_package("gobject-introspection-tools",
+                                 "libgirepository-1.0-tools",
+                                 recipe="gobject-introspection")
+        # g-ir-compiler-wrapper runs the target g-ir-compiler through qemu.
+        self.ensure_target_package("gobject-introspection-tools",
+                                   "libgirepository-1.0-tools",
+                                   recipe="gobject-introspection")
+
+    def test_gobject_introspection(self):
+        d = self.src_dir
+
+        # Build a small GObject shared library with the SDK cross-compiler.
+        self._run('cd %s && $CC -shared -fPIC $CFLAGS '
+                  '$(pkg-config --cflags gobject-2.0) '
+                  '-o libtester-1.0.so tester.c '
+                  '$(pkg-config --libs gobject-2.0)' % d)
+
+        # Generate a GIR file; the wrapper links the library and runs the
+        # scanned helper binary through qemu.
+        self._run('cd %s && g-ir-scanner-wrapper --warn-all --no-libtool '
+                  '--namespace=Tester --nsversion=1.0 '
+                  '--library=tester-1.0 -L%s '
+                  '--include=GObject-2.0 '
+                  '$(pkg-config --cflags gobject-2.0) '
+                  '--output=Tester-1.0.gir tester.h tester.c' % (d, d))
+        gir = os.path.join(d, "Tester-1.0.gir")
+        self.assertTrue(os.path.isfile(gir) and os.path.getsize(gir) > 0,
+                        "g-ir-scanner-wrapper did not produce a GIR file")
+
+        # Compile the GIR into a typelib via the wrapper.
+        self._run('cd %s && g-ir-compiler-wrapper Tester-1.0.gir '
+                  '--output=Tester-1.0.typelib' % d)
+        typelib = os.path.join(d, "Tester-1.0.typelib")
+        self.assertTrue(os.path.isfile(typelib) and os.path.getsize(typelib) > 0,
+                        "g-ir-compiler-wrapper did not produce a typelib")
+
+    @classmethod
+    def tearDownClass(cls):
+        shutil.rmtree(cls.src_dir, ignore_errors=True)
diff --git a/meta/lib/oeqa/sdk/files/gobject-introspection/tester.c b/meta/lib/oeqa/sdk/files/gobject-introspection/tester.c
new file mode 100644
index 0000000000..cb9ccfbf78
--- /dev/null
+++ b/meta/lib/oeqa/sdk/files/gobject-introspection/tester.c
@@ -0,0 +1,40 @@
+/*
+ * Copyright OpenEmbedded Contributors
+ *
+ * SPDX-License-Identifier: MIT
+ */
+
+#include "tester.h"
+
+struct _TesterThing {
+    GObject parent_instance;
+};
+
+G_DEFINE_TYPE(TesterThing, tester_thing, G_TYPE_OBJECT)
+
+static void tester_thing_class_init(TesterThingClass *klass) { (void)klass; }
+static void tester_thing_init(TesterThing *self) { (void)self; }
+
+/**
+ * tester_thing_new:
+ *
+ * Returns: (transfer full): a new #TesterThing
+ */
+TesterThing *tester_thing_new(void)
+{
+    return g_object_new(TESTER_TYPE_THING, NULL);
+}
+
+/**
+ * tester_thing_add:
+ * @self: a #TesterThing
+ * @a: first addend
+ * @b: second addend
+ *
+ * Returns: the sum of @a and @b
+ */
+gint tester_thing_add(TesterThing *self, gint a, gint b)
+{
+    (void)self;
+    return a + b;
+}
diff --git a/meta/lib/oeqa/sdk/files/gobject-introspection/tester.h b/meta/lib/oeqa/sdk/files/gobject-introspection/tester.h
new file mode 100644
index 0000000000..d58f632fb8
--- /dev/null
+++ b/meta/lib/oeqa/sdk/files/gobject-introspection/tester.h
@@ -0,0 +1,21 @@
+/*
+ * Copyright OpenEmbedded Contributors
+ *
+ * SPDX-License-Identifier: MIT
+ *
+ * Minimal GObject type used by the SDK gobject-introspection test to exercise
+ * the cross-compilation g-ir-scanner/g-ir-compiler wrappers.
+ */
+
+#ifndef TESTER_H
+#define TESTER_H
+
+#include <glib-object.h>
+
+#define TESTER_TYPE_THING (tester_thing_get_type())
+G_DECLARE_FINAL_TYPE(TesterThing, tester_thing, TESTER, THING, GObject)
+
+TesterThing *tester_thing_new(void);
+gint tester_thing_add(TesterThing *self, gint a, gint b);
+
+#endif
-- 
2.34.1

