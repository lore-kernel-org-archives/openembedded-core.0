Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10424.1796729202898647803
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=HdmxQ87r;
 spf=pass (domain: est.tech, ip: 40.107.130.31, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PEpi3aIR3i2j6+q2pXvXbPW92F4t0ETgWuVQwYdzaaRC2jfhg4CfOEw/gQTDif07Cnp+B4fn9SUkf1RUBtm/q2NJ85rvfzXcCKMPRyWnXPQKPVOlTVTNkwVxJI/ZxVnWw2trlynKqLzfA3AtAyhp/BJ/pI3e11RCpJbhcUlBiJ2fsT9eSTfCW5gKF7S1WOXGXf0vFfTEopdfECDMVDYAz09M9svMOxx52891aEIj7EWBSlvlJ8VRGwLRo0+QRVH1TeMqwslsYMky6Qc5nAUiytMLYbFER1EbaF2ELYf99cfdG1xDwmefGEKvnXQhGOTAIYz/1wS+JZHKcdgkwQjgag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g82+h6mTqoXy5tMiH7anC0Tb6rHO94lAnpsEwR+dJPM=;
 b=isf/wvqSydXW6tQ45Jgi7R5RhQ2j/C2grl16tcVnqNpmsUqc1n5OKdHLFjj6SiBFH4qCsoxKbTaDKEbOfQHWcfvKCP+3C4ZPyG3jGm4ZpIG8u0/BLhPWyF+XbRFqEv597J3k0ycy+A/fKgVA9CEcL23VQADEalL8RzTWuwYlSe2qv73p3yEvhdqaGQdowz5HBeJmTeyUONnDON1UI9b7qjx+sxd7FoP3FFAI60j5VhxBfAZ5M6mcCntln7QR+u711uVtNkHfq0gNiIt11OzXZ3bqKd/q9WV75h/vRGef7Wsr5lTpJGHOBWEoc3j+y1kEIMT56lXjQAy8wxCwZTeBqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g82+h6mTqoXy5tMiH7anC0Tb6rHO94lAnpsEwR+dJPM=;
 b=HdmxQ87r2GN8Mlh7t5dM93ySv2wmcHAwqZJwt0YoAtBOOMFCiF5Bs03c0UI/JW9tLFVmBjZuZ7ndkBJ4sDmWtlW410iNV+rHkt68N75WJ9Aw8gaiWxrkMzIqJS/QpP3dqbvTtKexSv5zR0IeaefWSzUhB5mxz6nh8OOoknIKjcVEYMe2WXui1GHZafVKN4D6PTbNP8/6N5pw+CytqMToI2iSGHPfiodPQo6YfFBZE0HAHnft2eDeSK7xXvhokIPAu/1dLMoDfLnaJpT06SwN4GLFQilX/eD4yEPQi7cCxXtPNGz7XdOqobUIqBruL3OEQ2nchI5l4DGFEo1T5LoeJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB8P189MB0904.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:36 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:36 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 17/30] autoconf-archive: upgrade 2024.10.16 -> 2026.11.11
Date: Tue,  8 Dec 2026 12:25:47 +0100
Message-ID: <20261208112600.18869-18-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP250CA0015.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:5ba::33) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB8P189MB0904:EE_
X-MS-PublicTrafficType: Email
client-request-id: 893a9e4f-415a-4daa-83a7-32c64e0a48ab
request-id: 8e93c823-8ddb-4e55-37ff-08df551e1ea0
X-MS-Office365-Filtering-Correlation-Id: 8e93c823-8ddb-4e55-37ff-08df551e1ea0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|5023799004|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: I5Wrc3Ssb+f94LXykPFiqCzvFkzZNGuVtCqI2BI3RK5cdy/ru1dv7Fhdvbe10mX6dvVCbIhWlxKXt4lxTyW49JAHOygraSBuWVB5JZrp3d6nvC5ZaTMq6sX9fBzVKQxGMyVW1JHi9gDkdZQfJHYxAdtQajbFz1rng33kRlIUI2sFrpNbJfzaAwu+mIH7pO5ogKFZblpN7AsXM9yvF51xIIGBHoJV9awnnI6lDOIsSX9CowQ7HxtIXEaY7CW8EIPK1n8k67pkAoKTEdvNT9pEFnApXWadiDnUr06PYhz2rGPA2k9elWSL/X338PXDaIOV/swU9srU1MLHXQCW/8+BBeir6lDEywT8uwXArqhWANgVoyCsXyjINyspWKXPjJEN9rv5xFC7TqeW+CV0+FB9tc4Pqvt8bNgFUbvgbZTGNbPxupAm+M+ESUv4WS0WOQqm/sij/mzNOmFiZb1Y/e9WLR1V8p4ydnbkq6lvFOz/zFeuvQ+Itg+m3PqARyrYQiIQ/DgnOixwRJ856Ad8IjK6Lo4GVc46qFLM1I/V9H5wcBWRVkp9GJ0acGT6f2jgh8pRsYninZe/dYAwwv90nnLN6ce8SFhVkmmfmKChKjZJ/tPgqDzXSgax0JOYt49ne4uc
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bLsZyNUSF3ouISeolJCLsH+lKxtFi0EiVYgsD5ah2V2Gv/JNiYYmQvtfuzcF?=
 =?us-ascii?Q?Rny9Adpzk7ARdgnViQyoHNZiaWi3UDk6FjCqn66W3NpNHwZHYYbvIg6+Dy09?=
 =?us-ascii?Q?qWyDP5lxsOCKQfIpCvUCadE199BapL+7PfgHOpkss2YimA8Cbw5V2tJ2dNjB?=
 =?us-ascii?Q?GswEM7REUSLgm6j6FNn0XRNhBp63oHd1mG3n17n1NCDTeYY8SQfbHl83Fftw?=
 =?us-ascii?Q?epUKAKwrNlINggMveyCibY6rKLp7rEQYJbTEcJcmVspfpW8m5cS2WZEbG2+N?=
 =?us-ascii?Q?gcVHvYcLTulsPf/Qjh7xBYLr7G07CUChWamySaevk0xnY2sNIKqIPPogBzWX?=
 =?us-ascii?Q?rVB0raE+nCXKEL8sm7EyrAHthmqv064QND/R2cV8KjR/Pstrpb2imVGyPaAp?=
 =?us-ascii?Q?Wb988QrWKmix7ywjzChnIFawlbmjxYRjikBeantLIEp7dmhbxbMfjy4IupMd?=
 =?us-ascii?Q?CgJUEQ2DQ+EIdB7E84ULVOy3vqreINZalLfV9UoL7UVq0O/022Spg5Mk0eTX?=
 =?us-ascii?Q?fCdMVRdPcjRKgSZDuDI920GxHd9tEptU8T+nZ+tNPasDUEo1U8iVY7qd9Wm9?=
 =?us-ascii?Q?rYX8jlT0TDOCWyv4Hj1pXj8PaJpPsUxwpjnpstY2lr8Lw3hB80D2FafQYOrD?=
 =?us-ascii?Q?JwE3g3t+GDGYC/Xmd07dR0Qx6vc82heyogp9IV61gdQ1inmaRayr3Jc6MraZ?=
 =?us-ascii?Q?to7Ef9dxvQPsAuBkQEJ4SypUigJfsgGJNRMABzxt8LPJ9MxE9Ze7Nv2vwwaB?=
 =?us-ascii?Q?cLPBbHQmXFgUsLbQ9C28+DpXeYk7fgBo7lAvWCUeh4AMUDQ0AIN5MmLcY3v7?=
 =?us-ascii?Q?WhjPzoRZlgYWDoIVEeI/WNVBx9n9QJ2ORwt6xSv7v1iSbuVyfoyq0nPwXDYI?=
 =?us-ascii?Q?UpS0DW8fGZP1muaCDv4CtI788F7Ifc2545RLdnCdTgOd96K/AVw2Gxpe0b0f?=
 =?us-ascii?Q?pYnufwQREkT3Y++ZD1SxW2tmF1dS5nylQjxL+FhNAVZtWSvL0l+BrxTNWADj?=
 =?us-ascii?Q?9skUgZv3upok2RE3M7zWVjcEz/FCV3fuzPPdeUEM3hT/15tvpDo3GWdZbsqT?=
 =?us-ascii?Q?ad4T9AXZLi11GekN/sOF5aAcQ5F2QBjQDHIaagVP+mqGq3hkY9fDYGw9c0cY?=
 =?us-ascii?Q?xEo+6EGZDVOTNPax1QEoCPBii3nScwm3Gt8w2WPEa6pBo9MEwDUJ35OoE7gP?=
 =?us-ascii?Q?IRWAe6+jKWB/tSqCsm8WnuH9BHKy0kzVe5zVRg6iG30h/R2ClMslR2XxCUXE?=
 =?us-ascii?Q?9qoq7nvOIle6cdEIHn39i4U9ZbS9wrb3wq9ikyGfMxb87IHf0AMnuSsJ1MMD?=
 =?us-ascii?Q?jdMGN8ecTykAUv+RJluoD94oK2pB3NoMgKGTqApBpOYfzkvH3TRrPKMUtVlA?=
 =?us-ascii?Q?S/4V9FOKFq26ihxrFVS7GgZZAApl/sgwa6IBWw1U9YOPVF1aOFhy2qLfbH2L?=
 =?us-ascii?Q?89w7If9Jo/g/s1D5vyleoArLqrEnmat25MXxxZIH+dQx2iEoAzqHPwNTvR2l?=
 =?us-ascii?Q?ve7NZ49f3UGZhD1hzBhXnqT8siCvlm6iJLuS2YtlpWhAxTEyGQw7Nd3nTea1?=
 =?us-ascii?Q?ZgKERWhBH1IJdIsSYetdsjwdgIVxQkpTgDK0v2K9D8xt8auNYVTLfp+ZQn+s?=
 =?us-ascii?Q?sh9uvkKq0oYpld/m0B/P/jdlgd3nVfa2kG8B56XKiTvMgdAjSuLGrAQztee1?=
 =?us-ascii?Q?17dETEbwYBBbwfur7sj0JW5lOn0tLoFibCFf0525ObbUZDRWJQ1TfOfaUY1m?=
 =?us-ascii?Q?fBGJyHKnMg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e93c823-8ddb-4e55-37ff-08df551e1ea0
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:36.2366
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6SslmxJjevm/V3YqWClM2piKqBv/9bdYL+35NPN1jNcATSOPSR+YxPqgcGcIUt7mjmLX5giVRZr3IxkuWYP9QgBENP3fNOP2RvSACve63SA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0904
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252276
Content-Type: text/plain; charset="utf-8"

NEWS: https://github.com/autoconf-archive/autoconf-archive/blob/v2026.11.11=
/NEWS

- Drop patches which are part of release

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...daa3da0eb1a256fda631867e19345d5f6e3a.patch | 33 ----------------
 ...226a2fe3980388abffd6de25ed6b9591cce3.patch | 39 -------------------
 ...8d9e3ead52f998535b86c763065c5b45cc59.patch | 38 ------------------
 ...0.16.bb =3D> autoconf-archive_2026.11.11.bb} |  5 +--
 4 files changed, 1 insertion(+), 114 deletions(-)
 delete mode 100644 meta/recipes-devtools/autoconf-archive/autoconf-archive=
/3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch
 delete mode 100644 meta/recipes-devtools/autoconf-archive/autoconf-archive=
/427e226a2fe3980388abffd6de25ed6b9591cce3.patch
 delete mode 100644 meta/recipes-devtools/autoconf-archive/autoconf-archive=
/e25f8d9e3ead52f998535b86c763065c5b45cc59.patch
 rename meta/recipes-devtools/autoconf-archive/{autoconf-archive_2024.10.16=
.bb =3D> autoconf-archive_2026.11.11.bb} (64%)

diff --git a/meta/recipes-devtools/autoconf-archive/autoconf-archive/3a23da=
a3da0eb1a256fda631867e19345d5f6e3a.patch b/meta/recipes-devtools/autoconf-a=
rchive/autoconf-archive/3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch
deleted file mode 100644
index 64d73781d3e..00000000000
--- a/meta/recipes-devtools/autoconf-archive/autoconf-archive/3a23daa3da0eb=
1a256fda631867e19345d5f6e3a.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 3a23daa3da0eb1a256fda631867e19345d5f6e3a Mon Sep 17 00:00:00 2001
-From: Eli Schwartz <eschwartz93@gmail.com>
-Date: Sat, 19 Oct 2024 21:58:52 -0400
-Subject: [PATCH] ax_switch_flags.m4: properly quote m4_fatal
-
-It needs to only run as an argument of m4_if, not all the time.
-
-Fixes: 2adff78e224c908fd58df91852c8301c25777a8f
-
-Upstream-Status: Backport [https://github.com/autoconf-archive/autoconf-ar=
chive/commit/3a23daa3da0eb1a256fda631867e19345d5f6e3a]
-
-Signed-off-by: Markus Volk <f_l_k@t-online.de>
----
- m4/ax_switch_flags.m4 | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/m4/ax_switch_flags.m4 b/m4/ax_switch_flags.m4
-index dc79d1e9..777aeb0b 100644
---- a/m4/ax_switch_flags.m4
-+++ b/m4/ax_switch_flags.m4
-@@ -36,10 +36,10 @@
- #   and this notice are preserved. This file is offered as-is, without an=
y
- #   warranty.
-=20
--#serial 5
-+#serial 6
-=20
- AC_DEFUN([AX_SWITCH_FLAGS], [
--  m4_if($1, [], m4_fatal([$0: namespace is empty]))
-+  m4_if($1, [], [m4_fatal([$0: namespace is empty])])
-   AC_REQUIRE(AX_SAVE_FLAGS)
-   AC_REQUIRE(AX_RESTORE_FLAGS)
-   AX_SAVE_FLAGS($1[])
diff --git a/meta/recipes-devtools/autoconf-archive/autoconf-archive/427e22=
6a2fe3980388abffd6de25ed6b9591cce3.patch b/meta/recipes-devtools/autoconf-a=
rchive/autoconf-archive/427e226a2fe3980388abffd6de25ed6b9591cce3.patch
deleted file mode 100644
index 8a86d0a4d89..00000000000
--- a/meta/recipes-devtools/autoconf-archive/autoconf-archive/427e226a2fe39=
80388abffd6de25ed6b9591cce3.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 427e226a2fe3980388abffd6de25ed6b9591cce3 Mon Sep 17 00:00:00 2001
-From: Eli Schwartz <eschwartz93@gmail.com>
-Date: Sat, 19 Oct 2024 21:51:30 -0400
-Subject: [PATCH] ax_check_gl.m4: properly quote m4_fatal
-
-It needs to only run as an argument of m4_if, not all the time.
-
-Fixes: 753493bf7e251997f02559b98fc599d4a337d8cd
-Bug: https://bugs.gentoo.org/941845
-
-Upstream-Status: Backport [https://github.com/autoconf-archive/autoconf-ar=
chive/commit/427e226a2fe3980388abffd6de25ed6b9591cce3]
-
-Signed-off-by: Markus Volk <f_l_k@t-online.de>
----
- m4/ax_check_gl.m4 | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/m4/ax_check_gl.m4 b/m4/ax_check_gl.m4
-index 850d407d..4c2e4efb 100644
---- a/m4/ax_check_gl.m4
-+++ b/m4/ax_check_gl.m4
-@@ -85,7 +85,7 @@
- #   modified version of the Autoconf Macro, you may extend this special
- #   exception to the GPL to apply to your modified version as well.
-=20
--#serial 23
-+#serial 24
-=20
- # example gl program
- m4_define([_AX_CHECK_GL_PROGRAM],
-@@ -187,7 +187,7 @@ AC_DEFUN([_AX_CHECK_GL_LINK_CV],
- AC_DEFUN([_AX_CHECK_GL_MANUAL_LIBS_GENERIC], [
-   AS_IF([test -n "$GL_LIBS"],[], [
-     ax_check_gl_manual_libs_generic_extra_libs=3D"$1"
--    m4_if($1, [], m4_fatal([$0: argument must not be empty]))
-+    m4_if($1, [], [m4_fatal([$0: argument must not be empty])])
-=20
-     _AX_CHECK_GL_SAVE_FLAGS([CFLAGS])
-     AC_SEARCH_LIBS([glBegin],[$ax_check_gl_manual_libs_generic_extra_libs=
], [
diff --git a/meta/recipes-devtools/autoconf-archive/autoconf-archive/e25f8d=
9e3ead52f998535b86c763065c5b45cc59.patch b/meta/recipes-devtools/autoconf-a=
rchive/autoconf-archive/e25f8d9e3ead52f998535b86c763065c5b45cc59.patch
deleted file mode 100644
index 9e2689010ff..00000000000
--- a/meta/recipes-devtools/autoconf-archive/autoconf-archive/e25f8d9e3ead5=
2f998535b86c763065c5b45cc59.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From e25f8d9e3ead52f998535b86c763065c5b45cc59 Mon Sep 17 00:00:00 2001
-From: Eli Schwartz <eschwartz93@gmail.com>
-Date: Sat, 19 Oct 2024 21:57:16 -0400
-Subject: [PATCH] ax_check_glx.m4: properly quote m4_fatal
-
-It needs to only run as an argument of m4_if, not all the time.
-
-Fixes: 40ca66e7e52bb63e3eee2514855fcf3ad2df7673
-
-Upstream-Status: Backport [https://github.com/autoconf-archive/autoconf-ar=
chive/commit/e25f8d9e3ead52f998535b86c763065c5b45cc59]
-
-Signed-off-by: Markus Volk <f_l_k@t-online.de>
----
- m4/ax_check_glx.m4 | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/m4/ax_check_glx.m4 b/m4/ax_check_glx.m4
-index c7890d9c..b5027f9b 100644
---- a/m4/ax_check_glx.m4
-+++ b/m4/ax_check_glx.m4
-@@ -61,7 +61,7 @@
- #   modified version of the Autoconf Macro, you may extend this special
- #   exception to the GPL to apply to your modified version as well.
-=20
--#serial 9
-+#serial 10
-=20
- # example program
- m4_define([_AX_CHECK_GLX_PROGRAM],
-@@ -183,7 +183,7 @@ AC_DEFUN([_AX_CHECK_GLX_HEADERS],
- AC_DEFUN([_AX_CHECK_GLX_MANUAL_LIBS_GENERIC],
- [dnl
-  ax_check_glx_manual_libs_generic_extra_libs=3D"$1"
-- m4_if($1, [], m4_fatal([$0: argument must not be empty]))
-+ m4_if($1, [], [m4_fatal([$0: argument must not be empty])])
-=20
-  AC_LANG_PUSH([C])
-  _AX_CHECK_GLX_SAVE_FLAGS()
diff --git a/meta/recipes-devtools/autoconf-archive/autoconf-archive_2024.1=
0.16.bb b/meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.11.1=
1.bb
similarity index 64%
rename from meta/recipes-devtools/autoconf-archive/autoconf-archive_2024.10=
.16.bb
rename to meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.11.1=
1.bb
index c243d632c37..abecffba0c8 100644
--- a/meta/recipes-devtools/autoconf-archive/autoconf-archive_2024.10.16.bb
+++ b/meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.11.11.bb
@@ -6,10 +6,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D11cc2d3ee574f9d=
6b7ee797bdce4d423 \
     file://COPYING.EXCEPTION;md5=3Dfdef168ebff3bc2f13664c365a5fb515"
=20
 SRC_URI =3D "${GNU_MIRROR}/${BPN}/${BPN}-${PV}.tar.xz"
-SRC_URI +=3D "file://427e226a2fe3980388abffd6de25ed6b9591cce3.patch"
-SRC_URI +=3D "file://3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch"
-SRC_URI +=3D "file://e25f8d9e3ead52f998535b86c763065c5b45cc59.patch"
-SRC_URI[sha256sum] =3D "7bcd5d001916f3a50ed7436f4f700e3d2b1bade3ed803219c5=
92d62502a57363"
+SRC_URI[sha256sum] =3D "2c18f15e2b3bb79e09622b27391df07d8608ce9f07fbfc7c11=
43fa683891ab26"
=20
 inherit autotools allarch texinfo
=20
