Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.62])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8397.1797592337649425003
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:12:17 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=uhFXvL/8;
 spf=pass (domain: est.tech, ip: 40.107.162.62, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HlgKTj42A9OBVTfNrJD/PayV28ChUNtUKV3f+mg+XWiWaD0jQayk7Jk4PTuv5FHCn5sIudkZPfRLlwm8KjNX72b9PcNjZYGn+69/xmGy8EdeeVVqnpRK8StHwPSs2uMuJ+mfjDwoDSh8VOGUuwocTESV+dw/NyFQqMarGfcYxQqdZpL7BPpjsl8+DAogrpmfE2sQmVvCBr5DlDQkhbvamPpnS3Kx2bI/ed3Le19VpIy9LsspnVTXgrZXHGQnx7JRY1vcnM+Pfj7stjfuwGJ6dMkve3IfPt18KXlEk7i4a7yX63Z6EIPSDJ3ffTBx4k2WJbIL3Qt9cO9VhSMOXKH5Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3UmiGaQlwxtpD07mJot/YLfIqlgb+n0rV2b0MCqiqPQ=;
 b=vr7PgN8LwlEwBjCKVLyB8qOnHC4MlgWFAcolWS2vKjuf0fOpj4VJrt1nZnaRlN2vlahw+KVp8sj6Y7eUqJc23mGMPsrndWeK7cwU5bLTV/m6vSMriECCBTPCfKl4ldXJOIgw/uvwoChTMvFfN8nYkZcvnHXEFNZsdiNRA9wwbzQC8cJH8NbvIimVxyIDQiq2mYxIfhHihCSeYrDZqaA9TwoCdhNNd4hS7SN33JWGOV6sIW+WRkU28DL5wd3bmO2g4RDouFL0kI53tG3isZKADcQrLlXX4SmeIJOF1YhTwmPIjLCenWdocbD+Wc/PacsqOuRfTdKtP0C2zUIlHJKdGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3UmiGaQlwxtpD07mJot/YLfIqlgb+n0rV2b0MCqiqPQ=;
 b=uhFXvL/8aBGjDv4XBcFMKcbjNPbQ/GVcbld0Bo+Y0YFJpg1fpZLT/dNOLGoOiEmTIK7Ti89rVQnNn9g+WJ589wpp5XptD+jRUmefc2CLP+L4W6LHblP5/fxKaZM5J7o5vuOJ1vOZczqSkyJ2rrDgh99El7TFuZP795Zpbhtea2etV7WHSlr9b7dVszRL+d33YvA6Ibm/xZC1M0LWZvNLHujAQlXciOovt5S60Xo99ngSreI0LxbTQUGA5O8ANDKXO3gDj4hGM1NvKyueEVIasM6JmedjDeKlEfJ4O6On2tokttLrS0XzA3o8+emBZJvVkpvPH+9ojvVBQ4kRbSdjUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7P189MB0759.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 11:12:11 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:12:11 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/2] nettle: run the tools tests in ptest
Date: Fri, 18 Dec 2026 12:12:05 +0100
Message-ID: <20261218111205.53504-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218111205.53504-1-jaipaul.cheernam@est.tech>
References: <20261218111205.53504-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0195.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::26) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7P189MB0759:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8c1d8887-47ef-4640-a538-e3e512d45bae
request-id: a00c294d-16f3-41ab-b9fb-08df5cf7c38a
X-MS-Office365-Filtering-Correlation-Id: a00c294d-16f3-41ab-b9fb-08df5cf7c38a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|6133799003|261009223027099003|20052099010|18002099003|22082099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261022115727099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2THkTtd5DulSVSLSEDiBHN8TBX4Cn2WNM85/JlPxX76XaGBUGOmJIBL6x+Y8wWAFSGncf2bwKvjXtTPzbC0iJjlAMofG99fgimE/JA9ImEGDQodhm1pLJ4P+2+SIvKl82AgEJatix5MJsGdsaOwqR2h4kGRLxy7PC8ZFWNK+oCnM0RucHlA6zaecHSVDbI5Msux+fS+09vGbLSEl/BwAAPyjyffHadQUbOUjzY2v2Odn5UfF2g9IMW3KSUoU1z4o/yAyf5Kjk8ewXfH7vq6KxEhusiT270bV23txJT/RxpT7Y5SPGiW5rEKdsWzgTUuMN4+mDDgz6BfTTtq9fkBc59IbE4DnVfRETfgVBLf//ajZPsEcNj8smo2n24jRPfVF10g3HZMxsxwTb44jv2Yq9OY5pJemBVuVzgiQwj9AXUiYGswDjEaXQsfDetojmKynquo3xSJuUnUr8qSS+UB6dl0Hmf9FeH/YtGxiobTT9mrMZYUVY1XFfJqseWBbPz0nC6wwcxVTACI18S9AIuNJt35iM8RLnHquHi7dhJWqHUNvaJDPA9qBc8MDGfob9StQZLq558qrYdaN0SRosggpRAbSn5/SJDp5SZ6xk49XMvMPYRzmj+fiW2bcNH8Q30mFPXjULo3wNpHOd5C/h9+58HruW+/zGthtt7yMLQ+Pj10=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(20052099010)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022115727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?COzbiv3sxlX7VQwvkNDRInrCnkh8UabzYjFLIzQI+MKO86fg+uJwCNRnO3r4?=
 =?us-ascii?Q?NV3/e+DRo1X6rciO85a6phA8DyLcDCzAvSCGxif+tUwTVkPB/Rb6WlfrYg8E?=
 =?us-ascii?Q?XHo02xP/hh8gLpoKynKTkyYcfGCHX4/9/XtDy8FmncNSgZgLGjhESDNwXuep?=
 =?us-ascii?Q?4rXdg8aLsU7e5uSGtveLhqi7gNkFOTNv1NHQ5ezS3PHj33jd/ke8ZRsjyKpa?=
 =?us-ascii?Q?3SI5sToTP+2URRbzOqld/woGZglYAro09beJKdYXcRgem3c5SgMRdWz0G9Ok?=
 =?us-ascii?Q?EBtln1Pp5H7aGRM0Xihe/r8zy3/HOOnw0NnT/nQqsj2YPEP+Q4WhKxvNHYlO?=
 =?us-ascii?Q?WEVA3uvr/zJMVkpXFoWJiS5w7M8ZN61GIir2M/xX6uqsObFlfuBpFMmUNjPL?=
 =?us-ascii?Q?e7Z71G4O8XcVjRr8GKzYwA2KqWs/ggtzXRgCMGzkPX+10+NaBHJ6s9h2Sd+k?=
 =?us-ascii?Q?WFe+g9G81EXFx5DiafjxmzdAYkam0+e/lSPXpxfZcsAvbZNgBR3wZLojQ79X?=
 =?us-ascii?Q?KjG0Mdlx4VZmAhVy+ELAzLUcB224WgcgvPPJT78iFPtdIEfrhKXj6RhSeLf3?=
 =?us-ascii?Q?jA37Ti+EEcA6vrdjpj5NPdAOK++8aqwAvDDD/obuBW9mc134RW9777nUpdoC?=
 =?us-ascii?Q?OSQymKeZoziiJMrvUNWnEzcwalQs7dLh4zRRj6kvgFZanoXTE5944lVE5IRp?=
 =?us-ascii?Q?WSrLnvdJ35/ujo4TdcR5OW1LsJgDPb/m8k4+s3zTz6uHxEM2CUYK3dL/qxdf?=
 =?us-ascii?Q?bMWdx6qQ6/jUai+1WOhMD7/fY0g2DNmwitIkF1vpP97SUv64wzA5oq88RiSl?=
 =?us-ascii?Q?L00XsPdnugCAn6ars+4M/bePQ0WwOrupXIPHABuzzsUseKsYvvtQV2XVB+oE?=
 =?us-ascii?Q?xW5+TiRDDGqh7rTUxFpYnNUvUqxrjXqkMyJMoziWfqNQoaJtG/wAHt6lMlEq?=
 =?us-ascii?Q?hVV65mZ0kNkC1q8gzUmfqmvAJ4lGqNcFlyZFkpZJSbxWiTtHl3KPNIsr1wdZ?=
 =?us-ascii?Q?0X2dsVqTUE80h7F+szbbrDm/ERqK9hgBo86TjI+vlrdIbf5s1EnHHCY1EcgE?=
 =?us-ascii?Q?lCSuud5U9XcjvaHjriJyUO8nus7KLxOiUSy6HGg87pprjRzYs5A5hscPwz1N?=
 =?us-ascii?Q?4PvzA7j/OxUlIU/a8GvR7br2S0xU+NqJsm48j+hxZrUVzL3Nn/hqVYOHKZrd?=
 =?us-ascii?Q?do7GxQLlNEShUkqc8McAXQDimvhvnOAec+9aKNDWV2JB10qStefP5R7YZ2Xq?=
 =?us-ascii?Q?wwEmX6OSHA/K+uI7sUYMOk1ps9m2/rUjcVhKJM1p3zG2mF0XrYufEYmuYchU?=
 =?us-ascii?Q?Q6slhIZWBwpzX/jDYSsG04//GYsJ8mC5Dbnc88cCx8Hg5qUuAhpnivHJXGeV?=
 =?us-ascii?Q?DTONywoWjyKTPVXKGfvcC1pr6CJ47GHg90li+6tBrOwRS1vhzDaxtqQHYUiu?=
 =?us-ascii?Q?WtyhB+biQwnkdRLWGJE52WbAZsokcSJjLkVnHbX96zL+1rhF+1HQH18RrGX3?=
 =?us-ascii?Q?QnmSiH4UXyiWE7OgkKK9mT/MK66xSNJV4JewBvjIVdPbNsvi/2NoyRONaRb/?=
 =?us-ascii?Q?X18inYcOcDemGDRUPFQB7a/7bXdXdY5S+SX54vxG+CrCoWbVdnknjcBkwS8L?=
 =?us-ascii?Q?ELpvuqCCy1YqNL/egr0Ki5rmNwfN72MpMZFgO2Vy8p1gO3yIisPUlH9sqPi4?=
 =?us-ascii?Q?7gxLMPoPPYOTKS6ewCG2xnWGjiR4ijtkBAHomAitBCMiaRXKK6VTLMvbzaLd?=
 =?us-ascii?Q?jGuYbxLJ0A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: a00c294d-16f3-41ab-b9fb-08df5cf7c38a
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:12:11.8464
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L0uutNF9GgElDeoUTz0lQAJqJkqBG8DcW1YTE7IkQWKxTzvQW4/DIUDwn8ZfBroxfqRr4FwB0SJld1CLw7XxCpCXBDJm0aVdgNYHfXVY5IE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P189MB0759
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 11:12:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253285
Content-Type: text/plain; charset="utf-8"

Since 4.0, the tools tests are in tools/ and are no longer installed or
run. Install and run them, and drop the seds that no longer match.

core-image-ptest-nettle: 115 passed, 15 skipped before;
118 passed, 15 skipped after.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/nettle/nettle/run-ptest | 38 ++++++++++----------
 meta/recipes-support/nettle/nettle_4.0.bb    | 17 ++++++---
 2 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/meta/recipes-support/nettle/nettle/run-ptest b/meta/recipes-su=
pport/nettle/nettle/run-ptest
index 509fa258df9..908e066d390 100644
--- a/meta/recipes-support/nettle/nettle/run-ptest
+++ b/meta/recipes-support/nettle/nettle/run-ptest
@@ -1,26 +1,28 @@
 #! /bin/sh
=20
-cd testsuite
-
 failed=3D0
 all=3D0
=20
-for f in *-test; do
-    "./$f"
-    case "$?" in
-        0)
-            echo "PASS: $f"
-            all=3D$((all + 1))
-            ;;
-        77)
-            echo "SKIP: $f"
-            ;;
-        *)
-            echo "FAIL: $f"
-            failed=3D$((failed + 1))
-            all=3D$((all + 1))
-            ;;
-    esac
+for dir in testsuite tools; do
+    cd "$dir"
+    for f in *-test; do
+        "./$f"
+        case "$?" in
+            0)
+                echo "PASS: $f"
+                all=3D$((all + 1))
+                ;;
+            77)
+                echo "SKIP: $f"
+                ;;
+            *)
+                echo "FAIL: $f"
+                failed=3D$((failed + 1))
+                all=3D$((all + 1))
+                ;;
+        esac
+    done
+    cd ..
 done
=20
 if [ "$failed" -eq 0 ] ; then
diff --git a/meta/recipes-support/nettle/nettle_4.0.bb b/meta/recipes-suppo=
rt/nettle/nettle_4.0.bb
index 0e1bc9507ac..3859ce6d594 100644
--- a/meta/recipes-support/nettle/nettle_4.0.bb
+++ b/meta/recipes-support/nettle/nettle_4.0.bb
@@ -55,11 +55,18 @@ do_install_ptest() {
=20
         # Install a symlink for dlopen-test
         ln -sr ${D}${libdir}/libnettle.so.*.* ${D}${PTEST_PATH}/libnettle.=
so
-        # These examples are needed for pkcs1-conv-test
-        install ${B}/examples/rsa-sign ${B}/examples/rsa-verify ${D}${PTES=
T_PATH}/testsuite/
-        # Fix build-time relative paths
-        sed -i -e 's|../tools/|${bindir}/|g' ${D}${PTEST_PATH}/testsuite/*=
-test
-        sed -i -e 's|../examples/|./|g' ${D}${PTEST_PATH}/testsuite/*-test
+
+        # The tools tests run ./<tool> and ../examples/rsa-*
+        install -d ${D}${PTEST_PATH}/tools ${D}${PTEST_PATH}/examples
+        cd ${B}/tools
+        for t in $(makefile-getvar Makefile TS_ALL); do
+                install ${S}/tools/$t ${D}${PTEST_PATH}/tools/
+        done
+        for t in $(makefile-getvar Makefile TARGETS); do
+                [ -e ${D}${bindir}/$t ] || bbfatal "$t is not installed in=
 ${bindir}"
+                ln -s ${bindir}/$t ${D}${PTEST_PATH}/tools/$t
+        done
+        install ${B}/examples/rsa-sign ${B}/examples/rsa-verify ${D}${PTES=
T_PATH}/examples/
 }
=20
 RDEPENDS:${PN}-ptest +=3D "${PN}-bin"
