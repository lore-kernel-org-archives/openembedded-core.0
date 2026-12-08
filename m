Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10419.1796729193150160261
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=hdwtWvY+;
 spf=pass (domain: est.tech, ip: 40.107.162.42, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YxHbHD57zeO9Lngfema2CbVaOrIoWOJs8oYwA0fxI5KsAlFkzvTPg1PU1PHwPaO1KH/zH6yVus/zWjTR94qeW5x6QpZimItp1TSv51fYzzWcgxImc8i12D9Li2L7YHcjTwUoidevgAxiHNBD998zs1KkJevNExgI7ysB9sjm4x3k65gL0e+FaMDlhOWvbtr7gYPkMD4siyCxOqf/oEcFTrKGAQggWUrA7myH1NtgGdpQyoBH8MmT7ihme6g4dxFgxwgPdXO3/ajg4vNu3NemmWvSPnr7bU0nJ121phjDQ0Z/qUK5K1gszEAjlDF/cdmfSR/RNi/nddWxcR7Bp1S18A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nYkR4g9jK65zIOU53WylKvMnYTU8LkBUVGSp5OQSSls=;
 b=RNcdXx5/s+h75UUIjqIRrSSmdMeGYE97akA9YQE8NC5x5jl+RKSBTiVEarYG9kN+8/bA5V06GJHvtw6XYeG1H3UdO534nZLBD2hpvWOaXB6YsZb0XTf2t0eu1JlPPy/AFvK/yi4lOJ4OLR4EDzlmvaZDa4+NYntZaswFwzqPSNGcDwNqShkfy/wZBGblv4GhYQ8akugZBvKlJ8OAmN5aJitp03WTwt+tR04bivpdnjTcRAuWRudfhoxlxwH8uPE/Hj44j4eGwcy9MpLyHxdqBkWig2nZsCyzgpdniUhWnT2N56nJrgStWRVHqbfuAw88bXqPxPoxvgt/5DaOhHBf/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nYkR4g9jK65zIOU53WylKvMnYTU8LkBUVGSp5OQSSls=;
 b=hdwtWvY+mn8R3mlOR1EDYLnEjCjNwNYYRT1Yb+fAPsHI/bJybZ2w6Xlbfy421BAae+pYW8m6rmOL1aiwefhqm6Myx9Deh0ypHYBOQL+MgfprOWow17hB31aMWK22NF/5Ae5eJ1NLx/D3Gh5kPP4exzoh9YgRXj3hrWnCuUPB8+AGQIFeikvUgjI7EsmHoxiWNQMZJg2b5p2qmAsJDTvHle46ueNSZwgistPsKzJv3tzEIZIfoxEd6xrCkZGMAy5QdG86laRUfklcUx3EvP77gVs6+nkCjV+WdFAKsS35d7Lw8OcBja3cHNTX4hPHAtrVc6VrWfqQBg3fafGiaIW0sA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB9P189MB2027.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:25 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:25 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 11/30] fontconfig: upgrade 2.18.3 -> 2.18.4
Date: Tue,  8 Dec 2026 12:25:41 +0100
Message-ID: <20261208112600.18869-12-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP195CA0020.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::25) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB9P189MB2027:EE_
X-MS-PublicTrafficType: Email
client-request-id: f8f5986e-e3f9-4685-a500-761975f0dd4d
request-id: 1c90b460-6df5-4b6b-8c08-08df551e1855
X-MS-Office365-Filtering-Correlation-Id: 1c90b460-6df5-4b6b-8c08-08df551e1855
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261022105027099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003|12006099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: uvANOxDUouMZ9A/AMtEmoRUNNw5zAfmdWpWZEyOZIgjOqLOglqhdIwzolskbSdm5Ko4Gj1UyaRfoPGSr4LTMUwu4Bijy/W/CsVF/eqFqZLHvGWdbNZKMsEJWTx9ZSpQ567hNRHKvAO3QfAWQqP/L0Pm2unIjUGMQ5CidDgRHhqX5hoh08kWNWIpU1MAVvsIhycNnfm1NvFfZKQk8CADgnbzocZhTOvs1x44BKg2wk/354qLZCp9QNmEUzbO+WpR1BvHwVVeX6s26EWrpXHQXARQRZPJeA4/a6nK3uX8FWOgT+RVJKayNGy2TxqtxQJqBjRVW0VBhGdTGjZc2KrBapEkz1QPfqd6mXGhJ2x3Twdx2dhqcSpqOTp6lLbIPYQAwNWl4ZCn5tGI4yT5Yday2n8cfvcKw8oC2ZOOXzUdt58UkHzKLLLi/zUsjnGgYlgNvnVVF1LfbBPuZqB/kxk37x4/M96TzQTkI4CCIHwpvxZfy6KAx9tA8wlKtVDCOoR+DcQ5XBHLJ7EHBqAejeTvUtTKJNjkO4URRfYhRTJQM4qP0aA3T2VGKdPvvU93lqbvpDg2xz+8lSMqQ4c7hcRupcPWpvb3VK/72hzi0KXgqMWsp9fkD839Wz7RZ9IUDXZOa
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003)(12006099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BhAjRc5rRKLT5R/mjjgkwMOqQQnACV5Ko5ncehUxqvvGZEv7KjE7wuIW1cNk?=
 =?us-ascii?Q?fstQnkwNu+0S+KOOtnZo2ibExh7yiBM368RRbwaE2qNSklAGQ+ZD7Y8fv+oo?=
 =?us-ascii?Q?4PJpI/P2W6jUYbd9KQbWYhUozlZZf+BXdEMIyUbRtr5Ojnqoq5vtlB1ThrZN?=
 =?us-ascii?Q?CN0rTute+FNSaTB5dIlCs4NuiN96saiT6qqR5kU9o2OGMyI2M8tqMY4a1fwG?=
 =?us-ascii?Q?Id4z4SoX3lowQHcwl4YEti7a7XckMFl8kU+J1uaw6tYsPKZW56GcVi0fWRh+?=
 =?us-ascii?Q?FcAtBKmsoU/Y0N4Whi4JqhBAZFuv+mw21N/ZW4KHgLDmKyutF8srRt+vBAtc?=
 =?us-ascii?Q?OIfnjWI7+tTqmUN4l2e40Q5K5F9ioaHnHxxmFYRQwLyQVbJf+G93jUO7Zcpf?=
 =?us-ascii?Q?rzEq/0FfjLa9jgiMSLwvlpH/xdUrfe+1tXbvw1YN3CiANEJti+6Jyg3hmOmC?=
 =?us-ascii?Q?htSCN/KYpMcSjy1NM5GZ+eBjIoQHW+vkAUnnkLV4tBP0gxRrqI+tg4Wvcbd3?=
 =?us-ascii?Q?GL9Y2IpG9E7jH+GAT3jFyF6Wqq7TI0aWeaNolRvx58ixCIc7aySS1HRWEyiJ?=
 =?us-ascii?Q?zpkisnDLIqdtx1kaWK5BruSJm90J5XweF9XgngOC/R1x+g2eIC4R8BtqtmIv?=
 =?us-ascii?Q?81Zsgs8eDJhj9Cs8HgOfFvfws72OYWr+KNAT7M+G8xa6Sd6y8j2J97OBe7Lt?=
 =?us-ascii?Q?NlB9exKyNRmhKXcHE4aoxP5zvgQkOpWHNLGlhBNOx4G0fYhfUgSu7PGyy2rx?=
 =?us-ascii?Q?uxiKeJu9wZpSEt7uEbr9nnuG/B/zeNqRA+errzGNf6qZWIj22+wxUqRf/nax?=
 =?us-ascii?Q?4P2Hdnv8Qhll/Zy3f0kZsId4Oi0ap6SiI0KXMJxCMfW+21aeMreZ6iAe4/Dh?=
 =?us-ascii?Q?Q634BcV5iRSzC0ReoOyhOs64/mxr1XanTvAL2G+SgQIoiODegz1rOXWSDGih?=
 =?us-ascii?Q?VV8HflY4Uyqlx9/IlGUSr3xN81dV1gpZT7knITvoRd4GsSZxRsZnyLX3g/nX?=
 =?us-ascii?Q?GlFiwxYAfS2yp1dni60OsjZCDyr5T0ubP8C1SJFGdDfYNg+FqN9f/nlZy3v7?=
 =?us-ascii?Q?lw3ciHN9+/kLy3x2v6Gdu0D998oiQYMkTjASIqmug8hUJ4gFD5nEb/7ulCAc?=
 =?us-ascii?Q?0nHMUL37L9q7oY8Ih4ZQ9wfoCzyBbWyET/5u2vCcVEtP2Q2MrhKoOw3uHmur?=
 =?us-ascii?Q?rCN6wq0JFV5GWoDk33B53sHCfupkUSZ/fX8TunrhsqD2taXuUjIqlmRdgUFu?=
 =?us-ascii?Q?WUHx+4UWs+UVeUXU4JGgj7YrTcmty6WnBqVrVZQWEkt2QDoRfk3FxuMEmHRn?=
 =?us-ascii?Q?Ie+q5JRJoP7bzHyaFtkc+RwAwhxNR2kNHYVVia2JTmFzD14i2eWUQcaHPGQM?=
 =?us-ascii?Q?1dJXuS7hlQAesS1/rkeswBflrzwtnfPfMtsJ497AX6AQNXMAmuUUwyHSPXwk?=
 =?us-ascii?Q?IEq9NaMz6FvcAWmmQfyuz1M5/POhNJSJfUTC3CTnfoRF0MCEsHM00UXIKMLN?=
 =?us-ascii?Q?HfZl8onGuKhO+47L3NH2gl3Fk81FUV0JQ3eF0y06iXk7iSNj7bQZsWRZ8w84?=
 =?us-ascii?Q?38rFKRsnhEda37nADSOBkmFr76EUjsXf/drMSCzRaiNPGHjFwWWidoHWM73O?=
 =?us-ascii?Q?f5uFFxUmIFEMQUAUuu7k1sGv/ByyLxkPlP2A0RzwEtZCJiP8cykxp5/1DwWm?=
 =?us-ascii?Q?zxaxqNS2xCqG4XMXu1B3ai01Q4vFuFOaNnzyAxEm7dnUtqwX6PQgCQl+8i/E?=
 =?us-ascii?Q?AxoSVaKdlg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c90b460-6df5-4b6b-8c08-08df551e1855
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:25.7501
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5i9j7YBG4rOfg1q+yIfmHOFAzc4z5OgFGvAwS834gDmRRO3YBLnPc5BEryl/khrxo4wpPp4S/V9sRpL16qFu7tVC9gbpXxoNCxJBd+Yubc4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB2027
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252270

Version 2.18.4
                              2026-11-18
2.18.4

Akira TAGOH (5):
      Guard against mixing plain strings and triples in an FcStrSet
      Fix uninitialized read from GNU stderror_r variant
      Harden allocation-failure handling flagged by an OpenScanHub audit
      Fix crash on odd-addreessed pattern strings
      Fix out-of-bounds access in FcCharSetMerge when merging page 0xffff

Dominik R=C3=B6ttsches (3):
      Fix arbitrary free in cache validation
      Add regression tests for cache value type validation
      Validate cache value types against their object

Jeremy Huddleston Sequoia (2):
      Do not dereference a NULL glob string
      Do not strip a current directory prefix off an absolute glob

Thomas Anderson (1):
      Validate unserializable types and value bounds in FcCacheOffsetsValid

Tom Anderson (2):
      Fix race during FcConfig initialization
      Don't use the family table for non-string test values

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../fontconfig/fontconfig/revert-static-pkgconfig.patch         | 2 +-
 .../fontconfig/{fontconfig_2.18.3.bb =3D> fontconfig_2.18.4.bb}   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-graphics/fontconfig/{fontconfig_2.18.3.bb =3D> fontcon=
fig_2.18.4.bb} (96%)

diff --git a/meta/recipes-graphics/fontconfig/fontconfig/revert-static-pkgc=
onfig.patch b/meta/recipes-graphics/fontconfig/fontconfig/revert-static-pkg=
config.patch
index 4337da724f6..4769b68033d 100644
--- a/meta/recipes-graphics/fontconfig/fontconfig/revert-static-pkgconfig.p=
atch
+++ b/meta/recipes-graphics/fontconfig/fontconfig/revert-static-pkgconfig.p=
atch
@@ -1,4 +1,4 @@
-From 1de775180219a57c85a0cdcc62fc6482ef8e581e Mon Sep 17 00:00:00 2001
+From 59bdbbf92ce68c4d6edd4e07375e7f4e03da7e13 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Thu, 23 Apr 2015 20:35:32 -0700
 Subject: [PATCH] fontconfig: Fix pkgconfig file generation to not have
diff --git a/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb b/meta/r=
ecipes-graphics/fontconfig/fontconfig_2.18.4.bb
similarity index 96%
rename from meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb
rename to meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb
index 16037aeaa30..960edbecc81 100644
--- a/meta/recipes-graphics/fontconfig/fontconfig_2.18.3.bb
+++ b/meta/recipes-graphics/fontconfig/fontconfig_2.18.4.bb
@@ -23,7 +23,7 @@ DEPENDS =3D "expat freetype zlib gperf-native util-linux"
 SRC_URI =3D "https://gitlab.freedesktop.org/api/v4/projects/890/packages/g=
eneric/fontconfig/${PV}/fontconfig-${PV}.tar.xz \
            file://revert-static-pkgconfig.patch \
            "
-SRC_URI[sha256sum] =3D "4f7b554a38cdf78c033f666c8871f3749e14a094f65a07f630=
c91ed0b43d35e3"
+SRC_URI[sha256sum] =3D "95013637eff5f81d4871dd16cd098c273264c16d0f9f0b27cc=
43b81b2794bee3"
=20
 UPSTREAM_CHECK_URI =3D "https://gitlab.freedesktop.org/fontconfig/fontconf=
ig/-/tags"
 UPSTREAM_CHECK_REGEX =3D "releases/(?P<pver>.+)"
