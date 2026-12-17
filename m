Received: from OS8PR02CU002.outbound.protection.outlook.com (OS8PR02CU002.outbound.protection.outlook.com [40.107.75.119])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20952.1797515158330418733
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:45:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@processmission.com header.s=selector1 header.b=Ksv6EXD5;
 spf=pass (domain: processmission.com, ip: 40.107.75.119, mailfrom: kai.liu@processmission.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jpVdO/E+4iYhXMDd8k6uM5FtMfYXNL+5KPAjVzSrmb95oZ+BYDK/Pu0c0bssJ1s94UuVgNyjr9iCuFTICGGLUyDOz9q0TzWBCs2IRW85Z/IWyO9IeiyZTlQzLpWLBUyTEpwMeTNBh159RKxzFKbJP3gZdNV66tbMLePzwIzXCeVPEHYrk3/0G0qlcWkuZ+Nm2Eu/tybMBD2RmE7Y2GTXV9K9B6I60tfYgK/lwHwy60MIs/zN7SwD7c8fT69OUAL53OK02g0z80fNRNlC5JiDUzR2rxp+3qOKznAyi/JR11p292B91icU1lxnP3ochfZq79fL9LLEZXTPMPiUdIwoqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0szE+rF0Zk9IpB1dsqcmJ5VOATwgYvdS5T0lkldihk0=;
 b=NX+xfyJ7iNnCU7HE8maK00ErwDxfXBnlPpExCGd0nJyJPVIVTuVxCOmDhygYz/jvsYTgiGi8vD6yeFLoVHDX9fFvzoTGrQlXagJ6qzeEqnn50buJD6vD6v/BR27BDTGehlhcMW4ahWYoBuYjq2QwrhsEEnHkoLogsDJ5a7SFtQ5aYa6r8Dlnw+l5m3oQ5cRpTz/sSxyIieXj5D16CnLVLw2N4L6M3fDd4UdFYqOyQQWLW53fJ5J/yl3mU1EYG/EC2rf+PbkS7UkvNOpuxpEJp96FNrKsceHmvVSFIdo4kVURS47EpG7JBE3LoX5rSVGU2pmAqW/ZcXK47/X4XRU95g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0szE+rF0Zk9IpB1dsqcmJ5VOATwgYvdS5T0lkldihk0=;
 b=Ksv6EXD59Xk3pS7+dscyBVlZO12GuEw1DaAQRxb4g2c2aQVMiqLFEMGmaWdnYS5Z/ZaaK2pluS9g0GAOC+ICCpxWw9aEMPPA+qfxt1jXy9J73qhzgysFOv6Gm3lQyoEhEOC/rpEKYSMjfNtWmoOh+NvbpIKKPB0spC4YE8Sp0L+/uA5sD67OLyTFW1hTWWbUzPFqP8weXqLmOCIOQ/+TmwjzFU/6x+Dq8iZXYt7LbCkeSvXnL/dhgRqObs2BEyNwcyEAtBvfvBpg5fWMROOsZHU82zQ/CS8QxPk1U7PU1G88JslmpC+ApnOVsj0hZk/PnYhqhrK28kViwLn1eqfe+Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com (2603:1096:101:335::22)
 by SI4PR02MB9699.apcprd02.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 13:45:52 +0000
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99]) by SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 13:45:52 +0000
From: Kai Liu <kai.liu@processmission.com>
Date: Thu, 17 Dec 2026 21:45:41 +0800
Subject: [PATCH 2/2] qemuriscv: set default PREFERRED_PROVIDER_virtual/sbi
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-opensbi-virtual-sbi-v1-2-f032fb6d8551@processmission.com>
References: <20261217-opensbi-virtual-sbi-v1-0-f032fb6d8551@processmission.com>
In-Reply-To: <20261217-opensbi-virtual-sbi-v1-0-f032fb6d8551@processmission.com>
To: openembedded-core@lists.openembedded.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Thomas Perrot <thomas.perrot@bootlin.com>, Khem Raj <raj.khem@gmail.com>, 
 Kai Liu <kai.liu@processmission.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=821;
 i=kai.liu@processmission.com; h=from:subject:message-id;
 bh=Z8+j8P55qET4yScqIOgrmU+8MaMwBOt6qsX+Zbo+D7c=;
 b=owEBbQGS/pANAwAKAWBXMZtP2OAMAcsmYgBrI+eMarBLpQajJlX7Ua7HCGGVji8qb/YuthU85
 UHR69o/gk6JATMEAAEKAB0WIQSYMi7N3rMN+edA/hVgVzGbT9jgDAUCayPnjAAKCRBgVzGbT9jg
 DOXFB/9+93shJ3rDVIDX1eFvTpbDtm+bLAUCk6Sn9PO7P1++ZvMHrk2Yf29z7jf3lvCX6OP1E53
 0eIa3V7Ka8LIIfAR9VyUtHMO9F/9i57Xz0/tp0de5DfY2Uo0VMkvYbLBBLyJxMZL0ERKu4Pk5nF
 AbEGJR99LKA8hY8b0rMwWmsHA+mhNKb9ACtZCF+ZC8o60erYYGtkeozlbSJodrthVD7OUwFACHO
 DfvDM47z1v6aZbWl8hRW00Saj8LgVs86YC6Wh0GhjF0jN6tydL4Kj2uymIvr679t49EF40pLYGU
 i8rGw1oZV/ADAxVRjvmpyRl41asvHxWu51bDi9x4ayIChXX/
X-Developer-Key: i=kai.liu@processmission.com; a=openpgp;
 fpr=98322ECDDEB30DF9E740FE156057319B4FD8E00C
X-ClientProxiedBy: SEWP216CA0068.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2ba::7) To SE3PR02MB9514.apcprd02.prod.outlook.com
 (2603:1096:101:335::22)
Return-Path: kai.liu@processmission.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SE3PR02MB9514:EE_|SI4PR02MB9699:EE_
X-MS-PublicTrafficType: Email
client-request-id: d54565d8-d7dc-4348-9a66-549efc194c62
request-id: a43958b7-986c-4136-d4bb-08df5c4410f9
X-MS-Office365-Filtering-Correlation-Id: a43958b7-986c-4136-d4bb-08df5c4410f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|42112799006|1800799024|56012099006|261009223027099003|22082099003|18002099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: dZCGWkzh/YR6UieeUNastZlf753gtJ0YwzIfDM9IJ+OZTyIQhCOV6xR/kaKddrfamnzKE8Ny8bOTAvVq1M44OREXfFKfJwH4jzx9tFHgf3mfpRnZuZHpVoB+5y7eWT90fNkxokMm88WBj1GqXXMx6TCg3QdKCHwZS+0dRHx+2rLVfCCxcnBFk+3i+jjIhPmjWSb9gWm88BJnHXdvsYneMo0SBImuemKEDm8D4VsP0p1+PRGoG4kTG1DMQkusuB7A/5kGZ185s4Jk7l1Spb77q4JyYEcto3Q3UsVbGEAPrVYJQzFLLlGzX/87Zg2d9pAdX7O8xzzHVkv57a5Vb1pOz0IiZqmMFGyugllyOPZTC/qhf7gXkZTZ02STuIH6DFVIGtjqe7M+eE70SNB3OmN/c8trZWLSOYR5XZkBpO/eNia4RqTTygB4C7kfVJBWWePrZ/gRDKnxVRdbcFcwl9bmZmr0kTSVmvq75JYbAfbulNe6Q2lLqAT0EZsx33hHxVhajddC/I2MLeQvVFUvWMRCwnhLLBSoK4s9njvaReIQnYTPutNtEDBPeECtQevzepl48yVFCvt6Uts6pWBWrMRtZ7feY63ruRteb5hPXf3su/kpAQaS8fkeJnBlHa7Fjp2uwru/p/4JeAT5NxQjTpPFoBOyJgr3QRO3+tbzp2GwXs0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(42112799006)(1800799024)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bnFiSUw4UVZ0MHNaNU9ZN29qUGtVYWJkL3VLdDV4WjZIQXhka3VGRkU4ampZ?=
 =?utf-8?B?UmxoUlBSMHl3RXRNemtFclNyUVpCWWN6MUErZmdlV1N0ZFBvN2xiNDJsVDd1?=
 =?utf-8?B?NVlFNEt0eStCcDY1MUM4Q25OT3ZSYzJxUEZiTWErd2xvMU8wWXhGWE4yK0FJ?=
 =?utf-8?B?L0RLRm4rdTNLM0FTcTJkcHR0K3pLeGVoTmNMT2p3WFBwSXVuVXlFcmpkUVlp?=
 =?utf-8?B?Y1h4QXZUdy9jZ0NRT1I4MnYzeVFldmZqWHNHKzBSanU4TVUrRGw5SEVDdFpL?=
 =?utf-8?B?UjFGRlNTMm0veFlzWlZEVjlQVU9YYUVrekZ2TmVXMW1GSDdraUlnVXVpcmp2?=
 =?utf-8?B?NjhhUzN5cVpicW5ORjVTdzhzUDIvWUM1UWRsN0NueUsyS3NTL2VYUW9aWXB2?=
 =?utf-8?B?anlmbmRMRDZQYjRCS2d2cmxGQmhEN2d3c3RsRzQ4R1BCcThWY1ZCdzdDTXlh?=
 =?utf-8?B?V1dXQ0VmQm1ycHpKaEd6R0RKWmNvblErUitTRkxQN2Jna04xKzRVSDdRQnVK?=
 =?utf-8?B?cTljblBncm9NZjJWMGliZFpFT0dXVnM0VzVFZDhHZDlXTHBsY2FBcDhjUDZ2?=
 =?utf-8?B?M0pBam05d2FNYzdKNGI3UWl2Z09xd0dIVnY3S2JoQ3dYM21IYnRKSTNQV3By?=
 =?utf-8?B?TTZDangvakIzSmpTN2JKV0xoYkRSbGN4VTNEZHQ2YWxrNFEzT2ZybHBPVWQw?=
 =?utf-8?B?RUVMZkZaSzI3c3ZVa3dlTkJzVnVmeXlORXNOdEJibVpJVGk1RFhSVWNRaS9i?=
 =?utf-8?B?MkdGS0tLZk1ObGdSNUxMU2V1Y0Jwa2x2REsrNWdnL2U4NERGcTRzTDdsbmJy?=
 =?utf-8?B?SjlhZlJEcUltSUFEdmhXRjd6M1JvSGx2Nm53ZHF4bi9oMkhpZktjb1FISHhR?=
 =?utf-8?B?VXlCK21PMVRld2lwaXBuSUY5bU45OXVTYUtmeTJmS3VyaHRiQ1B4U2c0UkMz?=
 =?utf-8?B?RDRqK1ppay9FMThYZVdNWUQwV3hqUjhnZHZiUk43MkRXemxWWUx3TTRsTEhz?=
 =?utf-8?B?Qmt3d0NlSzhJN2ZmQ1QrOFhQK2o4YkpvTGxmMUR1WDdCeVBzaDdncE1laHVq?=
 =?utf-8?B?NjRKSmFYSGpLMHpPUEtGSlJ5R080NVFjTWYweGppNUZwa2lQZ0YrN2NkczVo?=
 =?utf-8?B?RzlHak1yTkthWmJla1NsWXZrMjYzSGs0WmFPWkQza1JsVCtwQXhrL1lXSXE1?=
 =?utf-8?B?aXZEdUlyTWRmakZjQ01qYVEwbGRpUllBMmlBbWc2a0tqdG5Kd1NXdGp1cXo4?=
 =?utf-8?B?aDhyV0taNXVJazA1TlMydyt4Z0UxK1R5dmh6RjczMTVJeDJNRlNZd0VhZWh0?=
 =?utf-8?B?Zy9mUkJwUllWUGhVaHdVcVlRd1pDcGF5SHgxWVYvRnA1NGEweGJacmtWZG02?=
 =?utf-8?B?RnRVZThNTTdVUGJ3U2VjZHBiQVRoWFpaMmlHMTRRdTVJWVRGeDNSM05YNVJo?=
 =?utf-8?B?eDUvRTg5WGs0ZEF4WlZ5dmphdW1PQmdwaCtNcFJ1TFlKaU1LRXpadHh1SDkx?=
 =?utf-8?B?T01PRlhWTHhEWHRHQU1UN0NjdTFCNHJQejIrYSsyS2tUQVJ1eUtUOHNvcG9t?=
 =?utf-8?B?Uk1PRVBLenlvOWVtNCtLYlVrR0t2Y3oxaHQ5eERsa3FtOHQxay9Jbjc1L3Bo?=
 =?utf-8?B?cks3M3dWQVV3cTlwN1hrdkhZazExZ0hlb3MzS0F3ZEN3dW41K0hMWGpYMWVH?=
 =?utf-8?B?aGFJemdPdHdEZDdnYjJsVlRoVmtQb0RQVWp5OGV5MGJCZE9lb0J0TGhvM3F1?=
 =?utf-8?B?YVFkNnZFaTZCcFZNVnhvMWlDS1FRbzNzQlZGVlZSOWk4YldVaUd4RUZUSmJE?=
 =?utf-8?B?UHo0M3JsTGxtSzZlUUFjOGlwRS9zQm5aWjRLOE9nSEpvd2pYQml2QjBmUC9a?=
 =?utf-8?B?YVFCb09ZTXlIRTFMQXNtbDQxclVUYVdqTzJWQnBkd091bTJWL3lnYWxMbExa?=
 =?utf-8?B?UmhyS1orSnV3aHM4ZEJZNm13TWEzMzdPRXovV2lUaldLRTJPSGNlc01MOXJj?=
 =?utf-8?B?aW4zb0JnU3BEWXJwei9xVlIrQ3FSMUFyQnFSejdMZE1Xc09EVDZ3bDU5K2tk?=
 =?utf-8?B?T2lyWEFHNFhlR2w0dEJoWkhjZ0tnSDBzZ2t5dFEwaEttVHVvNGdzSHJzd0hH?=
 =?utf-8?B?SmRYWHlSVUJ1SmxySEVNNFpYQnIxRi9OYWJDWjdvRi9tM3dXZnBLTVFyby9z?=
 =?utf-8?B?dEFMMFBhQWx4NkVVaXpXT2tGdDNydlR3R0VyejlCbFBjQzJCbk5Uakp0L1cy?=
 =?utf-8?B?YkRSU1hDRmpibEVpdEV1Y3ZqZ3RRVmt0VDBiVXhBNGwwYW9JTnNmeEhVV1Ni?=
 =?utf-8?B?NWovbWlBY3JBMDZESmJnRzlLdFAwVEJJd3dJRktXWFFMa2ZlN2ZUL1lMcDA5?=
 =?utf-8?Q?wPlbbKMP4hOUjNXU=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a43958b7-986c-4136-d4bb-08df5c4410f9
X-MS-Exchange-CrossTenant-AuthSource: SE3PR02MB9514.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:45:52.2722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sHJlCwYmCr1I0WODAJL2nPEBNOOJNUduWqGovGrNtZn6OvQ6Ue2MDTPYphHn/CAoxMK4OOYo8xFYGuoH04i7/W1iVq08z+2/64CgTqkefLM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI4PR02MB9699
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:46:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253203

Set PREFERRED_PROVIDER_virtual/sbi ?= "opensbi" in qemuriscv.inc so
qemuriscv machines have an explicit default provider when layers with
alternative SBI recipes (such as RustSBI) are enabled.

Signed-off-by: Kai Liu <kai.liu@processmission.com>
---
 meta/conf/machine/include/riscv/qemuriscv.inc | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/conf/machine/include/riscv/qemuriscv.inc b/meta/conf/machine/include/riscv/qemuriscv.inc
index 5b9ec6b026..279cb78c42 100644
--- a/meta/conf/machine/include/riscv/qemuriscv.inc
+++ b/meta/conf/machine/include/riscv/qemuriscv.inc
@@ -1,4 +1,5 @@
 PREFERRED_PROVIDER_virtual/bootloader ?= "u-boot"
+PREFERRED_PROVIDER_virtual/sbi ?= "opensbi"
 
 require conf/machine/include/qemu.inc
 require conf/machine/include/riscv/tune-riscv.inc

-- 
2.56.1

