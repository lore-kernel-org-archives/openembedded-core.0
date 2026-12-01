Received: from mx-relay124-hz1-if1.hornetsecurity.com (mx-relay124-hz1-if1.hornetsecurity.com [94.100.128.134])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6386.1796110886527600484
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 23:41:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@witekio.com header.s=selector1 header.b=JMUqQvNS;
 spf=permerror, err=parse error for token &{10 18 spf.hornetsecurity.com}: limit exceeded (domain: witekio.com, ip: 94.100.128.134, mailfrom: hsimeliere@witekio.com)
ARC-Authentication-Results: i=2; mx-gate124-hz1.hornetsecurity.com 1;
 spf=pass reason=mailfrom (ip=40.107.159.87, headerfrom=witekio.com)
 smtp.mailfrom=witekio.com
 smtp.helo=osppr02cu001.outbound.protection.outlook.com; dkim=pass
 header.d=witekio.com header.s=selector1 header.a=rsa-sha256; dmarc=pass
 header.from=witekio.com orig.disposition=pass
ARC-Message-Signature: a=rsa-sha256;
 bh=H/oCCXjS1nEYKMgZTQAyHFLL30LYBbkBCe8IeWuLSf8=; c=relaxed/relaxed;
 d=hornetsecurity.com; h=from:to:date:subject:mime-version; i=2; s=hse1;
 t=1796110880;
 b=cNZ9FmN/5wHT56TppwOvJg8al7Hj0zDGXso+m2ButNFJ7Q3ROpwwCXZyE0YR2Vyx5ReGTwoL
 V5yk8Sj5UnlySvU6u8AlsnDvvTqvQUMSo3oapnziVX3qMkybKUlUcNGiqLYAKSwCYSfCj065r6B
 QagL3sSuGJKczzXCrsU26GeATk1kGkZreLQOfXX0bBI8I6ok2Fc4eGJVQG7j0I3gJtXO1QT3FUO
 7RH3eFTnFRRf/Y0w1wbTmAnPYCOWK2uq3VJby4ERzsLje49tVIzCPCXOpEKpv/XcYAK2jcwf/M2
 PUvrL3tDBdHmCWU04CxdU0qp+Al5cabg1PMgtvjCUVZlw==
ARC-Seal: a=rsa-sha256; cv=pass; d=hornetsecurity.com; i=2; s=hse1;
 t=1796110880;
 b=qwReumolwJ+/xzLO66wJA7BUAbBiISzLnJdDyKNEXinLXWMZ5o8olqSkgSE0c+1GKDHR65cT
 BxBzA7Y2HGnAhC0LjUxZzFLISvj2MfuTSAy4Dhr0aApDPH2P18LVA4NLo8NMSoDA3FXq7yJu7EH
 O0q2uftcjyDHPoc7h1OUioQgSs7obJmKpHf6pa4ozb3FaN6QSlA/TNIex44PM14yfvwba9cqWbC
 ByyYnS7P5gZCbZt6cxQ2fEx573IA2PZ6IpAMIiolJfUQ9Eit4g4sxhhaDU1r6z0wrbRHSDWxzZo
 09BluF2spqdViUR5O8ZonDKcyHFeucEgYPN2yM1NNRnSw==
Return-Path: <hsimeliere@witekio.com>
Received: from mail-norwayeastazon11023087.outbound.protection.outlook.com ([40.107.159.87]) by mx-gate124-hz1;
 Tue, 01 Dec 2026 08:41:20 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wgH0f+aylHIAvGLDobaSWDOmvk3SUmyqkr/bUphaovgyCx3R4AeNc2bSRgWGVUdkejjnyiNjbE4wGQVXBTvciuLZmp6ZKTFYuR2665M5+d5exA/synu59lFAQKoJaWzQZLVnBoXYmsLEfWR4AEZrtC5YRh46nNoUKNYaC3NyfoRlbyNkPjd1jue6+QOKjZXlqDLczB26F519X6ivc0Vq8JYFxsk1p2lHHHL5ecVHWznAABEPJjf2qbhV9YQwYuciZ11fwZ6RT47MvfS1RGbweoTlvKMBLI62OCPKI1jGMalLwMAhE8PZtNaxUBbaZpxAQmmUqs5arg5H82JM+/SP2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H/oCCXjS1nEYKMgZTQAyHFLL30LYBbkBCe8IeWuLSf8=;
 b=NErF9SGOXrHt4NLa7geARZTcSpJ19RqktkSIpPdnINZQcqFxxRAFVQ8+d+NR3xpHpnM6BFRHsv3iTgbP5TIffCURcdkiNuvwH60cNHL84/DDpHpiVXJKR6jLWwrRLZyHd266AoFG1ddxHwxzdfOH3Gc1rQbGVhCvcjbQcVxyLtXplguIMVOZYrzF8o1ssgl3yhfdFvIjs2drjhzsiJd9DFhAyHlgloGRFlUArDkPuTUTsn0D5bjUNEc+T64XO/JrY7NTzwK4OOzXvnJtrzhh/lKxOGZsNWe7kYx2XMYHPlPqKwmkIu64iyB+VdLrqfhAztG7NmEGZ7dQ4ofSjkPhWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=witekio.com; dmarc=pass action=none header.from=witekio.com;
 dkim=pass header.d=witekio.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=witekio.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H/oCCXjS1nEYKMgZTQAyHFLL30LYBbkBCe8IeWuLSf8=;
 b=JMUqQvNSHebuWRE4F3iIVhOyNkgjnka6mEhXAswdWeOCBKZ9q4mtl43Y6biYjl46joaf0UMnewg0k/9D/502RvC0swUMLTbMp90E/FXagRTriqNEdk/VIpQDrobzwNwVW9Xg+fjeVzFggK/IOR4mBm2RSjGiCITVvyN/5EKllfOr6Pgq9RG+hbvBYn0N1JOpZ+PX3qP4mgLTfSHQxLYnRMJqPJXCcWlY4gnskziK7fKm+qmYP2y5z1Oz0j+vgbyXb1kMbrD+SqztUX5g/mVlW+bF3vjwfl0JGCeuBQtZsBaf76FlfoME09cGEl3rRnIukXj6REaWX9DE/3WYYBsv2Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=witekio.com;
Received: from MRWP192MB3504.EURP192.PROD.OUTLOOK.COM (2603:10a6:501:87::6) by
 AM9P192MB0920.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:1f6::21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Tue, 1 Dec 2026 07:41:08 +0000
Received: from MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
 ([fe80::e437:672a:5abc:a0f4]) by MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
 ([fe80::e437:672a:5abc:a0f4%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 07:41:08 +0000
From: hsimeliere.opensource@witekio.com
To: openembedded-core@lists.openembedded.org
Cc: "Hugo SIMELIERE (Schneider Electric)" <hsimeliere.opensource@witekio.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [blacksail][PATCH] efibootmgr: backport get_entry() fix to return entry once found
Date: Tue,  1 Dec 2026 08:40:19 +0100
Message-ID: <20261201074019.4112722-1-hsimeliere.opensource@witekio.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0136.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:377::11) To MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:501:87::6)
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MRWP192MB3504:EE_|AM9P192MB0920:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fe2892d-04de-48ec-e73a-08df4f7e7662
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|10070799003|366016|23010399003|1800799024|261009223027099003|18002099003|3023799007|260925021311599003|10067099003|260925021911599003|260925022911599003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: mryyRRCczZZ/mDpH5Cp/Jqr0KDquMSz4J6WNhLekzG9bt+eSQUbzjjwmxpU8hf78rj57QWtPldDpBHbbBcxsEGyNJR1lXxqI1MOBcGfPCC//BSlPK7HkgM7puELfi1ojj+0fv4rQube5WR/IQEZJYxnMCsH8xSAP0Ru1D9ZznJlWpfq0Y2CEzeA8roqUu2uRu2sD+QeK23G4rZ2kyNyRLDgLvGuHIKDtlonahDROhe6SajMCYkJC5Jd5dz1pppe1ol+hD5hSGDFjNpIEShVDE2QCQ7yloa5EPVisltgUlh9ho6R1PvPtxrOjjQROuLmARp2Wi6uZcSgEljGQHzi7dNwtBhG6EmylZKNLRZVc2cIAm12FqbUIDbdK8NbmkuJR5rqi/AHMG1e2nnI7j5mJ2v5gdgdO53x/6/GP+sx1nDcdoNznSZeIHfRkC/tObYfMZ5Y0AwPkwqL4o/R4stzBRo8yHPdicLRFsroDUk0u7WHQVT55kzLN6KrOxQtCk1CowxeXJYG4laL7FEx8Btj5Xd2HnF5WwomNiLvyK7Zp2S1SkVZX2UD5m5cVga9JageasPCXB2qRjAV+Mx1LFY23k8ZiVRyaivzJMlwck7dKvuuOZ4kDXUDyM+VWyQ1l5/oXHpVbqe4D5yECrYH75FwVg5Htm3nWIBMLyPDRcd1H8lw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MRWP192MB3504.EURP192.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(23010399003)(1800799024)(261009223027099003)(18002099003)(3023799007)(260925021311599003)(10067099003)(260925021911599003)(260925022911599003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8bf8LS5mWi6a4A+eu0IBcyTPo74ete/tg/75cuX0bv1LFwG0T8U5u1tqUHSS?=
 =?us-ascii?Q?SWwJ1EovuyABBVSgoG9N3ssyqRv2oCEDC5zUqQ5HlxGAK/MPXC1g+gtA9RVq?=
 =?us-ascii?Q?dIh1QLKmFML6Yd0vkB5jctyhpypwf8vOrGOj0L3q82NecriQd+MVbg0AZZAS?=
 =?us-ascii?Q?N9+keqpIDYvnXcHoBFiPxPnxqCUwSkc2ahVsV+QaC1lZDqEeJ6A0zfesj5SD?=
 =?us-ascii?Q?Bv2TmUP4uZCqMYVlugHHovq2wvq6pPUfg89UvEsTl4dgNNPurwU0/Y75Dssd?=
 =?us-ascii?Q?kC+yh8qjldCXUA2HP45MlYAxIenBZwARx2vpp+mY1Q6ZJ8pPpJqfru2tYKYM?=
 =?us-ascii?Q?IyDH5x1EnsWeaEosNzcaEtOT8IEZxe9YAKOucBSE0D7/o7SPAcX/9DNvnl1z?=
 =?us-ascii?Q?ALGBzzn5CxE86SOpXvX8/0Y+BpSCiRf4rxWW0ZO/7yDi518xZuzM/cDmc2fw?=
 =?us-ascii?Q?MSmsd2P1r4w1RYB5JGnOqgXDvhoqkQm7OE0U17XIi1BUoHCOJXeTWyCvQIOQ?=
 =?us-ascii?Q?T84r/asSaobNgqxIiy2Xe8Xq9mxkPgtrU+4HWMRuGQFuxjCNotDr37EGSwnN?=
 =?us-ascii?Q?/Sc/zzcEo8+Z7y+RuujRWGZFhLN+Oq4rStpRtFRFBA6HsinH0/xrl5Apvaj9?=
 =?us-ascii?Q?pL80Zj19FtJkjoX100QKvY8qjIBj2KMl77vHLyq7XRNba/eWxDVnmEj1FFz0?=
 =?us-ascii?Q?lBjBg1C/ArD92wnQpZeWmHube3Fccqop1WY1/HcG42jUQfwXivvbo2DjXZJU?=
 =?us-ascii?Q?VigFKeMC+66nJbqtUQ/YcgQ2vGlFjJ6+c9XwrCP6v+LX/9DTJiJrw51xQ8CU?=
 =?us-ascii?Q?hvnVWPbg5gL+lpl5CcHPaN/7IBcgAOfz1lwaAnAHrBWo23csuvScLMcq8BU0?=
 =?us-ascii?Q?D7lAMZijNhiF6clJ/Sao6+1JtaOWR6dZFbn0ASOgh9GC2/MxRWrIws9MpVQ/?=
 =?us-ascii?Q?3C22/3++Qa95mYS1X12IzSphZUnjyakIi+0LhPIMC9HhMVFlxStXuEgwzvz4?=
 =?us-ascii?Q?mTjM0/2rRTKlJqcofI26y6FTcj360yiP9+CiV/DMPER66G2kKydTs4tufdU+?=
 =?us-ascii?Q?Ppn4JQzQY7+CTyVb3qFZinU28diWB8CU8OPzLepd21MmDqOBNFbfqYqndyhl?=
 =?us-ascii?Q?5nIRQwz4UNYzIXjTuPLxm15wylX0+OlQJvLhy8+TwTEw8fDeuvmxz4SL65bl?=
 =?us-ascii?Q?gjHv4mbyhI0chKqbhPxIS7JIw/vFPCBeQdyw/vtisVgpGk0kEYhIuZQX8ySy?=
 =?us-ascii?Q?mMS8MF0qQiNNy0Dc6DaFRX1hA5QDJTfXupGhQinEsg+Txg22RoQOmEESs3vo?=
 =?us-ascii?Q?J7+/SlRL3dnrq1sR4IkNWVP3r2MHGGhCBO6zvs38QA/b8N7NF8fdL9dEK3AP?=
 =?us-ascii?Q?z3oVLb31bxc5SoRqjAjJSBF378QrSVT/jAUc2C4r3yK/Uz47ko8AiQT7sHZ2?=
 =?us-ascii?Q?/yk7Pj3EW+YAbuuVJNYegnZAEjZ7B6DgWvyKQOt85O/beDHMO97epS/NvLBH?=
 =?us-ascii?Q?2YZbEwcUjSftWPxAslY5P4oPY7WRWjfVLarAcyEvL/lL7IdflqR3A5W26o8c?=
 =?us-ascii?Q?4vVRf3XGDhEsxAgnCU4oC7pqu7NX5kzn8U9W2G0N6uzqIM44rvOwg4Ustx3d?=
 =?us-ascii?Q?O1bNZohYBp95F45IDJcpu1CSA+IotdbpVQD4pFf4Q01aOp1bFp5bxyh6+X/S?=
 =?us-ascii?Q?RoaeBI73SDXryj9ldVrdRvcKoNBJbV1vviWIlNR5mbe03c08oPtTUVYJDEIp?=
 =?us-ascii?Q?frpHTlYNPPvSfjP/xtR4HInURe7CzqLMItkfH3kVmm+1R9/VFMINASQqa2V8?=
X-MS-Exchange-AntiSpam-MessageData-1: cN/eOeWWNF4GxA==
X-Exchange-RoutingPolicyChecked: Lb/h8m1m6CIahFPQuPDQdeCmB5l6SH6MLzZknwjVK5nTofMP37Suvpsv+H+zfgJh12EPjFhe3v0rQWD1h1KJyHwsmVvkQaBfJNlP0dFW1iArP9qBHXKuMUIcBkKgFbCiBjh9oLoWqbXMWzkBfDoFTnTUj8HMEjlI5aT+HH5ICrclfdUJ03MnIT99FOBmcjOwwYru1YzZGqOApiloTV/CjOCocwCJm/OcVX83EvCapppPG/dWvZrNIdbJFi1wDTmwlIWA9jtdB2UwRmK4DfhyNo9u1sJmzgnxrZlgEDsluNY/zx9S9tC3Bfa91GRwzSw31nfkxYwllKbCdSThlaex7w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: yfQgb+qoE6XLEQ4/fxirEkL2JRhQV8EyAe/0QVZAct3ndJ0AcefffdNDWXnvFCJOm916D0dfmZN7U48EXKnQbIbbXm9M+E+iEGj9xhypPKsKK3iT4FlMLcTcJ6hrfOI5INDW2uq3PpEiAiNULxvaqsQKS3j0Q+KXLdz9SjWV1m2c1UnLjZppGeaRxG8oE9JHSL/0rs7gYBfZ/e6vvZGbpQn0ml1Te7ufegpoUStGMDIc1+9IKu2lmNlo0zbZ8BoiUXQnGZaqT1CjOtvUF9GKry69G8eo9JvSbj+xSi15Nx7vLcn+UIgp16yY9kAPOnZXMDCvQCCQp3yDC4M1nev/jiFziPmEEUvjLQfUakEo/omsnfov2/OnhjxH6SmyMk0+vPkLPJg9GnZE1xVCJ8pPzxsobh7pbvqEJDYjvTErcxVaQPHbodj3Vq5Ah2JCgAZjUpsatQ7+N+/3zHJOqSu/ySnWtmcq/lofc4z0UUTJMSus5FURkEErRUsVRRQ4/kl/auuMWIxWB4Tx7Fsd1tO8Al0+xWXyjHaT0Rp4UQuOEb/qPDmVXqhIeDvZbvXMRlNToSVcG4eM4NdUYMi/f9CtQ0q/mbfPaXN4bUmZP6/xNPBtKvxKSlSqyC4b7qO92XwK
X-OriginatorOrg: witekio.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fe2892d-04de-48ec-e73a-08df4f7e7662
X-MS-Exchange-CrossTenant-AuthSource: MRWP192MB3504.EURP192.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:41:08.1633
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 317e086a-301a-49af-9ea4-48a1c458b903
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dJo7dubP5fuvVfY/idlwOawwc43xkeml5x7SPizNeuMhBvKLZJkYkDSiKV5kk+HObHZFyKFlv+hOUo2CsWqiFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9P192MB0920
X-cloud-security-sender: hsimeliere@witekio.com
X-cloud-security-recipient: openembedded-core@lists.openembedded.org
X-cloud-security-crypt: load encryption module
X-cloud-security-Mailarchiv: E-Mail archived for: hsimeliere.opensource@witekio.com
X-cloud-security-Mailarchivtype: outbound
X-cloud-security-Virusscan: CLEAN
X-cloud-security-disclaimer: This E-Mail was scanned by E-Mailservice on mx-gate124-hz1 with 4jdt9f30tFzphx3
X-cloud-security-connect: mail-norwayeastazon11023087.outbound.protection.outlook.com[40.107.159.87], TLS=1, IP=40.107.159.87
X-cloud-security: scantime:2.390
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 07:41:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251693
Content-Type: text/plain; charset="utf-8"

From: "Hugo SIMELIERE (Schneider Electric)" <hsimeliere.opensource@witekio.com>

get_entry() does not stop when the requested entry is found and keeps
iterating over the list, overwriting the result. It only returns a
valid entry when the requested one is the last of the list.

As a consequence, every command relying on it fails for the other
entries, e.g. activating or deactivating a boot entry:

  $ efibootmgr -A -b 0005
  efibootmgr: Boot entry 5 not found
  Could not set active state for Boot0005: No such file or directory

The fix was merged upstream in 2022 but is not part of any release yet,
so backport it.

Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 240b76752421983ef0c07c1becad4a3217b019a6)
Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
---
 .../efibootmgr/0001-Update-efibootmgr.c.patch | 31 +++++++++++++++++++
 meta/recipes-bsp/efibootmgr/efibootmgr_18.bb  |  4 ++-
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch

diff --git a/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch b/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
new file mode 100644
index 0000000000..6727498dd8
--- /dev/null
+++ b/meta/recipes-bsp/efibootmgr/efibootmgr/0001-Update-efibootmgr.c.patch
@@ -0,0 +1,31 @@
+From 6e85adb6ac0dbab5e1aefe8e262c8260f60b2cd3 Mon Sep 17 00:00:00 2001
+From: kmicki <1463619+kmicki@users.noreply.github.com>
+Date: Tue, 15 Nov 2022 14:37:25 +0100
+Subject: [PATCH] Update efibootmgr.c
+
+get_entry: return entry if it was found before reaching the end of the list
+
+Upstream-Status: Backport [https://github.com/rhboot/efibootmgr/commit/3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e]
+
+Signed-off-by: kmicki <1463619+kmicki@users.noreply.github.com>
+(cherry picked from commit 3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e)
+Signed-off-by: Hugo SIMELIERE (Schneider Electric) <hsimeliere.opensource@witekio.com>
+---
+ src/efibootmgr.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/efibootmgr.c b/src/efibootmgr.c
+index b980bcd..4b15d6d 100644
+--- a/src/efibootmgr.c
++++ b/src/efibootmgr.c
+@@ -1192,6 +1192,7 @@ get_entry(list_t *entries, uint16_t num)
+ 			entry = NULL;
+ 			continue;
+ 		}
++		return entry;
+ 	}
+ 
+ 	return entry;
+-- 
+2.56.1
+
diff --git a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
index 8001496fd0..8d580830c5 100644
--- a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
+++ b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
@@ -10,7 +10,9 @@ DEPENDS = "efivar popt"
 
 COMPATIBLE_HOST = "(i.86|x86_64|arm|aarch64).*-linux"
 
-SRC_URI = "git://github.com/rhinstaller/efibootmgr.git;protocol=https;branch=main;tag=${PV}"
+SRC_URI = "git://github.com/rhinstaller/efibootmgr.git;protocol=https;branch=main;tag=${PV} \
+           file://0001-Update-efibootmgr.c.patch \
+           "
 SRCREV = "c3f9f0534e32158f62c43564036878b93b9e0fd6"
 
 inherit pkgconfig
-- 
2.56.1

