Received: from OS8PR02CU002.outbound.protection.outlook.com (OS8PR02CU002.outbound.protection.outlook.com [40.107.75.82])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20723.1797515156690872371
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:45:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@processmission.com header.s=selector1 header.b=vzD3j/Ju;
 spf=pass (domain: processmission.com, ip: 40.107.75.82, mailfrom: kai.liu@processmission.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jWaXi18XhOy5zN2rYsr89V6VqG1bFGt9IarLbxCgXJQCyad3g9EJ5eG0b+zY6KOTMt94FBrOQtoY5/Y5AZaJWbG1ujG+SG51dqwd574pRuiv5OX5Ep19v/5lmBi/9ZOBZF6/nX4LgMg8Rg2u76PaePmU2YfzzGOmEKCFsv4vDtx1TVVJ5287Bt956qzwrPK02LZ0mymBTgdd45r3se7YUuSEkKhS5Bhcf3IuxamupmrCc9iCklsB5sGnNYbqxIYfYR54fA5gQff4S9Ed7IL6T014ZnTtlMrm+HajXp7sGBzur9hTr699+Cdtsd5eVep2wGDl1qGCVYDxota4HUlNmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8tuYysapI7f8SJsQselBDOB39/xmu7ESJcfqh2IK7UY=;
 b=Suc93xQiNPh74X677OZLn9zGW9Po1wIAtdasXIXxNgP2KYGsDhJNtSqAYipzP79Blc6bwaR2PRko5GggruWnaSLQpF7eCFYjOpfJ4K34SMenLocLoILCntbdlADlBGlLfps3xZx1Pfth6xT9vj94+tAXp84jEni6LrlUm725ub9zUNLwZVcOs3P3ovnzmS57goqf37rt3B5HrycjYyTLbVi9Ic4p0D1w+YixmlZdJMQ8XG4vfaS4aUWctMjHjPpLBF8ZJvmOmryF4LHrPBYVOPhstFTiTsKJ5lpiDVci1LsKF3ugwuecmSdIVjSXc3R7xnZH6gBccoVE33j+PY9yaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8tuYysapI7f8SJsQselBDOB39/xmu7ESJcfqh2IK7UY=;
 b=vzD3j/Ju0YThIq0sy2ISygy6ysjPFnccyMELKGC7RK1YUxOOkKXlR3lnP4DN25r1L1zNoK43NrIoerX/WDd/7NdlvxL1XgZwzzBYduTTW+JBlsh4+JlucAnhepZGdTh9g7sddQiucjEiww6i0CIJgaUXNWMgdGoPFq/Gq2qR/S78jMhlsX5muM47Glwnt0SXoXrv64++jYPIqq62yI9VOKUKT8DMh0oKhmOPvDNYTIuDIrWZfGgSwlhO2mAOMgegjZQMns8LNzt7zDTdCkbO8cphqM/FR0lrYwMZaHjXukr1UMUFUfa3vSmiDmcDfc8Osd54wWUhfxJSeuPQi8CixQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com (2603:1096:101:335::22)
 by TYZPR02MB7583.apcprd02.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 13:45:51 +0000
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99]) by SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 13:45:51 +0000
From: Kai Liu <kai.liu@processmission.com>
Date: Thu, 17 Dec 2026 21:45:40 +0800
Subject: [PATCH 1/2] opensbi: provide virtual/sbi
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-opensbi-virtual-sbi-v1-1-f032fb6d8551@processmission.com>
References: <20261217-opensbi-virtual-sbi-v1-0-f032fb6d8551@processmission.com>
In-Reply-To: <20261217-opensbi-virtual-sbi-v1-0-f032fb6d8551@processmission.com>
To: openembedded-core@lists.openembedded.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Thomas Perrot <thomas.perrot@bootlin.com>, Khem Raj <raj.khem@gmail.com>, 
 Kai Liu <kai.liu@processmission.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=980;
 i=kai.liu@processmission.com; h=from:subject:message-id;
 bh=5OwxR99CyKN0ijK1F1RXKgh49md71YJacATLCVPFLjo=;
 b=owEBbQGS/pANAwAKAWBXMZtP2OAMAcsmYgBrI+eMA0sS+n62N/ANUYcirf7ICnR26BHLrgJMN
 FcTO21VAKKJATMEAAEKAB0WIQSYMi7N3rMN+edA/hVgVzGbT9jgDAUCayPnjAAKCRBgVzGbT9jg
 DManB/9pJlNLKSyl7TtKJ4kxHehBhStDc9j4xKd++PV3Y6o9o21joFpmoDc8TTaZ4sPXHAgDqy2
 HVCVpUmdJA7Jxph+NG3qU6cZokkV/uLaqRKBvYBLt9UBJCI9SidrS+lLB+xscpHHo8xsS7C7bSM
 tJVD3OXfnbCw/Lo2yzyOCZHEyQCUKB//LWX778dT1HyPXuKiz4Hq4y41sIEudtkPUfRTZTOfvCA
 BANimMupbONcUe96Hipm2YlT7en3AYXdJF3OvJes29omt96o6idkVclIB6pCo5ZWZI7eG5cLvyc
 YR7Yw94V94yoxq4fgIVUT/FLiaHPD3V2md/pjOZ/419+hbQL
X-Developer-Key: i=kai.liu@processmission.com; a=openpgp;
 fpr=98322ECDDEB30DF9E740FE156057319B4FD8E00C
X-ClientProxiedBy: SEWP216CA0068.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2ba::7) To SE3PR02MB9514.apcprd02.prod.outlook.com
 (2603:1096:101:335::22)
Return-Path: kai.liu@processmission.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SE3PR02MB9514:EE_|TYZPR02MB7583:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6c40d007-73d9-4c4a-8922-27b7b9680abf
request-id: 3d262152-ba54-440a-1f81-08df5c441040
X-MS-Office365-Filtering-Correlation-Id: 3d262152-ba54-440a-1f81-08df5c441040
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|42112799006|22082099003|18002099003|10067099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261022105027099003|261009223027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Hg+uSvze0AGtQmRvRp8mZQ7opWExR4IveLrjDl30h1v4OhReVMfnwn+YUgnhuEh1TD343m5ph73cCdwQtyoUJqlcpJe3iU34TcI1SSo6ll2MJoFMIWy1cJzA0BIof1a28i5k264QTl8UWHo6QIylieMZE7uho+dwO1r8q2NmHFj2ceH0Gd2c3yFqZuDRQgpp2naGpvU+IxCzUzNaLCZtSIEv6peKPkeAXOCGyz03ZiGAFZegubX7fzpAZBdHfXGZcz61pvWLPFRGUhRDNHDJTxRWCEG6PXCyOf6T0Ipq9Si8ESINBteZJfL8uNL8mZGxDgIXRpGXYqM7Oplw6pKJPuKmoTAajc7BLlXHSqF5ykQ0PkaUM6t0tkwbXecciRh64IhjJaxalLH+PRyi4LLn17VUh9ByvHvkeoggUGgQ1podq2e7/qgKLJA/OQquYLHyQWgaIW8n/XDcBFEABROlWLa7DL038nWdvJK/STSi6SccdikazzlmJ3hpdPWVKITovbepG2/XSsBgNDIZDOJeY++ZTytSAm//aanXmVes/ZaCapsb6DMmgG2UR25RRvD4Y0kZAjVAKAdRJLuqRwd0tM28lKGwVn7IKfuAuF/8nEwHWepoy5dBSClWmg5avK/dCHm3G8amavlam/t9BenAxA/uEsyDs6PjAnfsAjv2OAs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(42112799006)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YS9zTVltaDM4N2ZkY0c5TzNka0l2UGZaUlVTN2hOaVY1WlJSUTY0TzBERnZl?=
 =?utf-8?B?U1VSUnZ0NS9RVUZMVTkvbnBZMWRVQXNHK0kvazB3VUV4UjZTWW1ha2Rqcmlp?=
 =?utf-8?B?MHhNSU16dkhLMDBwYWhzek1lL3RuQm9lSzNiMXJzbW5wbWk3SHJtWG10NWUx?=
 =?utf-8?B?cUpDRE53Mk5EQy9PMG5QLzQ0WWx1QXl3K0lLb3VLeHl0VUNaUjFLa0FpemZ4?=
 =?utf-8?B?L2tWeU9vUkVrSWRweEZxRUxrVG9GZmZjYVdXTng2b2RSR1oyVkJ5ajU4bWho?=
 =?utf-8?B?aDIzL042RzE5eEYzamVXYXg5dmNMZk5hd2NEMm5ZL1hXQ2xtN1ZOdDlRQzBo?=
 =?utf-8?B?QUV6U3JkY2k2bE1IVktsbjMxWWFTT1RidVJiWHQ2ZndseGFqV1dKRFJid09t?=
 =?utf-8?B?ZHRrOHVoZGxNZVVaMUZ2bk9pVEVmY3NibkExTWc0OGFMd1pwR3RUUEpid0p2?=
 =?utf-8?B?MkltRnRabmJxK1pxeWxOV2ppMFdDK21OaEZodmE5d2pIdU9LYTVIcHM3Z2NK?=
 =?utf-8?B?V1I3V3NlUkMzTjhRSitqTSt6VE41UVZqa1JYTjVnOWlnSm5qV0lkK01WL3pN?=
 =?utf-8?B?UUhJVU1BaitCVWF4eVlwYnVCcHhVbG1hQmxQUHFjNnNUeFN3OFlQa3duNFRU?=
 =?utf-8?B?YlVjblNNNGw3bGxkcXM5ZTZLVWZZVWlqVXRBQmxadVkxR2tlYVFzUmdUdmVK?=
 =?utf-8?B?bGVXVk5pOXJCWC9SaTh1YlBEcXpLcVRhdDZ3cm41dE94b0pvRE1uTE9nWmJE?=
 =?utf-8?B?RCtXNWYvUUhvVXJnQmprVm9pTHpDbkZLYTRjQU9Hb2o0ZHlPUC8yK3ZzbDhi?=
 =?utf-8?B?VTJIaTNNTTBNUDhZRFRacGM5MlFQOXppWHg4SDR2bHdNTVJQUjFVUVM5c2pU?=
 =?utf-8?B?Q1ZCSlBYUEF4Y2FvNGN4YnRKTUVZU0hYY1BkbzhnUnhuRkdvTEMzem55OWZE?=
 =?utf-8?B?TmZ3KzNtUit3VG9icDJYTzBMUmthYU9yUk01bmRDSHFiUngrSkFMQXhKdHhZ?=
 =?utf-8?B?MHp3YVNsbFBabGk5L0FxcEpNOW5od3k2RDE5Y3JRK2FVSzBDVTV3TGg2Mkdy?=
 =?utf-8?B?UVc4Um04NGl6YThTUVAvSlNiK25hVTdVMVNMOVpyT0l5RStCUTNKdDE3RCsr?=
 =?utf-8?B?SzhudFNwMkZ0QWtQRmpER3kyQVFKT2IxS3RZWTNEdUhQNHlMTERVdkdtZGlE?=
 =?utf-8?B?MUozNVdaYzhDdVhDWk1rOUwrU2pVV3NXNHlydUFISWltYllLMEhQQU5FZ2lO?=
 =?utf-8?B?ejBnc2l3dXA2SXVGOU1vNWI0SDNCVlZadG45bEhKRVlFTkgxUXJpMmZ4VHZo?=
 =?utf-8?B?ZzIxeThraDJibDdVRHUzdmtmYlBWNFg5WVh1OFZYditZa1lCWHVPVzFBeEI4?=
 =?utf-8?B?aUVZdGtUSzQ2NHFXc0IzL2VkUGo2cFdlVzVpS3RhY2FGK2kzVHUrNkFVaVlF?=
 =?utf-8?B?cUJ6a0l0UEJpVFJQSEc0enZQb2k2VmdXVElnTFVLVjR3Zyt3V0g0T25lOXFG?=
 =?utf-8?B?ZmVsZFRWRlFGYTAwWHZZWlgyQ3g4Zy91dW5Zencwb3NEa0orZHMvd0cvY3dq?=
 =?utf-8?B?eG1zK0p4MU9MK1JiU3UxQmJxNnFRTWcrUnQ4cGQyb0FMc0paeXdWYVowdUs5?=
 =?utf-8?B?VzYyMDF6VmQrZExmcWxtVXlkOHVtVVliMzY1SitLYUhLWUs5YmhKS1o0V0lW?=
 =?utf-8?B?M0U3aml0RDE5OGtaZU5tU3hSU1JuVC9JR1lQOUpqSmxyWWZ0aFE2SjkwQ1Vj?=
 =?utf-8?B?UytCUFpBUVM3R1BrTHZ1MjkvWUdWdHNIeTNPWEFJKzNleklkZjIyNEZKWnpG?=
 =?utf-8?B?bzRyQ1dxQlpJTzlBbm5iSzgrdzZ6b0pseXR1UXBBTE5iYUNjaTFQSHZUZFdZ?=
 =?utf-8?B?Sy83ZVlPS29pRXZOblJ6Vk01SHlUM3pmb1lYMVZnczFKSTUxMGx3Rkp3SmRt?=
 =?utf-8?B?TEMvc1RDS3BzNExadCtNSzNtQ0FJcU1Rd082b1dJS1Qwcmx6czFwa2lEQU9i?=
 =?utf-8?B?QldtZnpmL1B1MDdqS09Eb2RjNzUyY0djSkd3K3E4YUdCUEtHWDVOaHFVd0RS?=
 =?utf-8?B?amhBTW9rMkVRcFpHa3hnYXN3WmVBeGpoU0FnVkU3cGJodVdoSVVISFVlUjFv?=
 =?utf-8?B?aWhSL1NwODdicEdmYWZzMjJiNG1IV3FDVXhySjI4aWVuMDByYTE4aTFRSjk5?=
 =?utf-8?B?bnJHbkVXVXUzQWVGcGI2M3JMWWgrdG0wbDMvK3g5aFpaUDFDYnc5RUJMYlBh?=
 =?utf-8?B?WFk4MS9Bd1BYdzZJT2JvSkFRYmpPZTlVcStYVGRQZ2FLQSszL0hZRWptdlp4?=
 =?utf-8?B?eUxWQXpwMkhtUWRzOEZaTWpJc2pLMHdBTWdRdlBKcTNOMXBUZXViM1V1SU4x?=
 =?utf-8?Q?ezHLuLCEAonNKWr4=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d262152-ba54-440a-1f81-08df5c441040
X-MS-Exchange-CrossTenant-AuthSource: SE3PR02MB9514.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:45:51.0557
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hMLDVV+a0JKrEJXFSSaL/Q2w1s16lPcM6yY6iJ35eEhnoa8wERpl0yrSYuDW34WG1AeZre4uvjRPy9ztkRwh/FrZVENbigpJr0BDZCArucs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR02MB7583
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:46:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253202

Add virtual/sbi to PROVIDES so RISC-V BSP layers can select between
OpenSBI and alternative SBI implementations (such as RustSBI) via
PREFERRED_PROVIDER_virtual/sbi, avoiding the need to carry this in a
layer bbappend [1][2].

[1] https://github.com/riscv/meta-riscv/pull/774
[2] https://github.com/riscv/meta-riscv/pull/775

Signed-off-by: Kai Liu <kai.liu@processmission.com>
---
 meta/recipes-bsp/opensbi/opensbi_1.9.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-bsp/opensbi/opensbi_1.9.bb b/meta/recipes-bsp/opensbi/opensbi_1.9.bb
index 96167f7c73..05d94d0bc3 100644
--- a/meta/recipes-bsp/opensbi/opensbi_1.9.bb
+++ b/meta/recipes-bsp/opensbi/opensbi_1.9.bb
@@ -8,6 +8,8 @@ require opensbi-payloads.inc
 
 inherit deploy
 
+PROVIDES += "virtual/sbi"
+
 SRCREV = "cbf9f6734dd85a982c63e3cb5db7ffe09da839ca"
 SRC_URI = " \
             git://github.com/riscv/opensbi.git;branch=master;protocol=https;tag=v${PV} \

-- 
2.56.1

