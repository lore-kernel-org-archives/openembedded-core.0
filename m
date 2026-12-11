Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.2])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9096.1796985567587063299
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:39:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Ygj7sab6;
 spf=pass (domain: est.tech, ip: 52.101.69.2, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eP7kB40XtwD43YfN4f/NztVX6zAu0Es4kselbQhbNiLabhECsoe7plAJUKLojZ8ej3pnTWCxNwlgSMuIzA5QX1t8AhGKfeqMlrh7UlRd8OOWEpgwY3ZRkwVHGAbTHlVafwl8SuLEApWe8wIx+BXf0FOzmZdEOSu288qxgVJGgh81fIUduqRdMeLrVZTt9Bt5Ojb5IIdVLtRgbAUfMZJY719GHR2Zwjx5FP1fXEI2fmWKE7TVhGd+pS0vlNtTL9HYfvSkmHf0d2yeH6yhndD/HdnUGgKInpP81CUGRNfOGJFNyCGigZiv1Wwp8bSocz4BZ8eo7OKs2zVpcskwZREuog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+B2dl8DtU28ZPxPHsRxYdZ4LbzjcGdg0PGTxkoIUhzA=;
 b=mDGivDtU7OXq2x5OOOBua9XAF8sin5KfMqMtPPBjiDqG7y0jSAsJaZ0kR8wfmN95rG6Uny0i72/F/+tGK6GlaMd8/I3qZIa5yGr/tS8JEhoFQULrWrZu7yqsXywT/yf/WEVA5+mppmfDuw8cehN/c0sS/HstOLmASzziCo2k9sbptP4NyrRqK6eLExuF1PY3Ofi/gAWbssUHrNb+rEEZKbJfd/glPuGOKtheH3TGwIYTzpLHMNLhgyZALkz/jjTOPAC/js4YF/eCP9Odj1c0bvz7YZL1RRr7cKb31KgrcSvbSBAWhoOsyca0kVfgHmZ30JqFM8GfVdrt/cfIFl6W6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+B2dl8DtU28ZPxPHsRxYdZ4LbzjcGdg0PGTxkoIUhzA=;
 b=Ygj7sab6PTmi5ypdsMKXqWoTOIds+nBLQsDgSkG0xB0Do3n6siTNxKnPKkvFpPdtJFIB9hiUc0aoji396SBp93UQiwVTz0UV7phPIYjVyAOw1AGK7J0ZCRK2BnfsaM+MD9BmRjgRc/i8qhZRYYCziQNkwzWN+6Sv5B4As0AlyoVEgyQ4dJVETOcqv34zpCa2dA/c5b5H5lQrx0ogckrQYjlZUQggX/38wbesM4Qr1gG4SQNSyAlX1LZ4/N2FfcT6GlR9FL1Jx7FBWtHK/Cv7EKNs5tz5TpTujm9Vllgofp3BGPwkuqPQ+N1zqAnmlLMOp7IZUYSkcdh3rbCAJA9BcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7P189MB0884.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 10:39:23 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 10:39:23 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/3] Drop obsolete Upstream-Status: Pending patches
Date: Fri, 11 Dec 2026 11:39:18 +0100
Message-ID: <20261211103921.70288-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0401.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:189::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7P189MB0884:EE_
X-MS-PublicTrafficType: Email
client-request-id: d42a01b8-3c79-4d46-88e6-bbd6f0a63c9e
request-id: 105b5811-53d6-4c17-ca73-08df57730545
X-MS-Office365-Filtering-Correlation-Id: 105b5811-53d6-4c17-ca73-08df57730545
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|261028144727099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: iBwSPco0hZcUZKVz0/hLH6MsS01Jz1DEP0BBj5xHxotcpXqBRXtl8rRA3/QEldeQc8E/SrP0iEx4LSNfcDl7whgU4EQnwwqZyHCSjG02Tx8Cst5EsEzE8KIxxo2sqC94Jk/eAQARUZ3htVvjheqhjgYyCBYq2jvafDeRGEpkzPgP1FK79JbQP9LxJflCdiLOJ7SA2xKYNomVX1UW86T21FU6LcktDcq73kwKyXJmtZRNJHk/xM0zNWUFfJ8wKgkR9K8AZVdT76WIOYV0O0asBq+lQxD+kE9PmTlxXHeBxJvqc19N1V3ZgNhTtI+Pu+4r1s7ve5eKOLmRh71ednMKglxzAQiIdKHum0wddolSIlSvxNJyaZ1cMNb+LSrFxDktFX9k7tbQV1GBUWZ2z/pXVmVCKNFFutukeEM1ilml0O7sFZyTLKN2i7dKjIi1uM1fKOGlnapp5xSC5Cmnt6M9kLefICWix7QYUNGZWF6z7a6BmIX1efSL6CUe/aOhUZmq8z1g40uRoeoIAyM5VoWVIvEj4yT8xc1HE69FqrboUuIz4bhdGRlm6xAuZtH3cMC9/jvGaA8hOUjFShocVSgr7KUlZ52vnYJfFaYaBZdzLX6JrgbiabzBmySjrqpBvdsoGTbgngnsfbIs8mKybc5rnqL98tELuJAj3C9PI/g+NRk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Bi/wGJQY1Hc4YqADXYuj/y5HdfuhWBRa/Z3MzprUBJZ2k7QScXmY5CFhPbV3?=
 =?us-ascii?Q?fGzyQZt66xiwM4pnA5/pYyXks9u7Q5Sv45iRROiO9V8znqan0ze9+pbUgxgP?=
 =?us-ascii?Q?tph1PR3H+XmD+upPRDuMtPyJiYZrNhePjfc3jHSNxLTCN/3qRdBzzVlY+kp/?=
 =?us-ascii?Q?WwwrGOm1ftcrTLc7sjpaG4Are3eeG4WuUD/jycq3wLXs/HfS94lK92tFgvmY?=
 =?us-ascii?Q?zv80oOynx/7dfj++1iQ0JyjpYtTz0MORkTYRKuuF1q+58dVWXX2/B3d0i8hS?=
 =?us-ascii?Q?YgZSleeIPz1imwyzEJXTuukcFVqtIQ2+PYyZAXLMLJ16ninC0hYqsgTo+tln?=
 =?us-ascii?Q?OmHxSq5ZvE1+coZ/G4N8lKu3oNXaXLbciH40E3l4ds/QW+8UD4f3H3hvCgs9?=
 =?us-ascii?Q?TL2UHI5TBNQlI494sG5h4ndyRekLpEXsVPZhMymBtbDNPjEdvHY1aG605E8D?=
 =?us-ascii?Q?3aq/T1yMO764hpQKr5uw4o+RfgSwZqfj989KIveodO87sV9WsHw1/ekqjqqC?=
 =?us-ascii?Q?L744ldBTmrK/cUfG5qHJlrdQLObPLV3xfaVDiNYw5ZWmhZWjBGpBT0OwI8z3?=
 =?us-ascii?Q?8Njiua6aEdLm4TDlq7t1yUq7Csa3lr2u32AGQeUEzgs/ikgtfPKvMNR5AU02?=
 =?us-ascii?Q?SiEUP18rkOaQNNftJBa9vvgHtdt7kRvSwaPvpzUMtIUq44aI6zjjIpXUQ0b3?=
 =?us-ascii?Q?hInZlSiR4/YlP8NWExyHqe29uefFliw5kyGVyfG3CNltTVckKzSaxWIeuRx5?=
 =?us-ascii?Q?/uUBbSxQIkzw0T8+Y3ykPAt3+oDBplH6i44051cwGONUsLP+MpQEtO5dmXi/?=
 =?us-ascii?Q?U4CC+Ne8luuGYy+3ttKZcj5QsD6RRK8WJT5MRs68gkaG5mn6HF/KpmML9qPa?=
 =?us-ascii?Q?K3hwsulSsvxvAjGhChWzx/aYNIFB78sENkuxwdcbdYA2JhYSbCf4JM1XwPup?=
 =?us-ascii?Q?xwPmWFsZONDD/okp/elpCVn30rjMxYdGTqXFUY+1hzdGVuVfXn3WoMPqgOhP?=
 =?us-ascii?Q?TaXucpGpG0p9TfVIbTVYqv42i7j48O+p1q8czj/+uBfe4EvNRtOMUppCXMgi?=
 =?us-ascii?Q?2QovTXr+5qLJqOeOraUw6oHgTJghI6JTV+aJP8ZZUyB9tb8KYVUUj/f2rMZj?=
 =?us-ascii?Q?4/JCV1EmVjE4NPlJt2rEFMx7KfGtxkMkbX3OxfqS82WM08Bi6P9xIr7z/Jd+?=
 =?us-ascii?Q?44QZlHgvxboD73/ghVxWoAwh8I75aOtJjHd2FvyXmcI+KUYE0Fo5W1yu5JX8?=
 =?us-ascii?Q?KD6hbB049MyPnNoutBKKlN+ED8PIE6lPXAk0QNLFi50evWz6NbM2vd4WMrYs?=
 =?us-ascii?Q?01tVKrwUuGm49yklmlPUx7AQXm6Sl3wBj1gjmAFcSnBrLflkBFDhn2drSGuM?=
 =?us-ascii?Q?KXRJPm7z5YkVrdAPkSO9/nAHU9rWiJCX/Q6RgXXQe/eALXky4kAEdN865Wvb?=
 =?us-ascii?Q?3R+vhkS27EfTpdMXcZUf2EzDKz+YlTR4NZxLSLW/R5u+jHUJ643j4x6Xgft9?=
 =?us-ascii?Q?FmFaMuDx1YdpcBMuPid59VfZEozVi9zfsoWrxpdEHpSKbqGT3JH/Dvm3sdtw?=
 =?us-ascii?Q?LOLbJp/4WAnCrIXViSPcGVkiwA+/r+6fZkSO7O29neZbwYvuOyH48YHHOY1H?=
 =?us-ascii?Q?zOCmv4GwGpQ5xSNY2UaLYTM7CqAXTSoaSsb0KNJIZPMKmWqcJRhqjBb6jL3E?=
 =?us-ascii?Q?S+aubCO9MIK+zYk6B8TSX7NqJtp47zfsUDtnbdcsMg0bo/7zdqQa734fCRJw?=
 =?us-ascii?Q?cG+S24TsxQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 105b5811-53d6-4c17-ca73-08df57730545
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:39:23.3096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NfqWwfWIi5N/Ald72hcU+5jsC9ia3+dIbilsjp9aKvv0EMN53PMXeWf3pbT6HQK4xCeLS0wfj1TSfX/veeE4lY3Mpy1nYNUAwijIKBwkvwk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P189MB0884
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:39:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252611
Content-Type: text/plain; charset="utf-8"

These three Pending patches were valid when added, but upstream has
since fixed the same issue, so they no longer valid.

Jaipaul Cheernam (3):
  gpgme: drop use-closefrom-on-linux-and-glibc-2.34.patch
  valgrind: drop s390x_vec_op_t.patch
  gdb: drop 0006-Fix-invalid-sigprocmask-call.patch

 meta/recipes-devtools/gdb/gdb.inc             |  1 -
 .../0006-Fix-invalid-sigprocmask-call.patch   | 46 -------------------
 .../valgrind/valgrind/s390x_vec_op_t.patch    | 32 -------------
 .../valgrind/valgrind_3.28.0.bb               |  1 -
 ...se-closefrom-on-linux-and-glibc-2.34.patch | 27 -----------
 meta/recipes-support/gpgme/gpgme_2.3.1.bb     |  1 -
 6 files changed, 108 deletions(-)
 delete mode 100644 meta/recipes-devtools/gdb/gdb/0006-Fix-invalid-sigprocm=
ask-call.patch
 delete mode 100644 meta/recipes-devtools/valgrind/valgrind/s390x_vec_op_t.=
patch
 delete mode 100644 meta/recipes-support/gpgme/gpgme/0001-use-closefrom-on-=
linux-and-glibc-2.34.patch

