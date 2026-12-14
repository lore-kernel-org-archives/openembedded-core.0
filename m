Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.7])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74324.1797252661079391072
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=cu2AuTkg;
 spf=pass (domain: est.tech, ip: 52.101.65.7, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RjBoPRhg/LQ7O627FhmZOmV0ietaVX0OnHz2Jfh8oOkRaJqa7dKsa9R/LxBd9xxYK7hdgpqDU4O+KZ50odSvI0XZpHlauG957bIytLWZ42zimIxtjTwNvNw08V3J2MV7oHw6y7nRdfaNFCCMOYxiAuIJJ5ehXOr7kpjInf9rEmjQkd0fErpSh5ZLDDri5scevHzfB6oLHQR4CJOjUKZVnA6nx/zZExYuDH7N56bFNucPzGyptiaAteTScMOud7Bori+CM/U7XNqYoj0E8c499xGSwFS3X8wwSvqID0aZ2pMS/0PjMt5n0mHO4s51Q0RAMui5snkSx+KIxcFNCoZDrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/jhyurVtu4L3o5lzjYoXwseX5jr7co3FamGZhQ7CnCM=;
 b=QWEA+VyU4vsO2UmYeV2/0tursQXfBYBuWE0Ox8wVpsrL/zeCabcN5av1TJasYfnYpRqEO9c0QUrNDurAvgW40XDNq/wwUJ0dDJDFVHAOnPkCZ9NutULyJdrr0Ef2j8ttaUlW/n8yc5Tk+OFci4BUANu3lpKNTqUcX7C/t5iAZBitPludZ257TdmY8J2FgyFiYMd1uJCnitUSaXqQvpRLpwYlxyIT8f5/GLVIDWpeKQbyiP9GCUPmr3DWn2EsMlP+S/3dCbeZXHZ6CdBBRE2JjHOSEGE4ydZmwpBgsmz+gbL1fmhR5lkiuW/MEZYIpuMxzeEyDsOyltt/ujuYA7SQuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/jhyurVtu4L3o5lzjYoXwseX5jr7co3FamGZhQ7CnCM=;
 b=cu2AuTkgugNJQL+gGARQtfiiL5cQmJ5N5vg73KJr8Ct4mE/D1Z4+oCjTuMOYbgXUUhnCY3mEc9xEO74jqC7n47uLw9tTFZo44G+9cdFkAR7GW5Zfva6vSyV9LYSn+3KALkDDkbdY/7CijxA5SOTBWveaXZ+Hq199wxIlwPhyzRnlry+nkWM8a4cfpVK+CLUa1U9LXz7RpTNiY3qNAK1ce7EO5iqdOl7sBVuYvLBQ8trCQ3kUU1kIpBcHOFaJ47HnPPUMo7hawWLXktow0Ie2p1T9Dm1OIaP4n0vYWFM23MRPLwnCMFRJqvU3ZW9ILwVBSxuYi58VS4Vju9edzNUPFA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV4P189MB3558.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:51:00 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:51:00 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 26/29] rxvt-unicode: drop xwc.patch
Date: Mon, 14 Dec 2026 13:49:16 +0100
Message-ID: <20261214124919.96271-27-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO6P123CA0030.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:313::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV4P189MB3558:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3e091750-f920-4d3b-8c9c-1a3c05c92f5d
request-id: 807751bf-b000-4279-1b78-08df59e0d173
X-MS-Office365-Filtering-Correlation-Id: 807751bf-b000-4279-1b78-08df59e0d173
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|12006099003|261009223027099003|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261021135927099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: LYE505HI6st6/XyqOHozj8dRvQahi0GpilysKs3hk0NPH3hGeCegIYR0puSkpt2aHQ5VL60b6FjraAGblvPSBUjnqM+eOs5+OLVJLmKyOJcLZbf184erqvoEV+74k4A36Y/L0RT7NgqQsM8w+A6EO3gTNVAShjmyOeKOevB37FLfyIWm03bsHOamc+/UBhIKUVZQP/Z6/XDLLHRjH20CPzhQgftpEvUW91RMMSvecDHEpeqRXsLGtjvAMpPzrh+/fQiLx98VYIM729eaVr0J+XPjlffQI2rEwu9mxwAp79+l2xv4lfjpSWjbU0e72cn7jp5awKOXnrgRlEhpMa0HbPykIR4SQZW95B9/9TFfuLhQxXzb1AXfeFHSYZ/JOQ2FAV84KSIdYnHhSfwWmkQg79RH0eGUXWvmfXK4pILFVEKlRqqVY4Wmp7F5A3D/sT+PVUQgkOU/ao9FsqFIi460uV655LIwOrX0V3oODADMGBoGnfixBaUEZFFJ2oSD3jWNBTJXW2dz4DN274S9ZUZr4wJznojrXjV1Z6bSSQDpsoMN7VvkHq5eGKSL1cwrtFIuQm/I1i9jXT4/p3cyr1wl+pSZ36avAbLKe1G24w4cDfY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(12006099003)(261009223027099003)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021135927099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WIJgSA5Uz7pUNW0AVuteaKpoaMxexGEKcoAd2r2lsY8mxzksgVXn3Ke8/e89?=
 =?us-ascii?Q?aeaBgPYYi1I6ati9FYxdSsWSb5sQpUDoBYy/l6WB5fJ7NOxpluQ3vHRRMhtD?=
 =?us-ascii?Q?Ho683n4w9phdzxpWBD7TeITyxk3r3MG1xinZxQmQ/jceWkJ5LM374yw1LOlv?=
 =?us-ascii?Q?Td6x8LGRXN474KKpQzIVtWuiHNoenye+fgYDLGlGqcn4CrHmX9o0CAT+5FaN?=
 =?us-ascii?Q?ApegWEgDF4GeX9ERsy7RxXB6zQ+Lm5lEBi0QMzeCXHyBvT283tnTzY1M5MWD?=
 =?us-ascii?Q?DcXuvP5Q5bnIJSpoJrjKXnKamo4ImJzNUq2NQradZ5K2MIkqv8+4mBnQCNlP?=
 =?us-ascii?Q?X5HKUKxCfcLEIJ82kqIubs9/6t9351/dLRUhlEp5xBWnYcq8iPXPrJWIsSvE?=
 =?us-ascii?Q?IiVNcDNOXyoTBgXwstPchhaF3Bvol0xZ7KEXPIEk1dVRICzhREu/506kwNJw?=
 =?us-ascii?Q?4Fllckeg16i9SGGQI2B1CIyNs4J+xo18aTRoza2i77BkJXE/nKTwwTyFPT0X?=
 =?us-ascii?Q?tifMVnI6XqQCqgsfXc5yO454Alxh+t9+greM4euIarqEm18cJ98dG3fUY0yj?=
 =?us-ascii?Q?Nhae92fyvFFf+/Yf1BYJWGZbUJNCnVrREVOtIwasel/5lpPTaePGpsIJAvve?=
 =?us-ascii?Q?7TP8wiDMbXfcKt/H/jkdtmdfBCH9NNdhJtrTg96/HoRbtFMTapPN7yHNODzZ?=
 =?us-ascii?Q?FkF7gT27Ug9Fw+z4/3wXrvrUDj6bQKibGLEMx1k9MWiDwMxpDH6OjsiYWOoa?=
 =?us-ascii?Q?oyH2LF08yt56E6zFie6zt4eAHzr2tJ+R4lH3v84KSDrprRPmy4LN3xJUlFC7?=
 =?us-ascii?Q?0+GknJdrC7mcEX8mNhP/FmNgmwJmaKoxsvxU51IhdQFEks3KHQy/cWG9SsQh?=
 =?us-ascii?Q?wII7YgHpCQ9RgekVjZr4WwSSfzeCWVKawPjlaqFLxM2LrCMaF/ep+5lLavU5?=
 =?us-ascii?Q?SKCE6yX33VWwapShUN4d+BcDRxUi0FxVKnFq/fYnsG1HnRBa/eVm8ar0PNmJ?=
 =?us-ascii?Q?NpasDpk9nM4xkAUwY5E77GSo2blwi9hGF/g2oOunreUBtdXloBKvEA2hplxK?=
 =?us-ascii?Q?xiIdSaz1qe67TxpoGdwmvy+3BHC140rEdo85VbdHSFygcNBoPO5o4TLN4Mkp?=
 =?us-ascii?Q?gUsvxA65Jo4paA39pXDpQLaSgaZQnqrs76ZsRqGrfQQRBGWWBO/kA91jwzZb?=
 =?us-ascii?Q?4bLkGqDUaqu0DtwLKGLjYEZ6A+KaKNlaYVnGBAB+3y75yDBXrOzC6VatBBLK?=
 =?us-ascii?Q?8t2to3WKrQm3tYb+eifo8y+uoanR5NMrRXqdXE736tybmDS4EHCbOHwoN8Ca?=
 =?us-ascii?Q?+FeR8rlXoztYD6+8CazAX0ctaZCCUVi+R4MD4lTI9muP+ftfO5FLvo9BCmZp?=
 =?us-ascii?Q?H67jjZCtXMiqiL/EMXyzoDn7PtVJMbEd/3ajjy1uYhRApkqkDds9rM7MziFi?=
 =?us-ascii?Q?u9Q1exvYD2Ji15OdgsrqBFizPrpkTYgWVLLBUS6CMcrkdpqo5StmAXp7edqe?=
 =?us-ascii?Q?utv+ZhpFsjocPgerkv3d0gVAiIZUX9X+BPDuztukORm3FhYHk1gB4wT95tjg?=
 =?us-ascii?Q?cnWvquOnsQ3FkWKo/dCsYjpS2yjnKh006138IjYBZ6R/l7fI84aI/w6JMLcJ?=
 =?us-ascii?Q?4nfs+py3JJK5KS9NkEnaaYWf/J9GNjdx+7oWCVCr8rGOxZtchxVgIs7mVSu9?=
 =?us-ascii?Q?JOEJgE/M2oiHahoE6a4+NOZf+XA5jmmUv+4AaiOoVpIYWBPNKLcIdwhrHReo?=
 =?us-ascii?Q?kxpGrCUzBQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 807751bf-b000-4279-1b78-08df59e0d173
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:23.3706
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nISZ61Now14tXCgGwvlKOTi8jGLkNWWS3NTxTUEyNY+TxNylhwsdtbjKvwDIagJqAw0OlHp5fh0BNVPw4UzOO9DgCJLMyxStQehnSlxZEBI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4P189MB3558
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252785
Content-Type: text/plain; charset="utf-8"

The patch disables XwcTextListToTextProperty() for selections, as
libx11-diet did not provide it. libx11-diet was removed [1], so use
the function again as upstream does.

[1] https://git.openembedded.org/openembedded-core/commit/?id=3D1a502765db2=
093e573c9e3ecd6c1bc7621476963

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../rxvt-unicode/rxvt-unicode.inc             |  1 -
 .../rxvt-unicode/rxvt-unicode/xwc.patch       | 35 -------------------
 2 files changed, 36 deletions(-)
 delete mode 100644 meta/recipes-sato/rxvt-unicode/rxvt-unicode/xwc.patch

diff --git a/meta/recipes-sato/rxvt-unicode/rxvt-unicode.inc b/meta/recipes=
-sato/rxvt-unicode/rxvt-unicode.inc
index 80791ca5118..d486d0bc9f8 100644
--- a/meta/recipes-sato/rxvt-unicode/rxvt-unicode.inc
+++ b/meta/recipes-sato/rxvt-unicode/rxvt-unicode.inc
@@ -9,7 +9,6 @@ HOMEPAGE =3D "https://rxvt.org/"
 DEPENDS =3D "virtual/libx11 libxt libxft gdk-pixbuf libxmu libptytty ncurs=
es-native"
=20
 SRC_URI =3D "http://dist.schmorp.de/rxvt-unicode/Attic/rxvt-unicode-${PV}.=
tar.bz2 \
-	   file://xwc.patch \
 	   file://rxvt.desktop \
 	   file://rxvt.png \
            file://0001-rxvt-unicode-fix-gcc16-c-20.patch"
diff --git a/meta/recipes-sato/rxvt-unicode/rxvt-unicode/xwc.patch b/meta/r=
ecipes-sato/rxvt-unicode/rxvt-unicode/xwc.patch
deleted file mode 100644
index dd11db6a2c2..00000000000
--- a/meta/recipes-sato/rxvt-unicode/rxvt-unicode/xwc.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 74481f4ed205ab215f8dd467263776ca4f9531c0 Mon Sep 17 00:00:00 2001
-From: Dongxiao Xu <dongxiao.xu@intel.com>
-Date: Tue, 19 Apr 2011 14:58:37 +0800
-Subject: [PATCH] rxvt-unicode: upgrade to version 9.10
-
-Upstream-Status: Pending
----
- src/screen.C | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/src/screen.C b/src/screen.C
-index 8fdfad9..9a9e3b5 100644
---- a/src/screen.C
-+++ b/src/screen.C
-@@ -2941,7 +2941,7 @@ rxvt_term::selection_grab (Time tm, bool clipboard) =
noexcept
-       return false;
-     }
-=20
--#if 0
-+#if HAVE_XWC
-   XTextProperty ct;
-=20
-   if (XwcTextListToTextProperty (dpy, &selection.text, 1, XStringStyle, &=
ct) >=3D 0)
-@@ -3524,9 +3524,11 @@ rxvt_term::selection_send (const XSelectionRequestE=
vent &rq) noexcept
-         }
-       else
- #endif
-+#ifdef HAVE_XWC
-       if (XwcTextListToTextProperty (dpy, &cl, 1, (XICCEncodingStyle) sty=
le, &ct) >=3D 0)
-         freect =3D 1;
-       else
-+#endif
-         {
-           /* if we failed to convert then send it raw */
-           ct.value =3D (unsigned char *)cl;
