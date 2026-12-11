Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.18])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10976.1796993010940565341
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 04:43:31 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=cMVfbHgB;
 spf=pass (domain: est.tech, ip: 40.107.130.18, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UzopfRT2mcpA+OrFwS6nI7HNQUW9cG4+36NNDzJI/3l8a9cko7bNHO3/px2fG0DO7sYji4Kfk0qr9iIOCQD1WAiSLXYzLJmaZo73eTaUAUD7iGJkqs6WWwc9WmNvVk4+OAE+5EpGFT29d/Ibg6b4Uq9xysGS6FAV/QBfR4nHwN5Q3VhiZJOeuCT0auAgh0nRDaSG521+TSSHx59UNOcNQKYh+dTM63CEmW5Yx1jIIBfsbS5yyNbJ0/k5Ha0dysJMHUj7y6khS76FcMwiGFO9C07jVWcYVcEqNNehmgI7abOwo8hWEwwVqSHlO0EKr7fx00kOOCpnvfB3kAdkn+uQ1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MTDxyGl27G62MLD/+JHrtTbpbKpbRnK1OsfnXgaXGi8=;
 b=QCBhLPOEjzPoiVj+9fn967H0yw+O8qXjLJ9ZfV/1ae6c8rnK0z5+F+PZ+A9DvTD4GsF/+YkNBDH4yXGiEHp+dvEPSBXUzvKt7Sdd2OKojdzHsAjvuH2cyq1Fb0r0tZZ5o55MM8/vvmM6QUvUq+KPcEK0yGnc5W+hzCe1wU9VEF43xVv3xWO4FYIrLrYzEfWiU2Y53HKgnYJVEF4MSIqoYvoEFMgvafSVd+OdWDf7aBUZaEQv1CU/Qx4nK9IllXegtRn924d1Sdr36EyAivIZ3OC7Kl/ZDZAgtx5IYm3SD4Gyf/GB3y42G+32YqgNp58PRxfj2y53zwawzzGgZOTr6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MTDxyGl27G62MLD/+JHrtTbpbKpbRnK1OsfnXgaXGi8=;
 b=cMVfbHgBp4UzI5hrwZ/dIOW6VRfIrsoQGK+17vVzHstfbnqfiX00FU12WALfxaK2Gr/5HTFsebuIb9Set5xPOSALBYtTNLWbtwoeRi0pMvYh949NZv527Q49K8xz4WY8kgrNwALsnps30sMkoopRkgr9UKsrBhSFTInw4sYgQCPcDUlLlyF9jlADJ6gxhQ4K2sVFlvjYAJAOeWOJczb6PzmNVyphAzcnUV/W4a8XFdeEgPXLZ6EMKVBkTQ0bEnbaBWjit+5kH8+2in+JMDCHyXd7w8eWNw/PB7PZ1IFxN80/oqKjL3kHrTTCLNLz/NW7/bUcrQ81mOru3jEt9XGHQA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2017.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 12:43:26 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:43:26 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org,
	daniel.turull@ericsson.com
Subject: [PATCH 0/3] use https for SRC_URI
Date: Fri, 11 Dec 2026 13:43:21 +0100
Message-ID: <20261211124324.72512-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0595.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:295::12) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2017:EE_
X-MS-PublicTrafficType: Email
client-request-id: d4c1c390-3258-4aee-a3ff-db9de328c7ee
request-id: 899caedd-da25-49a7-a34f-08df578459b7
X-MS-Office365-Filtering-Correlation-Id: 899caedd-da25-49a7-a34f-08df578459b7
X-LD-Processed: d2585e63-66b9-44b6-a76e-4f4b217d97fd,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|261022105027099003|261026140227099003|261009223027099003|261021123027099003|261102123227099003|261021121427099003|261021135927099003|261028144727099003|10067099003|261026121527099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: KwW0577pnDztpIPcDWP52DNcACavCMihg51vs27eCbkVbqTWPic/9W+j6biv0BIJPWagfBmfRNCgx7gmdENNMTZXhyTGw+kKVr66Bg5whvb1gtbGw2PjLYjFQQfxcHexEyDJYFekTQ6ZBtLSPXg3CCgo9AxTtm3XcVGnura4asrvbYUlQfwUcTs7XqpDWaD+CLh97vx75eZ9ubdNzqrUdXmvkjbIZe1ROVj4eDxR8MAcVvxpOVaw8J4BRgPKCUfgV8618AeJZ33I7VZU5WX0AzVZ95qgaPFjcDghIURaiCFgVJ89e3uGZkD9WYYHMkyLxtXn2a5+EVUZQz0hXDc1/bmI8d9ofMqI64L1t6KNLC+strbTOsGbj16BndviosMXH8sKgxb6/L4MQkESO6KNceVh4hrCRpQ+k+hfZAWzWfbZ8KR49dlXm5ug9of4Gxv7FiLX2IXKWwDs6Goe8uELQ4YWA8HPybzpq77c//B4+exFrSih1JH8mZB/gLb/D7xL/zEUWFKPahNnuw2jiWWRO3EX0ivqbscqjYA0w7AlpwGyFKR4ttr/coGxaM8KYY4W2C/YoYiLq/yfQ/253KxHcNDzZ95W/cADBm/uHfrZhRjfDtrSiIrds9ltlBZxec41bT6GF6ohP1L4G21j0QUtHEsiIGYGyMzHZi0xD2yBGTg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(261022105027099003)(261026140227099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261021135927099003)(261028144727099003)(10067099003)(261026121527099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nfQ2jMiyqmc1p1nXDHz0umfjRy3CW+/elUrlBXMGqu7UBSBz6exexsAEN/uR?=
 =?us-ascii?Q?ZbJZb2feE5xMlj3EBDsBKn0u+1ZbJdxBpH9Gm9gyUbkqAPeS4KK5YzQlT0oN?=
 =?us-ascii?Q?vC2huwXwIkqpcOgHex2TFfc2InyYRua88zU771GsWbhsvDFhpwA+pl/1Ml4G?=
 =?us-ascii?Q?idLCBs+wpLGefIO2D7ZfHpOR10j1Psl8G7gtFhHs7d0IVKNag0FTWJDzZw4I?=
 =?us-ascii?Q?pcuAty+VSe/raXRLQA92V8sIlHmTDmDuSU3TWVtamW2782OldTcV7MLzEoQ/?=
 =?us-ascii?Q?fLPfN8JFKx5SKE0ayXD/w1VWPj7PWypaSQtiNR9CSCyP06I3rECuYQ6xx56T?=
 =?us-ascii?Q?zQ9AQzLjxZvGnObdy1FynY3o/0A/6OpY1kTn20EU8JfrvmanfomLACFdsLTL?=
 =?us-ascii?Q?JxMARPixyoBuCFcMrpMk66o2UtT/+lX+7kkMIikU/rcloCiqufzH90IOdvn2?=
 =?us-ascii?Q?m2lfTcam9DoNvBD9sGhxAkI9Te/h64pr4oXYLJy3wKn9Dm5tYvDHJVa6JZ+i?=
 =?us-ascii?Q?2+d070mAdPvbN3ed8a83Zsm8QkhYdxaY5Sj63P4dEWpvzYzJJ1Vrwrcc5Dih?=
 =?us-ascii?Q?or6mP5pO/wmOODYbkqp1+vxSYoeEHkuluX4EpCZvpsgASRvlUWgj2bvvBMkG?=
 =?us-ascii?Q?Uy52E0TCwVOx7A6xm60FXRn1Q+tJ7asBuQz85KsdJ1GIrdCLnTBFpmAPO8Xm?=
 =?us-ascii?Q?ySxA8yuA+niwdHxLZRW5i9Ntb4h7t2zcy1zCAMCzAotUuXGP9QjooMogTuqy?=
 =?us-ascii?Q?JKcd3r+SATA1vOOHxCfFaVZY2tmm3hhD/nctSnE+1Azeu+wolo46L4Q5TUjx?=
 =?us-ascii?Q?GVwqsIibDbnCBQr7hJMCgVK8n5mOnd/21/pxfUxhAhC+gh0xaXuKYwW63dPt?=
 =?us-ascii?Q?HQdjNgoawyuw6igvmm7rde/TvPD3YgcNvFZhkYlWXU5K5OtXTInQeUSRLumL?=
 =?us-ascii?Q?5i0SzrsLfQa42F8t0gbk2zUkxDpFAG8xXgjLv8YLfeT1+B3t64SY0l0RxXrL?=
 =?us-ascii?Q?LutTx+AMebiOEwGLWNuhbcc/Kk1XoyVgeSizSQMQvfqF8yPIHea57/g/vmIV?=
 =?us-ascii?Q?zTn40MoQtuQWt3AAd2wSrAHUf7H4ingZws2cGBnusuViN/KNHyHzD6J0dOFO?=
 =?us-ascii?Q?LT5bHy2Am9za95NCJx1RjUWbqSEHFd3+q2QEqWPKTZqI0mKyKzwGU0A/Q54f?=
 =?us-ascii?Q?JPIBak1XtNSEl2/f3MuDi2WJNS/wodI96yi95J5vaN4naisa9AcrZm7IU2Tj?=
 =?us-ascii?Q?Rg3sEWU0stkdE/SkyaZ0q14uPN/k581ibhT6d0aXcboY2sXBbR6ZPv1QAeKs?=
 =?us-ascii?Q?f54GhRHT/UCDMU2vYNCenS79V6UywRQ7Tu1cgbY2HtOKgED7wvkhR4GR68SL?=
 =?us-ascii?Q?GNSnQpxGxIGONiqvFWlGJyNkqGBmthfN0NUYWox/cygOEv9tvILi5Z7nDbJi?=
 =?us-ascii?Q?RM44ioFquDNGYN3XJXRSXL0mTRFos0OWWPYCfOHs5qApzO3VDjUMwRgaLHZl?=
 =?us-ascii?Q?Pg684kzHXc697R9ZYllX8eMFuJiSt1E2hlhlOQ7lpULKvRyvK8CXVnUGqQVv?=
 =?us-ascii?Q?rAGPlEOkydGGwuj1rXLvPpPMJ4JphVaqvR8UOVy+fvgX9oMyNuQDqqKDDZj5?=
 =?us-ascii?Q?2O2qwUu++FT0fkhclVTAQMKgXMRQgnGr7//saEbJ2/uVEeAvo8FJ/FHlzIOK?=
 =?us-ascii?Q?VpBWvXaqgSRMGVPknq1SfjhFsxOKmR6mImyJiWMpk49DKrpwVRlrWtMO52qI?=
 =?us-ascii?Q?Np4waBof0A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 899caedd-da25-49a7-a34f-08df578459b7
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:43:26.4381
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aYYZJYqYYQSo6tKycFBuBnfhjsBHTOCIGDINYorDgFvhwl0wH9FgJ5lX/oo7nqUtFB5ZxjiznqxEggWMhfhIbejk2sA7IjACcZmyoyg2J5E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2017
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 12:43:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252619
Content-Type: text/plain; charset="utf-8"

Move oe-core recipes from plain http and git:// to https, as was done
for meta-openembedded.

Patch 1 is a straight http -> https swap
Patches 2-3 change the host or path where the original does not serve https=
.
socat and libacpi stay on http as their hosts have no valid https.

Verified with 'bitbake -c fetch' from an empty DL_DIR with mirrors disabled

Jaipaul Cheernam (3):
  recipes: use https for SRC_URI
  mc,popt: use https for SRC_URI
  musl,mtd-utils,linux-yocto-custom: use https for git SRC_URI

 .../recipes-devtools/mtd/mtd-utils-selftest_git.bb          | 2 +-
 .../recipes-test/devtool/devtool-test-local_6.03.bb         | 2 +-
 meta-selftest/recipes-test/devtool/devtool-test-patch-gz.bb | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test1_1.5.3.bb     | 2 +-
 .../devtool/devtool-upgrade-test1_1.5.3.bb.upgraded         | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test3_1.5.3.bb     | 2 +-
 .../devtool/devtool-upgrade-test3_1.5.3.bb.upgraded         | 2 +-
 .../recipes-test/devtool/devtool-upgrade-test4_1.5.3.bb     | 2 +-
 .../devtool/devtool-upgrade-test4_1.5.3.bb.upgraded         | 2 +-
 meta-selftest/recipes-test/recipeutils/recipeutils-test.inc | 2 +-
 meta-skeleton/recipes-kernel/linux/linux-yocto-custom.bb    | 2 +-
 meta/lib/oeqa/selftest/cases/devtool.py                     | 6 +++---
 meta/recipes-bsp/pm-utils/pm-utils_1.4.1.bb                 | 2 +-
 meta/recipes-bsp/v86d/v86d_0.1.10.bb                        | 2 +-
 meta/recipes-connectivity/iw/iw_6.17.bb                     | 2 +-
 meta/recipes-connectivity/kea/kea_3.2.1.bb                  | 2 +-
 meta/recipes-connectivity/openssl/openssl_4.1.1.bb          | 2 +-
 .../wpa-supplicant/wpa-supplicant_2.12.2.bb                 | 2 +-
 meta/recipes-core/dropbear/dropbear_2026.94.bb              | 2 +-
 meta/recipes-core/libxml/libxml2_2.15.4.bb                  | 2 +-
 meta/recipes-core/musl/musl_git.bb                          | 2 +-
 .../desktop-file-utils/desktop-file-utils_0.29.bb           | 2 +-
 meta/recipes-devtools/diffstat/diffstat_1.69.bb             | 2 +-
 meta/recipes-devtools/intltool/intltool_0.51.0.bb           | 2 +-
 meta/recipes-devtools/libedit/libedit_20260512-3.1.bb       | 2 +-
 meta/recipes-devtools/lua/lua_5.5.1.bb                      | 4 ++--
 meta/recipes-devtools/mtd/mtd-utils_2.3.1.bb                | 2 +-
 meta/recipes-devtools/nasm/nasm_3.02.bb                     | 2 +-
 meta/recipes-devtools/opkg/opkg_0.10.0.bb                   | 2 +-
 meta/recipes-devtools/orc/orc_0.4.44.bb                     | 2 +-
 meta/recipes-devtools/perl/libxml-perl_0.08.bb              | 2 +-
 meta/recipes-devtools/perl/libxml-simple-perl_2.25.bb       | 2 +-
 meta/recipes-devtools/pseudo/pseudo_git.bb                  | 4 ++--
 meta/recipes-devtools/python/python3_3.15.2.bb              | 2 +-
 meta/recipes-devtools/ruby/ruby_4.0.10.bb                   | 2 +-
 meta/recipes-devtools/unifdef/unifdef_2.12.bb               | 2 +-
 meta/recipes-extended/iptables/iptables_1.8.13.bb           | 2 +-
 meta/recipes-extended/less/less_704.bb                      | 2 +-
 meta/recipes-extended/lighttpd/lighttpd_1.4.85.bb           | 2 +-
 meta/recipes-extended/mc/mc_4.8.33.bb                       | 2 +-
 meta/recipes-extended/pigz/pigz_2.8.bb                      | 2 +-
 meta/recipes-extended/slang/slang_2.3.3.bb                  | 2 +-
 meta/recipes-extended/timezone/timezone.inc                 | 4 ++--
 meta/recipes-graphics/cairo/cairo_1.18.6.bb                 | 2 +-
 meta/recipes-graphics/drm/libdrm_2.4.134.bb                 | 2 +-
 .../startup-notification/startup-notification_0.12.bb       | 2 +-
 meta/recipes-graphics/wayland/mtdev_1.1.7.bb                | 2 +-
 meta/recipes-graphics/xorg-lib/libpthread-stubs_0.5.bb      | 2 +-
 meta/recipes-graphics/xorg-lib/libxcb_1.17.0.bb             | 2 +-
 meta/recipes-graphics/xorg-lib/xcb-util.inc                 | 2 +-
 meta/recipes-graphics/xorg-lib/xcb-util_0.4.1.bb            | 2 +-
 meta/recipes-graphics/xrestop/xrestop_0.4.bb                | 2 +-
 meta/recipes-multimedia/flac/flac_1.5.0.bb                  | 2 +-
 meta/recipes-multimedia/libogg/libogg_1.3.6.bb              | 2 +-
 meta/recipes-multimedia/libtheora/libtheora_1.2.0.bb        | 2 +-
 meta/recipes-multimedia/libtiff/tiff_4.7.2.bb               | 2 +-
 meta/recipes-multimedia/libvorbis/libvorbis_1.3.7.bb        | 2 +-
 meta/recipes-multimedia/speex/speex_1.2.1.bb                | 2 +-
 meta/recipes-multimedia/speex/speexdsp_1.2.1.bb             | 2 +-
 meta/recipes-sato/libptytty/libptytty_2.0.bb                | 2 +-
 meta/recipes-sato/rxvt-unicode/rxvt-unicode.inc             | 2 +-
 meta/recipes-support/itstool/itstool_2.0.7.bb               | 2 +-
 meta/recipes-support/libdaemon/libdaemon_0.14.bb            | 2 +-
 meta/recipes-support/libevdev/libevdev_1.14.0.bb            | 2 +-
 meta/recipes-support/libssh2/libssh2_1.11.1.bb              | 2 +-
 meta/recipes-support/liburcu/liburcu_0.15.7.bb              | 2 +-
 meta/recipes-support/lzo/lzo_2.10.bb                        | 2 +-
 meta/recipes-support/lzop/lzop_1.04.bb                      | 2 +-
 meta/recipes-support/popt/popt_1.19.bb                      | 2 +-
 meta/recipes-support/sqlite/sqlite3_3.55.0.bb               | 2 +-
 meta/recipes-support/taglib/taglib_2.3.2.bb                 | 2 +-
 71 files changed, 76 insertions(+), 76 deletions(-)

