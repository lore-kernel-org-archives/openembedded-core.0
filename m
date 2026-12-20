Received: from OS8PR02CU002.outbound.protection.outlook.com (OS8PR02CU002.outbound.protection.outlook.com [40.107.75.126])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30725.1797769565287640613
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 04:26:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@processmission.com header.s=selector1 header.b=Y0LhgHpG;
 spf=pass (domain: processmission.com, ip: 40.107.75.126, mailfrom: kai.liu@processmission.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vs2tDJ3muBqADeOOpj3vB3ur/BW2YcGponELr2WQfB2N/4AFlYhkP7ukZ2JK9SXVctL6XpZDLXNsROqUEEsR79+b3uz5HAqJWCH1Y1MRs9oUXyE4iAo/GYdJhQVlKBJAMzlbeEMKScCDGoLz25I/HvocxjI47wVWpOosZlvf3XIO0+nv6OirDkGymnLP0/fmeLTAuQl6WBhqOiIrCVjqgTS6Lq2rhSanmQJNQR6IXUUO+3OH/j4N7ZW5sM1t8J0/Uhr5PuEXCCS+5F6nPe0xpgQ71x9XrBWnHzRLSKOKPSw7xUh7j7IfoXWFbkoP9dP0OONpe0vucSKPyGE5PdI0ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SN/y88L7zfW4NE6cyiNOZkxMtwDiox0B+rVeQm4XIe4=;
 b=MpPvaIS7XKjeG6Z093sUmXbrmU/MwekEHaBGtCwj5fiIf3EY4TH3JV5q1z1+bnOk9nB3A+1SZvz8Pq2RLqbMLdolHUmr74C6O1eCLU1hmEZe1zAsDxdQP3sp+/FTAi/XxKAr5iK9dLeIKWKBqLBGKnNP07GRhVvw4gPqjs8u+N4qg5zoeKt46ZWNorLFmDUc1Y0hk0HESvQHtWDogcKSGD9e5Cc6GrUAACjfztL5yY0KTa/tOzh9OfZEoziK7lkkiYOob7UK5D8ETWDDKq3nWUw543UuOHSkXoD12rPjcRawsm/1nGrNvH4AaVruIGofcg2xq1EOkeN9wifCWAYjbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=processmission.com; dmarc=pass action=none
 header.from=processmission.com; dkim=pass header.d=processmission.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=processmission.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SN/y88L7zfW4NE6cyiNOZkxMtwDiox0B+rVeQm4XIe4=;
 b=Y0LhgHpG393chCQYgmuWsW/5eqx+UqZrlfuksype0/hNhXTNNuPGfqfGL+7KRWV8yUuqNEiTi32t6frisulZc5wgEyvCM4mNrgt8pYW3bAJHy/LYsX4uo43odu6mC6B4xh64jmeSlmhUeV+BOa+0rlJznRWD65l+cz/mt2diVgT/hTmbQAAJfJYXTBfcJb+ksuu7HTF6y/YDD0Z3NfhmS1/42kgcM6/atWFtdMed+AxMpshe8pnknb9WAwoEYwICsUHi93nIL8/o2dmR00agoGxCWLHyue4PVatyVl5tC4Y+YYPEhvJBjELbf9srSz+1SO6OhplvJXVBJmW0SsKUpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=processmission.com;
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com (2603:1096:101:335::22)
 by SEYPR02MB6337.apcprd02.prod.outlook.com with HTTP via P2P; Sun, 20 Dec
 2026 12:25:59 +0000
Received: from SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99]) by SE3PR02MB9514.apcprd02.prod.outlook.com
 ([fe80::b5a5:bd7f:d274:df99%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 12:25:59 +0000
Content-Type: multipart/signed;
 boundary=51094c418cc4b9f5421e46599a532629e56dd9178fa9db52faa1af728668;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 20 Dec 2026 20:25:52 +0800
Message-Id: <DNPK4B5F95U1.1O47PFSSL2B9X@processmission.com>
Subject: Re: [OE-core] [PATCH 1/2] opensbi: provide virtual/sbi
Cc: <openembedded-core@lists.openembedded.org>, "Alistair Francis"
 <alistair.francis@wdc.com>, "Thomas Perrot" <thomas.perrot@bootlin.com>,
 "Khem Raj" <raj.khem@gmail.com>
From: "Kai Liu" <kai.liu@processmission.com>
To: "Alistair Francis" <alistair23@gmail.com>, <kai.liu@processmission.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261217-opensbi-virtual-sbi-v1-0-f032fb6d8551@processmission.com> <20261217-opensbi-virtual-sbi-v1-1-f032fb6d8551@processmission.com> <CAKmqyKPBoRhYL1gH_2z4u_gdqJgEwC4D1cW+quY3Hv6JJOt1qw@mail.gmail.com>
In-Reply-To: <CAKmqyKPBoRhYL1gH_2z4u_gdqJgEwC4D1cW+quY3Hv6JJOt1qw@mail.gmail.com>
X-ClientProxiedBy: SL2P216CA0075.KORP216.PROD.OUTLOOK.COM (2603:1096:101:2::8)
 To SE3PR02MB9514.apcprd02.prod.outlook.com (2603:1096:101:335::22)
Return-Path: kai.liu@processmission.com
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SE3PR02MB9514:EE_|SEYPR02MB6337:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8334da07-2092-445a-8914-5b945b4e30af
request-id: d943a109-c763-4ec5-52c8-08df5e9467be
X-MS-Office365-Filtering-Correlation-Id: d943a109-c763-4ec5-52c8-08df5e9467be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|42112799006|366016|376014|1800799024|23010399003|4143699003|56012099006|18002099003|22082099003|10067099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: d1bJFBtc/0+2Aap3VthfDbXIrTsbfVZJkNcKMeGovB1HRTLlMsJ6BP/EbFM4j/w3NSxM5yoFzM+ygv+5ZVgzGZWQ7kxzu/Gu8U+X5FdW0TJUeX5GNt+ESSLRoaYWAQoYY8o+C1WnfmEzyqbvPdKM4dllaTVolJEqL6fK+P2J21iTjwusIHZ2n/5Z5DysPLHjYvQQq3nxnJYaN3Nku4mhUWvTkOZJPdgZKpburlm00jfbi1pufjAbdeo7o6+IkHyadcSPzC4lI2DtjSA/HYflPBPYUlYyE9K/gnr3mRsv8qRhIQV7zOtuyrQ5dK705wVxVSiQRUoGYqvCuG9pJqdCgeV1JuN+MoTj89O/7Pd5Z86Zrp6s6D0sHZFKvahdwt9z/fKaMRDPSrZaOdY2/5Stjxp2yQVUukGpIP5MiEvG+nCwSeC1AiUyO3UfqWb3TThJEkQCqTKcgr20KufcqQwSuPFs4Oo1IyxJngLprCAXl9lpxUU9mysFLEoQqa/n/KHHoefaJr+jf0YnTN2m3Dx1o98sKxFm9OvQ3z0e0vs/yOm5oj9QGXVJ3rES7YFzWDmYrbP+XRY4Cg4Q81GpMBmlwPZdPsO3XahlbjJg0Y4Frvr/slUjmMLFEfYNLjsfqPiGF9C5FSLK+5L9zSqedAKBnPZ+Otq2VH7f3fRgk6Gj+x4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(366016)(376014)(1800799024)(23010399003)(4143699003)(56012099006)(18002099003)(22082099003)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vk1oQ015RGc1RytBZ0V1QnZZWUJLTHNKOGtURWFFbnZLa1praDhzZXVYY2VI?=
 =?utf-8?B?cUNCWVNJckI1YXJlTmhhUkZKdXhESWwzUytKek1VMFBVRGw0VkRBUjczNGtB?=
 =?utf-8?B?MlJ2WjBrYW4vTXlDQTlXT05kS0dQemswejlVWTY2UzJYQjVtRTVSUjVZQk4v?=
 =?utf-8?B?SjlXL3Y5M0dXUkJGdFl6dzkxcS9CR3FTMTZ6VDFVNGRmak9aVmNDQzJSU0Zw?=
 =?utf-8?B?ZUkrSlMyUHpxT0dzSnpQRjU5UERqbStEbE5Bb3hHNmZGbTVzdGhWa0g4Z1Fz?=
 =?utf-8?B?TGd2bDdCeERFSnBJcWhTdW9XNkIvRko1bUw4emhId2JZalNDazBMdldrNnpP?=
 =?utf-8?B?d1pWRElWdFMyMHNqWXNwYThVbFVONkYrQzlLWlJiYmNabXNGK3dONFVUT2xh?=
 =?utf-8?B?VTV0Tk16SVlRWEFEMVJiK3VibE83SUg5Uy9KV1VGb0NVbFVLcUE5dDBGRmkw?=
 =?utf-8?B?M1IzcWpoR1FHUlNFaWxONVZVaUZUbk4rd2J3ZStjYzZQTlFmejNmZFlUVVAw?=
 =?utf-8?B?eVMycHhmYnE2bGJwcG9qMCtKKzUrZEprVSt1YUY2TCttbDUwdERrc0YvM2g2?=
 =?utf-8?B?WkNzSVg4N0NsZk9Mb0Y1V0JEeXdxTHZZMGNadXBlMVErVDFxcVpieWcwbUQz?=
 =?utf-8?B?L1F5WllzNitBL1NabWlkQmRzRDJ3V0l5ZDhFY3czL0VpUjhqMzNWVlJLczFl?=
 =?utf-8?B?eXR3N2tMd0xxMGRvQnN6WWZqSDNoTDVNcUZ2SWQydkxyZ0tkdW15S0E4RURa?=
 =?utf-8?B?Yyt4QVN2Z1BzYjlMcFFMbWZDa3EvT1FGNHNCV2tUa1hXcm1uQlVrNVFzNGhL?=
 =?utf-8?B?cmVZYUVyL0lqbzRmRDRnSXllb3REcnd3MjZ2ekY4ME95RzZrWE5JNTF6QW45?=
 =?utf-8?B?bXFDRDlXL2dYNzRSRVpiWVJmVEhZRlRUY25GVTQ0NWZQQXlLTFoyM1JNYXht?=
 =?utf-8?B?RStxeUhtTmVNWlVTSGNwUnhiYWZjREZrb1pDYmZ5eGlRWUx2bDhPMExURmdB?=
 =?utf-8?B?b2pCa1ZGZE1TbTlFbWFES04wVUgvSlg4ajlEM2FFMmZuTEFxL0RodzkyWmNs?=
 =?utf-8?B?c1hBSnlwWE1BdGVBR3BqUzA1bWZQRFp5a3dKSmVjY2dQcDdUKzhVa284R2tz?=
 =?utf-8?B?dHpLdDZCdkkvNk1YY2U2VEhRQTdrZTBLSDRpMkdhcU1YN2pnNnJycTdkeGJq?=
 =?utf-8?B?cEl3ZnlNM3Z1amtrVlo1UmZmeWVtSktVc3I4aG90b0pub1dOYStHSGZPbm96?=
 =?utf-8?B?dzk1L1dranYxdTZCeDRsR2NlQnV3SHBGNTFQUXRhM1NIcUEzRGV6VUZMb2hY?=
 =?utf-8?B?b0JWWDY0ajRQVnZDZ0UyL0xackk2bjY2aDRZcUNnT1Nyenk1bGpIUHpzd01D?=
 =?utf-8?B?ZHFPQ1M5elFBMFJKd2N1THFSWUN6eGRWNTlxaXoyZ2s3VlpHVGJxam9nWWFZ?=
 =?utf-8?B?eGJ2VGN0YXg0azZTN3YyMFdmLzYyUXJGN0FxWkZTWHZsT3UrdEhUSVVFV25s?=
 =?utf-8?B?bHRRV3lRemVXcWV6UHNDR0d5MWRGc2N5K1l1U1krYUJXUjZuYklUK0RrdXR5?=
 =?utf-8?B?YUd4RHd0WVpLbjJQamhJektyN3MwVjExU0F6WnFaM2VDQmFuUjQzN1FGOVJa?=
 =?utf-8?B?N3VzTmZRNHNaYmNnRENPeXRsL1lvTGVlbGdZWUljd0piemFRbkRNTS9FK2NJ?=
 =?utf-8?B?VVB1TG5OWXd4WlZmaWhsUTZQdmdMNFh5ZjNkS0dESG9YUkxGZDUwN2cyRlhk?=
 =?utf-8?B?MlozbWwwNXJseUtuc2xhTkpydHRDMzBrZGY2VjZSbkhPcWQ0TUJXVFl0WEhG?=
 =?utf-8?B?a0tRRXFtRGdubUp4R2tSMTZzaVZKaHh4cWRLemh1cm1tVy9QT0lXZXVjVmc2?=
 =?utf-8?B?em1uZml5aGFxeGFvWkV2UHk5MXNKcVpsQnJLRFJ2L1RvRWV4UndIQTNVYTR4?=
 =?utf-8?B?dFRTWkNJZlNrd2xaaDhKMGtqMFBCUFFyVzBPajQyTDVZVFNlVzRYSzN0NXBi?=
 =?utf-8?B?NFRHbStxZzM3aUVZVmhGS0JpK0d3bXZ2UzBFRVVERW9MWmlzK0ZHTGN5ZGNE?=
 =?utf-8?B?VkR0MWU4bWJMVzBvTGtSeGNKREFyZ1hENEM4QS8rTXVHVnlOV3EwNlhvbWJX?=
 =?utf-8?B?Z285QVM2eFFKMWE5L0pUa1laQkJkaHRPVmNveElwVU1remJveFpxWVBzcW5j?=
 =?utf-8?B?MGJzZlZNUHJuT1J0cDg2MlFreDRjN0o4aEYyakhXT1FKbFM0QnVtcWp2SEZk?=
 =?utf-8?B?T1I4QmJCUFBxMEZNZkFkdFovWE5pb21RNks0M2JJcDRubjd5RHEvVHoycFU0?=
 =?utf-8?B?QS9IdVdkMEJxaUN3Q2RCTytXT3RIV3dLdmRHVk1EbGdybEVyZytpSGpaelhN?=
 =?utf-8?Q?L4+Xb4t3VaerJlss=3D?=
X-OriginatorOrg: processmission.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d943a109-c763-4ec5-52c8-08df5e9467be
X-MS-Exchange-CrossTenant-AuthSource: SE3PR02MB9514.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 12:25:59.9126
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: e0544bf7-9765-4630-ab69-0b266dc2169c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +Rjja+PGEd/Ul6+5NmH3vaNBePiU/lCPw6OCcYnnEL/joxJE5ww/bAELZevAJ+n0SIA726VH6NtNnE516XFx/JCmycAoXkHr12eXfxkRtyg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEYPR02MB6337
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 12:26:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253419

--51094c418cc4b9f5421e46599a532629e56dd9178fa9db52faa1af728668
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 18, 2026 at 1:39 PM CST, Alistair Francis wrote:
> On Thu, Dec 17, 2026 at 11:45=E2=80=AFPM Kai Liu via openembedded-core
> <kai.liu=3Dprocessmission.com@lists.openembedded.org> wrote:
>>
>> Add virtual/sbi to PROVIDES so RISC-V BSP layers can select between
>> OpenSBI and alternative SBI implementations (such as RustSBI) via
>> PREFERRED_PROVIDER_virtual/sbi, avoiding the need to carry this in a
>> layer bbappend [1][2].
>>
>> [1] https://github.com/riscv/meta-riscv/pull/774
>> [2] https://github.com/riscv/meta-riscv/pull/775
>>
>> Signed-off-by: Kai Liu <kai.liu@processmission.com>
>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Thanks for the review!

Best regards,

Kai

--51094c418cc4b9f5421e46599a532629e56dd9178fa9db52faa1af728668
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEmDIuzd6zDfnnQP4VYFcxm0/Y4AwFAmsnyVAACgkQYFcxm0/Y
4AxInwf/UgG1dGAQcGQU+uCmWg3QRDITkgLHVloLNbHbvTFoyEpGrtKRVvnt5/Nd
I5GSKjIrlcD25O8UizmR8HBjImWarow1naedt9k7wDH6+sZgG8JTcIFUoC0Q4I6c
gvbTM6eueNIEc3p7McVZrx0f0cNzT+vH/ZU8nF9wlo+FQBEZ2E8xW+ugYABjiY7C
SPBbKwdZwmwRr4CR6yhplEjQmbZsjG/cRBBfN5fHWEInjtVN7ulcuoAQt2wsKhWJ
P+yQyf3YKJ1XU7efiGAqId2W9E6djXEaleQCJEH7K/3bkTB3+4ACNB9JBB7uex8b
6l7DqjEntoFEgKckwFLqQcdb5Cld4g==
=ld9w
-----END PGP SIGNATURE-----

--51094c418cc4b9f5421e46599a532629e56dd9178fa9db52faa1af728668--
