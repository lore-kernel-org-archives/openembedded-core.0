Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.37])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10432.1796729212256946896
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=fIdkH4w/;
 spf=pass (domain: est.tech, ip: 52.101.65.37, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HmpDsNgB/w7bJGtXfqt43WmC85PZSCyF+a3V3uR5c01DrH9jYS95FHPGoO72DHjfNmKhtJuvRmIZxI5VDchBSdFNU1xvvKGwIM5FAX7+pnzBBskde4MySipOK4TdqPSItUFm/OcHq1IaO2Wlcy50Qu7Ln/iR3+GTMVmuNmaXYlW8STLj8P7Ey6gRxKPlTfzBP9Uy8FC61pdXRaO9YYx7EO4V728ceaxoXxpoGQDmxqIWlPz7wI8OHgQoEvHI3MXEiGcapSROOLfINU6ePaEpJ3pK7YM4g6c/Bgi7ievq1j35swg6F5zf7rf1ZNsjLnMnV2FhpNOzO47sxcC8EioyqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=54nIzX4qYQOiciXa7OYqtXvwEEgvdsVASCp/0/NoMMw=;
 b=UsXYjbtAL7hG0t04Lx7h+5G12/2+owGajgs5jNc3EbglYa+wvBwcGA1urzjZ7YeNy4OEgWi+65Lgf2zdMEs7aSlmzXSmfpo6jC8XHr6xzywZt21YvKYfIFmkFozwUg4wPJTZDdT8glNRDn2ULNdUuQGkYj25+tMuDGJHY+Zy7HW2WcUl7+F9MpKCX8epZpy0Wu+4puPw29db6GuFoMJk/n1bL24TJnww641BjLROWZa5W+hP8ocgm9L/7CQLP9+vlzeDg+GDrkEB2LIwQhbryH1t7spLB/t8lXThotj6ZdlFBmypciZOMEHCU9BN+3g5NXhUcW0ZI92BhqZJE0NlRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=54nIzX4qYQOiciXa7OYqtXvwEEgvdsVASCp/0/NoMMw=;
 b=fIdkH4w/vqhvp2FSB+E5e/kn/iyc3v8AVyGLtw05hAcV0B7UWuXHJpbHl4xRhc7zLtece05JBWhrE+DjiA2/3g/B0E69PSXyIgn3y83M9Pyn4MSRqqnSTieBByG86tOU4mNsthW/6oSaV/Gua4hKhCwAybenpagqBYJlQmWgPLQoZsQ9mNBwwxPQK+XLnLBTWJiHcIuL+RSREm4Qi9VjIjXnG8sXUgjzD82jMvwnEo/thbFRYsQMo5JNoYvLnYYN47Ro3k2Ts0XGDuGwK65FIczF6RxVumtusFECdb1FLXf1o6w2lqbqprfnUXGV6eS7oFKBwhlD2pn3YpwHvt8NVg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2227.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:49 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:48 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 24/30] gawk: upgrade 5.4.1 -> 5.4.2
Date: Tue,  8 Dec 2026 12:25:54 +0100
Message-ID: <20261208112600.18869-25-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LN2PEPF000202B6.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5af) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2227:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7a8c71ca-aee5-46cc-877c-a17de4a044b8
request-id: 66a7ed87-747e-4e88-768b-08df551e2625
X-MS-Office365-Filtering-Correlation-Id: 66a7ed87-747e-4e88-768b-08df551e2625
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|261028144727099003|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261102123227099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ep5g/04OtbAJBxpHul+p+J7k/2KNmcljhurgVsv8P0HFBslB2oaPusbQ7kfB3TkDJiexjVmG/9gZxsryjZEzd2QWLXq15+OQkH6yoOX3cN79dn3A8sJ4Cpkw6ZyG+hY/YlF5JigQpYjdqqgboKiAGOIrvLcI9l9MQCPWaZmxbwGX2LSyQrIVdWMC+n262711jEoId4QE2OqKXEpFWjOiflNcr0nQXgY+/rLWCahjG/G/Cso8NhQyfliGAyWoS5CW7BDELDj2ERxenTMF2TrtI3ffmZ7/aiQCLAJxCJNVrDtur2v2JKLlE13hIkX+0LBXmrUgClLxzAbLKRGegPA5qeQO0HL1PxUtWNN/B0FkIV0Yp5OUlmdGFT8oognHFEm0BJsQThLO1RqzxMrNQ508fQDvlZy/+lDP6MdBI0FXk0pkwFZSrlA975zk4JA5E5qw2ApcqlY8kcl2NEfxJjyixZmsm1KnwKXejt4yNtOlNNtdL2DJKYyFxmdX25GLfddL27UXi0O4RtQXRVvdY+Q1LoULiqJlo9vBg1VehbbuAK/z/LL3/yH0g7IbPhavcCcubsqYIyTXJ8PyMLIkeqmyvcz6nUBlFodVLKfFzag5XCFOZGELWajUuQaYFULxHplO
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oe36o8fnAdhP7xBWSFk1y4reRa3KbscE59VUkhdLHM8937n1qqY2yJgzIeXa?=
 =?us-ascii?Q?19+weBd02qWRw1XT8TsfduGGKnXvJFM6pwc1YTwL8WuvXGA/q8hkT1cXZF6f?=
 =?us-ascii?Q?jMUK6AG0iwW+oYSzglW+ssxuSZx3DwRLRzWcby/U63JeS8Gu5Jq5Y3RxWJq+?=
 =?us-ascii?Q?V+md3hQwrzHyy82K8N0l9OU1//D5AHwmoworHuiPwojDg3Mo1BOK2BfBosqT?=
 =?us-ascii?Q?IfBQIVo/AV92ggoqncgCL0Z+yKKnC1TLxeREP5ut53jhXO5Ts0fH+P+8Ky7S?=
 =?us-ascii?Q?DH0JoyFWninxInxN0Bnoq4ElQhrjUio6o7xy+hSAJEVpFoceLZpOS91ErHlc?=
 =?us-ascii?Q?004f1yXNWuCwSO9X+Bhkk1LdVVF3Rnbzq6seXmhcO/tYlUhFXUlhugzcL3HM?=
 =?us-ascii?Q?e8mjYW8jTq5XySDhLDLiyAGf1w2Ln0aC8VR4FdjlydR7Fp4GbPUAyd22eWsy?=
 =?us-ascii?Q?D1++0G1Yk4uTWfl55KfG3T6QfURXkVJvKQGUs/DKIIe6JMdx+3xPB8INrptd?=
 =?us-ascii?Q?nzC2JzJTh0xQYEetNINhZkQWoVIgkyetnLDPzpSBx72WXiEIw4h/cUazQgd0?=
 =?us-ascii?Q?0CwAdKWgFVtozXLTgB6uJ6q14zHB7QWr7Rl6iIZFZEqt+/aC1lM27dkd3GwN?=
 =?us-ascii?Q?6a3UY0fkXkKX66LugVLZxmwzGSQJnPFBk2JhOBxgLHCdA4FnfjT3AeTpsGH6?=
 =?us-ascii?Q?kcJgLvqUP4ucSKK920OWpcpsuBAmXGfxQeO7TemMa04xTViNb7kaO3JGQUqR?=
 =?us-ascii?Q?cNubOdNnlFeSen+8hFEv1TNNfTyRxtq4Ijn8gTlbpJ0cwI4LEU6jeTRs2rvK?=
 =?us-ascii?Q?Wc5Ra+FH/2ZdelrXUiVyxblQ6G+Ovyz+LJaaGS3vHWAyU/C174Jc1kWULTCH?=
 =?us-ascii?Q?zA+uIjTK6UwCLDu8C98YiOk9q8yE8xyLVbBBexUdwVx2Otv/ck20tXUidegq?=
 =?us-ascii?Q?LsYPVoRwBXSGpJQA16gzfz+qlHV2x1DfWVXVOD76mhrO26DwjWnnoauveang?=
 =?us-ascii?Q?01/bMcQ4hRjjL45o/iOOhXpN/roXyf+wvOuHZ98kcCWwJbg4EhSWVJUY/Oja?=
 =?us-ascii?Q?vi9cdrDgDqcgvljXD5+5jW07/yM0haNrF7vgLiDLHcwQ597ZeuKLFage/qfL?=
 =?us-ascii?Q?ufD93SdX8ag9VVnUb0+RbALC1VXBu57neY6FoRr86cBARmifsASHZGe/EeMo?=
 =?us-ascii?Q?/96+ERSunaRd5M10SdvZMpK7UuOpLvHKXa7amqeCWdlWZ+xjfT7rYSQIUR5G?=
 =?us-ascii?Q?WLa2rL1x93o2Wzo2PVVgX8ZAUsVba+IrF0Clun2sRmmXB2bfI4X4odw7GaMa?=
 =?us-ascii?Q?QUmGuvbtfzVHANSEfr8hnNTKmh887kHtNXhR9de2qKUaCkx6sK2O+jq0cnKC?=
 =?us-ascii?Q?Fl302MBDV5FYHYrbUQHDkQQM+Rkw8K00DRH0luSCnL55T5CoyvJqZGZMWNX4?=
 =?us-ascii?Q?occrB4u+f5FdbDCJAyXmWwBWcZggwb+d4VBf/TeYh/5y9Mf96CdVy4KwIdS4?=
 =?us-ascii?Q?vkcOLRX8oZ36PFBs8Ej0p3ZNxqFSizfC/qfT0rXFC523PqyqOvbZui4v1Sts?=
 =?us-ascii?Q?Pe/9GbYsdCnznWv5G1/6Mv4FHkdSow89K8B2H/6UicEVtRkV46Ep3Tl8Vfg0?=
 =?us-ascii?Q?n6zzwCChYjou+GdNLjFUDcqWP3vE+tXZ798qRXqrgUmzqjLT+qwawf7ZmFSa?=
 =?us-ascii?Q?+ftq8uy3t7J40PkEBWS+uYULBXEBHVhF7+I4LvyTNBE6ZOpFlcNKhl5797Nk?=
 =?us-ascii?Q?EPVLuosw4g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 66a7ed87-747e-4e88-768b-08df551e2625
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:48.8935
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0P1MvTT3Z+KItfKM0cGZNRTSoviRsdIOmQG9pi/1bZYYlTh/N4MIvDF7LidkkbxQJcdX3Urpw4L2lJp4ljQ+wz/Np+KHXlfZHv8Pk27Kp2s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2227
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:27:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252283
Content-Type: text/plain; charset="utf-8"

ReleaseInfo: https://lists.gnu.org/archive/html/info-gnu/2026-11/msg00004.h=
tml

Changes from 5.4.1 to 5.4.2
---------------------------

1. Gawk should now once again work correctly when compiled without
   the GMP and MPFR libraries.

2. The testing infrastructure has been improved.

3. Performance improvements in minrx.c's memory management should filter
   through to performance improvements in gawk, particularly when matching
   short patterns against lots of data.  Additional algorithmic changes
   for "does it match?" cases (where start/length data aren't needed)
   improve performance even more.

4. The manual is in the process of being updated. So far, considerable
   amounts of out-of-date information have been removed.  This is still
   a work-in-progress.

5. New translations:
        - Traditional Chinese for Taiwan.
        - Latvian.

6. A number of small bugs have been fixed. See the ChangeLog for details.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...gure.ac-re-enable-disabled-printf-features.patch |  8 ++++----
 ...id-undefined-behavior-converting-out-of-ra.patch | 13 +++++--------
 .../gawk/{gawk_5.4.1.bb =3D> gawk_5.4.2.bb}           |  2 +-
 3 files changed, 10 insertions(+), 13 deletions(-)
 rename meta/recipes-extended/gawk/{gawk_5.4.1.bb =3D> gawk_5.4.2.bb} (98%)

diff --git a/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-di=
sabled-printf-features.patch b/meta/recipes-extended/gawk/gawk/0001-configu=
re.ac-re-enable-disabled-printf-features.patch
index 882edca1122..697b78499ad 100644
--- a/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-disabled-=
printf-features.patch
+++ b/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-disabled-=
printf-features.patch
@@ -1,4 +1,4 @@
-From 53808cbdab1d12c99a4fbadf4ea134b98664e8c7 Mon Sep 17 00:00:00 2001
+From 5f019690e4f723b9250a82f77f3c4888944ac494 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Fri, 22 Nov 2024 12:13:58 +0100
 Subject: [PATCH] configure.ac: re-enable disabled printf features
@@ -12,10 +12,10 @@ Signed-off-by: Alexander Kanavin <alex@linutronix.de>
  1 file changed, 2 insertions(+), 2 deletions(-)
=20
 diff --git a/configure.ac b/configure.ac
-index 471fbc1..d7d173a 100644
+index 77a12b8..6cd5f50 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -402,7 +402,7 @@ int main()
+@@ -397,7 +397,7 @@ int main()
  ])],
  	has_f_format=3Dyes,
  	has_f_format=3Dno,
@@ -24,7 +24,7 @@ index 471fbc1..d7d173a 100644
  )
  if test "$has_f_format" =3D yes
  then
-@@ -431,7 +431,7 @@ int main()
+@@ -426,7 +426,7 @@ int main()
  ])],
  	has_a_format=3Dyes,
  	has_a_format=3Dno,
diff --git a/meta/recipes-extended/gawk/gawk/0002-printf-Avoid-undefined-be=
havior-converting-out-of-ra.patch b/meta/recipes-extended/gawk/gawk/0002-pr=
intf-Avoid-undefined-behavior-converting-out-of-ra.patch
index 1a6f4fa3692..9b34518155a 100644
--- a/meta/recipes-extended/gawk/gawk/0002-printf-Avoid-undefined-behavior-=
converting-out-of-ra.patch
+++ b/meta/recipes-extended/gawk/gawk/0002-printf-Avoid-undefined-behavior-=
converting-out-of-ra.patch
@@ -1,4 +1,4 @@
-From e00db6a8ee76f2618f38c0dde477cb111fb0df41 Mon Sep 17 00:00:00 2001
+From ad870ae0dd773aef358ad004befbdef920bfb836 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
 Date: Fri, 16 Oct 2026 08:14:03 +0000
 Subject: [PATCH] printf: Avoid undefined behavior converting out of range
@@ -22,13 +22,13 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
  1 file changed, 12 insertions(+), 17 deletions(-)
=20
 diff --git a/printf.c b/printf.c
-index 0264692..dd80b80 100644
+index 0264692..28463e6 100644
 --- a/printf.c
 +++ b/printf.c
 @@ -925,26 +925,21 @@ format_integer_digits(NODE *arg, struct flags *flags=
, bool *used_float)
  		// octal or hex or unsigned decimal
  		chbuf =3D (flags->format =3D=3D 'X' ? Uchbuf : lchbuf);
-
+=20
 -		if (tmpval < 0) {
 -			uval =3D (uintmax_t) (intmax_t) tmpval;
 -			if ((AWKNUM)(intmax_t)uval !=3D double_to_int(tmpval)) {
@@ -50,12 +50,12 @@ index 0264692..dd80b80 100644
 +			flags->format =3D 'g';
 +			free((void *) buf);
 +			*used_float =3D true;
-
+=20
 -				return format_float(arg, flags);
 -			}
 +			return format_float(arg, flags);
  		}
-
+=20
 +		if (tmpval < 0)
 +			uval =3D (uintmax_t) (intmax_t) tmpval;
 +		else
@@ -64,6 +64,3 @@ index 0264692..dd80b80 100644
  		// generate the digits backwards.
  		do {
  			if (cp >=3D buf + buflen)
---
-2.43.0
-
diff --git a/meta/recipes-extended/gawk/gawk_5.4.1.bb b/meta/recipes-extend=
ed/gawk/gawk_5.4.2.bb
similarity index 98%
rename from meta/recipes-extended/gawk/gawk_5.4.1.bb
rename to meta/recipes-extended/gawk/gawk_5.4.2.bb
index d1a5114a4d4..7b3ad41fd56 100644
--- a/meta/recipes-extended/gawk/gawk_5.4.1.bb
+++ b/meta/recipes-extended/gawk/gawk_5.4.2.bb
@@ -31,7 +31,7 @@ SRC_URI =3D "${GNU_MIRROR}/gawk/gawk-${PV}.tar.xz \
            file://0002-printf-Avoid-undefined-behavior-converting-out-of-r=
a.patch \
            "
=20
-SRC_URI[sha256sum] =3D "07f6f7342b7febe4313fc2c2542ad93d64fe20ad8717200109=
f105a826f5fd37"
+SRC_URI[sha256sum] =3D "b95e4909533b5f988c6b5e5539b3b3ddf76e7d7df02ca2e5b5=
b7d6f62db78e6a"
=20
 inherit autotools gettext texinfo update-alternatives
=20
