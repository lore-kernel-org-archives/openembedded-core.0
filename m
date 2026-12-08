Received: from GVXPR05CU001.outbound.protection.outlook.com (GVXPR05CU001.outbound.protection.outlook.com [52.101.83.29])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10235.1796729168835509927
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:09 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=aeBLE1y1;
 spf=pass (domain: est.tech, ip: 52.101.83.29, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wpPX7GT/4sjCU0Hfs4Kbbq7G3jBwMwXsPVrLPa1dF2VMyoA3BEok8UrceeWSAWRjbGn5/Dojt5Smr0qfSyY7oPlSY4B59lzvONjsNCmBcsdQIIhK54y0YtxO3Jnv2nBOUpwinrNvSeY/Z7AfnjYVwjZRvHkTRhwQsU0VYTuGnUChwSzP9aYWODrbWYjz7JdrYhLQVcvxCjO4QREiIKn+xuX68P2rlV1smSA9Xht5GtIfrMBa4Aop2kuvHXcrxSQQb+PGbJUZLt6NIUeCGXMJjvhE7Yhmg+l7PAPZdTb3jlb5SfLPYwZ0wR22J0TGNVRfKlSOaP8h5rsNZVvOqMmZsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+l5BiwWS7c4Fx87+UsqjNuzS/CLLJ4jdFUslY1TRMcE=;
 b=XTSCJfgovQNDiv/t9V3d4zYDlmF29wcnPl1HgyfJL8IOPnjVh+WGpoF0Za4nvlZZwP1wF9/hLiwJleMiHtU4O9/KdL/gpbMMlnS3BMDxj/LufXeE091laOKrm7Cgk7Xz35tyM8RIcSgZ9gZtSqZKe4k9W0WuPutl+BNIdqn0gb9cuUXBiodq8I+Ypmz1GCTUUQEZM0UHvVLuAg78tiRfDQk7FwJM0nT04rBFHNHANgPqag13iVoF+gyu+muptbm2SSOKD8Wv08xeXdv+1tJzHndjeArTwevY6XSo011s+2Yy17OYnEMf7bCnQa7B8Djm4Vtv77M/XmIrqrEK5tNI7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+l5BiwWS7c4Fx87+UsqjNuzS/CLLJ4jdFUslY1TRMcE=;
 b=aeBLE1y15pWHAM9bxCdWsaPeM+jLt5se/Dp/7cFt0cNBqNem+YwMrAfvzBeGs4ZLfaMR3Zqp1AoG38F0IDWYlVvayH0Apb9TVnHYsq3eeuwIfcYugNpS8PhP3GhHHXgxCisabL3NDfD67vP2pBXQhlvME5sObHHUcNx8TSFmMQML8YKf91hmodLoM7TvpyPOFMda3JoTxNjREsrHN0b1AUyvmRls+BOy9nmEBqacFzLmvRNiLr4/MrmmoqwgPWQyuBR0RLZVx3+Llrc2z5iV7kBO3l9TMl0xEEVjf1HDb5Mcfvhdjf3pPklSbej17EUF+8XpzzIR9JUCh9X93zb3yw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by GV2P189MB2405.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:03 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:02 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 00/30] Recipe upgrades and cleanups
Date: Tue,  8 Dec 2026 12:25:30 +0100
Message-ID: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU6P191CA0053.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:53e::23) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|GV2P189MB2405:EE_
X-MS-PublicTrafficType: Email
client-request-id: f5803faa-214d-484a-9362-0a434dfab5f8
request-id: ad5e0340-ea49-4fe4-8e84-08df551e0a70
X-MS-Office365-Filtering-Correlation-Id: ad5e0340-ea49-4fe4-8e84-08df551e0a70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|18002099003|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Cqvhfa1imNQ8mrF/D5smlt1XzdxE9ITdXyohdH4ljkGxZriOoZvY0mvV4+QnPYrcVSe7ly9Lt5+2K8uVPCgMKDWisixlkeHd98rbbsWc3rY/TSB9HC+IkJQUz6ATVMPKuK0tOpdhPICEG91Va+Q1kfAuYLUaIWRQWllaBf9729fLAevI2QJsT4hJ9ov4GfevAEmwrlg6EQDQ2I9VJJE8qp1n3I8jsrxqxrd4+sm2IGGwUBegShLluDhYfu/IA07n1oFepF7Dzuyrka7lhuvvvsyiR15qP3Qk+q+VaGYaxQIMJrNpi3HIsKGpXpT+NHpJx+7NjEm2nmVeX7bOG6ZYqD7zNfUbeXewP5rlm1yEDvlkJ5h6hQITvGlR9ooQDGWSPh5UCq8Qkn2MUBuoYgfX38WCD02xCDz77+wZnTOeoYBF74Fn3JvuFBkyLn3eTr7EpOxlp/lm6pSnfxvX2c2aSQgDXtpBp3MeAygaxzZOy0U5K8zyozePzSU9nZ168IR95kQiL1ZWZ/8RmnlxigLz2aimlTNcAhGdqtrhE3LeG/XbptRf3a4zvCrpMEPgIigTdFLnBOOAHDHvBmP+bTDaBVf6rTyOsQrUuAau3FWfHnAYIfaJnztHBw0n6/cMelWnBSManH/VvJRNvMZJEY9SaQMTiU3XKJILl5Gtzj2dMDo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dsMAIZjtx0O2ZdoMb/0XdM51noMsbsw8cneMLBUL2u8bYaa2bAFNdmgHBTxT?=
 =?us-ascii?Q?HVF1W3dJ2KkDA39FL6Rnw6Sqe1O7HjMSWnF6vR2SaixScvIS/B90/wTl+Bbm?=
 =?us-ascii?Q?kZNqSDGH7K5KfxkaEe7T8JOveTn0JuiHwEgsU4tXbGTFZjon9u48CEkrSHUS?=
 =?us-ascii?Q?luhUz7+LfnazXcg2eHSIVoa2YODXWzeljmid209AS90/gY0Hie4gC7fgQWRg?=
 =?us-ascii?Q?XCujIUqhtqVMLLKt/HkqtYDIzQ9emAGRIp1HWgqeeqQZn57Iz/y5k6RZmcVD?=
 =?us-ascii?Q?5xE9aOPJ2D00JYxACcs+vsjO4PSiuV6xFGgSvH8tdVmoVYToenMAYZ6Kg6xC?=
 =?us-ascii?Q?AvLRLIDEjPIhKo2UXAnubNZ0LWZQrwQv/HvDPplnIfchZTnW0k83DIDNH/+I?=
 =?us-ascii?Q?9Y4JKXScbCYKh/AA3OdELP04YjR2Ilx9nN+TXMpmfYnnSamY02Yc8mZ4jckw?=
 =?us-ascii?Q?AMVUSTrDve6prrHRQuJW/BfJmEnwlXj8xbIFpsCKpR1aSjZil10LqZVRwr4i?=
 =?us-ascii?Q?QtMZ6yY39ZH1PFTHih/bYhEvehQMt6w2JUDRkQFoFMZV41SL5c4EzXQhlzo+?=
 =?us-ascii?Q?gDCNKKjkwlZTK3oYbOp3AR15K/u7Rww98UzdyzPFJbLxjEkzYMPcMjP2Yw1k?=
 =?us-ascii?Q?+E/LecfFemWlWh8k5qAlQszwWbgqQfklKn/8t96FBOGveHvEal6/MC02fEfj?=
 =?us-ascii?Q?uRNOTAiVe29e2B9GZdQ2uXlNPgrnEhZJwbf5e5GjZHOu8XJsA5khw8+vxo4z?=
 =?us-ascii?Q?V2R4k3EaM2T9aV5V4GlOPy/M8f5XNlplnhykkISl8qzKj0WDWuj3muPixFfb?=
 =?us-ascii?Q?PCvyYxcklT89zyTsB/3Nob1CazILff2zeevsoGnKwB3M7EOAqPt/BL0xIE07?=
 =?us-ascii?Q?I+gI6lN9MVqIDjvK0EW+efRW9nctdqW6EiWv1zuVGBNRRakN8QKXuTI7JRqU?=
 =?us-ascii?Q?M3OqmSg1Z5ISbYnn/wCajKjufNJCrBeLvW/DrVNIq9mZuI32TA1woooUtL6/?=
 =?us-ascii?Q?rKSMKLGBGfREs/l/KVw+XqvQJatIpoebUDcNiYed0W1qsE7grbadndvyBxrq?=
 =?us-ascii?Q?WeZhLVPMYtmos24JqPCHSnfoGG80PId2ITZiLRI4MgNwQmWC10GbMzEt9y1i?=
 =?us-ascii?Q?J9nuLTgzMoue6owRAHLjd+wMcJl2JnfwngO7s6zC4BJn9uSA9PsC0FSOUIj3?=
 =?us-ascii?Q?iluBlzoCIyxaZ7jljQO7kIl8Ge8DnUCjKhfdONW6BsGr5I8NxiLKuz6c3K9t?=
 =?us-ascii?Q?ul6nc5muwiiYJDQgs6PeFr81QB+72boBlraHmnvrjCcPyrp8LkaerCdpuMJF?=
 =?us-ascii?Q?8OgZ51Fi/t94JbmhBs2/2+pNiOTnGeKQ2zsuFWSVxi6gGgSPMq033DdR+9gj?=
 =?us-ascii?Q?qqalUjnMNlMcQ/Ziq58BnUtMFFgk4uMRHKGuHphzYUgdckdF/3b4zUpzhInq?=
 =?us-ascii?Q?dGPs+kC29XKmp9KyQNWu4CU7SkgaFmBBsWg5epttRx6WcZJEZwVez7a4Vl0n?=
 =?us-ascii?Q?hCWjhH3/HNywjIVEXzZqGNQvSnmzoqAMeudgYfNFmOUUM76XPndTz+toOmDW?=
 =?us-ascii?Q?t4RZ0TwbDQHS8ulS1Jb2LaCfu7Vo00nanmHHzI669wqDnLPfXHkk/KNKYM6M?=
 =?us-ascii?Q?2Lny/SVOP61LChcS+226TYkA/wONa+sr6dbri35ohdj32muk27YoPNfXePJ+?=
 =?us-ascii?Q?NQ1m8kQGmUoRbbdQUeXkQb6HDkt0ZWeL9YcpTXewnMCbWgVPbcLZVGW+hL+j?=
 =?us-ascii?Q?vCtrBxf0wzIm1HEBkXPVdbpvKbzJ7MM=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ad5e0340-ea49-4fe4-8e84-08df551e0a70
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:02.6891
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UXdsSrbCIiZpUjGEp+fj/J5ehmPG0z2Rl/iyeSOAuPW3K7elMMRjdcfELIg9BuJgnpyU0X5wk0w+jT7lod8O3aaQM6wSwg8vkwquDGfDvzM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2P189MB2405
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252259

This series has the recipe upgrades, plus a few
follow-up cleanups found while reviewing them.

"devtool upgrade vte" failed because the vte tarballs bundle git
repositories, so there is a devtool fix ahead of the vte upgrade.

The cleanups drop patches and flags that no longer have any effect
(sysstat, gawk, fontconfig, gn) and fix the libical bdb option.

Everything was built for qemux86-64, apart from dnf.

devtool selftests pass, including a new one for this case.

Jaipaul Cheernam (30):
  bash-completion: upgrade 2.18.0 -> 2.19.0
  wireplumber: upgrade 0.5.19 -> 0.5.20
  sqlite3: upgrade 3.54.1 -> 3.55.0
  python3-xmltodict: upgrade 1.0.4 -> 1.1.0
  python3-uritools: upgrade 7.0.0 -> 7.0.2
  python3-hypothesis: upgrade 6.170.12 -> 6.170.33
  devtool: Strip nested git repos from non-git source trees
  vte: Upgrade 0.84.1 -> 0.84.3
  hwdata: upgrade 0.413 -> 0.414
  libical: upgrade 4.0.7 -> 4.0.9
  fontconfig: upgrade 2.18.3 -> 2.18.4
  shaderc: upgrade 2026.4 -> 2026.5
  sysstat: upgrade 12.8.0 -> 12.8.1
  sysstat: Drop chkconfig configure patch
  python3-hatchling: upgrade 1.32.4 -> 1.33.0
  python3-dbusmock: upgrade 0.38.1 -> 0.38.2
  autoconf-archive: upgrade 2024.10.16 -> 2026.11.11
  barebox-tools: upgrade 2026.09.0 -> 2026.11.0
  libubootenv: upgrade 0.3.7 -> 0.3.8
  ccache: upgrade 4.14.3 -> 4.14.4
  diffoscope: upgrade 340 -> 341
  dnf: upgrade 5.4.8.0 -> 5.4.9.0
  fastfloat: upgrade 8.4.0 -> 9.0.0
  gawk: upgrade 5.4.1 -> 5.4.2
  gawk: Replace printf configure patch with CFLAGS
  gn: upgrade to 7a47910abe409c182157155f733ce531710787b0
  kmod: upgrade 34.3 -> 34.4
  fontconfig: Drop revert-static-pkgconfig.patch
  libical: Fix bdb PACKAGECONFIG option name
  gn: Drop redundant -Wno-error=3Dmaybe-uninitialized

 .../devtool/devtool-test-nested-git.bb        |  12 ++++
 .../0001-Modify-nested-file.patch             |  16 +++++
 .../devtool-test-nested-git.tar.gz            | Bin 0 -> 11057 bytes
 meta/lib/oeqa/selftest/cases/devtool.py       |  26 +++++++
 meta/recipes-bsp/barebox/barebox-common.inc   |   4 +-
 ...ubootenv_0.3.7.bb =3D> libubootenv_0.3.8.bb} |   2 +-
 ...daa3da0eb1a256fda631867e19345d5f6e3a.patch |  33 ---------
 ...226a2fe3980388abffd6de25ed6b9591cce3.patch |  39 -----------
 ...8d9e3ead52f998535b86c763065c5b45cc59.patch |  38 ----------
 ...0.16.bb =3D> autoconf-archive_2026.11.11.bb} |   5 +-
 .../{ccache_4.14.3.bb =3D> ccache_4.14.4.bb}    |   2 +-
 ...rdcode-etc-bash-completion-directory.patch |  27 --------
 .../dnf/0002-cmake-set-CMP0190-to-OLD.patch   |   9 +--
 ...0003-Do-not-hardcode-system_cachedir.patch |   7 +-
 ...004-add-support-for-gcc-12-and-below.patch |  15 ++--
 ...rm-arch-mapping-issues-for-qemuarmv5.patch |  19 ++---
 .../dnf/{dnf_5.4.8.0.bb =3D> dnf_5.4.9.0.bb}    |  16 ++---
 ...{fastfloat_8.4.0.bb =3D> fastfloat_9.0.0.bb} |   2 +-
 meta/recipes-devtools/gn/gn_git.bb            |   4 +-
 ...k_0.38.1.bb =3D> python3-dbusmock_0.38.2.bb} |   2 +-
 ..._1.32.4.bb =3D> python3-hatchling_1.33.0.bb} |   2 +-
 ...0.12.bb =3D> python3-hypothesis_6.170.33.bb} |   2 +-
 ...ols_7.0.0.bb =3D> python3-uritools_7.0.2.bb} |   2 +-
 ...ct_1.0.4.bb =3D> python3-xmltodict_1.1.0.bb} |   2 +-
 ...c-re-enable-disabled-printf-features.patch |  35 ----------
 ...efined-behavior-converting-out-of-ra.patch |  13 ++--
 .../gawk/{gawk_5.4.1.bb =3D> gawk_5.4.2.bb}     |   6 +-
 ...figure.in-remove-check-for-chkconfig.patch |  28 --------
 .../{sysstat_12.8.0.bb =3D> sysstat_12.8.1.bb}  |   3 +-
 .../fontconfig/revert-static-pkgconfig.patch  |  28 --------
 ...tconfig_2.18.3.bb =3D> fontconfig_2.18.4.bb} |   6 +-
 ...sable-building-external-dependencies.patch |   2 +-
 .../{shaderc_2026.4.bb =3D> shaderc_2026.5.bb}  |   2 +-
 .../kmod/{kmod_34.3.bb =3D> kmod_34.4.bb}       |   2 +-
 ...lumber_0.5.19.bb =3D> wireplumber_0.5.20.bb} |  11 ++-
 ...on_2.18.0.bb =3D> bash-completion_2.19.0.bb} |   2 +-
 .../{diffoscope_340.bb =3D> diffoscope_341.bb}  |   2 +-
 .../{hwdata_0.413.bb =3D> hwdata_0.414.bb}      |   2 +-
 .../{libical_4.0.7.bb =3D> libical_4.0.9.bb}    |   4 +-
 .../0001-Add-option-to-disable-zlib.patch     |   8 +--
 .../{sqlite3_3.54.1.bb =3D> sqlite3_3.55.0.bb}  |   3 +-
 ...EXITCODE-macro-for-non-glibc-systems.patch |   4 +-
 .../vte/{vte_0.84.1.bb =3D> vte_0.84.3.bb}      |   2 +-
 scripts/lib/devtool/__init__.py               |  65 ++++++++++++++++++
 scripts/lib/devtool/upgrade.py                |   3 +-
 45 files changed, 192 insertions(+), 325 deletions(-)
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-test-nested-=
git.bb
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-test-nested-=
git/0001-Modify-nested-file.patch
 create mode 100644 meta-selftest/recipes-test/devtool/devtool-test-nested-=
git/devtool-test-nested-git.tar.gz
 rename meta/recipes-bsp/u-boot/{libubootenv_0.3.7.bb =3D> libubootenv_0.3.=
8.bb} (94%)
 delete mode 100644 meta/recipes-devtools/autoconf-archive/autoconf-archive=
/3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch
 delete mode 100644 meta/recipes-devtools/autoconf-archive/autoconf-archive=
/427e226a2fe3980388abffd6de25ed6b9591cce3.patch
 delete mode 100644 meta/recipes-devtools/autoconf-archive/autoconf-archive=
/e25f8d9e3ead52f998535b86c763065c5b45cc59.patch
 rename meta/recipes-devtools/autoconf-archive/{autoconf-archive_2024.10.16=
.bb =3D> autoconf-archive_2026.11.11.bb} (64%)
 rename meta/recipes-devtools/ccache/{ccache_4.14.3.bb =3D> ccache_4.14.4.b=
b} (93%)
 delete mode 100644 meta/recipes-devtools/dnf/dnf/0001-Do-not-hardcode-etc-=
bash-completion-directory.patch
 rename meta/recipes-devtools/dnf/{dnf_5.4.8.0.bb =3D> dnf_5.4.9.0.bb} (92%=
)
 rename meta/recipes-devtools/fastfloat/{fastfloat_8.4.0.bb =3D> fastfloat_=
9.0.0.bb} (90%)
 rename meta/recipes-devtools/python/{python3-dbusmock_0.38.1.bb =3D> pytho=
n3-dbusmock_0.38.2.bb} (88%)
 rename meta/recipes-devtools/python/{python3-hatchling_1.32.4.bb =3D> pyth=
on3-hatchling_1.33.0.bb} (82%)
 rename meta/recipes-devtools/python/{python3-hypothesis_6.170.12.bb =3D> p=
ython3-hypothesis_6.170.33.bb} (91%)
 rename meta/recipes-devtools/python/{python3-uritools_7.0.0.bb =3D> python=
3-uritools_7.0.2.bb} (79%)
 rename meta/recipes-devtools/python/{python3-xmltodict_1.0.4.bb =3D> pytho=
n3-xmltodict_1.1.0.bb} (82%)
 delete mode 100644 meta/recipes-extended/gawk/gawk/0001-configure.ac-re-en=
able-disabled-printf-features.patch
 rename meta/recipes-extended/gawk/{gawk_5.4.1.bb =3D> gawk_5.4.2.bb} (95%)
 delete mode 100644 meta/recipes-extended/sysstat/sysstat/0001-configure.in=
-remove-check-for-chkconfig.patch
 rename meta/recipes-extended/sysstat/{sysstat_12.8.0.bb =3D> sysstat_12.8.=
1.bb} (95%)
 delete mode 100644 meta/recipes-graphics/fontconfig/fontconfig/revert-stat=
ic-pkgconfig.patch
 rename meta/recipes-graphics/fontconfig/{fontconfig_2.18.3.bb =3D> fontcon=
fig_2.18.4.bb} (92%)
 rename meta/recipes-graphics/shaderc/{shaderc_2026.4.bb =3D> shaderc_2026.=
5.bb} (95%)
 rename meta/recipes-kernel/kmod/{kmod_34.3.bb =3D> kmod_34.4.bb} (97%)
 rename meta/recipes-multimedia/wireplumber/{wireplumber_0.5.19.bb =3D> wir=
eplumber_0.5.20.bb} (96%)
 rename meta/recipes-support/bash-completion/{bash-completion_2.18.0.bb =3D=
> bash-completion_2.19.0.bb} (92%)
 rename meta/recipes-support/diffoscope/{diffoscope_340.bb =3D> diffoscope_=
341.bb} (93%)
 rename meta/recipes-support/hwdata/{hwdata_0.413.bb =3D> hwdata_0.414.bb} =
(93%)
 rename meta/recipes-support/libical/{libical_4.0.7.bb =3D> libical_4.0.9.b=
b} (93%)
 rename meta/recipes-support/sqlite/{sqlite3_3.54.1.bb =3D> sqlite3_3.55.0.=
bb} (96%)
 rename meta/recipes-support/vte/{vte_0.84.1.bb =3D> vte_0.84.3.bb} (96%)

