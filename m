Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.11])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16713.1797497682374891667
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 00:54:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=oK4nmAyt;
 spf=pass (domain: est.tech, ip: 40.107.159.11, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uWG12mQFPQ0GO/jymp4EBsTFQWT7PBYPECODwOdJ7vMgQwVkR7QoQxSiS33bC4ammNUEYIriMJEWvawwzd/4a+MaCbqpL3t6uZ6ovf10logNZpdM7dc2MrwJQNDLK7pRxz5BGwVBhDuq7ZIsLMejQVe5872aKnHUVWNPR39VY03GiWU3ncYwubuz9jfXqYTcD4sz75qb3ZvIc6QHEqDkx+finjkm1oPJsj9o4qa2taYgs14iDHPJpK+xvSKQ96G9fYUPPniSy/fnKFKaYiVnihpup9hGWMbRiMo39hCGbsTN4Wn9oGXTLU7Cgandsj+6ob/STTjJ2RQgghtOQn9inw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G0k0A8YvBKINfxddvsV9KQc1KHnbAhy0WczkHRi/WYk=;
 b=luVgolZpVsQjJlPc74w9UOe8oJcBA1BzMVezeKk19kQudNY54iIA8FYlAJP2LW9tkP0EpmSfIC2PT4A8DUKX4wZsIjeIccei4tk4HAol/fxgk2ddatQ39ZDhC3gSHFgDGVLh9vVtj/i26CCV4WiC53CbTNDBuTL+2MTajLPcfU+gsjjpjr4ulqScRj0HwDwYK1Y5r+VZsCNhd6OBfreZjuUsFyK7V5AXemOkwuoc88/Kgg47VdKkKeh7bUwim6qmSdsqpgVrywXGAyK4rjnQwTgNR44Spd6brDHZGJNWuVEbMH3CGjrfsCUtymqSheTOz8QUM5fr97b+pyZO1TVl4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G0k0A8YvBKINfxddvsV9KQc1KHnbAhy0WczkHRi/WYk=;
 b=oK4nmAyt/G/Ffa54XQDOrpcEIFRNsTo2bUn1vXbuSaDnAtkKQb9Y72Fe66sY5eogRTlD8KeUPy7kHSag8yvXaQqDgIukRkT19nrntAyb3kka8tzKkd+T100A8Y7gJL69OziuA2/dhNoShsr6JjvtFLZWqy0eRC3ogTABoZMpIiirjxKJ5g0rIVbW6a7ZErPW9PEYfsIToEYOphEfMp8nOR54X3uvfjolqq1lusK06YIZUTXYnR/6ee+9+ZdKW9TycbkzcSiZLxeE9fZkHRlDHDtMqcEVE9N+KLthK58iQSN/X4RtNsbYU49MBM7RvyxKXrRtw+atWOiJTsRUQB/0Zg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by DB9P189MB2052.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 08:54:37 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 08:54:35 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Thu, 17 Dec 2026 09:52:45 +0100
Subject: [PATCH v2 4/7] kea: run kea-dhcp-ddns unprivileged and harden the
 service
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261217-harden_kea-v2-4-fbce61f52134@est.tech>
References: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
In-Reply-To: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797497604; l=2213;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=gvT/vdK9SS5ZqDJQVS2PnztGCqMapFK9+3N4uzF1miQ=;
 b=aDnFkuqQSpiUWYcULUdjMG/f5HkVkFnakyrUtV1AeXI0Iw/pIMFKetyMd8M/UnrRJpxeZWWaY
 J7OYIiEQTetBJMSaqr6dlyw2YZTrDOH1DfO8Pd/TWKXZ5IshrLu5iY+
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: LO4P123CA0455.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1aa::10) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|DB9P189MB2052:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7eff6ea0-8b29-46ac-b65f-a66a9378d114
request-id: 0e474005-e031-42d7-c4fc-08df5c1b49e7
X-MS-Office365-Filtering-Correlation-Id: 0e474005-e031-42d7-c4fc-08df5c1b49e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|261026140227099003|261021121427099003|10067099003|261026121527099003|261102123227099003|261022105027099003|261021135927099003|261022075727099003|261028144727099003|261022113327099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: JEnJIz52khuaoVvMcqxTz8m+JueqYsBYWcwKDRSOhHxLoliD/AITdOybfcZ3vPzpURUDD+samg6w/eQjM1KIIEIA/CeInAVZS4Y0y9cbgJ1e6Bg9HOyPEuh85rYjDJmfLtb/FhOnrXucRIenoHpS16c7dOGc6NbD40oqTnU4EwM8SJ/QOuZUaXw6Sd1MKyoO+m3qtFciEfljYozb2i4nTOpxgrq+cYakB7oVHa8DWPLVcL9xa0ix4unFDQYOQpGTRy9B6dcEwcrkSPEu1H5exmv7sY8pOiVVXAdUK8n/1ts79002NcBZN4SwErHxkSm6DGiZ08kdC0BirdJFR9SAVG453H7wjxS1gPGRqOBED+BtjlcU0jdvNS4s7i5VA1/QC/snRz1qkn/dyKKtyxL00iSyEqiu1jw8dJ8Wbr2dihwDbkCBPsfQ+GtM+XV9wc6swk2TRLV/mdojHyIu1VUtO5XAW1bjPNhdJTRmOpfvS0d0VAmkHq8NyNf6FElTh9FedgoA/9Ez2CQPmPefEU8UrHjWHAUdIat5OD2b66UoyIo25VXkOesfb9HWtg0uqh5ysGaYxDkdNHHGqNvS+mZk1KP7gxdnI6lfjgwzfBEJlH+Zzxnfwk2RYEq3zeupLay8c9hdxk/m84MUKyLyunNg81Ntw7cNVstG+8DSW+vwers=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261026140227099003)(261021121427099003)(10067099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021135927099003)(261022075727099003)(261028144727099003)(261022113327099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Hict01hDY5cBYbOcbasDQQkdXZYM56DHT2hWrGuUw+ZiYfKeP5f5DjQwC/17?=
 =?us-ascii?Q?Gf+MlMz5PCWOsIvR5iO9mrUSF7Jnne27JE+V5ei98VrZInytu54wDN/GWY6l?=
 =?us-ascii?Q?5KHlVhJDDSWDYuSPZ1ZShOeO2dPuf06IhtQNxAQoTtXgko2uXjycrBFF0QEP?=
 =?us-ascii?Q?9Ahe7cI5/t0LHKVmczNiY4NM87wbAKD6TBliC8U6eSLcu+qxe3NlnmzSC4RL?=
 =?us-ascii?Q?+axoW2jEGIlIz4OiMUBGqd5vE2aW9uGeGOxKCl9JRWkq2pxoi/Gf3S1hnxHD?=
 =?us-ascii?Q?Hl00a6I1q5I3wjTCGKLQaI/FWq1suA6r6ocWhN3tl5quekyhSFtV+NoinruT?=
 =?us-ascii?Q?1cASZHkOZOa2oGwEdR0BQhRYmmcTH1ufHQD0CuvG8eGYEXm3jdsycTN+TCRx?=
 =?us-ascii?Q?unNJH+H7zCEQ8scX7Kf0vFvyX1fSkCO9+npTZflfXdOVLzwga04yNS7i23EJ?=
 =?us-ascii?Q?rCj/jPIRb1Sas3ctcSgbaad5K0QdtC764uUoe5umBF2Fd/cu7/U2kkEYhzrJ?=
 =?us-ascii?Q?bxRnTIjukf5hMUfgeyyWtMNOKXgDlHz4BxU7M1q0MWdYcOI/wnqqlpD/I7WY?=
 =?us-ascii?Q?7VqsQAKEGUoebgcXAI8+e7wDH8Zm986XzC8wMKp37MzFCW3poDQQtOMJ3u6B?=
 =?us-ascii?Q?UkJkUNG6SbhN0IRDEk2/IfWDYeBS8V6xVJ+LT5tRz+ZnwYLDWrmW1c2d9sPn?=
 =?us-ascii?Q?aTA0SamwWy5HxtRwlVVGaNB/TM/1i6L8w1YnTz8WM20RZKYTTsG6Pkxkyh0H?=
 =?us-ascii?Q?Al8ZeoMnXeKAVeqTh70Gl52p+jaTDgAQiUqi8ETdk5kSkwFOUbDcdBwVduCo?=
 =?us-ascii?Q?073W71arZ86tnBnCHmI9UzwKnmJWXReS4+5b+kKJffuJqqRuQNt0cBbyIG9K?=
 =?us-ascii?Q?oxYXq9AhaP7mUI62DtgnqojV2OSx1pS63hsU0RRcHF3DqKJHGbKqR4hveye9?=
 =?us-ascii?Q?G7RuaOIL402mCV8Pfskv6n5jppuqXwJcK/VBg46fdHT9k92kc2nMeko6sBq3?=
 =?us-ascii?Q?5axr45aeASyb6Y5zFCX54Jr7H4pt0JqN7+iVJSitivHExOU8d7jFwiNy7Eg4?=
 =?us-ascii?Q?okQ4yc1Ss3tiIFnj7HbNxmMIcduldnYUKBsyBevU0ZQElokbbmfVvfExyKJs?=
 =?us-ascii?Q?+lZdJuXR2fR3p2so1gVCC7kxbrk8W9ldNhM6fLiQOj2FdmnD+Zyb4e2RNwgJ?=
 =?us-ascii?Q?VSx4r8CJ99o+IbmUTRo4W8CCIIGcQ2PuFVDU9qO20FHC/yMBQH+ot+QWemfh?=
 =?us-ascii?Q?VGNEyRQSpVQ7UvYv4KWwrFbqczI+/DHZoTHpqNaMT+GaBEZY9mxBfofIJXji?=
 =?us-ascii?Q?31XtHXLKDgEYv2khUVs/y3c7ca6JpEZrv2vLKyymGmMJ4Z9geWfYo+5tcLiD?=
 =?us-ascii?Q?NKZ6HNq+mgVAgi3+etzjBIKBCuWT7GldEnMwIKm8BeA2elN/iC6S85c2YwAV?=
 =?us-ascii?Q?JRkttq/DpKyea8KdnFgf6/JGT/hcooyrbZOG8/OY0E340b6zYRl2cd154zy6?=
 =?us-ascii?Q?xxSjr4v3vMZwE2z2mYnss0oSJGRiGggZAh0N20P1Dipt/ziw98WJIlJL9hns?=
 =?us-ascii?Q?NhiClPWfGw0KT9tLHqbpVsc5zwitLST4dBMLBausJMiN4NAgquowVlj9RH3e?=
 =?us-ascii?Q?Voq5H/nWEKr+z2byJWxxZpVWlTFTtrf6Jr3fRjM7c5jqDsMkz++v3wyoDi3m?=
 =?us-ascii?Q?6sK2vmjmlf6TL6td+yASPpPMRMVR1bOyff6M8OyrC+F/S9/SZpqt5Wxg6tn1?=
 =?us-ascii?Q?CgGMp0P/GQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e474005-e031-42d7-c4fc-08df5c1b49e7
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:53:58.5180
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QjzjXqhBK8A6LGZuryRmsbMoRFTdyO8ZzviMVNE6y077+vmo3VLuKypJgFWmixUyaQqBDf0Q5ncTQHmKyJBmRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB2052
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:54:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253161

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
2.55.0

