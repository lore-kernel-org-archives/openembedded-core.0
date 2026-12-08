Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10245.1796729193671171733
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=zZYR9uKV;
 spf=pass (domain: est.tech, ip: 52.101.72.42, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mcSNBZ5/2T2ESab5VQZHKbAycY1ecDH2kJBWiEQbc0WjH64mR48W+OSIkWBlK/zM7l/WWTyeegpsmEhJcXf652Jk48ImxiSd/rTJWUGTtZ2XuS/UkHZ5ElTxd/8vBg+P93BGpWWmD+752TlGnTwAgTCvlOtACx5CZ2Mo6ySHStvU85/aT6XDsBCD7ec0cImzdcZW2YVXo1xoJrpJ9YZ59uU0NtyKJzW+YNlmJj17mkcOPrj1gyPNhd6+YgDnrV32UkvY5ZHAXt6PlgMGwsT3CJQMxyMizgj29z1lv1yShFxjTOVCDHYhvScLkFxg8CYjyNtzvmGVC0dlvC7dwWudyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l71y865fUPGxFY1izGDfWNSo/ygLb6IaixFQ6nzfklY=;
 b=ZdbNW25HOw/lOy219BwzK/Ut3mQpBfS4cUA17ptQI5lydwwjp1HyVWfjlZ2Jx4NYy2Xm5FlBJdOXP/Yjdvd0eQuLlbB8hznNYxmyCzGEeU7UzegRau2hnKgK6N0WsHPsfu4ZFOmYPr/n8F3YhyjVfTAd91J4/VwVEq6h6LtGLLakpHpG0A+ECFsqaLWFFPsi65A4N77FVcNBUCbFwjZJTaUzYOm5ORILLj/02i6mg+cr3UY0vwsHGQTMw+Fy925HPF7ue+w1hhCmYoQ9CztssuZtMkLNdyuyLF5ceV/0HLPEk6pDuSMa9EE2+Il7ANf2dRHKbZQvEIQ5hJdTa4CKoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l71y865fUPGxFY1izGDfWNSo/ygLb6IaixFQ6nzfklY=;
 b=zZYR9uKVMNwyseAm7ytYRw7j/hiFAeBqryN8UuUPEgLthczt6dn078lXSmp/ez13Q3PFciraGkva5hBaZ6tGVPpqR94b7gZ+BoPH/6T8XWt0HIq9zfcIeYEbrHdg7ZrAMbhbKdbajbz7m68ZemxnqO+yaOOopnPzZHpeGbz3dl/CXZ1GBFikaew7F3oOHRsXsA7m29CpUtQ1GO0vRK15EhxVCwq97v44OnOqjQ+OsPg194a3ku5wyM8hWD77ZNcih1l09OLeWke6ivarNaG1S8rNoIDpwzHOIkV2cbgO2kmMiE8NH9K2EzGMbx8nE7ORBBHoHXjwwbhoR5qjyuGauA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM8P189MB1155.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:30 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:30 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 14/30] sysstat: Drop chkconfig configure patch
Date: Tue,  8 Dec 2026 12:25:44 +0100
Message-ID: <20261208112600.18869-15-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0155.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::11) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM8P189MB1155:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6f27bf97-3f93-4b3f-ae0e-6ca2ad81ad3e
request-id: ae442405-0a3c-4e6a-851f-08df551e1b58
X-MS-Office365-Filtering-Correlation-Id: ae442405-0a3c-4e6a-851f-08df551e1b58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|18002099003|22082099003|3023799007|260925022911599003|260925021311599003|260925021911599003|10067099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 9M5HF0TnEZo1II9VD0bVG9xpQp3dzGUsVyay7s6o6UcsM4dZ9U8uhcCR+KL/Ypn3PcooGT3oOEqwyrwLVtzjUcVEFswHVZ1W4+6orV5BFdGFRJ4ZhOpqfOBQhgkTvQ9xQ+W3xmUMSWFhbUB2TrFd3wmohvvLTtZPc/nxBY07Pw2N3N1Jrih1j76dTYAg6gFxpvsiKdw+VQLZX5ehjbzqjNtcE7L+dT96bFA4akCc5ygsb95aqF+HOEvmjzFl/H/ZxOqwPU9i3iiizkvRqnXty+kHJcjnexg3RZumCJBe2CWOU9qEpYP6f1gC45rsXm72iX86IKMEq5sHbSMVOdJTTr733nruxbwVFsTaSQ5nY32Gf7h0rLeGmOPfYbrKgnuBC+qpnLFHdovxOtjbc22Ikf7hP6Jn715l/aDFzmQ/PPSHipdzFHboG/c/iszAPEcQIChQbuGaETCbw8ltqgVn/uxaPyihorUFjBs7N4O9vsJ85jtjfh6LatB6M99flySS52rxJgOY0wr4KqrTgDHvo2YYyRBCVJBq+TPCOEb7NLMxu5db2lLbJQNXutH1OzP28VhUSEhe99wDaRiEyMFh2rA+u2CBxK7wej8x2clZtXgL9+JKPti2IzflFc62VdHrqlibR/V3otGat8uCkBhTVGYpCK8SRwmXdlmCPaMca5I=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?22m0NU1un3UJ1y5fwyScGWhQSl+pp5u6rF8/uRGF7vxcvn+t15D/wpz+MG1T?=
 =?us-ascii?Q?E+/t42mdZxnKfaGuMjDwmxZlEx/ftSQKnIPKPl57vR1fBvVM+vbyxvVExElr?=
 =?us-ascii?Q?VGlljHIL8WUYrTi52SrOhZiLyVj+j256nWJVxhdN8yDX7xT3MofIME9SS87L?=
 =?us-ascii?Q?Pa/JGPZn7AjkJ519YkyCwm3sMYQibQXCE8/pdt3Hi0z0FgojPmTtncSOnSex?=
 =?us-ascii?Q?WweMRYzXn0udSWFriAuiR3/rxON0cEka4W5oGsseiEZgksgbhBszEy21gEAy?=
 =?us-ascii?Q?MAMcyimoa92+0ARF0MZxFIlYt01QZK15CXB+Z4ffJiFQj6N1jYL44qvkbVpZ?=
 =?us-ascii?Q?tAa7G4+qLxGwWvEbnjazLBoHRNYlD/ZSo6WclmL80dtO55fxQPw4HAOAEim1?=
 =?us-ascii?Q?ShuSmbTmlwroeWhXaW9hyrUgpp4zkpHKh4tgWohxUNmJx20yxgG1ZRVb7Q3Z?=
 =?us-ascii?Q?01Tq9yRnUJWOMWJSqm+QNasbx4vjEkvcGAUy6p65wZV/J8GA+d6wrpgvFce0?=
 =?us-ascii?Q?gACtAUNeDGaJa4/ezMfjg+rROyqqLRXpO/WAJzYCQmpH3b+G3obKFDd3qX6L?=
 =?us-ascii?Q?63bCwME3+02wH5xElJpYy7E6Ss8YXGln1flQFWVtIfVPSBL/yIKshA4amx0R?=
 =?us-ascii?Q?VvofFRaAKxlIi8eHLdMsi6BrFU5MVqVUFHQ6scLjbPCvN9iVJ035Xj+O9Sn1?=
 =?us-ascii?Q?TfvKtFWS4wHOTTjVHu38jA5ZdLwnWaV516Gp+YwcrHazIIKR/Ms+gA/zGdu2?=
 =?us-ascii?Q?SHjMZF8pQhqjDMQnJEVltoCBveJeMMc7qN6Vbz5ibJyWjW7XjUiHgi12UvwT?=
 =?us-ascii?Q?pqNPkjPda7UymiBrqlY5esfh+DnPq/AeOt/E13hs2DBhM7wHPBk32DKmMTOV?=
 =?us-ascii?Q?IDyZnBsm7r/5whQwJSRXf5reMkClyEURAxP5UuC7HHBCIwXqKY57GT9d9Jmh?=
 =?us-ascii?Q?xjGMioFl3yk1VfkXEbCyaLVRjRz/Abv6q14b6Ed0XZKGGcxIybUYMw5odyJm?=
 =?us-ascii?Q?XxgqiMzftXPCpOhFC/ZOlm2gJ/g6FMI9GUSrndXKnd0FYOheicYcZ9lbjXBC?=
 =?us-ascii?Q?5LWr+LXVHhmlZVXBPFVsWL0uYNEdfSBVsvTwF9ylxT8RRZ8cXa9mnaTf42+7?=
 =?us-ascii?Q?bqklwolbnCvmVEpgeFSwB4dEonPOB9fD7kT74fZ9URYhTy6g3r7NPmdFUH3q?=
 =?us-ascii?Q?/5ox8efq5vhqpBd9yLndP58tAl3kl4wUMJuAtLdE2CVILfJfr/UboNPn78hh?=
 =?us-ascii?Q?T5t+iHemMYA1r3buULZboQwuhOFmNK5YYhMEVCXdnH8gVuVi/l6PDf+nkDp9?=
 =?us-ascii?Q?jDPnr9YdO7mdMxPAO0HXLA02EXf5t+Y91FOLfZMhgK0etsjHdtdGsnkZkuN6?=
 =?us-ascii?Q?z+tHgf7zqDINbuzX0iTQ6ucY2dThTgdHfUpBywskzUmhsZlD5mSDiz/HmNtc?=
 =?us-ascii?Q?4Pa24LU+QU72jzHdu10UR3ubS0YibxCKZafIoLHJd/xOWQv5+1j7RQvLFJzi?=
 =?us-ascii?Q?XPu+NLTQmSPKCs/5efuvmDbA0sZk4xX0SjuKGccpB3IOoc/3/oFqCUgWB2I3?=
 =?us-ascii?Q?N2b5VBYiZgjUZBVnMmTEB+9xwOO00DYJdu9FyDnb55+knZ3e1IxMJ0ngfGEo?=
 =?us-ascii?Q?5w5jUVJ1YYSf6whmyUg460Haph3U7go0WfY+281oZZ0uA6Nu9c9jnXo2wEMT?=
 =?us-ascii?Q?xPSBf2ZQ20/a0hPRpchLFPVgaludt9izAnVPUaWXHYs+Bw8Ca0BkshgekkEz?=
 =?us-ascii?Q?6REbhoxCSQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ae442405-0a3c-4e6a-851f-08df551e1b58
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:30.7982
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /1A2t7kWQVJKZA/WthW/aYaeZHk0HD+XjS7MjmK2TtELQD7cDDa2N6GEl7uT1zHcYkyvS0y8/yikza1Ac+0fHVLyImKOCw3/7xbZAAqlOx8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB1155
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252272
Content-Type: text/plain; charset="utf-8"

chkconfig isn't in HOSTTOOLS, so configure never finds it and
PATH_CHKCONFIG is empty anyway, making the patch redundant.

Tested on qemux86-64 with systemd and sysvinit: PATH_CHKCONFIG is ''
and the installed files are identical with and without the patch.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...figure.in-remove-check-for-chkconfig.patch | 28 -------------------
 .../sysstat/sysstat_12.8.1.bb                 |  1 -
 2 files changed, 29 deletions(-)
 delete mode 100644 meta/recipes-extended/sysstat/sysstat/0001-configure.in=
-remove-check-for-chkconfig.patch

diff --git a/meta/recipes-extended/sysstat/sysstat/0001-configure.in-remove=
-check-for-chkconfig.patch b/meta/recipes-extended/sysstat/sysstat/0001-con=
figure.in-remove-check-for-chkconfig.patch
deleted file mode 100644
index ab2e50de2ff..00000000000
--- a/meta/recipes-extended/sysstat/sysstat/0001-configure.in-remove-check-=
for-chkconfig.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 4b2f4f912ad300a50617ae77603718ee5069a4c7 Mon Sep 17 00:00:00 2001
-From: Wenlin Kang <wenlin.kang@windriver.com>
-Date: Tue, 5 Nov 2019 16:16:44 +0800
-Subject: [PATCH] configure.ac: remove check for chkconfig
-
-chkconfig can't work on cross-platform, so should remove check for it.
-
-Upstream-Status: Inappropriate [ embedded specific ]
-
-Signed-off-by: Wenlin Kang <wenlin.kang@windriver.com>
----
- configure.ac | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/configure.ac b/configure.ac
-index 834ec262..d47e11e2 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -44,7 +44,8 @@ AC_SUBST(VER_NDJSON)
- AC_SUBST(VER_XML)
-=20
- AC_PATH_PROG(PATH_CP, cp)
--AC_PATH_PROG(PATH_CHKCONFIG, chkconfig)
-+#AC_PATH_PROG(PATH_CHKCONFIG, chkconfig)
-+AC_SUBST(PATH_CHKCONFIG)
-=20
- # Check for systemd
- AC_CHECK_PROG(PKG_CONFIG, pkg-config, pkg-config)
diff --git a/meta/recipes-extended/sysstat/sysstat_12.8.1.bb b/meta/recipes=
-extended/sysstat/sysstat_12.8.1.bb
index eabc87aa883..8340c369f63 100644
--- a/meta/recipes-extended/sysstat/sysstat_12.8.1.bb
+++ b/meta/recipes-extended/sysstat/sysstat_12.8.1.bb
@@ -7,7 +7,6 @@ SECTION =3D "console/utils"
 SRC_URI =3D "git://github.com/sysstat/sysstat.git;protocol=3Dhttps;branch=
=3Dmaster;tag=3Dv${PV} \
            file://99_sysstat \
            file://sysstat.service \
-           file://0001-configure.in-remove-check-for-chkconfig.patch \
           "
=20
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Da23a74b3f4caf9616230789d94217ac=
b"
