Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.20])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10848.1796625146600523142
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:32:26 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=p/Ol5Loo;
 spf=pass (domain: est.tech, ip: 52.101.84.20, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SiA2Tu5XCiqalDUGt8aLunmk8SjY4fqsKN/y4TjaGlMvPB1hTDBlwI3yXaAmT9Evx4jUbdpe1aZsvxHtw3z3fqq7CEDTNUFcT7drwXRi0hAtF55VR0Z8MoB91Rx0GbVKSP8/p8CqPsQgMpEkkjvo/+wNjea1qu7XFgU0dkr420xiCzm1bMPCzLE/UTZDy+Gs4x6uzCp5tByB4qSQftG9eT9e0tHtyD4xRm4IdqL4aHQhA8Kq2W/28QK6u/sA7SRDxT7AMUlpLZvmyX32bbSk9uwlGf/ge16NbN9+JqFWHNdYP9jGekND1unrDRZYzbNa7XXWOH+PbKrWdt1+pUAvDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sC/lX63saUYCDoo8asOM3Kti8U+qTGmUwS6IX2UEgaQ=;
 b=sL3Vlk9EWAP3XH79vAL8G+j3og79/i25etzZzujWYUsyUWHg8cVn/Uyvt+Jx2xgQwNuN53SHaclnw1jVv94i9IGEEUtFWJUpSkMPD8ZVlOZs3a+m865j1cM6N8+Yd62j8jDC66n0qHm6EHqydL4DnfOD9D2Ecki9YIQnZEYCYQ4rApCiPeTvPLMYqN3bkywuzTYLo1nWenySA6U553OECKFSH27IuQI2jJPWqGXdps7ngZNb1jmCearj5tyhKdftZW2h+vx2AGOt+u7eAlLQLPQCowT11HQlBwGwm7Q2xs+cplbV7gqkMWcVFMJhdG85FTqaSpcVYSxRzRYtk1dM0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sC/lX63saUYCDoo8asOM3Kti8U+qTGmUwS6IX2UEgaQ=;
 b=p/Ol5LooWFxJ4KAPI9ectpgxeQGWONKdh6Oj1qx25ULkPhbaT10+3P74tZqjy/Kcsoer+J2dVfun661g5u8NtnervftvLBtySI/q+ouJy/EQWBMi30tZj1AMCGnUl5MJLNqDTH/8aIlzQ3baP+rP2A9ELHuCCoJJHQxEo2f4mwYdYS/cWdf7HVDE+P/N0DBCkPUW491ekR0znJkGOjoZNgAP0x4vOF5bPy6rdGYjVWu/rwLoVBCe5e7ptXJC04ODOOgHmUQ0JsrE7TwgX7iZ9EkfW1iUGfKUgXAqrmYKV7RUR7KMYQWqqEDtMSmz3IkSZATt69u0Nh4I9XBvlIOKrw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PA1P189MB3145.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 06:32:23 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:32:23 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/9] mpg123: upgrade 1.33.7 -> 1.34.0
Date: Mon,  7 Dec 2026 07:32:08 +0100
Message-ID: <20261207063214.5535-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
References: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0074.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c2::20) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PA1P189MB3145:EE_
X-MS-PublicTrafficType: Email
client-request-id: d0c47dd2-9064-4129-9743-5d5bc954c279
request-id: 0c465773-ea56-484b-83f6-08df542bd9fe
X-MS-Office365-Filtering-Correlation-Id: 0c465773-ea56-484b-83f6-08df542bd9fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|12006099003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261102130727099003|261102123227099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261021130227099003|261021123027099003|261021135927099003|261021133027099003|261021121427099003|261022075727099003|261022115727099003|261022113327099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 0P0OKuDLXC6J7KkNGruaPps3av1cKTU0rM8FmyXEsVjxGBUAHwb7BB/NB7TO9EzkGAOPT9tfRwlnaoUHygtn3p/0ewKO6p6+J7ip9/m3JN7npM94A/kzSTzUfJixgOiF5MH7M2sGI1EXbZbQw0wDZcGMS8svRgGKl5kbfv9K6S+2SaXwmVHu/xe7Is3Pir6UgnODET4JcK4OKyJ5NGKWgtiGMTPELj2Td9p0YLSqxLe1Z5GSNH6xWGl+Y5JHKTRKzadcc/uKcVizz1YHrbdTxyW8+bimLWuxprtIe26oNmVj9t6ZOtSCRBWN1GJykqNQAC3zGEhNhEbMyY4gbMRJtXeORSM0qsnxjn1AXxvtY82ObmNRNqwsAE5+vckV+c9oTWaSbRAIcf4IcVTdzECQlEu5HhdiEOKOpsMV0Ie/y0rtInFLkrXdRrMgXjSvUXrKxpHXY6SGIY2ngTq/C9Xt4OSgR1e7vceAabSEMUiMyFsQ8t+wJK+n2jHJXP/ZSQfCTcavX5UYr546BYv8rj/ubWfYaaUkmgkoktEv2EX7CCjl4wtmqxijizYXyyRWml9XMDNks3ViwN86/HiNayQDPQB6y0VtSi5jLa247F3b12zRmRA+CsQbHQUsL6aYC1E+
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(12006099003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261021130227099003)(261021123027099003)(261021135927099003)(261021133027099003)(261021121427099003)(261022075727099003)(261022115727099003)(261022113327099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?kbluw5zjXdU1j4gNlpTkVfqn7Z5PWOLZPusZQ4s0GjbdfSzemZikOz5+qV8r?=
 =?us-ascii?Q?cBiq+fQ3rS+Rzd48ef6NxLkvxr+iVrEVJ1ZtCUsqqYEakkaV3kXQjRkM6GPA?=
 =?us-ascii?Q?7AzH+nBfD9KuTnLpEBGexu5OV9pgXfoxjsMX4rYw1kp+2Jjyq/zN7g/GD6Qa?=
 =?us-ascii?Q?4IsMt6EaTVxFGjXsB/ckvXsnZACrve5atcKeTsCF2WCoqNyfjIQNMiRcvRPb?=
 =?us-ascii?Q?TyiWU+OJ8Mnqg5YHppCwoY07TzGZD0sfUROiXiOXzIukVV7v8yIf6x8tcqCk?=
 =?us-ascii?Q?br4l4HkhK1drODRYDe1GFMeLxxyVj2OWA4oQzi2LhFuNlkXrAmzYLbnEOGNt?=
 =?us-ascii?Q?nsEAitt3ShRqgKxOtbwv/s8PKKwta9MuHLzxBr+mYs/TYDZOkvGAZXyK6DXJ?=
 =?us-ascii?Q?sdbMjm3ntF2DpP9aK0YRtutsjAgtz/+znfCVdvizbJQMFAq/V7BV8dTGRVrB?=
 =?us-ascii?Q?OFr48V72aaKINgLMF66B/WAsQCCi3/2n1YW1R6q6DvqDxBbkD5MoVEJ+H2bS?=
 =?us-ascii?Q?Yl3w4smNg9YXw/tJbFlNYvVdwvKjsHh/1N9tMGOwwZMxmQWM4p71Q0XKLJFI?=
 =?us-ascii?Q?DuH6O4vXvO2yIzhFiWpVVHtjzf5gZCxzvfCAOdKS5072YMySXTQZ/LNBoLQh?=
 =?us-ascii?Q?cJfoMsjczwHB04ydr+oZACCa15SCYuSr0zHuMA0rMO2EYwRLvsikhUmRfu6X?=
 =?us-ascii?Q?Mnj7r4PY3tkJNn5tHLyEbLlwCUdc7hTYnQ2rmkzNiN0lTR/atSJKcbLBJ4BF?=
 =?us-ascii?Q?TFAzoUP+Ojqt46J5VuQUgxHhi5nKCtwFQ8dv2cS5f0zTZ79/piJiTYBnosKO?=
 =?us-ascii?Q?TC22fPW6Amw55/xw+ZFk6sxy8KthG6Xq+t4wd/aWbud+d96QYsHPpCPG61Lb?=
 =?us-ascii?Q?+hncxDhpCczKT1sGxZtPVYbDWOsZVFKB8gl+GJW9ytssob1gHWI8cDKJqMNv?=
 =?us-ascii?Q?Iroe/x/D4tBx7oXsDPO4MgTWtqbBv4TAVdBuL4xbFXqJoV5+UypczrabYQC1?=
 =?us-ascii?Q?lsq5cM/2BgNE3FS+oUHgnsA6ObYLqeZ5uz2ocu/hzUEiC8tT0n2LUHYKBCRV?=
 =?us-ascii?Q?gkIPD2CUqu38PqU5qQvN+557ctKv8FLZPfIPVTqsxQmYndKoIZQnFlUyL9yG?=
 =?us-ascii?Q?rAOOYeNb/sStBl9ncJFr9N3Ln4HOMDzujfVv35wmsoKf6l9DUYxnHCugp9/V?=
 =?us-ascii?Q?zTLkT37DSEMd+hOOZvqYq+oIvhUwuqbj4n0NN3xNQKxLuV/BcABZ4cbZd4Tb?=
 =?us-ascii?Q?AcZIBaRLkFmNFbEOQXDtFDjWnYVDBvvcVPzUPGQwJktCIbaF++epwHMaj6oh?=
 =?us-ascii?Q?p6Cks+KqV4YTku9al89pd+gIq1aZP8dB3r1cLt5bqoGjr73GC6yZvqcPqXEv?=
 =?us-ascii?Q?y0qyWe72ihE4sxIqwHptCnzOuXT/Iv917AkwvIW7OqLfTL41Jz1jMWuuvCp9?=
 =?us-ascii?Q?O8R6drtB4/q+xr3jcOIfRl+Yvf0nXgqArSDrHyx0nmHMlITdjMNodAcCxiIV?=
 =?us-ascii?Q?eLmgOGERdc4XUNgWaxRVlK5feSS0z6+/rka/7YFyWDLjH4zsTdRf5OQ+B6+s?=
 =?us-ascii?Q?D+nu1OePs9oYcnQHiiBZyRy29fiHiLBzX+6nmcC7qmwyKcrOzlf8gK/BzAax?=
 =?us-ascii?Q?46/kjl6UaA/XuVVk79+dP1ISPiMFM84XE+oisaqvyiNEtTiJM/6Ch5uorsXj?=
 =?us-ascii?Q?hPoCQYeMmC0sCg8iNgt8xsnPQ17yMFSkaiyF3V6xfE0IVCIz/MsNLvnSAdd0?=
 =?us-ascii?Q?bJmasjadLQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c465773-ea56-484b-83f6-08df542bd9fe
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:32:22.9715
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Wia6eKkVKDqI1rQ62bjgPln0RT1WTTCbeL9uQySF+vrnWP49FFMYTSb7MLTmP52Z9PLc2P4NqZ1PF2yUADm4ygB4bA9in573dgvc7c1aqXY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P189MB3145
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:32:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252168
Content-Type: text/plain; charset="utf-8"

1.34.0
------
- ports/cmake:
-- now versioned library files (github PR 24 by madebr)
   This raises the minimum CMake version to 3.27.
-- Fix asm alignment detection on Windows ARM (github PR 25 by mstorsjo).
-- More fixup of ARM building on Windows (github PR 26 by mstorsjo).
- fmt123.h: Check for obviously invalid encoding in MPG123_ENC_SIZE()
  via the MPG123_ENC_ANY mask.
- libmpg123:
-- Also parse UFID and include it among TXXX fields in
   mpg123_id3v2.extra with description =3D owner and text =3D hex-encoded b=
ytes
   (bug 384).
-- Parse ID3v2 URL frames (W...) and put them into mpg123_id3v2.text (bug 3=
84).
-- Parse ID3v2 WXXX and put it into mpg123_id3v2.extra (bug 384).
-- Parse ID3v2 MCID and put it into mpg123_id3v2.text (bug 384).
-- Move USLT from .text into .extra, where it belongs. Entries in .text
   are supposed to be unique on frame ID.
- mpg123-id3dump: Ignore language and descript for text frames printout, ad=
d
  language to extra, where it belongs (depending on frame). Avoids lots of
  unnecessary "language()". Fixed text frames never show description nor
  language, extra texts and comments always show them.
- out123: Report filter setup for --verbose.
- compat: use _read and _write for MSVCRT to silence compiler warnings

1.33.8
------
- libmpg123:
-- avoid possibly dangerous runtime NEON check on ARM where
   NEON code generation is active or the auxval hwcaps are available
   (Linux, Android), or Win32 API tells us that NEON is there.
   See bug 394). Not the full fix for the general case yet.
-- DLL-export off_t wrappers regardless of build system by ensuring
   MPG123_EXPORT on wrapper definitions (bug 395).
-- Fixes around handling of mixed blocks and intensity stereo. This include=
s
   an invalid read in mpg123_moreinfo usage, which is a normally inactive
   feature for the mp3x frame analyzer. The decoder is now theoretically
   more correct, fixing long-standing inaccuracies in layer III decoding, b=
ut
   no real-world encoded files have been found which would be affected by
   this. Synthetic fuzzer files are what we got. The moreinfo extraction
   got also a bit more useful due to some reworking for applying the fixes.
   (private report from A. Leidinger)
-- Catch overflows inside the mpg123 handle for layer III when accessing
   gainpow2. (bug 396)
-- Be nice to the C compiler and define layer I scale_index as 1D like
   it is accessed. (bug 396)
- libsyn123: Also DLL-export off_t wrappers (bug 395).

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../mpg123/{mpg123_1.33.7.bb =3D> mpg123_1.34.0.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-multimedia/mpg123/{mpg123_1.33.7.bb =3D> mpg123_1.34.0=
.bb} (96%)

diff --git a/meta/recipes-multimedia/mpg123/mpg123_1.33.7.bb b/meta/recipes=
-multimedia/mpg123/mpg123_1.34.0.bb
similarity index 96%
rename from meta/recipes-multimedia/mpg123/mpg123_1.33.7.bb
rename to meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb
index 002c4f1cc6..f7c7e839ac 100644
--- a/meta/recipes-multimedia/mpg123/mpg123_1.33.7.bb
+++ b/meta/recipes-multimedia/mpg123/mpg123_1.34.0.bb
@@ -10,7 +10,7 @@ LICENSE =3D "LGPL-2.1-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3De7b9c15fcfb986abb4cc5e8400a2416=
9"
=20
 SRC_URI =3D "https://www.mpg123.de/download/${BP}.tar.bz2"
-SRC_URI[sha256sum] =3D "31d0e35a4ca567ec9b5ebda6c3062bb4435d6d3eacd6ef0d95=
cadd7854dc03ee"
+SRC_URI[sha256sum] =3D "1973178986722c26d960ff706607fa409f657c06fba33b085c=
df86e76a495e57"
=20
 UPSTREAM_CHECK_REGEX =3D "mpg123-(?P<pver>\d+(\.\d+)+)\.tar"
=20
