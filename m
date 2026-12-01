Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9279.1796127078219381863
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:11:23 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=DnoNThy1;
 spf=pass (domain: est.tech, ip: 52.101.69.22, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eAfu0KHRu9V1lrTAFqsaxp0Ml6rvBqU1hCa+HCumiAxkId2eLah72pb7X97jIfRbDLxzsmtA9Gk+VxkSWM08KBIgLOZZ5PyGtwT+oo5N7NkQoeN48VelTZTM+LXExXeK5jgkz6pHJ+deFKt2XIECJb3ZqoV67k1HBVl9n/9wOabpQ39m1UOAj6CVXZh1zkdfjNoKyArQCaRB53GwehQJav33PhW+jQNmzjzw7DeFSaUHIpRs12iBb1BfXgDi43oPufO9k3QPVWzcbG/etFmmAz14EVTNTjYS1jmAfMwLEzA4EECtQkiziVYZGtk4NB2DvxzU4JgUWlqlCNGtedhciQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6eM13wdzf1shs5+tcPBKHpIqvRqZoCRjs4991+ymAvM=;
 b=ofevic58MYzYEHwA/5pDudtytNClPOf4zw7fxaJHu8dWLxegSf+QCTPq7F/jUIAIIO/J2bWhNv8MTMz556i9a6jCnvf0WNk71Uiyktp3V4duG2TD+86PT/ZgNn/ys/AMarM1tJ1ovgNuO+6BT5COHUDU/6nCY6sCapmLuV9EwoY5qA9mNPUVBfx61c4D/ioupFA8hG+uy/RRmTf92PluE0QfldIZBUuJMVlYCkUWYLHMgOuptwAEbvdQYgOkH9+S6QX4IHol2MD4mQCU0Q/iYfKPNDiWIQ0mGSSCeYjUXtgmVNvGK84MrqQtjkzmUeeWrOPN9Ui55jZUgqJ++NeS6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6eM13wdzf1shs5+tcPBKHpIqvRqZoCRjs4991+ymAvM=;
 b=DnoNThy1WgQsRY89Y7YG3Iy9XkUfqySjSsIme5G/xgrRQReY22Qm+YHSsu37X0y2ixMiNP5edvjbpCPRhP7tVj1qQjwRnjgDOFJwmqpSVvqPQ5qFHfDvte6pE6/zMry2xbKWn3L3H9VQIwR17MNHTs/pimsZKidxOqlxzU8RB8OnTGSi/DAyld4x3GQuslmbi0U4kMI7GVs2qu0n87fiFKDbCAWj0SuscLAFmKyY6g3tHVNNOx/vo9rL82MPluZDIeBmTXIzMF2yXTkRw7xUXe5YKamb12/VPa2u+IW//ugGROVHZyQF3jOeuOLMfY2XTVzWbHFv9YejfMLrOMNdbg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P189MB2535.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:1c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:11:21 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:11:19 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/7] tcf-agent: upgrade 1.11.1 -> 1.11.2
Date: Tue,  1 Dec 2026 13:11:04 +0100
Message-ID: <20261201121106.51697-6-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
References: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0190.eurprd04.prod.outlook.com
 (2603:10a6:10:28d::15) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P189MB2535:EE_
X-MS-Office365-Filtering-Correlation-Id: 4548aa5f-c7d3-4f02-941c-08df4fa4353c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|56012099006|10067099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261009223027099003|11063799006|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: zxO+At2g4eaiM+51F/gsmJiVXO6NykDXJh4+irodAIAaK3eYvqTAVckBoG2GLI0SdGGwTNdpIHv+f28pxKDPb05Jq37aiuzS32SSTqFqzwqLr4EWZnrsvVzpWbSBJFWJKkQ/PGHVwy06KIglTS2cHjzVVijg2smDqmJA1YFV1d4mNmNZJrRjXDBkcyGmx8bCvtokbYZYtwnS17+1mJAy7zQJZ9U2ss6ehwkkQ6FzPdJ6B9SnceF2Gg0prOIjVL5lHJDryNDc6XXtezhb2HUrUB5GvdzCW9cv7jCqfHX21rBWz7tQxuNjUwwrQvGMzTnDjvgroy7mZBkAoAHYY2ksFqXf7qcYJuE2QrW1GdieKpxukd2wnmiHFKN3S2ERyeQuppPIHNTyuggGmKJM2H569kdp8BKohrCBu9rX71BXdLWOjr/3VJr5UwL+JjkcCgKxCV9U+5spP3azigtrDA/z+FpCj0a1xKR2lzVhLSXjRZyz2RahGGnyX9FRu7EeQ/+uhtCzOdeWwUqy09ebdvhtS63Uh8fzhbtMKaBmB7JUdEmNxgDL690ITxHZZnBoCRP2VfWy016iKWjfRHW4WLI1wsSI7Dkmu2qIiBmAD72qia632ca5DZWDfKyS4Ku9dS2y0B0lHWeMIJfAB4fMARs9RzA2SIP82cCfRFz8Blktkwg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LLDDKIwmA/JA9p3MYk6vDb0uzKLjdoMxbOTqQUN6BCACT3St1QSdyxJ35CDN?=
 =?us-ascii?Q?fbuugGUtmGV3xLPr0UZxyYNGcSU91hf4H5jjO3sNmQKtnv89vy/3yZNGxln3?=
 =?us-ascii?Q?LKyBHnzcp+nYKQAn+lsajYX0kgpLGgovHmUbBHKNjhTf+NGRPqlbpxPG+H59?=
 =?us-ascii?Q?EtiFI5nypCQOsA1oFpLF941ILwpLWk/G9qXWaj2Emcb1Jov6WIQfy7TRxhM8?=
 =?us-ascii?Q?KHcs5L24X4y14+7ZXYvy4QUH+g8nR8IuMXGkB80+nJGRnBKmSSQcdnKERpO9?=
 =?us-ascii?Q?yO9FWv9d8uTRVY4jtm+kHakq4QMsylciyAl629Qz9gKMN5T4Sx7L6sah7x9H?=
 =?us-ascii?Q?nciLVk2jpT3eobvjuLyver9rAy0dIOelOcoCmkSRPtJxHFq3XuFTGop2a2eI?=
 =?us-ascii?Q?uNVuVXfnHrcKJI6+qis1NKxPL/qljQRWSDop1LxUSOUahHSFr/lq/Y5/t0By?=
 =?us-ascii?Q?tJlxtb41ysFXy1n/Pc4q0gzSEudgawPZTwHb1Uq9SSZa18a1Mt3kQFbrMu36?=
 =?us-ascii?Q?6QUJ3jDP/tY8292Yqy/TG+i/HzhXS3zAWZ1B5T4vnNQRLwSCV625rsv4JXnG?=
 =?us-ascii?Q?zM/uMbL1aFJY9rYnQmyATwJb0iRjoRfnByedjj1sPzd7H0Z/WyMhming0ht4?=
 =?us-ascii?Q?GRMA5nUsL6et8yHWfTjBB2Pk5aJ/Pm4KnxkZfNNizunoMMqCncDtOUyi/uax?=
 =?us-ascii?Q?5d25tHEEjvNTFyKj4BAkKN9FRS/00C0xFoIrjaL/oVg0V/EF0VFKuiuE1oNB?=
 =?us-ascii?Q?WB5Z6KqkCp2Db58cIgevZnTXeKAZ8wGEogbn/bg4hQs0FaL8RSPC3tYFdTqL?=
 =?us-ascii?Q?bF15Z4r6TGWrjFxY9co2/0nm6zXcf8Y/6GSrcOdLW4VwEiyy4xtBDQWn7gNp?=
 =?us-ascii?Q?YfN2xCQWGtabUJZtIDQINmZcMDCE8ZYnqM6u8kQpZ8EDEbk2aCX5kiL127DX?=
 =?us-ascii?Q?Tsaz79n9ykuHSLzodMt2mUv42t07GKTONixcHWS7HWQSTRewEmBGD6jO+bWs?=
 =?us-ascii?Q?XCTSpCvCOlGuF7PvfHKxMHDIOY0CsDJyPGQutyH+oTQTXUyiGgT4g/EL3fEH?=
 =?us-ascii?Q?XRHmuFudvH+3+MhSvsCDvXYQWgwPhpaHvwPq0q3FdPmaC0BWUoT0DIA3kY3l?=
 =?us-ascii?Q?0mHCn/1ezr9hlSy6C56KyL9FaptKDMsSBVltY33W0+G41haLI94Wr1mYvwwT?=
 =?us-ascii?Q?HkpcCPA+oOo9IjE6ZgJIZ9UoCk/pKJx0rF7LiJMlvDSUxAEpGaow1SvWpsc2?=
 =?us-ascii?Q?7AieheMEi7JT9HbajFYyLR5up1XJQLhEcTAh0kAHOmQZIUIoB0myYh6yvxGg?=
 =?us-ascii?Q?Prmgntancnyg0xgshuOJHAXDaKa8z9Yyk098wKyMeWBzhGiY5bOdtylcZ7Q7?=
 =?us-ascii?Q?p8rbAQYbEzD4f1xyMuOUhq02aZIStojenSYDu7nrbaM9l0RA7KVZX/SbqGC0?=
 =?us-ascii?Q?RT2th+CAFsk0KEHMcoN+XYnOXLs3c0o9NxHZQci3fSoiWnDeesrrZvCOchrZ?=
 =?us-ascii?Q?tiRoz56x4ezG+GXn+NCcBEMLsGmrweCKkYwJ85BC1rGWeQCmasf5vrpUmBn/?=
 =?us-ascii?Q?NyKPU+dxlNYHn261JuvFwhT7N/4utpfTv/SwddfUnxMyNvpcfI+mHkcDGB+P?=
 =?us-ascii?Q?GB6z+09ylmJTnXouzg5vyA989q/6lbQWOWTI/5dEorQlTTAd3cu/ZszcYR0G?=
 =?us-ascii?Q?4JfmP+79rgpj9MvhKEq7hMVN/t/nF2ioKt5EZqS+C0/Fjj+WbVeq+6CpfAEM?=
 =?us-ascii?Q?dHGWEhmLJA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 4548aa5f-c7d3-4f02-941c-08df4fa4353c
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:11:19.7893
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6qe2N9Eb673arV1TLbmA1+ZNAMAzNqWMVWEXNeiioa6RFfiOmgEG41cnE16L0RsXVcDwRTI+cEgFPenMGWlq8wOHcnxPiiidYX6CvxBQEr8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P189MB2535
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:11:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251718
Content-Type: text/plain; charset="utf-8"

git log --oneline 1.11.1...1.11.2
7bf4e030d (HEAD -> master, tag: 1.11.2, origin/master, origin/HEAD, origin/=
1.11) Fixed Import-Package: com.jcraft.jsch to include latest and future ve=
rsions on the package
5d0838e97 Merge branch 'patch-2' into 'master'
c5467ec5f Edit CONTRIBUTING, updated reference to ECA
ac8c514ad Merge branch 'patch-1' into 'master'
d786bb8e1 Edit epl-2.0.html

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../tcf-agent/{tcf-agent_1.11.1.bb =3D> tcf-agent_1.11.2.bb}        | 0
 1 file changed, 0 insertions(+), 0 deletions(-)
 rename meta/recipes-devtools/tcf-agent/{tcf-agent_1.11.1.bb =3D> tcf-agent=
_1.11.2.bb} (100%)

diff --git a/meta/recipes-devtools/tcf-agent/tcf-agent_1.11.1.bb b/meta/rec=
ipes-devtools/tcf-agent/tcf-agent_1.11.2.bb
similarity index 100%
rename from meta/recipes-devtools/tcf-agent/tcf-agent_1.11.1.bb
rename to meta/recipes-devtools/tcf-agent/tcf-agent_1.11.2.bb
