Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.17])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6775.1796386108302882805
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 04:08:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=TSCIRiWr;
 spf=pass (domain: est.tech, ip: 52.101.72.17, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FSiEOdc0zL+qv0sLkVOaeRKHioubIt4Mf9n8y1Nq74yXpQE4sGXsWuSSkGvwKdHkh4ZcnM7URnoeq3BFzuPhcHWRS8JlaQ8h0eJTTyCy28g29CtvQB6/j3a05zXeB75XmTTCwo4qFkyf/FiHgAaS2PTqCWFf7wRVRNbUAhsI5JY+ZoYnhRf7E83ALk0/0NeE8OMkg2klal8eivKmHEosrevRaWPsEy8TejIyYKURTLaUWULowSAuxOZjY3tM24+HKJR7PXl5UPMCxjdaH58k/aSsH+y+Hgt9ejBf1IJFlL5nDkj8itX6YoPo4DRuL4meHypNxCwYrU4hRJ2zreI1PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rUhaV8QcWtj15LvtY2XprihPIVIktPF+mEEYeDl3Z5Q=;
 b=pMeC0YzS+YFwDNOBLESdeuucyLB8PjOhPbknUG/kPULMMyKEyrvrzau888xCjeJMiS4xH1IMC7Ts/5hCqZPXWq7jOIQ3PKDkBGEnLlsEiJbs5887WxfSmCB9bK8uQOpPMsUt22tVbKnjFR6hi9KZnlLl74FVQZaZnu82VCCaEXT+r9s05Axc3zbFsVz42uy2rs34Oj7LGjqivoHCMO9tqVxmZG4npCsRer+UAd86i540WiO6+TPLiL4fSxMhg79UPOGXfGlzstr6eT000jdZVl4I+U0nohxjlckaRET37EKpN3V9jDYD5mYqHtHtTZdYRW9miPJtqOUj0Md4QPpWUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rUhaV8QcWtj15LvtY2XprihPIVIktPF+mEEYeDl3Z5Q=;
 b=TSCIRiWrxtx7XnxMRaLtCFbJeQLI9TN+jJ6XD4hCDET3UW8uONltHxl9Q20+NpeZ4+e8D2wYJSPBZ5Frgohf+Yn/sEjdUdrJ3kQwBu6Z+KqDiIMOn8kJz5eBpu9vbhuxelRF4I526U22NNEEroxH5qC8yMxpl1+L5bI9nYvKL7OikX9VSUJckpI/xhjLdmQsfgEbNuL0xgHHa8Ia2wdLHbsS23BnoHI/HdB8r08JMKNO4fW2lHNeYtHnixmyHss0170uliRduJz9VpzRlacvHaFjcgoZgXWUoeWoocBZbZMfeJyi0omEyEV8lmXupilry/Rj66LcltQrnO1+6d10AA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by MI9P189MB079044.EURP189.PROD.OUTLOOK.COM (2603:10a6:290:bb::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 12:08:23 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 12:08:23 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/5] elfutils recipe cleanup and improvements
Date: Fri,  4 Dec 2026 13:08:16 +0100
Message-ID: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0237.eurprd04.prod.outlook.com
 (2603:10a6:10:2b1::32) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|MI9P189MB079044:EE_
X-MS-Office365-Filtering-Correlation-Id: 50c1a4c4-e9e7-4e97-cf91-08df51ff4b2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: ymnEb3orDarjQHGUk6pFvsY6RqM8sqNbetj6mLzmh3v/i6VLUZbhh6PcKwtvyBopM3+oYZtqnmTrZeH2FpXrwm5SavZ8cQgkdjIfpYSfPymh7bniBOLgLEWThF8oRIiq05QC0jwdF8v+2KJe2zTCgiuIXy2U9TdWRkJf10/K3E1UPfPYx81orKL35ngf3bBwXpY2glFMjPI+734BfN5kifbwlWWl/AZ2dLyTaOxUSpe0UljE4NsO82LTW4zEHPzr8I/5ZwNf1YUnW6XYKv6+pmMbi1yPzzVaQLDMHuEZZme6FI/8+bQ5B7U/EWFkvSPItPrKafkcqHVmiI3KX3EuJSe+OtswuJIRElRULcLcKzkFkJnmooo/V5Q967rutc+TIYlB9irGZ+MwbroOwSvTb+cm2+P5F2+JtLk9jVsWeOwJxVx9vpMrwAkqDYHrFCXVk1o+aVi9CDVNfQaR6a2gMUq1arBZWYzTHC+OT3eqVJeuTjwb7IYivkr7Ijy+XjQdSQYBxC4uMcmrG7YxeYm/PqI+8rSpKWK3gH2RMUpMLzV5RxbgqPxbgps+dLmKymgU2rPGWoNXvyaMn3HxV1BOKKU0NucR8mJW9AiqFXqN44mUGWBpJ4aoAKD+vjK2FWIa7RZOaTSi8BRhaUjKYn8onoP+8IWi1QgBEBnb2OQ/eUM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yvGOTOAt3WhHG/ZP02ppjrUOqZWWGG3oEsEP1ZJCp8qRV34QZRJfCE8g8XMc?=
 =?us-ascii?Q?NWis/Ae/Sv+c8aOWLopLD2f722WT3KIdCvjO5ugXFMD4w5Z5mu+Pj93f6bv/?=
 =?us-ascii?Q?DlIFpCV8W4CBeBrpo6Pod60iwN6tI40izQuqTMBlenpzm5SIOrKjVT4efVeY?=
 =?us-ascii?Q?WGHSo23wyx880o4/yIaRi8xWCZht6xCUCXCJ6ep9mfkbWuPF/1KuSBUK7TEb?=
 =?us-ascii?Q?j9TzIkP/CDmDeJ3JmKL/tmkH2fZjTWjJckm44FPVOMR9Hieg7BXpRQwhB6nQ?=
 =?us-ascii?Q?F+sY+R2gNVm5zxOUu69yaIEF+hLIjufwiRq+Co3+hnGwQtvOgZVbEjaQqqPz?=
 =?us-ascii?Q?vUlJBOzeGoI/5uaoj0vtK94ANY+nhGdtapF2BPsVxwqMT5GuHn0OUFiMSyMh?=
 =?us-ascii?Q?peFELCBG6v5YSLUH0r4TPkZVwhaxTrGyDOt66h8gnTJnaChlIMYPBNJd6Zgm?=
 =?us-ascii?Q?oJlptOvEgrtq90zOMBKLL3lYtBEdXFN574bS+i4ZxmzJHPFermE7wmbKga/5?=
 =?us-ascii?Q?LjmmhGgNV3TR/tR0TnSJ7q0D3aog8EKhfKNXixlh7OAcGkabXctubPkLMaJN?=
 =?us-ascii?Q?HIg/UYsbTkzlLvdSLMptOrCK99gAJcGSjyhIfcVPYzs8pUv/hXdVmzEe7deP?=
 =?us-ascii?Q?Tn1efWT6nGhAP05JkrOq6fe2tHqK3UGapDO8X7VYVPMbKc2wIk9fvPn6CdHv?=
 =?us-ascii?Q?DOVMaUVx7nmptdgY/K7zenqcjsfJdwyxDf9EznZ0DWvWKHuVYJy217P3Oy4t?=
 =?us-ascii?Q?I1tk2OGBu1lPXnfJ2GM+CTPS2pc4PXbrP4veGBpCO2bG6U4QReWKSwmm9jHu?=
 =?us-ascii?Q?lXQFLAnpZ81XdrnU3i+9aTkU1eIWqNbLlbSc95lkNv//u7vanBs0kE0JZeYK?=
 =?us-ascii?Q?6h+8gvek6KKn7Nvf2W2CI9AAjw47GL7NIy74HK3ksQQ4uwUTL0ziz8fWB34c?=
 =?us-ascii?Q?KTx/4GvMQUoa4oPMZ3W7Lg5c96hLhvB47k0yimXT9uI1Ag/9P+BN2uGS8wu/?=
 =?us-ascii?Q?aAQqRJCrciBOKU4F7igsVGzKiZkp9W5zuQmGvdmdK3SOa3X1zFE731L5WrKp?=
 =?us-ascii?Q?AiM/FMCaYIUWAmxJ9HyF/idMziCYrEyAXnZzhOudWoEek/PD6lz/fCRkUAxB?=
 =?us-ascii?Q?pUWvYmIFXFX1i1IofUNy+Jhgoby7HN1Uh1YwDOX0k0kC7eYi+xINDvnW6VT4?=
 =?us-ascii?Q?AKQCf3ZwLq1q4jdjnwLqKD6ckP1tBz/PALGzNvVfFRat7lGg4CgXSx9mu7UA?=
 =?us-ascii?Q?y/gWiuld/2vl3bGXMiKqXdVohrZI4FII2MkDWuFbZQyRDAABaP6yFZSTNl0b?=
 =?us-ascii?Q?Bmf+kGq+5Jq7irsjAIC2cgoBBjoR6EQizI/SMHlsYlc0lUDJVS9C7gRoIqSd?=
 =?us-ascii?Q?5DhPGoanzuOlDP549i7xij+hICGam5UAp0iznQzqywyzrmPf8njR+Llg/+p9?=
 =?us-ascii?Q?MiOYS5kG9IlTZ5ZqPb6gbNi6V9jZD1kI+7hgKgfjEL+J3tSEIytfUfznnr4J?=
 =?us-ascii?Q?mXihuCg1aFCKjiJS8eMSa3qXeXCT9WizavgqN3vHw4TvQstniVG1xmR1rWs7?=
 =?us-ascii?Q?89s7wiZfMb/z9TG//tDe8A4SB3jO/b6Ekqh8YFL+LU8DjZqhZvkEDRJvORpT?=
 =?us-ascii?Q?D5Mj0f0iJvsZNQCo0PlHDur0PCEhTMolgo5s7zBEvUQidbfWkYQR9Pn3/RIH?=
 =?us-ascii?Q?I7odHO6AutOAOZInlp9IhmuK1WwOtiK8leEu87FrkIyb3H1UqzVXF9EarIHR?=
 =?us-ascii?Q?I5IoG2k07Q=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 50c1a4c4-e9e7-4e97-cf91-08df51ff4b2c
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 12:08:23.2003
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6OuaHyuVd+4AB8TiBo2VBPv7o0uOfm3O3tY75ADaoB4r/d73CrlqU4dQT3f4fE+Ou7/FmlJ4bTtROAQUgCQYmK4BRKhlWTR8rNS4k0gLyrA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9P189MB079044
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 12:08:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251954
Content-Type: text/plain; charset="utf-8"

Jaipaul Cheernam (5):
  elfutils: mark stackprof timeout patch as Backport
  elfutils: drop skip-the-test-when-gcc-not-deployed.patch
  elfutils: replace do-not-force-Werror patch with a ptest-only
    -Wno-error
  elfutils: replace test_nlist CFLAGS patch with a make override
  elfutils: use upstream's parallel test harness for ptest

 .../elfutils/elfutils_0.197.bb                | 13 ++--
 ...001-config-eu.am-do-not-force-Werror.patch | 34 ---------
 ...-skip-the-test-when-gcc-not-deployed.patch | 70 -------------------
 ...m-compile-test_nlist-with-standard-C.patch | 27 -------
 ...rof-system-.sh-run-stackprof-with-ti.patch |  2 +-
 .../elfutils/files/ptest.patch                | 23 ++----
 .../recipes-devtools/elfutils/files/run-ptest |  7 +-
 7 files changed, 20 insertions(+), 156 deletions(-)
 delete mode 100644 meta/recipes-devtools/elfutils/files/0001-config-eu.am-=
do-not-force-Werror.patch
 delete mode 100644 meta/recipes-devtools/elfutils/files/0001-skip-the-test=
-when-gcc-not-deployed.patch
 delete mode 100644 meta/recipes-devtools/elfutils/files/0001-tests-Makefil=
e.am-compile-test_nlist-with-standard-C.patch

