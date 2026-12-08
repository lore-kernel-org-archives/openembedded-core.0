Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.68])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10427.1796729205615418412
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=KXAy8z+D;
 spf=pass (domain: est.tech, ip: 52.101.69.68, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EaqvUCBrN4kvbtzXs56RaYQ26yxqZGaJc+uLjuN0rSIKQ2cRGwZaFmDf8bJevbERyhOFURIrbOzf74Tz2qNHRQeUPQXYeQqaUowGZimedT6M+XZYGh/9G+j/q5/zZ8EPgpr9TiXAMMei4wCYQWPO17IKjuvj2em+3lRzp1kvIXvBqlA0kXwFzm5GLHtEjYc29qxxGqntAIHKK2KL4o92YQSaQc49k13Uxt8BQhPE6bkYtywRScsCvViq1ouvkOR5jPkZGFfgS8IjYrQdUvN+O0ve+XZpyc8f8ZF4CtDsSZp/V3JEDpEJf/xCB30q5jvBQgRPhNz4XXYMyG9kUfYOrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h6SqL2reB7N6UJjB0ph4x0FMY/lPBtcySszcskvUH7Y=;
 b=Qq7s4K5SWISg2rqj9TIvV+owFmTESdCaDXoeeIqaqjHAfzo5j6sEqqJ5054y1R70CBud3kQXC1OHwsrPhLgqi8jjwOKZz2q+yQwHl077OITbo+Ffx+zxOkvyMjoMvLzVW6xoC2Nvq2uKJtNSLLlNLqBc3CDGzc3DWt9SLkU/r+Et6jUYWg+xWkPOLpNJlXCDdUchx3ET52A+fKdkL67z5xgAIDBXe1ApzQtjIfB0/UUP7dA1Qv84E8rmBYcfHmiiNxdQlMwZCDuYh2v+R1Xfy04wuUCmJinRAL/y9kPDrFJHf5pwpHuRfHgUyVW4wEr0U3H/VjwSJKMIh/OZUn9mSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h6SqL2reB7N6UJjB0ph4x0FMY/lPBtcySszcskvUH7Y=;
 b=KXAy8z+D/lPSrWQQLcUry7u1vag6iGMu1JY2n9GNKTiOv4owbR2JO1+ra0EfFxntXbBRQCqKkGGGjqCIsUQ+w1xVE/mAIFsW4hvwlbOCFAhf67eKEtR1KmqBOb6UaYqDOdGdwPaVd7ukUe321EY/chL3Vq5cJy2J9+uzbtXyNmPcBJC0clEku/zPMlBS4TkWteWImAKf/eIlV01+TIZlvxvjtFxtF735kazycSSxfU5NsXXZ6bCbkc+B2K4FgqN2JHmK8lpjUoPuJC8FwWbUGuScCjv84Ann4C4WmRI+lMd1XOFgXbRxYa/KhNvtjTcVYLYccslGBXvsW1dmIBpfjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P18901MB0688.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec
 2026 11:26:41 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:41 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 20/30] ccache: upgrade 4.14.3 -> 4.14.4
Date: Tue,  8 Dec 2026 12:25:50 +0100
Message-ID: <20261208112600.18869-21-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DB9PR06CA0027.eurprd06.prod.outlook.com
 (2603:10a6:10:1db::32) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P18901MB0688:EE_
X-MS-PublicTrafficType: Email
client-request-id: bce0706b-606c-4b0d-bed2-1bf7b2c254aa
request-id: a5cdcad5-fb0a-4df6-0fbc-08df551e2188
X-MS-Office365-Filtering-Correlation-Id: a5cdcad5-fb0a-4df6-0fbc-08df551e2188
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|5023799004|11063799006|6133799003|18002099003|22082099003|3023799007|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: TbObpuKF1AFoYFbcd3DQ23Ydy2A608VIw5vyQLkZVCJYSFy5OJ2lrv3LoGhhJbW//ZEaUnwXluOl+guBYhKjbJPR9XNhvNd1xrmXZMbLmlk5tjr7FeKCjYg7lQN8yEXd8DxVKxglVXZWltoXXyQQhO4hFRhEzWrYwlvqGdJuQOdMoF28th3XhH3eCeIvRhpSvPnauy90Z+Fa8kI2souVOq7Q3heSltMubJTigADN/9bFiqD5Ka0DgNsNVjW3H3iqAfzBWGD72FiEndf7TuNhCbRgGXv9CKAxfY1XqggduvbRR66p5yuzf0tlhmxWGNceydHMdTa6DYUQQ4810pHxy6o+U5MrZL7eCNMO/31gY4ntkIjGgk0H9bcBFTBscn1AoEyS/XpqU9XmPCFgaSWLVfOGWPaf/cbOXOWpwh0NOCWyBacD2AWkXlggQ1OG/phrNVksvObEQNlj5s8SMgXJhrZSyyuq+7BnM1EOZJMBUnFRXU6cv3BLgltq/SJHlaBrm2Qvc000KbPjhiCsG2AsEZe9k4uL9VCYcJlOaivkHTM10O6gqIruLQj9u2DCTVNSBdKiet/4cs8ug7KKIOwQbgTPaS7up5yUNSoqazNKzBIJCSL5ar07O3aevD7fgy1TG2t76CyGx6sgMzKZ+2ztFY9v4BxF20hBui2OVvBEisE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5bgpEJM9u/cJy5MzJXsH2BeLQZ3xT32WWFQK3h2s3IbdKdkNcipUO4Fuggel?=
 =?us-ascii?Q?3zu+BoIliX+H7KMq5ujVLMDBuAGfi8yR/42KoYzAGAJELu/AHX8/3Gd+45kF?=
 =?us-ascii?Q?HiVBnaQ4TNOQOuuDeWmWXmoj4bmeVntWb24ge3qVXxPBlbCToN1Gn7UB/dBC?=
 =?us-ascii?Q?9KKWIuk0yso4pupiPcQpxmddpG3rgB1AfA7i3TEBUZOPG7969BG6jNQf6OjH?=
 =?us-ascii?Q?x0JpiQiVkfnO/oKaPGNm+omwnEP4xEnc6xZCfcr9Wv85qSn59y4Fe1qprT2q?=
 =?us-ascii?Q?zPRAcuf2OA9Sd+VSAfQYcSno2GizkZnLBM7m4ggAqRguALDNPGtOWlgSIgmV?=
 =?us-ascii?Q?kQT12eJijb3ZoplsbllPeCYiR6QM3EANWPt9ubYVQVx2+s0liuxmKjikF0TB?=
 =?us-ascii?Q?wUALTkm2OSOnYsKKWjOcbkGydyM07WCnYE3WDl/3It6wHRFqqZbPT6Zq9X+E?=
 =?us-ascii?Q?5ZzVzFh9hg828IrWCR+dz+pIvoT0i6fpeX7Oph4K0kLZ2sEs0xp0aoL4nbzI?=
 =?us-ascii?Q?G18V6FIfBG8P7md+CV2XwuM/4IS45oWN2X8794op9noSOhe1M2cw4toy5IhF?=
 =?us-ascii?Q?XjBZei5aCzWJxWWQd83pg3CPWM0oj1RI4q8kQivlwI/x4YupuApe2feX9hIX?=
 =?us-ascii?Q?q0bS2e6YQqLQXvsugZ7FH9impF/DpyeIxOV0+5Lgu8yJvx5nNpkdWQQsbHAU?=
 =?us-ascii?Q?1UwVHmGhZbaANpJ5nzFsLpRiyPLaESPhxRBhqYKERXSpkJL+dcyk2diUtplB?=
 =?us-ascii?Q?+vdWEGeqQtym3PrvWW/K1aRHYRHgGJjgXCOsvA+Gny5y636pFbQdgso+T21Y?=
 =?us-ascii?Q?F5oPwLNhFjejyBQZm6aglbaTttoQw8eQ/uOR9ZrGYz8EUkLljdnvdafi0IuP?=
 =?us-ascii?Q?RoK1FzgpyFEOCR+ub+pG+lQR1cFTCnBVBKIzSrn/o/wG4ZjRAsGySBt/TlZJ?=
 =?us-ascii?Q?nbbDM2RGwKpe3nu+97eWuKO/cAc7rlqqJv8eatB+Tv+MgP441TQNZ7xF/OA6?=
 =?us-ascii?Q?/1Ob37n1P7i3oxdzF52SF7rIPPPpQ7po2ZH8zlc4/mpUr/R51M0h6SHNQ734?=
 =?us-ascii?Q?pjWUubEdWsDZrOXuEgTJs/lJzfVmjb//cbPBSrhau7rtUfTPZQO5VyDB/wbu?=
 =?us-ascii?Q?kITq+NEtYIDrgQxr0hnvg+DPOyA+DFJd5m3aChXW+XScIris2IXgVUjnZVO0?=
 =?us-ascii?Q?xtfGqxPUMWh6A7BpPteeuIOLnYNiNIxIFtwaFtr4tKCkCNtMdf8OYO60bPMr?=
 =?us-ascii?Q?yk3xMsggrKTva7jreC55OUDiyjrCdeOGAcA4AOLPCDjrZjGuIP4CmC9Mzpv2?=
 =?us-ascii?Q?/aqSWgPtW/EsO9xbQiPC8F/9M9gRY+hJqV3zpFQu2LdzYgna4XCfVEwjfBHb?=
 =?us-ascii?Q?Jif/8/QshSV87Z6UyQPQyaQSZcC9Gquj7ztHWvfcTqkooM1z/V7+GqI7acLj?=
 =?us-ascii?Q?MdGNv3OpSHYAh5H1KULj9+N+HaNZ7iLUzCBMqPnuth0BsiGc6QRMDU7AUuTu?=
 =?us-ascii?Q?VZBgwwvPdQpScremg6kPANRSZIQ1eZug3UTo8ikOXM0ObhMIIG7hcY0O27v5?=
 =?us-ascii?Q?wbHJzYhvcUdihdeda92itj2MvyUhGnFlBEwGMxldnFYIGQ52lUwA4+z6vjyX?=
 =?us-ascii?Q?c0u9p0VFgSGweQ+/DtBSGsHgfz7aZWMapwGFcxOnVwPYZqFkGNGT0Cc8wyUq?=
 =?us-ascii?Q?ej6/12wHrTQopvB88G6YCWTJo71HgfFy8s/uCKwx2AuJfGg0x8907MqehdBY?=
 =?us-ascii?Q?Nm4KAxPWNw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: a5cdcad5-fb0a-4df6-0fbc-08df551e2188
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:41.1561
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JUTqoFPjr0L/N7gqRSuGSzU1dg77oY/UJ96ACJvAmKxZxkAW50yeXt8sgbAbrEyo0HMy9alOQtbx4JiwHSm/6FwjCcnAAkhCpe3HEDF/vAM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P18901MB0688
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252279
Content-Type: text/plain; charset="utf-8"

=3D=3D Ccache 4.14.4
Release date: 2026-11-30
=3D=3D=3D Bug fixes and improvements

- Fixed tracking of headers included by indented MSVC include directives,
  preventing stale direct mode hits if such headers change. +
  [small]#_[contributed by Andreas Ringlstetter]_#

- Fixed false cache hits when a macro definition changes in the source or a
  header used to create an MSVC precompiled header with `/Yc`. +
  [small]#_[contributed by Dirk Reinbach]_#
- Made ccache fall back to MSVC for options that explicitly produce or cons=
ume
  C++20 modules. Ccache also tracks IFC files in the working directory for
  implicit imports. +
  [small]#_[contributed by Chris Burr]_#

- Made ccache fall back to the compiler for too hard MSVC option
  `/dynamicdeopt`. +
  [small]#_[contributed by Dirk Reinbach]_#

- Fixed a bug where compiling with `-v` could report the include search pat=
hs
  from an earlier compilation. This could cause CMake to detect the wrong
  implicit include directories. +
  [small]#_[contributed by Dmitry Sergeevich]_#

- Ccache now preserves hyperlinks in GCC diagnostics. +
  [small]#_[contributed by GitHub user Peter0x44 and Joel Rosdahl]_#

- Fixed preprocessing with `prefix_command_cpp` and multiple `-arch` option=
s. +
  [small]#_[contributed by Andreas Ringlstetter]_#

- Fixed compiler identification when ccache is used as a launcher and the
  compiler path is itself a symlink or hard link to ccache. +
  [small]#_[contributed by Andreas Winther and Joel Rosdahl]_#

- Fixed fallback to the compiler when `DEPENDENCIES_OUTPUT`,
  `SUNPRO_DEPENDENCIES` or the MSVC variables `CL` or `_CL_` are set. +
  [small]#_[contributed by Dirk Reinbach]_#

- Made ccache fall back to the compiler when converting an argument path
  fails. Invalid character sequences count as bad compiler arguments and
  other system errors during argument processing count as internal errors. =
+
  [small]#_[contributed by GitHub user steve_cooks and Joel Rosdahl]_#

- Fixed cache hits with `-o /dev/null` and `file_clone` or `hard_link` so t=
hey
  leave the null device intact. +
  [small]#_[contributed by Dirk Reinbach]_#

- Ccache now updates the timestamps of files it clones or copies from the c=
ache.
  On Windows, it now sets file timestamps with subsecond precision. Both ch=
anges
  help prevent unnecessary rebuilds. +
  [small]#_[contributed by Dirk Reinbach]_#

- Made ccache preserve successful compilations when serializing a result or
  storing a raw file fails. This covers cases such as concurrent MSVC
  compilations writing to the same `/sourceDependencies` output. +
  [small]#_[contributed by Dirk Reinbach and Joel Rosdahl]_#

- Fixed temporary file cleanup after failed local cache writes. +
  [small]#_[contributed by Joel Rosdahl]_#

- Made cache writes on Windows more reliable when antivirus or other softwa=
re
  briefly holds files open. Ccache replaces open files when Windows allows =
it
  and retries renames on access or sharing errors. +
  [small]#_[contributed by Dirk Reinbach]_#

- Fixed error messages for failed renames and copies on Windows and prevent=
ed
  a crash when Windows has no message for an error code. +
  [small]#_[contributed by Dirk Reinbach]_#

=3D=3D=3D Test improvements

- Fixed storage helper tests in working directories with long paths. +
  [small]#_[contributed by Joel Rosdahl]_#

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../ccache/{ccache_4.14.3.bb =3D> ccache_4.14.4.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/ccache/{ccache_4.14.3.bb =3D> ccache_4.14.4.b=
b} (93%)

diff --git a/meta/recipes-devtools/ccache/ccache_4.14.3.bb b/meta/recipes-d=
evtools/ccache/ccache_4.14.4.bb
similarity index 93%
rename from meta/recipes-devtools/ccache/ccache_4.14.3.bb
rename to meta/recipes-devtools/ccache/ccache_4.14.4.bb
index b05058b20cc..4aa27e7393f 100644
--- a/meta/recipes-devtools/ccache/ccache_4.14.3.bb
+++ b/meta/recipes-devtools/ccache/ccache_4.14.4.bb
@@ -16,7 +16,7 @@ DEPENDS =3D "zstd fmt xxhash"
=20
 SRC_URI =3D "${GITHUB_BASE_URI}/download/v${PV}/${BP}.tar.gz"
=20
-SRC_URI[sha256sum] =3D "d50587abd5b787a7ba48cb1d76f7a4f09036e0181e742fc738=
3a8b154d73f0ba"
+SRC_URI[sha256sum] =3D "8363eae5113ba3d11671fc71ef12f80bcd4c7fa68b5caf9a3a=
c184f8b9c03da1"
=20
 inherit cmake github-releases
=20
