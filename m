Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.70])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8394.1797592334728976320
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:12:15 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=tP17kkRO;
 spf=pass (domain: est.tech, ip: 40.107.130.70, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DmcXL5a9nVuwZQxypcQ5FL1HTQ+/MgC47sdelrd6h/iSXyED8qTnpuDDG2heOJlLT3vg5cuNszNeSOHB/hxxjCUScxI/j6uX2ov1wU1AWc8ttsFmKVd+HYGo0o82NYiYBANjPGPXeif6mYBpsb6y+I/dRpEKenhWkGB/mi50zziCaCeD8uV6VUq4bWOPM8cw1d9ebpfofshOyvxnnXRncn++W2cqcX8CqTm8DG96EPteR/7c060ngddePcBvIQHtoG5YZ/4pfDCtm5z4K7kdsi6M9Ix4H3uDsFdZaWpD+0SimTynCJVOzib1SCsW8U0rA05Pz2U5tjX6Nn8sIJm2eA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kqyx3gdCSEvAvFQcMlIpdKo+KFhnZfl+zDqAEtdybGU=;
 b=ZoUzRgwEeJ6zSc3aAMJCzqAI/O0wgc6WmV6EKugbdxFm7Azr6V5xgE4kCReSiHABTMqtK6+7QrvasTxRP3cDHeqFR85wo67fwYWxcHpU7vc/Aq6J7KcC5J+CLmtLFRo6H9LczlgAItxOcpW8BjBLXmk4k+tqMIuYrpsgpBw0Zsv20j9qWnm6f7/EW/iguKDkdSHFqBGPFj02hbtxkfKYDOmYG0jVf8H0ToODa2wfn68bGPvFShKk86Bi0RwbmhaYqLJsr+JDf1NZbwTynntOvB2SgWVYa44YPUTozygSOrsIwvli9JkdES38R+CLacHK8nSkZsWDaYlbL6+hVULEXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kqyx3gdCSEvAvFQcMlIpdKo+KFhnZfl+zDqAEtdybGU=;
 b=tP17kkROgasBzfwlmFjntr+61tHBOEt+kABfQcSY+kb1c+NfYiOZzi1zb0D1JE5xEJX7BkTzjpZNYwPXDrYWThpkNe9ZqRS6U8tSo3wrgflxayiRlvRito7qJeqYgvCad+m0yQUxcGYe3nqF6imFlsi/FD3MiLxvbb/+VoQo6uVf6m8TfVurS3G/HMqfpZ2dOrelIaVnK/5myZW7hZIyG/5SiVOi9kLkrzFEU+VHuV38FsoG9X7+dIPIkgUVMN1T0Ox02n34Cly7i0cbqMiQkD/HrAxPn5GsftAT6J5N33B1J/QCSkcC37DcJISEL/8rAfjsrIF+kRzWN87GnJCKMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7P189MB0663.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 11:12:10 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:12:10 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/2] nettle: use ptest-skip-executable for the skipped ptests
Date: Fri, 18 Dec 2026 12:12:04 +0100
Message-ID: <20261218111205.53504-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218111205.53504-1-jaipaul.cheernam@est.tech>
References: <20261218111205.53504-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2P250CA0011.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:231::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7P189MB0663:EE_
X-MS-PublicTrafficType: Email
client-request-id: 28610839-be1e-432a-9b35-3b8c254289fc
request-id: f71c2ce0-c00c-4536-e742-08df5cf7c270
X-MS-Office365-Filtering-Correlation-Id: f71c2ce0-c00c-4536-e742-08df5cf7c270
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|6133799003|261009223027099003|18002099003|22082099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261028144727099003|261022115727099003|261022075727099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: rY04dUoYhIk2B8XxYpLw19ZxOQqTA/w7id4TkUMrwOjkJ0/ecnwjC75xQiTp01F7qEe1Y5r/jdsHzKjrm09Jyk0KCn/F6D92XNx3Vw+jBhtHHdDeNOgPuD0/ZjJnai4+QV6Njyicss2pRPXgUtEIz5uQX4y5kPhu0OgtL/3iNU/iutcU55NPDYtnWx9o59w6oRBs00C66AjBV0K9swR9hwlnWelBKHhMYprJebpIKVCHjpK/555n9zPt2Ztwjx+7q9a63Yc/Ol3hfhMXdeUtqVaEPcHo7dA0J9K7NSJeu/zoYgXsKr+TAj4m/H8F6BdJ1bTAkJjWECeiHLMvF2V33zbfMBnyS84+M1OBkmFU97lhnNIv3EzbrXKYK+R+SMbeFp74fJCtAsbl4BKkSStGN1AbVwF/+aXDeP6pTM5zLMet9gkoG2M4rxb/Hf8O5kj2pR+0ltcqMt00IY5tOdo0Rav4HowSF3EokMwJTQUEjwApNd9fox7vQRFR9aKCAHFk4hNR5SMBTqgVh8AKDzu8NhMyV/w/HtzxkxzWJuqWp+PK1TmspF2k3JGkYDxr/WUk8ybiIkA9i4PIPlfva0+wigHvZvb9PHfZeG5eP4CrxZ+AQCpRnc7YO+3dELWOs2z8K20jDDm5ypI6lQuNSkktAKH65b86Zb9ug1MLZaZagw0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261028144727099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oTAtnF5EixIfyh0YW2hrgXLi1PMjPxGfv2xz5T4COTt8IS+hmKYQYOlVXg98?=
 =?us-ascii?Q?gTtR/0oTqR89vjiyjoS7NUpO7/hattpQZP5LpmnLS0uAc++vEOlYaJJGQgWS?=
 =?us-ascii?Q?e7qVgNQCG/7/cpoE4rpjWbyVtbDSuPifg/U4swYjLIkoHty1Q1B21PshziEo?=
 =?us-ascii?Q?qxb9eCEK6Cj7D7b0WB11ufgaqFAxBz9R7vDOptV/yqfd6hCbOv0rMepYBI8d?=
 =?us-ascii?Q?OU/hGf53ivFy+36r6draCBvhbgpSDyvv1e7di0nlj6p7Ro/+0YtA9hoz9uzg?=
 =?us-ascii?Q?If522KCAXclSMdHQss2gthyJkMr0PQ9GkhnJCaDDeZWo0I+/MJ/K+anvgj/f?=
 =?us-ascii?Q?4E9jx91ePQawS0Xp/23Hka22qUfqt4u44gbjdCVd7ImrXXTDKTn6IdstEB1B?=
 =?us-ascii?Q?Sm9PPwysRdDAcMwCgabzZkUThb7I8kdzRKDWnfJswl8mJEbeZWeTpaqMOQ2X?=
 =?us-ascii?Q?M1SQxR2P7Ui0VdqaCC8DwzYoD1BYueKqFPOzZUbyifowaPIrQhzu3knyBYRb?=
 =?us-ascii?Q?l8rhZI1msHOhNK0SKYTzfVKDz1eAGCLsS1zmaXCnbnQZ+75lbgtU4S4APpzG?=
 =?us-ascii?Q?G1YzVCchrVIMPsRB9nm2sxR0D6xKX12yI+ofjvifkF1wQsLZS8S9B4WNg9GA?=
 =?us-ascii?Q?tpdsUwjFasQeyHOsA8TtfYB+QpKP4k6ec2fLuElNH2UKXKhsAREu90qoDVfU?=
 =?us-ascii?Q?I2+zybYnoBjSBCPYuDR/ZxhViEWYgV8sTK4C4noD7yjZ9oXwoU7gn0P1k+6Y?=
 =?us-ascii?Q?RJoxNwsLfz+E3FxEKLdsd2xDENDdHj983QmP/nTpcQQVkr5Gbn3QcD9HClqz?=
 =?us-ascii?Q?nuXsudeJgtOsS5De+ED6oQJf7XDvd/H/PGxmNqe8OLWlaBn+osqjGONq0i7V?=
 =?us-ascii?Q?s2MeAFy+2tBWphKJVtuPVUxXcZje42M9WD0TsalvCyGkYP+G2YVk094jWBXo?=
 =?us-ascii?Q?67YihPU/dTMWreCucrLyPl/zcK8XFTRpNF49lC0n8v6mt3+jhkc77Zf68SEt?=
 =?us-ascii?Q?7k0EB2vLtZ2EJJGOSDx/or/FBVDpkjRm621w7hn93xz0B5kkqC0bZXO07lTl?=
 =?us-ascii?Q?vC/+OIBLCOLxGcH2njgPrKl1MicMP4TgumNZnb5OuvZvg2hGe0lg/xW/DVii?=
 =?us-ascii?Q?yqevjo8yxxS4cRn8MlJswyFcScWcb+BS4pxS1S3py0ydYTRDQ6QiOHAQjSWn?=
 =?us-ascii?Q?tAVeS/8cbX+ZSXCN2nDTP6D2XCFnzxOY82oxaHDzZE9vSY4y2o0cgtKDH3+p?=
 =?us-ascii?Q?dpbbQjgkNJiK2oMnEtXU/ajKncaLkE7sXiL5roMX6xfXQN5sdmrE/V05xeIH?=
 =?us-ascii?Q?EqpeUlRZKr2b50ghx5IHo8JlUlS+e1Bw6KB3mM4DoDPV5ry1IDSkN4PgRdLR?=
 =?us-ascii?Q?0IA4a5hABKNifBPDS8UEWyp++aGvO818eLu0Sw7cfACqwXzQizANtKJciuoi?=
 =?us-ascii?Q?1JnvnRvX4B+O/vTwPwqKiKT8ESzomTExP1Ti0GdCR4nkPJhzbz9VnK5NVJBY?=
 =?us-ascii?Q?e1OGtzJyD+3zzgykwm5E1qIbkflZOmSu58jShDYwUn7F1B8qc7g+5DqApH3G?=
 =?us-ascii?Q?7m2QtmoldegsBDTznYKOwnr/mczRliGqOXpDUdnnBI5e/vbl09AYpUEyCcSh?=
 =?us-ascii?Q?zrn/y6hRB9k3oWkhjEXO8AU25NJ7G97Q53u72s2nPeRCVYE7IeiqQB3sUYtu?=
 =?us-ascii?Q?nu83IdXntXObijncq5Y0rBI9sZS3QWcLrIm+jY9DKr0v99gIJoKSddd6k+OM?=
 =?us-ascii?Q?YTYPBtGDgQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f71c2ce0-c00c-4536-e742-08df5cf7c270
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:12:10.0433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2C30OcslbDYXhDQHpyJE/zw4GbKf6Vm01COL+X0kZbKTsCWJrUSKjQPRbixI2qMRAOLhOlMb8qf2Vh+6vEreWjoOa8IkInnHw7WOKEXf9J0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P189MB0663
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 11:12:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253284
Content-Type: text/plain; charset="utf-8"

Skip sha1-huge-test and symbols-test with PTEST_SKIP_EXECUTABLE
instead of hard-coding them in run-ptest.

core-image-ptest-nettle: 115 passed, 15 skipped, 0 failed, before and after=
:
  sha1-huge-test: skipped by PTEST_SKIP_EXECUTABLE: Long run time
  SKIP: sha1-huge-test
  symbols-test: skipped by PTEST_SKIP_EXECUTABLE: Needs static libraries
  SKIP: symbols-test

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/nettle/nettle/run-ptest | 30 +++++++-------------
 meta/recipes-support/nettle/nettle_4.0.bb    |  6 +++-
 2 files changed, 15 insertions(+), 21 deletions(-)

diff --git a/meta/recipes-support/nettle/nettle/run-ptest b/meta/recipes-su=
pport/nettle/nettle/run-ptest
index 61a43c78f12..509fa258df9 100644
--- a/meta/recipes-support/nettle/nettle/run-ptest
+++ b/meta/recipes-support/nettle/nettle/run-ptest
@@ -6,29 +6,19 @@ failed=3D0
 all=3D0
=20
 for f in *-test; do
-    case "$f" in
-        "sha1-huge-test")
-            echo "SKIP: $f (long run time)"
+    "./$f"
+    case "$?" in
+        0)
+            echo "PASS: $f"
+            all=3D$((all + 1))
             ;;
-        "symbols-test")
-            echo "SKIP: $f (needs static libraries)"
+        77)
+            echo "SKIP: $f"
             ;;
         *)
-            "./$f"
-            case "$?" in
-                0)
-                    echo "PASS: $f"
-                    all=3D$((all + 1))
-                    ;;
-                77)
-                    echo "SKIP: $f"
-                    ;;
-                *)
-                    echo "FAIL: $f"
-                    failed=3D$((failed + 1))
-                    all=3D$((all + 1))
-                    ;;
-            esac
+            echo "FAIL: $f"
+            failed=3D$((failed + 1))
+            all=3D$((all + 1))
             ;;
     esac
 done
diff --git a/meta/recipes-support/nettle/nettle_4.0.bb b/meta/recipes-suppo=
rt/nettle/nettle_4.0.bb
index 2cd276f8d5a..0e1bc9507ac 100644
--- a/meta/recipes-support/nettle/nettle_4.0.bb
+++ b/meta/recipes-support/nettle/nettle_4.0.bb
@@ -23,7 +23,7 @@ SRC_URI[sha256sum] =3D "3addbc00da01846b232fb3bc453538ea5=
468da43033f21bb345cb1e907
=20
 UPSTREAM_CHECK_REGEX =3D "nettle-(?P<pver>\d+(\.\d+)+)\.tar"
=20
-inherit autotools ptest multilib_header lib_package
+inherit autotools ptest ptest-skip-executable multilib_header lib_package
=20
 EXTRA_OECONF =3D "--disable-openssl --enable-ld-version-script"
 # configure checks for the OpenSSL headers even with --disable-openssl,
@@ -64,4 +64,8 @@ do_install_ptest() {
=20
 RDEPENDS:${PN}-ptest +=3D "${PN}-bin"
=20
+PTEST_SKIP_EXECUTABLE_BASEDIR =3D "${PTEST_PATH}/testsuite"
+PTEST_SKIP_EXECUTABLE[sha1-huge-test] =3D "Long run time"
+PTEST_SKIP_EXECUTABLE[symbols-test] =3D "Needs static libraries"
+
 BBCLASSEXTEND =3D "native nativesdk"
