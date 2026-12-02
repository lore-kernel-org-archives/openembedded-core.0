Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.36])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34831.1796216030619788134
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 04:53:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=B4Dp4dsz;
 spf=pass (domain: est.tech, ip: 40.107.130.36, mailfrom: adarsh.jagadish.kamini@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wXrEWuIfwYrGrCdMxx/jLJRbOZrtJDNybq9KNV9Z5QXc2hUew0TgyYjpdzanINJycCe8EQ7iAiBdTKmlP/6amQ1W/7dLV3dZAO794YoJYNgCXntaVS1N2omZ5lXEiY/c6mVGp+9sbtfghum/FmfEPfpMdmXn1vulkJG93EfDGczqpG5i3zgOpSUDf/cH2fEC/wUuNn2LB+DhJjlBXGi3EFFVi5z0kOZYw4znSorRCV8PnLJuiT3Euzs8NbJaUMg7qqdV/oPthD5jYDzJDdicyeW/IADNvIKFWkTBKFInKyFwESlm+3ASeysAohNYQTIlJHGM+grpkcdF4sI8H0B97A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gpA5N0OBlbohCtImgXHmzlRh2UtYZEI/mCmjvt8W8+A=;
 b=XIoxSfrk4Cni3yE/J5fwjQkFjSr2dVZrCUgYZ6Mn+0JzVV99u+eId/b0fzXLukfv1cDhZqmNBv6MLtcht93o2ARBDOrLmgCyccDpgm9Lj7eq3yo46YcoVcrghaA4mUyDzchm4UpeJMcrYal/GmlUvj/kg2gpMNSeSkfJBNxkFnBIxu5rrD53DtFt89A1I2MlsdXBB33Fcxi5vRW1tc2j+tK7R2yDuufXRU/4CJgzOyA1Ja53Q5jKQ/rJujzx5aI/HvehFiC4mwva3/wRNRx9POMyhXSaZXhhjJmFxdgZGkMioZbL/2w/9UqCSduV6ecSY4UHpg4ufmbwcUG1seWzXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gpA5N0OBlbohCtImgXHmzlRh2UtYZEI/mCmjvt8W8+A=;
 b=B4Dp4dszWtrTM2CRrtHnhLsHu0k0k0hMN9Oh23g71JzfEwGIEayeA/LHfVu7Y1JBH0G27c3CbyXlCLYzougSI0Su+1N/J42+0vOrP0IufUKNsdIJW7wylbf9WfXhl0HuIMVNV/KE4Vr/e8rIc9r6fTyaOyh0LN5ZTQqFi0VOhHR8QCs54mpoH3jeZJq6TwsY3FFnyXxxVtJ3BVI2jIDdCcDuFOJ4g6YEQwdxf0bfZRmquUqK+rQyoSIKm6O8oRdK+AjnQitLQtzUftW6q2BUd4mlyIu3JAQSCUxOlAT7W7C0PMi0neZ6N06s8XpAdeuCpZ1YB6Ncuo7Yv5IetS22aw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:396::9)
 by PA1P189MB3489.EURP189.PROD.OUTLOOK.COM (2603:10a6:102:4f9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:53:45 +0000
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff]) by AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:53:45 +0000
From: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 0/2] gpg_sign: avoid unsupported gpg-agent argument passing
Date: Wed,  2 Dec 2026 13:53:41 +0100
Message-ID: <20261202125343.310035-1-adarsh.jagadish.kamini@est.tech>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP191CA0037.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::9) To AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:396::9)
Return-Path: adarsh.jagadish.kamini@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AS8P189MB1672:EE_|PA1P189MB3489:EE_
X-MS-Office365-Filtering-Correlation-Id: 39e3bb3d-cd83-456a-9ae7-08df50734d2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|18002099003|261009223027099003|261021121427099003|261021123027099003|261022115727099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: scH1mSHub11yqVGtdUSQrVPRG6CwMBG1ioZBF+Qzol4zoTC7pp1s46JJOjLlb5dbB0j1S+cZFte+7nZAZsMPDU90jC58qatOSpW128E1DW7sHczabVdeW8H7IFBbu5yWwWM+rS1B4/vilioRqO/YhK/T7qxRM8PDg7FkvxFSIXD3U0kQsMPv++ZA8hmue+i1cIubAubKwpNK6lTjK7DzcaGy+DXx2xjjB42Y2G6nRddSioM5s5SWIFy6xD4feiylq7sTLMatWZYcBT8u3bHczEYyFHK9H/L+Vi80gvoahgv6IbDaFSFXMLuUmuZCCRst0wFkpSLivCaZnhPbvNgkAlBgqDMuViv72+K415qgsiViKqffv5/fFtZF7XSTPLEAG/q2uH+4LaJHF8F2PL+dkmbPxisoISSuKTazib96/Y2ciQemMgIrJrC4AZzEAHxyhVLx+8YUk8zqDp+PC8MWlLu0Pdov3dPO7FOEMwEXkM0q7y6JT2JtI2UFiPIIuXOAk4SKlqQDKsU+8bg1s1zhK9F7giejLgITHrql03ZgJ1kcIc3a8F4bcCNIN1pi3BwcqI52kCnJePkHqC7+F4Tg8xbcyXYur/TbVziwS/a0jSQidj3zYRUw0/Mp35ZSEcjg1OxXqh7xJq6u+whklL3eAFPRwG6dZWWzJsscdEf5J5s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8P189MB1672.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(18002099003)(261009223027099003)(261021121427099003)(261021123027099003)(261022115727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jQJMBmUThgwIADz8ZtoQEEulUrVCQ2IL6CPWV0ic0QrT73bygX4a1C5XbcrI?=
 =?us-ascii?Q?moqctRLbFHF3/BGnElYpLOjJhnsYwbJj2LG9rO8cvf16Ew/0FuApBqNiZcww?=
 =?us-ascii?Q?m7nw6KrvKoag3KGXhWwei+PcvixMRjpVFiN8wPJ39t/xMuRhqOswl/m5W1VB?=
 =?us-ascii?Q?9TLyyQ1ymcXCrUYYMxh7xl+OTToAmaad7VXptLMy3+gMbgxUT787lEShFLlz?=
 =?us-ascii?Q?IRqeKildMMF8FHHnFSbDostE4la0+28h66NEPpJWmMvxKmEgOzKbYIV99QaP?=
 =?us-ascii?Q?1xsuPlcJkAmJf1e63yKsX5SolzDOXM/nuxldt4op+OWJu2MvoQeYz4yLlqg7?=
 =?us-ascii?Q?B5wtQ4eWrrLVT5zQ8Mb3m/xpZMOtVVTQxnXjiJ36m48L7BRlWZDQuaNbM5Nu?=
 =?us-ascii?Q?W7M6ObA+QhgNJ3V4fEfFAeo6j2zlmrLFb9ctACzVr9XygBe8PT8kbuCl5MeX?=
 =?us-ascii?Q?Ob6Cerx7EukdJt2n3gt/X3xcRRwJWyDzmF0VZT5bggwe6nnGcZEQ/Nbqv7Ti?=
 =?us-ascii?Q?8k4xgMBkJ08EiBPzgBiBAo5QGsivT1QE7cRN5dG+xpv1CA21gcJZDUAkKZ2O?=
 =?us-ascii?Q?BE8sIAIhvTrb1FM3+ICEzynWTcZjmQLzh4xbz9N5kXB+zE80SvaXClJm37Sg?=
 =?us-ascii?Q?5PJt4eZeWCk/Q1NKIoO6SFpJkqEma+zsuicZ6dF6y/XRvVDXVogbM4p+lQBL?=
 =?us-ascii?Q?/DiwnA4H+a9lgbUgSZfP9Bra8mLFaqQY/f5IJ2KPsI6+K904jaL5eOS4O6Fc?=
 =?us-ascii?Q?zQ2BZ4ezwrIKmkzUcg2w68U2dk+RXft4OP3tb++/SO1kJBii2E/TfKgOAP6v?=
 =?us-ascii?Q?dxyf9KJyqEfWVsaOnjbzqLu7LbOgoEd+vSPOL6fzgqn/fkr62s0Sbi5qE3MT?=
 =?us-ascii?Q?6PnDBSOqvmLgCVisWY8ahYmLXui/IgvRtP4qg1nfYZBfLTV8pzwPkNreJtK6?=
 =?us-ascii?Q?pvgLexBtJ8OsfwAa5Zc1zwy6Ze28TAOjDtFImrOF2zQbYg0bne40aVektTvw?=
 =?us-ascii?Q?58N6ILyNmFHH7UfaHNduB9m+P2dL4ETOxNtFcq/XCyL8h1KB/pQTxzorOQaT?=
 =?us-ascii?Q?52JRqkY3hdIrX6fELwIX/ZFhy8lsMImNwJVpEPHwovd1b6YwUt+ZjHHd1Jx3?=
 =?us-ascii?Q?XJzU9IwyGbYuEY9CRBzDgAhOM5dHbXMafwLDAYf90RfWZhs83IEhOWJqYnk2?=
 =?us-ascii?Q?kA/GA9YmjAm8Rekt1UMnz5ArfAkkDeqADzVhhwinocfxcLiiy0rOAQ50lqRN?=
 =?us-ascii?Q?8v61J7HzerW48V4pi5z5Ub1Sl+QLUR99dG+/r0JoD2OwBaYWx6CtAAaQMOOE?=
 =?us-ascii?Q?8kjP3duMRRv5RpjnhCgzwQracWOZs8lJ2Nj1Rre6W3VuXyQofag1HhnPYjEH?=
 =?us-ascii?Q?FbYTYm0jYC7ELXcO9OZTN+8XQxrBb+5GDrPbD0i1E62FbLBzJ7VMk3wZKaYc?=
 =?us-ascii?Q?5I1ADb/m7qa2bh5Xm6RNrk2V/cld7OHJtoEEfsfn5OVm0mqMgy9tYwc25qUL?=
 =?us-ascii?Q?Mqwb/3Uw2JbwhsgmM6vyliYf/S9H5k0YoZyEY4hG/pQVWuZSj9wPuKKDwr3R?=
 =?us-ascii?Q?V2Vi3I345IRG9SNHNk6LkNzYhkngT8Mw+xdXQO0RmV+RZlsVvjOcsk1D0xaq?=
 =?us-ascii?Q?NmvQco39KX0yOfx5siEmD2k2K5uLB27uKIOaVE1XXCZZ/FyeVIMAh/CSgPrK?=
 =?us-ascii?Q?/riypEd8vn1fk8dU+62BuPQEaZSpgVcoHy4AVq4PLwMGYB549OiXMIxnX7Jh?=
 =?us-ascii?Q?AHJQ1EMKnFGCwWtspYCVaZqxJG7md7UjQOssdaFKe2rOQQHpz2Sz7XVBZyas?=
X-MS-Exchange-AntiSpam-MessageData-1: /3KkJtk3W6k+FWyd5b6s4VZ4Us4M7yvo0cg=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 39e3bb3d-cd83-456a-9ae7-08df50734d2d
X-MS-Exchange-CrossTenant-AuthSource: AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:53:45.7042
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QeNnIWi3e2l/KZa+AX3D76/88FC4mWj/TyHzwJlSvn7/2Z+j1dzEL1BwT5bTVPd9j0Cpl0DVAzW1hq65VqK9JYcln9D+PoGZIDGwCKbRH+A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P189MB3489
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 12:53:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251829
Content-Type: text/plain; charset="utf-8"

Replace the "--agent-program=3Dgpg-agent|--auto-expand-secmem" hack with a
lock around signing, with GPG_SIGN_SERIALIZE =3D "0" as an opt-out. Neither
GETINFO nor gpgconf reports whether a running agent has
auto-expand-secmem (GnuPG 2.4.4 and 2.5.24), so this can't be decided
per agent.

A launcher was also tested: a script passed with --agent-program that
starts gpg-agent with --auto-expand-secmem. gpg only runs it if no
agent is already running for GPG_PATH.

Signed core-image-minimal --runall=3Dpackage_write_rpm, 141 tasks,
BB_NUMBER_THREADS =3D 64, gnupg-native 2.5.24. "Plain" is an agent
started without auto-expand-secmem:

  agent before build        lock  launcher  failed tasks
  plain, already running    no    no        138
  plain, already running    no    yes       137
  plain, already running    yes   no          0
  none                      no    yes         0
  none (auto-expand-secmem  no    no          0
  set in gpg-agent.conf)

No clear slowdown was observed in this build: with auto-expand-secmem
enabled, medians were 929s with the lock and 924s without, over three
runs each. The cost for sstate signing, which also takes the lock, was
not measured. The lock only serializes signing that shares a TMPDIR.

Adarsh Jagadish Kamini (2):
  lib/oe/gpg_sign.py: serialize signing instead of passing agent options
  oeqa: selftest: signing: test parallel signing and GPG_SIGN_SERIALIZE

 meta/classes/sign_ipk.bbclass           |  3 +
 meta/classes/sign_package_feed.bbclass  |  3 +
 meta/classes/sign_rpm.bbclass           |  3 +
 meta/lib/oe/gpg_sign.py                 | 22 +++---
 meta/lib/oeqa/selftest/cases/signing.py | 98 ++++++++++++++++++++++++-
 5 files changed, 117 insertions(+), 12 deletions(-)

