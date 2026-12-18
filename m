Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.18])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9639.1797597962363764466
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:46:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=DxPBbkH5;
 spf=pass (domain: est.tech, ip: 52.101.66.18, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ofmxNjMUCjDV1Y3lhtKoMRWkQWzh/MaYcges1YLJLG0HAutfiwxOzR546OkjnDF3vQ1bmqgqZ7zrFgsKGpBMU7762vdUJQI+08joG2opWG3WOVPVOAO3jes3dkcRQR1Ek6HlSHmhRT2ZOi6S+iWEQbyH5YqZ9t4AueWhhR7wKdOPKOMTg/e/bAtgqRgHVCMd5bMKNTuwg9AYimChiLaalNQFb5hfg7tN6KhUAsmedFXYSuwmrOcq7W8Mm/ZjSqzhyWPHdUkXDdek38bk34H55iAW2dk/o6TPGI1K+USoPZORpw9cFkxDEwmtOSSGMDio+f9daKZKa5CYuZLUZCKLzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qZcc1oGZ5WQJSKAbF2SFhBZqJJBjKPcaKmsUqhMyIVU=;
 b=PgkOfVqvLCm+92YDgOOO4uWmLmR0wTaKAS6EDUzD0Q2Yzki/xM1ezQZ8KrHzc1R62fqKVdloxV9H/r10+BkuIs2NClz24lzKY7zrlEbryzpTxGpAuXLblrrhoAzhlSmhsvy/zthGTVqMHbK/Z4+O1B5oCwqoM2nYUCtHnKs75QkEJBvf0XJMv5IKQPVlJg4kjLURazAE00MAFzRyKN+13QBmmYJ3JsbxAibyKk/d2zf0DOTFEq+sPIN8b5vpwPmLOfRPNMTyeH5e92DYol0i4C/8P1EqAA6pI8TcEqHxZqc2NbMFzCXwfwCmV/v1VHGV16Yc5yeo7VDePY4Qu7ywVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qZcc1oGZ5WQJSKAbF2SFhBZqJJBjKPcaKmsUqhMyIVU=;
 b=DxPBbkH5ErJ+FcgE9t+sY5yuSzdAQ2P45KCWXTaOM/Ao5fyUAGT+vJaCD/CSAbXPERtlAq4yJLHwjuU5jcEvIQuGSYsbGolBqsciFz25DAF3VZHTY9OGSRZIEzUeo8Kn8kg9Aq1RPgNk19h6v0fp/arp6fUdwYCGRcj4gp/vSYWkE6uz6vXHoLBNEJfUmuJgxeUxqLXdtKO/hVD9EWlHa5yE1yWL9dwf9pHTLN6k+/758R6Lcf8IE4dmZb68xXqkJfEDhhn5ZYdibrLGqZktMjG5hHnmtQOufBfZI3/BC9p+21wBrBnJTf8XS+WDRqBRD0pASLLtCfwYRJT5exe47A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DBBP189MB1289.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 12:45:58 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:45:58 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH 7/8] perl-cross: add patches for perl-5.38.5
Date: Fri, 18 Dec 2026 13:45:17 +0100
Message-ID: <20261218124518.54785-8-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0211.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::24) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DBBP189MB1289:EE_
X-MS-PublicTrafficType: Email
client-request-id: f7738074-2df8-470f-8ea9-94cf83b09a00
request-id: eed88177-9ba9-4f54-bf71-08df5d04dd61
X-MS-Office365-Filtering-Correlation-Id: eed88177-9ba9-4f54-bf71-08df5d04dd61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|6133799003|261009221227099003|261009221727099003|261009223027099003|261009223327099003|261009220027099003|18002099003|22082099003|261026140227099003|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: cE+mJC6JMxJ3JZ8sKwRHJPD8+L1RIdo2XsECpms75iHvF5KxLkM2LWjxx6cu5WGnba5KOt5Ai5wdqMTQEJ5RlI8lnDSmS52mmL3cYInsuf26GVy3XjhQTEvhUMSEw2jgiA9FmsrkoYf2k7QlzU86zSoq1pJtnua/CFvms8D8UG1InIr5dxBybbXhYF630JJe7WYl1Gr/vNlsnNzCoU0IwhKrX7nB9/9HohMgVjSRJRnhJIaL/w9saja2QXW4o91lMU/Iuedh9hyC7hHrVvv3djJ6S7Yk1fAVu3l+/cFnTvvb69D9pfS95ETVuNe53YPXWGbFFY0tBp4nl/kTeoIbxzfX8tuMuFxWEnEDOKTVXhYvOBYOeHN1tmnTdyhVCUytQmL5DPC+pufACHWPtyDUx4/nHMi5KD/xVs2FeZzvFNNIqkhCxPZQtyvKT+Rgx2kOSneJRM5UPFRVipEiqBIovhoSDqUDqnCu+mUstvaVjzz70MDOdFgFsQwfkq5CdtPFLpXhjgAoHWS1zZmWIkvPqHkMSn5Nl80nzAAtp6m3B2zz0BEKL8YmX/OcUqw9Khgre5t4/PEymloiX0SRSQWnS1sUTgktVm9EOcwLsuMXXamkXBHYxVt8YuPKg0AiiJ274PmF3ZD/an4m9dCWrueGapcmBRq79XWbmhuqvTnigfI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(6133799003)(261009221227099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009220027099003)(18002099003)(22082099003)(261026140227099003)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oXX6SFArtcHy9AeibaW5hPVjXojzyAw7Nau1yid8I/JW96mtCjQoplopMB/N?=
 =?us-ascii?Q?cK0DuY4H2mSFBOuXbll9Ykj9Cwk9Qopv/8l+l4gmzU8b7ThumubMQyARN7ko?=
 =?us-ascii?Q?RikFAJj24s9OWMIQrob02w6YcX7nBt32GbnLpElj4JAeqcxeV4InPr9aQpbV?=
 =?us-ascii?Q?3XhluEzvCJgwvpLOM/DeFrfV53PSYKzjvYs3jYQdWlndQqLT9VDopbBgnOvn?=
 =?us-ascii?Q?AwiX1/j9bGv8jb9Be0+uTSbsrwHjLQR8MtqNbpqtNMs4proikP/LqBufoWwP?=
 =?us-ascii?Q?H/02D54OdtH1FAyRkb86OsX/srCOvWEMBDnK/dBfpr8fIV3ldnLEjmCb+F7p?=
 =?us-ascii?Q?lJ9L+cdXWZfIK2Na3h+YX+fnKp0zXrt1Ku4xPkSN9NJ5ZrN/dqo12a3gbdST?=
 =?us-ascii?Q?YSmH5jWLwxLx1kSO49FIJkIcEr+krLxNuIXV7ZYDCOL6y1c+Jf0UVrgqs0mI?=
 =?us-ascii?Q?14n/TkyQBmETWNLar6Z/AOcpkE1d1u6/9OpxxPnCvNL5A5ARDJhdx/LBsjNp?=
 =?us-ascii?Q?GHObk5OgqkVv8cv8OfyBGZpExyPwRfWhdrNLPUKV6PiRpX2mfsiscwcMRi6j?=
 =?us-ascii?Q?z9MeRE+lN3u21yUOgdYEcixkhGLXeYLJT7GOyKdYGXG7ujU+VV13oj7LMHGX?=
 =?us-ascii?Q?cUJx613tsrG13gUu3PbbICmV/ACuvTTAxR75Z72v54jOe8GsV8vPh4PFQ69t?=
 =?us-ascii?Q?nwv3ofojyjC+VdA/5ZUPkeACAfx6VV28G+0OFJxFJl8DNLx3pt2DXkT/iMNq?=
 =?us-ascii?Q?SAVvu/HIsnkKj+LE3h45QICmI3QVxwAob8ij1jCqcBiGYnG3RJyBlKMzbBNe?=
 =?us-ascii?Q?cMie05AiXULwz4ejv5ke4bmk6U7wdIszsld4CrSQ61hjs5J6U7Iz2K2Sbey5?=
 =?us-ascii?Q?XjRlgm/8eMUVBoujtfrSXdS4tYKWKtrlUikDtsES09ESC6Sdx8vyqESOmd51?=
 =?us-ascii?Q?R5A47HL8sMRB3y9vldwWmHtcWf8Q5OaRled93gy2SVU1h66Iri0CMi39ivb+?=
 =?us-ascii?Q?SWR+pwBs8vr8E2wwKlSWfdEvp3FMh/+/v7dzfbRhT9zvX/4OdN6aXBkUiQh3?=
 =?us-ascii?Q?DJKSAjkH+ogL4tSgur5Nt2jDPb+rt1VqfE0EdSCfGOdc+IMdV6T/U8nQgU+N?=
 =?us-ascii?Q?D6PZ5Y8W9BdiVDAPcMfdwmiT76v4h4Na2VqOytXp/vRdIMO4jdEsJ7Y4oP6+?=
 =?us-ascii?Q?rIZIUOeoT/2L7Eo4FGexE28fwQI3aQMMrFDymhfP358zw5Cp8X7SLTOvzxuP?=
 =?us-ascii?Q?mLPkbWnp+lkkOsirTuN+fazN5rCCi7Kdg/qPHkie893YL5H/OiZzrEyIFcYN?=
 =?us-ascii?Q?ceIjQamj7UElipQyX8qbYc6+bgiMs1DhQrdYmS0SS807i0rFm69x0oAx1HOO?=
 =?us-ascii?Q?bPeLCMHBmOXbV6h64yGW6X4bb/KOTEutdAijJueDM9MAKTrtA0DuMwQ+URVc?=
 =?us-ascii?Q?5k7DDU7Y8+mtm37SYP+PRIe6qj23uTHE7pnTCoyb7eYiSmvImHtkI/PK9R1G?=
 =?us-ascii?Q?RGqWCmKgOmfsSITl4kcn1qgnNrvUd+mrHjLXll0wc3/mxgtQ57IdicbPZjpA?=
 =?us-ascii?Q?lG93Qd+n4zvKhNbRn9OPcA3erD5VkrR+dX3yhTFHKaJIak2cDI/MrNNbmcmK?=
 =?us-ascii?Q?laTxxRy52zl0CMDMdncFTZ3W3fzTPzyY3zUd8yWgYh3+Yal0RnMRYucWexrk?=
 =?us-ascii?Q?v8Zi951NGonj9xB7mOvtpdFGZaFDDt+UAnAUEo11OJZzrqYBxeZQena6ak0V?=
 =?us-ascii?Q?WYipLks0zw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: eed88177-9ba9-4f54-bf71-08df5d04dd61
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:45:58.7099
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iyl/cha8yCj+xDO/rlmRV5pCKnFFFvqouXZmt4J33hmLsESGQ7byKsxVu2Xn4rHZjJw06LcMXHnbcquT6aaaq3LoHIGd8rFmo7ZgBzq3w9Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1289
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 12:46:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253298
Content-Type: text/plain; charset="utf-8"

perl-cross 1.6.2 has no patchset for the 5.38.5 point release and aborts
configure on unknown versions. Reuse the 5.38.4 patchset, as its
cnf/diffs/README advises ("Copy the closest available version").

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...rl-cross-add-patches-for-perl-5.38.5.patch | 114 ++++++++++++++++++
 .../perl-cross/perlcross_1.6.2.bb             |   1 +
 2 files changed, 115 insertions(+)
 create mode 100644 meta/recipes-devtools/perl-cross/files/0001-perl-cross-=
add-patches-for-perl-5.38.5.patch

diff --git a/meta/recipes-devtools/perl-cross/files/0001-perl-cross-add-pat=
ches-for-perl-5.38.5.patch b/meta/recipes-devtools/perl-cross/files/0001-pe=
rl-cross-add-patches-for-perl-5.38.5.patch
new file mode 100644
index 0000000000..9e27ebea91
--- /dev/null
+++ b/meta/recipes-devtools/perl-cross/files/0001-perl-cross-add-patches-fo=
r-perl-5.38.5.patch
@@ -0,0 +1,114 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+Date: Thu, 17 Dec 2026 09:35:24 +0000
+Subject: [PATCH] perl-cross: add patches for perl-5.38.5
+
+Reuse the perl 5.38.4 patchset for the 5.38.5 point release. Following the
+cnf/diffs convention, every entry is a symlink to an existing patchset so
+no original code is added.
+
+Upstream-Status: Inappropriate [oe-specific; perl-cross goes 5.38.4 -> 5.4=
0.0]
+Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+---
+ cnf/diffs/perl5-5.38.5/constant.patch       | 1 +
+ cnf/diffs/perl5-5.38.5/dynaloader.patch     | 1 +
+ cnf/diffs/perl5-5.38.5/findext.patch        | 1 +
+ cnf/diffs/perl5-5.38.5/installscripts.patch | 1 +
+ cnf/diffs/perl5-5.38.5/liblist.patch        | 1 +
+ cnf/diffs/perl5-5.38.5/makemaker.patch      | 1 +
+ cnf/diffs/perl5-5.38.5/posix-makefile.patch | 1 +
+ cnf/diffs/perl5-5.38.5/test-checkcase.patch | 1 +
+ cnf/diffs/perl5-5.38.5/test-makemaker.patch | 1 +
+ cnf/diffs/perl5-5.38.5/xconfig.patch        | 1 +
+ 10 files changed, 10 insertions(+)
+ create mode 120000 cnf/diffs/perl5-5.38.5/constant.patch
+ create mode 120000 cnf/diffs/perl5-5.38.5/dynaloader.patch
+ create mode 120000 cnf/diffs/perl5-5.38.5/findext.patch
+ create mode 120000 cnf/diffs/perl5-5.38.5/installscripts.patch
+ create mode 120000 cnf/diffs/perl5-5.38.5/liblist.patch
+ create mode 120000 cnf/diffs/perl5-5.38.5/makemaker.patch
+ create mode 120000 cnf/diffs/perl5-5.38.5/posix-makefile.patch
+ create mode 120000 cnf/diffs/perl5-5.38.5/test-checkcase.patch
+ create mode 120000 cnf/diffs/perl5-5.38.5/test-makemaker.patch
+ create mode 120000 cnf/diffs/perl5-5.38.5/xconfig.patch
+
+diff --git a/cnf/diffs/perl5-5.38.5/constant.patch b/cnf/diffs/perl5-5.38.=
5/constant.patch
+new file mode 120000
+index 0000000..065e198
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/constant.patch
+@@ -0,0 +1 @@
++../perl5-5.22.3/constant.patch
+\ No newline at end of file
+diff --git a/cnf/diffs/perl5-5.38.5/dynaloader.patch b/cnf/diffs/perl5-5.3=
8.5/dynaloader.patch
+new file mode 120000
+index 0000000..ffb73eb
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/dynaloader.patch
+@@ -0,0 +1 @@
++../perl5-5.22.3/dynaloader.patch
+\ No newline at end of file
+diff --git a/cnf/diffs/perl5-5.38.5/findext.patch b/cnf/diffs/perl5-5.38.5=
/findext.patch
+new file mode 120000
+index 0000000..9efbe5b
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/findext.patch
+@@ -0,0 +1 @@
++../perl5-5.22.3/findext.patch
+\ No newline at end of file
+diff --git a/cnf/diffs/perl5-5.38.5/installscripts.patch b/cnf/diffs/perl5=
-5.38.5/installscripts.patch
+new file mode 120000
+index 0000000..1c05e0f
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/installscripts.patch
+@@ -0,0 +1 @@
++../perl5-5.36.0/installscripts.patch
+\ No newline at end of file
+diff --git a/cnf/diffs/perl5-5.38.5/liblist.patch b/cnf/diffs/perl5-5.38.5=
/liblist.patch
+new file mode 120000
+index 0000000..e90c0a3
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/liblist.patch
+@@ -0,0 +1 @@
++../perl5-5.38.0/liblist.patch
+\ No newline at end of file
+diff --git a/cnf/diffs/perl5-5.38.5/makemaker.patch b/cnf/diffs/perl5-5.38=
.5/makemaker.patch
+new file mode 120000
+index 0000000..d7bd609
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/makemaker.patch
+@@ -0,0 +1 @@
++../perl5-5.38.0/makemaker.patch
+\ No newline at end of file
+diff --git a/cnf/diffs/perl5-5.38.5/posix-makefile.patch b/cnf/diffs/perl5=
-5.38.5/posix-makefile.patch
+new file mode 120000
+index 0000000..29463b7
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/posix-makefile.patch
+@@ -0,0 +1 @@
++../perl5-5.22.3/posix-makefile.patch
+\ No newline at end of file
+diff --git a/cnf/diffs/perl5-5.38.5/test-checkcase.patch b/cnf/diffs/perl5=
-5.38.5/test-checkcase.patch
+new file mode 120000
+index 0000000..36c5186
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/test-checkcase.patch
+@@ -0,0 +1 @@
++../perl5-5.22.3/test-checkcase.patch
+\ No newline at end of file
+diff --git a/cnf/diffs/perl5-5.38.5/test-makemaker.patch b/cnf/diffs/perl5=
-5.38.5/test-makemaker.patch
+new file mode 120000
+index 0000000..4e970ff
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/test-makemaker.patch
+@@ -0,0 +1 @@
++../perl5-5.34.0/test-makemaker.patch
+\ No newline at end of file
+diff --git a/cnf/diffs/perl5-5.38.5/xconfig.patch b/cnf/diffs/perl5-5.38.5=
/xconfig.patch
+new file mode 120000
+index 0000000..2f1bd07
+--- /dev/null
++++ b/cnf/diffs/perl5-5.38.5/xconfig.patch
+@@ -0,0 +1 @@
++../perl5-5.38.0/xconfig.patch
+\ No newline at end of file
diff --git a/meta/recipes-devtools/perl-cross/perlcross_1.6.2.bb b/meta/rec=
ipes-devtools/perl-cross/perlcross_1.6.2.bb
index 1c5fc27d97..9cda24184f 100644
--- a/meta/recipes-devtools/perl-cross/perlcross_1.6.2.bb
+++ b/meta/recipes-devtools/perl-cross/perlcross_1.6.2.bb
@@ -16,6 +16,7 @@ SRC_URI =3D "${GITHUB_BASE_URI}/download/${PV}/perl-cross=
-${PV}.tar.gz;name=3Dperl-c
            file://determinism.patch \
            file://0001-Makefile-check-the-file-if-patched-or-not.patch \
            file://CVE-2025-40909-dep.patch \
+           file://0001-perl-cross-add-patches-for-perl-5.38.5.patch \
            "
 GITHUB_BASE_URI =3D "https://github.com/arsv/perl-cross/releases/"
=20
