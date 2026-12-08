Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10420.1796729193272123809
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=eeXP1vt2;
 spf=pass (domain: est.tech, ip: 40.107.130.42, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q7i11J6oquongUHFcobHxdMHTyhDhKL3U3Zqw2/+SScEFT9k9RK+vNLkLFqIvl4ADDZgYyMvw73Nre7QY0RMf8QAdl51rHyHIlfJtfIDpHEwobqkSlAuk2JQnRmj05sjAoDwkEMEqCw1Z+IfCOHFS4zUt3EH5YK1XWZVXS3dH7AlkUup40By2mwNaCqdAhjyL7K/v1AsFvCphNKLklZk/ctkRYFTGzVZXc2ukZNmuhERzbiefsNHrry7zidTQxXbl9tnLbCJjXc674nCr4K2JSvm1hxOaCOj6jeKa3tZEaxBpcYYen2DubRTChewpXNNNznMjO+ikTaS93RIEMZ+gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5BFyOBdaYBNNt6c8uk/WNuHyH7jb2YtC09wAN9gdaIw=;
 b=Jwk0d3J1xYz7iTwkwdst4gwOxN8mseLmSedO343r2IpJcLmHQc6IzEyAZb/ZERb/jM47hAKyYtbPuNr05BB3WVddbOk9gXG3dpcG8f+kLCnsYZD4bIqeZmYiKc92cK55YS1oWfIjwXLw0t7cZvAYa0Pr8zX6OXqtHnYHVKSrVEZtro+9a6VSj8YTEjiYvqu4T3vI/Je48Jhga22CYpyeV4sIeYIO2WVn4FYPfDiLipmkJfW1VlUb9aT+bB7E0rB/FC9yHixyE8APrnvsUZgBqbQWHxlZtPO4mRtYe5NEywcQGSsL1ia0iGqwtGALUC0HUDZypAzBk1Nz8WMTTRwMrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5BFyOBdaYBNNt6c8uk/WNuHyH7jb2YtC09wAN9gdaIw=;
 b=eeXP1vt22hr62u8KbO9UTA+hilyLwvVQffpL/IOrrgCb0Aavss0WnFBJVleFh5gUle2KvjPyOmbeaQdw57zvLSXu/di4tPfDvxMtpkGml4p0vavMDF8YiDw+gMqkH9RK5iaVne7ONEoJWRFFqjkNpmwqqEF4LSw9qPWBbTfPDluXrdIIpWUk2mEeS4lRENaARgxsu8yOZkMJdltuwrarh6NrOGjiKa04wLWTv9RoNnbU3LRjdejh1jxBOf2CyhO0gJxXBj6qLwNFvS2iviJMSfJy1BoCXmDb3Oq4AY+Xzah2HjoHIigI/HDlQr4Ncohw1ezytFDGMAN5Rrwa10z8Tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GVXP189MB3446.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:27 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:27 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 12/30] shaderc: upgrade 2026.4 -> 2026.5
Date: Tue,  8 Dec 2026 12:25:42 +0100
Message-ID: <20261208112600.18869-13-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0011.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GVXP189MB3446:EE_
X-MS-PublicTrafficType: Email
client-request-id: dfe07263-8efb-424e-97b6-4f3267807d69
request-id: d8a65875-6a15-4851-163f-08df551e1955
X-MS-Office365-Filtering-Correlation-Id: d8a65875-6a15-4851-163f-08df551e1955
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|261009220027099003|261009221727099003|261009223327099003|261009221227099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 2km7odswarsN2vTAtny1kxGV8hmpm/TJoON8nvWNydu4bwIuT4uE3O206bu5jWmjtivUstfbvjx2J5raUacghudsOirbuZaRfqQ4GBm6Ng+/LLVQKhHSaNdaFBBOpT/wxmyQPMpbFTi7yYhBBb6Wo4Rm3nxUtl5aVl5xYzXBrvf18vvZVtBMIjIB4lC9jPZ8yUMG6tnLd2JaDI8I/w4c6/owWeJiy09vF0z5GZ6MFnsL0Q32psEbwlfVVa6gRC3fA+QoghpmZFPRCG8NGXD4a3fqRr817vxyE5RG4+sPY0WB7bAATP9idGUO3WNdzBE5PA3OGplq0x4iUmiQMZF+t/T3LPAeOejlNgYRRYYpma+RB/KR5ZOOvTySc5mhIL3pOQ5oNRltnbAJmczwD0kutVspd0z6HFphfJa8ZPpx3di1BrC5rp1Nr4MOzXAgASLut7Tra8HDD4RMMEXRntgecrPOvBHV9JxDwHX4ndhWTrs0twvnEGYliFeVbSkCbmGtzLB9Sf3KB9MIz3BsrEFcn9kH4dPAS97BlXBQELte4X8m+HsUOkrFULYKfB+RTxeqiMX4Ms5zFcaFO0JAhr9X/zfGu20IPfGXsmodee0IdeP679uKH3oZaMLKIf+vlSZzya9isb6rXfuksEWt/VlQ2JhZHt1mI7JL1JTIZ2gRp3s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261009220027099003)(261009221727099003)(261009223327099003)(261009221227099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Tibs6+B4FR0WuMMSd/jxPfvZMOEsCQ7e3TerTXYze8K/hsITYM9bhorVY5V7?=
 =?us-ascii?Q?waomfonZ0lwLCq9gaBHlk4B7bD9QN/9iIEyq7IYAyE/Anpdf17cMlmIhJZ+r?=
 =?us-ascii?Q?aq/T4JRO1JRKqk/ESEV9HoVaxerbiqdC9ZOUQV7tpq1jsIcA3BMUiZZbSG6y?=
 =?us-ascii?Q?Lpr2X2wjJH/f6al3H1Anb3C0F2DRD0AVRZmK/paRr4NChuwWdYim8+/LMI58?=
 =?us-ascii?Q?5FsobWYtX//7wClT25iJhtPDgYGuaw4vZS3HXM6SyMsLIYVBf3hb1lEtrEdS?=
 =?us-ascii?Q?YfmAcNC59cCPPIYuGM5vPahj8EBOGJaYgCyurr6snua+EeKydaOPwsvkkini?=
 =?us-ascii?Q?t60MgXqDtuVeSaLMyWf2XkXRW8/qPm9aGzBJgLGyWuN0T7ZDt2TBgz0MOxue?=
 =?us-ascii?Q?jnuFrHN1lp3/0R/fSZrA1U8wGrBABBhHqdOTaXalwi5GG+hu4j/Xcbx0NhvE?=
 =?us-ascii?Q?GWlHS76X+rUVZ5+UKYaGemRZNZwpufdjCB9EEXrR1Dq1ByCMvA78vANmKTx4?=
 =?us-ascii?Q?+3Nd0/UVUq1c3By2fJyXtsG+Glnrg3Lnmqfv7B9iNVfwyOZB2i0fF2lBh1DA?=
 =?us-ascii?Q?gpkVQ63nNW8vsYWH0eCahsYrfdeeEKt9ciXnNfwLw4liFpCwZlhP66JZXrmD?=
 =?us-ascii?Q?zC66mMaoUNSkFwG23CtGNgbUPEeWJvqaWYJ6GBXAMybOpc+yQm7tdkGg/Ews?=
 =?us-ascii?Q?KKWzcPjyehRmLE1rO1peWlWpcEmroKU7EmTnr0w1AEwpkvOTatLZzGoHRgUp?=
 =?us-ascii?Q?gJnaWLMtjdPe1rhQN1KuRyq39BzfXq9b+V9og1qFVTtstlks64Oc/UvwbJpQ?=
 =?us-ascii?Q?JovsJJ2bAFecfdGCzBdUsycsXJ0nfqhI3oRpi5eXrLIfv1YedxOzr8AMcgLW?=
 =?us-ascii?Q?s+CA3jcXr+yG68H+fWCNeCUrqBZmI5XKo1oZGhaxETG9AcVopvW6ZYwmx2FS?=
 =?us-ascii?Q?mioK+KY6Q8XtpJbbD4osBXhP0yu5DPpvZolSN0TKp1ucu60MKh2cbrcC49a4?=
 =?us-ascii?Q?lQknEZnq2aoSqVn11Onb7cV8f/KOOUxapQgl2PqCMBHdzcwYMRNgHWneM2K0?=
 =?us-ascii?Q?a+835Alcf+apudqDyRDRgUh5pToZOLVVG9DsAvOSZUqFrB/E6xv7nHug0YiX?=
 =?us-ascii?Q?My0dNDFRYe+PA+dKtW6lr/YfxkxomI/Lkurbk5rfx/mif1qtpKLpfeLK6gw0?=
 =?us-ascii?Q?FpwHe7ju5yGOJqJnpTRpUw+gvKwPAptPtLd6N3jEB0tzXQGg+AK4IqLU3WaU?=
 =?us-ascii?Q?mhz6ckz2MqQCy3ukeRslqGFt8vxva7HL1StD8ETy5PlV64PursY6EGiis6rX?=
 =?us-ascii?Q?ttanF9K+gDdB9hxNnCbZpw6f831BW+bC0Vd8sc2pQOjc6Fc23LJs3NuMed1A?=
 =?us-ascii?Q?R3WWhpxcaYKO6FVltu0Vy4eYsALizcJ1IbKY7eIey0PtYkpCsrSAsAlMAo5u?=
 =?us-ascii?Q?Q9S8SJEsemJzqDiQ24rdPPvcjgw2YIC82nrQ4XxmGNQ1PpxkHiIumVxw8duj?=
 =?us-ascii?Q?weYxaCxPETGOy+js92gskOab0Z/IXocmkyJ95+KgF9U0XJy7R2pf/4FwtR4M?=
 =?us-ascii?Q?BJdUAhVI1/PTJTfu0roiGiIwP8XP6drC1XxZjqB4roi+mCh4ZzN9J+FjWZ2Y?=
 =?us-ascii?Q?iLerza4BrJCaDHbYtet0Tltx0FZFn1hlYiq62Z9Vc1xQ3Mv/DnT4QyvgvVOP?=
 =?us-ascii?Q?XjThyjh3GSbn7NGa8eDtkO7Kcqavr45el4upDlv6GIftLpm9d7VD1/lcAdLC?=
 =?us-ascii?Q?xFCrgcl5bg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d8a65875-6a15-4851-163f-08df551e1955
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:27.4434
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OuXaqv1/v+mDQ+R12SMsaTbJP64p9kG5BOMx58eNBA7SbdkVC0XfHvAtWf/a0yiJp9I+9el4zygw3V3jEHM5AnJPf07zMaIMFrO0ro/WSqs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP189MB3446
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252271
Content-Type: text/plain; charset="utf-8"

v2026.5-rc1 2026-12-01
 - Update dependencies:
    - Glslang 16.7.0
    - SPIRV-Tools v2026.5.rc1, plus one commit
    - SPIRV-Headers 2026-11-20 fb1379425b16e58dcbdda7be0f8604a7f5cdce78
   Supports GL_EXT_clip_cull_distance and GL_ARB_cull_distance.
 - Add options to generate NonSemantic.Shader.DebugInfo.100 debug info.
 - C API: The shaderc_result_get_* functions now accept a null result,
   as returned when allocation fails.
 - Fix crash when given invalid SPIR-V assembly text
 - Fix a one-time leak of a mutex, reported by leak checkers
 - Harden against malformed or oversized input:
    - Fail compilation of sources 2GiB or larger
    - Report details of at most 3 conflicting #pragma shader_stage lines
    - Truncate long or multi-line file names in messages
    - Fix undefined behaviour when parsing non-ASCII text
 - Fix -Wundef warnings on non-Windows platforms

glslc: -gV, or -gVS to also embed the shader source

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../0001-cmake-disable-building-external-dependencies.patch     | 2 +-
 .../shaderc/{shaderc_2026.4.bb =3D> shaderc_2026.5.bb}            | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-graphics/shaderc/{shaderc_2026.4.bb =3D> shaderc_2026.=
5.bb} (95%)

diff --git a/meta/recipes-graphics/shaderc/files/0001-cmake-disable-buildin=
g-external-dependencies.patch b/meta/recipes-graphics/shaderc/files/0001-cm=
ake-disable-building-external-dependencies.patch
index 57fff1340ed..3823447c856 100644
--- a/meta/recipes-graphics/shaderc/files/0001-cmake-disable-building-exter=
nal-dependencies.patch
+++ b/meta/recipes-graphics/shaderc/files/0001-cmake-disable-building-exter=
nal-dependencies.patch
@@ -1,4 +1,4 @@
-From c7ebd558e5d62af7723ba804df4f0887ce7a83fd Mon Sep 17 00:00:00 2001
+From 1a369bde5bc83f29ecfcc6571124567cbc67b8e4 Mon Sep 17 00:00:00 2001
 From: Jose Quaresma <quaresma.jose@gmail.com>
 Date: Sat, 13 Feb 2021 00:45:56 +0000
 Subject: [PATCH] cmake: disable building external dependencies
diff --git a/meta/recipes-graphics/shaderc/shaderc_2026.4.bb b/meta/recipes=
-graphics/shaderc/shaderc_2026.5.bb
similarity index 95%
rename from meta/recipes-graphics/shaderc/shaderc_2026.4.bb
rename to meta/recipes-graphics/shaderc/shaderc_2026.5.bb
index 5ff3a630868..406e9783c61 100644
--- a/meta/recipes-graphics/shaderc/shaderc_2026.4.bb
+++ b/meta/recipes-graphics/shaderc/shaderc_2026.5.bb
@@ -6,7 +6,7 @@ HOMEPAGE =3D "https://github.com/google/shaderc"
 LICENSE =3D "Apache-2.0"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D86d3f3a95c324c9479bd8986968f432=
7"
=20
-SRCREV =3D "d393a813c9b67c709d37b329203d72beb69d719e"
+SRCREV =3D "a990be083b48bd2357fe0c2db553ca92ac125494"
 SRC_URI =3D "git://github.com/google/shaderc.git;protocol=3Dhttps;branch=
=3Dmain;tag=3Dv${PV} \
            file://0001-cmake-disable-building-external-dependencies.patch =
\
            "
