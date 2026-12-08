Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.1])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10246.1796729197318849966
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:37 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=vN81cUUl;
 spf=pass (domain: est.tech, ip: 52.101.66.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JjZsVEoxhLXyl96xnN8VBaz/782porMfNAzGCIk9QK1nLJifrgpbP3Ulp80eROUjTyPD4jA16kBQn6KzK22MBJZ7/0DmKnGJJCgUyaOvEeRrNTGVxDre0k/YBjNfMgDRuLlDuvgUHJqUMDf17RvjfeM0apj4P7rEJqWqK811/qJICH0ya+LYUj5jcQu7cMXvB2mJNjnoSAQHgzjLySfaOOQwaUec1KoT5+VGcylyjRW+SJH7ZwucTkfnjW3wKmon1kYsBgjbB5fy+NkjTjDyim5Mfw/es2Bp3H98oFm6tPymF1Bf5Ifc9sH60dEJRbjPDVkXH5WMe16B4ZWFQRLLbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aJ7RfX+oC346OZprQrQL7ZeB31ypXrunhPCeDCIXYUc=;
 b=PcKkQN/gbZUN+r4dgVK5loITNh8ftEaQAeh6zsTxqgxBvZiYSNL7sZsCa2h5EbVWdDetLmXWmVCy6Tnv9FGCfpU9AkoupocrKNNrysDI+8VKL5eMKRa50qyAu+/2+YUW+7mMgsfOCntIO4odI7cYgCCMtOKaP4Ol1Efw6NGYYGQhLG0J2JUqmRFTwbB5jYPPqDshXA5/U5/5w3u2tyHkZ0PJ9ZZ0iOUWTFIorRHBq4kQEMzSEcu6nJvBsLerUSjylkN/lZOIZQSgTQN7A9/LnIdbVtWhtk2Bfrf71147WcSgnrAvM2uPw7cvVCBdTlD/ZNkRQkSPk4xcqaxhK2nyvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aJ7RfX+oC346OZprQrQL7ZeB31ypXrunhPCeDCIXYUc=;
 b=vN81cUUlD832eifqumw7MnS5Zzju0nUsZ1QlgyW+EeMqUvR8JzHPFwCRx13x0tQSpcivb8j0GzWfPMCdg4NpqDziNnzQIRMMh96A47gygEp3nSnmDdAmd6nvSEAwg2YMwSdZDSWrRhXWH5IMlMFhu7CSyI4rxMc/CdkI38Dy2ifL980nQSEoL209KIVgjRKdahfKspzYnJuEKffaJqcz0AukpwDVpv056mjqWUU6YlR4yw4q0XapXBiYdLfUtWhLw66W9QctOm2kor2WT21kza3dtlLIWhJW71RBRGM7yzBzTSAQk+FpvI6W0qoO/vzaakFrvchgPjacj6vwCJKA2A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS2P189MB2320.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:29 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:29 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 13/30] sysstat: upgrade 12.8.0 -> 12.8.1
Date: Tue,  8 Dec 2026 12:25:43 +0100
Message-ID: <20261208112600.18869-14-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP191CA0026.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS2P189MB2320:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8c254a4b-539a-4281-8091-448e100a38ac
request-id: e38d6a86-8b27-4c75-ab0e-08df551e1a4e
X-MS-Office365-Filtering-Correlation-Id: e38d6a86-8b27-4c75-ab0e-08df551e1a4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|261026121527099003|261022113327099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: o8Z0raydjdb8ThmgwcrLNBaC8niNJeFa1RsTSW4ECHIiMAlNTUsl+V7ZHi6ncaNZqrRnEWZ+FPLwVBw/+sOpd6idWIWZ1YiBYlCPSXSgcI7hiNOzAXG4ItickIriWEycQ8BFOPOLnLzQmsAI54HVdkIIKYaEAdm/F0W0Ffbk0nMopLXKxXW3Nelrp+AAyAXWNbLax+aoajRS8DJvoWCvB2gijcaxc02TosU5vF/pWioxSVZYCXNOVvZ0Om4jk97XIOJT0H/j0umtZVk2fM59y7b7tCnJRjbHKsd++QudZpmXyZH+zXmcgszylPWh2s/74TbAe5jyPKg6320G83X6wgqu0mUXI+1yZpwvTKyyWBdka5dHtphtVjfYvkNF7ZVzz6RzoJcd4d/1iHe4GRY0DLsQ5b5KAgxh2SNl4La+sUILXCvymLh3v5U6GnDfEwSZM62ZmzXJPQvj5aKMmgzgu8o4QtIZnO3M2gMQ1wC5rC47fCb59pqBpwIb+D5U0juexs3E9ahx0+VZqQm8dquVV2Kc2qzuPkUTB93zJao6ZU/uIQ93zoF+qO1pewQTVRb+oJzM8Kh/yrLKHltN+GqwX0+elq81DPiGvSxaCiQM3WaCGs3zUin5JuETtqOa96zV
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022113327099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?by1lJc7I7hSICHq7vz6hTButvbXaGI9LhJ3b+6yyIALvav5DYHGgu8bOhb/I?=
 =?us-ascii?Q?TcmRCCzYR9BLV0S2AXV2yTYSt91lQscoigQarO+G8yY4xsWH5/RXxuZqkHkJ?=
 =?us-ascii?Q?KyE5hWs918/6S5TrqQh6lvbD10yEAMquH+fEGG0s2WR/7yq4ixD+Srb4q55Q?=
 =?us-ascii?Q?qENTeTRjV9e8+LvkNxuRhQjHCyPWVqgEwplEzG7F/r0pJrkWBj2nEGGqYQHr?=
 =?us-ascii?Q?hkzsZBeoMhoQJ3hn41LtSR2oJkZrnt2IciQfeFH9SvzjAlvYYCBsogh7mgi4?=
 =?us-ascii?Q?+fWk5/9Em8bKZxPacGLsI2z9N0jEcXYw65aBiX4J9m+Cpc2wxkSjriDTwxSI?=
 =?us-ascii?Q?2kMOc9cBoDd8I9lrspO7PrUsxWnafH7eaAixMWl0FrV84toRWZWcVE0jXkwi?=
 =?us-ascii?Q?eFJeNS30Z/7+1z6z5pFigjC0wjT8f+yp/AJIPSA5l7qCOBu0OZyrBPVu54t9?=
 =?us-ascii?Q?IWrVxY0Z7b7t+HApsjmNsozZie1U5cUZorkUHU07oe2etwZl3Yb32AgWfQ9J?=
 =?us-ascii?Q?wGIMaAnmppHxG4FXrEVQ341Jl6uyE5uDvIujj0CFR1ewcTMT4KRgRrQ1B8s0?=
 =?us-ascii?Q?jmc44tsD7+qC3bkZucXHanR2QN2sE6Gn1ccpWIVzuYtG9O3iMB8mUKkE7TZj?=
 =?us-ascii?Q?l2aKqrpiZdfSujD7DhSD8oZTzPuWnlNL2M8XwfcktLIHtZLpftbEneoAvpOZ?=
 =?us-ascii?Q?vBVLEozOR9h0epa+ZdQal8yb0XrNlOpedpTtpGY+Fc8DZ4+aTpkuPsgYymSt?=
 =?us-ascii?Q?f9MPxAZ/aUxP/QnTYATn3EZzFLPjsuxBuIOEh44/qMascZo/zwoH982t/o8S?=
 =?us-ascii?Q?+Za9fkyB/56rTum1SGOGXT7TMpeRfByVEOiX0QJZBTnx788Ph6RySXoKgWrD?=
 =?us-ascii?Q?uH8ZwwEnTbtxf/CQb1NVfIZ0be8TgZ3gZkHJJdOlTP5rWVbWm124p3pqFgFH?=
 =?us-ascii?Q?9Eq8+MmeHJ8P8fEq9mQTZzgd8dryS11ffx81T542K/7rPxkBPiMqwdFjvk3V?=
 =?us-ascii?Q?ZVrJLCzyX1WcLTnHunXQ/mHFFg0vaSMrcTKLspgdGUx6JmBLeRTzliI+29fh?=
 =?us-ascii?Q?1Dg1y66sHlnPUnnJ7Dt5QKR/VMvKIHroCeTCa1xx9zxE7tYcZYKEDNZ2fiqr?=
 =?us-ascii?Q?+4cuPmDitpmsn/wnqJByio7GZkXVT8ZCRi7SGiLnsSTQ4TA7SXTqL54Zyl8B?=
 =?us-ascii?Q?rZt6Ow1KSgeHbYnOiZyzPFW5DCkDYlbKjGNoBgblF36BL16SvvBiiCLVkR0E?=
 =?us-ascii?Q?3yqstlFcaU1stosG7T1rBRjv3hXk9DD4TZwo++E5o4oCWVr3/mrrZSiTGcKg?=
 =?us-ascii?Q?mbtZKJ8ba4IjuE3bXDjJnIwpl/a51wxX4Vq2zFYhv7lmj+WL0gsaunV1jCtq?=
 =?us-ascii?Q?6LRNJ0YOw9AMPR8xfW7aR9bUvS52yVgmxc3R+Zc4e0PfKxGE+wz7ALdWuv4T?=
 =?us-ascii?Q?FY55Jx0XL7adn9rocdlkvxxlAIj47wKQsL9hyvcsijdMwmW9hCfAO99cOFf+?=
 =?us-ascii?Q?qIsOagCPHTxktFKK6WBd8rCJ1VRPIWD2StJtc/zDkwjihdAZFNHvBswOucVT?=
 =?us-ascii?Q?UYBcj3D1d0Ung3bhj1bKrBZgT34TXdYST1ClDhiaIgw5xgyhZkJZSNUNpptl?=
 =?us-ascii?Q?iRtJftnPRDVdANwk6s8vrEKAYeb6Zj3V+a7gStAHREeGFagwIxBDfLhMj5lF?=
 =?us-ascii?Q?rVkbtfrgzemkAkMaR1QRxd6Ihnh/g/QGvWyGdibWi5qq1CdpCDBtN5skHEFU?=
 =?us-ascii?Q?w4uWyk+lWg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e38d6a86-8b27-4c75-ab0e-08df551e1a4e
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:29.0355
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7c6cU+rb1VkanQau8NnShUzCMYT3YH0jfWOUZDJTbG/HtxcrZvi0vc3bRT4qM2y1eS+HaDoUAMx9EZUTNJ+qNriuMOxQk5APzxODvohm1Uo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2320
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252273

ReleaseNotes: https://sysstat.github.io/2026/11/15/sysstat-12.8.1.html

Changelog

* Yeo Jooho: Fix security issue with crafted sa datafiles.
* Gabe Dijkstra: sar/sadf: Fix out-of-bounds write in check_file_actlst().
* sadf: Add NDJSON (Newline Delimited JavaScript Object Notation) output fo=
rmat.
* iostat: Add NDJSON output format.
* pidstat: Add NDJSON output format.
* mpstat: Add NDJSON outpout format.
* cifsiostat: Add NDJSON outpout format.
* tapestat: Add NDJSON outpout format.
* sadf/pidstat: Escape forbidden characters in JSON output.
* sadf: Escape double quotes characters in XML output.
* mpstat: Remove unneeded CR in JSON output.
* pidstat: Remove unneeded CR when report is interrupted with Ctrl/C.
* sar/sadc/sadf: Use 64-bit unsigned int to save flags.
* Merge xprintf() and xprintf0() functions.
* pidstat: Fix JSON output when PID list becomes empty.
* Mattbat45: iostat: Fix %util value for groups of disks.
* Hanjinpeng: sar: Fix min/max values computation for serial lines statisti=
cs.
* Hanjinpeng: ioconf: Fix buffer overflows when parsing sysstat.ioconf.
* Hanjinpeng: common.c: Check pointer before use in extract_wwnid().
* Hanjinpeng: Fix typos in comments.
* Nathan Scott: sar/sadf: Allow more than 99 days back in day offset argume=
nt.
* Nathan Scott: rd_stats.c: Don=E2=80=99t silently drop CPUs from interrupt=
 statistics.
* Sagar Narayan: iostat: Fix stack-use-after-return with options -N and -j.
* Sagar Narayan: simtest: Compute yesterday=E2=80=99s date in GMT.
* Sagar Narayan: simtest: Run sadf tests in GMT.
* Sagar Narayan: simtest: Don=E2=80=99t depend on the environment variables=
 of the caller.
* Sagar Narayan: simtest: Add test for negative sensor values in XML output=
.
* simtest: Display number of failed tests in do_test script.
* simtest: Make extra tests runnable in out-of-tree environment.
* Anton Samartsev: Update RPM spec file.
* Mithil Mhatre: Explain pswpin/pswpout with relation to RAM and swap space=
 in sar manual page.
* common.c: Fix a gcc warning.
* configure: Small fix and update.
* Non-regression tests updated. New tests added.
* sadf, iostat, mpstat, pidstat, cifsiostat and tapestat manual pages updat=
ed.
* NLS translations updated.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../0001-configure.in-remove-check-for-chkconfig.patch      | 6 +++---
 .../sysstat/{sysstat_12.8.0.bb =3D> sysstat_12.8.1.bb}        | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-extended/sysstat/{sysstat_12.8.0.bb =3D> sysstat_12.8.=
1.bb} (98%)

diff --git a/meta/recipes-extended/sysstat/sysstat/0001-configure.in-remove=
-check-for-chkconfig.patch b/meta/recipes-extended/sysstat/sysstat/0001-con=
figure.in-remove-check-for-chkconfig.patch
index 3bbf769929c..ab2e50de2ff 100644
--- a/meta/recipes-extended/sysstat/sysstat/0001-configure.in-remove-check-=
for-chkconfig.patch
+++ b/meta/recipes-extended/sysstat/sysstat/0001-configure.in-remove-check-=
for-chkconfig.patch
@@ -1,4 +1,4 @@
-From 7df414e3a4919d6bc68728ea593d00098ef1fc13 Mon Sep 17 00:00:00 2001
+From 4b2f4f912ad300a50617ae77603718ee5069a4c7 Mon Sep 17 00:00:00 2001
 From: Wenlin Kang <wenlin.kang@windriver.com>
 Date: Tue, 5 Nov 2019 16:16:44 +0800
 Subject: [PATCH] configure.ac: remove check for chkconfig
@@ -13,10 +13,10 @@ Signed-off-by: Wenlin Kang <wenlin.kang@windriver.com>
  1 file changed, 2 insertions(+), 1 deletion(-)
=20
 diff --git a/configure.ac b/configure.ac
-index 17507ea9..a08d717b 100644
+index 834ec262..d47e11e2 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -42,7 +42,8 @@ AC_SUBST(VER_JSON)
+@@ -44,7 +44,8 @@ AC_SUBST(VER_NDJSON)
  AC_SUBST(VER_XML)
 =20
  AC_PATH_PROG(PATH_CP, cp)
diff --git a/meta/recipes-extended/sysstat/sysstat_12.8.0.bb b/meta/recipes=
-extended/sysstat/sysstat_12.8.1.bb
similarity index 98%
rename from meta/recipes-extended/sysstat/sysstat_12.8.0.bb
rename to meta/recipes-extended/sysstat/sysstat_12.8.1.bb
index d5a9b48491b..eabc87aa883 100644
--- a/meta/recipes-extended/sysstat/sysstat_12.8.0.bb
+++ b/meta/recipes-extended/sysstat/sysstat_12.8.1.bb
@@ -12,7 +12,7 @@ SRC_URI =3D "git://github.com/sysstat/sysstat.git;protoco=
l=3Dhttps;branch=3Dmaster;tag
=20
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Da23a74b3f4caf9616230789d94217ac=
b"
=20
-SRCREV =3D "ffabe8175aa9a7aa056380c66ed3648e50c1967d"
+SRCREV =3D "a0929c04249a015a924399e87a3fd06045d81846"
=20
 DEPENDS +=3D "base-passwd xz-native"
=20
