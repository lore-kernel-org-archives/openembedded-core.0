Received: from OS8PR02CU002.outbound.protection.outlook.com (OS8PR02CU002.outbound.protection.outlook.com [40.107.75.132])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9029.1797594184673179282
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:43:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@processmission.com header.s=selector1 header.b=fqNVpDSw;
 spf=pass (domain: processmission.com, ip: 40.107.75.132, mailfrom: kai.liu@processmission.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZVMiwpWYVZX92x/7zZ0DXjlYtNoY6IZuV1pzww1aZvVwPVv4bCFtE03yN+6o7/5FKKOoFC03yWKAzB78luflXK2r4LzbazqjSD03F1Esqo56ake7YO6re48IWVmM9o1dWIzyFFojPhk3dDS2KgBhtZ9BlAreZXNxnTz/bbSLVQg7LKLqo6g9St0lGlFoIvAz9iVT8CPLaYSoi0EUS1ZmKoiKX+TqsJtkJ3FPVnpzXZh0SFy4IBzZAMY6Ehmzb+l8cDz1hfipKkgIzGaX3QaYM7Ct0GK1P2tFZ64FykiVpsyeQDzx4mzvOYOcaQW2lVODxsCZNRPxAljAKW3WLWggjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F1F+AXxlVGLKr5HkWWPA5SUPCMtAVdX3pMgnGrWTUhw=;
 b=Ye2O08pgDlaXZdX8ErZdPQM4i8JoPsUJmGK/h9THtVt14mqpSKEAEN/q/bH1GwORUVSk2/u9VOpcDGlpiRWVImX02ZFYH7OpkV3GK4kVGQ0Lsdf/hoAFU53bHzijumwILN4lgHSTsi/E6S1Mk2VaNDO8E/6AVXFcS5d9SGOf0bkfE17R+oCsfKbwMWYZMxX2oYQG2TyY9jrR0moep/8UUfYAEAt/BkL/MJ/pMpldXCPDb7DETTSqgK3vI/8tHCdJsdTiGxAv5yKqULajDWUy6uDZ1IRm4y6br4hf5fQfxwf/Lc7VC1gDlJkh++oaZh62x7z6K3x9UHfZVft22se5vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F1F+AXxlVGLKr5HkWWPA5SUPCMtAVdX3pMgnGrWTUhw=;
 b=fqNVpDSw1KilnQwhnDPUNqj8Xh2rluU0kZogKZzT4aX0GRPaaCcBCeAZQ7ZvLOnqr59c6WlQZqpLl8l5j2ylamsbXbCs8BSd+MnhxGxXXwgdVUGMOUho1onbASsr86J6lBZnf7c0ljtJ+hNC1fPTHQ5jTAskMQgtAAyoWSbZi0v4mUf4fMYJYfxpsACnhZu683i+bdT/BNlsvS6U6qLfzsxpkgRdLEgpkqwWjW7D5Epk65pEGl5ZU795vM0yBGPt6RBC7EQwcq65GOzuyWrXB0F1jfMedDMIcAVprhxBlgQIvk0PXlDKdG3veiwWedMkJeCjVzwDTWnFgeLiGE20tA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com (2603:1096:101:335::22)
 by SEZPR02MB5832.apcprd02.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 11:42:58 +0000
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99]) by SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:42:58 +0000
From: Kai Liu <kai.liu@processmission.com>
Date: Fri, 18 Dec 2026 19:42:46 +0800
Subject: [PATCH v2 1/2] opensbi: provide virtual/sbi
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-opensbi-virtual-sbi-v2-1-030ff567cbb2@processmission.com>
References: <20261218-opensbi-virtual-sbi-v2-0-030ff567cbb2@processmission.com>
In-Reply-To: <20261218-opensbi-virtual-sbi-v2-0-030ff567cbb2@processmission.com>
To: openembedded-core@lists.openembedded.org
Cc: Thomas Perrot <thomas.perrot@bootlin.com>, 
 Alistair Francis <alistair.francis@wdc.com>, Khem Raj <raj.khem@gmail.com>, 
 Kai Liu <kai.liu@processmission.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1038;
 i=kai.liu@processmission.com; h=from:subject:message-id;
 bh=Pns9KG5QD956HpFw8fas3QXjo8YOO+8zVp+vK/Naxg8=;
 b=owEBbQGS/pANAwAKAWBXMZtP2OAMAcsmYgBrJRw+CbMJ8nh+0VCicFJILagjSEWs6BvWZ0nWr
 bBfAkudK+eJATMEAAEKAB0WIQSYMi7N3rMN+edA/hVgVzGbT9jgDAUCayUcPgAKCRBgVzGbT9jg
 DFmjB/4qpH5eFJT/UI2GWR5vNGz1DFOrDct/BAvEcmhqr1pbtyLn6VdF/cpWR5m/97rMxQs+1M4
 /f/OsPrd4326nEIpJwXgtoZZI2LuTFiLyJyTKaNf81QjJFG+Cbr4+8aSfS/hIMHVWJBy3XnLaLl
 B2Pv1wvST51AFJpMLl+YLgtDCqfOQs7mjdzK3UyOp1L4lUDrhOnrl+kg4o4PICSpl/LruizCW2F
 o47LUwSP6sw0R774Dp0YNaX6wHYcLqz5nVP6ylEI/e6Cr42kuHxvQQ43Wwh4mu+VjQ2ViHK39hk
 F8KZ9Nu6lSJekWLsLSvVfpwqAtgAuk5WiogfOS03RQF3WU6g
X-Developer-Key: i=kai.liu@processmission.com; a=openpgp;
 fpr=98322ECDDEB30DF9E740FE156057319B4FD8E00C
X-ClientProxiedBy: TY4P286CA0076.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::10) To SE3PR02MB9514.apcprd02.prod.outlook.com
 (2603:1096:101:335::22)
Return-Path: kai.liu@processmission.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SE3PR02MB9514:EE_|SEZPR02MB5832:EE_
X-MS-PublicTrafficType: Email
client-request-id: 30c997f9-0787-4eca-acae-c2c89f8f08b4
request-id: e9e1bee0-ae7e-4419-4a23-08df5cfc1009
X-MS-Office365-Filtering-Correlation-Id: e9e1bee0-ae7e-4419-4a23-08df5cfc1009
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|42112799006|376014|56012099006|3023799007|22082099003|18002099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8vc1j48vTXhkVPoZUgHZOUjxQVqjo1P0MZT4gR0m8YyqlojNImTdJ5MAcoZ7bzWVbmstVUH19le2KpgpuncZUkYTSJdIBj54BlfVjRcCfaNyikG77LR7obZ8RplAqmFDGD56y9rlsteR7UJ8aUzojL1R+LQ+4PV0tbYSgLzBYKwBSXknWnqP/0mlkq9skbbc9Zo9FUDkQdlnv43RPIaskn05tHztrZ5HwBY5Xv3e68pz/pYGO2mxSxMauwTlk23w+P4/mz/hl7KUER8o53WKr6pEkE6qqWWF+l6qYZmVDs69LtBaPGS2bEf81gsGLZoblrWh9gAIGgpyZttI9mWTlv6qJEgUNTUTCocsyqO3nlYS2lsO5Olwyt+W5K4KSP+rqhvJqW4viPx3f6RaGN8uWLFOfOzOd7r0JuVXQtOnWmqyd2T8fwNg31xnzdimmUpqkeRe8Ss1XOtoTU30HqJbD50yY2h/BPc5jRHSN+5NNS2MqreIdI2rR+HLvil+jlJPEVsVUty4yQgS2DBQfW2/TBLStVzDODjbzbY5V0CuYRaTM8BSFqyAdXYoQc80y1xwbK2KY7WPlYyOOXxyXI/rRJryfKCV6UzkhG+3TCdNJGRbCtCH6Wcz6JmvbzcMWk6GcyRPkXmbIqpdolT5YGCDrMFFXgx3AX6OmFRFuKX7fh4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(42112799006)(376014)(56012099006)(3023799007)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ek5pSmZxcUh5VTROMWdzMEdpU1RrVHhtUUlZVDZJd04yR3RVUzBiYzdiK2tJ?=
 =?utf-8?B?TXpZV290aHBLSFZrQlE5Y2Q2SDA4ZkpSSVA5VkhGZkRReEthbEZTb2MxNTlS?=
 =?utf-8?B?YmV6YkROUzNzT2x3MmhEYkQ4TE5zU1VxSFM5VTlReDBXNGd6ZmJsSXVndzk3?=
 =?utf-8?B?VjJNTC9wUkp1TnNrTzBUTzBkdk9DbE9Yb0NDQlFCbTB1YTJqR05IWlh1Rzhh?=
 =?utf-8?B?enpYdzhza3ZBT0dPMGhWQU9KSTkyckhRdnBNSlByYk41L0Z1aFRtK05uR0JE?=
 =?utf-8?B?cmN2Q251cnY2Y2ZkbzJMUHVLVmNudklObmt4N1EzVzdrU3FyTVNHMVcrME9y?=
 =?utf-8?B?N25td1hzSkE1QS9oVnB3WlFoVjRaeW5mWmswS1UxMkh4QnN4NEhLTTNzYVFz?=
 =?utf-8?B?ZDNuc1RMSWc1RDhwSnZNNnJ6OS9uOUFJRmt6d3NFV0xNc1Nwa1grc25rYlcv?=
 =?utf-8?B?QitBRnFCMWVyK1ptc0dTOGRYSTRMbnY4c053Tnl4R1lIdFIzZHgzdTFjOFhL?=
 =?utf-8?B?dEdUNm5SNXYzNUxOa0VMSmh6OHlaTjVGQUk3ZjVDT21udmE0K1J1NGNidzdE?=
 =?utf-8?B?WDJVRks1QzdPekhwR2RqK2tnVm8xZHJXdGs0OHVRMStyeHk3ZlBLVzg5dGg5?=
 =?utf-8?B?czNhSUpHd0U2KzY2RUtpRmtwdTRzQjE5M1lXejNkNmFmRzRmUFo4SExHMGhR?=
 =?utf-8?B?VXlYbUpuZnBvQklNcEVFY05IbEh0UmVFTHdIVVNMSEVxOTM4WGFWWFVpd1RW?=
 =?utf-8?B?c2c2WUNmeUhpZExIUWFqVWx5aGYrMkVEb3RSSzk1d2FoNWN5bDVDVkUwT054?=
 =?utf-8?B?d2dOZWErbFVjdHRxNktlVGxjSHJ4VHdkZzNvakk3YzJqajRDallNTEVuVVh2?=
 =?utf-8?B?OW41djhnR2NlRjgzZ2NiN29QMEdyMXIwZFZqZHdHZGM5TjRsSmxLNDdzWldH?=
 =?utf-8?B?eVhldmlQcTdacjR1cDZNK3hrRHZFQXZDMlhqK3dJanlpS1ZVaWt1NTlzZ1BE?=
 =?utf-8?B?VlQ2YTNRZU9XSHYva1FBQVR2Ukl1OTVvZ1gveVRlQ05TY2lSTnZMeTV6SGND?=
 =?utf-8?B?aGx5VmFQUTVIT0hGQUh3UnlHMUtZRkNLVmszckxMdFdxTCs1TFVON05ydWFK?=
 =?utf-8?B?VEx2V2FQaXJnOWhBSHdWdHZRd0V0eTlWR3F1dGNmaUxRZGtqbEdCUkhxejBH?=
 =?utf-8?B?RHl5Mm9LWkxScE9mSXFocEh6UEhwM1N0VlVQV3JFRUhodUhVTCtsNmg0cEpT?=
 =?utf-8?B?VXRpclFBYUlERkd2aVdUb09kaXc4TzNRZmJjY09BWk14VktOU3ZwQUM3bnBW?=
 =?utf-8?B?WmhJZU9KK2RUb3hXZDI1T1hzdkkwaWtMd3VLK1FOZTZqSllDQUlKRDZROVow?=
 =?utf-8?B?Vk0wYWxpTTJZODZuMHVsdE93cFRRa3QwRVpaTGptd3lUQmNubUxja0ZEMDNn?=
 =?utf-8?B?anhGUXlCUEFzbVRoVGZHV3RLeUFVM29oRlV2QjAxVk1neG9BNUpIaDVGQ0pp?=
 =?utf-8?B?S0FSVlUydzJFSEsvMDdSRnJMUWxrWjJRaWJnMjVXa0R3Y3lMMzhHbHR0K1lh?=
 =?utf-8?B?MDBESCsweXFuajRib2dKaUJQbFowcGNpUFh5SnVHWnBwbjdORFJXMVJ1Wmx2?=
 =?utf-8?B?SVBZZHg3aUUrcEYreUl0STdPWTNscnJGaTlPR3lHS1A4YnZGZnpIVUNaY0Nv?=
 =?utf-8?B?d0hjL1pXK1dDVExIMm5DRWUwOTcxcmFLT2pHUTRIeGJNKzdwdSsrS3g3OVFX?=
 =?utf-8?B?MExGZUxPMjByR1FhcUtYQjZ2L3JIL2lRYnk0MWpsVGNNSUZBZ1RWRWNqclRa?=
 =?utf-8?B?K3JNTlBCSExFZmdaUVp0U2srY2tjQWZGaUZLWStOa29FbFVvUEQ2c2g4Q2cy?=
 =?utf-8?B?a3U2MFBTa092dHNsZWZXUUV6QWZDd0RBM1Vqc1JtUmJjUEppeU5ERHdNb1I2?=
 =?utf-8?B?QmNDVWdPRTlXYzR2bHNaRFg4RitHWjBLVUJUYWowcTljZmlZenloTXdjNExn?=
 =?utf-8?B?THpWd0pjbWxNbW10aytrM0hkZUc1OGE5MmJHQW5uTzljQUdqZVp6b01ROFNs?=
 =?utf-8?B?Qk5EYWNRUkQrR2RCRXVUN1EvS1o2MlY2NlVPVHhCbjh2Um5Eb0Q0MlBFdFRF?=
 =?utf-8?B?bUE2czhXNkpIc0FhVDlrci8xRE0rZlZSbHdaUmM4UDBZL1FyWFNzVEozUTE4?=
 =?utf-8?B?MEloaWNlUGRESERvVGNkanpqV3daTmZpb25BbFBtM2pMYi83V2ozNW4xTHVX?=
 =?utf-8?B?cW83ZHJJa1Vvb3c3ODh6WTg4Y05pNDNTb3AvVi9mc3d5TTdwc0MxU1hNMHd0?=
 =?utf-8?B?b3VzSng1Tk83UU95dXNIVlZUUXRwV012QVlxMWQva01icS9tWWlhTnNyc01Z?=
 =?utf-8?Q?h5dO6E5kbUXT5Ce4=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9e1bee0-ae7e-4419-4a23-08df5cfc1009
X-MS-Exchange-CrossTenant-AuthSource: SE3PR02MB9514.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:42:58.0894
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vYeDAr+Co70QBNmZ9cIePlvwqyZL6xS2GGFbpNVU4l61DFJsrACkRR7F7KVhGlYXA0vaAhrkAemeeM7PwQ1484IOC210z3S2IYDz/BE5WUk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR02MB5832
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 11:43:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253289

Add virtual/sbi to PROVIDES so RISC-V BSP layers can select between
OpenSBI and alternative SBI implementations (such as RustSBI) via
PREFERRED_PROVIDER_virtual/sbi, avoiding the need to carry this in a
layer bbappend [1][2].

[1] https://github.com/riscv/meta-riscv/pull/774
[2] https://github.com/riscv/meta-riscv/pull/775

Signed-off-by: Kai Liu <kai.liu@processmission.com>
Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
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

