Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.16])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6021.1797579073754042185
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 23:31:14 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=q3caz6JS;
 spf=pass (domain: est.tech, ip: 40.107.159.16, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NVJ/EQL62XSB1ESnvWyKg8eNlFlvbivn6w7zCfaxOGyMke2FpCB6Elb69+WvDXv/v5u7GH2SqPlH+j3yZivvHfeZG3abtT2SkavwaLpIPhm+l5olKeZ56QaUxgy4KigTLpiGs5JPE4g3LYx8AXaYFHPqZCCiiA2Cw1owUeIrnGWt6ugd31A+6W62VrViWeGq6cT6hXgn3+hS5+G6jTAqcKHobj1GbK7qWXpeYvpV+chtMkzQZm53Wsl7uKWmKdlCnVbU+fQzZFFueEh2l+S/9TH12Enl2VDoW+2aMO5qXyv4S2crAPKTRqoplifDLY4OjB1UyE4Hma5QQAIh0l5RVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2hd9xQQUWMLfpWtD2KwHFJ9XkP3y9eOcn3lDVeb5PsQ=;
 b=I6Eus/k7/EmU5FMw/47pPAVJMFQzsqxPqGjWC2fI5razJVKjA083zZ+ewdIs3uD94SC5sjADxPH2fm0g6WeMCooA9eJgzOlJd0VtqtNNMnvJTRV/ywAncOwbIItWwnyL9nKr/d+xHrVP4PkpIU7OxtKrMbJA7UdVuDhSM5bVuaw8wRk0K116oklYHLBlZ44+UMVzmfbUsEfTL8MP+1Dim1ZaXwhNQPkJTZImW3D4MKxdUWzKt55GmijRjU46N053Q89ZlKxsxK2xNMMBAEPrQc3rKzBZAt3PRkeZH26aiKQAkdB5+D8NujY96TImSOqZNrHKJCjf+nd6P/VPRppqwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2hd9xQQUWMLfpWtD2KwHFJ9XkP3y9eOcn3lDVeb5PsQ=;
 b=q3caz6JSIUsnYTXzyF5fITg6UelB/wVsdP+F5hF1SM5KFkwv/jE4oND22Dsril0B43ryJIILBj9wNOrLnpB+2HCLhU69eEZze64T5PNXMhMY4y1o3X8DymKBtkxYWS1JYgQjzenrpzJhA55hjIYu8R2Kuukjy3k3XIQBH38HMzmdwpy1sMWpAtg5zWDrSgo03r1UtTMA7bnmzr1XmBi6tbzi6phBlyowyPQLPIVRmfiYjbiQegMMGf3C33OHfnlp2Tu7Lja/GNAH7IESATgcOB5LEVUWwd9FGX5+PLxYJfxuwjaqpaZwRZHd8Uk/pru+sV8tPKNRrggho5LANGCBqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV4P189MB3654.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 07:31:07 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 07:31:07 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/2] Cleanup patches in libgcrypt
Date: Fri, 18 Dec 2026 08:31:03 +0100
Message-ID: <20261218073105.50167-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0201.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a5::8) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV4P189MB3654:EE_
X-MS-PublicTrafficType: Email
client-request-id: 62e64cb6-848a-47d9-8e5a-7a1cd852e703
request-id: 46768f0c-d99f-4455-91f1-08df5cd8e161
X-MS-Office365-Filtering-Correlation-Id: 46768f0c-d99f-4455-91f1-08df5cd8e161
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261021123027099003|261022105027099003|261021121427099003|261009223027099003|261028144727099003|56012099006|261102123227099003|18002099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: B9uffet/MW+CqvdcE/BLcNKQJzEPXJX2Ad5nxm6xkJj3kjsux9Q3rGvbNrWIT2qkt4pfYjS0QmqBu+hJdERlIokvgxBHedFrDuW7SmPcdHiWUCWC3/8GA7PprlSOWYsDJ6pM5g+5ctfs/B19M67Cm/zp5/Wz+1pPfbmWfBLYwHKeT4uA3UGW6X5MCJMmm7wFuj4HbLDX3WRVyvqwavtBlk6yxonAiE2QI1l/peK13nKWnl+9yAS+tt+u5QBcZ+UQPx2ORYg3e04Mtt1a0WoPNDq56YMsIxwQdt5XSxngJTDa8qvS850aKbJPTDtpFPnn+gtot5fe5o95W3e53P/4jiq4Uox/ek0RQ58eGFIk7trf/I+lQmw2F/JzXlVxXKwwLmqqkQqoWGRY0zZkS7xabTw55lixGqdzJicp865YT+8CVW6OvpnCdeMSgPlPeze5Y9bXPuTx1Un2LDnyofUGOhPATb9C4Mey0hbyEEdjH5/MX8YmRdANoaUo/MLQtMI/yiTE6E22kacWT53gAl5w70oc8+Y2sEGkzRCfjjbZ/Kxk9mzS1IFhJvF2TL3c93by52SEl2WPxqfso4YTaunZDJnfv9jeHui47TWWgj/VgFoWfbDbRkeQaTC/nlM74ANC55M3N77NVtHNiBbmPoA8RfVpdQlra8yuzKX/uVMR6c0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(261028144727099003)(56012099006)(261102123227099003)(18002099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?q5Ddph4CMILqbR33FognTphsiOMjz0GjN27WBdeI38cek0qsCgC8/gP/x8y0?=
 =?us-ascii?Q?VM9HRCrVkyV4v1GIClqfu+qKtT6F7Rez8satUaMG5V0FuR2Bc2iqi8CEeSI/?=
 =?us-ascii?Q?GJPb2ayCNHvao+eTDd15PCXxa3u+YQci0WtomKk843rEpunG3Ck7N6GLicNS?=
 =?us-ascii?Q?ttXui8ehTC14S/NvLLnhgC6ntdRCG4AQXn8UVkJY6nCEMHm+ExnKJQR5qhZ8?=
 =?us-ascii?Q?BFBedovzoHk7A0VCFC3npRY0okH5vQVfYZOte8D577i7/E3T4HSsLIHD8BkD?=
 =?us-ascii?Q?rDN9zOMJrt57xSzlbMUQEjfPDJD1enMi1b+NSuXfLYqR4lGEnD5dY8Wh0RqA?=
 =?us-ascii?Q?pVtdkpemRQ/vV8c+jITFUhcqf/Bgy5Gf6fQSsjHP+sy4kGYxC7XII8+OHwRi?=
 =?us-ascii?Q?SyE++wfsOAFXa6ZRWeBLaVQwhn2VZAvnTdW//4H4OOPmEvLoAjWX+jTjogy1?=
 =?us-ascii?Q?g/mm0HU9d3KnXqQlfXpwFgsJIyjCDamEBvOna8VtuaXpEb1YgWoNPufBqr8N?=
 =?us-ascii?Q?iLyplSUEH6VpOzYnbj47EoegS0ajUmsIM2JZPskxADnQrK9gRBswtTD9kHtI?=
 =?us-ascii?Q?b71u2zehexv23sAuav1Jk3zwZBY7+4BIXAi6ESo2ZvaMyTcE1WT4P9w4naxw?=
 =?us-ascii?Q?+DVlkb0uYzlelwp6mlhxu7qsFgMd4PzweKNy+QWSKTgsVhXAzZyk7Zdlb/AB?=
 =?us-ascii?Q?sQzYfcus+O9/BZQYfOXOAItJdFFSrwvz1YAHVm0VMut9ZecMHOiEuMNTxt/W?=
 =?us-ascii?Q?2wrLsw/ZGissG5UueOQKUe/EDjR12esm1LpUPvMrL6+uOrk0tNXJ69plwbYl?=
 =?us-ascii?Q?ky0FHPNCH2ov92V9rmy3rRxz/2Gd0jbOcGPbdRprcj29DTAt4FkBLNQbm9Fq?=
 =?us-ascii?Q?YvqL86eYDfi76JSgp/rBRLbGVWPlkGrQpfp1QHA08OUNXFIj26fmRl8PBAAG?=
 =?us-ascii?Q?IFpc2u6KPC3FX4ECG82le7J6NEiPVGA6JqojvmBlWLCKAPr8wHyJQ8xz5DJ1?=
 =?us-ascii?Q?04PwEwX29dPjRd7UiYfGXHmdwfgnIn3MKrry1ys3rzdPcgs+7BGxR8uTRc1j?=
 =?us-ascii?Q?Xg0HcXW1ORqpjoGPrCmFGtFNziS0EB8qjd6fnGsLcYyvkj5Awqadv2W+e1tj?=
 =?us-ascii?Q?MeqzNoq3NpkIRAi7VkyAfvm2ZhLwFbq/LtmdQ1E6wun45FvjPZAVzjbGR5U0?=
 =?us-ascii?Q?U0+phknQt77j0l3TWWu8AXvPh0qfGD5ZJVSJUCfeMCT3y7n/WVF8doW2MQDO?=
 =?us-ascii?Q?skO5d0PRRy2obfMB0f5hW7PJaFAtHxgBGAu0dpVFJ7e2kD/i3gBT48RcIJU8?=
 =?us-ascii?Q?G9Nuzoepg0McCbl6osXAffClfW3VMaHJXyaZ/qRiuORFUCMrzUMZitBrcNlM?=
 =?us-ascii?Q?YKCd6laqhVL6Je4XDttphWLsPIxHC7e4JoFHwC1fJSVcd8UQtHqXfrwbzBgd?=
 =?us-ascii?Q?tnkH973woMczN8j64YA/Xlq9aJR/1XNT/9aF1kAZQi4dj+0n65M/sGlpyios?=
 =?us-ascii?Q?jC0mjPg4WnpqNApcovPd75Vy2gwcyon8m8W0P4wt5lX8MKfz9ddr5MaHPpI5?=
 =?us-ascii?Q?Fxmab7k6e5H65BC1Mt6K+WVPnifw4Fbc4KTrGpOM3IHAwrR4Plf2+mUVa2FG?=
 =?us-ascii?Q?RgcR6YESYHMxa+Q5KI7moiL/+dwAbR6j9l/zuiOut6NCo65KCg5AosU+gLxN?=
 =?us-ascii?Q?FtN9kCOjf4t2+iNbIX58Cvvj0Ea99CIyfHfwJLghWeT7N4D5v6LZuB49u0T7?=
 =?us-ascii?Q?Jkd+65Q9HdWjpo/8AhkMkYytGd2vBNU=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 46768f0c-d99f-4455-91f1-08df5cd8e161
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:31:07.5529
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: srLW0/Wt/NeYKCsrNkPP6oaLt7PUK63bEeCTSiAtpmcyw+rdOKu4oILuWtsgESIo5CCrKuw8JJZV3Y9wzXOhJfGoZcJOoT7aP/co3OKHgqQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4P189MB3654
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:31:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253264
Content-Type: text/plain; charset="utf-8"

Jaipaul Cheernam (2):
  libgcrypt: use ptest-skip-executable to skip bench-slope
  libgcrypt: drop -lpthread test patches

 ...s-Fix-link-errors-for-t-thread-local.patch | 35 ------------------
 ...m-fix-undefined-reference-to-pthread.patch | 37 -------------------
 .../libgcrypt/files/no-bench-slope.patch      | 28 --------------
 .../libgcrypt/libgcrypt_1.12.5.bb             |  7 ++--
 4 files changed, 3 insertions(+), 104 deletions(-)
 delete mode 100644 meta/recipes-support/libgcrypt/files/0001-tests-Fix-lin=
k-errors-for-t-thread-local.patch
 delete mode 100644 meta/recipes-support/libgcrypt/files/0004-tests-Makefil=
e.am-fix-undefined-reference-to-pthread.patch
 delete mode 100644 meta/recipes-support/libgcrypt/files/no-bench-slope.pat=
ch

