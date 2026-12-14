Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.33])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74309.1797252626360786913
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=cIMbBVkL;
 spf=pass (domain: est.tech, ip: 40.107.162.33, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GMIWqy7X1Xyhr/zl/pS1y3fxO7S2jmVauDOihNSfEhu4B2UDRb6Z5Jjv5cn54pEJpo3XlqI54/U2VDphN5qYhVf4BB3mgeu4Rv0/pFErWfLAZjmo1IoHnlo3wcJDcNabkhfFvk44rGuMsXZWoPtzNX37NtEL15wA6mzvhU2af6oMIzXFKxwDuhtZD7/BGPiVvKVtpFc4Hn+NA6arqcoVA9tM4VgHnwak5HMuD+4OeTBTlc5XMGkc1V/wYjirwvSpc7EdaK28SbD7OppxJGgAoTdDH9FEA6I7FwdrBl+C3cnvyuU1F4tLvt8fxKis36RNi54KEAczNJAujDnm0tTZkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tf4w/DGzqCIM21IAIh2nFw6EUv9Gvitd14cYtUywEQ4=;
 b=rh2nC7b7PFuiJ2iEKnpionQiTOHxCUBFzw1BAQaIymtLryA4pOvsCKnBSYoN9YeM0SWf3JPYsLrOj0Bs+GdicFBnPhIW3NKr3viktkPfem8gLBNp1fZnl739qBfcnx9JHpz126HO/Bd09tDyRdClHf0dMu/MA1djsgd1MB+reLL/Htjk9QoGO+r5wbCFOvBSFMmUq3HA9EYSUNAxiXNDmOduWP+s9dZW0OxZBq4lIjC0varAkX54JLBdYy2XcSa7niW0MjRqi+7AjSbnoSy41qGjRfOlFcjmH+xQGGEOimqgvHhnJDfMx68wX00w+dHeh0Cwod+0F2IOAQOGX5z+Xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tf4w/DGzqCIM21IAIh2nFw6EUv9Gvitd14cYtUywEQ4=;
 b=cIMbBVkL26zEprqOPa/taiL/C6nIFqKzyq9lzEGU2KoN/s0AmIMK4Ze4E4o1UArmYjA0DLn8nbzQ8DA762mSLF8WtihiaxRJ12xPoMmdXnPiZA2YZIT3pbmlPaZum48x30VMsUM5wLsgswndjHi+D6J3YnqAA2ovsvk3baBy3DFyYUtKlPhKlW++IiyjuAs+vPjkIfjyvY/IrGm2Cy4OIUKXeRDPlRKDFaPaqAM8kH5/vgkeodilNTSys4DZ3g8gpHT6Y34VQadeMC5qBDoS4V7G8x5kZSm1mVKixoEr63LO69IEUROKlT3iV61ZTOdwvYxHgYhxipNH3tI7eo3Ibg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM8P189MB3143.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:22 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:22 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 10/29] make: drop getloadavg.m4 AIX patch
Date: Mon, 14 Dec 2026 13:49:00 +0100
Message-ID: <20261214124919.96271-11-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO6P123CA0010.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:338::14) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM8P189MB3143:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3028c46e-9999-401a-aee3-1de7d8646643
request-id: dcce12a8-69fe-493e-1703-08df59e0bcdf
X-MS-Office365-Filtering-Correlation-Id: dcce12a8-69fe-493e-1703-08df59e0bcdf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|22082099003|18002099003|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: wkdgu9XGxV3eufoC94xt/H9CWbopL6rF4oQ7KJ0EXIV2qDCEjElT/6NV1pS3IwHYwBPNsK3PMPkc2XJZ6++Yw4h9+t+6NaistMZB2JI+2LSEcmpbhyiJKDfCBPLh7KytZTBx4k61bXKd0ts5UoKF8fY2gsNX350EZzuJfHZlfXf4ztPw8m4Wm4mgd8vzOEDQnu6BXx2O/S+LQaXlWpUQftBP5eFyLwpHFq9tszbR9NkLHb7l/55cRBVEQXepGDPorgOjRPiON4dTohC61wxcfHCajSrBI1zpuvmka2zRpfjQ9RIYMsS97tkE/Uu9N9floVsBHLMPSKrwioSVpo/FhBWPQoqNArqMpVixsrLz/3Y2vWYGuYVeIJGZm/hwfH1zfZfxULsoJ2gtbMEl7JyxwdwrVAZBzpQ5eWz4P1lH/f6TSDeuCD+0XRlW+90cOot0xR31sHx8K08IwMCPwQo8F3SuDa2/zFUN6Wd95x3yc63Rn+MM6rjwFWHKhTYQE2P2UCsWglYlQW3T9pw8ETl+6Yd1nBF2mueb4wDiDeqvQ3tCpuswU+t5xtSSSBcp8fCqosmAX+TOuuCT0qHTSGm52s0uTlXZ0Lqv2f41o/V851XlPhWFcZe6v+vMJkuNAYQJ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2HjYfte1c7IGa3sYGYWuuduhUHAIqHBt6KdhuHydPAaxL04zTPeZB7yxwzV0?=
 =?us-ascii?Q?kV7Fj54OV8QKgPH7CWtad4VWDE4M0KYSoCxUtuhNoQ3q5+bBNZsZZAOccjfC?=
 =?us-ascii?Q?Hb2cNmtJAAaQ6OQC/QcaQD5c1TX4gvk6HGF7lOHsiWYVAMgL48XvjIuFDnkh?=
 =?us-ascii?Q?WtuvLPJBYspg0pxINI2ZYWaXDgKCgRGqn0FwghcJlnspkXIFCXlT+AvdZNXq?=
 =?us-ascii?Q?oFfr8X3LrSI/vR0HwPkwBj2P76EJDpU8lZT6XuWkx0hoPti8+P3vvOvt++2W?=
 =?us-ascii?Q?677h0imK81moaWrcBAIj0OGmoJ9kj0OynxDiJT3sZWn0eQCg8j7WxNzMrL8y?=
 =?us-ascii?Q?8jqk3CXoG/LpjMghDD5UvoJ4Ue8SF8KXafS+WrbSNUWqtmsY2WNLKJF3IQYV?=
 =?us-ascii?Q?LqJUDQUkVU8/lGYYL1Xz5gGBNbjad3K2kg5YJtspkc/PmqwWjNVr0feCqrP/?=
 =?us-ascii?Q?4hYAOuILMkpy3M+7fkzm3bjYDtBkjWIMaWYcFwjdNX9tpOumdbKkSVBQXdUQ?=
 =?us-ascii?Q?EszVmbj/bV/vSOCQedZ8vQ+VT0+yQezxoTEsS/0DT9h0Sc6DDifDbL8ME7C3?=
 =?us-ascii?Q?A6bBZZVBr1Z7JMQh5NqrRbK0zToJNfe36R6wiAyGz6maoglxkBUwbkGu1GqI?=
 =?us-ascii?Q?BcsIWm8uUon4UR9eozfCry6pu8ftRbCD9EXdwlBDriSBtS1Iv63P/BwhGTA0?=
 =?us-ascii?Q?OCUEGjJEGA+/dzpzQYxmdlFd74wND48mX+koHAtTjlBvHhgP/Ir12p8DguY9?=
 =?us-ascii?Q?K5I+BtWuEQH65Ty2xmb2FrGbFtAoORMq+bHPlP+PO5qNMUefvuIxwrCTqpSe?=
 =?us-ascii?Q?5pPCQzQTX9AfcAPOBmwKW6LoSfyLiTOEZpZUSL7xzFzGGP4aqEXlKM7NQ4ZN?=
 =?us-ascii?Q?DiOC42lEtME0T2qCdk4c4Eu4zeRFbpFVgTnmvbPY30Isv6RLUZ854sYhXywB?=
 =?us-ascii?Q?jrUCCih5woDL2Ifp8hoD5fI4pskcutFqqysP+A/BoXKLInOsDvjQJKVmnOe6?=
 =?us-ascii?Q?YbKkPjqkXeovgZSj1kaC9bv8vPtiG3A/ty/0zJMC+UGnLvETm1fIOVajYmhm?=
 =?us-ascii?Q?7Fzl6rVMRcIL+gz9zjWtpbZvj1MLb1GxP4xOzU8QSPQwGD1qDtLPI/A2Ke1P?=
 =?us-ascii?Q?KlNMFcFhzju69aa8CwjcVypIjM2cA3oupik3qjpohSqkz0IB8n9lwIxsTcIg?=
 =?us-ascii?Q?h8AgHEIgZz8EZIMgOE91uqtjRTGfTZNAKRsOUkASIrIIG64OwVjvyPw7KR+o?=
 =?us-ascii?Q?xpC/UTw3DXu9psRjgL5zVarYXUcWIjp5mILp7IzijlL0QLRSPIUl9qS07ov0?=
 =?us-ascii?Q?pXIceIrNGZmguGfy+ySpfDds6ZV2UmxLxBe5C1dweZUxf4GVG6aelRbxEplT?=
 =?us-ascii?Q?MOF20QfgO6jtNiOBCZeOXU9w75QtwJhjpGO0Kpmgqjpq+lWT+p/Ci/G/HtMo?=
 =?us-ascii?Q?jnrL1BL1lZtCR8vVMvkZp+xf/KGBA6TUeto/DVBs2yyscO8Y6i56grz6iI5C?=
 =?us-ascii?Q?llXF8cMZBrk+r8e56GIAaVfIcIMOJaf0wKoXrB/gwVumb4e4nei2nC38jDIf?=
 =?us-ascii?Q?bRzE3wvSsR7DH5cCt3wN+cAgdlFbO3FlSnjTJewFtHVbZn7ieftxrE5joqps?=
 =?us-ascii?Q?R1LLFbkX6Q2fKO+znvntmBqc+KBeecBspylML2kt8u5OfikLfVGe2MYN1hjS?=
 =?us-ascii?Q?aPZKVC1TKmXXFsV6hSiA03YGdpPaRRqizgR2KNhdCLSRkJtp+0wRg3owneM0?=
 =?us-ascii?Q?YTMH36oWfA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: dcce12a8-69fe-493e-1703-08df59e0bcdf
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:48.8568
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k0Ju8q9NOmRAN796jhA2GTtKbyRCmQKywBkLJK7peZG7MlfTIYrfiJwH651ouAweRzTweOqj8N1OHUk/N2Q9ACEx4talcnqv2FslND5i+Js=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P189MB3143
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252773
Content-Type: text/plain; charset="utf-8"

gnulib fixed the same cross-compile issue [1], and make 4.4.1 ships
that getloadavg.m4: -L/usr/local/lib is only added when not
cross-compiling.

[1] https://git.savannah.gnu.org/cgit/gnulib.git/commit/?id=3Dd279bc6d9f932=
3e19ad8c32b6d12ff96dfb0f5ba

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...m4-restrict-AIX-specific-test-on-AIX.patch | 38 -------------------
 meta/recipes-devtools/make/make_4.4.1.bb      |  1 -
 2 files changed, 39 deletions(-)
 delete mode 100644 meta/recipes-devtools/make/make/0001-m4-getloadavg.m4-r=
estrict-AIX-specific-test-on-AIX.patch

diff --git a/meta/recipes-devtools/make/make/0001-m4-getloadavg.m4-restrict=
-AIX-specific-test-on-AIX.patch b/meta/recipes-devtools/make/make/0001-m4-g=
etloadavg.m4-restrict-AIX-specific-test-on-AIX.patch
deleted file mode 100644
index 096bcfdf780..00000000000
--- a/meta/recipes-devtools/make/make/0001-m4-getloadavg.m4-restrict-AIX-sp=
ecific-test-on-AIX.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From 8309601775d9442416329a77f7dcfd8aa799e9a6 Mon Sep 17 00:00:00 2001
-From: Jens Rehsack <sno@netbsd.org>
-Date: Fri, 21 Feb 2020 17:39:56 +0100
-Subject: [PATCH 1/2] m4/getloadavg.m4: restrict AIX specific test on AIX
-
-When cross compiling for a system without getloadavg, do not try add
-additional linker paths unless it's absolutely necessary.
-
-Signed-off-by: Jens Rehsack <sno@netbsd.org>
----
-Upstream-Status: Pending
- m4/getloadavg.m4 | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/m4/getloadavg.m4 b/m4/getloadavg.m4
-index 3bd2a14..696c5de 100644
---- a/m4/getloadavg.m4
-+++ b/m4/getloadavg.m4
-@@ -42,6 +42,8 @@ AC_CHECK_FUNC([getloadavg], [],
-    fi
-=20
-    if test $gl_func_getloadavg_done =3D no; then
-+     AS_CASE([$host_os],
-+             [aix*], [
-      # There is a commonly available library for RS/6000 AIX.
-      # Since it is not a standard part of AIX, it might be installed loca=
lly.
-      gl_getloadavg_LIBS=3D$LIBS
-@@ -49,6 +51,7 @@ AC_CHECK_FUNC([getloadavg], [],
-      AC_CHECK_LIB([getloadavg], [getloadavg],
-                   [LIBS=3D"-lgetloadavg $LIBS" gl_func_getloadavg_done=3D=
yes],
-                   [LIBS=3D$gl_getloadavg_LIBS])
-+       ], [:])
-    fi
-=20
-    # Set up the replacement function if necessary.
---=20
-2.17.1
-
diff --git a/meta/recipes-devtools/make/make_4.4.1.bb b/meta/recipes-devtoo=
ls/make/make_4.4.1.bb
index 0879b3baa92..ce6ab4a2f86 100644
--- a/meta/recipes-devtools/make/make_4.4.1.bb
+++ b/meta/recipes-devtools/make/make_4.4.1.bb
@@ -3,7 +3,6 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dc678957b0c8e964a=
a6c70fd77641a71e"
 require make.inc
=20
 SRC_URI +=3D " \
-           file://0001-m4-getloadavg.m4-restrict-AIX-specific-test-on-AIX.=
patch \
            file://0001-Fix-signatures-for-getenv-getopt.patch \
            "
=20
