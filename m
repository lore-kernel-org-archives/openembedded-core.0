Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74261.1797252637853361107
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:38 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ULKwH9LE;
 spf=pass (domain: est.tech, ip: 52.101.69.42, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iPGTSHQ9B34Kg16cOZXB/R8lkdtSnmJSL/fhr9Pt9PlaRdIq86ngJYIItpZMqKnyfjSR4AylctCcTRz9PVGR2W58SuF97MBwEaYU9/uTnyHZIeVvrwC0mgru9k5W9ArcPfAvjLOeNLJ/1OGN1R5HHsUTo5/URvSI+8azMnVNJ/caUOmEyzYx8LJ4JnctzlqgjTrQy0WlBo4oQCFnL61qu4aLdy+X4pudPUc1mFojJ60kyBB9ZjQeVlZwmH0VCteRoqO+3gym2cKCtge6BT61X6RBXua3fj6FALJRTjo2Tov3P7OjMKhlEpwiO4BmMAMRLOY6fDBcnN7SzD/hshmT+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JycW1D9QYAn1QZoil5+PTwM7YlZrO7r9TnWR2ekpNg4=;
 b=c++qx+awpt0Oeo/CGk0VbyG6OMq5Z/2TI7gWFoqfgsA0dAZivJUiwlwGFmqEbTViNAca4tAzHHUkEaRTDkebNaGghSgZFvAvDvqm3ttg9hDx9mmUnf/bEyzvvI7oc0EThmlt9rzgD+B0P8LApEpMGKWkvk218UG3T23ZVspLsSoJclPuc56Ldtjz0NFlwgKOmQcxQktelzUcDGqt3N05KYwOvQoUwoNNHaE9+ADJry0hAF23QRumoJIKd3OvFQxx36EWbb67yzwBEE/3ryO0TB1TWg6oN/eGQWqyN2FaHKb0uQJj3KCc9sk7p3gQGpZ4MP/KqZ7XiyiKM2lWjb/xaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JycW1D9QYAn1QZoil5+PTwM7YlZrO7r9TnWR2ekpNg4=;
 b=ULKwH9LEpv01mBASKdiwEKWPOhprSECjVg1dXVK3ssqYhpCYsLbQp9aCfVTje1mxr58SN0GDMT7qWSNzECiuTirB9GUVeARr0aMZRZLIxtZ2qrK62WWpHh5BTbQc9iaMI5mLuIRV/wb00YtbOVhY6wyhIEwu8n1Hg2CDbgLsBaF191vG8UzJxtFeQIZtk1nU6l03m8aGr4DY62YLerWZafiZlV5xSGgFLWqPB+ySLEp9c/UlYL86MCIlqPJIIcFS4+UKJveNZM5WAqxLsmcVAP9zNamiduL2ZbF6KMEiwtAsZo2wnkPGu1s/3qtfa8DzxCLEMskYJHeVIw9jeJRmhQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM0P189MB0628.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:49:31 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:49:31 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 03/29] icu: drop 0001-icu-Added-armeb-support.patch
Date: Mon, 14 Dec 2026 13:48:53 +0100
Message-ID: <20261214124919.96271-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0652.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:296::13) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM0P189MB0628:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2a4aef4b-0723-4aa8-a0a8-fdbb73768ee2
request-id: e3141bce-2595-4639-3633-08df59e0b267
X-MS-Office365-Filtering-Correlation-Id: e3141bce-2595-4639-3633-08df59e0b267
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009220027099003|261009223327099003|261009221727099003|261009223027099003|261009221227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: izfZD+t4ZJd6uvxm2faTz26UTNPGDDsb5VrxENGadMzad+DIYl6RGh1zz0b573n6R3rdnz18nrHHuZIWx24oPduPB3lo7E7ebLA7vm9Q1WSld9N+L/m/538HyY5A4KV+wFIFPBfG6f+qMP8oocJQvy857NQDF8M/FxeKY/sJZCZAW57s72TvxXVXumXJOxSKSW71eKV2w+icGB94prhiTwYtxyUHdcM4n/8Dv6hkv2CFN9E10ENPHfX2jaQti7lcrGkw15+X4csQETjPCLahQzfz1xK9wIsAZbteIq6OrcL4oAH+207klPrPH9rmdiy+3nyBwVAVzppsAwD5emU3gdhbMmjzlSUrwHEmGR3qQxAqYIK1BkR6LkZL6TVWt5SEqfpLWELuqKAtmnhTDgjT4bTeK3c6rGz/1i+vWRbbMTR1PcDkKuDL6xfPOi6RCqwn04hhKJOb2WkXH5xLWJAADgVIRR0biaXX2ZLTgtZ0AiINMlxVRVJKKYvVKSS5e/CnFwuLj1PuvaDyqwS5J94gk7a9pA82UUvD3YSKPKuufzxFFcwF2ykv84Q1IUNOAIFx0ixGs1thrMoxNAYdOx1atu05muJdbQI9DpT+K35kNV0BwI37M+MBY6j2ObvnGDhaIXoMX7r+wC8uS1M249T6y1zgZ4vJW7udCzoWjvd/Gi8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009220027099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009221227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+ulNLf1j+XruUeNe3SBpQy1IJ6AkXTi8Z7SMGJxQzz0OCTotzbeQv9D0Uwo7?=
 =?us-ascii?Q?q4fZ2cZGyhGF6grOcnUfSo8uHzpmISkzyqOldUWMuH6jVyrgFDG7GKlvy8Ui?=
 =?us-ascii?Q?NYYzT1Gc3AZuShO/CBKKm+ALR5gqejhQMkPqBp6rIkeSDF4LFRoW3E7rrlj1?=
 =?us-ascii?Q?YpQ/f5fdBGzp9cBjccB94+4iDQ19SsZdEdTStfJmx6gyN0OgFj94TSPuy4Lr?=
 =?us-ascii?Q?rukef7fscqYlSnia6Lpkm99kctls+UhdmEAufGq0IiBBO2Ei6/bpHpV3oA6e?=
 =?us-ascii?Q?2Gv0YnDp3mgW/04cfFLpc8AfSCWT0Gn9LzuWrMaRuRg98RvfBvZK93mLV7iZ?=
 =?us-ascii?Q?e6Mn4o7gDUuBfp8FtkLZSWs7ZhwjNzYo2juKhZ1k9wRYKvr5K0PhW0niiPqp?=
 =?us-ascii?Q?32yPysknmqiVHZPAkTFAzwneDKK6GJIKv17rWNFekrMCiAJHcQh1WECvswgh?=
 =?us-ascii?Q?IrOl18gzoCffjr+hHoq5OseLVapoXJMj+fqeIlUkMdqsZ2gzR22qmKyezOJU?=
 =?us-ascii?Q?y7BNJesGrOOFObV68zcyUCzkRmCA0AWNAHWYV2o30s2SyspKvrXWabzEeaTM?=
 =?us-ascii?Q?kVnGDKPW4RSiJ8H/HWsnxf2S3nFk+qORX3nG5XVax0yUNu11Cpj+AAiIqHYq?=
 =?us-ascii?Q?M9QB0eQ2Fyi9ZPT6fNCDdzoGv2kpPcu5MM0ZoTZOxSRp9uJcw8pqtNjQ69Rf?=
 =?us-ascii?Q?FaB73uo+5ulaJZmgQU93gPcsXhNBq7RJoTCCaOuIW5m/Dx3c1faViU9YSKZx?=
 =?us-ascii?Q?zgt0BttHW92oOhFceoBXuqmeGwBbflJ71YGw7qKqAu7w6aYa9ykXbcEgEimX?=
 =?us-ascii?Q?DDFT+JC3WXT+vqK6aquRmhXNU4Aol80jr+N1RT0SwzcHa2RvdPjIDBythFrQ?=
 =?us-ascii?Q?sgRG3IqJfu9W5DGCnCqrGWsRzQGOSvN6vOCrSzlLVwEHxzkHIw1SJ4ABYJXk?=
 =?us-ascii?Q?33fkN2AeCzNZER6uuZRw+S2Ck9cGk4qKwExVWrXfZzFkxl83vfEXUKUcSzfl?=
 =?us-ascii?Q?tyHt4z7OlOBCTIcfXqGtbiXedNbFUNE/9bLudKSyKGEIDed+HR9Tg2Pe/W+I?=
 =?us-ascii?Q?5VJ2Ke4dNtmNUM8zUHDBE/PMQFjVfckwBq8DMARwrSSUxbp1SgKpul2lArLk?=
 =?us-ascii?Q?0+yuH8IaVsHVjONwm6ROqxMQ3Q/m1PKXbrBeJOZXCMTk0IGYvIHUgcvBbnx8?=
 =?us-ascii?Q?xvlO2xCHCkghfZzJETDL7uTTOXxIh+ghdLnSfcMVSJYY5pSnsq5LJePdDzzt?=
 =?us-ascii?Q?oy0RkQivqOIVwzElMSsj8sWcoqa5UHrkCfiYyCmUaUjAMnts0cSOrPuYg2Tk?=
 =?us-ascii?Q?y7DXhbEgRBKYaH8EjDu0pFn/wADZ68GJbuXqmGj7RRMI2WCOIkYMnWJVKeMb?=
 =?us-ascii?Q?rTwjDauD7gasd86vCfDO+UCxdUoQ4olQwq8WiIcH8CSJBQIsn2NFBt0PdkZ8?=
 =?us-ascii?Q?EoOILK+cv+wZrYb2aaGJ2+gpjJJHU4iVCHb5HdMerZcoZ6n59+HlVeR/F4oo?=
 =?us-ascii?Q?qjI3taOkpVXKYF5zete/5I5psQeZZqoyBbxJRgyJfyqR/BMY0ZDEcU1Eis1t?=
 =?us-ascii?Q?d2Tj7bB+btlC0BRR4d7W/4MTU3izv6u4QrrxeC86xSKB9NNoKqAJXTUM8m7u?=
 =?us-ascii?Q?B7FnNc7ChockEYdJOliOYqaiOEStMsI41EvQ9tJM6uHMR54mZMd1LNB6z4EP?=
 =?us-ascii?Q?//wHxWWxAdyynmN7y1QYV8H8E+nQ792edPlWKcRTD0AutZnJaS/9YTcEP+zz?=
 =?us-ascii?Q?PhNI+nf13Q=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e3141bce-2595-4639-3633-08df59e0b267
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:31.3039
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KLMnB0b8Hv+z5MfTvTW0blvSpYeKZYVTC6hFmaaxsm5lHd0GM/tYBs3WTGQXE+3GmxRvihluGDkDrxjle04DoTw31hxYn0sCSZc3PsFjtOU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0P189MB0628
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252775
Content-Type: text/plain; charset="utf-8"

The bundled double-conversion already supports ARMEB
since upstream commit [1].

Packaged files are unchanged on qemuarm with DEFAULTTUNE as
"armv7ab-neon" (gcc, glibc, armeb-oe-linux-gnueabi).

[1] https://github.com/google/double-conversion/commit/cb5cf996d123014a2420=
c853c4db60e4500973b1

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../icu/0001-icu-Added-armeb-support.patch    | 27 -------------------
 meta/recipes-support/icu/icu_79.1.bb          |  1 -
 2 files changed, 28 deletions(-)
 delete mode 100644 meta/recipes-support/icu/icu/0001-icu-Added-armeb-suppo=
rt.patch

diff --git a/meta/recipes-support/icu/icu/0001-icu-Added-armeb-support.patc=
h b/meta/recipes-support/icu/icu/0001-icu-Added-armeb-support.patch
deleted file mode 100644
index f222045cf81..00000000000
--- a/meta/recipes-support/icu/icu/0001-icu-Added-armeb-support.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 0b3d2340ca2a88aeaa41dd2363584ee42930c42b Mon Sep 17 00:00:00 2001
-From: Lei Maohui <leimaohui@cn.fujitsu.com>
-Date: Wed, 8 May 2019 14:42:30 +0900
-Subject: [PATCH] icu: Added armeb support.
-
-Make icu support arm32 BE.
-
-Upstream-Status: Pending
-
-Signed-off-by: Lei Maohui <leimaohui@cn.fujitsu.com>
----
- i18n/double-conversion-utils.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/i18n/double-conversion-utils.h b/i18n/double-conversion-utils=
.h
-index 303668f..7d859dc 100644
---- a/i18n/double-conversion-utils.h
-+++ b/i18n/double-conversion-utils.h
-@@ -146,7 +146,7 @@ int main(int argc, char** argv) {
- //
- // If it prints "correct" then the architecture should be here, in the "c=
orrect" section.
- #if defined(_M_X64) || defined(__x86_64__) || \
--    defined(__ARMEL__) || defined(__avr32__) || defined(_M_ARM) || define=
d(_M_ARM64) || \
-+    defined(__arm__) || defined(__avr32__) || defined(_M_ARM) || defined(=
_M_ARM64) || \
-     defined(__hppa__) || defined(__ia64__) || \
-     defined(__mips__) || \
-     defined(__loongarch__) || \
diff --git a/meta/recipes-support/icu/icu_79.1.bb b/meta/recipes-support/ic=
u/icu_79.1.bb
index a920c7f2e12..848870bba6b 100644
--- a/meta/recipes-support/icu/icu_79.1.bb
+++ b/meta/recipes-support/icu/icu_79.1.bb
@@ -106,7 +106,6 @@ DATA_SRC_URI =3D "${GITHUB_BASE_URI}/download/release-$=
{ICU_FOLDER}/icu4c-${ICU_PV
 SRC_URI =3D "${BASE_SRC_URI};name=3Dcode \
            ${DATA_SRC_URI};name=3Ddata \
            file://filter.json \
-           file://0001-icu-Added-armeb-support.patch \
            file://0001-ICU-23120-Mask-UnicodeStringTest-TestLargeMemory-on=
-.patch \
            file://0001-test-Add-support-ptest.patch \
            file://run-ptest \
