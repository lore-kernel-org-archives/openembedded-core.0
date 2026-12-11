Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.38])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9127.1796985569095974643
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:39:29 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=rGlKBfkn;
 spf=pass (domain: est.tech, ip: 52.101.70.38, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Apo8vi4Z4nbMmaTJTgN+BMTRE3Ni/eoTbIy6qhXdhkg+Wr/DPcp4rXd8lKDe5/L4iHZjeI6tG+FswyPvm/HFrbGIoMR8eUprm55RTgyZdj0o0RJv4stk3L/e80zUtjXy7CYcncCLLgCdlmAwt5JXPf1L15j0aDU7iA9Ir8loHUFc1E2UGwIx4nI7yp31PeXwLeGrlf+z0AksVDQP5L8N6YJ1JsxWrJU3TSD4En4SnL2xM99kx1Lt6CRDWH56LGeVacaaZRREAvaB8CLmf03CXkgykcsC3DtSvRW6u/780DSNIOQfn9ZTGXcBjKtyUKQN27A/540rcb5amowcNo21PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iygYZlJ6dlwW2CbZWxqQb4a5rhDQiQcxtqxa/3Vhm7w=;
 b=pfEv+NN1oPvF1kVSGHz5lljhDjXl2GddzbB1QX9B9f6Elej4sFQi4nfwn1xQBLryhOtCk7W8U+OzY6vsQ3Q5hzJrpgV/RN7EG6rIMDCwS/oQMHbSKEOWEb3gG89LtzUBbPV5QHTd03a2j19gzJn0fLMKRVxdcBHWPMBY/AbalrVIcN2KfauPwn4ylw83FaAIzMzji+EtXc+gMv782iF4O2xBmcMJ+HNPBrqQIPKnI6Vau0XDfns4v9te1Ma6VatcLc0WeApKk67c3qAI3e3SRdS5QfRGFR/Ffcc9gAjbShIh4bUfi1dCKmbt6i8SwtiHquWBCsYYQzOjoNLw3bgkTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iygYZlJ6dlwW2CbZWxqQb4a5rhDQiQcxtqxa/3Vhm7w=;
 b=rGlKBfknVz8/Ti0Z0Xr2l+WiLejPkY5DAQWyc3V194pRR/vNW8pEo6fcbEM70t6Mw9pL+L5PNLPed/8oTNk06v1DRKNCFRAhCsaZD0L0OIU8GpqQkkHVf356oBWol9ZIHnWW2pKNwpnt0QEpKWGQ+sJE9kiyF7pMyNdzjty9lkgrNFNZSJqu9pTCN3qQiv/6cRX+G6ynaUSEbFGLn0KUQ0X58DPQSoOq0CqOM76/DM0s2eIYTsAzkEe3MwlAuNg1Zrj3bJA+n91CALiWZ6U8CPcv+ZYA6+gUqamh95nG7PUNZ+15ZLGmKQK/oVmz7Ot0xdtuM4FRMb2s8E2q/oHsVA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2096.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 10:39:25 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 10:39:25 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/3] gpgme: drop use-closefrom-on-linux-and-glibc-2.34.patch
Date: Fri, 11 Dec 2026 11:39:19 +0100
Message-ID: <20261211103921.70288-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261211103921.70288-1-jaipaul.cheernam@est.tech>
References: <20261211103921.70288-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0029.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ae::9) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2096:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5aef35be-8fd2-4922-8794-f7f52f4cb66b
request-id: 8aec24bc-bbe4-40b8-c4e8-08df57730655
X-MS-Office365-Filtering-Correlation-Id: 8aec24bc-bbe4-40b8-c4e8-08df57730655
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|261026140227099003|10067099003|261021123027099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: GVZm4GBNL+FimtulC982Z+dWja2NxrcijB2ShZOYmhA/3BFq33yMWFEeSdgYsOlkrckS4g+eY7HeKVwEFI/bBgyF0w6bWSXYkRPtb83p5Mn6fU2xj9t1cU9FAeuUFGBMlKV+ubIXKLGGlbQEwDFQcBVaAXlWfnMFf2wJgnED2qgdlkmPqH21dhMDzZM/5vJ8ud/Xbna1M7V7Z+KxfaLkY/IalKuxoJMNgb8pYvPwstZu8lgKYjkmhEcQTWgrC/pUX9G/nnDgVH8MaeDMRfkVCCCAZpKFm0Wg7WXJ9NUIlQbVArcdvddkFXdSqbWl7yGRvXNqdDxE9x8hv4lALBWs4tSOJesj+HkAv7ZNjeplIFDx4gefjMvB1gOdQcT5+OfEd3OzQqc51GOli8w8ho+C6q5rKOgkqRmoPTrNr1PXUg2nIbw6fBKV/V1HOHjUxz9q80ff6MVY3bIHg8Rnajai7QcrXyDMgBwcMUPfyObrysq/n1NmNAHeZVrfYFp+gGlJQqibRGtc/ErACjWUdeXZNdorZ7lgo0kXWZRS1g7PyE5D3u2ymfNWdz9q0UbzwoNs4TA9vAKKoWVVZgZ+qsLnp5S9nkOyFk0dSyASlDzZmMfvcfQPiHqSNRhtRtPIcUJvVEy0DeEzfJaqn65ttr01v3klmqKq8T8+FGdNjegZDzw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(261026140227099003)(10067099003)(261021123027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JZnWnBpq4adcm6BDc3NcbxWL4ouknxzkIg8bey7K5+jC6poaa5Vhijd4jd8Z?=
 =?us-ascii?Q?DBwEpvaidYYJS7yP/GbZ9rSQu1k/sgLM0Pe2/wFoxj5mbg87FUwcI3c6qhZV?=
 =?us-ascii?Q?tprusho872OjOO4/ZyVprvaw3wiNCmeFbqVf3mlcZ2eFfN/BRRKST1KeYqQG?=
 =?us-ascii?Q?p9va1Bb3Bqaz4tc4NgRYKnMn2rvRTJqpwt4NE3BY4jschXQkOYhM58SlzqJX?=
 =?us-ascii?Q?BNgDh+NO9SAI5HwZCCusZKbaXGFnTuCk0g+VLm4QhlWrjnrlul9E7S5bWHmW?=
 =?us-ascii?Q?px7ZKRicYDkgSyfzKFayu6sgxz3lI14ggOsK0NOf0G9fo5cZwlXSE8KZ4Tb5?=
 =?us-ascii?Q?ZOio/eSqZoXrbPO/A84I4JjqzwHvx4EdIIPFD4+SGl15W94AWsnvBnUTz2nO?=
 =?us-ascii?Q?U+LiBjDPkUsz17JmbWNkaHHeyCPFY68jYymq7A5KtaHer/Yv486f+CI9igVF?=
 =?us-ascii?Q?En6CnST8Y/KypR/fgrrOnHxMROe8J7iTLTUJISzavpVEjaGZBRgJGRYevFN6?=
 =?us-ascii?Q?JpnJUUVOALnYTq+9r3c+ET79Tho74VJV1gHQ5UP9oATpdr3QZ4eOL5sPpsrC?=
 =?us-ascii?Q?lezELBlcG+SBuQfMySJWW8Sua+Z05Lve9uHu3xZSF9jDbYoBGu4Qmsfvdbos?=
 =?us-ascii?Q?i+fYybz4lXyi6HRBzqBQTGS9XVFonOCKzkhh1xOft4T42i5oSZUEO+zaw5XL?=
 =?us-ascii?Q?zPmvW7hhIvNDsYSHNVyEDtVelRBGL8fLDQMEh1m2l8o0mDTXnhcq2MScxPKo?=
 =?us-ascii?Q?IuaUZy3JOC2BEiLu848wRG4pLccVSyNAiGAy93kyFeb5BtDIv60Z15LI7yIY?=
 =?us-ascii?Q?ftQcMLxbmbBdPgxk6xR077ga6T72F/V5xMSGKupc9nv3I3ucB1fLsCY+3PoH?=
 =?us-ascii?Q?1X5/fC0WBA1nrTsPXq0bHeVUM0Fl32U+UTFrNO+hkxUftWudCNult0Hrv9f+?=
 =?us-ascii?Q?qqm9eZsL5g9d2SeK0x/zBXXJ5fupfO4aFcowzRtmLLtTcykaer8tlLx0NKo7?=
 =?us-ascii?Q?Rrwzz/V3b467HDIn86sPPd4TbJk/MP9aCCmDlhsZMywEndoGS9qjxFopRUXw?=
 =?us-ascii?Q?Hbg/KwT//vtmQvU0Q3jqeBiAruSnv/aOqyG59NRA/9eeU96/3aQ15p+xON/q?=
 =?us-ascii?Q?ZrsU3l8fj+sv/LTNQtYujjCzVqLqQndcc+abhhBVzPmhXjHgEVH/lLmD1uJC?=
 =?us-ascii?Q?uArUSBFKI3JFepDCkYpBkyDTMGaD8k2PlwNfL3Q3K6Cwhm47Bn3pFxFzwXPJ?=
 =?us-ascii?Q?ZeMFqxrA884TCNfc8OLpifEI1MToTn74JQZ9Sg23MXocKvLTNgWoykMA5e3H?=
 =?us-ascii?Q?0grgvDfhmbdZeHu1kiZIJjDBw/2mSube6zJcvw0ONo7qOmHdTXwhJ0U+NJuY?=
 =?us-ascii?Q?AUPtK01T7X8qaVr+A5BZ4V2sLg4uSmsKXnqoIKiGP93D9wNC9fttlLGMTW8C?=
 =?us-ascii?Q?s4qiqFBR5cnRo17u0cy+l0dD4RmLxOK2sIVYpxeUqkoG8VmO/tmVxk95lzfX?=
 =?us-ascii?Q?e/TcA5/lTs3EoxC+IhampRcAKhlbJqZIM6NS2lzYkNgWkZCYhCUG4kpgsPKj?=
 =?us-ascii?Q?gfLAkdmF27WTzbUGbq5Y86amGWT8owncvdeqAuiPETFLL6a7YFygat8ekI0k?=
 =?us-ascii?Q?Y/SL6LLzJ+ZrrZPgMByhViTa5KoIozQkwutaHcFTOCXmDfMfQmLaeVpgFc7R?=
 =?us-ascii?Q?39AxOLYcq7gNrvcYRH+LLUYH4cNOPbpdlIsJh+MyYIsQaQWtu494FMwBvTH4?=
 =?us-ascii?Q?i1gbacnQCw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 8aec24bc-bbe4-40b8-c4e8-08df57730655
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:39:25.0556
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VhY3VQwldp1mXwwf8pa4JTMaiZ78pQjdbSviBzGbq64pGFc4s1X65119Pw6v6OybvQlvL6pJuoqI/qMFEMI57ohhSXVPlN6fN0LW5faSulM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2096
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:39:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252612
Content-Type: text/plain; charset="utf-8"

patch was added for 1.16.0, but upstream added glibc closefrom()
support in 1.17.0 [1]. Since then it only adds a __GNUC_PREREQ(2, 34)
, which checks the gcc version and is always true.

[1] https://github.com/gpg/gpgme/commit/4b64774b6d13ffa4f59dddf947a97d61bcf=
a2f2e

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...se-closefrom-on-linux-and-glibc-2.34.patch | 27 -------------------
 meta/recipes-support/gpgme/gpgme_2.3.1.bb     |  1 -
 2 files changed, 28 deletions(-)
 delete mode 100644 meta/recipes-support/gpgme/gpgme/0001-use-closefrom-on-=
linux-and-glibc-2.34.patch

diff --git a/meta/recipes-support/gpgme/gpgme/0001-use-closefrom-on-linux-a=
nd-glibc-2.34.patch b/meta/recipes-support/gpgme/gpgme/0001-use-closefrom-o=
n-linux-and-glibc-2.34.patch
deleted file mode 100644
index 868596fb83e..00000000000
--- a/meta/recipes-support/gpgme/gpgme/0001-use-closefrom-on-linux-and-glib=
c-2.34.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 30c085ee02dfb819c07f0b6ec06730b7fa0c8ff4 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Thu, 15 Jul 2021 12:33:13 -0700
-Subject: [PATCH] use closefrom() on linux and glibc 2.34+
-
-Upstream-Status: Pending
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
-
-Rebase to 1.17.0
-Signed-off-by: Wang Mingyu <wangmy@fujitsu.com>
----
- src/posix-io.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/posix-io.c b/src/posix-io.c
-index f8196f9..4dee776 100644
---- a/src/posix-io.c
-+++ b/src/posix-io.c
-@@ -599,7 +599,7 @@ _gpgme_io_spawn (const char *path, char *const argv[],=
 unsigned int flags,
-               if (fd_list[i].fd > fd)
-                 fd =3D fd_list[i].fd;
-             fd++;
--#if defined(__sun) || defined(__FreeBSD__) || defined(__GLIBC__)
-+#if defined(__sun) || defined(__FreeBSD__) || (defined(__GLIBC__) && __GN=
UC_PREREQ(2, 34))
-             closefrom (fd);
-             max_fds =3D fd;
- #else /*!__sun */
diff --git a/meta/recipes-support/gpgme/gpgme_2.3.1.bb b/meta/recipes-suppo=
rt/gpgme/gpgme_2.3.1.bb
index 739313073fc..dbb27d0bf51 100644
--- a/meta/recipes-support/gpgme/gpgme_2.3.1.bb
+++ b/meta/recipes-support/gpgme/gpgme_2.3.1.bb
@@ -19,7 +19,6 @@ SRC_URI =3D "${GNUPG_MIRROR}/gpgme/${BP}.tar.bz2 \
            file://0001-Revert-build-Make-gpgme.m4-use-gpgrt-config-with-.p=
c.patch \
            file://0001-pkgconfig.patch \
            file://0005-gpgme-config-skip-all-lib-or-usr-lib-directories-in=
-.patch \
-           file://0001-use-closefrom-on-linux-and-glibc-2.34.patch \
            file://0001-posix-io.c-Use-off_t-instead-of-off64_t.patch \
            file://0001-autogen.sh-remove-unknown-in-version.patch \
            "
