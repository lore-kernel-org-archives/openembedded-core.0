Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.16])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10944.1796625143709426699
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:32:24 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=lnwxUgvH;
 spf=pass (domain: est.tech, ip: 52.101.70.16, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x4GW9pTUpeYAY9Mh4A4berxWGwecbM0FUyS0115xYtSGQmAeMn/A9unMY9vm58k+ShQdO7EnbBzrYGcDXygVLcepJzygEK9Lrj3hj/EnHQ5e6WqUNAyfILKjGT7Ak/lt2BttQa4QHvPHXd3F/rviFHVoH+rmdSOYfZTW9WzchA+1Dk67axv5AfhohNecUB0zrShOyTWkkWJG9SD+jdyNX+DKbo53P6e8yxWS9a9PIwVjLZsLT4QMXhu/U1RQZ6z32m5B1eRWYp1MtiBnAiA3rUd6tC0n+E5l2qdtHfJN4UBSepxcR6T3TSP+pPpIpNS8Ne1Bhoi6e0YCFtp5El7YSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dIZaC7IGxd6hTP/CkSXQ3oSko+ZoIjQx8ZH94oG78sg=;
 b=gEX91Vqu1RvWKNKngGW4XgF6O9iX2+xdqWpTK9iaNxipqrjoBCAP2xjfjtrdpq8PqiEiE4dnp61XeMt1Yd0Z0g7iSBfXo0hLMeF8iHQvCXahVVFDxay0bytf5cXO9/pC9WWekMydibr8QNPvaJcejTvT282Px0lW00OvRbSXXC73mnwVciRXASDokFH1CM9dqFwppb+fIQUKFyC///Ppi7rujipauF/pQzUp60ChTWtkfneOS0WoVh2lbW9Jpu7ByLcIi2J3ycQlDVrhTnCN8zxQaXUo5GplIVJKuACq9Vtdve3r3HXwchHq8y2EYItl+1hoFsgkD1ayoXWb/zDdyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dIZaC7IGxd6hTP/CkSXQ3oSko+ZoIjQx8ZH94oG78sg=;
 b=lnwxUgvHRmLslMak77kn6PXZlUxHM6uc2OqI+DEZ9eGmJiKzoMHXORHi7hUk46YUts60aw60MST+dKbAavAeQ3LzqN59ackl+AnMExn175drcoND+XH3YHHUSoCBdsB0VGLqiNILmW8nkbrLE6jjemm5yxEIHMk5uW/WfjMbUmvsa9S2O/9o4iF8AqdsRv92C1kaaogEN8luQ/M+me3ZfW/cyBJDnbDVelZK7foN8AuOBhBSP7TDuG4cAGTExS7KAx+IVsXfel1naXM7fgd5RzGlTEUI6bP5LK2kG75LfuJ3jqtb/vlxf+fgexA9CNhsDOUlEVEkUxPzN47PrZWLfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB9P189MB3527.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 06:32:19 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:32:19 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/9] libslirp: upgrade 4.9.7 -> 4.9.8
Date: Mon,  7 Dec 2026 07:32:06 +0100
Message-ID: <20261207063214.5535-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
References: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU7P194CA0014.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:10:553::31) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB9P189MB3527:EE_
X-MS-PublicTrafficType: Email
client-request-id: f7bcac98-6264-4638-8fca-4c9dc27bf646
request-id: 26dc5a56-b761-4cfb-836e-08df542bd7dc
X-MS-Office365-Filtering-Correlation-Id: 26dc5a56-b761-4cfb-836e-08df542bd7dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: TdgVS4PglXkbh1S5mqWLP/oeQRNASRJ+D6T1YzhlH0fGEL3pyBkm3YUvc7XkNWNNf9B7gb9W/Nowa4BO1G81hX4LArOwGUbIJKbd68RlyVVM+tbPJ6wovSikVA1Ef0S2YsVe1m3f31iJYFElkznOjsn12rjXSFpA/Ei2FdM1PMdn8FohlF9412pQQ4EWVzwOCZejrGcG83G+YfrRVw3jLyz+VhP8XeNqsCeSZdUal7UNQLGaqxj9kEj/ihpcyutdMg8EwjWjCRNg+I3xCCjvK7h14KkCXPiszG5sHP/1rozdlmrRhVKZLzkuR93RhOSuBe5DArq6F2VcFQXhQr1uewAqdlpt844px4VwjzAMYQwyvKnzqI1aZFGLN6IdKOM/D20PFS/5rJMhCuoci0GQAMm228upB4DI70jrFdDegv7y5PKlZpxaQhmMS8LxUqAzsLuHU5V3uJU8xGseskDBRbfK9425UAJyJynBTj8DZiVrPUt3UkfMpn0rZ+SiYgsOA9hoJOMXlSYi/203bmqAZa44mM3BEFGRg2VCUcsc0ac+3uVAjoehKNNwlwJ27lir4xTtZxXTmDbTQF10VcFNWyZTMe+HzYWghZ1gJbEDFta2KG/1rM2T3mdIg8GKM12p
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?z51mqkc8M4Bz0ekf4+QwrW/m4bxkgqYdNN9QJ6dqpDnhbIFi2PZQ8iOmoNPM?=
 =?us-ascii?Q?JVqIlZGR8crQQSh+vzyAyMugTlCNtwIbG3bcgMiVeMe/pVrcxwEs4+HVz9RJ?=
 =?us-ascii?Q?KwzXwkVxzL/Ij9LBXGFo2qhwCuH6GeG27xpSdgi0+0dMJdnfJVWHcaOLR0p9?=
 =?us-ascii?Q?NrcU46yo7P/3J6KyR7Tvc8jJDDkAqehYeZqre3gZYK/TJXeolkW/HRoYyDPc?=
 =?us-ascii?Q?nUA/68QUDyNUzhfLiW6xaNAB/Jsmuh4tbUbFAfhkyHuI48eo/bDfxif4OX1l?=
 =?us-ascii?Q?vpMj1pkeoUEkGTXupgoo1R68OpzSSdlhAenyGsMzZbQJIE/g9/FgCvAC2NtQ?=
 =?us-ascii?Q?pbtWlCccncL7OrrvLHz3cOv8X0HtnPa+5MJ1JEqYZ++pva9MAGFCkmMpE97X?=
 =?us-ascii?Q?xq/BUk0wiuuyJ/ZxtwfeipBBBK9epAHIo8rFoZQhdpBPGv8zgx/xFNDMpB9N?=
 =?us-ascii?Q?BbZTHXRKT4I0G2R5tYty73bqdWCDaQPXgKAYNkok5rsV4WsQMBpcSCAItdoz?=
 =?us-ascii?Q?SkVgmZo61si/ujGvk9CyqZay/V2jXjlun19w7bDYHeG+jts5tdm6CqaYrwrw?=
 =?us-ascii?Q?kWwPHvOaWe+H+PBU5TxRxj3m1m0O3v78i1XE8Lr4ROqnx9unfejJntLQp6QF?=
 =?us-ascii?Q?7J6cAcKSsH7t7xTlbCma/CFHKgpX2UBO9wJmYUhnPMzLDg5RYN7aAzzk+1zp?=
 =?us-ascii?Q?Ou2o83ggi/QLdVSML6jz5VM96BptMIuw5eRX4I1whhmRfyDqIjZDnydD/Pxf?=
 =?us-ascii?Q?vmcVTXs0wIw9rIXn2d9yRC6cIrZAAcCmQ8KDeCuSVVYLb2iN1qjXENGhQw7b?=
 =?us-ascii?Q?+gTHIbaPm/PAPTCYIYQHPxguHXpgq7Nc7n2tU5qnrCLDzXZX0yubkpFstcoC?=
 =?us-ascii?Q?zzjLz/u4TkhZG0pJEazUyAqzeMatu8DiVTukty+WJlk2qn700oNwtLo+Z3NL?=
 =?us-ascii?Q?dR3ovWkhxNLRQddJ0+sXtG6IVyWQC+ByZ/W3i9pgDAMEchrllvXIMh5dlin1?=
 =?us-ascii?Q?Hpj+iX6hBtilhYCfcs08XY9B+TVPXYiMRNdUHpGjIoqXffCc1eUdc/v5KHP8?=
 =?us-ascii?Q?59Gha/THONyBrGIwfizZk9oyBsA6lwiS8jnL8LE1PijFhsy3JfLJMi8BtuLD?=
 =?us-ascii?Q?5iYU5tYWSpLkwnwWKH+DcZ6X0A52wk1eIDVLtr29P2A+rgSJhxjabDL52os5?=
 =?us-ascii?Q?c3W74aIWZKpezRGQfoKTA7Sg4Itl7h0wq/DM9Lbfo1l33r58MIF1aqzWmK7p?=
 =?us-ascii?Q?WzkaUYrjewzg3qffc4C0g7yfWdKtXvKKdZlD70Po2YM+05JIGdi8y84rtgdc?=
 =?us-ascii?Q?p4v31PSLhvwdZ0fjG++0b6rlL/r/aLJnQjXFumgS1Z3tWqezolh1gIh7e9Tk?=
 =?us-ascii?Q?3Y2ekGcgaAa5zyrhKJhOi5Fy87gKnp/osT0jlBgkEuf0JKhIGk0x0gpmLEq0?=
 =?us-ascii?Q?zkjdpS/xtrYc4p03YI1zSJ9OZhXdk+BfIYsaMSIKUYb3Tr3pXFS/+HLSw7Lp?=
 =?us-ascii?Q?0geM0IsLMehE30gShemspnfcreaf653BERkfbvwAM/UB/F3g9IpwX7v2mzkc?=
 =?us-ascii?Q?2RIsWhZUxfLR+RsWgbh6fJvyOCGOKYXcA7NDcF2FkGVi91RGmTfNKXP6wh8k?=
 =?us-ascii?Q?caqGps4zO8gCXj2cCD6a/Kwht/HVGH2ni9thvPz6CpCGaD7g5X0n2Xa0USEq?=
 =?us-ascii?Q?SmkiEAhshD0uAdyYbxVadh7mi7FWb6RVdjnG0xyfnxiW4Mu3QqOBXyGLWdft?=
 =?us-ascii?Q?vVUFu79k/g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 26dc5a56-b761-4cfb-836e-08df542bd7dc
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:32:19.3092
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: flGe/sXzxWJ1AH9spjl7e06nAorWNmwNKhLjisWGSTCpZD2kf5F3ilDGH7p6wd4p3NTxtLeLk0xJwl7bJ67I06x1CkMEkOPaoOzyZ96GqMU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB3527
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:32:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252166
Content-Type: text/plain; charset="utf-8"

  - Always enable keep alive probing for half-closed connections #110 #86

  - Fix freeing buffers on slirp_remove_hostfwd/slirp_remove_hostxfwd.
  - tcp_connect: Fix closing the listening socket #108

CompareLog: https://gitlab.freedesktop.org/slirp/libslirp/compare/v4.9.7...=
v4.9.8

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../slirp/{libslirp_4.9.7.bb =3D> libslirp_4.9.8.bb}            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-connectivity/slirp/{libslirp_4.9.7.bb =3D> libslirp_4.=
9.8.bb} (86%)

diff --git a/meta/recipes-connectivity/slirp/libslirp_4.9.7.bb b/meta/recip=
es-connectivity/slirp/libslirp_4.9.8.bb
similarity index 86%
rename from meta/recipes-connectivity/slirp/libslirp_4.9.7.bb
rename to meta/recipes-connectivity/slirp/libslirp_4.9.8.bb
index 11e6679dea..e0db931664 100644
--- a/meta/recipes-connectivity/slirp/libslirp_4.9.7.bb
+++ b/meta/recipes-connectivity/slirp/libslirp_4.9.8.bb
@@ -5,8 +5,8 @@ LICENSE =3D "BSD-3-Clause AND MIT"
 LIC_FILES_CHKSUM =3D "file://COPYRIGHT;md5=3Df95a9bf4a7e411164fe843697ccda=
59e \
                     file://LICENSE;md5=3Dcfea6044642fd63b90ce9d79f5db64d9"
=20
-SRC_URI =3D "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=3Dht=
tps;branch=3Dstable-4.9;tag=3Dv${PV}"
-SRCREV =3D "ce12dcddf710a71dc0de6450ec95edbadf8e9f66"
+SRC_URI =3D "git://gitlab.freedesktop.org/slirp/libslirp.git;protocol=3Dht=
tps;branch=3Dmaster;tag=3Dv${PV}"
+SRCREV =3D "73e7e5f592966de8cda3479869328c3dd7a13ef8"
 UPSTREAM_CHECK_GITTAGREGEX =3D "v(?P<pver>\d+(\.\d+)+)"
=20
 DEPENDS =3D "glib-2.0"
