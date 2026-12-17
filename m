Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16697.1797497622471804060
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 00:53:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=gvV6QhmV;
 spf=pass (domain: est.tech, ip: 52.101.65.39, mailfrom: david.nystrom@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZqfoG4nBkcebQbgMsvkJVcX0TJX0zUkQiyqlh6wwrjpaH5ooiaTrdqkJ2Qsmkq3Mf7FBHURItS+ukTTjwhQwA6n43w7Mgcv53wHOCMbg1QWJSM81W/Jn9Lx9gyBmSm5gRX5FleRWNoo1nnjtTASfGrDo5QeNjrd34rdwYKG+7zwNY+fbzf1WIQ3j9IuPExC1d+bMcv/5EMwRHSIuVK01P4yz5Eqs7Jn/6SybjBGANbo7tc+vOlvZiOWIPtd1orTZABH8qkqCTJ1LjXzWP3rpJC2Ec7Z//JrJGDD2AQggvfVkgUq5pZGrYQs+SJ7rS/kusiiprDEZRB3URK8HihT+0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O3ZvB9LVhZ71eP4co8EU8T/DyxwNnj1v2oW6Ehwk8jo=;
 b=Wfh9TRzzWVpNAh9O7igyqtli8cr/QxvNdw5Kimc+jMQBb1Z14n4sX3HLZ5p5+QXURQXqI06N1UTZpXnhf5QGOij+NdesNshEm9MFKPXX6BL0dFxx+DoyZH8DtG/DJhdQ1GXC+NecCQzagqwCBPOFllMcaI0mtdo3rWgUg15/uaXSFb8JhPJD+iR/WWhCrC2Vcfg4Z8vlQzyrQarxd4xnvN1zSpcd9dnPWOdGydW+hbylKtFQyVU1QqmMkISMgQM1JjvuSfXzmlflVWN1zVFClnVQVxDa8ehsptViGfWxlO7aIWnxv8CDSCd61Oj05oxpcb/ch47j8gTW4KjRZFYb4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O3ZvB9LVhZ71eP4co8EU8T/DyxwNnj1v2oW6Ehwk8jo=;
 b=gvV6QhmVip7le6HmjJGQ9Q7rEm+uA4xYYMfk1/3ShoS5I/G4WaDUoGms+GZTPVdFSZscTwvLzlJGYZ8xnKtLvok/YswwqNTDApF9ny8JFI46MtVzjJ0QJCr31I3D2kno1SRTy/I8urHcEyVv3txxub2PoaE1ixYHJj66aUXYRHwgNq3n3/FqHT3dXnFqjhmIEWD/ezivBMOhJZZ9HiBXQ3fwuLKrt14KchXPYmOdzaBMXoh6lvHhkcAUkmurwpoWa0++y/GsLJi9iRDrGzC5sNaerRO+nznyTfOqC2GSr6VOsAIvkW4X9fPc5Pi6D5vm5OL5E3VML75ilVUay10mvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18) by AMBP189MB3280.EURP189.PROD.OUTLOOK.COM with HTTP
 via P2P; Thu, 17 Dec 2026 08:53:39 +0000
Received: from GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34]) by GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 ([fe80::7475:78c4:8cda:4c34%3]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 08:53:38 +0000
From: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Date: Thu, 17 Dec 2026 09:52:42 +0100
Subject: [PATCH v2 1/7] kea: fix the sysvinit volatile directories
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-ID: <20261217-harden_kea-v2-1-fbce61f52134@est.tech>
References: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
In-Reply-To: <20261217-harden_kea-v2-0-fbce61f52134@est.tech>
To: openembedded-core@lists.openembedded.org
CC: =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797497604; l=1067;
 i=david.nystrom@est.tech; s=20251215; h=from:subject:message-id;
 bh=6ORHlvRmEXJD+I5muzeRCBZNQiUzdPhPMcxYatQyjeY=;
 b=TgJN8Yb+AQ2WsajGUy9h9aYFdh3xBuxz+n43GJxIo3ZuJ1dSTtGpWomDMW7yMS0oYo+FPmau0
 fkrefJxlECMD7wOT5+EdnylJhH63c09SEdi/LbBBsMu1/GG1R91nNz7
X-Developer-Key: i=david.nystrom@est.tech; a=ed25519;
 pk=4E3iRjA+3w+a4ykfCHDoL5z4ONs9OcY4IN3pTwIG7Bs=
X-ClientProxiedBy: DU2PR04CA0336.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4::15) To GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:606::18)
Return-Path: david.nystrom@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: GV2P189MB691417:EE_|AMBP189MB3280:EE_
X-MS-PublicTrafficType: Email
client-request-id: d2e152a5-8072-49d0-9a7b-16f689607069
request-id: 53bd3651-2d2a-469f-a646-08df5c1b3e42
X-MS-Office365-Filtering-Correlation-Id: 53bd3651-2d2a-469f-a646-08df5c1b3e42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261102123227099003|261022105027099003|261022115727099003|261021121427099003|261009223027099003|261021123027099003|6133799003|11063799006|261022075727099003;
X-Microsoft-Antispam-Message-Info: CRBowXjqfdehVUBsUsjzZaMeqRU+IY9zBt0fq2E3mRoLw+RoOHma+u/Beckqi0UI7k5bGu6ZhVesCA5mhDanRjgeHjUNeqPKKqQVkfXtxkbOqmO1JV/u/aWC4Xxqqy/kL6cKLaKwPUM4DBlB9Tu/HhXkGlmODblgisarjMRm/FfPqSdQ1t5cWpHHwgTeWWz4ar8qzBaLZVjtKfJNxb3cShRpAEBhMT8o5/6Y33D7yiBtUqI9k0kL3XMSRTXOIZwWF43b3/YIEsV01dTWrmWB9ZRNvk4QN7Ggair9GABpM18tfvXE1ixGrKk9XTu2ZqT0t0bjSH1hG61gLEVbElY6I1Qs2asTjaVwcdRjJ6EEkocfj9PVwysyavmQjeVbdB35pbk1oe/bTEp2vNbIfFayU5Xvo3oitkqVDfjR0Bz7gG8UZ1ICjtk8jic1HQME3KiNCmXzGp6hQTRR6iVCgaPXbofOhUDcuXHWBMP698jqBTTZwHLV8uDYjmEpWavEm9gfwMMz8v0SBY6yIG7qKUEGpmaQTabRiO2q+AjAsI25wgk8rp+xyRDrG8DvVXp8EdbmHlscQdsY7ihng6kDyc9aapn4gNGRQ831LTJKic35xn2VwkqkNiPNQU1On0dAoksuDjfztN10zb0ybp2S/YK13F0sQKKNiKim8DFgIoDDnOU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261022105027099003)(261022115727099003)(261021121427099003)(261009223027099003)(261021123027099003)(6133799003)(11063799006)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Q5jRQmQ+KrbVdhKh3s9175kOf3ylsB5bULi0kSCAO97SfWVIJJZubx4/VPFp?=
 =?us-ascii?Q?IfDoT3jYQo7ykg6jcBvwXSDqFw8upylpbkljjUQ3UDy4tpYsBvde3PfiiOUz?=
 =?us-ascii?Q?rLKf7/Btiw8rrZzOGTZvxSzkLaeqVquJO38hnVGtAIKF00Du1S4OBcKEdxDZ?=
 =?us-ascii?Q?T9LcFF/nI5CFrPchg4+S/7bm2noDVVxcWDWXW/y1y59w9ugIzeUQv1vSpaLy?=
 =?us-ascii?Q?H9fKko/k1PXUoo+mIDiHuvUH8ovjLpkYGjmyVs+1i70qDcF2q6sukRr8cMrc?=
 =?us-ascii?Q?d2wNskQf1+dy2dK+4ZpoMWFyr9jOjkUFZaeT/AiNXqyX4pqEvYcYFDK68AjK?=
 =?us-ascii?Q?N/9J02b53HQFk9f1os4eggNzFwhEyZc8Ty5+CukOyCh4uOy9hTlnKFxVmMF8?=
 =?us-ascii?Q?YRms700z/rrzUS6hlw037+N3fJooQdt8cOnsEPRpza5/16nAm22EOnOPHqRq?=
 =?us-ascii?Q?XcOcICctpBH6X5uZSgtswqYIC+3ms7NvGBJgpAjMSEdwJKMPUpUQzKLYCXx8?=
 =?us-ascii?Q?6vdqCLoVKoBN+8r1wHpvhs6nMgVqTh669qR986Zh8LnTpkWcBh77bN0ComG6?=
 =?us-ascii?Q?rK1faUFFN83E6RlHt1Wne8cYoN9LdmiGRvs8ZjzGo88YEi90v0O26xiFhRL6?=
 =?us-ascii?Q?wEikMoQpAm8J7bt2kAn1xUIrF2ej6fQyXV+eXteq4rfxI82Sh2XWNvhVHx6+?=
 =?us-ascii?Q?6B65R6v8+AYZhzIrpxkWmeJfwREtLLW/gfetpukTdQp4Le8GG70diohZH5nQ?=
 =?us-ascii?Q?JwYghiaOI0d9e58U54kgJVx5p8V3FLFbDAzvhlbzgaI7btNlQF2KE1TPAHrN?=
 =?us-ascii?Q?Pqies2AJTX+RTALKLoDA+bNwqyTLiftBfqWnnQbufKtaRvT55dLRa7m8K6NV?=
 =?us-ascii?Q?6g9oAB4gVqJaYTN48XJfJZ7xXjSyuPxeM2YSP9BXSyOyuoc5ESwpbQeu5Jsm?=
 =?us-ascii?Q?4MKF4wRoYOWo2oHQQ5uaodllugAOpv/67ZB5YnMbZakNxTt/bivTrnZDyn/D?=
 =?us-ascii?Q?w/xOGNrKUTGPIe3ocgrLLKwON2lwYqiDU6ETRAyl2YUGmHEIWpw1MSA/yHsF?=
 =?us-ascii?Q?61LCoy4s6+y2RYmG4z+5VjQeq+CuhViAJ2t97ZAmyCr2SpqwMSOzuHBVz3x1?=
 =?us-ascii?Q?qHCK8TFwj3XIJTp9sdkE+1Km2aHwjPtjQHybj+Prvpk4ZFzwERVVyoynwtp0?=
 =?us-ascii?Q?MSOlvOK7/TZXjNky6NstpYv344OvAsC+qDX8+W/moFcNavXdzdpEvkpvcW8Z?=
 =?us-ascii?Q?Xgt1PJ0G8BXPmEb1/4u7Spx69i3qb2NXYK7VGjXh+dCq9v4kXf/s3GmRB2iA?=
 =?us-ascii?Q?4M2MHGyek+UgiSUc7Wy4ITqTJiKVV+J2xp/UndlEWjIdc/Ckjyb/jwvhs68i?=
 =?us-ascii?Q?KOxpIgtxP4n7re5H1W5RhGYDU/pwZ1FDEpPv6Swo9rJTxEOHp7yaw2I/KFko?=
 =?us-ascii?Q?B2mYdJLj2LrD5YW/UyiJHpoHgje+XRrozxSAw3hOjffLmHY+LnDXXNuQ+VBa?=
 =?us-ascii?Q?dKVvV9Tk+ptAqPUSME3Oc83+RtKPUeHke4tbOaTVj/UFx2IP+9SVckwU3WuY?=
 =?us-ascii?Q?pbnJYdA4ezResiCRfzBVU5FF8lTfRhPrxaVnCKc6+klsTIWtMXZw1u0/N9Gj?=
 =?us-ascii?Q?KsAFTCogTTAwT6sAJC6EZWhG0/71V+2IL6BC1LMQH1JSd763+ChG44TaWI42?=
 =?us-ascii?Q?cBmyVgvRasZ2i/HXVUis50DYo+BO4NdK5sa7l2tN17FXt5xDs/ryRR5jGO6j?=
 =?us-ascii?Q?U3+/7tOeDQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 53bd3651-2d2a-469f-a646-08df5c1b3e42
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB691417.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:53:38.9071
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DsjDWbtQ+G/ojOkx19T6AuDYZ2ZlGjuA1RWSD2Du+GAQTsem2v2cc1cAhsUr6hzkMPaDYxSDfUs27Y85k4fj9w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBP189MB3280
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:53:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253156

/var/lib/kea was created with mode 0644, which lacks the search
permission a directory needs and only works because the daemons run as
root. /var/log/kea was not created at all, as the recipe removes
${localstatedir} from the image, so the file loggers of the shipped
configurations, which write to /var/log/kea, had no directory to write
to.

Create both with mode 0750, like /var/run/kea.

AI-Generated: Uses Kiro CLI (Claude Opus 5.5)
Signed-off-by: David Nystr=C3=B6m <david.nystrom@est.tech>
---
 meta/recipes-connectivity/kea/files/kea.volatiles | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-connectivity/kea/files/kea.volatiles b/meta/recip=
es-connectivity/kea/files/kea.volatiles
index d0350e38a6..3d8126234b 100644
--- a/meta/recipes-connectivity/kea/files/kea.volatiles
+++ b/meta/recipes-connectivity/kea/files/kea.volatiles
@@ -1,2 +1,3 @@
 d root root 0750 /var/run/kea none
-d root root 0644 /var/lib/kea none
+d root root 0750 /var/lib/kea none
+d root root 0750 /var/log/kea none

--=20
2.55.0

