Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.17])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16437.1797497678755398904
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 00:54:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=eT68d2h9;
 spf=pass (domain: est.tech, ip: 52.101.84.17, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ddtxxbXoRo0qjoNj909OUKv6A9xVPeX8W9bBitu0jwOcwaDPqeiyp0+55x7hhO+HoTRujVZFFhmcmpsa+lWsway1axRX2ybo3h+NwARokqbBsLxDNEYKlcz88qqQ/C/2FLpz1ndfv/+AmpJrrreFLewtjD4Dbbz9HnOszvtbenmJDh4GigGMg+3ZjkIilD30t0Q9m8E5xBh1M4OZkYmEKj7o1Jae5/EMmd3PJF1vXEbaHHtBGY6by9P/lP9b9SupKxJ7G9AzsAEGgZw3O9dRhNrQlHyjFVcrsj1hjTfMKTWXTgC4yMLu4aH6YDVhnWRMAPiAS+yH1IQIIYueKGfb9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VDeIUr5tTzd5FyQttdUjVCth+g2A4AAVqqtgLEq1XbY=;
 b=V5uOb3g7f4QNk4f4rnUfPetR/TMw/fPUJ4TlEKsqIJnK9zylA8lgZPjIqpKp+5UN00fYpw4jk0SfYfylGRyd7/luKK5KHgCexiSqJSLNGKpeH8JmtOeDdRAXJU6ODd8pCYJcBZda0Js/aybLoB8s4klvG5ZzFYcZse+JLgukeBJdFzMerw2rNjMJgLcf1qqdRxP/rFxA66tTZGXZHbeD+DQDPx6r5vJigCM+5g+wO+xbH2Nk9hflVFQ/m9APBoUpztpC3JsDNdteuB5kWQlb/Df+LjWUB8m+4smr0Suv4GR+BsNpJPRXn++crmioW+wa8kxBDVVqEtVKtEpIgY4zFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VDeIUr5tTzd5FyQttdUjVCth+g2A4AAVqqtgLEq1XbY=;
 b=eT68d2h96aV66lpE357ROLMOkzXeEn3q5Y1ow4QRCnApO4t1nC6YdLTWOxZsUHPrXnTuy2vZQ6bFsYxPUfURLEZIEAhZ7F25NVjicyFZAkt5DAhGB/8XD0lx9K/1km2Sbj3Sw1eVw7VFUIPREzFzV3L0u5PmdyanFfAAVqFp+4vNhaDtiaBPG3yC5j89wMwUGUFYXLqJvPY/FtTJAnJ6GxBxQAJsB0Sv9zsOZY8Rp2EpeE/YvLsU8SixtEeAsSL9+kuqLhmjPqyeWB44Gmkx1QlJAZ7frFQRTWUm4q7+ObpIotluLDiJsR1Ib9WW9dZo4hO15d6XQvWLShxj5a0bUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by DB8P189MB1126.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 08:54:35 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 08:54:34 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Thu, 17 Dec 2026 09:52:44 +0100
Subject: [PATCH v2 3/7] kea: run kea-dhcp6 unprivileged and harden the
 service
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261217-harden_kea-v2-3-fbce61f52134@est.tech>
References: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
In-Reply-To: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797497604; l=2189;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=qpa+jKKrmpPBFbFUcTBk4JA5Xbl1B37vH9NOZg8ywuU=;
 b=vtMeb2U5vqWqt5xh3LZrPDDqSK3TJz5PbiSkZOlgNTaJGVT1Qo2gphQAzrFxscOWbZ6fVAgcI
 fvBY44NrhhJC7UN13F7sxsqtv16NNMS7QIpZs+clzoYuHq57QiaTbDZ
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P123CA0491.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1ab::10) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|DB8P189MB1126:EE_
X-MS-PublicTrafficType: Email
client-request-id: fbb1b88c-e934-490d-a0a6-1239d353be1b
request-id: c66abb5a-45c0-4409-1095-08df5c1b461e
X-MS-Office365-Filtering-Correlation-Id: c66abb5a-45c0-4409-1095-08df5c1b461e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|261022075727099003|18002099003|22082099003|261028144727099003|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261021135927099003|261009223027099003|261021121427099003|6133799003|11063799006|261022113327099003|261022105027099003|3023799007;
X-Microsoft-Antispam-Message-Info: sXooh6FfHc41vcPLpOEQFApwB2rJcXkfH9E4TxKvUYVCnayI3nejpe28ZuOoZgGfLh9O/g5kdTyc1Hl9nht+E9alLBiSw6h77eIOK+aW0INfFbAJ4BSh0a6bLYfM9tR458StCvhC2wtY7D46pNL8e08LZ9pOI8PQ7ng2E0SkQEoc1Au5gD0KgUfkVnRu44khaAekKXO6cci53+xrQwxltUOrJNIAs4vjcrO9kpSZMmqf/msOTEAIQdNghwWdFYWvzmPudSKoTxDjoxbHpFZ/uJU2WLLpip7Jb+XTviwfjio1iAYrAnkbESQxXI5uDU6Qj59HyFQlqRl1vqrqA/zhAx1ooXSBgPZsf8pyXfHnjMc6+tZZ0yMnzB2kkN2BWV251U4K3LWerb0ldwsZ+JFqHrLxGs3CWeg3MvGPydKFd6mB951V7gPvn1Pu1UsuiKmq8ZHEuKvNxrD6N8hLkg7aTtW0dArZTp4s1xzTg/M+4+U50XvE2SQXXsdifcj7OJfAUbuqiSHiMqBS2mr3F5D4RayyTHGyZtIQm5fUl8/vrNRObNcLRLgemU/KevjMaMz0L3fbTkjLxLTzqFpPVgc6WZBfe70QcLkEq3dzixIL6vAqvyNBEmnC0G2+38p8RlSUGStDzgqiUFK4RLyFmxnZP/FyAhwRd0tLr2cFoqExpPA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261022075727099003)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261021135927099003)(261009223027099003)(261021121427099003)(6133799003)(11063799006)(261022113327099003)(261022105027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2qri1YQa+Z5uaLaksMP5sEcVCvh1Mwv1DCs4vAv0NICG/YNp21fq8C+xNMIv?=
 =?us-ascii?Q?LtK6WeV8chxgy7kXqQpzI9bFPbP9ncTKYsGfXBYl69XGE9o2HmZ9qxBTESjW?=
 =?us-ascii?Q?lFZ1xgY2a34de2DlCRLCWE/NyJya3H24poeCWRZsq+l6mX4VVGRy2DX2ePNf?=
 =?us-ascii?Q?g00dtj/0syRTpHC2w6PKpzhBLVm7ca6+CEprVDVNcCUaM+pUt86Xub0HJ9jQ?=
 =?us-ascii?Q?xQyxEVEwl1ZI6CU4RS5hAtqP/6JbK5L/ccxWz8qqUCU9zBOv5MMV+22s5q5n?=
 =?us-ascii?Q?F9iNy1VcPJVT4UVQlFMBUckhbGkCZYwv8TjaThy8kAto40XnGnPOI9P4RsMO?=
 =?us-ascii?Q?E4QPIqTdCFloPjwuMvcLEz90TT7I4FX+yvG3RhBZDMKSS+V5s6M/6Zc+++cq?=
 =?us-ascii?Q?3v0GL/Ujq3ByzAKjn9eRmvhOgZG3a7geFOfmwUj4lkYnrVZmyW7fBzJ8BcjX?=
 =?us-ascii?Q?OLrDbi1qdcIZSk5dYY0IhBAvsdVzRzLH6ja0QT1sMpakC4VZBRJDG+SsB8I8?=
 =?us-ascii?Q?FeaOkOj/bK4fYRxwfnxS3JNZnVj1eXuhoXeJ6ygY213ZcpQcw2Lly9Bmb6G3?=
 =?us-ascii?Q?qNrEix5ooKknNC6aj7Lk+ZQ4DcEb6a0xX7NRWYZr7GvVIwnz2Y+9XkNGpljq?=
 =?us-ascii?Q?yObT0f6EPIYdT53JiWaRZtAbuz3dTk+Es4K9Kt41XOvXA00RGhIlKcqPKkVv?=
 =?us-ascii?Q?On53ijTebKo6NApv+MWgiTztmYCy3bfIeKAlx1Mm9vRN3K+RfXWWwLUmnYUM?=
 =?us-ascii?Q?aZ0zTAx2oAaz96EkqXFlmYSTOkluygEh3hTxI4ZZqntrmbAd4seUhOJts751?=
 =?us-ascii?Q?5a6ZqiGSwZWol3CFoy+3o/mKWhUKiNC9eWNKT2jArKAbwLkP3JgUntQj3Kdi?=
 =?us-ascii?Q?SXRpVmf6kpP4W7zbluUEZEaVfBzre48wuw0aFa6O2CyzBbdeLb9qbE4HWobj?=
 =?us-ascii?Q?gFN2XzrbBkCK3/si1Cn7AuctHl5oyQ538n0El+bT+4GyYpluaReT01ywfUfk?=
 =?us-ascii?Q?Tuiisl6/jb8oXqtPNIyLmEd/FL4wMfdVTOOq0ZTKvVQ5IbZnBLdlz7qV34Gx?=
 =?us-ascii?Q?LqwGA4sK0V+OVnTHRGkUU/1OfpYvQGjilmffMFmQpvfDvCbOAcbhKIAF0K4v?=
 =?us-ascii?Q?dGlatnJOS1NXZb0w0YalNFq2xstLRc2qHsPa5D3IhaA/nMvBXLZfSlzt8j72?=
 =?us-ascii?Q?swj+o7gFCOWIGjTrPWc00P8Owjfr/+1YV7e70Y/BXgOM1oY0ySNZeOJ/hO+U?=
 =?us-ascii?Q?8aZmNl80qjJe3xL8spB0O1PRNEoIR0t+sO/7t/6FlAqZd+F6RrtD44TJI9B+?=
 =?us-ascii?Q?nnEiRdlKn798S6P2baFJpDNy/3vc7fqkD8x7tfBvLzhmhzpS9Z4KuLkDFeUU?=
 =?us-ascii?Q?9K/iyZw1UwrSNcWN/VLStm/7w4F15rF7cQute1Y7k8SaAN0i67c/7NOiwzQX?=
 =?us-ascii?Q?ooL3hUFys9N2mEAZAoKv1dU2uHr84twl/85Wu6osuT1OHXiEJBDPyg4fSz3h?=
 =?us-ascii?Q?tIpTyiP1mpPyBtezoqrlfz9JqC9JwUntOXH6mXZWWXpeUmMgwHzW0l3hY971?=
 =?us-ascii?Q?bJ91eobX2nHlsx5jbMO6URHjeMOBzg+hWV7QbBDBkJIIlJv0mW0peZW7ayEm?=
 =?us-ascii?Q?3zX5r7iQnX7Y1kSZSd74b4wyG1K6KbEw7rBDPau+wR9hVdS14sjALLa/NXpy?=
 =?us-ascii?Q?hBIF0f5V3bjnm7tgwddmc2OJq9AT6/uubyl93Ux80MRQir1aVNTembyzrxZg?=
 =?us-ascii?Q?fd6iuBvmmA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: c66abb5a-45c0-4409-1095-08df5c1b461e
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:53:52.0863
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KkUfdnvXKwB5mxf4szWEIgNivnjpRs442/tF9x5rWbULvfPdmZNr9kNfgN1yhB3LSJGdYm5hLmJPiDdeWn+7dg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB1126
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:54:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253158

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
2.55.0

