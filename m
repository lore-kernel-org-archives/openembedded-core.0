Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.16])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.75425.1797256233573085585
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 05:50:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Uxtsn5AD;
 spf=pass (domain: est.tech, ip: 52.101.70.16, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x/6g4qIk94ZlusbJckwMI5iu0ltzZFRbrrjPdlItML+68sFM/5xv27HZbUM2mylcKMhUreONElc3M3PYYdjJ+ISIIEzQioV/rk7Ivbk/NINNxlFcAPvu/4vJx7sQ33d/09Z00vsjfRTFmvBWheYOCQtpuawRZ1hHGE7FVtejqylzPN8QS3W493PHOaUJSnaxL6a1g66CetCQbdrkIzzcCzLS81KaUVjveODS5IrIkpp4knGrXRih/b2QjjF5iFCCeC5kCxUICIFmFxshfL3mLeM+rS7d7GFV5n/TRrRZl5X6BrlWVxxfES0n0wAvzans8gDKfYWXnzX4MfYrPtHVbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1avwInCX8kPuyexIfB3IPB45oc6UOoSLC2O0OFYQOyo=;
 b=ghT1SCyGriCrhWDnTHKK1RQL5zexInAF07fnUvoio7n6xuGWD+aga3feLdsqZg8dqOGr0N4SMEsz7ynHy9syv0GOlz5uFBJ0kab2bMdn3SAVYcqlksEBw0dLXDnv32v/0qKVw0uSpqCWu3mJ/QiScuU7LhCrlsRqX7+muC5P/nUdje34ElUGY1RtIrnvPtcIH2IZ0r/lv44wufahH/gZVLrI+V2Di7ItslC/q0EZQ/NeQpiKk7YybhAD7UhEB3ocjYIYmYikRwbJko5iKqHpOn5af4xePdKTkp+kBtaKUjGqQTeKCT99laJCn1erVs7uLbXisZ5NO3/40pBLNaVWCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1avwInCX8kPuyexIfB3IPB45oc6UOoSLC2O0OFYQOyo=;
 b=Uxtsn5AD8qYr5/ty6kHarGgfIrwKwkFU+lQnVhWF7kTzy13+nxGf7T4OYm7s0C62OrljoyrDo1X5Ts07CS94hCMZeEPKrSfO8HiK/0R18hLXiF9rEM2XTejr2ik9RoeCkco9uTpFdEyvSVa5mObFwe3Jb+Ypj9bFq0Vcyt2BRGpaMPaxuLvUpClARSA+/d2SK/5jcz2jsqO5OtDDt7rw8IzBOsRAITyEwR/5fROiTnvJQphafn1ya+XwqvZl1xPJDOBmw2w4nejxfLR4A16ROrfKVMrawXQZYafCXijbMvw80I1bliO6CCgEtyMIdI5Wok76XCuV6YlRuDVxpcFfvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AM7P189MB0616.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Mon, 14 Dec 2026 13:49:30 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:49:30 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Mon, 14 Dec 2026 14:48:39 +0100
Subject: [PATCH 3/6] kea: run kea-dhcp6 unprivileged and harden the service
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261214-harden_kea-v1-3-a58c9f20f03e@est.tech>
References: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
In-Reply-To: <20261214-harden_kea-v1-0-a58c9f20f03e@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797256147; l=2189;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=EUvyBhcrejaY9g8/4EkuA/1ZFbrM6VgAbUpboTBy3mQ=;
 b=lUqOhGxb+Ip47bKHzFW7ZpgP2UMPWBqGSAX8BFguKp3oqDtiH/zwPHarDAFaL9L2c1gbot4A2
 DxIWDsa1IGuDznBZd4qHS6RreGoCoegwAEExHF9X6Rt3/rCq++K+vUJ
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LN2PEPF00020250.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::564) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AM7P189MB0616:EE_
X-MS-PublicTrafficType: Email
client-request-id: 707a6ab9-73a1-4bef-a619-96633678908c
request-id: 43f286d8-90b4-4b73-2064-08df59e91376
X-MS-Office365-Filtering-Correlation-Id: 43f286d8-90b4-4b73-2064-08df59e91376
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|22082099003|18002099003|10067099003|261021135927099003|261021121427099003|261022113327099003|261026121527099003|261026140227099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 3QW+CeeoxL6pLQLDNMhxcBb/dAs+4Cnqa9bsrhVpDOz2ArXoKIFnQ9zwGYnj74mZBnaKEY/vcHuFVhqCmZ+cBjXuit758nL5xoMJFYb1msO6BID3f9eZeWJT+fg6zt2MaPRsKqKzrZhQTqqxv9UYK0/IG638PaQK/18jASdgDscjNQh4HnELXvx/+cozTKFeYRcgEy+QiTJky28o70SEteXM7PuvTp1wSQH1+Rso1Occm54XBji0r2f/UAFN2bjFRRASOgvP2H9Z+pHJR9gK7UT6/zHoHBReAxNoOh8RDp15ausxLO4f9ngp99afIhCQDZgmCsXUr/1BL+WS/wCbtk95pTAm+NoFYMScqjL0CF4Q1+PrZSZepp/I5tauBGWrA6YpS54y6tlEKKzWCuO9Mzlj1BEQNkadioK9B27jgrgEmJSOBhEILWgqCbwvtXAe6eWcEynw7S2xzAKit12FAePsPctBQQv2oGl4uo75Vg+uf57ErN0k4GoWy55eF3FY5E0j7ttoBQtIo3LvxrJpLT/0dQfQD67JhKVZe7vgTPmlufq+NzHAplq/dKfwRv3VeT0N/yuzOEenwXlbTtn4Ecyo0v7pU958XWxZV3yPWy20fgX9C85bxBfGRUWeCJDOaWGyRGs1CYn2/Mxy4WIUuYzQNRf62cSNGNAKdBfvDxs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021121427099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ffV1Sdz5MnnjjFoWPcjuSoTxbbzXUTJI7BMcoc4K4X7x2Ez/BJMCk4fsH0nr?=
 =?us-ascii?Q?6jpDHyo72U8/j4QfLZJWfwT/NRkIfxuzp81R8mdDZFOVopTOEqHtokS0y/wD?=
 =?us-ascii?Q?PrRURs8Mi9e5c03SJX0Mu+xq9nnmrywbaiqXoEpewP2qQtOWeF9DdxssGiPw?=
 =?us-ascii?Q?lPI+AOPHPvGW7zPC3Zy5jhbOt7VIusIgAUaWUYFa68Ebw2DzME9y4CPZGX5a?=
 =?us-ascii?Q?fDbBWX+KDxtJlLs+1kLAdX+sAJDq/3pc4AmrtjCR0ZMt3YH5jFlUnGaTYoB3?=
 =?us-ascii?Q?2tCM0P/SnSsKoEIAWZuPcAOv2OL/VynS55ak3YEi6ozOWA1VuihdJRdW/rJq?=
 =?us-ascii?Q?qBxoKzvwnKj4DD7tOo9wY2vjMgZVyWBUjj8gNKpy+c56i8VrMV+nXN6r0xOI?=
 =?us-ascii?Q?OIB72aiQ22drUXDPsOLnExwTAk38UItI3I+8+yBQeG7k7r2t2xUMPEv6oQbG?=
 =?us-ascii?Q?KwFHRWQrTe7Ri3m9lkHZ/Tkqx1R37d3H2IUAHBXc0psbBH8LfdBUNH0gmWlP?=
 =?us-ascii?Q?PVobuOFfOcj8+Z+0zTZ0w+OqPCpSt/nPJQuVF9r6tVOZYorLmf4IvRQ7Zd/V?=
 =?us-ascii?Q?zZSvh4TPZRB7BuyBOVTIyb6vzbcbl3YfJTUD93dkloUHIITt42+A2BrfBkWT?=
 =?us-ascii?Q?N6SOvS5SMZbmos/vQ6SfDC3mbGec0GsRkzmS4GnYjKmHjhKy/2ft0HuX4l7y?=
 =?us-ascii?Q?naowjPvhOaCuKvz5cSLmtGeZB02oSVU5IjvGFlyiix4z64jQP0GTUtp91+SC?=
 =?us-ascii?Q?E8kYQySeAu0Fd0YJL/4YqylQ88tOTtsTPC7E0ZzFV0ILsyunIEVutaZmyWgZ?=
 =?us-ascii?Q?xEzEuUmMsQZukMbbQINLqwdLZxW+1CVvtOkk6ynM046Ptm7BZOpkwV4SEYFe?=
 =?us-ascii?Q?OJ1uXLJ79qcyCjnwmbtNsnxGjcyT6YiaDrBCK+i5hL9aMfN6/h01hZklXChL?=
 =?us-ascii?Q?Umi3UjQvbHd3eDPvWZ5xAZTfrruHcy2rZPMGkxt/nCTAhSmOP62x4uZbb67M?=
 =?us-ascii?Q?V5ypHpU8MT2bIQBdRp39bbIshqHB4XKRHrEGY1sQAUHrjGpJCJPadH8ZEFKf?=
 =?us-ascii?Q?ND9m5kM8hlP8mJatE2xgr0VFnjLF7HbAV5fidWBACnRqDc6PaYrB0mrdV+rS?=
 =?us-ascii?Q?iWK08WEkJYyK2DqgRO2/hfvulWTNfoE3ryTi7/qs96sBOgu39eBrwhP7xTll?=
 =?us-ascii?Q?37SsuSnFB+VZPHGGPvD/nkLWX+kYEuJaoo4uFrtvSJAOWFfU+7f9bxI1g1SP?=
 =?us-ascii?Q?wojLznw4R0LJAhYg7kYxdhziAqzBwu930mon2Eo9aHJx0G0gD7PK06JL3PRd?=
 =?us-ascii?Q?IKNYkSr5hcLWUmu8k5M2HMA4eqOdTmc/awfK0XCWoFOzyv3QE12+C2iYkPHF?=
 =?us-ascii?Q?Fl1uiiupYfDTrTUuLKjNwwxskZf1uArb47ZW5qJFS8FHzlWSrhnsIbF9OkvY?=
 =?us-ascii?Q?+mcuhp/KH9a4dxppMVnFWPpk+zEFi0wltz315LkC/UJi6y6YzkM2IfBjoj6P?=
 =?us-ascii?Q?+NzSO72MkNq0yxDFEWnqfYCHiXqKw+sycpT87XJ+oBttEbHy1O0mukYFsISK?=
 =?us-ascii?Q?kNG1obZmpB5Gi+akKig5JkOXVMbVEJmha4FYqgAmHvSMfNhU0+LZDP4UyjyQ?=
 =?us-ascii?Q?+obvzQ/GRzxrRb3mLQPJazwV0jCScsN1R1XJUmf/VOcOsohZhSc6OBihu8Lo?=
 =?us-ascii?Q?Z6WiBbNa8cWI3KQ3OtY6Iy7uJOzWsK2xxXWosG8NAVaMke4WC0570Z+gRtKb?=
 =?us-ascii?Q?zD/jr0jBAAXlce1RPXVyl5xjqEAG1/mJMrgisheCcQpmQ6/3e8yCOnYPmlIM?=
X-MS-Exchange-AntiSpam-MessageData-1: jjxt7oLGFJ8D6w==
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 43f286d8-90b4-4b73-2064-08df59e91376
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:49:29.9707
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5tkWfdOQBWYl//SzHCACgesPVR3x5Simiz3uQBBaWCdEw4TRQhPdcAHple0aYhVIfQ4IyEDZWzPnH1vSeEEr0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P189MB0616
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 13:50:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252801

Like Debian/Ubuntu, run the server as the kea system user with only
CAP_NET_BIND_SERVICE as ambient capability, and use a kea owned log
directory. On top of what Ubuntu does, the capability bounding set is
limited and the service gets a read-only system, private /tmp and /dev,
kernel and cgroup protections, NoNewPrivileges and seccomp restrictions.

systemd-analyze security exposure: 9.6 -> 1.7.

AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 .../kea/files/kea-dhcp6.service                    | 35 ++++++++++++++++++=
++++
 1 file changed, 35 insertions(+)

diff --git a/meta/recipes-connectivity/kea/files/kea-dhcp6.service b/meta/r=
ecipes-connectivity/kea/files/kea-dhcp6.service
index 6123a8ad58..09b7317737 100644
--- a/meta/recipes-connectivity/kea/files/kea-dhcp6.service
+++ b/meta/recipes-connectivity/kea/files/kea-dhcp6.service
@@ -12,5 +12,40 @@ StateDirectory=3Dkea
 StateDirectoryMode=3D0750
 ExecStart=3D@SBINDIR@/kea-dhcp6 -c @SYSCONFDIR@/kea/kea-dhcp6.conf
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

