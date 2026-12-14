Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.26])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74329.1797252668328002178
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=bQVqfcuc;
 spf=pass (domain: est.tech, ip: 52.101.65.26, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VV6akGfiWIf0h7MKXWbWJv+hWEIMOYQnxV2oRxrPzz5/Q6BlmEbVXoGmHTbOuF1tN2GazmLVu30PmVNyCHZ+qmY+QMjbe+7BYQNhErnrF6xT+Y8MmXfG0NfdPkmtsQUehrzMoC6/yXbt9IW2scgJWfaCYnd4mcgdFE/W760IdqPAPgsJ01AqrJY2kYoavM102bEK8Z5lhgO3rqRpVNvXCftYd5JRLfZd7j1oXc2E9h77rIzv6TVTrr1QQe7NKXl6qY360PZqh01KshKNz+WnVkwCSdDw/XV8MTK6LOLw/ubSjk7GsuGr0PZ2oyTK8fw9PM420PKcfui9YGxmajBhYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=93x8nXJwNWzLZK7TbSw+jlrbH1MWHUX6vIuU9hNZY/0=;
 b=FbAVNYUWsTR1jBAHrKqntguKMzTDLM7CcC9g3XOPLqt9OTUkpnLZuTRcv/ibMuSSL36oByzsgjBVwgL4/Zs7McCkmTtejYHve5Z9K4dpZUhSRQEdSTio5yb00mHnzTIjQ1sAgMfPa3Y2ptW9oahpBg4qQ1tON7Rh8VEar/9u/T0Fv/aCw9HCHxKOLgh6cHNpc+V3zfYchCI4tl3ZYjJa5OpcRdAyQRnJoHHnttjDYdvsT70lKIQCq7GLiIQVofGWAJegNTkzcfynX6rIPOhlKe6YMvHmSEy22Z3AYTmirF9cLSZl4e72dKg2g5ol326CunMZoRByBcF8Hsu4tV5ckw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=93x8nXJwNWzLZK7TbSw+jlrbH1MWHUX6vIuU9hNZY/0=;
 b=bQVqfcucAQA66XmNCL/WRFnPW5k3ildPMax9Qa0o2sexoIUN2VYnOaVqG1J/849WBtVa4YUUosjMx9SARwr50/BZYdCGfrI2nyE+fu5Tk4g931j0L2V8edCvoeoifWEV3gz8CH/R64fH1nbGPkiLzhzWWRye9RUtN1JIdqE7gUagJnD4v58zg3Mvm0lA9DdZGMitCfIufpUewZCUt+nFPr5DBDFo2KbtRvlu8hNi9O2NMW3ySuaWxlg6hIbwnGHtpjELC5TFM3JoZexT2OLHTZxTVBa8BBq/6MM2QIarVEPfZGkYgBq7isL+kjTGL+Ym/fRoJ81NIelPjGcbqEaiHQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV1P189MB3051.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:59 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:58 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 23/29] iw: drop separate-objdir.patch
Date: Mon, 14 Dec 2026 13:49:13 +0100
Message-ID: <20261214124919.96271-24-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0281.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:195::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV1P189MB3051:EE_
X-MS-PublicTrafficType: Email
client-request-id: a25e91a2-74a0-402a-8a40-eb803f7ef29f
request-id: 35753a7f-443d-4580-36ff-08df59e0cdf9
X-MS-Office365-Filtering-Correlation-Id: 35753a7f-443d-4580-36ff-08df59e0cdf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|25016099003|12006099003|29003799003|261009223027099003|3023799007|18002099003|22082099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: sHRKBV7zgBPSmQq5AwalLGxSh1C5+QpAwYGdsfic2+VWi+UayXQK/7lohlSnQjtuxBv8C3KHJc3Nugrc0OP1b2UzdSjL0AAc15ytR0CX3h0Ra0Ythq5Gcsg32gwrNItrpL5bEHpHVdPpcTuCn+hZXPZECYnpJEnYCghZmGQV7tENfKNp8NJOq4iejLcYKURQJFQVDkDu1grn/cJhHqaGgqrqLn7H8JEPxNvEmO6bDcqW0cDeOdkM2JMfNrhMXH4G6/gnvtT8kZXUhPKbOIuSLOtGxBYb7JBwqy/P27dvH5k603ShgyYl/bDgr8AsZb8WHDlCYihu7L/olXUI9AMzQ10x/lPWW25ct8x0St3Woi5STWkZ5nYcUNjLhlKB13woS4G4MWqlXis1K5fL4BvuXwxUjt1I79LWQGAM6f4+GtTcagpbmmxAxB76hEBMMpnK0EXkJJdFs7sv4qa382i4W/F9Jyz7xrVzi+T6Z8nKdkLkWYeLvmZ+J9g6hp12SoRxF3rt2nuTO35PEv10exT96znZoeVTUd+WbukOeBayLDex34kTItnT+/hmQc41kLu2+3QHaTptplt4FKIVQSJYhLeXJIQRgPWdSm0t6s5YRzU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(25016099003)(12006099003)(29003799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LF306a5R0sH9TtXO+xmB9YIe5k6jS3VOZKdn3fL7veZF0g8woMRJTROB8SV7?=
 =?us-ascii?Q?k0lNboXYx+82bhrADRDnvbwwMWr/WsSkAzpa0Tqqrja5LuSrqEvPAwY/F6NJ?=
 =?us-ascii?Q?71cKKpmm9QlX3GLrW3rJSZS11zeJdws14dKw4s28e8r53pJ+P6o91MI7yPMs?=
 =?us-ascii?Q?H1dbE0zpdUB8PVGHht6KSHi/EcNdGwhHzcjdfdR4AgSLxo67QRHUvYS8fxZy?=
 =?us-ascii?Q?wiqqA3JDRNn4EZQU5OwTtiNDhTjvbkdSoa00pkPGCVasji0A2dshrTbz9IM1?=
 =?us-ascii?Q?QDmoPlWuZWkbHcQxp8B8IP23xJqt6PuEy8zcFR4h9zpsIktJBmsWsZb7C0qu?=
 =?us-ascii?Q?C9sy6XpStpicmDpj7Tx1nuLSTpNEN+nY8h65M4Dm82fiu9mEm4QRXvfDO68L?=
 =?us-ascii?Q?5bVVDFnIB+MCFlZVXVwu9lm16fyAon2uckcg9uNdY2+se0PFEWyEvvJQo6Ox?=
 =?us-ascii?Q?qqFrpKGK4vIofJHJ6E6abz2rMm7W+yYmgc3rsSZWyrhST1ZbhLoHemYiCDpe?=
 =?us-ascii?Q?bVyinJisa5ovimoYSAlHJHQ5joGhRpTEeHk3peAwXMzgO67dH9bj4ibaaBtc?=
 =?us-ascii?Q?hHGt7m+iW1HZuzEuXrSij831rDBreuRbSCXdzvczpnhknrUu8/SWsTbTm+EA?=
 =?us-ascii?Q?zmH/T7lQ1O11Cao8WUfyBVQKOb8bLs4QTiKDhm5wKEJvytrVnH8xkuO/L1N5?=
 =?us-ascii?Q?Wjn9Q7u29lz0/ut4sy+eq2CwZZsz9Cun9IuVbzjpvRvYpNJxKFuU7TDUyq73?=
 =?us-ascii?Q?nXc0kxplwwNXjczI7/ulb0oxqaRVjRDVX63UYUJ4XJdF2wt2aVUS3uSwb/r7?=
 =?us-ascii?Q?kwHSTph61ts1llaiR6gw9PVNpr8bzoq63DLUt08HIPEoDcUQNLAvfJ9eV5/X?=
 =?us-ascii?Q?KLZ87jcvnALLOChyCN4xi+J8YlWzZJwLBqyiQhnBU/JCqYW3xQb3jhgkF5kM?=
 =?us-ascii?Q?N+EZguswGajwvPGAISNeZLF1cARTBuDXFcnjOEC72+Wk5GHGCjsSfDOEgV23?=
 =?us-ascii?Q?BSeIe0zmecGelEHcEaNKNv6QSd5wzGPjZngzK3n8Slad4oBzzYCKyFCyR+8X?=
 =?us-ascii?Q?NUBBwel/+u4KwJcVFx/iS2hus/RnnhYOSVZWtb228h64j83vCRlG5eyMtJ7s?=
 =?us-ascii?Q?5FPyunPT1it+gh4m0VyoZRtPC4a8IBVQ9P1kPabMwxpFUlDWTpzsJfgTc/T+?=
 =?us-ascii?Q?AYXcSWlFyS1L8dkNrI082hS53rVzA8gcgDxsUE1slPtRyCen6PWo7RKozjgn?=
 =?us-ascii?Q?TI5pioXToWAw5nkj9mPRKMXXdTICJu6kS+oY24wehP/XeXyw140yCPleohrS?=
 =?us-ascii?Q?TTa9NlMShN8oUYY+GLoY/w8obo/xh/EBk93zS1Y6tD9u0Hjx1l/oFzpUAzOD?=
 =?us-ascii?Q?4tRg5o9Ac9fltuRYkO37/2IBOlpYWqGaXcPc1oEn4D8t3LiXxBOLjOQdiYrd?=
 =?us-ascii?Q?KQ3YFGYONV6pCGUwhofZ+dTOiGSdxHmRTmd7T6bpLN9pWc2yCVZOeJKtP53e?=
 =?us-ascii?Q?9oP+GiBe6DpdA5hTriW4A0XGAjGZb3ynjarfM4MEMHzghkaIRP//ZBqvgZ1a?=
 =?us-ascii?Q?3KAEqFp5z+ypc48rf0834xJSKjpNrKQIQoDF7H++mHCcaW7PJxjfUFQpZNIa?=
 =?us-ascii?Q?BpiFcDigT2u/x6qsfAQOfGGmApKK2uiRNa2spFmJhu/9VnX6cTZypjZSyZjK?=
 =?us-ascii?Q?pESzNgEWLR77FaQR2TrkDMtrm2X3Wiwl7BoAq9XY8vIuTAW+i5GDLrSrNMSk?=
 =?us-ascii?Q?63IBICH2Zg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 35753a7f-443d-4580-36ff-08df59e0cdf9
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:17.4694
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nnRScjS0aD6sW7TeSXlonKLkayEei+lPnkrHfYLoWnsox1SFFxy6UnokwUKlmgkcoAnqIiw7kXFSGPupi1Ftqa4HF1DW8566vDQGEmvTIn0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P189MB3051
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252791
Content-Type: text/plain; charset="utf-8"

The patch lets iw build out of tree, but the recipe has built in tree
since the separate build dir was dropped [1], so it is unused. Also
drop the now unneeded -f '${S}/Makefile'.

Packaged files are unchanged (sha256, qemux86-64 glibc).

[1] https://git.openembedded.org/openembedded-core/commit/?id=3Dfef943ab63d=
30bd1d6f9be00b0976000a55cca0e

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../iw/iw/separate-objdir.patch               | 50 -------------------
 meta/recipes-connectivity/iw/iw_6.17.bb       |  3 --
 2 files changed, 53 deletions(-)
 delete mode 100644 meta/recipes-connectivity/iw/iw/separate-objdir.patch

diff --git a/meta/recipes-connectivity/iw/iw/separate-objdir.patch b/meta/r=
ecipes-connectivity/iw/iw/separate-objdir.patch
deleted file mode 100644
index 179fd901249..00000000000
--- a/meta/recipes-connectivity/iw/iw/separate-objdir.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From ff9f0a631c99fb6e2677c02bf572a5e69c70f5cf Mon Sep 17 00:00:00 2001
-From: Changhyeok Bae <changhyeok.bae@gmail.com>
-Date: Mon, 27 Jan 2020 22:48:03 +0100
-Subject: [PATCH] Support separation of SRCDIR and OBJDIR
-
-Typical use of VPATH to locate the sources.
-
-Upstream-Status: Pending
-
-Signed-off-by: Christopher Larson <chris_larson@mentor.com>
-Signed-off-by: Maxin B. John <maxin.john@intel.com>
----
- Makefile | 8 ++++++--
- 1 file changed, 6 insertions(+), 2 deletions(-)
-
-diff --git a/Makefile b/Makefile
-index 90f2251..714cdb9 100644
---- a/Makefile
-+++ b/Makefile
-@@ -1,5 +1,9 @@
- MAKEFLAGS +=3D --no-print-directory
-=20
-+SRCDIR ?=3D $(dir $(lastword $(MAKEFILE_LIST)))
-+OBJDIR ?=3D $(PWD)
-+VPATH =3D $(SRCDIR)
-+
- PREFIX ?=3D /usr
- SBINDIR ?=3D $(PREFIX)/sbin
- MANDIR ?=3D $(PREFIX)/share/man
-@@ -92,7 +96,7 @@ all: $(ALL)
- version.c: version.sh $(patsubst %.o,%.c,$(VERSION_OBJS)) nl80211.h iw.h =
Makefile \
- 		$(wildcard .git/index .git/refs/tags)
- 	@$(NQ) ' GEN ' $@
--	$(Q)./version.sh $@
-+	$(Q)cd $(SRCDIR) && ./version.sh $(OBJDIR)/$@
-=20
- nl80211-commands.inc: nl80211.h
- 	@$(NQ) ' GEN ' $@
-@@ -100,7 +104,7 @@ nl80211-commands.inc: nl80211.h
-=20
- %.o: %.c iw.h nl80211.h nl80211-commands.inc
- 	@$(NQ) ' CC  ' $@
--	$(Q)$(CC) $(CFLAGS) $(CPPFLAGS) -c -o $@ $<
-+	$(Q)$(CC) -I$(SRCDIR) $(CFLAGS) $(CPPFLAGS) -c -o $@ $<
-=20
- ifeq ($(IW_ANDROID_BUILD),)
- iw:	$(OBJS)
---=20
-2.23.0
-
diff --git a/meta/recipes-connectivity/iw/iw_6.17.bb b/meta/recipes-connect=
ivity/iw/iw_6.17.bb
index f3e80c3697e..34d1fd01438 100644
--- a/meta/recipes-connectivity/iw/iw_6.17.bb
+++ b/meta/recipes-connectivity/iw/iw_6.17.bb
@@ -10,7 +10,6 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D878618a5c4af25=
e9b93ef0be1a93f774"
 DEPENDS =3D "libnl"
=20
 SRC_URI =3D "http://www.kernel.org/pub/software/network/iw/${BP}.tar.gz \
-           file://separate-objdir.patch \
 "
=20
 SRC_URI[sha256sum] =3D "aebdcfa3691aa5065a9b0d7def66c761c8b01a59dd81bc315d=
0305e05c3b04de"
@@ -18,8 +17,6 @@ SRC_URI[sha256sum] =3D "aebdcfa3691aa5065a9b0d7def66c761c=
8b01a59dd81bc315d0305e05c
 inherit pkgconfig
=20
 EXTRA_OEMAKE =3D "\
-    -f '${S}/Makefile' \
-    \
     'PREFIX=3D${prefix}' \
     'SBINDIR=3D${sbindir}' \
     'MANDIR=3D${mandir}' \
