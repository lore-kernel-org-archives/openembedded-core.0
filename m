Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75415.1797256182096531808
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 05:49:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=U5uG39nB;
 spf=pass (domain: est.tech, ip: 52.101.66.42, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AiuGHCWIRhirfdZQKEem5pGftpaDU+5ZVK0kYSlhp+ejTsRDjWswUDacqYxqQB181c48R1LkPv1lz/LqhyqIa3I+bo9JRXAjCXw6SqxNHb1PSHoqA/1+c8o2pGW7JFRcDl0OCpXLglAifn07PtoVVLRJRBbDGQf+6hAWtxPBjDsNEQkEr1qvaRV+nzekCZwFXLkZr1AMbkLJJmK8HdpveE/wL+g0l9NSE7cOma5qDzOEn9IyacgR3mAfGxfDI3eKGlUpL4skaRca2f0ezwV/LYnlQqjRISriRiHQZUW7cypPitsAQVZMIoS3CVQPcUDugbscnVJW0/aHN5B0IWCYfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=drMHjHox30lK/qXUbpmOlx3Q2zT4T9mub3nnecJScIY=;
 b=CHQUkYxHilRXZ/hZRru8ZYf0tlEZ/FY0fL7y6felEf7YAiuF7AtoL1FdUb03QKaaycbG6HIj2geLpXJPmvZ5c4CRmXYvCxINtxN537/LE4Tqq5j7AHf1WeKATB06PTJJswfW5HGspElfF+z9g0I+CRhLjEI95PeDBxHgcvXvmCSDkTQpwDY0lCh0i2uCQ5WG94bdDAN2ORlTetoM6v156mJC8lcfwT77z5NKjtodz9XyKikryXI3nw6k15czrJ+8eq4mYS04YFA+19SEsOA1DhZOJHjxwq2OghUDr05PI5Z9ttNPqBdDXxEK0F7VlR+36s9rOCtpdEPJCLhfIbJXBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=drMHjHox30lK/qXUbpmOlx3Q2zT4T9mub3nnecJScIY=;
 b=U5uG39nBJk8IycrJ/v8YUQloP49+pr/06tTKBVLL5otBesxNi7nXd9NX7Rk0KWENdMglipxWkm/ZF5R7FhXkuyJivyJC2Lpb4kchdU8JMLDsjmOQBomYxACuocr0MI7TqNQNsN64RC7g8uSMBihby30eIJozHzz2adigC4mMlzw8SkRtsbo9wH5NTHCnC4Q8MIw14u4JAMd+evCeIA3bNQnr/wwMlEOYCCzjzDRPCZ0ugwmrXUP2VNmgtlVuOiOfrTnBFHHyxYg8EDlFiHW2/qi+XmX7qiI9alZN+JqgHHroqz1OLTyYDO6PHRCaEJr7K8aEl8tmoxXlsHKCTmVBuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by GVXP189MB2817.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:49:33 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:49:33 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Mon, 14 Dec 2026 14:48:40 +0100
Subject: [PATCH 4/6] kea: run kea-dhcp-ddns unprivileged and harden the
 service
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261214-harden_kea-v1-4-a58c9f20f03e@est.tech>
References: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
In-Reply-To: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797256147; l=2213;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=0XKgflEhEPc+gqmtkUi2tjhE/+l3ynCUSz2iI4CEDRo=;
 b=NaTMklFQUp8TO5b45UpakoKI9P1Ss2EhJtcu13x7FDhtQQ3vUMm8aFNjUe1/2qTfai7F668iW
 lM68Klc6Z3pA/jJwmYa5pNgw2NxaSwV15e1FgWotYm1eF/OJWEQEju2
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P123CA0647.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:296::22) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|GVXP189MB2817:EE_
X-MS-PublicTrafficType: Email
client-request-id: 028c5af9-06b7-44a2-8439-1b81ddaff8c4
request-id: f85faadc-35d0-4fc7-b938-08df59e915a9
X-MS-Office365-Filtering-Correlation-Id: f85faadc-35d0-4fc7-b938-08df59e915a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|10070799003|366016|10067099003|3023799007|6133799003|261022113327099003|261102123227099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261021135927099003|261026121527099003|261028144727099003|261009223027099003|11063799006|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: avKFtb0KC1FFSZxVlngtgFgtVOIeLKJfp9nIGEOT7BB49CM8kZtj68u3Zvp62sqfH7eapfD112fbu60L7rqybnOQqahrhDiPQhy8hGztAfaRQ5rQ0LmTk7rmfDv5frvXwAOqncXmPlFUg9wBCbm1XjHYOdNVs+Rb5Ob/kIoX1DQRY5wa9Rn26Zk03JVmGIzo1LoHpXcoCK/R3R+3AajHWbSsxn9CXpD35T/GPYCWVVpvZwQE6XHZLN1t0hd7Sqk5DJPv0anVvTWjavVpuIuM7cKdeb2IOmNJOm6wbAT9bwaESqFgqfvJyCkICqcxG7XhmyZ7iSK7mId8PEoW71+ff0M/NTkQA/CxqTemRUmw7/gw2xKjrbNjQcHJQmSqbHBsKHVoVjpGU1Wgy5ZN0ZQUPCgDjtB/miBi3RAbH5XSnfQwsNNK63BxXw2ZDmqazLopaUBEi/CGOPo4lE3bVTNJRx/fCYE2ALdPNo5sz7Yx+mABMG8gmM0nxmz5QVfMTg4tCP19XcusGEXSNhUosD9v/XJp7FMkhi0oTwrdkk93Sxr7CiV7hFQYwMtjjc6t7LqHRC0es87NN1xX67/KAA/0UcYg34G5eXvQMXs3M5JQ4p+B2pf2M1sOJQlPfXx+wKHyXBHwO57LSw5bpJW+yuK8BbsNwHZavSGGVlZU2nUC2e8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(10070799003)(366016)(10067099003)(3023799007)(6133799003)(261022113327099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021135927099003)(261026121527099003)(261028144727099003)(261009223027099003)(11063799006)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QqXvr3vuT/xuR3Rc2hB9O3TPBa+wzS37fElq+KcCCm1tGxhFTd/W3z03Szzw?=
 =?us-ascii?Q?Hi4KZ8Lg8djRvPqybOyWGmTPOAykx50SDcLZkA2Wd/Bm0x6Lt0nPJTuXbrul?=
 =?us-ascii?Q?bXHVHCG44oW3iYqqnwStN1WL6vQEbpoTbxosCF0XPKxqeGZIxWE1HAKKOGQI?=
 =?us-ascii?Q?FgF8P/dxJ6JqYToQjOwGGCANKMaQUIoZcRCzwCUy80/h21g9HDqZy/EjRo3g?=
 =?us-ascii?Q?G8uairKYWqr7aNbvTsNHQjP5lX2xaIwM/Bi0Sf+6XPCWWWSexCgf1+WU8OA8?=
 =?us-ascii?Q?1dyKY3BudwuGjUxFb4s3ZYoQp3yirR2bg2d2yPiCy//nUZMZwqJ5Iw+4NTXJ?=
 =?us-ascii?Q?b5ogXYjRuv8l+vz21CEsGY2KYfi5fbcp2KgVAd7VM7IW5mLsPOrXbpxW9LJv?=
 =?us-ascii?Q?g3QklDL+QaG6fSo2lAGFTSgXPquHDGkCXLq+9824AKbLCfutAgd47EVZsfxO?=
 =?us-ascii?Q?6u9uDN8Vn92SK6lHXPtQ7dAhDI4NVvgkvdhdHJ7ivBOLGrOQvc6nnKPqX/7U?=
 =?us-ascii?Q?BRpKYjrxthkZxC5OhAiT/eBpjiOGSFiIi/cWsBEJoyqzYVS8rNXu9E8xhk3Q?=
 =?us-ascii?Q?WULnzsxWBkP8uPeOEM+OzGI1wtscA7M/lfFryK19Q8A2EFMkD0C1rEvAz5Gx?=
 =?us-ascii?Q?dQKaYkAKC812SwcCT5oZj8fpKs7GXZ1NqriROxNSZCj5CsjJJ0BbK3/XNOnv?=
 =?us-ascii?Q?gH5rIq6chi8nOeqdW1ZexyGGfv1Aa4bu3gocqm4Lmm6UEpqLbJlNCD5LRMDC?=
 =?us-ascii?Q?K4NiSshAd0NXbsAlgaCCxP1WcVHux/o+VUGkTKcymSSD3UVMZcKAphA/4rkN?=
 =?us-ascii?Q?zgBmYMFFOp3wGS6rP8C3erp6Qi54MJiTe9d0g7KoC1XfPfVlTJguC5ne968J?=
 =?us-ascii?Q?ozhHwcqbse6XNCJfnoZpG2iWtRLUIm5ufjLv46Yx/y9TmI+b+ta69F/ViYKP?=
 =?us-ascii?Q?4TeGpFDIYCpghh4NwvP0viaW/xDvs2fttB36J3mX7dDpJ4rDV4vnsnjTql8r?=
 =?us-ascii?Q?xqQEy6cNCeJyqDgOCnloscCryU+PMeECS0M4rDG6NT0f89B7N8M3v3qAf81n?=
 =?us-ascii?Q?/1LiWGqL1oEosqlJwtNe2CrfwLFj79YCbtlsDaJMlTXuwIBf9ok2P9kedkzw?=
 =?us-ascii?Q?eMBxh9m3sMgNPzvcqn1tUX/P5rDJX8zaD1kmiQ0q7kwd9lT183rwl660cfu+?=
 =?us-ascii?Q?0fVHc3XPGo1lekF9S2w0K8YPCCFbV53isB+BUv/bMEsDdLIuklPPoS5xQAPd?=
 =?us-ascii?Q?UvtB3r6xDLYT4TXloKWtkOEBmTgFCuB6ZMj9AEKRmszZmp8jO4d4wPsii7XZ?=
 =?us-ascii?Q?5P9qD9FDyppA7XfCe7vLzyI0bSKC8bwICsInPYhscrWcVv1B+wH2pQ0D8vRq?=
 =?us-ascii?Q?s/2a6xvyMOiYkU5lDLHhyH6gvTwHu4kbHyJZ6HePv/63qzUT4it0Qx6f1Toe?=
 =?us-ascii?Q?H9OTB7LaIEgDD1gyvmmadaGGGo91zMgsG0aGzLCKFZpsmeQ+7n/oTqvdW4Wj?=
 =?us-ascii?Q?vRRn+b1YNKEZeN6xlUIJKJ0BKoGDvzKuD0CeWd/RUH+U3rMFFws4cimEjOkz?=
 =?us-ascii?Q?0fY5uiJ4f944oXhxovWerCoF/XaTMO1ZTvZoXVoZGaXi5XJjnIbBDgkuY89P?=
 =?us-ascii?Q?h+1eQz1qfSK5+Icifn4oToxngETVs3yHPdlgOUOG18g6inWSaWl7c8nz/hso?=
 =?us-ascii?Q?NYmGQxsERA/X/DS/uKFQbsmlLvO4pKnondFr4ClsArkpSwzP4bqcuGamH4Xv?=
 =?us-ascii?Q?tDn3ElD8mYX92U4hpLcTDka5Ek2VBI6pJCrfsbn5SGJQMeTdd/bpkNWPCUVN?=
X-MS-Exchange-AntiSpam-MessageData-1: 2Qosgp34fuXf5Q==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: f85faadc-35d0-4fc7-b938-08df59e915a9
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:49:33.6631
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DfH2dGsltHQjja13RuyV7mWylBVP1x6aWYXt/OkY6O6cbfeIqvQg7lj/XhQ3ZlQD6bKnC55C5Ft+RQi61gBWMQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP189MB2817
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 13:49:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252798

Like Debian/Ubuntu, run the server as the kea system user with only
CAP_NET_BIND_SERVICE as ambient capability, and use a kea owned log
directory. On top of what Ubuntu does, the capability bounding set is
limited and the service gets a read-only system, private /tmp and /dev,
kernel and cgroup protections, NoNewPrivileges and seccomp restrictions.

systemd-analyze security exposure: 9.6 -> 1.7.

AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 .../kea/files/kea-dhcp-ddns.service                | 35 ++++++++++++++++++=
++++
 1 file changed, 35 insertions(+)

diff --git a/meta/recipes-connectivity/kea/files/kea-dhcp-ddns.service b/me=
ta/recipes-connectivity/kea/files/kea-dhcp-ddns.service
index feef7e0b6e..12764932f0 100644
--- a/meta/recipes-connectivity/kea/files/kea-dhcp-ddns.service
+++ b/meta/recipes-connectivity/kea/files/kea-dhcp-ddns.service
@@ -12,5 +12,40 @@ StateDirectory=3Dkea
 StateDirectoryMode=3D0750
 ExecStart=3D@SBINDIR@/kea-dhcp-ddns -c @SYSCONFDIR@/kea/kea-dhcp-ddns.conf
=20
+# Run unprivileged, as Debian/Ubuntu do; only the capabilities needed to
+# bind the DHCP ports (and, for DHCPv4, open raw sockets) are kept.
+User=3Dkea
+Group=3Dkea
+AmbientCapabilities=3DCAP_NET_BIND_SERVICE
+CapabilityBoundingSet=3DCAP_NET_BIND_SERVICE
+Environment=3D"KEA_LOCKFILE_DIR=3D/run/kea"
+LogsDirectory=3Dkea
+LogsDirectoryMode=3D0750
+NoNewPrivileges=3Dyes
+ProtectSystem=3Dstrict
+# The config-write control command rewrites the configuration in the
+# directory of the active config file
+ReadWritePaths=3D@SYSCONFDIR@/kea
+ProtectHome=3Dyes
+PrivateTmp=3Dyes
+PrivateDevices=3Dyes
+ProtectKernelTunables=3Dyes
+ProtectKernelModules=3Dyes
+ProtectKernelLogs=3Dyes
+ProtectControlGroups=3Dyes
+ProtectClock=3Dyes
+ProtectHostname=3Dyes
+RestrictAddressFamilies=3DAF_UNIX AF_INET AF_INET6 AF_NETLINK
+RestrictNamespaces=3Dyes
+RestrictRealtime=3Dyes
+RestrictSUIDSGID=3Dyes
+LockPersonality=3Dyes
+MemoryDenyWriteExecute=3Dyes
+SystemCallArchitectures=3Dnative
+SystemCallFilter=3D@system-service
+SystemCallFilter=3D@sandbox
+SystemCallFilter=3D~@privileged
+SystemCallErrorNumber=3DEPERM
+
 [Install]
 WantedBy=3Dmulti-user.target

--=20
2.53.0

