Received: from SEYPR02CU001.outbound.protection.outlook.com (SEYPR02CU001.outbound.protection.outlook.com [40.107.44.143])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9028.1797594183485614418
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:43:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@processmission.com header.s=selector1 header.b=vuLMqKi3;
 spf=pass (domain: processmission.com, ip: 40.107.44.143, mailfrom: kai.liu@processmission.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KwrYmvM1w8dEBKqWuFP2l0bAwBs2sIHL1q+siSdqu/j3YCieqlWXGZmLmGHRBpk7zmNKSODoh7R97sxigshpOeuTYkXOYCnyKoQDJZ80K7ddEOTqZzs9LTGF2RWIH731ylCZIQ+bdYbtQle566TvqFKbw9v5PRbMtBGbkBKxzuKbGs5FMX0nZqFuXv1b2R8dvVdAUHXnvnWuWAzB4Deyd5hb7GHyUPkwJ0IZ9Id5D7594WRAUYlQ7kfmKiRt6Xp+WGraYpbjbVtFQ14FWkRTyuWP3J9rMtFZAx4t/PRM46HPoXJmp27dIX48OHDndN8zZa+f9a4m3EdW9hIieXd2ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yrKPHaDuV5rj4t9f+6caMpdWSmfjAzuXZDl6EK1K/t4=;
 b=N5glPk4NtqtSc4i2KqHDPZFc7CBMHGek4KGIY/CwnoEuOFYwQuBC+oBc3w8T2CDqW639k1pL5SQQdq6aecqkhFQ8on9hSLMqan/UDV0I1bmbIvszj5FDDf897w6NwrNmlngB2XhSOx613lqPFe+ZODFY5jcW78+c/yYZMzdeOhPJTWE4RT0DHJHsOlorpE7tg+9QAwK4y2ev/vLW3L2uUEbJWgVXVEwhr7X5jBRGcotIDP70OFkfbXaXFyr650zZ4OLIZ1U6mvEdZUe101i5stVB7k1YKPrTK9oO/DYHl+uKs+x7zEvN51raNqbkynlxQZNP80M78loim/3n9H1/IA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yrKPHaDuV5rj4t9f+6caMpdWSmfjAzuXZDl6EK1K/t4=;
 b=vuLMqKi3y2yTN3GKJpjlH5l7nrqntvJnFhg6lUatNh6J3IQOOQoJKiYm+wFZ5hzpWO5ksmWdLUdCBmCkmsQNp/uLSn8B1Vx4GVim9rBU+aJRKAVh1nvGtPLYZx0H66ckfgDdLcc8Noz/oURoyDTvPC6tquvFP7QAywU2D5ZFPaXNgWELl6dEV+8n4HzzwsKekiZnBql4Hh/A1bxOFljM3WiNJZuyDx+NCzN9t527+0MWjt0hVRyCmTS+IFqeufITO6r5b7STEXHa3sByZ46Tj6U77JhrT1YNQKj018FZbml1UcY0aAMzTcbm63W85ed7AglzYMyS64dKCv64hqQ/Ew==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com (2603:1096:101:335::22)
 by KL1PR02MB7738.apcprd02.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 11:42:56 +0000
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99]) by SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:42:56 +0000
From: Kai Liu <kai.liu@processmission.com>
Subject: [PATCH v2 0/2] opensbi, qemuriscv: add virtual/sbi provider
 support
Date: Fri, 18 Dec 2026 19:42:45 +0800
Message-Id: <20261218-opensbi-virtual-sbi-v2-0-030ff567cbb2@processmission.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32OTQ6CMBCFr0JmbQ0dragr72FY0DLIGKGkA42Gc
 Hcp7t29L3l/MwgFJoFrNkOgyMK+XwF3Gbi26h+kuF4ZMMeTRl0oP1AvllXkME7VSyWNtsYjVeZ
 iCgtrcgjU8HtrvZc/lsk+yY2pKjlaltGHzzYbdfL9X4ha5arJD9jYU302Rt+G4B2JdCzp8t75D
 splWb5Rty6w0QAAAA==
X-Change-ID: 20261217-opensbi-virtual-sbi-2bd24ea5957b
To: openembedded-core@lists.openembedded.org
Cc: Thomas Perrot <thomas.perrot@bootlin.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Khem Raj <raj.khem@gmail.com>, 
 Kai Liu <kai.liu@processmission.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1392;
 i=kai.liu@processmission.com; h=from:subject:message-id;
 bh=T+nFpwfv/a598wiVBJbwtLDpzbdsTITM6IHtUsq0Xe0=;
 b=owEBbQGS/pANAwAKAWBXMZtP2OAMAcsmYgBrJRw+SzkCn0H5dM4/YvlSmpzuE6n7wUGHvAMCO
 WL7juNW4HWJATMEAAEKAB0WIQSYMi7N3rMN+edA/hVgVzGbT9jgDAUCayUcPgAKCRBgVzGbT9jg
 DHQvCAC7On+W5SONMElE0jpoSJkxMeApDkMqztzxn9a11sYuFca1wgws0VcR63N6cMn/OdVbT7W
 +OZ4rWJ5CAcdeIaRN0eMj9VYHm/7awvdspfrZDeayfrykyHKwwOYDGJRQOvkD+gvrl84Vda5bwB
 MWrQ783pV2JpuT2F/w37m8fYYf55gc5JBxKE5X2JCnPilUpEjfQcc/EJHlVJ4aFo9A6BU81TMUb
 EQAp3pdpmdFgoIUBpVWqoPsEZydzMPGFfAFTkItZMUNV+mzNv3txoj/dFKTTrxyC2K5AKx6JnLZ
 9AaY2ajMETpX4F7sn/wPfe39sZMbMEWJ6JbQ1emf7XzQWhEb
X-Developer-Key: i=kai.liu@processmission.com; a=openpgp;
 fpr=98322ECDDEB30DF9E740FE156057319B4FD8E00C
X-ClientProxiedBy: TY4P286CA0076.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::10) To SE3PR02MB9514.apcprd02.prod.outlook.com
 (2603:1096:101:335::22)
Return-Path: kai.liu@processmission.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SE3PR02MB9514:EE_|KL1PR02MB7738:EE_
X-MS-PublicTrafficType: Email
client-request-id: fc65ae31-b4f5-473b-84da-0c4dc1030e3c
request-id: 303b484f-f8b0-4e55-ff59-08df5cfc0f0e
X-MS-Office365-Filtering-Correlation-Id: 303b484f-f8b0-4e55-ff59-08df5cfc0f0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|42112799006|1800799024|56012099006|261009223027099003|18002099003|261026140227099003|261102123227099003|261022115727099003|261021123027099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: I7wtGCsDO6tHGdCN13c/pvBgtgI6wxfs6Z2toFATjIRKOEf7zJX1iO4YXdSAWpcvebtglR0JyvKTb2KwATH30oC9jlU/k6blVTcq0w45MUj0GgkR5Jt0DkvXdEKZVge+1VQfLqPRUDr6ywHwp3Yo3dH7oICIsqtSH84aHXoFZjMX1hDU52MedFTBLZMc1sWzN/2vOo4dWfBNdQ/kBv69qmW3tvKg/glvhDZzm1zt7gjYZo1A5ug+ImvHqUHN2JsdcYZno2P6MqmKX09kmIm/kDkuSpe9Wb0ycyPpt78l50tOXQ1mxQ8s6QUjgaoDIYw+E6X9C1r9JFI+E+4xorahLXOnE7nUE6qLtXI6h5qBsdjhxbOSBjo+mzeo1bmoQHg+j1QA+ukBzv6lc5YzHzm7OqkyQMmTYwqg+B1ZNparFDINJRZ4eRHZTOIVozK1TfhAboBln5pQnFfsCzEky9uvIRxBRvntBR/WsLVSbi8o0XUN1s2QstNcb73E6AfL0JjzWKwqDa3LzVWEqGLP6i6AMS+MLGr6h4eN4wGcpRm4Q+uLorarFgW5acAu94AVsm9wln30c5DTPUdx8FR6NIeiD564fSvDhrFuZjFEvpvOgk2uwDZcvZjahKaaHwU15I8G
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(42112799006)(1800799024)(56012099006)(261009223027099003)(18002099003)(261026140227099003)(261102123227099003)(261022115727099003)(261021123027099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S0tjQ2RUUHJ1NGFhRWVHUmpybVJPTnRKVmJKMVRaK0tQVFdOdGtHa0VLdWEz?=
 =?utf-8?B?aktQcE9tRVkvMTZvRmdtTlJONzlJSEl3L242V2Nsc3VQZlJ0UDV1MWFGQ2gr?=
 =?utf-8?B?clg3TlpFdFc2aHBCdHNxTG4xK2F0eTZ5bG5MN2RlaGhiK05IWFFzVTNEYzZ2?=
 =?utf-8?B?ejRwSG9OaUdycG84RHBCRHFwSDRkbmpac0s2TFBuOWFVRnF5N3l4V0NIY2c2?=
 =?utf-8?B?NnVVMjltSmxHeXlzMWRFdTVhL20yN0lyRlJUODQzOEtsb1pLeVdNajI0b2w5?=
 =?utf-8?B?NnN4VjFGM1lZalhrRUlSNXJXOUlNVWtkSW9NWGo4K3kyRDBoMVoxSlQ3Ti93?=
 =?utf-8?B?M3lUV2ZML2hxMndpMysySjNhcnpkVytQYkR6OFVDY0xmODVFTDJWWEMrWmhh?=
 =?utf-8?B?amxDZ1ZJS2gxY0lTQ1p0MXMydlZmVzJuUE9xY2d4eWdjdGtlODZqcElTZjY4?=
 =?utf-8?B?UU5qV1FvblZOQm9UQVExUzAySGxocG1VQk03NE5hM0ovbGp6RXBUNWdYaVk2?=
 =?utf-8?B?VE5YdUZKZ1I2cXNWZXh0QVhFRmpPKzJrZ3R5cHZsdDJYOGVYV2lUdmxCSFcy?=
 =?utf-8?B?UFU2RlZiQ0ZzZ1MrR1JtanNXVVVIQXZIajI0Z3hTdXFGNXl2Znc4Rmt4WUNi?=
 =?utf-8?B?bG9xRGxYS1g5Q2wwc0NOdVlsYlFmUkU1VWlhbEhobTVlYTBzb2lGNm1EeTlh?=
 =?utf-8?B?NVZYSXlONW1ubjNTazdKRE8raW04dTQzTmdkaDhoVkUvdHVUU3VXRjVJdFJH?=
 =?utf-8?B?cVhrOW9nQVByOWZhdVhjVWFDbFF5dFZaa2ZaT05EL2h6Z3pLQWNjdXJaWUNT?=
 =?utf-8?B?aFQxdFU2ZFcvdDZtS1pEUGd5dytuYWY5Q25hQVMrK2RrUFFUcVVocFFEOUZN?=
 =?utf-8?B?bnpNbCs3T3E0L0Y3VlpOb1J3S0U0eVNPTnJFNmphOW9VenEyYkt3VXR6VUlN?=
 =?utf-8?B?ZUduN215WldWRlE0MndXQTZwK2lOdUlJdUw1TmdLb1phRlFYSzdaMXVlY0hZ?=
 =?utf-8?B?eDdmMHEyeE9FaE9OR1JJRUFZTlRpcXovZGV1TDJwa3pid0VZVHB2cUxZUmNM?=
 =?utf-8?B?cEhhZ0NKQVlzMXowUjA0eGJMMEx6STFJK3pZNmlBaGw2ZUVWR3pDNHBUNlNT?=
 =?utf-8?B?eW9qbE5TNXpLZ0I5ZXBJMThFSUcrVU8zMksvaEZBY1ZLS2hyTkZ5RzhQS09C?=
 =?utf-8?B?VHBVYnhWMXUzUlVnM1B0T1lBV2NnQjdwUlU1ZkhoZzV0dlpBMnhHYUVheEFt?=
 =?utf-8?B?NmU2RzFvdzZETnN4MVYraEFNNEtLamw5TmFEdHZxMGJZbEx5NVVlMkJVODBH?=
 =?utf-8?B?aWJxSWNHWnZXMFZxM1Z0TlhEQzZ4djBQQzAzR1NtdWI3dStLWWViYjJiZ2sw?=
 =?utf-8?B?SnlHQThCOTRWai9LM05tdWhlWlUwS2FnZ2xtdUplckN3bFhHanZRUnAwTnBU?=
 =?utf-8?B?VmI2aFE4bDdhcmZCWW55d2pIdjFvZkZ3M0RoNFE1NHB5dzJEWFJzSlR6eVh4?=
 =?utf-8?B?bUc2REc5VVZyU2E2SUZicmk0dmNaeTV2NjVpQy9TVzNiOHVLWENRUkFUTmlp?=
 =?utf-8?B?eW52UnI0NStYMHRmKysycnZ4MmpibWtxV2ZTOGtGTTdUY1VDejRaQUJaMDVq?=
 =?utf-8?B?RGhpSFdXbXBkYTloSTNuelIrS3pESlJwcVQ2RzRiM3RDZ0FiWWgwU2xBN3lR?=
 =?utf-8?B?TSt5REwwNXFDRzkxWU4yQWdqazJSWUJWUEpDVEhQSGhRNHEyMFMxaDVYWTgv?=
 =?utf-8?B?L1d0NXRrbmx0Ymxuc1pTNU1XUHRuNDU0enpsMzgwNnQvTGFxT29NQ2kyMUFW?=
 =?utf-8?B?U1hzOE0xQTI2ZGhTMFl2dFRyNkNPVVVBbFlVaGx3WWlBWlZqWFAxK01EaDVH?=
 =?utf-8?B?dTgwbFJyc3E2dWxtYTFNWVN5MU9HM01OdVp4Vm95dnp3VGtVQWJBM0Uwc1cw?=
 =?utf-8?B?OGEvZ2lWQXRNR05NSzZyd1NOZnZweXdWbWhDRVA3NG4wcGpvbld3UllqQTJC?=
 =?utf-8?B?a1RIS2E4Z2t1cW1Xa2I5NEdsUitGcVVwcFdUbU1VNldQZE95NlNiQms5TlFR?=
 =?utf-8?B?MEhyZWlPQWRncFZ6aVdxbCtjSFRabzQ0VkFCYmhRVVR0d0x3ekdtR09JWlFN?=
 =?utf-8?B?WnJIV0RFb3ZQYWQ5R3l1UlEvdWphWUlCcmhsU2ZrVDdyQnhjNk4rblEvNXov?=
 =?utf-8?B?YW80YzYvbDhYMTNpOG9rRUhKQXhUSGl0cHlBZG5YNUcvOEUvbEpxdzJwSWVH?=
 =?utf-8?B?cVRNMm5Da0FkdS9ZNm9MRXNtV3Fad1VXMnl0WFJJMlUzdEhxVWJtRXB4ekF6?=
 =?utf-8?B?VkpqR1UwcjIyZGJmSncyQjNkRC9EOFU0eHhlVkpZUWVGZ09JVzJFUFV4Y0Ri?=
 =?utf-8?Q?+b7mKwj+2QS4wubc=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 303b484f-f8b0-4e55-ff59-08df5cfc0f0e
X-MS-Exchange-CrossTenant-AuthSource: SE3PR02MB9514.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:42:56.4747
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8Pdz49foV9C/xgsoijS1RAp+Wk8fvAajEWzGva4MtiMW6+/LcjPq7Shn9RvIlKq1HUdIwGSTmAWDRmCU6bEdS0l041iZCTDWoS7mQ4cb/Bg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR02MB7738
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 11:43:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253288

Add virtual/sbi provider support for OpenSBI in OE-Core so RISC-V BSP
layers can select between OpenSBI and alternative SBI implementations
(such as RustSBI) via PREFERRED_PROVIDER_virtual/sbi without carrying a
layer-level opensbi_%.bbappend.

This is needed for the RustSBI and Milk-V Pioneer support in
meta-riscv [1][2]:

- Patch 1 adds virtual/sbi to PROVIDES in opensbi_1.9.bb.
- Patch 2 sets PREFERRED_PROVIDER_virtual/sbi ?= "opensbi" in
  qemuriscv.inc so qemuriscv machines have an explicit default provider
  when layers providing alternative SBI recipes are enabled. Change
  reference of opensbi to virtual/sbi accordingly.

[1] https://github.com/riscv/meta-riscv/pull/774
[2] https://github.com/riscv/meta-riscv/pull/775

---
Changes in v2:
- Set EXTRA_IMAGEDEPENDS in qemuriscv.inc accordingly
- Link to v1: https://patch.msgid.link/20261217-opensbi-virtual-sbi-v1-0-f032fb6d8551@processmission.com

---
Kai Liu (2):
      opensbi: provide virtual/sbi
      qemuriscv: set default PREFERRED_PROVIDER_virtual/sbi

 meta/conf/machine/include/riscv/qemuriscv.inc | 3 ++-
 meta/recipes-bsp/opensbi/opensbi_1.9.bb       | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)
---
base-commit: 2351ed5c6d4cfc44f3501a3613f99a195bc13ebe
change-id: 20261217-opensbi-virtual-sbi-2bd24ea5957b

Best regards,
--  
Kai Liu <kai.liu@processmission.com>

