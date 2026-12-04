Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.17])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6775.1796386108302882805
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 04:08:30 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=s3fvYHzn;
 spf=pass (domain: est.tech, ip: 52.101.72.17, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sAnti0HUEP2psCCKPwJ3sFiaE6HZ2mDA36sKNb1+e6IYmy5qml2/YUmmAwR0XbmU83AUPU1gmahstoCRtGOCDc/LKgt0S3LVVKyc99jHvJLM2G4VAPnHl/H5vt901otsLY55y8f9zwMLKPEARS5t7zqIjP9gTJB7NaY+Ze0R436TgogjwL1ImQBqXo/CSdnNZJcuFiqNQBFHt6iDTn7PPjpvVwC7asw8d2n1cT6JIf2+otxSEzAY3ve9uBh9+sJJFqkT9LuFwq/bpnIHpWLikGXgECNiyUu0ikRS5+YrENBGyLDWnSbNDszIPc9NZpb4BYIcaT3SRd4DgrTkl5My5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wsWZXaJt508+65Bocb6TQ2dNK3W78doYOuWSNQ54WDQ=;
 b=YBToFKYFD3soklNpEwZJofi62x3tGV73Ixi9O0fgQklg2rG7wD8z3pyWK412/hfWtXqvPvDcWqpN3282GAHBgAM3kUSujop4/x7CHTJy4O14tdmM7X2J6T4KzwlSbX3iFE7JsCo6H5YVKPDDBJ4j1PTSwvssUiUUuZ3YE0zlp3wsEleTzwijf4SardIxiU0rab1BSffk/aqPwp854BASGAQVoBlUkJ2PaMkNI/Ed7HnuxOAa31pVqdfKYHlQ2LZ+qtv8TClNaK+ecBZx3SB5Al2MAkqEcK/I1V8ZB0upBNErxCv3Vu/ObGML1LYxX6uLmFznMaCnz/f12b0FoPedTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wsWZXaJt508+65Bocb6TQ2dNK3W78doYOuWSNQ54WDQ=;
 b=s3fvYHznsCm4f8GtLFOzePaw8N1l2g7FZf1brKbD1AXfWkFI6V8y1g6dQxOcNINypgPME3WUYCfBHWnSQaFAjpWpitS0GUJac7BlcYfF7piM+0BdAib9Q99r0joHzh/NXx3DqOsrqsYiPzHf9ALFnDtZz/nHFXU6KSNLgAywxnLWxHMmlCweVCrtFffJCCfo1evyy2URkYP3IcM52dAXDWwuVg698eboKuXIzO5nfNxSgNHEQ55qpoq/JMNzwP6sW83pZiZ0R+bUi0mNrIHp+wuW4CRpgTdiupBD1eA14DxHVHfv/V4s9qoGcLWjihJw6dKL2JgsgmtnbrjFLaY4Mg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by MI9P189MB079044.EURP189.PROD.OUTLOOK.COM (2603:10a6:290:bb::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 12:08:25 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:08:25 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/5] elfutils: mark stackprof timeout patch as Backport
Date: Fri,  4 Dec 2026 13:08:17 +0100
Message-ID: <20261204120821.88472-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
References: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0291.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b7::9) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|MI9P189MB079044:EE_
X-MS-Office365-Filtering-Correlation-Id: a0848d3b-beff-4e08-9ac3-08df51ff4c71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: bFell698F+cQg0nZ/5zpb1Y+5/8TA8pCAPHvY6Uxx6UFQwEBcWpY102WARS/D+iZtm8JwBcE5PK7OEMSkBxw05PaDX6zaGd2Xtm9RMv8KZAoG0C0orT35uVVeqdUPkPBzDD9pq3/yJICUVlqPQxxx7wcnnf0dajUAacphiAS7P7xIkKIeycZBx7r7kXCWl2hKIageQlyeVUqw18iYDQJ5B3TW/Y8gT2g8a0RFFDJtzJFz07mR+GHxWQHk6c2RswNFBsdOqOkJyfSpyHLtsSTM5v04hMCbAO352ncxCPJY1uxla1vARXDczXW+/tooNQ11GyWLImu8LHHHk5RpfCbBY+IY68RlD8Q2XoFyszGcZeU3pJX8g+0l5MYaao3hq1Hwcr64e586ItPSmUrG6N/uAPZbdsZH2YrkhCCGoijmRydyH3AXg2ifBbHlcvGbFLeY4JC11KyxAMOpzw0s4fAQ7p+WfrHVEytrSGDQ/k/3slmMB90Bru5hx4TnZieIFsh4oCdYaGcdn2nOCiUANwvrSDg45d4bhcgDNSAHBth695G3ZhPnxdVSP2XfDASYcMo9XTSJEh2K0/ocIJM8f4Ev80P8JcvrsJyPztSLtbUYAU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nUXXvAbb0hBqwpLeFS7KxkURO+KePHzUJl04YJz9/rDRi2XS2Kl/uaXSwL97?=
 =?us-ascii?Q?JBZ2C1ngmdCarJjrJc5aZA91KZFiWKN5WtQxGnwaV9nyhEhDPIfYN7QBcNpC?=
 =?us-ascii?Q?yBpsesV8jx3ugQVbK933Lkl5JREdaaiLWpJ+Bv4uNIy81os7Q53u/FcqQd5H?=
 =?us-ascii?Q?/1NkB3g+WYPi5QEFldNYsh74j3C/7G/I9wF4burm7KkSq4nxbe1qc//XVeFA?=
 =?us-ascii?Q?LBQDTYh0npVzGOLh3aLL0j5/bm2fpxEdrE4OP9T6UZ8AelUgso/qA2n/Kuke?=
 =?us-ascii?Q?RRX4jtT2ADOXj2CCdIK8JIOPwNrB3UAcJwK3BSUv0x5QIc1Wh1zeEqqFRU4Z?=
 =?us-ascii?Q?hIlui7PqN+ufTnJ0Xcjug8McG09a+ejoFsBbEF8gjW3brJ9VFp6dN1uDuewI?=
 =?us-ascii?Q?99AFCbtMvTcml69Y9iiVtUoT0kItmhaCOaGBM72K+K3pQ/GB+d9woW7Dx6DZ?=
 =?us-ascii?Q?NOmvFsufpeeGx+EKwM6bAI/KgEPZ61x2jR68EdwFmQFwPMF+RdWLARM14vC6?=
 =?us-ascii?Q?/TRd0LG1IYbrmZ6QQKi1/OHNzAK8vcOkrIbUgnmxOogtdAniZtuV9v+/puTT?=
 =?us-ascii?Q?e4ldOWX1fg/eta3E7uTVZjrEp4lkz/l5OWX+DHWAZc4TlxvmA20RO6UveQFA?=
 =?us-ascii?Q?rBoJEDXkBKSFMGNmCWBVsj4PiwWY31up4168X1W0tp6mFKTLUnHwhIHtR0zB?=
 =?us-ascii?Q?21b0UyEXTPgPlFr0enO8k5GcJay1NV/aEi50xH4w8yJvpNx1BWksUtgf6MwL?=
 =?us-ascii?Q?dYjLtz5LJh0onBg9nl7qwgxRjnaUevqpnUF0DzAm+SFLznC80+yjU/QOaA1V?=
 =?us-ascii?Q?ejJSU/zWKcCkmFFbk/39kIYdqCM0+mF8PNsqzcRS8QIWTsN4MeO9ufW85MFr?=
 =?us-ascii?Q?CtmQqbQQ3SBlUzXUYSTVIvNP5R17/KieZNtBC/NGmmzb0QVat4npg2fVa+Fm?=
 =?us-ascii?Q?mMsq9yvYgyEvVhpgDhcAi5EnrLCUtYYHzXdhBP24jJpEPOcJCqZUDX5p9ot7?=
 =?us-ascii?Q?cjgo0a7Xj2tf1K25j1SPjObzq+NrixlBaQeZ/yskK+IcaslnPvmRnD+bSbmG?=
 =?us-ascii?Q?ZL42WKdJd4Az8VM1KfIRyqiTwLFjBxQ/DBEyPT15qcKEhF/zRK5NxoNSeMzF?=
 =?us-ascii?Q?rP4sk330qtoyWRulguEfAzCNs1eV88e9IGeHlLg1LPNzH0fA/mi8h1LM4m4l?=
 =?us-ascii?Q?w73KIuCXRLsvUWF3UEgisleoqcbdKZSSgxR0nr6O8jSygu8p71+gdBOuDXRa?=
 =?us-ascii?Q?QFdlk36HoYx03/0iaFZiuJCdGbsK/ftqeMwj8vOJj/d05j+6YCfFqqpM2BlP?=
 =?us-ascii?Q?OOLcgDn2Iy7PqOPnF3rLodt9i+vKmp8LXvffEOiSIU+wGN4tt6lgV8vREBw9?=
 =?us-ascii?Q?pltNs8TZnFP/VKy5xb7TRyJDbt4+VfuzwsZfw0+dCoXNKYjx6zYiFYAYk28C?=
 =?us-ascii?Q?Vf7RwWQnVcAQBpwzOlpa3p6c9ZG4FNQ9t6kqe7vADR5P2XS/ojLUNNVrBxFD?=
 =?us-ascii?Q?i7qhOSJjb2EHMMAmviVm/JbNPMpRFnqCQUsk4+Bgcy1/OdIwp+wdZ3MPrmMM?=
 =?us-ascii?Q?sTpNcTvqIDHwQ0xecq+AEVKtBMGMdG1xrC5hEC2QXkU6QIJvOjdDvSaokNLM?=
 =?us-ascii?Q?Coab6zfdPXNJYJp5PVRMMwJwA0jppGdnX7fr+QZXY7ilrT/MqbevQZp2w6bS?=
 =?us-ascii?Q?06Ya7ZvMXfHAhmY16cYdK7Z6+E9GR4esXWjG1t/yjgO3zvATdlhc6v5ToB62?=
 =?us-ascii?Q?ENGjzz32ag=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: a0848d3b-beff-4e08-9ac3-08df51ff4c71
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:08:25.2742
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vuMvCBhRr5N8el0r444cMKYlV6uQbm+eW1uJDQ55q2GgGjyf8HX9ADAg1U1I2XHZhzrC45tPJafb/fj9XR5NzOVYl1dd7XCYO/9QeuxOcoM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9P189MB079044
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 12:08:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251955
Content-Type: text/plain; charset="utf-8"

The fix was merged upstream after 0.197.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...1-tests-run-stackprof-system-.sh-run-stackprof-with-ti.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/elfutils/files/0001-tests-run-stackprof-=
system-.sh-run-stackprof-with-ti.patch b/meta/recipes-devtools/elfutils/fil=
es/0001-tests-run-stackprof-system-.sh-run-stackprof-with-ti.patch
index 9be19c8ca7c..72268dceebc 100644
--- a/meta/recipes-devtools/elfutils/files/0001-tests-run-stackprof-system-=
.sh-run-stackprof-with-ti.patch
+++ b/meta/recipes-devtools/elfutils/files/0001-tests-run-stackprof-system-=
.sh-run-stackprof-with-ti.patch
@@ -22,7 +22,7 @@ Changelog:
         * tests/run-stackprof-system-gprof.sh: Invoke timeout with
           --foreground option.
=20
-Upstream-Status: Submitted [https://sourceware.org/pipermail/elfutils-deve=
l/2026q4/009891.html]
+Upstream-Status: Backport [https://sourceware.org/git/?p=3Delfutils.git;a=
=3Dcommit;h=3Dd128a10d5903ad047dae0e5b4966d0d98fab6e12]
 Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
  tests/run-stackprof-system-gprof.sh | 4 ++--
