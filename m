Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7486.1796813810509953046
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 02:56:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Uby0tzkT;
 spf=pass (domain: est.tech, ip: 40.107.159.42, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O9+GCC5Gb1Bb+b1YdPhR3giqTIXENkyehLdpaVzHuKiNGhm2rezKT2elF0as/3jpJ4BndxomrlZbcjR/4odutTeVnQ2qGdUGGUMirzpzvo66xpWtl6F8A1+vHypSohEr4CdTgosnOkYR0SoZS+QUkIW8WvT5/xy9eXF25yG0ibqwiB0D67R8/PcB+P3RbOF6FU4K9A45PobdqHer7XBw3P+wZtAZc4ifXUnmjjSBmVyAd3kyi3JWqmYg1hNznvxgwx8TYNxs1fTFseFV7wK0cPqcEKm8CasMHGWQNgZ6Vtrr1l8ejHd8ISQL5b0ksNGVRnYZhIWe0y9VXgFaB8VcFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZpKIV/5BCUsTbGy34vQVUVkNcgjdehplmn+yaCTvTYg=;
 b=Woj/M8l3dYI1H0Xxrc2+7tjs5Y1+ccEmi1BP72Ylhi3L5kwwec1EEhOXgB4f4qXHEfmnCuhxH4V4MEpz7YGZof2bqUPJDdridcZPH31Z+P51DBWwEo8a3Obf/YVCtYfpJDP+mhlshx5PmTTNhZKm20SmBh2mf2+gD3ypmQJGaT1AJ//Jc4lj49iQXze3WMIhhc4GPV361Bo7uLWp9Ow9qM0mWBPSp43Pqs3Mfx2/al8cbbXpI3krtHJKKqw+3b3NZtKGjK+pPBaBdnIRJhEHwH/M2r8FfUyCX02l/0LSPLUJjdvQoVafWKn2DD+kgPQ9dE4mqcZXccRJtxdjWZ91Og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZpKIV/5BCUsTbGy34vQVUVkNcgjdehplmn+yaCTvTYg=;
 b=Uby0tzkTqsV76f6+jImjnHTzl6nKLceKvhxhXdUk9+utqmUarSItWv5uNfJXZtMGBpbXhFA69OciOabvAUq6iRMlmgD89oQLIiNHra/ULddIxEQfN1XMIwPMYH6e3Q96MJ/TuMjlHwJXtKke34im2PVIc5OfgfmYdpifMf/z8bz8SR61eKnbtd6ym4EGSxhpMVHPjxjJFTq5twIt/Ujm4YiqIcGhQJHLGwWbio6rZOjSSI4+7ODyKJ/06GSS3SqkjpYDpwm7onQZzW3X1XoipA38Zstg09kgY58vrURLusqx4sAaSOWe5SWxIiwiI98rBmyb6ap4mYMtfzNcKj0axA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI0P189MB2725.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 10:56:43 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 10:56:43 +0000
Message-ID: <ff052aa1-0da8-4058-8ba5-5f1175e191bb@est.tech>
Date: Wed, 9 Dec 2026 11:56:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH 3/5] elfutils: replace do-not-force-Werror patch
 with a ptest-only -Wno-error
To: Ross Burton <Ross.Burton@arm.com>
CC: "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
References: <20261204120821.88472-1-jaipaul.cheernam@est.tech>
 <20261204120821.88472-4-jaipaul.cheernam@est.tech>
 <E899100C-E7B1-4881-8C35-3AD1E8F7D325@arm.com>
Content-Language: en-US
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
In-Reply-To: <E899100C-E7B1-4881-8C35-3AD1E8F7D325@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU6P191CA0013.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:540::24) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI0P189MB2725:EE_
X-MS-PublicTrafficType: Email
client-request-id: 65f212fc-8793-4ef4-932b-ff08128e6744
request-id: d0b4cfa7-543b-427d-254d-08df55e31c24
X-MS-Office365-Filtering-Correlation-Id: d0b4cfa7-543b-427d-254d-08df55e31c24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|56012099006|4143699003|6133799003|22082099003|18002099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003|10067099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: AIqaHiQSitsFxkPjQHkIv4e5mBsKs4dDQYpSbg1m8MPGJKppjYsK51QPiupxW01qNRjeA0zMh57prXyuUmuw3QRrNat8j/jJHli9oDMvhZ7hGNlGXSJq8H18JuQAJuQTcfvEGDtDyxtN77ZY5yGybi4hPlhwU3In2oEQETyiONe8M8FuhA0q6eX+ydRJ8UCcZ/AeRNmW975jfJr28CRYCWzwyvQNKNxL5uMMXxkTdaAC3m63v/TPX7VIokAfs0z1hcFDAoRIOgG/DLZHAgePnEiL04JjfVPsZGEGeIabSfsAFBqn/GMLBsVEBmtaf8Iw8qxuqnXaRmynL1v9eH9b1Ua8AgdWCbVRyh+k524wQUU3lv9tJsYc2iCXJcv5fQL15e05xO6jzieHFVvL/oBcUGB9J6C7e2FYa1pFaXJIVsDZpwvbSy5je1f5mcgvVlro/nBw1qC0i+WKtXeOGk/9h0wSVIeVdhltLd6546xWQ6qCOoob7Sol20rHvfGiKXOuXa92tqTzH1lSYAMxEYnFu8TKP7MaRRgz6Th39iuPKFwVHdA/4Lz3mVu479JaFQycrrUg0QGSXbmfE36WXfFD9f2gcOncRQabqyLrKIWEvwoOuG47xEv5GfUejpk19lgrGtsd3IK6XKiYN0nU7Nf4rSvll+8xc+wBOYIUnd9nd7c=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(10067099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?x9ErDhlbPqENurK6gMhMkxypTnyj94RpD+44p+JBGBwk4OIdQ/Z4LA2S6HRs?=
 =?us-ascii?Q?c1vLH2Ituoj/nfb51FCoXzrpSRq6+V05Aq3fQ+e/P50fDCycE03BMFXNxYBN?=
 =?us-ascii?Q?Wenamx4KAJgG5x1XfE57Uz/8OYH+wiuhbbjQzXnMa0OLZM/2U266g/aFdC4a?=
 =?us-ascii?Q?Wz25UYF665JB0PGUAkY57ffAl6Xa/cz2CabGvJucEt8t6nChGm2qJPIuVX9k?=
 =?us-ascii?Q?D3Hwt7bGdBkKVGF+gI4eK75H1gzGZmL2h2j+6u4jkYekGDTSO28/OsT6RVA/?=
 =?us-ascii?Q?wf0KlQkPFbnTEcaB8xQvIWpQr/IPX8wErEfiMCVkxJpX8Knrt9i6RK3jeUpc?=
 =?us-ascii?Q?CauQQUY4O8dxRHm3VCgzM4DP00o06VH/KifUAMMy6pnycxMkaJlGfLCWqIch?=
 =?us-ascii?Q?t5+P1t3WjKjML3FzRCLy/JdSjNvU45KkURAGNER0Za4bHJri4wPxq8KNSAAn?=
 =?us-ascii?Q?CxvIBt5zmECJFMP3hpjgAcWfavl1gLo7vZzdRehaSYWQ44zkzThqUgGkNoJH?=
 =?us-ascii?Q?hhvUxqL5oOphkdFbw7cPUIYD3a69HMYqTvdq1SXWLYOVOCrD3lCmIMvAaHck?=
 =?us-ascii?Q?oqXGug6if24e+DPSeoAPH2Do0IbHXUFGYms/3l2Xzt+euC6vXFCVue7PSP2p?=
 =?us-ascii?Q?GBwgpovF22iOb7HR73hd4fP4RMjc2cqqjrXEBI0OSvpLPoEg5Mavji4Ly4eh?=
 =?us-ascii?Q?26jW8buyrRNbkWR2Q2suWQfy9jn3Eoq7I9lgfelg/77k+xzrGAg7kHLyYZQN?=
 =?us-ascii?Q?3GzMsdG5xOLnKTPG3J06ajJsTuLXlbu5ERvUr46HOhPXpMtn/oN6dxNRwa2a?=
 =?us-ascii?Q?A69leEmXAOLZezPR1db07Fg3cBREwT2Any2o3F3BBQMtg5jCVAaLCVLLDU4b?=
 =?us-ascii?Q?dYYi873rIQq8E6Ig2YXT+Z3f0bmOe63OsF7Lk7h86b+K2OhUbXDcKD+scI1Q?=
 =?us-ascii?Q?r5xF9DNrxJtc6n+XM0SmDX6vce0L3AGWWuJyGKGraRcegdD8aI7un+9dCuNe?=
 =?us-ascii?Q?J4priq9RrA7PWvWdkIyXAe7xmo94qdOKFbhYOK/ICwz6ibxWUFkl6/NHxTAn?=
 =?us-ascii?Q?f9zoYtc0vjSyfFYyyElHZupIDXk3HrFrQrxcQsJLnWshUHf4TkbQdIW+z+uW?=
 =?us-ascii?Q?eAqhfX/I6QI8h8eH5BJ15Lx5P0qvqc/5gJCpn2oaXFN68ZhcIGMUjtQRbIqC?=
 =?us-ascii?Q?9/n73oshwZfFXHGt/I33gEW91DAZlbiadGs2wcQjAooyv723mkCjYTWA55jS?=
 =?us-ascii?Q?88UlFXnyw9A5uNa05vlTIBVqFEROBivZ1k6fWLYsZ062FNQrZmTfpmPk6DZc?=
 =?us-ascii?Q?QWmfkDgnrZdwMssWM89GAkCB6a9LHAfM0NZQMthN8euZF3AvFZehWosIQuKA?=
 =?us-ascii?Q?zCHIa2uqsiJ5sPerrQnnBxKSyKgyZBCRXF3w8IVEEv+UYc3hRTc6OwJZVWAk?=
 =?us-ascii?Q?EAORPQ1aAwKo0dFsn8vZSyS3zL+g2k0y23zBiqtl8Uyj3sMiU9ncs4xpzVtS?=
 =?us-ascii?Q?EG/IhoAuTwRe2/gkYxy5dzpoRd1GYb/syWabHgV6IUOy9LXMKrX9aUEbVEwk?=
 =?us-ascii?Q?s9o3D0AIZpJ4Xz5lyJEJNOsm//yVDxEvTMeN7MESPgQ8eizcnz34k1UfAKbf?=
 =?us-ascii?Q?7p4YXBo11nbDjy54NDLt45CpUlCAcHKmxyTFxD7JrwmkL70u44GLqAI53gs8?=
 =?us-ascii?Q?vev6HttO6z3jujEJSy5LBeLpcg8nw+VZXjqSNK+iBGWcRMyoHlReATWkSEmR?=
 =?us-ascii?Q?iak7omBOEw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: d0b4cfa7-543b-427d-254d-08df55e31c24
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:56:42.9677
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7fYv9jPXwkZqDavkxInrcy0gpQZEvB7/949Qe+k5D+qvQeX1uZLjnf9f/p3iHatyIivAXIeJ38YFX22jzzNVGIFXUju1Wpp+TXPd6OYe0Hk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB2725
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 10:56:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252367


On 2026-12-09 11:41, Ross Burton wrote:
> _At the moment_ only the tests trigger errors.  However, the moment we ch=
ange any of the dependencies (glibc, musl, gcc, clang, etc) new warnings co=
uld appear and then be fatal.
>
> This patch is one that multiple distributions are carrying and I=E2=80=99=
ve just repinged upstream about doing something about it.  I don=E2=80=99t =
think we should remove it until upstream has a global option for the use of=
 -Werror.
>
> Ross

Sure Ross, I will re-work on other two patches and see if I can drop them.


Regards,

Jaipaul

