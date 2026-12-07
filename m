Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.5])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15861.1796649800806978458
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 05:23:21 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=CrAzYQUj;
 spf=pass (domain: est.tech, ip: 52.101.70.5, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h+pksH+WDJkprAbvk2fFicvYmUWWqhFRSK46SXZMvXtMGeBqJQuw6hIqD1tjG/CePWQlK2K7YBcTfTJbOf1+3FHkPWemgSZIpkRGNaw+a2H3nrnxgU0saAK0xmDP2xazPnFVap8uIZTYWhWVF8J5XxTPr5CypQX8V0PEpILkoW/2TnowYe5M+38kKc7DBahKb1pkNOkGfUb08bpt7C+khsjmujZavQJSIYh0474S2zw+CSpYnJ6mO5CI2Zo4gxfdTqONddXjbHWAv/0E3ulKN8jTfvCVDATHKiFBlJGk8BtSdPOymHrXn94JV4Mynj7cqxG1yqlUx6ezcmJ3rELcRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JO8XqkrdCoKJnXvOEZ4q3P5gviqtTrBZmsEg3r0OHmY=;
 b=s2VQz7t15YuJNDR5Gnvm/GPdTQSxfFzLU7zXFL5caGt3FQXGUiRJYxslVKnvNMRgyXED2zddDdrsTGAnfF93T/WEmPo+J0Il4+gh1zV9459zcozt3CShmm6vZQ1gslYlSXtCplYH2D0dNxI+ZOthlc/bI14UZCNCnNUUZYN4xjTEf+9aKZHELjFLK7CfIUQsx+tsFAwdXsz7PikUxoahYo5cVpnUDFPQCGSabIjF4dCsGVuF7G7Pu0vPJi5cwdMlTDJ2S3svPstg4BNpamAb9B7q//dLJyh1F4DQ2x5AW+5nYIyxz/jL7yc+7JViqR79z97wZNpZYL80Pi+5RA35Ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JO8XqkrdCoKJnXvOEZ4q3P5gviqtTrBZmsEg3r0OHmY=;
 b=CrAzYQUjZ19DscT57pwTRPqNwZ1cW22qTDYviz+0kana4lMyOR1q7z4MgPH/p1ZL6dqTOym5qDWnCNkqRgbNuFJ/Y6ldHbnw6sTeuHhhpCmKI9vdU4jxED5iud3M7YnzH/7zqcATk5vipNrFMuETcG81c2tq0ZdbCxEAY9+Sd10S8+46G4g6SAPrBHYklNJ/DwojLIAJklfdmLVPJNrmt3mwC/cxoqfluKZ7YcMM3DaLOpNhFXimcqmzZRNYr7JHSNW3bo8d43UCuEl+FLVtFWQEdqXR9q0LZXQbP1UmjZBHghix6k4im8WMR6NkohJ2KR6JqDiVzXtOvZwwHolV+g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7P189MB0995.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 13:23:16 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:23:16 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 6/8] libgpg-error: run ptests without make
Date: Mon,  7 Dec 2026 14:22:59 +0100
Message-ID: <20261207132301.12424-7-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
References: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0508.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7P189MB0995:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5ee6bad5-f7e0-4231-8205-73e4a38eef0d
request-id: 657f6944-2abd-49f1-9725-08df54653e0f
X-MS-Office365-Filtering-Correlation-Id: 657f6944-2abd-49f1-9725-08df54653e0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261102130727099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: wTgCBSg4hQvrZnT+MuuyJHldhAy0l475gJrkJ/U+AhhN9KBtsD2R1YiErPDLvAnmewLd3ZSplgbH/RVME0EsdLtl7C+lpZ2aGO41MD/54Yqy/k/YYtLyMJ4MluwQ3zYJQjqY37PfBv/lFSWP9diLYX6/6cXb5RvGCEiMf+vuAfRFJZ3lXqVUVyEkUbvy2BsFQB0dkGV6w9uocrQ7JITR85N637NlDpDC4vTdObxB2Eb30D5Q6M11dTmFU63RpETEHb6on8qIseDHTHoF/DbGU34SNvq6ExCPJ8/JTaTIrJOLe6qWxRXR+ole9FFpuRyDuIAEeppgBQGqhyG5zCXQjCekAYAsf79O0y/u11kxoP2KX0vSF+zeAmiU8GrKgi4dltP1RCnbj4kblbfUTwmYlNvsbs222gVlFv9HrvzuCSb3HfoEDO/ZhniVbhXrZi2pqR6CFO+UeKLVEnZU5bq+1/J2SRhfdL/DQODl+YAVbhPxPGTEJLNx9aNdcUx0rXkmg82d3C5S/0hfuUacDfSfeXxQttVITqc8LSVGgCDbNyM0E5k0Qzk8t8dJhIjYxz8vsakLKFwzgDMbwoTPvdpu6znQl31ELVymn4fquC1cR6/zzKOc+IddZZ/mPojUJzcRHe1KgeJo54QodFqZfRooWKxbmh0jL+N/wa5hpfu4agA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261102130727099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9pzgTylnzNkhvE4+uQdB6Ltqg5Gsd9Dh6NLuR1FhmYTxkj+oGkF2lZGNgTuy?=
 =?us-ascii?Q?Ni/B5HsqWNvsNIHs440ONWb9NdyQSDkPTZ9kZX6IV/VKe1Pa/8DbBCzHgdKj?=
 =?us-ascii?Q?gPC64TqHA5/gYvcZMDQoM6Kjl0r9h9JoxzdiXlDRzPLNtGMRMpNnzpDr+7do?=
 =?us-ascii?Q?lqgKLZ9IFiEs7wZs0lqkkVYonIw+fnM70CbsZBc08N95qwj8JqpcAFZWBKuY?=
 =?us-ascii?Q?i35n3BjYKO1RtIfiDVmIP6+6LKBUP16S9qGJwWKjXuhbgz+BvEm5j3s2lTD4?=
 =?us-ascii?Q?UB7ynEWADtgSYQK0SQc9cNibN+kADdVtT24NS7R1f5VIXZGHggjIAdvzGLwv?=
 =?us-ascii?Q?/nOdns7+0tu/wIzWEqVDZdajwQkPg86t8xOFL2FlbHUfGzCpEnJj7NwoxRl2?=
 =?us-ascii?Q?Ub8jbwnxI4rNAJE8PzRzZEaYTV3BT/aDIXgILpEIkIX9bYQkAX6f85lXPYuU?=
 =?us-ascii?Q?eNZoUq4zo48rC6kTdHi2HRvbfb5KTS4wrxfO+4hH76Yd6G7IgTYgIFRwlHuP?=
 =?us-ascii?Q?erd+gU4m8edn3vjDXhuEeXk9er4LHsDSw+labQKq8XGelmW5qYvJOVxh+kKd?=
 =?us-ascii?Q?O4GB+haDman1BSiDenQvJaHuCtyIXMMPuHLD9zdIdeYzxXW1WYz5LyWZNwHf?=
 =?us-ascii?Q?DZ+NqWKADNmCwNcR3T9I2pawoZMY5EDDc4vQhPJgBWFubrwbR228OjGya+7i?=
 =?us-ascii?Q?kbzRi7vt2qsUoktyWCD9/NEDcHCXWO2WELsBO5LkUqJ+hoay2U+nJXD8RxX6?=
 =?us-ascii?Q?YKZjrKqx2u1WibBgu3zeQeEepjmw+WFAjPzbVBPoBASaH2gCcCduk/nSGBR8?=
 =?us-ascii?Q?NEkVm6I0+QRDpP6NmC6XsXjXNpx/zKINN1E+Qh7gCWoxXMjJ+rWC2PL/POe9?=
 =?us-ascii?Q?odT8Qb3N7WhNEFtlsDtnUMWQbkejHtwKeOoG63zL4okioi1nOJw+BOiLO6xO?=
 =?us-ascii?Q?s6JBaTjoCCup94dvhG4eB6SSesSZKyq3/7/uRS8TrLKyfOXd7+muURpAVwe3?=
 =?us-ascii?Q?XJ6FbHq6CH/icP4UtCP1ULZFfwRVi94V6mJ8uYA5ydKh1nYsYxNi2L5SV7Hj?=
 =?us-ascii?Q?8j+wcJ9hE2JDjeqzCeuFaa1UTsAKKWR/s0qN+OlbuN5kjBNbLXIJjcGDL5CV?=
 =?us-ascii?Q?zjAY5Evfuujsfb7TL39dAUstjkcHOHCypFC3ZlMeYU8w8N+8x0KSl0qsacgD?=
 =?us-ascii?Q?CYLbj9FeXe2x5JHsyKpdW+hGoBkj7g46kpN/3FuyUII1vEE678vJuIdG6tL4?=
 =?us-ascii?Q?fK6cM6xaZraL9UtklHkDg16LcpAjSsLNO8dV6oKyacZLNE8qQcLmo4QSmsSw?=
 =?us-ascii?Q?c54B2FiOCe+YM1qJqZYTSkns9JoicNUmmr/2Zx4g1Uclnbr6BCUhHgSd6vQa?=
 =?us-ascii?Q?iziKiJ0rtPCpUJO46s4TkYfHpgEw3hagPg9b1806YO2DmKY+wj53z32bcBeX?=
 =?us-ascii?Q?MTDamZs8IhVwjTd5/6Q1BQJD5NyR+F2TN6REzXcoAzOl4BiWz0LiqqVMpn/S?=
 =?us-ascii?Q?Ad7nvR5xS4bsojnCYDfm4SGkPtz36lUYBMt8Lpg19fS5Ml56ijpzH2fWDgiR?=
 =?us-ascii?Q?z6EWhdGIP3iSWLQ5Cwxg/qmkszeUF0Ap3pkHwyym9XVhLgpNpOHLKcvuSvPW?=
 =?us-ascii?Q?vagQTLLdjJIDdSaxPBQ9ZZRQzVS6Erfgpteg3aV+wh1VRxBlej/VSUobxnXo?=
 =?us-ascii?Q?7KStIRracZ3TB5ZONN2P2seuCgHC/omRg0tS3nP0SAeDT+SvHwLu2m7DYFR4?=
 =?us-ascii?Q?AH2JFFAbOe7dwhjmIe7qEPFj8teL4Ao=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 657f6944-2abd-49f1-9725-08df54653e0f
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:23:12.1420
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VKYIBo1UPFuIeeg+4UirksEDfeH5/d1MXLztaQDcxxyqOAgyXl2GPdK+RCAJ2sisU+3TbguZYqVD3FKbRSl7SSzsvoqoBWqzn7GDG396gmE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P189MB0995
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 13:23:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252203
Content-Type: text/plain; charset="utf-8"

Run the test binaries directly instead of using the Automake test target.
dropping the make and bash runtime dependencies.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../libgpg-error/libgpg-error/run-ptest       | 34 ++++++++++++++++++-
 .../libgpg-error/libgpg-error_1.61.bb         | 13 +++----
 2 files changed, 38 insertions(+), 9 deletions(-)

diff --git a/meta/recipes-support/libgpg-error/libgpg-error/run-ptest b/met=
a/recipes-support/libgpg-error/libgpg-error/run-ptest
index 2d23159eb0..9923f8a15d 100644
--- a/meta/recipes-support/libgpg-error/libgpg-error/run-ptest
+++ b/meta/recipes-support/libgpg-error/libgpg-error/run-ptest
@@ -1,3 +1,35 @@
 #!/bin/sh
=20
-make -o Makefile runtest-TESTS
+cd "$(dirname "$0")" || exit 1
+export srcdir=3D.
+
+all=3D0
+failed=3D0
+skipped=3D0
+
+for t in @TESTS@; do
+    "./$t"
+    result=3D$?
+    case "$result" in
+        0)
+            echo "PASS: $t"
+            ;;
+        77)
+            echo "SKIP: $t"
+            skipped=3D$((skipped + 1))
+            ;;
+        *)
+            echo "FAIL: $t"
+            failed=3D$((failed + 1))
+            ;;
+    esac
+    all=3D$((all + 1))
+done
+
+if [ "$failed" -eq 0 ]; then
+    echo "All $all tests passed ($skipped skipped)"
+    exit 0
+else
+    echo "$failed of $all tests failed ($skipped skipped)"
+    exit 1
+fi
diff --git a/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb b/meta/=
recipes-support/libgpg-error/libgpg-error_1.61.bb
index 982f6edc63..495a75c624 100644
--- a/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb
+++ b/meta/recipes-support/libgpg-error/libgpg-error_1.61.bb
@@ -27,8 +27,6 @@ inherit autotools binconfig-disabled pkgconfig gettext mu=
ltilib_header multilib_
=20
 require recipes-support/gnupg/drop-unknown-suffix.inc
=20
-RDEPENDS:${PN}-ptest:append =3D " make bash"
-
 MULTILIB_SCRIPTS =3D "${PN}-dev:${bindir}/gpgrt-config"
=20
 CPPFLAGS +=3D "-P"
@@ -39,13 +37,12 @@ do_install:append() {
 	oe_multilib_header gpg-error.h gpgrt.h
 }
=20
-do_compile_ptest() {
-    oe_runmake -C tests buildtest-TESTS
-}
-
 do_install_ptest() {
-    install ${B}/tests/t-*[!\.o] ${D}${PTEST_PATH}
-    install ${B}/tests/Makefile ${D}${PTEST_PATH}
+    tests=3D"$(makefile-getvar ${B}/tests/Makefile TESTS)"
+    for t in $tests; do
+        install ${B}/tests/$t ${D}${PTEST_PATH}
+    done
+    sed -i -e "s/@TESTS@/$tests/" ${D}${PTEST_PATH}/run-ptest
 }
=20
 FILES:${PN}-dev +=3D "${bindir}/gpg-error"
