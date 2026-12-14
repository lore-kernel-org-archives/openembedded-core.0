Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.15])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74269.1797252660350271667
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:00 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=spwB3coy;
 spf=pass (domain: est.tech, ip: 52.101.65.15, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jErzvCLh1uDzUIgWY4XTnOdkybEN9TZknNLNh5Z3QfMyYR01PpoMoh/OnAZ9cAlUv6FFMkJrjsBZ+T52szIAdkZuVgqBumYCVLySG1Q48BgRf7239w8jBzk/iE/03niUzNU+PouFLq/uINPy19zzcQCZVG1o/tA3enGR30KK1bA67ludwuNMVdV6DfFSHNovDWcQo/d9akKWG36gY0NEiwdhobMrd358x2DLlM8GtPUIaItJ32vrfdNcTTodEv/ul0XPRshp1itpn0N8obKAryIBEHL5pjbhfd1NYo66A8qwyC57UFX252BnFi56EnnBp6+TfJ18teqZ43NWqOd5HA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VdlsV+bPzloXF0Z1HzZE1E8TbOyzlJgfw9CEecAmFeY=;
 b=NCXpa+2OoTYGFeyoRM57DNWCrw+GMzMkjcAhfvoyIlh6UKwxoRjGuRKiKsOufp2AtIJIflY/KVmmnTOvZ1idWfTyHAZWYVfkD46Y1eg2P+qu4ZrjVebvSh9TRArmqV0dhtGqPBesC/102GhCbrIPtDEJ7+8xT/Bk4CQqhHUCQgU4q6FAegdFWsd3qysSwmj33375tkUwitqsU5o/9XqaJmrIVyil0/OJ7kFwh7nVoCYpk9iyw48YsmCWZX3O3i5Q2R04LDmuHJGtLdX4nuo9ryqKCbGOFg3HJj9agxR8eZwCzBnC4Jynty0f38lTPAUUcmn0AAVcMGQN5aQ8+RCavQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VdlsV+bPzloXF0Z1HzZE1E8TbOyzlJgfw9CEecAmFeY=;
 b=spwB3coyZi92HzfrgCcFIcEMs1+MyAVSvpFhtPuYQQhd3NocinWP8MUR+3OOsI9X8ac7QLtohPbh/0/xDYFlt42FGVjOiLEuLJqzZ6ZODPWhkf09M3Bp5SZudfgjp4ND9XzDwyAPhhAL8a77A8Rggf577pM+zUceM2ZnxNuTFIQMRjNQ6zzcxy8+WAGt85p47bG1OdYoWO+WN71GNBLyRd/hgXSGHDyJx5+2+4lPhHCycXMc477GFvvdzrKZy3c0aZ/We22pMEcLUj5cqNWS+Od9xBVWDSGF8ZK8Rl0pmSzkeHYjL2pn/rIYYQ1zac44QUIISs1kfQUlShfpIZHROw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB4P189MB2216.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:57 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:57 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 18/29] util-linux: drop ptest.patch
Date: Mon, 14 Dec 2026 13:49:08 +0100
Message-ID: <20261214124919.96271-19-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0248.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::19) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB4P189MB2216:EE_
X-MS-PublicTrafficType: Email
client-request-id: 96dbc783-9628-4d91-83cf-de86d85d6027
request-id: 50dea005-ab22-4b54-5cf8-08df59e0c53b
X-MS-Office365-Filtering-Correlation-Id: 50dea005-ab22-4b54-5cf8-08df59e0c53b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261022115727099003|261022075727099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: 10J0ac4E/2jQm2x7Se1Ksob8U0hDtMMcXzDxXgJcnR/trpRL1WmP/r06ndLb78juqUju/Ljs6j26Y4srHt3r1lrB8rhx82PN7UIB2Xs7U5/zFjlbIxPd2g7A6T+iUHALeqTVdzPEe48wvtr/Xd6RGphO22sQaenoNO4+XMOOerxc/1BZNY+eib5dYGKt6eRuoQLBDAjXi4xMM8lEXnsDRTs8IpCHgf3DL+qCzTzNmgSYhi2hFAg7N9G1CFwvGPHo6fHn3vRneJEeWXH8G36qgFZns7zBxdVbcbkMUAZAx6TUP8iAgBI9k1AJzCx1kyukv8DkaCatYMgx4mVAg7sXBHOnhZBW9XWFXEsgxHhRcHwib4j4P1dff5klLu9lmddtfOjTGmt3QcaUNX3hFhTHNxRlovjbeMBoxURCyDUhOVgxwh5vYRrZucsQ9dcZ8w5FVQa0ERZoCE5CTkjj2QwPiDfnfiRjQKJ1tRJl2AOX2BaBsQcBElxh7evJPKUFTiwIM3iwdkk7b7ForD09CcBEcygfm9VbvxZD8e1BVsOXL+xx3U0p/4cQYu8mC+z7d+MktzYIyPiofhNRUx77MzlYb+ToCJvZEfpR4l/Hxw7xopakSBgdCbwfRrm4X3ngtjE3
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022075727099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GhVAngzzJ7W+lDtG3O9d8uEa2AB8VPT0YLIzcLuiVu8uwmmkeSBv4PYlcVJA?=
 =?us-ascii?Q?OqN2FH6xl/PvsbdV0MdB2rsHrx++AxEFKK+2VF8vNH3OonKuxtuPta2OY4Km?=
 =?us-ascii?Q?5QexIJyxZ3bOtZo2AABx4TnQgHvRNkmG2ZfYt9P7Fbi5tOrMDtDWvV/PT9y3?=
 =?us-ascii?Q?bTS12oU9r39ACMTQ4D3mc7qYKXTCydC9QkixjZz5BNKC4CLtC9fQkKZaosLK?=
 =?us-ascii?Q?k5kI17xbGC5IGCWcZsq/Sa+s+pMSsicDWf3XAoJ/PFJZ2Nt4e934jtPluWkC?=
 =?us-ascii?Q?iQt81VJ1coWdh3MGfwEjiTo/WMjgCrJQBiJnO7iv1xDZImk2jYntoiuwGY5s?=
 =?us-ascii?Q?nP4t4vKuobLZCZyMcwy74/FbE4EBCe8lWuxzSclvek4luonpByPY/HZLbcp2?=
 =?us-ascii?Q?WfnOBqH0b6myNJ5TVqy8ChUTqVW7NExRxNIpxff95+INbdJXnUQVHjawya5l?=
 =?us-ascii?Q?Tdap7rdu0yHkv/4DXgTlqE0RygXJBowUHL1ZFasrU09sP7M+pOpLBjHl8AIm?=
 =?us-ascii?Q?MEU4HfWr1NbsooxLj2lWQ9E8orkvX/9gAybJGujeurAa1xtfSGo2qiGr46+h?=
 =?us-ascii?Q?VKsrEWvOacZfAQjJHdZDQEc6EGdQPZdmnisIAuys2wwhn1Sz9ztqdT301/05?=
 =?us-ascii?Q?WxpO6wyJeDSZ+xILuIw9NHP58q928qXNiRyJQLaMfcPKE/SEN3A1Egy9DDuK?=
 =?us-ascii?Q?npqDvTbl2hlHpNmYffS6rslzeg59+rbCa50v6k0EjmD8zEbki1bHhgpcPUUz?=
 =?us-ascii?Q?H//x9VidUvaO095nfib6JmDwF1rIOQ5wl5K3bQAHEVK21JinsTWl/wW/Zasu?=
 =?us-ascii?Q?Y1PPd8ut3Wf0bWiJWWO5c9jtQZMuab/VCzKi1/eNrTICM4aJZngvZPepHBMq?=
 =?us-ascii?Q?3ooejqsduzvXQL43TcUKxXav8K7j4kocLjg4RMJNSgOnqKxEXzfz/NlXWEHQ?=
 =?us-ascii?Q?DOKj8sKzlALCyoggl0u6zHeFPAdYGv6yabE7P0KpBeAUhL4sjg/vzHHcI8e/?=
 =?us-ascii?Q?b59+jM6VorUX+atDdrW8hE9+DmFAPZ/DE65yRFESrpEfl/pbJ1DEvKLsSumz?=
 =?us-ascii?Q?BV3a8ZuJd5cwfhCaiA9jPeUmbVgxeI0Fwjl7MKh2AuF13zLEBjleZl6GcAk9?=
 =?us-ascii?Q?PxAsNkVhMnPg8bbMXneXXkDXWV5kkdhDJudTNEabFuUVLuJn0bWBnLAlind/?=
 =?us-ascii?Q?V6YjqyfSVPtOAlH6DuzfoQGjIEf/Odf+RcVBzDH/jrkHlm4vvtVQw5sRw5+Q?=
 =?us-ascii?Q?1wnB5j9MU81XnOxU1XD5Mjy5S65QQnGepQugxO9DEoYqOzfsmfo9d0zpXPia?=
 =?us-ascii?Q?NeprSUEvJq4Nwa8zAV2cRJNA4tuLTQOxYQWmEKr9sba0TSGyQhGk2c1iE7Mu?=
 =?us-ascii?Q?eMwNvXZmUrwGUbuPJJcpiVlYHFTjqFdEyNTVLBpPYI/vKIExwsnWjVtuSbUW?=
 =?us-ascii?Q?uNqqWd6icC7D9c5fFfAY1wgCNBXAqPLC3a2BlX6aj0PiLl3CyN+0ymPMQOjW?=
 =?us-ascii?Q?OxRNP2P5XsnXzE16ZK6hVaVr7/EXpJb0XqYDU6MBVT/kR9erXMBC8x24A2Yp?=
 =?us-ascii?Q?6sGqXPG1/5rDfAuwYae18aQ8IOYnFvPfD3L1lqVQ5j5/xYyLZTvQNFrzatT5?=
 =?us-ascii?Q?GBY9rkPiq+KUONGUHMCtSsfxoOAy3JFr+SXmNLK6pr6s36ChlA5fg+qqvipr?=
 =?us-ascii?Q?GYkrg187dUVn8Kj5jslWbTLLzURHc8s4XvWDRya1xl6MqUgulsyKFDxx0nIM?=
 =?us-ascii?Q?Mm3Fltiwpg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 50dea005-ab22-4b54-5cf8-08df59e0c53b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:02.8313
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uZsDQqpVa+740tE/V6JQ24H700n621AnoxbmxIR9yZIh1F3YePqHTCryIleEXjskGpQ+2QB8srvSutblr5+91SaxHUgIwixjVcQb0xHCB30=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4P189MB2216
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252781
Content-Type: text/plain; charset="utf-8"

The patch only set TESTS for the old buildtest-TESTS target.
Since [1] TESTS is unused.

Verified on core-image-ptest-util-linux.

[1] https://git.openembedded.org/openembedded-core/commit/?id=3D5f732fcd3d3=
2807b606b4959f3b62510d816d3e1

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-core/util-linux/util-linux.inc   |  1 -
 .../util-linux/util-linux/ptest.patch         | 23 -------------------
 2 files changed, 24 deletions(-)
 delete mode 100644 meta/recipes-core/util-linux/util-linux/ptest.patch

diff --git a/meta/recipes-core/util-linux/util-linux.inc b/meta/recipes-cor=
e/util-linux/util-linux.inc
index 56dccd53a6d..102abd76be4 100644
--- a/meta/recipes-core/util-linux/util-linux.inc
+++ b/meta/recipes-core/util-linux/util-linux.inc
@@ -12,7 +12,6 @@ SRC_URI =3D "${KERNELORG_MIRROR}/linux/utils/util-linux/v=
${MAJOR_VERSION}/util-lin
            file://configure-sbindir.patch \
            file://runuser.pamd \
            file://runuser-l.pamd \
-           file://ptest.patch \
            file://run-ptest \
            file://0001-tests-script-Disable-size-option-test.patch \
            file://0006-tests-lsfd-accept-rw-mode-for-mmap-ed-packet-socket=
-.patch \
diff --git a/meta/recipes-core/util-linux/util-linux/ptest.patch b/meta/rec=
ipes-core/util-linux/util-linux/ptest.patch
deleted file mode 100644
index 84be621b4e0..00000000000
--- a/meta/recipes-core/util-linux/util-linux/ptest.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From 7f7f5fe328ef01f53b2abb3964731aac97c014c4 Mon Sep 17 00:00:00 2001
-From: Tudor Florea <tudor.florea@enea.com>
-Date: Thu, 3 Dec 2015 04:08:00 +0100
-Subject: [PATCH] Define TESTS variable
-
-Signed-off-by: Tudor Florea <tudor.florea@enea.com>
-Upstream-Status: Pending
----
- Makefile.am | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/Makefile.am b/Makefile.am
-index 02db406..e09d6df 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -67,6 +67,7 @@ sysusers_DATA =3D
- dist_bashcompletion_DATA =3D
- check_PROGRAMS =3D
- dist_check_SCRIPTS =3D
-+TESTS =3D $(check_PROGRAMS)
-=20
- BUILT_SOURCES =3D
-=20
