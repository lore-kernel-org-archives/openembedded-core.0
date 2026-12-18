Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.40])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9633.1797597931596708679
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:45:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=uxF/+D9F;
 spf=pass (domain: est.tech, ip: 40.107.162.40, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rsX75DPQ6ZxCKIx5PYwyrTIdXyWj6Cbz97e5hFx33gcI6r/8tazvZKeX8bcpgF21NAtoXDmCUxTCiam62HJ/Oi22fWjkp/NRs1KM991vSjJbmB+iYeA5uNJjfvY0Dqvgr32vMo/VxDCPxyijFh9IHySeSYiOdO1OHU9/i/883oUJxzPFkBNHgecjcIbmU+rxC7F7jJSTmQttqroGtaULHUyeMcb+2XNcjvlEiCkDGO0UXVI0sjOEsoA0C/JxL52SkWV9Gi/Ch6B2DyOhwiFp0jXBh1HtzazXDDTZ9Xfy7W+9xYsyD9yfAkFKnpqFvSpzCs6G2oD1pN7etPab0cLYiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q9eideuPkkBWhwdj8GXeP3//TnC1WK/t2fvf5QjZmGY=;
 b=Sv2Tm47ZZorKfjMlDY86KsmrwCBmeXNbgr6qwuXNAKF8QON7+aWDfpuQK+A3hYjlaaGHi0mOn33dxZN4YKdFd3lLjUE8J7h8Z4EQUc60KAqV30D+Ov87iQ3fuQakIb4n21lSxcK3DB3K7Qxdg4tYwZ7Yc+IebEcXaXmc+ypQ9fT1VedGxAXQay/OXWb6Xl/U72JN2vBOIB4n3RZTcj/sA1+WBxjCSog3EqH/6+0gVgVkTUB+rFPX3340Zld/2sbFnNpW/F+91FlwbwVIx6f1l4+YW9cA0an/2vIrTOgUJgsMwuEVem4C1W7+1mUTPtjrUsaM/By9ljPAyswNyhYb3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q9eideuPkkBWhwdj8GXeP3//TnC1WK/t2fvf5QjZmGY=;
 b=uxF/+D9Ff0LAAqsmeEm46v/vMaRfokKXp+K9LfDyNn7j8aPk9l7MyUlVpQJ4QTU3Om/njYfc2KA3G1A0vIVddZ7Kdhd4TGbUklJ88nR9a9rkVInfyw8ClS5WKBx6UKlwRWtbl71fhJDyu9aiMLNAxQAMCA6nzoDL8zr3SVmQgaHqkJMg4GieQmCjzkizV5+tfrjEZri0GHkybI36e+69UjySludQf0P111kLc8SJPXolv0wGwDYwBf8aSnx6H0uU6rSm9647qivGfJNFF9ep4oqH01eyyDo/UwitQGNm+knwgKT1fI1jB29lVKEa/pNGxR+OoTA+ZdImQgft5GKIKg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2018.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 12:45:27 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:45:27 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH 3/8] liburcu: upgrade 0.14.2 -> 0.14.3
Date: Fri, 18 Dec 2026 13:45:13 +0100
Message-ID: <20261218124518.54785-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0652.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:296::13) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2018:EE_
X-MS-PublicTrafficType: Email
client-request-id: f4e4def5-a727-4311-90b8-dc159f4163dd
request-id: 8e67887a-8d11-42ed-df6f-08df5d04caed
X-MS-Office365-Filtering-Correlation-Id: 8e67887a-8d11-42ed-df6f-08df5d04caed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|12006099003|6133799003|261009223027099003|3023799007|22082099003|18002099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: jOGfdKN75fixhyG8na2WHOTiQNrshUrEDnJByRhiSq0RNHAy0hhUXZxTKKFUdcbslhyYDPu+Ycsd6+iicKKlGly6L8K1M9fOuGXesosIklqGKUFS0/FdGES4xK4NOOsswVgPk7JR2l8kpJ25edYQxMCYFgF7tXiSEbm4DTH6A5NN6TfZMjBXdKKhbI+pOSjyLf1yZthPvXtfDtG9ME48v005knSIgxfMK3RoIecjw9yp+ke2PZWGzwjcM5wKK187y+YJKBctUyfx0t+8lbldliNUMwESAzC3li7at4FlxZwpU56Qkkcg3Md6ii4E+VAxPONTwSLyKGckq6TtdPRezRT/Q6S/ZwOSkZWFsp7Rqzgx++YagDAlRYZzhx4ILAbxOZT9vo2WX9PVKdFPm+VWibZ3wOxMz8hXduEZBHc31t8p4jYOQSznZ5sfvneHJ01mRlS0sjSerx7QmnOJ9TS7ZbIZ65OdGy82OkCkaDwzRA6IV7Z1eLKKo6nkMO5WhfbAZpNJKHkrF/ugDgPNQhXoIaJFdh0a7/H0bsYjKOpwDNDPuUs6RmtfkFmARQd/5xsKIbzBpHa223/8WFjTnGuZ07hv/UZxlvMgeAegvcGMTrSiZcg06oV+SDQzwT5oLR6n
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(12006099003)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0tBv1JhIKPJRoqZ1SftD+94CsZAaGcbdgqvL1RuBA1rvHfyjRvIPc6HJ04I1?=
 =?us-ascii?Q?+wI82oXnf9M8otprpFCBcTQunk49EnA2p0M52plMTMhH83DgFHzyt3ulW2/l?=
 =?us-ascii?Q?u7P0rrkukpJ/56HB3h74ZXPxGPSWV+pGWb0RLxkr+uOsv0OBGS6iM3dKgwA0?=
 =?us-ascii?Q?lUSvqf7KRlErrx2eQ2AKEX89GzBxr3kSg7aD6WO0FUS9R8CwXBYObFn1+p/Z?=
 =?us-ascii?Q?DP8lG4WQBriz0SyVyemEdLDldeQrhwbEWrmZTzGFJf6qPvOZxq1hmmcsKWVE?=
 =?us-ascii?Q?Y+VyaepJdIYMqdRR8w+oH+cGhD8LnA6Ah53FsGnvzwiiewYwLG1Cv9zALWtT?=
 =?us-ascii?Q?mxx747f3zno8CGJoxmmD9NwSNi5LJ5RgiZ3ZRw55r3NG9DyMUCw2DWqpmmOW?=
 =?us-ascii?Q?TWh7lG7rqXNLur/d/Ldv/QT0Pn+GZZZ85dUwfNtbUboBJkEovwAPVtzgZdyh?=
 =?us-ascii?Q?5Mo9ZvYfXcs2eZUsvUx/AJGCpnw94lg5GuBnS5d6SBJ5m7sMXw2wVFHifTnH?=
 =?us-ascii?Q?x67clSUCQItJxeTMGzhO7rmhds6weOTPe6JIYrMP6Lt3hQf9vbJ1Lmd0qxvW?=
 =?us-ascii?Q?Gpj1nnBsLxe37AV+QbzwvyqvmmXV2ktczf1VkaeGPUX+NNCxmET8K4od+z+k?=
 =?us-ascii?Q?FvhHX3cV4QhdNPC+6G8Y03blI4wf2krJpF0u2j74e2+vnEyoWzzryTUeNW50?=
 =?us-ascii?Q?MUH4wos+Q8yCU+KCrq/jIKP3JuabuMEagq5zjQmEeys49EvA4irh0qShNhz0?=
 =?us-ascii?Q?sohDhaGM781pDaIMmgg57ZK/HP8eUHrecoEM+ZbGsA6eVA48fzO3noxRvUWt?=
 =?us-ascii?Q?Ruf2K60SpDsR2+Hl6KXaOt309LHEBoYHv3lj4QUM7A6ZpVuc0Pu43CjI71Wf?=
 =?us-ascii?Q?+JNuQwHABA4hBMO3MABzXSfciJXYQiO4JKlI6WluZEi4lBY8PrY9t89SHbqR?=
 =?us-ascii?Q?oqmGGeVEo6x7ga/Kngj32wqiKagSqZ6E0NjtZ0U+7UAENNb6TIQzZzYzhzFA?=
 =?us-ascii?Q?EcB5DXO2FCVCJvSkdvCng5ckUZVtD41wPVKMC3PuD8penSp6HgqvDs+zytSL?=
 =?us-ascii?Q?QM77xZptlpZkyUJDqZrUZafmrtnJTI1qnSCcGu1pExPCNUXUCegKQnd0pP0Y?=
 =?us-ascii?Q?uFEzoM3Z9Yjzo+hYp32nwLOBL7OMjEq/4otK5D8t3np/OAfhaRffadIhcHVA?=
 =?us-ascii?Q?kaOPE2S7Xx74F6KtYF2TAJSut+lpq8WPpAVloKJ9Z8PPOCLBHk29my2ucVjt?=
 =?us-ascii?Q?gZTgnmIDGHo+caRsRC56KVlRRq7ZMUyMfwfxiVkpzkpzHmTytma6CkDkMXbq?=
 =?us-ascii?Q?HdFmkiT/rjDhAGBMyiv8JPXg8jTqpk81g3B6djJJCqbhzQjlw1c5ZY8+GVJV?=
 =?us-ascii?Q?N2coXPS2L6B97JWX4PtdGHwaoOgSbC7rTEFhV0eM+tT/XAjR0m8gXbmu2lcK?=
 =?us-ascii?Q?O40P/XIzkn40fE7LvZx00CP0/GOD8JmdN4F/Alc187//nISL1+h728ebznT6?=
 =?us-ascii?Q?rrq8pTuDmGYeTupgTB2bM9mUVVOxRMugAW1YawNbU8+e41K3drwZK7WSrBDm?=
 =?us-ascii?Q?nCNwkGMFhAusV0gwjSElyIi6rlB6B21hPHKhNsL7MJn447keHnPIEnbaS/2r?=
 =?us-ascii?Q?ugVoganpoIa3PkHfMNcXJMrjpWZUNFEnsuSXq/LKEIlpGmFxGfTnMJHJt2bC?=
 =?us-ascii?Q?7Y3JV6jKXQiVgX5nIelKC7mK+TYpn+HQQo+99hDFNayPxq8Za/9rJ1tqToxr?=
 =?us-ascii?Q?IewxkI4g4g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e67887a-8d11-42ed-df6f-08df5d04caed
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:45:27.7045
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hprVp7dlzhPF8PzfB4lgr14Iu9FdL8egxL+x4catC8jWo5dEXStTq8jOUfHPPVXOIwDpqZcg11Cd76XWa1RujaFNz34KLFO14oGAr7F/D0s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2018
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 12:45:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253293
Content-Type: text/plain; charset="utf-8"

Release information: [1]

2026-09-11 Userspace RCU 0.14.3
	* call-rcu worker: set CPU affinity on first non-empty dequeue
	* Fix: leaky wfcq tests
	* Fix: test_build.c: Test output mismatch
	* Fix: workqueue leaks mutexes on FreeBSD
	* Fix: call-rcu leaks mutexes on FreeBSD
	* call_rcu: pin per-CPU worker at thread startup
	* urcu-pointer: Add rcu_dereference_sym2() taking the pointer address
	* urcu-pointer: Fix missing memory ordering in rcu_dereference_sym()

[1] https://github.com/urcu/userspace-rcu/blob/v0.14.3/ChangeLog

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../liburcu/{liburcu_0.14.2.bb =3D> liburcu_0.14.3.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/liburcu/{liburcu_0.14.2.bb =3D> liburcu_0.14.3=
.bb} (91%)

diff --git a/meta/recipes-support/liburcu/liburcu_0.14.2.bb b/meta/recipes-=
support/liburcu/liburcu_0.14.3.bb
similarity index 91%
rename from meta/recipes-support/liburcu/liburcu_0.14.2.bb
rename to meta/recipes-support/liburcu/liburcu_0.14.3.bb
index 12916dd0c3..b35ab5f3f5 100644
--- a/meta/recipes-support/liburcu/liburcu_0.14.2.bb
+++ b/meta/recipes-support/liburcu/liburcu_0.14.3.bb
@@ -12,7 +12,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3De548d28737289d=
75a8f1e01ba2fd7825 \
=20
 SRC_URI =3D "http://lttng.org/files/urcu/userspace-rcu-${PV}.tar.bz2"
=20
-SRC_URI[sha256sum] =3D "1337c49658367ca6df3c09a7c02303f752e2d964aa98518f45=
93f7781ad7aac2"
+SRC_URI[sha256sum] =3D "bdcbf18ed37911f489851aa80e98b8d5bc565b329ee2fb66c1=
1ee7a019f43aa0"
=20
 S =3D "${WORKDIR}/userspace-rcu-${PV}"
 inherit autotools multilib_header
