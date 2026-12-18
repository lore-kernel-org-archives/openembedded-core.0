Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9642.1797597965040203395
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:46:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=KNGfSa71;
 spf=pass (domain: est.tech, ip: 52.101.69.52, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kaAfuNpG95mZc1pJuROoG7tf1NWFZFBfccoAzVLBKzJet5RC30bRt7MQdLfhMMt5XVTuZW17ATCjeBoZ2h74HA4nFHNAmzRl+FJQCZbhoq7OcEBHGd/n5x6S7tcEhzOM9UYZg4zDFfPjH2F8LVJPsoLEp9LNT796xpOeswVtXyhIri6VkPqRbM+feYOMDTRhLWYkKeF8mGk1OvWF/7OLUkNYwW7VVhVCPHWcS6ZHJWwUsAYiuMZdQLrq1SUfc1xSmV9rTqOxc6bvp1ucuNqdDeITkutIczv2mLQxnR6uUbixzsYylVav//N72MGJG/LeeMp+fvCniCTg45Wx+Vl7sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UrKXv22Fn16uEnIlVyWjztkaBbAvj+Dpaydpp+nuxDk=;
 b=rAGEjIovPHzHYYOEfieBtEwL6BQlm1ffM3LUtI3K4esiBiogdm0fjXlJgajVsOV5QNQyq/EMw1ubtTltSOyI1+iPIJ/1pBQqO2SZOoA6QNkt0SWZ1PHlFjIRUoV8MRj2JZtMrvrQhIaLQfvzIKVR4buGWWm4QIhdNeAW0Jbbz1YSIq3aC9pQPiLub7h1c8voTrZikr3XkIpDgKOnpsfjaJfiuKfV3STrU7w1YzZgNsV1AbRxjEnIqoUyNRTX77SRs9kQu1MbynFX8qAu2Xrc4UznNLnOWnxN8nAMWJyfbMRRMmRVUCrmIGmLntNUBnlZ/DAsEfiijWUwdwedEpotjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UrKXv22Fn16uEnIlVyWjztkaBbAvj+Dpaydpp+nuxDk=;
 b=KNGfSa71DFY0rZqtuy+44cBEIG4Gna8L30F7QFDPgi8Xw2UdU5ss2pQPv0qa83vM/0nRb2fa7An1mXGn4OfKRKMClovt4JWkw//gMeDAzuxoWHmXZsHa0dzpLtNl20XhQh6Fm9zMf9IXxyKk0l3gm4jWNSxM/LPL1v02M7PwrOF2rKryoKR03seR5LoPzoevlyxFRm2+01s5t5ICSoNicO08BlZcmjqbG04NKh1+N9oLMRF6wDDjQ96BxB3YGnVWFAmqCl0BhON5U5ZSZOlfSipsbx+h7Dagz2e/h5Pk0+wHhUEJcZeSDMdgu1E5DILUnWe3tt4646MPY3c6vt7JCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS2P189MB2368.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 12:46:00 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:46:00 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH 8/8] perl: upgrade 5.38.4 -> 5.38.5
Date: Fri, 18 Dec 2026 13:45:18 +0100
Message-ID: <20261218124518.54785-9-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0074.eurprd04.prod.outlook.com
 (2603:10a6:10:232::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS2P189MB2368:EE_
X-MS-PublicTrafficType: Email
client-request-id: 389afa33-6bb4-4221-8521-9f11f903a24c
request-id: 6162a2d3-40ce-40a5-7aa2-08df5d04de6e
X-MS-Office365-Filtering-Correlation-Id: 6162a2d3-40ce-40a5-7aa2-08df5d04de6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|11063799006|12006099003|29003799003|6133799003|25016099003|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261021123027099003|261102123227099003|261022115727099003|261021121427099003|261009223027099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info: VSAWzpGpxfPXxX+f1s1kAPjX56Tsq0xnfHOCiPwEa3qQqW3pWXmhcTiQFsV63aealHVjQb+c1fE4yGjYpcWivGJpzttzorrNF5yjRBEe1c8fn4ZOpZhGJ/KpC0Ko8jME5K7swATuipzBi+2G7Ut9gZwU79WLdyGFMwSTVQ4puavAY13oiPRoqJQ/ymDoAYlYh+95MJ4xaepLlHtWAM6m4+Pml5YNAFeAccfaatRS0FLeK3nota/Z+jShUdCRm0dHyM1FZ0GW96Feva5E6n8XNfXmtsRtbJBlPDIILh5ly2HBPLzUsip3k23Qe2fBsaYvujOWOhTIdlYubUwtrnlyhx5PzwjEQSdb8DPNZ0/k3ppLx44TeeXcGH7KQcr9GNyL5Tmz4Q25E8Z/HACfXqzBW2lxjvDabMtlI4bglHkt1th0xkEylQcHbPQAn2Iz7lVfDkVs5BnQJe9INUn7/FAX7oNWNZ6oCLFrpS1Q7PYNl4zONI2B4Gb5JWj3xC8aa5eTFKBVBsrSOf10joUiGHF4QUznUEDJge8YLAhWjMT1o4NEFcXsYkZJyBQWOvpwe5ulWkK3JhHyrikF5IiwqQPnFUQkq37OrmxfATfaAEnJSl4IoZbliT+3ajZscwCjqfPb
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(11063799006)(12006099003)(29003799003)(6133799003)(25016099003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021123027099003)(261102123227099003)(261022115727099003)(261021121427099003)(261009223027099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QQnj7x5hgQAoRKWpMKVyuPteyfMZmtZpo4Tv4BnNP5UOjxeF8VtyxY8uX637?=
 =?us-ascii?Q?YC4pTB0q2/pZh3fuN/vGQzC0MoOs2VvW+T+qW83Wq5tFxK1+TsuwoY/M1+va?=
 =?us-ascii?Q?ySdMvIqUYv553OMWnB8wbev989WxpJ90+8cdWy+G3SUaq2jKsCqjBjvFs1mK?=
 =?us-ascii?Q?1V+pYs9/IyAZn4IuxMv81RcvBtsUJv1e3ODCDviBNZ/l8OhfpRkIq8D9YwDQ?=
 =?us-ascii?Q?tWU3M6Z0meYRXTXUFVcLqH1Lw6EtZ/ZpYzSfAmiX2dKMNvH9moQ79AlPqnYA?=
 =?us-ascii?Q?S+bCsAZJ5sXZbX4GFEEtLU3YAtQqdvM7hRdx9DW0ymK3QSx91otGtGhvaCxB?=
 =?us-ascii?Q?CGWssDRM97AqCF2i1VU9UcgUq1y9ylcv//0PwUkQtMURngYZkebFG/RpnMuZ?=
 =?us-ascii?Q?hlK/MD9aTqQXrM8RpfV+OWQJxj8VBtMB0roPmAYrePF2hUS/eZtDWWxPSIWA?=
 =?us-ascii?Q?wGmvlvhadUbZw00CW679N3gN2mceMGJgSGEAxEr4u7gN/T43eSzkB8GjLSpW?=
 =?us-ascii?Q?kk7Wsi9hJLrMoBsqVNuCawt6ztmKwPP03Zgdv/RBurVcsJXr41llvitElVJd?=
 =?us-ascii?Q?MscDfv5jXHdyLzPtr5KejkpTH1VNOkN7zAkP28WCP+CXN5UOQqMTY+YQ2G6o?=
 =?us-ascii?Q?X/P4JBAj2RYqUoGC0yLG8tEeMB8vX004J2BT8KWVvlDCFj6vcEB0+umKSRpI?=
 =?us-ascii?Q?hMzpnQ9c8e1dfyh9y29xymS801l57CXMH2XyR9ZInWtDtO82yCRmjijGNNyx?=
 =?us-ascii?Q?za1lgfFEgBhL4CKQayEhKXmiydlKCEQEMjhxr+/k03BbWd86H+wRJvQVzkw6?=
 =?us-ascii?Q?RbtVSRLkkNU1LMGTsGSoOojgdG4KbbJHjUlmvf5WuFaCeL1VASD5mlbEmPWd?=
 =?us-ascii?Q?5CRxyu1bNAdEGARaPSTkNYnQBTqWsFvhe/uI+L+8dfHC4G26gl9hHT+lwjPF?=
 =?us-ascii?Q?xFJyCPrkFsCRrAgWi8XVayuLVBYNhDB0Mm0cxo2RCAtMPjiA/OSUwPr+4aD6?=
 =?us-ascii?Q?j+8vLehEoLHd717Meh/muHe1rRwBgfEyew54NqNkSMYg7QLZXvH/QXpNgAGH?=
 =?us-ascii?Q?m+qhLkxiZ9WFIARgCaGHnZKRUc6wAOHg8qi8+YifxgknqH4azUBm/VbhsE70?=
 =?us-ascii?Q?luhOs5huyoeOswXF0wqJY0d3sjGaNma04+FY01Ng/FxzNeZ3nAi5gNJn5uey?=
 =?us-ascii?Q?VJKVRiR8HIO8csdDxiKq0xrcYb+Rlbg6iMuFK34bBcKXcjM7qyNV4+aK4uw2?=
 =?us-ascii?Q?rKgCcMV2WXdCclU9pvUznlfQyHtYCVQ4kMAHxIIZaVismUPOGciZubprdG0N?=
 =?us-ascii?Q?ED4XbBJTuPdiigy2X7BY4s+Jf4ycXYul943ikgHfYeGcf1BMYE6nVqrFvYSN?=
 =?us-ascii?Q?M/BJzt6x4oLGlXfQdoK1HPQgHl7bqqJpeBbPzl5hnwM5v72+QP9Tge5lXdC5?=
 =?us-ascii?Q?x0RxZ5CftdZsGIaW8is/rlchTJvRhDQcxkZ4q949CFIfzLbowuXVNo2dmw2n?=
 =?us-ascii?Q?bPFyg+TNc7ubCFlwKeWK8cQZOQl8gcR2HfwtpvxGEYjn8Zhy/ggioUwUust0?=
 =?us-ascii?Q?jhl1u0hMq2tZ2zxmt+B1yRyVCiOu9iLUZ4+hQpk5KAsz/b9LyfoJHvlYRUoX?=
 =?us-ascii?Q?mNvJaCUZn8hSDEhGuEgZOyZCNUDkVAWWlgi/0MBGb6iwIEoHFP571s20b3KH?=
 =?us-ascii?Q?ESYPhvr6CRG9G1H1kiIIqZEsJWMQnj7VbQK8c0w1DlANdbVasvWweIZqoSMZ?=
 =?us-ascii?Q?9ptySamorg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 6162a2d3-40ce-40a5-7aa2-08df5d04de6e
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:46:00.5113
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9SJXdrUxTHFM19gx3dbfL80zsPgAPmRGrFdbWxt5BRPZOlmd8FmMIVuf+HzbKMRTfCxkRpSSq3vq6iPweRf4JZbWvipiWK/xGllPVcOtuIk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2368
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 12:46:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253299
Content-Type: text/plain; charset="utf-8"

Drop CVE-2025-40909.patch, included in the release.

Release information: [1]

perl 5.38.5:

Security

  [CVE-2025-40909] Perl threads have a working directory race condition
  where file operations may target unintended paths

  Perl thread cloning had a working directory race condition where file
  operations may target unintended paths. Perl 5.38 will no longer chdir
  to each handle.

Incompatible Changes

  There are no changes intentionally incompatible with 5.38.4.

Updated Modules and Pragmata

  Module::CoreList has been upgraded from version 5.20250413_38 to
  5.20250803_38.

[1] https://perldoc.perl.org/5.38.5/perldelta

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../perl/files/CVE-2025-40909.patch           | 412 ------------------
 .../perl/{perl_5.38.4.bb =3D> perl_5.38.5.bb}   |   3 +-
 2 files changed, 1 insertion(+), 414 deletions(-)
 delete mode 100644 meta/recipes-devtools/perl/files/CVE-2025-40909.patch
 rename meta/recipes-devtools/perl/{perl_5.38.4.bb =3D> perl_5.38.5.bb} (99=
%)

diff --git a/meta/recipes-devtools/perl/files/CVE-2025-40909.patch b/meta/r=
ecipes-devtools/perl/files/CVE-2025-40909.patch
deleted file mode 100644
index c9418a3574..0000000000
--- a/meta/recipes-devtools/perl/files/CVE-2025-40909.patch
+++ /dev/null
@@ -1,412 +0,0 @@
-From 918bfff86ca8d6d4e4ec5b30994451e0bd74aba9 Mon Sep 17 00:00:00 2001
-From: Leon Timmermans <fawaka@gmail.com>
-Date: Fri, 23 May 2025 15:40:41 +0200
-Subject: [PATCH] CVE-2025-40909: Clone dirhandles without fchdir
-
-This uses fdopendir and dup to dirhandles. This means it won't change
-working directory during thread cloning, which prevents race conditions
-that can happen if a third thread is active at the same time.
-
-CVE: CVE-2025-40909
-Upstream-Status: Backport [https://github.com/Perl/perl5/commit/918bfff86c=
a8d6d4e4ec5b30994451e0bd74aba9]
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- Configure                      |   6 ++
- Cross/config.sh-arm-linux      |   1 +
- Cross/config.sh-arm-linux-n770 |   1 +
- Porting/Glossary               |   5 ++
- Porting/config.sh              |   1 +
- config_h.SH                    |   6 ++
- configure.com                  |   1 +
- plan9/config_sh.sample         |   1 +
- sv.c                           |  91 +----------------------------
- t/op/threads-dirh.t            | 104 +--------------------------------
- win32/config.gc                |   1 +
- win32/config.vc                |   1 +
- 12 files changed, 28 insertions(+), 191 deletions(-)
-
-diff --git a/Configure b/Configure
-index 44c12ced4014..7a13249caa96 100755
---- a/Configure
-+++ b/Configure
-@@ -478,6 +478,7 @@ d_fd_set=3D''
- d_fds_bits=3D''
- d_fdclose=3D''
- d_fdim=3D''
-+d_fdopendir=3D''
- d_fegetround=3D''
- d_ffs=3D''
- d_ffsl=3D''
-@@ -13344,6 +13345,10 @@ esac
- set i_fcntl
- eval $setvar
-=20
-+: see if fdopendir exists
-+set fdopendir d_fdopendir
-+eval $inlibc
-+
- : see if fork exists
- set fork d_fork
- eval $inlibc
-@@ -25052,6 +25057,7 @@ d_flockproto=3D'$d_flockproto'
- d_fma=3D'$d_fma'
- d_fmax=3D'$d_fmax'
- d_fmin=3D'$d_fmin'
-+d_fdopendir=3D'$d_fdopendir'
- d_fork=3D'$d_fork'
- d_fp_class=3D'$d_fp_class'
- d_fp_classify=3D'$d_fp_classify'
-diff --git a/Cross/config.sh-arm-linux b/Cross/config.sh-arm-linux
-index bfa0b00d5f0f..9e056539198b 100644
---- a/Cross/config.sh-arm-linux
-+++ b/Cross/config.sh-arm-linux
-@@ -212,6 +212,7 @@ d_fd_macros=3D'define'
- d_fd_set=3D'define'
- d_fdclose=3D'undef'
- d_fdim=3D'undef'
-+d_fdopendir=3Dundef
- d_fds_bits=3D'undef'
- d_fegetround=3D'define'
- d_ffs=3D'undef'
-diff --git a/Cross/config.sh-arm-linux-n770 b/Cross/config.sh-arm-linux-n7=
70
-index 47ad5c37e3fd..365e4c4f9671 100644
---- a/Cross/config.sh-arm-linux-n770
-+++ b/Cross/config.sh-arm-linux-n770
-@@ -211,6 +211,7 @@ d_fd_macros=3D'define'
- d_fd_set=3D'define'
- d_fdclose=3D'undef'
- d_fdim=3D'undef'
-+d_fdopendir=3Dundef
- d_fds_bits=3D'undef'
- d_fegetround=3D'define'
- d_ffs=3D'undef'
-diff --git a/Porting/Glossary b/Porting/Glossary
-index bb505c653b0b..8b2965ca99c6 100644
---- a/Porting/Glossary
-+++ b/Porting/Glossary
-@@ -947,6 +947,11 @@ d_fmin (d_fmin.U):
- 	This variable conditionally defines the HAS_FMIN symbol, which
- 	indicates to the C program that the fmin() routine is available.
-=20
-+d_fdopendir (d_fdopendir.U):
-+	This variable conditionally defines the HAS_FORK symbol, which
-+	indicates that the fdopen routine is available to open a
-+	directory descriptor.
-+
- d_fork (d_fork.U):
- 	This variable conditionally defines the HAS_FORK symbol, which
- 	indicates to the C program that the fork() routine is available.
-diff --git a/Porting/config.sh b/Porting/config.sh
-index a921f7e1c79a..6231ea0f31ea 100644
---- a/Porting/config.sh
-+++ b/Porting/config.sh
-@@ -223,6 +223,7 @@ d_fd_macros=3D'define'
- d_fd_set=3D'define'
- d_fdclose=3D'undef'
- d_fdim=3D'define'
-+d_fdopendir=3D'define'
- d_fds_bits=3D'define'
- d_fegetround=3D'define'
- d_ffs=3D'define'
-diff --git a/config_h.SH b/config_h.SH
-index da0f2dbcd7b7..5a0f81cf2011 100755
---- a/config_h.SH
-+++ b/config_h.SH
-@@ -142,6 +142,12 @@ sed <<!GROK!THIS! >$CONFIG_H -e 's!^#undef\(.*/\)\*!/=
\*#define\1 \*!' -e 's!^#un
-  */
- #$d_fcntl HAS_FCNTL		/**/
-=20
-+/* HAS_FDOPENDIR:
-+ * This symbol, if defined, indicates that the fdopen routine is
-+ * available to open a directory descriptor.
-+ */
-+#$d_fdopendir HAS_FDOPENDIR		/**/
-+
- /* HAS_FGETPOS:
-  *	This symbol, if defined, indicates that the fgetpos routine is
-  *	available to get the file position indicator, similar to ftell().
-diff --git a/configure.com b/configure.com
-index 99527c180bfc..7c38711bb85d 100644
---- a/configure.com
-+++ b/configure.com
-@@ -6010,6 +6010,7 @@ $ WC "d_fd_set=3D'" + d_fd_set + "'"
- $ WC "d_fd_macros=3D'define'"
- $ WC "d_fdclose=3D'undef'"
- $ WC "d_fdim=3D'" + d_fdim + "'"
-+$ WC "d_fdopendir=3D'undef'"
- $ WC "d_fds_bits=3D'define'"
- $ WC "d_fegetround=3D'undef'"
- $ WC "d_ffs=3D'undef'"
-diff --git a/plan9/config_sh.sample b/plan9/config_sh.sample
-index 636acbdf6db3..246bad954424 100644
---- a/plan9/config_sh.sample
-+++ b/plan9/config_sh.sample
-@@ -212,6 +212,7 @@ d_fd_macros=3D'undef'
- d_fd_set=3D'undef'
- d_fdclose=3D'undef'
- d_fdim=3D'undef'
-+d_fdopendir=3Dundef
- d_fds_bits=3D'undef'
- d_fegetround=3D'undef'
- d_ffs=3D'undef'
-diff --git a/sv.c b/sv.c
-index ae6d09dea28a..8a005b2d165b 100644
---- a/sv.c
-+++ b/sv.c
-@@ -14096,15 +14096,6 @@ Perl_dirp_dup(pTHX_ DIR *const dp, CLONE_PARAMS *=
const param)
- {
-     DIR *ret;
-=20
--#if defined(HAS_FCHDIR) && defined(HAS_TELLDIR) && defined(HAS_SEEKDIR)
--    DIR *pwd;
--    const Direntry_t *dirent;
--    char smallbuf[256]; /* XXX MAXPATHLEN, surely? */
--    char *name =3D NULL;
--    STRLEN len =3D 0;
--    long pos;
--#endif
--
-     PERL_UNUSED_CONTEXT;
-     PERL_ARGS_ASSERT_DIRP_DUP;
-=20
-@@ -14116,89 +14107,13 @@ Perl_dirp_dup(pTHX_ DIR *const dp, CLONE_PARAMS =
*const param)
-     if (ret)
-         return ret;
-=20
--#if defined(HAS_FCHDIR) && defined(HAS_TELLDIR) && defined(HAS_SEEKDIR)
-+#ifdef HAS_FDOPENDIR
-=20
-     PERL_UNUSED_ARG(param);
-=20
--    /* create anew */
--
--    /* open the current directory (so we can switch back) */
--    if (!(pwd =3D PerlDir_open("."))) return (DIR *)NULL;
--
--    /* chdir to our dir handle and open the present working directory */
--    if (fchdir(my_dirfd(dp)) < 0 || !(ret =3D PerlDir_open("."))) {
--        PerlDir_close(pwd);
--        return (DIR *)NULL;
--    }
--    /* Now we should have two dir handles pointing to the same dir. */
--
--    /* Be nice to the calling code and chdir back to where we were. */
--    /* XXX If this fails, then what? */
--    PERL_UNUSED_RESULT(fchdir(my_dirfd(pwd)));
-+    ret =3D fdopendir(dup(my_dirfd(dp)));
-=20
--    /* We have no need of the pwd handle any more. */
--    PerlDir_close(pwd);
--
--#ifdef DIRNAMLEN
--# define d_namlen(d) (d)->d_namlen
--#else
--# define d_namlen(d) strlen((d)->d_name)
--#endif
--    /* Iterate once through dp, to get the file name at the current posi-
--       tion. Then step back. */
--    pos =3D PerlDir_tell(dp);
--    if ((dirent =3D PerlDir_read(dp))) {
--        len =3D d_namlen(dirent);
--        if (len > sizeof(dirent->d_name) && sizeof(dirent->d_name) > PTRS=
IZE) {
--            /* If the len is somehow magically longer than the
--             * maximum length of the directory entry, even though
--             * we could fit it in a buffer, we could not copy it
--             * from the dirent.  Bail out. */
--            PerlDir_close(ret);
--            return (DIR*)NULL;
--        }
--        if (len <=3D sizeof smallbuf) name =3D smallbuf;
--        else Newx(name, len, char);
--        Move(dirent->d_name, name, len, char);
--    }
--    PerlDir_seek(dp, pos);
--
--    /* Iterate through the new dir handle, till we find a file with the
--       right name. */
--    if (!dirent) /* just before the end */
--        for(;;) {
--            pos =3D PerlDir_tell(ret);
--            if (PerlDir_read(ret)) continue; /* not there yet */
--            PerlDir_seek(ret, pos); /* step back */
--            break;
--        }
--    else {
--        const long pos0 =3D PerlDir_tell(ret);
--        for(;;) {
--            pos =3D PerlDir_tell(ret);
--            if ((dirent =3D PerlDir_read(ret))) {
--                if (len =3D=3D (STRLEN)d_namlen(dirent)
--                    && memEQ(name, dirent->d_name, len)) {
--                    /* found it */
--                    PerlDir_seek(ret, pos); /* step back */
--                    break;
--                }
--                /* else we are not there yet; keep iterating */
--            }
--            else { /* This is not meant to happen. The best we can do is
--                      reset the iterator to the beginning. */
--                PerlDir_seek(ret, pos0);
--                break;
--            }
--        }
--    }
--#undef d_namlen
--
--    if (name && name !=3D smallbuf)
--        Safefree(name);
--#endif
--
--#ifdef WIN32
-+#elif defined(WIN32)
-     ret =3D win32_dirp_dup(dp, param);
- #endif
-=20
-diff --git a/t/op/threads-dirh.t b/t/op/threads-dirh.t
-index bb4bcfc14184..14c399ca19cd 100644
---- a/t/op/threads-dirh.t
-+++ b/t/op/threads-dirh.t
-@@ -13,16 +13,12 @@ BEGIN {
-      skip_all_if_miniperl("no dynamic loading on miniperl, no threads");
-      skip_all("runs out of memory on some EBCDIC") if $ENV{PERL_SKIP_BIG_=
MEM_TESTS};
-=20
--     plan(6);
-+     plan(1);
- }
-=20
- use strict;
- use warnings;
- use threads;
--use threads::shared;
--use File::Path;
--use File::Spec::Functions qw 'updir catdir';
--use Cwd 'getcwd';
-=20
- # Basic sanity check: make sure this does not crash
- fresh_perl_is <<'# this is no comment', 'ok', {}, 'crash when duping dirh=
';
-@@ -31,101 +27,3 @@ fresh_perl_is <<'# this is no comment', 'ok', {}, 'cra=
sh when duping dirh';
-    async{}->join for 1..2;
-    print "ok";
- # this is no comment
--
--my $dir;
--SKIP: {
-- skip "telldir or seekdir not defined on this platform", 5
--    if !$Config::Config{d_telldir} || !$Config::Config{d_seekdir};
-- my $skip =3D sub {
--   chdir($dir);
--   chdir updir;
--   skip $_[0], 5
-- };
--
-- if(!$Config::Config{d_fchdir} && $^O ne "MSWin32") {
--  $::TODO =3D 'dir handle cloning currently requires fchdir on non-Window=
s platforms';
-- }
--
-- my @w :shared; # warnings accumulator
-- local $SIG{__WARN__} =3D sub { push @w, $_[0] };
--
-- $dir =3D catdir getcwd(), "thrext$$" . int rand() * 100000;
--
-- rmtree($dir) if -d $dir;
-- mkdir($dir);
--
-- # Create a dir structure like this:
-- #   $dir
-- #     |
-- #     `- toberead
-- #            |
-- #            +---- thrit
-- #            |
-- #            +---- rile
-- #            |
-- #            `---- zor
--
-- chdir($dir);
-- mkdir 'toberead';
-- chdir 'toberead';
-- {open my $fh, ">thrit" or &$skip("Cannot create file thrit")}
-- {open my $fh, ">rile" or &$skip("Cannot create file rile")}
-- {open my $fh, ">zor" or &$skip("Cannot create file zor")}
-- chdir updir;
--
-- # Then test that dir iterators are cloned correctly.
--
-- opendir my $toberead, 'toberead';
-- my $start_pos =3D telldir $toberead;
-- my @first_2 =3D (scalar readdir $toberead, scalar readdir $toberead);
-- my @from_thread =3D @{; async { [readdir $toberead ] } ->join };
-- my @from_main =3D readdir $toberead;
-- is join('-', sort @from_thread), join('-', sort @from_main),
--     'dir iterator is copied from one thread to another';
-- like
--   join('-', "", sort(@first_2, @from_thread), ""),
--   qr/(?<!-rile)-rile-thrit-zor-(?!zor-)/i,
--  'cloned iterator iterates exactly once over everything not already seen=
';
--
-- seekdir $toberead, $start_pos;
-- readdir $toberead for 1 .. @first_2+@from_thread;
-- {
--  local $::TODO; # This always passes when dir handles are not cloned.
--  is
--    async { readdir $toberead // 'undef' } ->join, 'undef',
--   'cloned dir iterator that points to the end of the directory'
--  ;
-- }
--
-- # Make sure the cloning code can handle file names longer than 255 chars
-- SKIP: {
--  chdir 'toberead';
--  open my $fh,
--    ">floccipaucinihilopilification-"
--   . "pneumonoultramicroscopicsilicovolcanoconiosis-"
--   . "lopadotemachoselachogaleokranioleipsanodrimypotrimmatosilphiokarabo=
"
--   . "melitokatakechymenokichlepikossyphophattoperisteralektryonoptokepha=
l"
--   . "liokinklopeleiolagoiosiraiobaphetraganopterygon"
--    or
--     chdir updir,
--     skip("OS does not support long file names (and I mean *long*)", 1);
--  chdir updir;
--  opendir my $dirh, "toberead";
--  my $test_name
--    =3D "dir iterators can be cloned when the next fn > 255 chars";
--  while() {
--   my $pos =3D telldir $dirh;
--   my $fn =3D readdir($dirh);
--   if(!defined $fn) { fail($test_name); last SKIP; }
--   if($fn =3D~ 'lagoio') {=20
--    seekdir $dirh, $pos;
--    last;
--   }
--  }
--  is length async { scalar readdir $dirh } ->join, 258, $test_name;
-- }
--
-- is scalar @w, 0, 'no warnings during all that' or diag @w;
-- chdir updir;
--}
--rmtree($dir);
-diff --git a/win32/config.gc b/win32/config.gc
-index f8776188c09c..34aa8de6ed75 100644
---- a/win32/config.gc
-+++ b/win32/config.gc
-@@ -199,6 +199,7 @@ d_fd_macros=3D'define'
- d_fd_set=3D'define'
- d_fdclose=3D'undef'
- d_fdim=3D'undef'
-+d_fdopendir=3D'undef'
- d_fds_bits=3D'define'
- d_fegetround=3D'undef'
- d_ffs=3D'undef'
-diff --git a/win32/config.vc b/win32/config.vc
-index 619979e22b53..536085fe94e0 100644
---- a/win32/config.vc
-+++ b/win32/config.vc
-@@ -199,6 +199,7 @@ d_fd_macros=3D'define'
- d_fd_set=3D'define'
- d_fdclose=3D'undef'
- d_fdim=3D'undef'
-+d_fdopendir=3D'undef'
- d_fds_bits=3D'define'
- d_fegetround=3D'undef'
- d_ffs=3D'undef'
diff --git a/meta/recipes-devtools/perl/perl_5.38.4.bb b/meta/recipes-devto=
ols/perl/perl_5.38.5.bb
similarity index 99%
rename from meta/recipes-devtools/perl/perl_5.38.4.bb
rename to meta/recipes-devtools/perl/perl_5.38.5.bb
index 8ce5d3f5d0..55aa456ae9 100644
--- a/meta/recipes-devtools/perl/perl_5.38.4.bb
+++ b/meta/recipes-devtools/perl/perl_5.38.5.bb
@@ -23,7 +23,6 @@ SRC_URI =3D "https://www.cpan.org/src/5.0/perl-${PV}.tar.=
gz;name=3Dperl \
            file://CVE-2026-13221.patch \
            file://CVE-2026-57432-01.patch \
            file://CVE-2026-57432-02.patch \
-           file://CVE-2025-40909.patch \
            file://CVE-2026-19487.patch \
            "
 SRC_URI:append:class-native =3D " \
@@ -33,7 +32,7 @@ SRC_URI:append:class-target =3D " \
            file://encodefix.patch \
 "
=20
-SRC_URI[perl.sha256sum] =3D "fb888accf8b50b5180e91166e5153608be294c57c1987=
8e95f7659c1f1f12758"
+SRC_URI[perl.sha256sum] =3D "b7667d3ff309068852af7853910aaccec26c839d71740=
2121b664ac705e07bfe"
=20
 B =3D "${WORKDIR}/perl-${PV}-build"
=20
