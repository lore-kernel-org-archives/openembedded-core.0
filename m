Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.71])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8391.1797592332715671827
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:12:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@est.tech header.s=selector1 header.b=YuU47Z+n;
 spf=pass (domain: est.tech, ip: 52.101.69.71, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CugOPQnqs+tSyLv2CNcK8zxC+uZMDJWI7STuF3053qJF3pDDqFvtfk2tOhvkk1AhcL/Rq41E/F5f3QinpG60jLx+ekSUCKVO7cBMRLEqqL9KddXzQED5whK4SC8hqx796EmOpXg/uZFKdUpvYqmNUIPn6Gax/V2MVCOFohuV45CQMfelTI5nyIFzb07VLvGA3/jOZTT5k/aYJaBJ4Tl30pBQbXVqgZClbXwhh36SObNNbwUUb3juXU9OUhMdoBnl7nYmcJas32MENLAj+2MSoFQeoXQ21I5bRpgy1TRIGc8rB44lNPCqqL3HPtX1PCYd3lt6ylNDhZ6L0LtK5Ytb6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MAVm0v3P1BMFIIvtKEMwJkevVfPP9Wf2SdP4DX/pu04=;
 b=Ywi+OE1XlTr15QL7LSfd0vBSclzDSF8CGtL6j52B33qHdvJgnz0CvXMFwMPumnzWlZS0ZSy3w7mYTtablmwsd2mS6ZEF8X1Teoej4cen2n8C8TzQqXbH+NOIxB9SfBWyAP9JC3IsiLVpSWWEYQ/GDKATPbRUk6+qklWh8a3CXYnnrY6DY4RIixHUtQ6NUnVtCmXQAKy9p0uicHy1sRyelQF5q1IMhFaiFruqFKr9QLEy+1kn5ijEkQoCJ0Ut5Q5QPrLN8C7IGpLeSCX4FwAm6RReNlSsR7kBAEAzZ+i8PaBvRM4VxGjxNbMSnqVADnM2LTPlf30BrKep+iVIHqKY7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MAVm0v3P1BMFIIvtKEMwJkevVfPP9Wf2SdP4DX/pu04=;
 b=YuU47Z+nRd3ZRqBBsdnPZaAMvblkeNxoqTbNHXRDePfI+acoije1geTO3n7gKSIfLIME+e0jRIFFFSnBUPB2g675ONDL5qQ2PscEY7TJTYdp0jsw1+qLBkZeMt4oRJsEFwjKkz5J9puRDRb45gzxOFJo41cdMSYlbeG+DgGL2JAdm28oWwrVkR76565KEhWu2O5qeysjcIfnfQ+sMh4b6pwn9evRXx9bCioZkEp8ZIelD9bvAtcpxQVOx0+yroHMBkxsitlkJoWDTKq6hXYIHHHJxlEebaCxIpOsDKge77eAw1rBaNiN1wgnq2rgGXD9t/fm6HH5Sn9xLbGxS9vpMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by BESP189MB3311.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 11:12:08 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:12:08 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/2] Updates on nettle
Date: Fri, 18 Dec 2026 12:12:03 +0100
Message-ID: <20261218111205.53504-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP191CA0007.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f9::11) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|BESP189MB3311:EE_
X-MS-PublicTrafficType: Email
client-request-id: d982a22a-97be-4d63-9869-dc6c6cf578a8
request-id: a4f5f380-5e69-47ed-1f37-08df5cf7c167
X-MS-Office365-Filtering-Correlation-Id: a4f5f380-5e69-47ed-1f37-08df5cf7c167
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|6133799003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|18002099003|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: JmnaVIbc/maIhBovy1taSOMQ3dQAaobiG4KKNoOmfo8FXBzEuonTA0M82/dDIa+kBQ96QdJBr1teqz5dOq6pOToXuI4jfaIZEHkzM74ge3q4Lp/GnJt0omZ0osHcQzHswRWTipdNbr6xGtXMV45VmiSgq/M5k/jttQP9OAlsSj4CMjAPcGuEcGf41cg78HVE16D5B36TtYzAuKxpI30u6ndJnwtfF0prVxsMPq4fwGbvZPQEHgC7Tcp/7kyiK0pY259cLPUzgZj7jjNHjYOkRZuOviLGNBm8AV5Bh+/7XuB+z85swOifTuidpXCIOH7USUnfxNUXrcaNvGWsq0qDm+Xk+A95i7fvcxhgNbFawUx474IpdugXL3mkFNSilMMHbDBxIdaBWIVNAF2oTA8SoEJDYLl3hewJ5omZbsr0u2GBD/GCIHXtvQZ9c1zjr0mDZ4sFadopx361DV5opgtSSyhzz9U4MO0Qj7POOtyn0fxe5SirWLstso6uVKbykUR/a/7JK7okwdAa7ICpnQ43HRaFjwKl03IOQ+Y4JRDet2Dl0QOFdqpHrpTxfWYnIxbXH0W42ASqbJa069HtJCfPjfEsvxCDF2JHkoDMcTz0+rJN/rNAKich2TP71ObqWrJ6lPPTKcgKat0X82Q9cyt1JnIW+0GZCd9GtjCPIVgnnSU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(6133799003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(18002099003)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BxRtTZf1eAeNTEGROdE85PxMI6pJFNsjl+u3lC4S5VmpSZ0GMco9Wvp07HpC?=
 =?us-ascii?Q?l4qw0oQcdT2otosoqUV67nMKSHVUpRQuYmz4BHif3RkTCtlU7oyHgj+ALb7z?=
 =?us-ascii?Q?b2SIKunVmKGEO99wslqIv87kYjm9e9EU05Od/0HyhGRX/KuDzGwxLElC9X9E?=
 =?us-ascii?Q?74WD98HkNLuUr1EsRVRWIpgyoMVdFqBGOQESXMrwrS/flczvqEAARA0r9vYv?=
 =?us-ascii?Q?K3rIwzlsQX778ztU8B5blQQIxX6so8fUzJtZOCRSCaO+NweFu+t62ZJSRci0?=
 =?us-ascii?Q?khWGuZiuHgQwf4WJq+rVdyHbwqodJWo0DnyY8ZwsbhtL5qjDk7IvxJ/wbVO0?=
 =?us-ascii?Q?tjPVEDMc5vXQtI9Yz7l/3lHpg95UdvUM6BgHud1ApuvC1P/dcUwvDmUeH+x9?=
 =?us-ascii?Q?mtsRPM1sdJ97kdyOs90psV3BAbb40wi4eTQIZ2zTW7pXCL5d108KGOoHNvu8?=
 =?us-ascii?Q?UHe7GEYAq7js7Mxkf6TBlvXc7ivJvkiqYnrva5VChfVvezp/h5LkWfo2y36Y?=
 =?us-ascii?Q?yO2JFJzE7oGgoUwVCTPnmeR/dUk6au/fu68qaVSOMPwGw6+/svelp8cwHRcA?=
 =?us-ascii?Q?TN/WXGPH29aXoegeBnuHyVkJzf8N9w4kJ/wJ6hX54RowumQDlfkuQkN8xuu+?=
 =?us-ascii?Q?HRi33D48DWokOHmpsDcNhAvdJrXCQT9Ozr/ayX4zn021i/LmViUv/1KvhWf9?=
 =?us-ascii?Q?kSue4Bk/EmSgOhG+d9nM+5paOyOvY6s2OQjUw+K01Z4WsKv7ekQIAs3DExL2?=
 =?us-ascii?Q?SLZWPCSkztHF763g/zteBZiWoPiOpM0wPu4q0wJfzbSAzKD6SiWXwefAJrxT?=
 =?us-ascii?Q?CPmPaYtGatUFYcb93S48XNKksBjW429FKr/YTUrQhOOs67XmvObDDsgnsDnd?=
 =?us-ascii?Q?Hi4bEelD9Jr6+6Sfen+Q7Ek7GdNQEJkZin5d1LZgA06446x75hlEjg2JMJtg?=
 =?us-ascii?Q?hOaYUBENxH/CrTmyYh4BXfH0PHydhq+czjUWeyzLaUJ5BvYHam5UD1vqg6pE?=
 =?us-ascii?Q?T3GEnmQgzNxLydsEn0sPRqb/58T6bM8xIcU97ENYnPdWSGy/uGi6YzJmOeNo?=
 =?us-ascii?Q?x7xogkyYJq91IzHaLWug2J5TbeyAIqNEk55xdcMvoJGeqKbf03zVNUgGPr+S?=
 =?us-ascii?Q?lUyST64u4XN0fdEOJqf1UyFeUsXyZbUOFqV6ieBTxZ5eVpFnDcKBHv5t9/YZ?=
 =?us-ascii?Q?q3O+x0KnhZQxUTksS2WK7xN/8aie9HgRxldLGEGIXQeOMFAMk96C8Ma40RWx?=
 =?us-ascii?Q?rkIp3rdsyK/7YM76oPxmwu3v4JZdfO6HzMiznhJw+i/y7Z0P0EYytppRxQlZ?=
 =?us-ascii?Q?7UHZD5d5pV+vpwUpAFm1i4eCefrI6jyHlxdfCtL0NAkmyBETs7V9b1XFmzIy?=
 =?us-ascii?Q?NTm2MGE3WM8WrqO79PbVc3RHqUoC5z2OmR46H9r/cWa6vLqU3ANeQF8J4JrE?=
 =?us-ascii?Q?IrAFj689831yU50dYyS3kfPqHR9mVVQgFSsmx/Xw3ysqP4Q/eIVlpeP/y0ZW?=
 =?us-ascii?Q?SN0uRLBxHuK/CYAYxpNaHFqOjuwQAPHmjaz8FQRKq8vOPsJ6oiOVacL+SSDf?=
 =?us-ascii?Q?3V10wkOXJXWedjpQuKqC4RqlT6gCgcQDqJCaz/9OvTb9AMNLKIYaMQ6+yno1?=
 =?us-ascii?Q?r2GMvr6Gd69MpZj7gGIkbzw3URW7TrCAPYZGfYjayyq+Z4mBObtGMO47gjpN?=
 =?us-ascii?Q?nlbeUGJTEkscE4cK8Btiv6UhiaG2ADTVShWbB2zM4K/JNNSkDXMoKRZIHlj1?=
 =?us-ascii?Q?G9aV93UE7w=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: a4f5f380-5e69-47ed-1f37-08df5cf7c167
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:12:08.2398
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kGYtRGcQRBA8zkFWjm9+7QDOpsnjM7TBrroTqDS7u8+A2OyvsPDa5mTL0MBUULDP8YeSBCyKGaERh0KEANjRJaZG14DsX5Zwrthca7PSpQM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESP189MB3311
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 11:12:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253283
Content-Type: text/plain; charset="utf-8"

Jaipaul Cheernam (2):
  nettle: use ptest-skip-executable for the skipped ptests
  nettle: run the tools tests in ptest

 meta/recipes-support/nettle/nettle/run-ptest | 48 ++++++++------------
 meta/recipes-support/nettle/nettle_4.0.bb    | 23 +++++++---
 2 files changed, 37 insertions(+), 34 deletions(-)

