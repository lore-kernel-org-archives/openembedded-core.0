Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.69])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6610.1796809672071295533
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:47:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=DqLD7oA/;
 spf=pass (domain: est.tech, ip: 52.101.84.69, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AfowBMUvQAmFQRhu1lqrSqcGlDq5OBHSOiwak4ZECt2GM8ic5gWOsVA81BUH/hyucUFo8p3DXq/bQ5jRmtah6HAFUeJ5yQnj6h3PW9//plfMIt6htOPLveCnolL5phWNaDfsT8Z85OfCiS/Weu9TgG76hXoPu+yDWuS09CHgKhCfVrnYaYKNrf0ZzAfnyCsogMxPp8IqaaxkglfxNUwmg/48vAeMXLKSexYW9c8Wqvu1TlWf7U5b8epZ/UZjCWZ5BQJpY8ktNpAWpytRQsmbC6gmQ71MeCjwANy8x3pEHt7uHlAyHlA39Vg2qfCPAiEk43lRoN9VplXt2wrAeRyV8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HmVeq26ohFDYLjbquGAbtN96A8D9S3YMy0YNQvltxx8=;
 b=tNKoNol9kRrkTB//C3p8qCGOO+KNOt6FAlav+27cBo5TVr8ABRpwkHXM1z0JwmvaXh4cM/JjUxGwf7x7WNQpSViYU+40QKVktVLzKIrFRN5cltVYXVN4ewAbnF4zzGHt6MMkWUisN8BjLP87u/OFxaH70SVPHLE35oTLIjCGfCzdWIsDjVM1XKtalr7n/ZlRuhxbcrsnaBda0LFKVxH29utbyP4Vt5sMK7e1r1Q0EyPx7GPBoPhPGiNZlEOOYK9mAX+NaujubXxE6k5ram6OmUED1QCCjD4X0glzxM1dDtjFabLEskTqk2cRklwI/va363ylPlCeeZYhiXtkSXesWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HmVeq26ohFDYLjbquGAbtN96A8D9S3YMy0YNQvltxx8=;
 b=DqLD7oA/0NgRLC+1g3ySVLbrW8upfmC9eA1n4AjZR06j9cBHUWY+ytbbcjW3EgrcXre8Nowp75x6/JjsdFTUYXYIDXsHth13PRlQKNv+Za+rqc1STz0QYNlIoEHMh96HZW87tqAD7EuRQNyOKZnHESk5vzhne00IkfQfHDcHWIRKd3iENndkQENIb5aDNokplI6i/u0kieH6GXSFlyKgmlKsj9k4+DWT26uh8mWQ+Sl9a00X/v2kCfqBkpZr/5hAtkqzeUc1bDU45FNkzFFrL08bgzNUWhHW8Az949kS192f3QMqrFo8rVZYYIcqPeRpFP+BjQEhTiBJn4EV2BV4zw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB2725.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 09:47:48 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:47:46 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 3/5] elfutils: use ptest-skip-executable for run-stackprof-system.sh
Date: Wed,  9 Dec 2026 10:47:38 +0100
Message-ID: <20261209094740.36789-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
References: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB8P191CA0015.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:130::25) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB2725:EE_
X-MS-PublicTrafficType: Email
client-request-id: e3533c25-036a-448c-865e-f4b7be9a4d18
request-id: d88f0367-6772-44ff-d710-08df55d97a98
X-MS-Office365-Filtering-Correlation-Id: d88f0367-6772-44ff-d710-08df55d97a98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|56012099006|6133799003|261009223027099003|22082099003|18002099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|10067099003|261021123027099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: EXjBsRVn7DERRSbInpfatldEOLDzwJoUY94BRL6B1bjbyDUp+aEakGGIwHL79oN805a5iT/TzWq4aAtQZbzgpOCByGfa5EhGjrsS4yK6Mu4uLb0uB68osYk4rNEkrCC6jn3T69VYX/piKkmWhgv8HRSLO5Et9m1S1zzOSG+8FxfCKvpu8C24XWJA8pIDjBMRJb19wiEyH1gm151OAUaJrrND4Qfs8vI8uTAVTD7eLs7t73DijhjtnuCvMqbxemtI0Xh+o31pestpJuUBgV8rxuhUg5mb8Vl61SOe39UyLux76GtMI3O4tGRRStxbZNVqyUI8tZZEJUJceerd5laV9rnBTJG/tYYd3l/ZmQ+k7p2kYDFm0GDhC+KSfFlUMK1hAxMXNZVu1rpBFw94uZr6GPxBvgpGQ8rKrxGBTA8PB5d+vwi/h3RzA/J8eg2NGSwyr1qkeY1TEtKeEm1cQ/HOUG8DHr3E7jhi8pegTpN/ZVssNg0oZR2EGRA6ZeDqv/uhvX19EvQ6yzo3BbIcvE10trqrD3nuU/N+SyL9f36c5xqCbLgPkz24XsROeRDz6kve2ORa9+QSuH/XOjwIV2l1fY5VK1K1XQHXaLaJlKT77N2PpO+4ORs4BnmdNcRTvHIMBJ67HI+TMQHjWu9VtVN3JLuQqnSd+JXBVsCv2blb/0s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(10067099003)(261021123027099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?H/oLl04FSXGIBEiCEJXAeiq6hhlXEKGfj3YhnIboAM/nDP7x23zXnUrEGn2+?=
 =?us-ascii?Q?ehcKN710KDEVmeR+CahzS9hnOWha/9cCyHUij/5ijpbXSZWwwCZVnxXiDeZG?=
 =?us-ascii?Q?joc15gysTEwbW0gZKBmAklx20kpRZUx3zBKuKN02lpYqTwD38vnEpSR/CRR1?=
 =?us-ascii?Q?8IvSgKl7HizCp93/5/omNMoz+/QurulllN7KNTrBnkRYOAp9U/nUXarpCyT1?=
 =?us-ascii?Q?yo7nQsVGxedcJrXYx2BU8gaCsxowDywkc1gjcpulVpskfvBmIZgIoaHW9NXS?=
 =?us-ascii?Q?mY5cJsWjEohoxBK7a5NbvMVAdxSqe+dEoQRmc5TWn8DbCBLmJaiUBt/vDlyl?=
 =?us-ascii?Q?hAsgiiLixLsmgmpMRGxUZbeOC3qmO2Kxj+Q2bylGecCsXi6B2pOnOFrzve+w?=
 =?us-ascii?Q?t61h0MiC3hNfGxQHrAC9JBOYc+tHz/bG/QEofZKooe4G7UJoViF8019Diyjk?=
 =?us-ascii?Q?hN6dMyZNOgeu8MmgFpviEksI+a9toYSP33dr0V5zZJnTm+7puKfg2li9Yx+2?=
 =?us-ascii?Q?cjWxceDKPDVr9BFDLKY7A+ZWvzdJZkegrvOwM4IoUHDp1IlzMKxqTLoxuVUd?=
 =?us-ascii?Q?8dCMEqqwVyVuGCkmkzadJ+irFV1I49I/aS09iLoCxOYIgUPJq+3dwro70zod?=
 =?us-ascii?Q?KAjVQMyCpgdGi0vud+Z+d0gW4gMe89f9CUaAYcylmRHT8XOLCXS1c/2Pchai?=
 =?us-ascii?Q?HZLjJ1JsHDWkl3yiwGg/0d9mqZK0FhbIHgK6HQZP88GbLCKXpCWa1/W7clnS?=
 =?us-ascii?Q?rE7ZzHLum+DBjopr3mwGS5kNG2B6XumL2CbJUiSPxXm5OB6kKkiKgJhvAPOk?=
 =?us-ascii?Q?SIdop9ydToeXa1lDZEvTHwQ6HDOYbz3MMQ5OEPrgSSabaNbZlA2r5s+q/41R?=
 =?us-ascii?Q?n+xENhs4egctXfS20O4P2zplmpWx2JThBOOr66FJxZcfv69aHQ4UxkpQxr8V?=
 =?us-ascii?Q?131bz0UBOqlmIayAsagU/IFXm4tT73/2OKVNGD7C3NWjjdVWMeEb6B9Ml87Q?=
 =?us-ascii?Q?gDEqiwvJ4IK7jKU/H7HsxcV17Xr45Cp6SWheMNkbEZr5ijtsxNKWO+mO5Oaq?=
 =?us-ascii?Q?bqLN5SZhsQZI+DIwUziI/wqkNSB7UlvcZbNKCieBYLvyyt4r9nGUettBAytq?=
 =?us-ascii?Q?qeNUF1nJ2Ew17FbQf8SUFI8OLtRF8Ho1WEiPawQwKXcSu+qF64UV/MlqrC9Z?=
 =?us-ascii?Q?5+axCtlUa5k+7FXFFEnQJb2vqtCW6n7mkE4M6WDEKAGyM5sM3VUjpbv4aSHP?=
 =?us-ascii?Q?7+C5YJweIg7nzD3ZLcTdJXcnmPgT/BR7CPOumQxYJnExMzsOK2VTBP1zAVla?=
 =?us-ascii?Q?zOxnbcLYOkEULy300ZwmlJic5ljhdYWxhWrNwrZXJbDWe4lGtTjRbAwRv1JI?=
 =?us-ascii?Q?p9KsGpXdGFkTSZ9oUVduB5/vZe0NXyFXSXdA7ovhA701ddcD3LjXGciT6MK3?=
 =?us-ascii?Q?y8dFWuBcslAIK2Ir1tlmze3Z2bshVMgB8dka246ZWdxv5jTldEN5S5C7VodE?=
 =?us-ascii?Q?Q4q4muZpHnpdDKEhbDWOk1cQJHeao9cWXsMpUt/0xryAA9HwvJ/642jUcB+i?=
 =?us-ascii?Q?ReTaoGg4zVeLDdWDQv4WlWobcTFm8ALI1kOpVBTOBqzJzFa+BB1T+nNEpGhZ?=
 =?us-ascii?Q?OGjlymDvS74jJ32m/xWi22KLI/5n2KZbgxZ7Q8OraQ8GCya6ZD2PhEBsZhra?=
 =?us-ascii?Q?IxP/BMStZhjHiu9FwyEs+vqRl0ijnc+wLUrMwmR6OK50biL7DP4M2k4F4iXJ?=
 =?us-ascii?Q?BIFXoIflIA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d88f0367-6772-44ff-d710-08df55d97a98
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:47:46.4894
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bkgy4EEuADpcrPArHdFUKGGQKjcGxbGO5LMCWz9rXQlwStOCjL0ODOfPk0De0ZBbdoOW4hWoLH1xXBu0wD/y+oqcS0MronXfZ8yZ4TINqjs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB2725
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:47:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252357
Content-Type: text/plain; charset="utf-8"

ptest-summary (qemux86-64):
  PASSED: 262, SKIPPED: 46, FAILED: 0
  SKIPPED: run-stackprof-system.sh
  run-stackprof-system.sh: skipped by PTEST_SKIP_EXECUTABLE: Unreliable und=
er qemu (PR34544)

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-devtools/elfutils/elfutils_0.197.bb | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipe=
s-devtools/elfutils/elfutils_0.197.bb
index e5e62c3991..5a765b6432 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -24,7 +24,7 @@ SRC_URI:append:libc-musl =3D " \
            "
 SRC_URI[sha256sum] =3D "1fdf525f22dcf796d99a99ba3ea00a1f7b1ae5421bc62e8443=
a708920b99b904"
=20
-inherit autotools gettext ptest pkgconfig
+inherit autotools gettext ptest ptest-skip-executable pkgconfig
=20
 EXTRA_OECONF =3D "--program-prefix=3Deu-"
=20
@@ -67,8 +67,8 @@ PTEST_XFAILS:append:libc-musl =3D " run-large-elf-file.sh=
 run-backtrace-native.sh
 PTEST_XFAILS:append:libc-musl =3D "${@bb.utils.contains('DISTRO_FEATURES',=
 'ld-is-lld', ' run-deleted.sh', '', d)}"
 PTEST_XFAILS:append:libc-musl:aarch64 =3D " run-deleted.sh"
=20
-ELFUTILS_PTEST_SKIP ?=3D ""
-ELFUTILS_PTEST_SKIP:append:qemuall =3D " run-stackprof-system.sh"
+PTEST_SKIP_EXECUTABLE_BASEDIR =3D "${PTEST_PATH}/tests"
+PTEST_SKIP_EXECUTABLE[run-stackprof-system.sh] =3D "${@ptest_skip_executab=
le_if('qemuall', 'Unreliable under qemu (PR34544)', d)}"
=20
 do_install_ptest() {
 	# copy the files which needed by the cases
@@ -111,13 +111,6 @@ do_install_ptest() {
 	sed -i -e 's|@XFAIL_TESTS@|${PTEST_XFAILS}|' ${D}${PTEST_PATH}/run-ptest
 }
=20
-do_install_ptest:append() {
-	for t in ${ELFUTILS_PTEST_SKIP}; do
-		sed -i -e '\|stackprof-subr.sh|a echo "unreliable under qemu, skipping (=
PR34544)"; exit 77' \
-			${D}${PTEST_PATH}/tests/$t
-	done
-}
-
 EXTRA_OEMAKE:class-native =3D ""
 EXTRA_OEMAKE:class-nativesdk =3D ""
=20
