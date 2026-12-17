Received: from TYDPR03CU002.outbound.protection.outlook.com (TYDPR03CU002.outbound.protection.outlook.com [52.101.127.97])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20951.1797515155328834506
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:45:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@processmission.com header.s=selector1 header.b=QrQAmKIp;
 spf=pass (domain: processmission.com, ip: 52.101.127.97, mailfrom: kai.liu@processmission.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RuxiGbXuhYHuywTk4iZZv95JxqyvjSpoonXZ+oWBtyk8JTXiqmOF3c5VdtutwIw3qw+BpkyfDbLji/kx9GHY1aewBvbP9dAPuSnwdlWBdRUucIoGWCFTBMu+qblPn+YeCteI/j9w7a10HS8AqmIS68wjiTn2CSzzHFcdxnFhqe0ikDUTys0YZ6lQEcltC6O7ZFH2xMtq8Ls3JiciS4FtJURNZfAp0maKyp9/bXMeSup+py1FcJtogsb4e597h3pFusYakxT6z3bsuDthcxBVYjBH/CAG3fL/gz/YYXP2wKnUeskODVFGGeE1VzPlCN/+KQyGEMRLB4CX5G6uXv7/FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+mPNvmLT+jmqNW+7OhUxMXBB4GBrJ0DD/6DVLklByN0=;
 b=OeCNioeRWqw9NFcWrxThQrZPGMG1/CF1p4CZmpA+pgcDEla0fMxXtu89JUFhVqzQSPuzxgwfsDRlDXTbawY91zgv8yXkyg42Hn3LLy4l2ZLIuPSNnQBRQhDgpYs8hJQtjOep8mqVy+Y07mcJvM936+0Fu/IEL7KvTehpM+GdPTO9Of7CwhjIFTcBVQ+xqLXFsAyKiTb7QIe+QQhqGyncv0mMY2NhLxpw3b0mLKLE+HpbM2ARodhAy2wWlGWuWFNWyH4KwHVSphzzifpNhK/KQOzFQjcLwg1mF9ty5GW1GMTSxMh+O5LlfZvJvjtKv1iDALBsE/bQZmuBSqJUTvnI4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+mPNvmLT+jmqNW+7OhUxMXBB4GBrJ0DD/6DVLklByN0=;
 b=QrQAmKIpJ/eAmYal6nd8Mn+4cUPoHiYdBu4ddHO7a+tH7eC7y0RvzCfPCrB68WJ7mcKRipoTl3EPGk6/ZEqQU1jFx94tUDmSAT0D3UHiOID1E+ZOFxY5A7H+OSK8MSmUCvlGM7zcKv3t4CdZR7RD28F6zg2w2Ftfhj02yiaZZ0VrTRnbpV7/aVLcGBI9WN2r6SAj7JvskcggIrxYJGjpB8eEBo+6iMBFqqBMcw7kFifAzBEC+VJm+aIFiWXJhx1hnU109bp9k0khHXUYCMSNtQFW4pybzy8HZZcPMJoDdVywvdvd/y0nUoNFQTz/JuKnsMerjOmpP5fxSlIa/pXv1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com (2603:1096:101:335::22)
 by SE3PR02MB774769.apcprd02.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 13:45:50 +0000
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99]) by SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 13:45:49 +0000
From: Kai Liu <kai.liu@processmission.com>
Subject: [PATCH 0/2] opensbi, qemuriscv: add virtual/sbi provider support
Date: Thu, 17 Dec 2026 21:45:39 +0800
Message-Id: <20261217-opensbi-virtual-sbi-v1-0-f032fb6d8551@processmission.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWuiE5fwKmLRMhiRkg4iEe+u2
 J1vcf4LhDyTQBVd4Olg4cUF6DiCdjRuIMVdMGCCuUZdqGUlJ5bVwX7bzazejbbDlExWZoWF8Fw
 99Xx+1br5LbudqN3eFNz3AxDio1x3AAAA
X-Change-ID: 20261217-opensbi-virtual-sbi-2bd24ea5957b
To: openembedded-core@lists.openembedded.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Thomas Perrot <thomas.perrot@bootlin.com>, Khem Raj <raj.khem@gmail.com>, 
 Kai Liu <kai.liu@processmission.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1132;
 i=kai.liu@processmission.com; h=from:subject:message-id;
 bh=2x2Ihs+hAgY1vrje+dAmwWpYvlN6U+ZDR24VHn6XxjM=;
 b=owEBbQGS/pANAwAKAWBXMZtP2OAMAcsmYgBrI+eMUSCQSSmqDs/5buFXU6wCGRFtNcCx4W3rA
 e6hq74zmSqJATMEAAEKAB0WIQSYMi7N3rMN+edA/hVgVzGbT9jgDAUCayPnjAAKCRBgVzGbT9jg
 DI+QB/wKDfUYjWiU+b3V7U0FDubvuUy5a2SealvxGferAWEWmplaN16squePrQ/LoI0Ora500zG
 Dlm1Dz/fHbxhBEahlymluG/jtx+dyRZ9FAF2LQW+Q9hWqp3PMRu0s0/nfmo9bMRJue/IZTSJGut
 cTgh1adf9q1NOFh5T8sOq4EYyw1uXLcye/ByeVvF2+mrOUq/ycqeGDVzrMbwecFGMhpsr0aPhPr
 j527KpcTpyCy9sTMkHmtCyqf2+b/FAWG8o9+2cIzQFM4q/CdOfrhmuQFquI4O4QfmWb4WmXwXHE
 56rNpALyuZwBr00o0P1EhphxzyIEkTqr1D5bnDSnIE23Pags
X-Developer-Key: i=kai.liu@processmission.com; a=openpgp;
 fpr=98322ECDDEB30DF9E740FE156057319B4FD8E00C
X-ClientProxiedBy: SEWP216CA0068.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2ba::7) To SE3PR02MB9514.apcprd02.prod.outlook.com
 (2603:1096:101:335::22)
Return-Path: kai.liu@processmission.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SE3PR02MB9514:EE_|SE3PR02MB774769:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2bb59848-6bf2-4c1a-bbb8-c90d510db11e
request-id: 5e6ccb77-53b3-406f-d9b4-08df5c440f88
X-MS-Office365-Filtering-Correlation-Id: 5e6ccb77-53b3-406f-d9b4-08df5c440f88
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|42112799006|23010399003|366016|376014|1800799024|56012099006|18002099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: okjjwIpNWZf8pK4koDtW9iPAR0rQWYkMHQbK/Fys5Zhwgmjbp/TaBIcC7/fh4ZtEwkHiuJ0KKlCnP188TfBF5CBCt7La22QA54G1x9UqBeGlJEzYEMvc9oAzgqyq7JjSWwa+ZTTYklK4M53h7pRr7vqJ8GYHi/AroiAEUAWwmWXXm1A5OyTKkmXblAeSvYsurRvgEjwJJk+fy+x3tw3m1K2cE048hMVPoTb9Ri3f8CqwTOOp1k0/bEDNZITQ00iOU9gbe7sEFYZDIe3wZOw3jn7rUtxeUbxnVzYjcZG1MHVq4WJn3C7JCPQOMB+WKOED/cuiIFFJsgEMqTqYV2Ik6wdDIFp8+FXeN6IHeaIEwAZnkcl4UMoDrZi8I97aXwKl67zQAQ5Hi6mxJaEQ31JQf73oVhgNdbCn3bcQq6GIzZcCdF0H2Ytr02Hn/xwwG6aecSkUe5iarXJNeeX3F3+SuKrBZuMzKVPZFbTbeE0ikLSlpBBL6nXKgHiSirjt4sKhaGZoY/D0FHVgCMh+7KfutQt7QrVLI1Y82d5+jcMEGFMqv8ybqW0zawiA/3ndVrUACY55ybWCGCR4y0H/kh4EyaO6aOMERfe4Mkb9n+HYJ8ZQ44NJAkQGLQK7l2ItRPrbEwMhIkUZeG0vTUzzlBU0kEqNH94lKCWuiyQIiXMcjyU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(23010399003)(366016)(376014)(1800799024)(56012099006)(18002099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L0ljbUp0OWlQaWR1QnFzNGRMTjh6MjZxSHU0TzdpSUdKWEhPRXQwQXBaNWlr?=
 =?utf-8?B?aEdCb2hqTzdFR3Q3Umw4RjJBQkNNZlNpZXdLS1lockZBdVp1bWZhTHFSMHRq?=
 =?utf-8?B?eG54UExycU1hK2xwbHdVcElmOEVpQUFaeDV0L0JMb2t1TlZybWhGcU9LZ1dN?=
 =?utf-8?B?ZVkwMWVxMWFGclhRTDRSSnZqQVpLNnBEcjRHZHBTNUNmdCtsNjlSaDRMVEVH?=
 =?utf-8?B?NGtJVzJlUkFEN25JRDhxR1N2a2hnK3ZVREFjR1ZrNjBUZXd0TUVBVkl3Y0Jj?=
 =?utf-8?B?azZZYlBHdEpDY0Rzdlg3bmwzTExNa2FZeC9XbEpOeGwvb3JoS24walQzd2ti?=
 =?utf-8?B?WkNQdjcyck44QzgrOTdPRHVNQUFXbXNlanFkTzJEeHoyUFdmbmZ5MTBiN1FM?=
 =?utf-8?B?TjhuRG1FcUc2VzM0TTMyY0YvZGNLWlFpTG9nNFVBakUzTXphM3d6ZzNVcWxy?=
 =?utf-8?B?dmlxcmtjaXRyclhzVk95bFZrYkxMR3pRZUdlUkxQczIzcmxrV25Hb05kNU5x?=
 =?utf-8?B?NVVVRHVZaXIwbVVUQXJKWUdJRWppQVdWeTVqd293ekJIM1dCZys3WTlubWNR?=
 =?utf-8?B?R2FkeWw5eXVWSzZ4NS9EUnM3bWM3aWN3N3RNMVprYndNd2taYmNpTTV5L1NR?=
 =?utf-8?B?MnphT3diUkNLZXJhLzRRZjRJRWhzS3d5L0swalEvNXd4cHRrQnR4QWg1NFBo?=
 =?utf-8?B?dUd2WnV1cWluVHdDK2NkbTJtUXI3L1RwMjdnQkRTS3NvOXNkbjE0WFBzcHN0?=
 =?utf-8?B?MCt1NUtFdHJNNE56bzBhYnJ0LzdjRy84L3hIdmJoL2dUZTJoWDFVQW11OS85?=
 =?utf-8?B?czc5dWhNTWRhVUVVYWROWU1ZUm5sNm5iOE1IaVYrRVFVNXdEaTNLb0RXV0sz?=
 =?utf-8?B?WkJTTnVGVzdCeEpTbkZKTUl6QVNkTXNEWXZKcXFnMjdKaFNKVVQrZUZWZXdx?=
 =?utf-8?B?Z3BjdElsUk9kOURmenBNUGlrdGJwaytFTmw1Y1RsSHoweTJYYUtuUWhPSW1R?=
 =?utf-8?B?ODFTQjFHN2htTVhUMVc3Sk9iZnZuRE5DbkVLdDRGTEFPSFZlTVMraEVHdjdk?=
 =?utf-8?B?ME1qd1BTeGxwUWdGRDNQLy9Sbk1WT0tQSjBuZytBeGptczUveGVRSm1vdkNP?=
 =?utf-8?B?WlJGbk5aTEluNlhpb2d2Z3RyZVAzeG5qRHVtb0o0ejlnQmdjVnFBa3ZSR3F2?=
 =?utf-8?B?VFcyL2FXTi9Jb21OVmlkK1VHUkI2bVdwdUluTXNxa0RWODBLRWV4RW1jYVlL?=
 =?utf-8?B?MDZyQVRKTjBNL3FzQk8yc3oyakxSNlNyc3hqQjEwdmU1ZVBhL3hkZll4N2tH?=
 =?utf-8?B?a2g1RGxQRGtHSlpiTC8xUlB0OWlCYUplcEI1NTdZa252YUF2bFlhUjFYeDlx?=
 =?utf-8?B?WTdBeXhyMEpmbkx5UVV5eDRPL2Z4SU5aU3k4SUw2cmpoRU5jQ0JJVW5VaEhZ?=
 =?utf-8?B?djNoUDdtU3pKeXJVZlY3SHZKbUNEY2o4NS93bytpc2hnM2hZcTdxb01ESGNI?=
 =?utf-8?B?ZXVubHNyK2Yyc1BpbDFUYnhvdXEyNkhjSHNDb0lPWlR6bENBdlRsdmhGaXB2?=
 =?utf-8?B?eDZLS2gzd0VXa3RPR1AvRlFuVXpKREZGcmRCTS9WSTdJUlJFRHBuelJkd2Ns?=
 =?utf-8?B?NXQ5UlRaQjhRYXdmZWRKYkdhMGVoSWlXMnlTOTkxZm95NHIyeEQ2QnV3d3lm?=
 =?utf-8?B?TzhoRFBFdXN2QmN1QVNYNFRxQXlvOHJSMmZSdHJLWWFuSklQdUxsbXdwdkxp?=
 =?utf-8?B?dFIrL3dkUWhLcnBVWjhKUWIydHVhbTJEMU9zTVk1S20xazRRSHppcGd5M1FV?=
 =?utf-8?B?VHN1VEJrZktpQm9iR0RabGJTVlNIeGRiWnJKdjB4aVZoOHVBZFhVcDU2aXNM?=
 =?utf-8?B?NEdFZ1VIc1pUdUlDMTRlMFRQWHVvWWxuQUFkczd5Qnp3anI5ZytpNGVtVlJ6?=
 =?utf-8?B?dVdJZW5vMW10cGFYV0d6Unh5Yko4YlhZcXFYcTBTZ0VvaXM0SEhWWE9DeWxr?=
 =?utf-8?B?aldWTTVBWkM0aGJJTExUKzNBaVR5RFRtSmNISDBuMFZaU1h4R2JObTlkeEpG?=
 =?utf-8?B?VXdhSWVDUlNSbFRCMjZybXM2K09aRGQ0aEdoNzRHR3hpbUxESXc2TG5FbHFW?=
 =?utf-8?B?bDNYOTNzL0JkQWRRQWJKVDJFNzladWN4Zm1VUGJOWmZEUHFPU1F1b1FEWEcx?=
 =?utf-8?B?dnRXb3c1REhBd2VuMjNFMXRvZ1hWYng2V1FjQWdpRytSVHVjY1pWODVjVUpl?=
 =?utf-8?B?RnFKSFIrQ29La08yWWZmeGUzVHhrWFVlTWV1UkdZcGJ2TkZtK1ZlU3dBTllR?=
 =?utf-8?B?cXhtUmdxWDhKWHE1dzNlcUFYZTJ0WmlQR0dYNWcvTDVMMFFPNEtOSmVtb0lz?=
 =?utf-8?Q?Fdb+eO+z08zSpEl8=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e6ccb77-53b3-406f-d9b4-08df5c440f88
X-MS-Exchange-CrossTenant-AuthSource: SE3PR02MB9514.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:45:49.8496
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9D9FO76SMalqiWodiwAqSlum+YBUv/tfMBEhS08BIOrQlKVLGWdgw9NZiIXmAY7WfLsJpuI1m9X5Phh4SNJSLqvLd7nXcrWY2FM61/DH/DU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR02MB774769
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:46:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253201

Add virtual/sbi provider support for OpenSBI in OE-Core so RISC-V BSP
layers can select between OpenSBI and alternative SBI implementations
(such as RustSBI) via PREFERRED_PROVIDER_virtual/sbi without carrying a
layer-level opensbi_%.bbappend.

This is needed for the RustSBI and Milk-V Pioneer support in
meta-riscv [1][2]:

- Patch 1 adds virtual/sbi to PROVIDES in opensbi_1.9.bb.
- Patch 2 sets PREFERRED_PROVIDER_virtual/sbi ?= "opensbi" in
  qemuriscv.inc so qemuriscv machines have an explicit default provider
  when layers providing alternative SBI recipes are enabled.

[1] https://github.com/riscv/meta-riscv/pull/774
[2] https://github.com/riscv/meta-riscv/pull/775

---
Kai Liu (2):
      opensbi: provide virtual/sbi
      qemuriscv: set default PREFERRED_PROVIDER_virtual/sbi

 meta/conf/machine/include/riscv/qemuriscv.inc | 1 +
 meta/recipes-bsp/opensbi/opensbi_1.9.bb       | 2 ++
 2 files changed, 3 insertions(+)
---
base-commit: 2351ed5c6d4cfc44f3501a3613f99a195bc13ebe
change-id: 20261217-opensbi-virtual-sbi-2bd24ea5957b

Best regards,
--  
Kai Liu <kai.liu@processmission.com>

