Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.39])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10979.1796993014997992849
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 04:43:35 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=u9ohSxv4;
 spf=pass (domain: est.tech, ip: 40.107.162.39, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lfdy08Ljs5fRKSxptZkdsmapjJwZ21NrpP6hqZzVC8B/oNbd+WmNPTX9JGzmTUR9v4YDoRAP557O+e/tlf2v7+8sFlmdsLFPqJz/qIgOtm1vAfcVPZldcbZPKFd0pToLbEQdnPrHaGKg6vEgaKddzNcPedzGgx59pXZamO17caj3CABZRvXoXN+ERYmcmSPwtpXMw5Km0CNvDp96rzZWxeDZWzqBY/Cihc+AUWIGtyZj8eZBww7mXIQaoVzO1YuifLyRvpQT47eNtW/aWtYJll/KU8VktsZQ2zUnZ3RjL8gGQso06rRIUgkxUyYI35euB3dhy4aTE39tRGFmUGvWFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fh1hNGuvNiTT7+npazbEInEvrYSsgZpIX4igse7kh+Q=;
 b=aYIjvGU4PYIx8bIABogPanlVPV2oS0egTw/pzMW6ZGlJlblruMGjfHn9nAHussL4e0zsPEkThU+2IkPkjqQPCEDr+D3LiOZRKfJ8mnqkKcKyZH9DGLLXDHDu3IXXhcJk2gzwuIvSzQeQ2Da0FDy5HrxX1v7se88iNiPTQomqZC53exc4oW+p0nrarE7db3XMk5AD2G4Wh/npS5NnzyZ6GiO3uRI00OwlKVkdjDW8SCyJNpwiqidOSbYsg7P6HuDYsmYV5BCd4vI/Cfxa5SK1oBSumocO0Jbno2AOZyq9Gq6E6wNniI5c0DVLn7ua/Y0qIswILZxeRc/nyLSzrMIEyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fh1hNGuvNiTT7+npazbEInEvrYSsgZpIX4igse7kh+Q=;
 b=u9ohSxv4hcsFo/zZ3nXPRLFwLqCRVEtePXXXy/9loyN/SmUOx2k+qQnYr8Ymdd3S99ugo0gZV8I7u2rvWku1BoCZxSkGnKfoWp4/XUTVyyA3kpcRR+HC1UCRZMOEKMKpErpxhsi83X1uiagKD9XhehfZRAesR32A26TlV1MYx9zW0ej95LEPmlhE83zZTPnExMVr4FOFdiqacGA/x2dwnixAAWIkunOtrf/RxoFxMujGc5Cc7a4yRdbasUxmdSR2ur/7OJf44I7B+iD33CD5kW+zF0VsSo7Oug1X8fIIbSzJcoaQWCTNAFvqVhmT72gltwGJHdgtV4Ff6XfYQOLOWw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P18901MB0800.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 12:43:28 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:43:28 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org,
	daniel.turull@ericsson.com
Subject: [PATCH 1/3] recipes: use https for SRC_URI
Date: Fri, 11 Dec 2026 13:43:22 +0100
Message-ID: <20261211124324.72512-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261211124324.72512-1-jaipaul.cheernam@est.tech>
References: <20261211124324.72512-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P302CA0019.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:2c1::11) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P18901MB0800:EE_
X-MS-PublicTrafficType: Email
client-request-id: f95a27ce-7eec-46c1-81ed-c096b1d26d6d
request-id: cc1d6eb4-4f4e-499d-76c1-08df57845aba
X-MS-Office365-Filtering-Correlation-Id: cc1d6eb4-4f4e-499d-76c1-08df57845aba
X-LD-Processed: d2585e63-66b9-44b6-a76e-4f4b217d97fd,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261022115727099003|261009221727099003|261021121427099003|261022113327099003|261022105027099003|261021133027099003|261009223327099003|261022075727099003|261009221227099003|261009220027099003|261021123027099003|261021135927099003|261021130227099003|10067099003|261102123227099003|261028144727099003|261026121527099003|261026130827099003|261026135527099003|261026140227099003|261009223027099003|6133799003|12006099003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: 4+qYElL7PTxLj5Tja35FLmmy8a8k9tlswN7jlBoBkfK+0/LUQPHbSQMC79yciNVGC9dedicvrNb7LjYUnA/BjpspzwizX8pf9KDUrwe0Tq/HX4M0Om6lMz94ffd61LFYtbINX7mlF9hCcuhe6MEW4D4ui8UHZRddH0vPPJ84t0bSN3EJsyKL6Hy4TfcgpyFiW11BB7X380D5HO3hD6os2dqwjHoW8VxrE53wMlAWo3kHrYZhCfYfnsSZrpVHrFNn2Se/9f3T5Sl5Iv1/jwLo/kzwQfnfi7fwA7rW4TbeEM03I8kpNnlguPsrppc2oW/iyEO4NnCUCCzsNg2d7t+JruW5MyZAC+A34U0hJv+sqbPClZX9Pw24cL8GBsqa7G8ELle6UViRRz5Qv1ZTBrIF8c8kJcxr3V99S6uRbC0dpsSNFjCUroQYVv7OvBgMEE21qfBk70YbuHQtLBezWi1vXGwsH2XnU+dgs4KyinqHflcJcJ58y7CIhVGD2HiDfp5h+Iw5692F7E3b/Ff1O9QJRxESs0b1I9igRXOVc/vNBeKdpv6u2vO1RzX66h+A9aVZxX88BxeSEeo2kpfXPqqPYITrtKzoKd5BJTXfJKR+HWU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022115727099003)(261009221727099003)(261021121427099003)(261022113327099003)(261022105027099003)(261021133027099003)(261009223327099003)(261022075727099003)(261009221227099003)(261009220027099003)(261021123027099003)(261021135927099003)(261021130227099003)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026130827099003)(261026135527099003)(261026140227099003)(261009223027099003)(6133799003)(12006099003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Vzaj02qUfpFNulLt20TebjJXT2eqeBpmYEDP31LwtYW/i7/OWO3keJrD4UCs?=
 =?us-ascii?Q?B6KrWFon5egoSGGldPev8Y2k57bttNWbA8TIDwHmB+iyiDtBAldUXc/xLauz?=
 =?us-ascii?Q?GN79hphMdd3BG5EqSNh96rtsrO1rOWK1ermZXEKRkRS8fMrf4ApNWZSDCLcX?=
 =?us-ascii?Q?Ky59DdqoT63tGRmThX70Fe7ScfecCN76zF8ip5mjddrJZUQGvPhk4HSQ9ZMA?=
 =?us-ascii?Q?+cnZpYnul075/o9SLJYQ3dLqwRvK0BEpDzOEeqReMjomnufeSOAWZF5OI5nB?=
 =?us-ascii?Q?+CS0AJDo3PlzwjkeFlsR3u7nd4ZAL8mtOYQHU8n3iashTA5HxYllUh5aSmdA?=
 =?us-ascii?Q?jw7G8PUL++utytv+/hRyAqknyVqErZ+OQ+sGgoh571HHrVLCkxODHD//WE/s?=
 =?us-ascii?Q?NO4wwZ2uNhbDh7luu3twJRnuY5qE7H3OrGtyQzwQrWRQ8gQxjXfh3Acd7Ojb?=
 =?us-ascii?Q?qui+FWDDh7N0adIetmgDqzvqmnGNWAumjVpDaYCMtZWWwu1yeA3rHj4lIrkG?=
 =?us-ascii?Q?DKmqRks2stBavNcgVB17cM7wm48eSpLCQYh7w0h2hxDwT5Fm7Kk9+DrI/Ib3?=
 =?us-ascii?Q?slpTU4pfhMvwcttNDoNLzGFfI57E+7gKfLInUgwLIq+J1lJy7ttO3ueDf75Q?=
 =?us-ascii?Q?uc1i2eejwX1tw4La6QRrpoXY3UfuQQZuKdUYckBRa5IFx+Ydw1u1KQ3CsUgS?=
 =?us-ascii?Q?x2hbEj4xgo8Xrd4jDK5Q9TROdm3kGTNWyvUxx2fr5Gu9iOBmkLC4WLWj7Kl3?=
 =?us-ascii?Q?1U3fLri7KaI47HKnZC+V7VFbLRm2OHStDDFj/awv8+UgjOYQVuMnpJ/nZHdQ?=
 =?us-ascii?Q?Xy1b80OJ3233IWF3MCV/iB5J7EIuIvxt8ZlLt48SUKmdFjMil+ZMcO9UlqEG?=
 =?us-ascii?Q?mNSJ3JIZKtVHZGl0p2wKGi6rR2R9EvKB6XeX1zqe266H8eFInYI99yOmUx8F?=
 =?us-ascii?Q?L7GW++4hnVikTgqfY0b1auuzoM/zu3gESY9Oq4aJ32R9BdaWYO4OZ0bGoBf1?=
 =?us-ascii?Q?fBQrC94XfeeuSF1ygbAFhZMzvVRzZ4vVFir53AA/sf3kCHkhxfh5Hixgwt6X?=
 =?us-ascii?Q?qNDezfpRM2qyQluBzRG8tQ9AeXKz6wrEFb8QRbuTBHqDhTK1njYJv/B6Cv/a?=
 =?us-ascii?Q?P1WRt2apg9THjhx32HOXSEykUld//A6H4c+g3Eh1gG645hU7nSj1c12+v5XS?=
 =?us-ascii?Q?KD5wKLdOAWYRo3jET/l6o6N6P+Bt/xdseojjO/+13bi/sK8fVaazl9Ra249/?=
 =?us-ascii?Q?QiSPrLDhSo5QIsFDzfZu2JpJgJMP4PN2YJ1HHssfKrCvCMYIax8eSnXYbiLy?=
 =?us-ascii?Q?EtZyxp1DT08lLyPwTpFOs1BsNIQFbp2KzViSF1JUmpSN59BPrvgod6j/Sn1n?=
 =?us-ascii?Q?SG4hZieSgXy3Q9ULLN0PwMrBzjH0f/Lo0+54q8KYKAoj/6Mu9rb3jXhXoyDt?=
 =?us-ascii?Q?w27DbbBzwngPWXfapG5a5IR3tHtF/B3ISYSVX63YzsSxdsA0+jCZ2DAu7//a?=
 =?us-ascii?Q?3tdYTlvVBcV1nvtmqdhoCaI2oe4TH2zIemiZMjtmWeTej0phea6es+WgmVAS?=
 =?us-ascii?Q?/QO488SaKATBhLknhRdGLYoBKPxyAPqTkpvI5SmFPZK+wQhjiBBJdwz73iyJ?=
 =?us-ascii?Q?fBQEGU3oPCo7l9Fo65t0HVlUG+4uA+bx3+dahnErqh0OhrtCIfMXEx8psoTC?=
 =?us-ascii?Q?JASPckwx96Oy1Tq5i6pJzdNg90zr3ssYfq+HOm1iN+wpegz475/nBbtg6qwh?=
 =?us-ascii?Q?0qQNMA1/6A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: cc1d6eb4-4f4e-499d-76c1-08df57845aba
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:43:28.1501
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GnC2M5oRbBW2JEfjW+vSbT6Fv3itG7kxOFApisX/Y6z5nVqUfMQFuOLaUDvDcB94mv+D63giAEN3kDsptKSwy3Dbc0M7G98U+Hq4y2Fy0VE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P18901MB0800
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 12:43:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252621
Content-Type: text/plain; charset="utf-8"

Plain http does not protect the integrity or confidentiality of a
download. Switch to https where the same URL is served over TLS.

Recipes: cairo, desktop-file-utils, diffstat, dropbear, flac, intltool,
iptables, itstool, iw, kea, less, libdaemon, libdrm, libedit, libevdev,
libogg, libpthread-stubs, libptytty, libssh2, libtheora, liburcu,
libvorbis, libxcb, libxml2, libxml-perl, libxml-simple-perl, lighttpd,
lua, lzo, lzop, mtdev, nasm, openssl, opkg, orc, pigz, pm-utils, pseudo,
python3, ruby, rxvt-unicode, slang, speex, speexdsp, sqlite3,
startup-notification, taglib, tiff, timezone, unifdef, v86d,
wpa-supplicant, xcb-util, xrestop and the devtool/recipeutils selftest
recipes.

socat and libacpi stay on http as their hosts do not serve valid https.

Each was verified with 'bitbake -c fetch' from an empty DL_DIR with
MIRRORS and PREMIRRORS disabled.

Suggested-by: Daniel Turull <daniel.turull@ericsson.com>
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb   | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb       | 2 +-
 .../devtool/devtool-upgrade-test1_1.5.3.bb.upgraded           | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb       | 2 +-
 .../devtool/devtool-upgrade-test3_1.5.3.bb.upgraded           | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb       | 2 +-
 .../devtool/devtool-upgrade-test4_1.5.3.bb.upgraded           | 2 +-
 meta-selftest/recipes-test/recipeutils/recipeutils-test.inc   | 2 +-
 meta/lib/oeqa/selftest/cases/devtool.py                       | 4 ++--
 meta/recipes-bsp/pm-utils/pm-utils_1.4.1.bb                   | 2 +-
 meta/recipes-bsp/v86d/v86d_0.1.10.bb                          | 2 +-
 meta/recipes-connectivity/iw/iw_6.17.bb                       | 2 +-
 meta/recipes-connectivity/kea/kea_3.2.1.bb                    | 2 +-
 meta/recipes-connectivity/openssl/openssl_4.1.1.bb            | 2 +-
 .../wpa-supplicant/wpa-supplicant_2.12.2.bb                   | 2 +-
 meta/recipes-core/dropbear/dropbear_2026.94.bb                | 2 +-
 meta/recipes-core/libxml/libxml2_2.15.4.bb                    | 2 +-
 .../desktop-file-utils/desktop-file-utils_0.29.bb             | 2 +-
 meta/recipes-devtools/diffstat/diffstat_1.69.bb               | 2 +-
 meta/recipes-devtools/intltool/intltool_0.51.0.bb             | 2 +-
 meta/recipes-devtools/libedit/libedit_20260512-3.1.bb         | 2 +-
 meta/recipes-devtools/lua/lua_5.5.1.bb                        | 4 ++--
 meta/recipes-devtools/nasm/nasm_3.02.bb                       | 2 +-
 meta/recipes-devtools/opkg/opkg_0.10.0.bb                     | 2 +-
 meta/recipes-devtools/orc/orc_0.4.44.bb                       | 2 +-
 meta/recipes-devtools/perl/libxml-perl_0.08.bb                | 2 +-
 meta/recipes-devtools/perl/libxml-simple-perl_2.25.bb         | 2 +-
 meta/recipes-devtools/pseudo/pseudo_git.bb                    | 4 ++--
 meta/recipes-devtools/python/python3_3.15.2.bb                | 2 +-
 meta/recipes-devtools/ruby/ruby_4.0.10.bb                     | 2 +-
 meta/recipes-devtools/unifdef/unifdef_2.12.bb                 | 2 +-
 meta/recipes-extended/iptables/iptables_1.8.13.bb             | 2 +-
 meta/recipes-extended/less/less_704.bb                        | 2 +-
 meta/recipes-extended/lighttpd/lighttpd_1.4.85.bb             | 2 +-
 meta/recipes-extended/pigz/pigz_2.8.bb                        | 2 +-
 meta/recipes-extended/slang/slang_2.3.3.bb                    | 2 +-
 meta/recipes-extended/timezone/timezone.inc                   | 4 ++--
 meta/recipes-graphics/cairo/cairo_1.18.6.bb                   | 2 +-
 meta/recipes-graphics/drm/libdrm_2.4.134.bb                   | 2 +-
 .../startup-notification/startup-notification_0.12.bb         | 2 +-
 meta/recipes-graphics/wayland/mtdev_1.1.7.bb                  | 2 +-
 meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb        | 2 +-
 meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb               | 2 +-
 meta/recipes-graphics/xorg-lib/xcb-util.inc                   | 2 +-
 meta/recipes-graphics/xorg-lib/xcb-util_0.4.1.bb              | 2 +-
 meta/recipes-graphics/xrestop/xrestop_0.4.bb                  | 2 +-
 meta/recipes-multimedia/flac/flac_1.5.0.bb                    | 2 +-
 meta/recipes-multimedia/libogg/libogg_1.3.6.bb                | 2 +-
 meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb          | 2 +-
 meta/recipes-multimedia/libtiff/tiff_4.7.2.bb                 | 2 +-
 meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb          | 2 +-
 meta/recipes-multimedia/speex/speex_1.2.1.bb                  | 2 +-
 meta/recipes-multimedia/speex/speexdsp_1.2.1.bb               | 2 +-
 meta/recipes-sato/libptytty/libptytty_2.0.bb                  | 2 +-
 meta/recipes-sato/rxvt-unicode/rxvt-unicode.inc               | 2 +-
 meta/recipes-support/itstool/itstool_2.0.7.bb                 | 2 +-
 meta/recipes-support/libdaemon/libdaemon_0.14.bb              | 2 +-
 meta/recipes-support/libevdev/libevdev_1.14.0.bb              | 2 +-
 meta/recipes-support/libssh2/libssh2_1.11.1.bb                | 2 +-
 meta/recipes-support/liburcu/liburcu_0.15.7.bb                | 2 +-
 meta/recipes-support/lzo/lzo_2.10.bb                          | 2 +-
 meta/recipes-support/lzop/lzop_1.04.bb                        | 2 +-
 meta/recipes-support/sqlite/sqlite3_3.55.0.bb                 | 2 +-
 meta/recipes-support/taglib/taglib_2.3.2.bb                   | 2 +-
 65 files changed, 69 insertions(+), 69 deletions(-)

diff --git a/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb =
b/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb
index 03e082e83f..6fdd2a4c78 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-local_6.03.bb
@@ -3,7 +3,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D0636e73ff0215e8d=
672dc4c32c317bb3"
=20
 INHIBIT_DEFAULT_DEPS =3D "1"
=20
-SRC_URI =3D "http://downloads.yoctoproject.org/mirror/sources/syslinux-${P=
V}.tar.xz \
+SRC_URI =3D "https://downloads.yoctoproject.org/mirror/sources/syslinux-${=
PV}.tar.xz \
            file://file1 \
            file://file2"
=20
diff --git a/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb b/=
meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb
index f6960320db..27af67e509 100644
--- a/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb
@@ -3,7 +3,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D94d55d512a9ba36c=
aa9b7df079bae19f"
=20
 DEPENDS =3D "libxres libxext virtual/libx11 ncurses"
=20
-SRC_URI =3D "http://downloads.yoctoproject.org/releases/xrestop/xrestop-0.=
4.tar.gz \
+SRC_URI =3D "https://downloads.yoctoproject.org/releases/xrestop/xrestop-0=
.4.tar.gz \
            file://readme.patch.gz \
            "
 UPSTREAM_VERSION_UNKNOWN =3D "1"
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3=
.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb
index 254ea45708..3cef4d4143 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb
@@ -2,7 +2,7 @@ SUMMARY =3D "Pipe viewer test recipe for devtool upgrade te=
st"
 LICENSE =3D "Artistic-2.0"
 LIC_FILES_CHKSUM =3D "file://doc/COPYING;md5=3D9c50db2589ee3ef10a9b7b2e50c=
e1d02"
=20
-SRC_URI =3D "http://www.ivarch.com/programs/sources/pv-${PV}.tar.gz \
+SRC_URI =3D "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz \
            file://0001-Add-a-note-line-to-the-quick-reference.patch \
            file://backported.patch \
           "
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3=
.bb.upgraded b/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5=
.3.bb.upgraded
index f80744e14b..138b4a64a9 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb.upg=
raded
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb.upg=
raded
@@ -2,7 +2,7 @@ SUMMARY =3D "Pipe viewer test recipe for devtool upgrade te=
st"
 LICENSE =3D "Artistic-2.0"
 LIC_FILES_CHKSUM =3D "file://doc/COPYING;md5=3D9c50db2589ee3ef10a9b7b2e50c=
e1d02"
=20
-SRC_URI =3D "http://www.ivarch.com/programs/sources/pv-${PV}.tar.gz \
+SRC_URI =3D "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz \
            file://0001-Add-a-note-line-to-the-quick-reference.patch \
            file://backported.patch \
           "
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3=
.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb
index 0501e2025f..33fa7b89b3 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb
@@ -2,7 +2,7 @@ SUMMARY =3D "Pipe viewer test recipe for devtool upgrade te=
st"
 LICENSE =3D "Artistic-2.0"
 LIC_FILES_CHKSUM =3D "file://doc/COPYING;md5=3D9c50db2589ee3ef10a9b7b2e50c=
e1d02"
=20
-SRC_URI =3D "http://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
+SRC_URI =3D "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
 UPSTREAM_CHECK_URI =3D "http://www.ivarch.com/programs/pv.shtml"
 RECIPE_NO_UPDATE_REASON =3D "This recipe is used to test devtool upgrade f=
eature"
=20
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3=
.bb.upgraded b/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5=
.3.bb.upgraded
index 2ba7c8213e..963cd256ea 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb.upg=
raded
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb.upg=
raded
@@ -3,7 +3,7 @@ LICENSE =3D "Artistic-2.0"
 LIC_FILES_CHKSUM =3D "file://doc/COPYING;md5=3D9c50db2589ee3ef10a9b7b2e50c=
e1d02"
=20
 SRC_URI[sha256sum] =3D "9dd45391806b0ed215abee4c5ac1597d018c386fe9c1f5afd2=
f6bc3b07fd82c3"
-SRC_URI =3D "http://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
+SRC_URI =3D "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
 UPSTREAM_CHECK_URI =3D "http://www.ivarch.com/programs/pv.shtml"
 RECIPE_NO_UPDATE_REASON =3D "This recipe is used to test devtool upgrade f=
eature"
=20
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3=
.bb b/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb
index 71c03653f7..9e90f1f87e 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb
@@ -2,7 +2,7 @@ SUMMARY =3D "Pipe viewer test recipe for devtool upgrade te=
st"
 LICENSE =3D "Artistic-2.0"
 LIC_FILES_CHKSUM =3D "file://doc/COPYING;md5=3D9c50db2589ee3ef10a9b7b2e50c=
e1d02"
=20
-SRC_URI =3D "http://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
+SRC_URI =3D "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
 UPSTREAM_CHECK_URI =3D "http://www.ivarch.com/programs/pv.shtml"
 RECIPE_NO_UPDATE_REASON =3D "This recipe is used to test devtool upgrade f=
eature"
=20
diff --git a/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3=
.bb.upgraded b/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5=
.3.bb.upgraded
index 0bc9f71da6..f88e553e67 100644
--- a/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb.upg=
raded
+++ b/meta-selftest/recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb.upg=
raded
@@ -2,7 +2,7 @@ SUMMARY =3D "Pipe viewer test recipe for devtool upgrade te=
st"
 LICENSE =3D "Artistic-2.0"
 LIC_FILES_CHKSUM =3D "file://doc/COPYING;md5=3D9c50db2589ee3ef10a9b7b2e50c=
e1d02"
=20
-SRC_URI =3D "http://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
+SRC_URI =3D "https://www.ivarch.com/programs/sources/pv-${PV}.tar.gz"
 UPSTREAM_CHECK_URI =3D "http://www.ivarch.com/programs/pv.shtml"
 RECIPE_NO_UPDATE_REASON =3D "This recipe is used to test devtool upgrade f=
eature"
=20
diff --git a/meta-selftest/recipes-test/recipeutils/recipeutils-test.inc b/=
meta-selftest/recipes-test/recipeutils/recipeutils-test.inc
index 8490b902d7..3a451c97bd 100644
--- a/meta-selftest/recipes-test/recipeutils/recipeutils-test.inc
+++ b/meta-selftest/recipes-test/recipeutils/recipeutils-test.inc
@@ -1,4 +1,4 @@
-SRC_URI =3D "http://xorg.freedesktop.org/releases/individual/lib/libxshmfe=
nce-${PV}.tar.bz2"
+SRC_URI =3D "https://xorg.freedesktop.org/releases/individual/lib/libxshmf=
ence-${PV}.tar.bz2"
=20
 SRC_URI[md5sum] =3D "66662e76899112c0f99e22f2fc775a7e"
 SRC_URI[sha256sum] =3D "d21b2d1fd78c1efbe1f2c16dae1cb23f8fd231dcf891465b8d=
ebe636a9054b0c"
diff --git a/meta/lib/oeqa/selftest/cases/devtool.py b/meta/lib/oeqa/selfte=
st/cases/devtool.py
index 9191fe91cc..2264d4ef62 100644
--- a/meta/lib/oeqa/selftest/cases/devtool.py
+++ b/meta/lib/oeqa/selftest/cases/devtool.py
@@ -2735,7 +2735,7 @@ class DevtoolUpgradeTests(DevtoolBase):
         self.assertNotIn(backportedpatchfn, newcontent, "Backported patch =
should have been removed from the recipe but wasn't")
         self.assertIn(patchfn, newcontent, "Old patch should have not been=
 removed from the recipe but was")
         self.assertIn("0002-Add-a-comment-to-the-code.patch", newcontent, =
"New patch should have been added to the recipe but wasn't")
-        self.assertIn("http://www.ivarch.com/programs/sources/pv-${PV}.tar=
.gz", newcontent, "New recipe no longer has upstream source in SRC_URI")
+        self.assertIn("https://www.ivarch.com/programs/sources/pv-${PV}.ta=
r.gz", newcontent, "New recipe no longer has upstream source in SRC_URI")
=20
=20
     def test_devtool_finish_upgrade_otherlayer(self):
@@ -2766,7 +2766,7 @@ class DevtoolUpgradeTests(DevtoolBase):
         self.assertNotIn(backportedpatchfn, newcontent, "Backported patch =
should have been removed from the recipe but wasn't")
         self.assertIn(patchfn, newcontent, "Old patch should have not been=
 removed from the recipe but was")
         self.assertIn("0002-Add-a-comment-to-the-code.patch", newcontent, =
"New patch should have been added to the recipe but wasn't")
-        self.assertIn("http://www.ivarch.com/programs/sources/pv-${PV}.tar=
.gz", newcontent, "New recipe no longer has upstream source in SRC_URI")
+        self.assertIn("https://www.ivarch.com/programs/sources/pv-${PV}.ta=
r.gz", newcontent, "New recipe no longer has upstream source in SRC_URI")
=20
     def _setup_test_devtool_finish_modify(self):
         # Check preconditions
diff --git a/meta/recipes-bsp/pm-utils/pm-utils_1.4.1.bb b/meta/recipes-bsp=
/pm-utils/pm-utils_1.4.1.bb
index 8756511c17..3efe814162 100644
--- a/meta/recipes-bsp/pm-utils/pm-utils_1.4.1.bb
+++ b/meta/recipes-bsp/pm-utils/pm-utils_1.4.1.bb
@@ -6,7 +6,7 @@ LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D94d55d512a9ba36caa9b7df079bae19=
f \
                     file://src/pm-pmu.c;beginline=3D1;endline=3D22;md5=3D3=
c1ddbc54e735fb4a0386e14c78a3147"
=20
-SRC_URI =3D "http://pm-utils.freedesktop.org/releases/pm-utils-${PV}.tar.g=
z"
+SRC_URI =3D "https://pm-utils.freedesktop.org/releases/pm-utils-${PV}.tar.=
gz"
=20
 SRC_URI[sha256sum] =3D "8ed899032866d88b2933a1d34cc75e8ae42dcde20e1cc21836=
baaae3d4370c0b"
=20
diff --git a/meta/recipes-bsp/v86d/v86d_0.1.10.bb b/meta/recipes-bsp/v86d/v=
86d_0.1.10.bb
index 3bc9b24487..77b6702034 100644
--- a/meta/recipes-bsp/v86d/v86d_0.1.10.bb
+++ b/meta/recipes-bsp/v86d/v86d_0.1.10.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM =3D "file://README;md5=3D94ac1971e4f2309dc=
322d598e7b1f7dd"
=20
 RRECOMMENDS:${PN} =3D "kernel-module-uvesafb"
=20
-SRC_URI =3D "http://snapshot.debian.org/archive/debian/20110427T035506Z/po=
ol/main/v/${BPN}/${BPN}_${PV}.orig.tar.gz \
+SRC_URI =3D "https://snapshot.debian.org/archive/debian/20110427T035506Z/p=
ool/main/v/${BPN}/${BPN}_${PV}.orig.tar.gz \
            file://Update-x86emu-from-X.org.patch \
            file://ar-from-env.patch \
            file://Support-for-cross-compilation.patch \
diff --git a/meta/recipes-connectivity/iw/iw_6.17.bb b/meta/recipes-connect=
ivity/iw/iw_6.17.bb
index f3e80c3697..2799c6d4d5 100644
--- a/meta/recipes-connectivity/iw/iw_6.17.bb
+++ b/meta/recipes-connectivity/iw/iw_6.17.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D878618a5c4af25e9=
b93ef0be1a93f774"
=20
 DEPENDS =3D "libnl"
=20
-SRC_URI =3D "http://www.kernel.org/pub/software/network/iw/${BP}.tar.gz \
+SRC_URI =3D "https://www.kernel.org/pub/software/network/iw/${BP}.tar.gz \
            file://separate-objdir.patch \
 "
=20
diff --git a/meta/recipes-connectivity/kea/kea_3.2.1.bb b/meta/recipes-conn=
ectivity/kea/kea_3.2.1.bb
index 3e98e33433..814584c920 100644
--- a/meta/recipes-connectivity/kea/kea_3.2.1.bb
+++ b/meta/recipes-connectivity/kea/kea_3.2.1.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Da64dc8efc3c40d05=
02ad372f810700e4"
=20
 DEPENDS =3D "boost log4cplus openssl"
=20
-SRC_URI =3D "http://ftp.isc.org/isc/kea/${PV}/${BP}.tar.xz \
+SRC_URI =3D "https://ftp.isc.org/isc/kea/${PV}/${BP}.tar.xz \
            file://kea-dhcp4.service \
            file://kea-dhcp6.service \
            file://kea-dhcp-ddns.service \
diff --git a/meta/recipes-connectivity/openssl/openssl_4.1.1.bb b/meta/reci=
pes-connectivity/openssl/openssl_4.1.1.bb
index 8023ddb549..9bfb668793 100644
--- a/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
+++ b/meta/recipes-connectivity/openssl/openssl_4.1.1.bb
@@ -7,7 +7,7 @@ SECTION =3D "libs/network"
 LICENSE =3D "Apache-2.0"
 LIC_FILES_CHKSUM =3D "file://LICENSE.txt;md5=3Dc75985e733726beaba57bc5253e=
96d04"
=20
-SRC_URI =3D "http://www.openssl.org/source/openssl-${PV}.tar.gz \
+SRC_URI =3D "https://www.openssl.org/source/openssl-${PV}.tar.gz \
            file://run-ptest \
            file://0001-buildinfo-strip-sysroot-and-debug-prefix-map-from-c=
o.patch \
            file://0001-Configure-do-not-tweak-mips-cflags.patch \
diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2=
.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
index 79310a78ca..38120487e5 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.2.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D5ebcb90236d1ad=
640558c3d3cd3035df \
=20
 DEPENDS =3D "dbus libnl"
=20
-SRC_URI =3D "http://w1.fi/releases/wpa_supplicant-${PV}.tar.gz \
+SRC_URI =3D "https://w1.fi/releases/wpa_supplicant-${PV}.tar.gz \
            file://wpa-supplicant.sh \
            file://wpa_supplicant.conf-sane \
            file://99_wpa_supplicant \
diff --git a/meta/recipes-core/dropbear/dropbear_2026.94.bb b/meta/recipes-=
core/dropbear/dropbear_2026.94.bb
index f6f81feb31..3acb518b1b 100644
--- a/meta/recipes-core/dropbear/dropbear_2026.94.bb
+++ b/meta/recipes-core/dropbear/dropbear_2026.94.bb
@@ -17,7 +17,7 @@ DEPENDS =3D "zlib virtual/crypt"
 RPROVIDES:${PN} =3D "ssh sshd"
 RCONFLICTS:${PN} =3D "openssh-sshd openssh"
=20
-SRC_URI =3D "http://matt.ucc.asn.au/dropbear/releases/dropbear-${PV}.tar.b=
z2 \
+SRC_URI =3D "https://matt.ucc.asn.au/dropbear/releases/dropbear-${PV}.tar.=
bz2 \
            file://0001-urandom-xauth-changes-to-options.h.patch \
            file://init \
            file://dropbearkey.service \
diff --git a/meta/recipes-core/libxml/libxml2_2.15.4.bb b/meta/recipes-core=
/libxml/libxml2_2.15.4.bb
index 99f3b9675a..19d16116d6 100644
--- a/meta/recipes-core/libxml/libxml2_2.15.4.bb
+++ b/meta/recipes-core/libxml/libxml2_2.15.4.bb
@@ -14,7 +14,7 @@ DEPENDS =3D "zlib virtual/libiconv"
 GNOMEBASEBUILDCLASS =3D "autotools"
 inherit gnomebase
=20
-SRC_URI +=3D "http://www.w3.org/XML/Test/xmlts20130923.tar;subdir=3D${BP};=
name=3Dtesttar \
+SRC_URI +=3D "https://www.w3.org/XML/Test/xmlts20130923.tar;subdir=3D${BP}=
;name=3Dtesttar \
            file://run-ptest \
            file://install-tests.patch \
            file://0001-Revert-cmake-Fix-installation-directories-in-libxml=
2.patch \
diff --git a/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.=
29.bb b/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb
index 8e4138319a..9af1d3c7b4 100644
--- a/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb
+++ b/meta/recipes-devtools/desktop-file-utils/desktop-file-utils_0.29.bb
@@ -7,7 +7,7 @@ LICENSE =3D "GPL-2.0-or-later"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Db234ee4d69f5fce4486a80fdaf4a426=
3 \
                     file://src/validator.c;beginline=3D4;endline=3D27;md5=
=3D281e1114ee6c486a1a0a4295986b9416"
=20
-SRC_URI =3D "http://www.freedesktop.org/software/${BPN}/releases/${BP}.tar=
.xz"
+SRC_URI =3D "https://www.freedesktop.org/software/${BPN}/releases/${BP}.ta=
r.xz"
 SRC_URI[sha256sum] =3D "661f225be4c667abc4962f075717db4252b63c84480f6d37b2=
6050d029da8fa0"
=20
 DEPENDS =3D "glib-2.0"
diff --git a/meta/recipes-devtools/diffstat/diffstat_1.69.bb b/meta/recipes=
-devtools/diffstat/diffstat_1.69.bb
index 0c62537e8c..5c47c3a6fc 100644
--- a/meta/recipes-devtools/diffstat/diffstat_1.69.bb
+++ b/meta/recipes-devtools/diffstat/diffstat_1.69.bb
@@ -7,7 +7,7 @@ SECTION =3D "devel"
 LICENSE =3D "X11"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D53d95e97e08db153daa45bfe4e4be37=
e"
=20
-SRC_URI =3D "http://invisible-mirror.net/archives/${BPN}/${BP}.tgz \
+SRC_URI =3D "https://invisible-mirror.net/archives/${BPN}/${BP}.tgz \
            file://run-ptest \
            file://standard-autoconf.patch \
            file://avoid-check-user-break-cc.patch \
diff --git a/meta/recipes-devtools/intltool/intltool_0.51.0.bb b/meta/recip=
es-devtools/intltool/intltool_0.51.0.bb
index d582c87fdc..a8af6c8b1f 100644
--- a/meta/recipes-devtools/intltool/intltool_0.51.0.bb
+++ b/meta/recipes-devtools/intltool/intltool_0.51.0.bb
@@ -5,7 +5,7 @@ SECTION =3D "devel"
 LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D94d55d512a9ba36caa9b7df079bae19=
f"
=20
-SRC_URI =3D "http://launchpad.net/${BPN}/trunk/${PV}/+download/${BP}.tar.g=
z \
+SRC_URI =3D "https://launchpad.net/${BPN}/trunk/${PV}/+download/${BP}.tar.=
gz \
            file://intltool-nowarn.patch \
            file://perl-522-deprecations.patch \
            file://remove-perl-check.patch \
diff --git a/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb b/meta/r=
ecipes-devtools/libedit/libedit_20260512-3.1.bb
index 9d1b9a9972..5e8577f110 100644
--- a/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb
+++ b/meta/recipes-devtools/libedit/libedit_20260512-3.1.bb
@@ -10,7 +10,7 @@ DEPENDS =3D "ncurses"
=20
 inherit autotools
=20
-SRC_URI =3D "http://www.thrysoee.dk/editline/${BP}.tar.gz \
+SRC_URI =3D "https://www.thrysoee.dk/editline/${BP}.tar.gz \
            file://0001-include-stdc-predef.patch \
            "
 SRC_URI[sha256sum] =3D "432d5e7ea8b0116dd39f2eca7bc11d0eed77faa6b77ea526ac=
e89907c23ea4a0"
diff --git a/meta/recipes-devtools/lua/lua_5.5.1.bb b/meta/recipes-devtools=
/lua/lua_5.5.1.bb
index acf62fc855..f87bf1e36f 100644
--- a/meta/recipes-devtools/lua/lua_5.5.1.bb
+++ b/meta/recipes-devtools/lua/lua_5.5.1.bb
@@ -4,9 +4,9 @@ LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://doc/readme.html;beginline=3D299;endline=3D320=
;md5=3Dc3c162d21db328baa0fc31baece7c9d5"
 HOMEPAGE =3D "http://www.lua.org/"
=20
-SRC_URI =3D "http://www.lua.org/ftp/lua-${PV}.tar.gz;name=3Dtarballsrc \
+SRC_URI =3D "https://www.lua.org/ftp/lua-${PV}.tar.gz;name=3Dtarballsrc \
            file://lua.pc.in \
-           ${@bb.utils.contains('DISTRO_FEATURES', 'ptest', 'http://www.lu=
a.org/tests/lua-${PV_testsuites}-tests.tar.gz;name=3Dtarballtest file://run=
-ptest ', '', d)} \
+           ${@bb.utils.contains('DISTRO_FEATURES', 'ptest', 'https://www.l=
ua.org/tests/lua-${PV_testsuites}-tests.tar.gz;name=3Dtarballtest file://ru=
n-ptest ', '', d)} \
            "
=20
 # if no test suite matches PV release of Lua exactly, download the suite f=
or the closest Lua release.
diff --git a/meta/recipes-devtools/nasm/nasm_3.02.bb b/meta/recipes-devtool=
s/nasm/nasm_3.02.bb
index a0ced1486f..1d1ae738cc 100644
--- a/meta/recipes-devtools/nasm/nasm_3.02.bb
+++ b/meta/recipes-devtools/nasm/nasm_3.02.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D6178dc4f5355e405=
52448080e67a214b"
=20
 DEPENDS =3D "zlib"
=20
-SRC_URI =3D "http://www.nasm.us/pub/nasm/releasebuilds/${PV}/nasm-${PV}.ta=
r.xz \
+SRC_URI =3D "https://www.nasm.us/pub/nasm/releasebuilds/${PV}/nasm-${PV}.t=
ar.xz \
            file://0001-stdlib-Add-strlcat.patch \
            file://0002-Add-debug-prefix-map-option.patch \
            file://CVE-2026-6067.patch \
diff --git a/meta/recipes-devtools/opkg/opkg_0.10.0.bb b/meta/recipes-devto=
ols/opkg/opkg_0.10.0.bb
index 8563c85780..de6c1dfad6 100644
--- a/meta/recipes-devtools/opkg/opkg_0.10.0.bb
+++ b/meta/recipes-devtools/opkg/opkg_0.10.0.bb
@@ -12,7 +12,7 @@ DEPENDS =3D "libarchive zstd"
=20
 PE =3D "1"
=20
-SRC_URI =3D "http://downloads.yoctoproject.org/releases/${BPN}/${BPN}-${PV=
}.tar.gz \
+SRC_URI =3D "https://downloads.yoctoproject.org/releases/${BPN}/${BPN}-${P=
V}.tar.gz \
            file://opkg.conf \
            file://0001-opkg_conf-create-opkg.lock-in-run-instead-of-var-ru=
n.patch \
            file://0002-config.h.in-add-missing-WITH_SHA256-define.patch \
diff --git a/meta/recipes-devtools/orc/orc_0.4.44.bb b/meta/recipes-devtool=
s/orc/orc_0.4.44.bb
index 98e2291532..a189ab2455 100644
--- a/meta/recipes-devtools/orc/orc_0.4.44.bb
+++ b/meta/recipes-devtools/orc/orc_0.4.44.bb
@@ -4,7 +4,7 @@ DESCRIPTION =3D "Optimised Inner Loop Runtime Compiler is a=
 Library and set of too
 LICENSE =3D "BSD-2-Clause AND BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D1400bd9d09e8af56b9ec982b3d85797=
e"
=20
-SRC_URI =3D "http://gstreamer.freedesktop.org/src/orc/orc-${PV}.tar.xz"
+SRC_URI =3D "https://gstreamer.freedesktop.org/src/orc/orc-${PV}.tar.xz"
 SRC_URI[sha256sum] =3D "4aeb97aea2b58224029dc2b23d7d064cfa990cb4fb8c4da440=
bcbe9c95bc5d2d"
=20
 inherit meson pkgconfig
diff --git a/meta/recipes-devtools/perl/libxml-perl_0.08.bb b/meta/recipes-=
devtools/perl/libxml-perl_0.08.bb
index 7f92f92436..89c7497540 100644
--- a/meta/recipes-devtools/perl/libxml-perl_0.08.bb
+++ b/meta/recipes-devtools/perl/libxml-perl_0.08.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM =3D "file://README;beginline=3D33;endlin=
e=3D35;md5=3D1705549eef7577a3d6
=20
 DEPENDS +=3D "libxml-parser-perl"
=20
-SRC_URI =3D "http://www.cpan.org/modules/by-module/XML/${BPN}-${PV}.tar.gz=
"
+SRC_URI =3D "https://www.cpan.org/modules/by-module/XML/${BPN}-${PV}.tar.g=
z"
=20
 SRC_URI[sha256sum] =3D "4571059b7b5d48b7ce52b01389e95d798bf5cf2020523c153f=
f27b498153c9cb"
=20
diff --git a/meta/recipes-devtools/perl/libxml-simple-perl_2.25.bb b/meta/r=
ecipes-devtools/perl/libxml-simple-perl_2.25.bb
index d4f0062cc6..2079242c0f 100644
--- a/meta/recipes-devtools/perl/libxml-simple-perl_2.25.bb
+++ b/meta/recipes-devtools/perl/libxml-simple-perl_2.25.bb
@@ -10,7 +10,7 @@ LICENSE =3D "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Dcf206df8c9fe775f1d4c484386491ea=
c"
 DEPENDS +=3D "libxml-parser-perl"
=20
-SRC_URI =3D "http://www.cpan.org/modules/by-module/XML/XML-Simple-${PV}.ta=
r.gz"
+SRC_URI =3D "https://www.cpan.org/modules/by-module/XML/XML-Simple-${PV}.t=
ar.gz"
=20
 SRC_URI[sha256sum] =3D "531fddaebea2416743eb5c4fdfab028f502123d9a220405a41=
00e68fc480dbf8"
=20
diff --git a/meta/recipes-devtools/pseudo/pseudo_git.bb b/meta/recipes-devt=
ools/pseudo/pseudo_git.bb
index 943582b8dd..11fa713463 100644
--- a/meta/recipes-devtools/pseudo/pseudo_git.bb
+++ b/meta/recipes-devtools/pseudo/pseudo_git.bb
@@ -5,10 +5,10 @@ SRC_URI =3D "git://git.yoctoproject.org/pseudo;branch=3Dm=
aster;protocol=3Dhttps \
            file://fallback-group \
            "
 SRC_URI:append:class-native =3D " \
-    http://downloads.yoctoproject.org/mirror/sources/pseudo-prebuilt-2.33.=
tar.xz;subdir=3D${BB_GIT_DEFAULT_DESTSUFFIX}/prebuilt;name=3Dprebuilt \
+    https://downloads.yoctoproject.org/mirror/sources/pseudo-prebuilt-2.33=
.tar.xz;subdir=3D${BB_GIT_DEFAULT_DESTSUFFIX}/prebuilt;name=3Dprebuilt \
     file://older-glibc-symbols.patch"
 SRC_URI:append:class-nativesdk =3D " \
-    http://downloads.yoctoproject.org/mirror/sources/pseudo-prebuilt-2.33.=
tar.xz;subdir=3D${BB_GIT_DEFAULT_DESTSUFFIX}/prebuilt;name=3Dprebuilt \
+    https://downloads.yoctoproject.org/mirror/sources/pseudo-prebuilt-2.33=
.tar.xz;subdir=3D${BB_GIT_DEFAULT_DESTSUFFIX}/prebuilt;name=3Dprebuilt \
     file://older-glibc-symbols.patch"
 SRC_URI[prebuilt.sha256sum] =3D "ed9f456856e9d86359f169f46a70ad7be4190d604=
0282b84c8d97b99072485aa"
=20
diff --git a/meta/recipes-devtools/python/python3_3.15.2.bb b/meta/recipes-=
devtools/python/python3_3.15.2.bb
index bc273ea0ed..65c1f0294f 100644
--- a/meta/recipes-devtools/python/python3_3.15.2.bb
+++ b/meta/recipes-devtools/python/python3_3.15.2.bb
@@ -6,7 +6,7 @@ SECTION =3D "devel/python"
=20
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D224f30639105a6ab845e068c2d0903f=
f"
=20
-SRC_URI =3D "http://www.python.org/ftp/python/${PV}/Python-${PV}.tar.xz \
+SRC_URI =3D "https://www.python.org/ftp/python/${PV}/Python-${PV}.tar.xz \
            file://run-ptest \
            file://create_manifest3.py \
            file://get_module_deps3.py \
diff --git a/meta/recipes-devtools/ruby/ruby_4.0.10.bb b/meta/recipes-devto=
ols/ruby/ruby_4.0.10.bb
index 3151cbbccf..aae423368a 100644
--- a/meta/recipes-devtools/ruby/ruby_4.0.10.bb
+++ b/meta/recipes-devtools/ruby/ruby_4.0.10.bb
@@ -18,7 +18,7 @@ DEPENDS:append:class-target =3D " ruby-native"
 DEPENDS:append:class-nativesdk =3D " ruby-native"
=20
 SHRT_VER =3D "${@oe.utils.trim_version("${PV}", 2)}"
-SRC_URI =3D "http://cache.ruby-lang.org/pub/ruby/${SHRT_VER}/ruby-${PV}.ta=
r.gz \
+SRC_URI =3D "https://cache.ruby-lang.org/pub/ruby/${SHRT_VER}/ruby-${PV}.t=
ar.gz \
            file://0001-extmk-fix-cross-compilation-of-external-gems.patch =
\
            file://0002-Obey-LDFLAGS-for-the-link-of-libruby.patch \
            file://run-ptest \
diff --git a/meta/recipes-devtools/unifdef/unifdef_2.12.bb b/meta/recipes-d=
evtools/unifdef/unifdef_2.12.bb
index e3bd4eb0f9..6ef4bb4d68 100644
--- a/meta/recipes-devtools/unifdef/unifdef_2.12.bb
+++ b/meta/recipes-devtools/unifdef/unifdef_2.12.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D3498caf346f6b779=
34882101749ada23 \
                     file://unifdef.c;endline=3D32;md5=3D6f4ee8085d6e6ab0f7=
cb4390e1a9c497 \
                     "
=20
-SRC_URI =3D "http://dotat.at/prog/${BPN}/${BP}.tar.xz \
+SRC_URI =3D "https://dotat.at/prog/${BPN}/${BP}.tar.xz \
            file://0001-Don-t-use-C23-constexpr-keyword.patch"
 SRC_URI[sha256sum] =3D "43ce0f02ecdcdc723b2475575563ddb192e988c886d368260b=
c0a63aee3ac400"
=20
diff --git a/meta/recipes-extended/iptables/iptables_1.8.13.bb b/meta/recip=
es-extended/iptables/iptables_1.8.13.bb
index f2a4f402ae..38d2e0b9c1 100644
--- a/meta/recipes-extended/iptables/iptables_1.8.13.bb
+++ b/meta/recipes-extended/iptables/iptables_1.8.13.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Db234ee4d69f5fce4=
486a80fdaf4a4263 \
                     file://iptables/iptables.c;beginline=3D13;endline=3D25=
;md5=3Dc5cffd09974558cf27d0f763df2a12dc \
 "
=20
-SRC_URI =3D "http://netfilter.org/pub/iptables/iptables-${PV}.tar.xz \
+SRC_URI =3D "https://netfilter.org/pub/iptables/iptables-${PV}.tar.xz \
            file://iptables.service \
            file://iptables.rules \
            file://ip6tables.service \
diff --git a/meta/recipes-extended/less/less_704.bb b/meta/recipes-extended=
/less/less_704.bb
index dc841a9ae6..614f7d1401 100644
--- a/meta/recipes-extended/less/less_704.bb
+++ b/meta/recipes-extended/less/less_704.bb
@@ -25,7 +25,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D1ebbd3e34237af=
26da5dc08a4e440464 \
                     "
 DEPENDS =3D "ncurses"
=20
-SRC_URI =3D "http://www.greenwoodsoftware.com/${BPN}/${BPN}-${PV}.tar.gz \
+SRC_URI =3D "https://www.greenwoodsoftware.com/${BPN}/${BPN}-${PV}.tar.gz =
\
            file://run-ptest \
            "
=20
diff --git a/meta/recipes-extended/lighttpd/lighttpd_1.4.85.bb b/meta/recip=
es-extended/lighttpd/lighttpd_1.4.85.bb
index 54d8c91647..45ae6c73c5 100644
--- a/meta/recipes-extended/lighttpd/lighttpd_1.4.85.bb
+++ b/meta/recipes-extended/lighttpd/lighttpd_1.4.85.bb
@@ -10,7 +10,7 @@ SECTION =3D "net"
 RDEPENDS:${PN} =3D "lighttpd-module-dirlisting"
 RRECOMMENDS:${PN} =3D "lighttpd-module-accesslog"
=20
-SRC_URI =3D "http://download.lighttpd.net/lighttpd/releases-1.4.x/lighttpd=
-${PV}.tar.xz \
+SRC_URI =3D "https://download.lighttpd.net/lighttpd/releases-1.4.x/lighttp=
d-${PV}.tar.xz \
            file://index.html.lighttpd \
            file://lighttpd.conf \
            file://lighttpd \
diff --git a/meta/recipes-extended/pigz/pigz_2.8.bb b/meta/recipes-extended=
/pigz/pigz_2.8.bb
index 9c949097c4..83d3598350 100644
--- a/meta/recipes-extended/pigz/pigz_2.8.bb
+++ b/meta/recipes-extended/pigz/pigz_2.8.bb
@@ -8,7 +8,7 @@ SECTION =3D "console/utils"
 LICENSE =3D "Apache-2.0 AND Zlib"
 LIC_FILES_CHKSUM =3D "file://pigz.c;md5=3D9ae6dee8ceba9610596ed0ada493d142=
;beginline=3D7;endline=3D21"
=20
-SRC_URI =3D "http://zlib.net/${BPN}/fossils/${BP}.tar.gz"
+SRC_URI =3D "https://zlib.net/${BPN}/fossils/${BP}.tar.gz"
 SRC_URI[sha256sum] =3D "eb872b4f0e1f0ebe59c9f7bd8c506c4204893ba6a8492de31d=
f416f0d5170fd0"
 PROVIDES:class-native +=3D "gzip-native"
=20
diff --git a/meta/recipes-extended/slang/slang_2.3.3.bb b/meta/recipes-exte=
nded/slang/slang_2.3.3.bb
index 67d1d62eba..7155969a72 100644
--- a/meta/recipes-extended/slang/slang_2.3.3.bb
+++ b/meta/recipes-extended/slang/slang_2.3.3.bb
@@ -14,7 +14,7 @@ DEPENDS =3D "ncurses virtual/libiconv"
 LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Da52a18a472d4f7e45479b06563717c0=
2"
=20
-SRC_URI =3D "http://www.jedsoft.org/releases/${BPN}/${BP}.tar.bz2 \
+SRC_URI =3D "https://www.jedsoft.org/releases/${BPN}/${BP}.tar.bz2 \
            file://no-x.patch \
            file://dont-link-to-host.patch \
            file://test-add-output-in-the-format-result-testname.patch \
diff --git a/meta/recipes-extended/timezone/timezone.inc b/meta/recipes-ext=
ended/timezone/timezone.inc
index d8dd7a3bce..dc624c3cc2 100644
--- a/meta/recipes-extended/timezone/timezone.inc
+++ b/meta/recipes-extended/timezone/timezone.inc
@@ -8,8 +8,8 @@ LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Dc679c9d6b02bc275=
7b3eaf8f53c43fba"
=20
 PV =3D "2026f"
=20
-SRC_URI =3D "http://www.iana.org/time-zones/repository/releases/tzcode${PV=
}.tar.gz;name=3Dtzcode;subdir=3Dtz \
-           http://www.iana.org/time-zones/repository/releases/tzdata${PV}.=
tar.gz;name=3Dtzdata;subdir=3Dtz \
+SRC_URI =3D "https://www.iana.org/time-zones/repository/releases/tzcode${P=
V}.tar.gz;name=3Dtzcode;subdir=3Dtz \
+           https://www.iana.org/time-zones/repository/releases/tzdata${PV}=
.tar.gz;name=3Dtzdata;subdir=3Dtz \
            "
=20
 S =3D "${UNPACKDIR}/tz"
diff --git a/meta/recipes-graphics/cairo/cairo_1.18.6.bb b/meta/recipes-gra=
phics/cairo/cairo_1.18.6.bb
index 138ad7492b..8582438aef 100644
--- a/meta/recipes-graphics/cairo/cairo_1.18.6.bb
+++ b/meta/recipes-graphics/cairo/cairo_1.18.6.bb
@@ -27,7 +27,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3De73e999e0c72b5=
ac9012424fa157ad77 \
=20
 DEPENDS =3D "fontconfig freetype glib-2.0 libpng pixman zlib"
=20
-SRC_URI =3D "http://cairographics.org/releases/cairo-${PV}.tar.xz \
+SRC_URI =3D "https://cairographics.org/releases/cairo-${PV}.tar.xz \
            file://cairo-get_bitmap_surface-bsc1036789-CVE-2017-7475.diff \
           "
=20
diff --git a/meta/recipes-graphics/drm/libdrm_2.4.134.bb b/meta/recipes-gra=
phics/drm/libdrm_2.4.134.bb
index d344dc830f..dc4c3d3b7d 100644
--- a/meta/recipes-graphics/drm/libdrm_2.4.134.bb
+++ b/meta/recipes-graphics/drm/libdrm_2.4.134.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM =3D "file://xf86drm.c;beginline=3D9;endl=
ine=3D32;md5=3Dc8a3b961af7667c5
 PROVIDES =3D "drm"
 DEPENDS =3D "libpthread-stubs"
=20
-SRC_URI =3D "http://dri.freedesktop.org/libdrm/${BP}.tar.xz \
+SRC_URI =3D "https://dri.freedesktop.org/libdrm/${BP}.tar.xz \
           "
=20
 SRC_URI[sha256sum] =3D "ac5e74d157830eb8bee44c6a6bf3ad49774ef0dd2a72bdad74=
a8f20308b52a95"
diff --git a/meta/recipes-graphics/startup-notification/startup-notificatio=
n_0.12.bb b/meta/recipes-graphics/startup-notification/startup-notification=
_0.12.bb
index bdc91d7455..5ce60435a2 100644
--- a/meta/recipes-graphics/startup-notification/startup-notification_0.12.=
bb
+++ b/meta/recipes-graphics/startup-notification/startup-notification_0.12.=
bb
@@ -21,7 +21,7 @@ inherit autotools pkgconfig features_check
 # depends on virtual/libx11
 REQUIRED_DISTRO_FEATURES =3D "x11"
=20
-SRC_URI =3D "http://www.freedesktop.org/software/startup-notification/rele=
ases/${BPN}-${PV}.tar.gz \
+SRC_URI =3D "https://www.freedesktop.org/software/startup-notification/rel=
eases/${BPN}-${PV}.tar.gz \
            file://obsolete_automake_macros.patch \
            file://time_t.patch \
 "
diff --git a/meta/recipes-graphics/wayland/mtdev_1.1.7.bb b/meta/recipes-gr=
aphics/wayland/mtdev_1.1.7.bb
index 24803c4238..f81084dcea 100644
--- a/meta/recipes-graphics/wayland/mtdev_1.1.7.bb
+++ b/meta/recipes-graphics/wayland/mtdev_1.1.7.bb
@@ -11,7 +11,7 @@ SECTION =3D "libs"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dea6bd0268bb0fcd6b27698616ceee5d=
6"
=20
-SRC_URI =3D "http://bitmath.org/code/${BPN}/${BP}.tar.bz2"
+SRC_URI =3D "https://bitmath.org/code/${BPN}/${BP}.tar.bz2"
 SRC_URI[sha256sum] =3D "a107adad2101fecac54ac7f9f0e0a0dd155d954193da55c234=
0c97f2ff1d814e"
=20
 inherit autotools pkgconfig
diff --git a/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb b/meta/=
recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb
index 62384e6d2e..5ecc6d59da 100644
--- a/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb
+++ b/meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb
@@ -7,7 +7,7 @@ SECTION =3D "x11/libs"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D6edc1fea03d959f0c2d743fe5ca746a=
d"
=20
-SRC_URI =3D "http://xcb.freedesktop.org/dist/${BP}.tar.xz"
+SRC_URI =3D "https://xcb.freedesktop.org/dist/${BP}.tar.xz"
 SRC_URI[sha256sum] =3D "59da566decceba7c2a7970a4a03b48d9905f1262ff94410a64=
9224e33d2442bc"
=20
 inherit autotools
diff --git a/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb b/meta/recipes=
-graphics/xorg-lib/libxcb_1.17.0.bb
index 0e7538cda5..17ed2ff119 100644
--- a/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb
+++ b/meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb
@@ -9,7 +9,7 @@ SECTION =3D "x11/libs"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dd763b081cb10c223435b01e00dc0aba=
7"
=20
-SRC_URI =3D "http://xcb.freedesktop.org/dist/libxcb-${PV}.tar.xz \
+SRC_URI =3D "https://xcb.freedesktop.org/dist/libxcb-${PV}.tar.xz \
            file://0001-use-_Alignof-to-avoid-UB-in-ALIGNOF.patch"
=20
 SRC_URI[sha256sum] =3D "599ebf9996710fea71622e6e184f3a8ad5b43d0e5fa8c4e407=
123c88a59a6d55"
diff --git a/meta/recipes-graphics/xorg-lib/xcb-util.inc b/meta/recipes-gra=
phics/xorg-lib/xcb-util.inc
index cae1d28786..8578138246 100644
--- a/meta/recipes-graphics/xorg-lib/xcb-util.inc
+++ b/meta/recipes-graphics/xorg-lib/xcb-util.inc
@@ -15,7 +15,7 @@ SECTION =3D "x11/libs"
=20
 DEPENDS =3D "util-macros-native gperf-native libxcb"
=20
-SRC_URI =3D "http://xcb.freedesktop.org/dist/${BPN}-${PV}.tar.xz"
+SRC_URI =3D "https://xcb.freedesktop.org/dist/${BPN}-${PV}.tar.xz"
=20
 inherit autotools pkgconfig features_check
=20
diff --git a/meta/recipes-graphics/xorg-lib/xcb-util_0.4.1.bb b/meta/recipe=
s-graphics/xorg-lib/xcb-util_0.4.1.bb
index 0da004f907..41fe8c1b2f 100644
--- a/meta/recipes-graphics/xorg-lib/xcb-util_0.4.1.bb
+++ b/meta/recipes-graphics/xorg-lib/xcb-util_0.4.1.bb
@@ -1,6 +1,6 @@
 require xcb-util.inc
=20
-SRC_URI =3D "http://xcb.freedesktop.org/dist/${BPN}-${PV}.tar.xz"
+SRC_URI =3D "https://xcb.freedesktop.org/dist/${BPN}-${PV}.tar.xz"
=20
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://src/xcb_aux.c;endline=3D30;md5=3Dae305b9c2a38=
f9ba27060191046a6460 \
diff --git a/meta/recipes-graphics/xrestop/xrestop_0.4.bb b/meta/recipes-gr=
aphics/xrestop/xrestop_0.4.bb
index 0c237fcf56..e6758fd85b 100644
--- a/meta/recipes-graphics/xrestop/xrestop_0.4.bb
+++ b/meta/recipes-graphics/xrestop/xrestop_0.4.bb
@@ -13,7 +13,7 @@ SECTION =3D "x11/utils"
=20
 DEPENDS =3D "libxres libxext virtual/libx11 ncurses"
=20
-SRC_URI =3D "http://downloads.yoctoproject.org/releases/xrestop/xrestop-${=
PV}.tar.gz"
+SRC_URI =3D "https://downloads.yoctoproject.org/releases/xrestop/xrestop-$=
{PV}.tar.gz"
=20
 SRC_URI[sha256sum] =3D "67c2fc94a7ecedbaae0d1837e82e93d1d98f4a6d759828860e=
552119af3ce257"
=20
diff --git a/meta/recipes-multimedia/flac/flac_1.5.0.bb b/meta/recipes-mult=
imedia/flac/flac_1.5.0.bb
index d982825f7f..851c2c9ba6 100644
--- a/meta/recipes-multimedia/flac/flac_1.5.0.bb
+++ b/meta/recipes-multimedia/flac/flac_1.5.0.bb
@@ -13,7 +13,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING.FDL;md5=3D802e79e394=
e372d01e863e3f4058cf40 \
                     file://include/FLAC/all.h;beginline=3D65;endline=3D70;=
md5=3D39aaf5e03c7364363884c8b8ddda8eea \
                     "
=20
-SRC_URI =3D "http://downloads.xiph.org/releases/flac/${BP}.tar.xz \
+SRC_URI =3D "https://downloads.xiph.org/releases/flac/${BP}.tar.xz \
            file://0001-API-documentation-replace-modules.html-by-topics.ht=
m.patch"
=20
 SRC_URI[sha256sum] =3D "f2c1c76592a82ffff8413ba3c4a1299b6c7ab06c734dee03fd=
88630485c2b920"
diff --git a/meta/recipes-multimedia/libogg/libogg_1.3.6.bb b/meta/recipes-=
multimedia/libogg/libogg_1.3.6.bb
index 4810f156f2..eb5d5eb620 100644
--- a/meta/recipes-multimedia/libogg/libogg_1.3.6.bb
+++ b/meta/recipes-multimedia/libogg/libogg_1.3.6.bb
@@ -9,7 +9,7 @@ LICENSE =3D "BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Ddb1b7a668b2a6f47b2af88fb008ad55=
5 \
                     file://include/ogg/ogg.h;beginline=3D1;endline=3D11;md=
5=3Deda812856f13a3b1326eb8f020cc3b0b"
=20
-SRC_URI =3D "http://downloads.xiph.org/releases/ogg/${BP}.tar.xz"
+SRC_URI =3D "https://downloads.xiph.org/releases/ogg/${BP}.tar.xz"
=20
 SRC_URI[sha256sum] =3D "5c8253428e181840cd20d41f3ca16557a9cc04bad4a3d04cce=
84808677fa1061"
=20
diff --git a/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb b/meta/re=
cipes-multimedia/libtheora/libtheora_1.2.0.bb
index bacaf3aee6..04778192a4 100644
--- a/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb
+++ b/meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb
@@ -7,7 +7,7 @@ LICENSE =3D "BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Dcf91718f59eb6a83d06dc7bcaf41113=
2"
 DEPENDS =3D "libogg"
=20
-SRC_URI =3D "http://downloads.xiph.org/releases/theora/libtheora-${PV}.tar=
.xz \
+SRC_URI =3D "https://downloads.xiph.org/releases/theora/libtheora-${PV}.ta=
r.xz \
            file://0001-add-missing-files.patch"
=20
 SRC_URI[sha256sum] =3D "ebdf77a8f5c0a8f7a9e42323844fa09502b34eb1d1fece7b5f=
54da41fe2122ec"
diff --git a/meta/recipes-multimedia/libtiff/tiff_4.7.2.bb b/meta/recipes-m=
ultimedia/libtiff/tiff_4.7.2.bb
index 1f6245f02d..18bfe10ef7 100644
--- a/meta/recipes-multimedia/libtiff/tiff_4.7.2.bb
+++ b/meta/recipes-multimedia/libtiff/tiff_4.7.2.bb
@@ -8,7 +8,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE.md;md5=3D4ab490c3088a0=
acff254eb2f8c577547"
=20
 CVE_PRODUCT =3D "libtiff"
=20
-SRC_URI =3D "http://download.osgeo.org/libtiff/tiff-${PV}.tar.gz \
+SRC_URI =3D "https://download.osgeo.org/libtiff/tiff-${PV}.tar.gz \
 	   "
=20
 SRC_URI[sha256sum] =3D "672bd7d10aee4606171afb864f3570b83340f6a33e2c186dc0=
512f7145ffdf6a"
diff --git a/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb b/meta/re=
cipes-multimedia/libvorbis/libvorbis_1.3.7.bb
index d5bf5ff0fa..d53639971e 100644
--- a/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb
+++ b/meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb
@@ -10,7 +10,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D73d9c8942c60b8=
46c3bad13cc6c2e520 \
                     file://include/vorbis/vorbisenc.h;beginline=3D1;endlin=
e=3D11;md5=3Dc95a4ac2b4125f00a9acf61449ebb843"
 DEPENDS =3D "libogg"
=20
-SRC_URI =3D "http://downloads.xiph.org/releases/vorbis/${BP}.tar.xz \
+SRC_URI =3D "https://downloads.xiph.org/releases/vorbis/${BP}.tar.xz \
            file://0001-configure-Check-for-clang.patch \
           "
 SRC_URI[sha256sum] =3D "b33cc4934322bcbf6efcbacf49e3ca01aadbea4114ec9589d1=
b1e9d20f72954b"
diff --git a/meta/recipes-multimedia/speex/speex_1.2.1.bb b/meta/recipes-mu=
ltimedia/speex/speex_1.2.1.bb
index 2a174db0aa..74d13b86ed 100644
--- a/meta/recipes-multimedia/speex/speex_1.2.1.bb
+++ b/meta/recipes-multimedia/speex/speex_1.2.1.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Deff3f76350f52a99=
a3df5eec6b79c02a \
 DEPENDS =3D "libogg speexdsp"
=20
 SRC_URI =3D " \
-    http://downloads.xiph.org/releases/speex/speex-${PV}.tar.gz \
+    https://downloads.xiph.org/releases/speex/speex-${PV}.tar.gz \
     file://CVE-2026-116741.patch \
 "
 UPSTREAM_CHECK_REGEX =3D "speex-(?P<pver>\d+(\.\d+)+)\.tar"
diff --git a/meta/recipes-multimedia/speex/speexdsp_1.2.1.bb b/meta/recipes=
-multimedia/speex/speexdsp_1.2.1.bb
index 435b56bbb8..469a0b9a82 100644
--- a/meta/recipes-multimedia/speex/speexdsp_1.2.1.bb
+++ b/meta/recipes-multimedia/speex/speexdsp_1.2.1.bb
@@ -5,7 +5,7 @@ SECTION =3D "libs"
 LICENSE =3D "BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Deff3f76350f52a99a3df5eec6b79c02=
a"
=20
-SRC_URI =3D "http://downloads.xiph.org/releases/speex/speexdsp-${PV}.tar.g=
z"
+SRC_URI =3D "https://downloads.xiph.org/releases/speex/speexdsp-${PV}.tar.=
gz"
=20
 UPSTREAM_CHECK_REGEX =3D "speexdsp-(?P<pver>\d+(\.\d+)+)\.tar"
=20
diff --git a/meta/recipes-sato/libptytty/libptytty_2.0.bb b/meta/recipes-sa=
to/libptytty/libptytty_2.0.bb
index 1199f0f44b..85223a522b 100644
--- a/meta/recipes-sato/libptytty/libptytty_2.0.bb
+++ b/meta/recipes-sato/libptytty/libptytty_2.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE =3D "http://software.schmorp.de/pkg/libptytty.html=
"
 LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D59530bdf33659b29e73d4adb9f9f655=
2"
=20
-SRC_URI =3D "http://dist.schmorp.de/libptytty/libptytty-${PV}.tar.gz \
+SRC_URI =3D "https://dist.schmorp.de/libptytty/libptytty-${PV}.tar.gz \
            file://0001-CMakeLists.txt-do-not-run-cross-binary.patch \
            "
 SRC_URI[sha256sum] =3D "8033ed3aadf28759660d4f11f2d7b030acf2a6890cb0f7926f=
b0cfa6739d31f7"
diff --git a/meta/recipes-sato/rxvt-unicode/rxvt-unicode.inc b/meta/recipes=
-sato/rxvt-unicode/rxvt-unicode.inc
index 80791ca511..ceb59726bd 100644
--- a/meta/recipes-sato/rxvt-unicode/rxvt-unicode.inc
+++ b/meta/recipes-sato/rxvt-unicode/rxvt-unicode.inc
@@ -8,7 +8,7 @@ same time, including Xft fonts."
 HOMEPAGE =3D "https://rxvt.org/"
 DEPENDS =3D "virtual/libx11 libxt libxft gdk-pixbuf libxmu libptytty ncurs=
es-native"
=20
-SRC_URI =3D "http://dist.schmorp.de/rxvt-unicode/Attic/rxvt-unicode-${PV}.=
tar.bz2 \
+SRC_URI =3D "https://dist.schmorp.de/rxvt-unicode/Attic/rxvt-unicode-${PV}=
.tar.bz2 \
 	   file://xwc.patch \
 	   file://rxvt.desktop \
 	   file://rxvt.png \
diff --git a/meta/recipes-support/itstool/itstool_2.0.7.bb b/meta/recipes-s=
upport/itstool/itstool_2.0.7.bb
index 3f0e9aaa52..fade3878bc 100644
--- a/meta/recipes-support/itstool/itstool_2.0.7.bb
+++ b/meta/recipes-support/itstool/itstool_2.0.7.bb
@@ -14,7 +14,7 @@ inherit autotools python3native
=20
 DEPENDS =3D "python3-lxml-native"
=20
-SRC_URI =3D "http://files.itstool.org/${BPN}/${BPN}-${PV}.tar.bz2 \
+SRC_URI =3D "https://files.itstool.org/${BPN}/${BPN}-${PV}.tar.bz2 \
            file://0001-Fix-insufficiently-quoted-regular-expressions.patch=
 \
            file://0002-Switch-from-libxml2-to-lxml.patch \
            file://0003-Fix-element-check.patch \
diff --git a/meta/recipes-support/libdaemon/libdaemon_0.14.bb b/meta/recipe=
s-support/libdaemon/libdaemon_0.14.bb
index a0378802c9..2be317cbff 100644
--- a/meta/recipes-support/libdaemon/libdaemon_0.14.bb
+++ b/meta/recipes-support/libdaemon/libdaemon_0.14.bb
@@ -9,7 +9,7 @@ LICENSE =3D "LGPL-2.1-or-later"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D2d5025d4aa3495befef8f17206a5b0a=
1 \
                     file://libdaemon/daemon.h;beginline=3D9;endline=3D21;m=
d5=3Dbd9fbe57cd96d1a5848a8ba12d9a6bf4"
=20
-SRC_URI =3D "http://0pointer.de/lennart/projects/libdaemon/libdaemon-${PV}=
.tar.gz \
+SRC_URI =3D "https://0pointer.de/lennart/projects/libdaemon/libdaemon-${PV=
}.tar.gz \
            file://fix-includes.patch \
           "
=20
diff --git a/meta/recipes-support/libevdev/libevdev_1.14.0.bb b/meta/recipe=
s-support/libevdev/libevdev_1.14.0.bb
index dedc101db9..6629f9cc0a 100644
--- a/meta/recipes-support/libevdev/libevdev_1.14.0.bb
+++ b/meta/recipes-support/libevdev/libevdev_1.14.0.bb
@@ -8,7 +8,7 @@ SECTION =3D "libs"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D80c550b3197bcb8da7d7557ebcc3fc4=
6"
=20
-SRC_URI =3D "http://www.freedesktop.org/software/libevdev/${BP}.tar.xz"
+SRC_URI =3D "https://www.freedesktop.org/software/libevdev/${BP}.tar.xz"
 SRC_URI[sha256sum] =3D "5a0966c7110648665983848bad696c7acba614a2160d2865d5=
35397101007332"
=20
 inherit meson pkgconfig
diff --git a/meta/recipes-support/libssh2/libssh2_1.11.1.bb b/meta/recipes-=
support/libssh2/libssh2_1.11.1.bb
index c579749dc3..639bdcffc1 100644
--- a/meta/recipes-support/libssh2/libssh2_1.11.1.bb
+++ b/meta/recipes-support/libssh2/libssh2_1.11.1.bb
@@ -7,7 +7,7 @@ DEPENDS =3D "zlib"
 LICENSE =3D "BSD-3-Clause"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D2fbf8f834408079bf1fcbadb9814b1b=
c"
=20
-SRC_URI =3D "http://www.libssh2.org/download/${BP}.tar.gz \
+SRC_URI =3D "https://www.libssh2.org/download/${BP}.tar.gz \
            file://run-ptest \
            file://0001-Return-error-if-user-KEX-methods-are-invalid.patch =
\
            file://CVE-2026-7598.patch \
diff --git a/meta/recipes-support/liburcu/liburcu_0.15.7.bb b/meta/recipes-=
support/liburcu/liburcu_0.15.7.bb
index 18cf6a2e46..e6321815ce 100644
--- a/meta/recipes-support/liburcu/liburcu_0.15.7.bb
+++ b/meta/recipes-support/liburcu/liburcu_0.15.7.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM =3D "file://LICENSE.md;md5=3Dc2a92498b6e=
88e276f986877995425b8 \
                     file://include/urcu/uatomic/x86.h;beginline=3D1;endlin=
e=3D6;md5=3D358d69272ba7b5f85e29e342430d440c \
                     "
=20
-SRC_URI =3D "http://lttng.org/files/urcu/userspace-rcu-${PV}.tar.bz2 \
+SRC_URI =3D "https://lttng.org/files/urcu/userspace-rcu-${PV}.tar.bz2 \
            file://run-ptest \
            "
=20
diff --git a/meta/recipes-support/lzo/lzo_2.10.bb b/meta/recipes-support/lz=
o/lzo_2.10.bb
index fbf9f2dbac..6d020c4b0d 100644
--- a/meta/recipes-support/lzo/lzo_2.10.bb
+++ b/meta/recipes-support/lzo/lzo_2.10.bb
@@ -7,7 +7,7 @@ LICENSE =3D "GPL-2.0-or-later"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Db234ee4d69f5fce4486a80fdaf4a426=
3 \
                     file://src/lzo_init.c;beginline=3D5;endline=3D25;md5=
=3D9ae697ca01829b0a383c5d2d163e0108"
=20
-SRC_URI =3D "http://www.oberhumer.com/opensource/lzo/download/lzo-${PV}.ta=
r.gz \
+SRC_URI =3D "https://www.oberhumer.com/opensource/lzo/download/lzo-${PV}.t=
ar.gz \
            file://0001-Use-memcpy-instead-of-reinventing-it.patch \
 	   file://0001-Add-pkgconfigdir-to-solve-the-undefine-error.patch \
            file://run-ptest \
diff --git a/meta/recipes-support/lzop/lzop_1.04.bb b/meta/recipes-support/=
lzop/lzop_1.04.bb
index 5e70d05cb2..f41b26d4ff 100644
--- a/meta/recipes-support/lzop/lzop_1.04.bb
+++ b/meta/recipes-support/lzop/lzop_1.04.bb
@@ -12,7 +12,7 @@ LICENSE =3D "GPL-2.0-or-later"
 LIC_FILES_CHKSUM =3D "file://COPYING;md5=3Db234ee4d69f5fce4486a80fdaf4a426=
3 \
                     file://src/lzop.c;beginline=3D5;endline=3D21;md5=3D23d=
767de7754eb24b9e900b025cf7fc8"
=20
-SRC_URI =3D "http://www.lzop.org/download/${BP}.tar.gz"
+SRC_URI =3D "https://www.lzop.org/download/${BP}.tar.gz"
 SRC_URI[sha256sum] =3D "7e72b62a8a60aff5200a047eea0773a8fb205caf7acbe1774d=
95147f305a2f41"
=20
 inherit autotools
diff --git a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb b/meta/recipes-s=
upport/sqlite/sqlite3_3.55.0.bb
index 3d56ea9e12..db869255c1 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
@@ -19,7 +19,7 @@ SQLITE_PV =3D "${@sqlite_download_version(d)}"
 S =3D "${UNPACKDIR}/sqlite-autoconf-${SQLITE_PV}"
 B =3D "${WORKDIR}/build"
=20
-SRC_URI =3D "http://www.sqlite.org/2026/sqlite-autoconf-${SQLITE_PV}.tar.g=
z"
+SRC_URI =3D "https://www.sqlite.org/2026/sqlite-autoconf-${SQLITE_PV}.tar.=
gz"
 SRC_URI +=3D "file://0001-Add-option-to-disable-zlib.patch"
=20
 SRC_URI[sha256sum] =3D "1d9c4569215c99f8e8e1c4a8aa405a89105de45bb1ce010a6b=
fba9dfa74049e8"
diff --git a/meta/recipes-support/taglib/taglib_2.3.2.bb b/meta/recipes-sup=
port/taglib/taglib_2.3.2.bb
index 1156e44e67..b56f1cf973 100644
--- a/meta/recipes-support/taglib/taglib_2.3.2.bb
+++ b/meta/recipes-support/taglib/taglib_2.3.2.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING.LGPL;md5=3D4fbd65380cd=
d255951079008b364516c \
=20
 DEPENDS =3D "zlib utfcpp"
=20
-SRC_URI =3D "http://taglib.github.io/releases/${BP}.tar.gz"
+SRC_URI =3D "https://taglib.github.io/releases/${BP}.tar.gz"
=20
 SRC_URI[sha256sum] =3D "3ca2d8afaa7f1cf7f6ed10e511ebc368bfacd6dcaa3dbfa690=
b89e502e8963dc"
=20
