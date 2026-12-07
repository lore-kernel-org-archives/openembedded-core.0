Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15993.1796649787418468227
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 05:23:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=QB17NjqK;
 spf=pass (domain: est.tech, ip: 52.101.66.47, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V0Ess7kR8H8mdmjndM24z1tFw52ZAKbTA9Pp4A2wFk9BLfFjIy9H76YW8pkIY98IpVd9IU7/9SkUFReEAnPSjJ5t5g62ZIzpcqKhWAjD6EZWjai75aM6eMkMbWg+bbtHeJ5u8qXVLsuLm89juc9XTR4ZqAyP3mO2S4PmDl8jGm0r3u5H9HOlvN4ri2bZEiCWHSmaxNDo0SKGU1iXvSi8dQO6sAQlQC+RevwFa3ExJDPKOZkk4zYx2oSK8aWg61Tm4UCAzexVOTlNmhLRhWs5rRZNOvbFrj1652DN6UUif9w7UrpLqdsZ5w6m3SqxM7BbsXd97/VHWw+Gwh1ogexDEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P5MrSOi857S33b7tF+5exX9fXI0LgS2TefYQEaZwEpI=;
 b=CiKZLsAgqACwOYoz1tkv4V0fCgNHrMVBfdqX4fxzIwDrOH6dQI2a/akLHsXWh7bKFX6WJGb9nxcO67OAYwYHLhd5VjvalY2CCWnE8elds972tOVfzJgC3wgz7CTbu6a465DDSGwpasQgntuxpWBXZr6M6h92tLmBGvjqhrH+Sen8g7zXa55RZJlFhtF5MPdQkAZ/50qEIVeLQFcluLgLn9VoxSYSu0wTLmJRKhnc1SmeHdqXFvWpRQJ1RVLX/Fgs1MuFbVs3KyAF/Ir0t/ycUS1kuw4S07jSg4RjaCHl8I4cRMl9WnwzbJeH7pc3tQ2wkiQ/rCMvK+rfYuAdzIq/eA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P5MrSOi857S33b7tF+5exX9fXI0LgS2TefYQEaZwEpI=;
 b=QB17NjqKKYGxlb7dknW3z4ZhYlOaL8qpJI7UEoKkd0fTlEVi1YYbnHDdwRYTYq9kTWhh+gaNQgoilbYedPsvs/W3UGg4HHpbgMjM1y7W1a6C53uvbr6p5k3Qmq2FimA40UtczhzSE1qlayGaR7GP8Twphb/rYGOIqEgLt0AyUw6opwYebUiYGErad7dOwBYHxvT4J6RU/COV9gGas8eowLiiTJJhR5Mxxw52r2f01kZpamzRjrl12Dlo0fIddVzoOQrNhIKFS3rQYIIDuNiUTn2C76++/FOGY7S6WvfY3DpdMS6jbYLLxKXBjh9jwpjviBNWmT6ox8imsLm26SQ0ZA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P18901MB0813.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec
 2026 13:23:03 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:23:03 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/8] Clean-up OE-specific patches
Date: Mon,  7 Dec 2026 14:22:53 +0100
Message-ID: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0303.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:391::14) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P18901MB0813:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4501dac1-4064-40a1-a104-a29daaf6a933
request-id: 3966ec6c-81d4-4fd4-469a-08df54653890
X-MS-Office365-Filtering-Correlation-Id: 3966ec6c-81d4-4fd4-469a-08df54653890
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Lx1e2pcUivf3bmHZB6soLP9UOuyxDsjwEMmfRE70g0+ggW/nWH4XZuuzhS/qOayhmT3YmgPrw6yMM8x4/M4rKprml6GjfljnC3cXynnv2jVJRQ1VNO7YdNc6QVKFulMiPyy0uK4XjtdQ7owe9sb3kf57+v0gO/qetENpJ6QaJrCkHYSA5WYzH9sOJPlhggCn812b9253wEGfd8ImEWAMdFTs78BKN3XXWP0p3XDdA5XYn15t5c+3a8DC/vJEtTBgaFt6nk3wm8o0y211avn+CmQTl4gE53FGCPOxR+PuiJor9Hxd+Z5VAKwM3QGIM9B68b3vv6MhAt5DgmjYpOA/yjqKQq/4e4RiXYO+kdy+mJHqOu+S9X2HCXbNBal6jsBOEgBBvhv3h3PYXSoep1K2+r9PBxuGqU9SAkvO5JbMhk+r13Pj9XThlmR5/HcxkcAtcB7ACGTvnZlTRGMBRcCjtlwkoiK1CXpPMFOmDVGXf/BPl1yFW4jSWyt3ETWreLzvYyIjo4nIK/dWag7cCJkOhFs9ajXkHXER0SZG0UGG8QeB61cRRARvyUy53Fqj906I0/jIl2BObFWLJCBMeAryoyQKSA36sclPVqkA2jvyOhGdga3AZncLgIFtcyIdWJvBk6JBXUZdxBp+jPvr5KphYg==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lTzk/opSy1M0ZKgaZlqLCDzbsPiPLRPBC+Ur8BsMXfxuVrJVCLQAQxpU/HNx?=
 =?us-ascii?Q?aNmiZewWYajWksfcKsqbVx+Ro0jEczq4O5mqj6oEf1lQoNUL7CL/p+c9/Wb8?=
 =?us-ascii?Q?KVsYbFzofuyeLDkgh8W2Q/WnjbWwDY+BTGoWblbgkXPggKRQfr8pMob3pWYH?=
 =?us-ascii?Q?MAY/VgnAimvdm/l0OY/cgbja3gASNY5JwjCZsNLJuhKJE8UhbJzSvjVR8njd?=
 =?us-ascii?Q?g7xU9FANu53J6/E8rzwVHsUR6m9ijmykNGKOs151Iypet6IiPaux4AjPd2ut?=
 =?us-ascii?Q?90Zkw12rt/tRHXnkNTCRLEgP2lHRjKIFpLJKrGeDtsTZ/hhfdKowsDNwaJtl?=
 =?us-ascii?Q?rvNAr4M8IeHGXFKbZ8vN801xtNfosLKTCZtumCfz2uHd2uoG8Up63IAzeWB+?=
 =?us-ascii?Q?VWX81KBcGnvDcl0Yg8IdaYgPlSeQW+HKh5mVzTR6/sfkYF5M4dcepyYXwixC?=
 =?us-ascii?Q?2mP8HKHUy1ozOP/ZW9i5lOuNxD7cduyhSchhQdf2lHdDn1ogIzciViusrOKR?=
 =?us-ascii?Q?JfbiPsh5Gnl8rL2azZkkjq+Mc5XwBq9IzCSOFbjtZX53B/WfMgJQqBPT8CKk?=
 =?us-ascii?Q?Gvki8r46yaNSqKck5ozVYkxGmsNHZ+ZT2dphJLR9XKZ/ozOUBNP29A5TY4Dw?=
 =?us-ascii?Q?ibXY6OYFl+sj3LTSVULtEeTV0pRUqoAfTLf3FgTHpQz0cGkS4lI/HAsdQ3GI?=
 =?us-ascii?Q?QaBqxSJ+zu7lJpErfUjdnOAXabwJJFGROCKMzFq7PedAxea4hapJIKMoqkB0?=
 =?us-ascii?Q?39KrWggDFKeH9vKFAycwrLrPqWTMVCiCH6z9qG/5rAcC+dxFLuSsGuciBZGG?=
 =?us-ascii?Q?DKodzRKdsQd0q+K1UzxZKdrOa6je2PsZFwk4gEu1a+2Y97Ssd4cbTnuMwWri?=
 =?us-ascii?Q?K82nuqoBtp35fMru9nfroBJ2Y1UEwfjy3hPtEUVf7ywxJfxysn/odcNUlKNY?=
 =?us-ascii?Q?DcgnpOx6Tf3doFKp2mQndfgXEyduZPf8cTmRILkMxbUTN271aKf6TCs2pjEx?=
 =?us-ascii?Q?I3R4I49VGpTEAIjJmSyBBriStBaGpBNy6MqyJeQ4ZLXvajrsPB2Ul9IVqqmr?=
 =?us-ascii?Q?Dl8sjpA6EaNng6Ys/Dui6PQnWkkjbEQjs0cSqqeyw0i+SQcmwh6fCZ68OEmi?=
 =?us-ascii?Q?qe23NLaxkoDU6c7bKGk9+NuegzWPyvdyTOZUNjgRu+bTtOnD0dvHgZeQoCTN?=
 =?us-ascii?Q?pY4NdlWvykx2+0NwmArlnt2+4UGJq/iOXfSDontnTWRfDoy4x+rK4zGe64ox?=
 =?us-ascii?Q?jkprAmyncfarVr4AcKGZd0zWHxph6D9BhuMOXD7/GLrZ4qaYLgXLwVorYjDj?=
 =?us-ascii?Q?6u3tIoVVDcAAMudj7Awf4Ov4whXJxn4J5rBvkmXvq+dyJWzt0lLvDS2TfYuP?=
 =?us-ascii?Q?NknMOj8IKLV7gb1ZOaM8canzshCjoSO7W/EsV5fHsQY/VKIEQIcs1DYSVujV?=
 =?us-ascii?Q?SeEfVcs0hLlevMW2jf9GSfxh1PcnCkhllaJnCzFH1nQgvPxmDfCL763Xzn9K?=
 =?us-ascii?Q?OeSexdxTgZKcyT8jK5lQjOy2GHFLI3OO++S32CvboMAkJRHZcY4bwpRUtlch?=
 =?us-ascii?Q?BtL2xXULsIXwVeSBbXKqF9SgXtFlagoqeX0m31wacggc6R8GXLRFlY9JnG3S?=
 =?us-ascii?Q?4ehoYEjFZTJ+A2SN2NshUtXqfa1IDSQL2d+IJF5gAzk370okQ4/M5fcuWqDu?=
 =?us-ascii?Q?uFQAzjYNKc0HHZ7jEymgUR6h+WB0WV0mlIVSKzEiMcyLgWQ7Oho9oeZliFVO?=
 =?us-ascii?Q?5lP2byLe1BgAX5qWWkSzpg/33GCIQeM=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 3966ec6c-81d4-4fd4-469a-08df54653890
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:23:02.9594
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tcEEjEnTulzKVpdeOvtITwQcrz8IIumi7eCm9MO/eSldjenJXh4MOYv5KMwamPUNQAUkvqrutFUthCEOgQ0UT1Ry3tFNk3tt0bwpbiz47Ow=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P18901MB0813
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 13:23:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252198
Content-Type: text/plain; charset="utf-8"

  Buildhistory comparison (qemux86-64, DISTRO_FEATURES +=3D ptest),
  master 752f65ac2a vs. this series:
 =20
  - libgpg-error: libgpg-error-ptest no longer ships the Makefile and
    drops its RDEPENDS on bash and make (PKGSIZE 310137 -> 275585, -11%).
    As result libgpg-error-dev no longer RRECOMMENDS make-dev and
    bash-dev.
  - diffutils: diffutils-ptest file list unchanged; PKGSIZE +688 bytes
    (354200 -> 354888) because tests/Makefile now includes the
    strip-trailing-cr test.
  - libexif, util-linux, gnutls, libx11, efivar, libtasn1: no package
    changes (FILELIST, RDEPENDS, RRECOMMENDS and PKGSIZE identical); only
    the removed patch from SRC_URI.

Jaipaul Cheernam (8):
  libexif: drop serial-tests patch
  util-linux: drop serial-tests patch
  diffutils: drop patch skipping strip-trailing-cr test
  libx11: drop disable_tests.patch
  gnutls: drop Add-ptest-support.patch
  libgpg-error: run ptests without make
  efivar: replace manpage patch with a make override
  libtasn1: drop obsolete help2man patch

 ...1-docs-do-not-build-efisecdb-manpage.patch | 26 ---------
 meta/recipes-bsp/efivar/efivar_39.bb          |  4 +-
 meta/recipes-core/util-linux/util-linux.inc   |  1 -
 .../util-linux/avoid_parallel_tests.patch     | 28 ---------
 .../util-linux/util-linux_2.42.4.bb           |  3 +-
 ...001-Skip-strip-trailing-cr-test-case.patch | 29 ----------
 .../diffutils/diffutils_3.12.bb               |  1 -
 .../xorg-lib/libx11/disable_tests.patch       | 32 -----------
 .../xorg-lib/libx11_1.8.14.bb                 |  2 -
 .../gnutls/gnutls/Add-ptest-support.patch     | 57 -------------------
 meta/recipes-support/gnutls/gnutls_3.8.14.bb  | 10 +++-
 .../libtasn1/dont-depend-on-help2man.patch    | 26 ---------
 .../recipes-support/gnutls/libtasn1_4.21.0.bb |  4 +-
 ...-serial-tests-config-needed-by-ptest.patch | 26 ---------
 .../recipes-support/libexif/libexif_0.6.26.bb |  3 +-
 .../libgpg-error/libgpg-error/run-ptest       | 34 ++++++++++-
 .../libgpg-error/libgpg-error_1.61.bb         | 13 ++---
 17 files changed, 53 insertions(+), 246 deletions(-)
 delete mode 100644 meta/recipes-bsp/efivar/efivar/0001-docs-do-not-build-e=
fisecdb-manpage.patch
 delete mode 100644 meta/recipes-core/util-linux/util-linux/avoid_parallel_=
tests.patch
 delete mode 100644 meta/recipes-extended/diffutils/diffutils/0001-Skip-str=
ip-trailing-cr-test-case.patch
 delete mode 100644 meta/recipes-graphics/xorg-lib/libx11/disable_tests.pat=
ch
 delete mode 100644 meta/recipes-support/gnutls/gnutls/Add-ptest-support.pa=
tch
 delete mode 100644 meta/recipes-support/gnutls/libtasn1/dont-depend-on-hel=
p2man.patch
 delete mode 100644 meta/recipes-support/libexif/libexif/0001-Add-serial-te=
sts-config-needed-by-ptest.patch

