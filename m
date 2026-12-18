Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.19])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9630.1797597926795201776
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:45:27 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=T3qcXdMv;
 spf=pass (domain: est.tech, ip: 40.107.130.19, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wFaz/Qi2M2tIDLYU70dVVdIISeP+aeLjaEC+kSSjzeSi+WA5fDkxZC5alKwx/B43CRc5n2m6kjC/5UDbq9sN2KAcBS4pgERmuYh5tTF2FXC2JM+xmOyeP2pITOoTTik1XX0jCCnt5ckr79i6BGErKklLz7aKcFj/yHwl4N4PaSA1F5w8PRmzl7xCM/zeiEkbbAooLNUcS3H4/2PJpuqnwp6Zr/2+f06HEdYh7R5ny4UyVr4f9uOy9ZmJllqg0xhSyVRYvZFQA/BUhr7dNuv8Bxh+py7QrWIpQyKxVSWJR8NyrI/YTJww0op9VbHjba5OzdbMEvud5GMJ/Otx745Grw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g40snUw2PhosX+GDo8jR5CTInGvoKRRjgamb0CemXXo=;
 b=RuULdxh6pSTAEoKgKOW5ZNCjuHed4M72I1ScnlHLE0uY6N9jZmBQgg5hj1CfvTtd9PKQuruE7nVZxoGMHnA3txbARsBqhHHcIlsQprChMqVdjqFfz2mfC6n3yCMLCBn+5z6ts/HHhggdZQRskenCDJaOj5TAW5i0xDASEoaf5lpPbTJoB0G5zLifAP4lbf30s4aViYjFfnPuyzWf6t2awdY8ASa1XKgR22pJ4cU3wH89E/Y3PolWs27ZiV8+OnzG1O3gNACL1WHDb7EP3XIWHTKHHsgNYyeH4siaBQ7TBNhZWgy8LOMR1B6GySfE0f3vGAcAaOXZFamKoAkjDQwVbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g40snUw2PhosX+GDo8jR5CTInGvoKRRjgamb0CemXXo=;
 b=T3qcXdMvMUiWGtfBFkockxccGceN3IGGUbqSvz9Dh0kEOiz9BkAtNWkbvh274UswUlEh5a6jSDrv+sxQYb6EN34p+vIQvm/RldLTCqnhqYKPVQz27eqqIPFGyPVRALJ+pIzdSp9RCEEGnrDSjEZ5/2jwRQAVauof/ThYG56QXp9H6xMxFfj5F78lGsToOGm4Py+cXwGnTnu4O1M4JvfQRMpEzjBVSme/p2caublQXAJmiTGBU9/3j0+PXyZ/Hrlc+I0H6/ukD0cZl8B8+P/RY+wc+57sLMNEIj5NzNcljk5bZkb54KiSbD0zBcCYs1n77VXy7F1/t6bGieDFrPDmXA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS4P189MB2112.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 12:45:22 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:45:22 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH 0/8] Stable point release upgrades
Date: Fri, 18 Dec 2026 13:45:10 +0100
Message-ID: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0265.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37c::17) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS4P189MB2112:EE_
X-MS-PublicTrafficType: Email
client-request-id: c0add878-8dbe-4e2c-853c-d2973de9a427
request-id: 01bb0e9c-47ff-4649-296f-08df5d04c77d
X-MS-Office365-Filtering-Correlation-Id: 01bb0e9c-47ff-4649-296f-08df5d04c77d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|18002099003|10067099003|261028144727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: I+Si6pDAkPLsl8QzCSKis6fFlrjBZslTVgaB0tcvXqWyuWwjmpuCUwhtAzK7Vj9lWLlUrs/wDCdTHXENtEEiWIM3TV5Eim9ZPsnodymIqFHbe/pGwL22IfuMjm53J+4+46ucvAHdIN6geHrCF91b/cAmuhpY4MTxYTMpa9vkajBxx4AxQ2AufON57K1/NtVTkYSaHTgJ9y3+4HngG1h3ozwodBZFQL5LCmr0K9FcEpahXwzo2+JDQmnLYjS2DRJ9s6spVreI8aieTVni8bGUutT8xyyL5SJ7fg5L7ERPU/rX7loLDtO0ufz7EJvvvENXrfcME1axw2WWv+Qhya1XBAjEcYkZyNtY4fVNkbRvAAMMEi3dFKu1L5goSVQe1ypPYBaVYcDZRxMlJ3dg6q7yP/iI2aR2XMs9iZryQnXbWSgtM3NWOOIuvT5dIAg4djLQtiZ3vSuFZ/5oSqle8kJIHuvauAJ9REXS8nTsl8Oi+YMpdt/su9u0LNyTRd59wm1W+nMs3BJIL8aUdfHOCRp0RXB0lARPM6bGuUnID5E0wvd+z3hoTX2V5jUcJ5uRQ4GaMp6tIgCcLAnMrTZKPuzC40HoGszQy15WL/XYL9PryRqOjig58Hgf98qnGq5v7/ML8pfQ0mLVS/k6LMuOXitTh/X/agmrwwBAMgDfQZUHvJc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eddYviBBKRzD4NeVZI4zJl3tgbizDls69SF7yldgeW52218+/18wAArR2qcU?=
 =?us-ascii?Q?L6WIElp1psa1D1Es/HQzOY+HQePEJGTyOOUzWgoMcrib0sn3YKKtsqhh0yEK?=
 =?us-ascii?Q?2hPifTjXdRXQ0y+m6YPBoVY6pMGvOU6fahBBpSnrVhUI1++y0hBcLRSFtQJZ?=
 =?us-ascii?Q?GfTmgFpfHH03G7DgOmTKKTnL2mjRmcFjIUBq7DRAbSJsnKaTJC9taIMVALWl?=
 =?us-ascii?Q?909tKViiYGL5Dp8AbrRqkm0neuHJbGe00C4aUKvlUdBQ7iduDdrflc9JwG9w?=
 =?us-ascii?Q?V10fy8q9ICNU/gGGSoN+oignAFhksB80HdHrJjCIpWqoJOihKPEaFn3gyqNj?=
 =?us-ascii?Q?v0sa4VCpxrHvKM3v/bkzB9JDZY93GF1dNi5Fjg4KLlpQFPHGxBKc7tYHWfQV?=
 =?us-ascii?Q?DMQ/Pf7xt1HANDBvB1faOuYUzJTtpUYDH69xucx4qWmYmm6+km3suh/456oT?=
 =?us-ascii?Q?SJRxkkGX81oWZoKAf85EWnhCP+ZDxKctmstFArafbLhdc8sQa+Dks2Xg9BS7?=
 =?us-ascii?Q?k9YD52WEWRzVuHCgi6F2YfLFPah36CPTZhTepnUvgEqkJCMX34g9+Fjhb+OR?=
 =?us-ascii?Q?+H3vXSITmOBZlAuwiGfeVv9EGxncebMh4UAPymHsnDpWGIiE5RecXkuvZWSP?=
 =?us-ascii?Q?mNoQVfzenQRqjWz4B0e9Gv1KPFT6qfQ18OcOMWhC0vv18vniOUDlp69n+ljW?=
 =?us-ascii?Q?QSfElWO4TW4lDn7OqbfsLexTvfoU1jmbSYp2qUSu9STlqfsgDvS8s9CURtBO?=
 =?us-ascii?Q?bq3Y6SB83ZuteP1taSrFcuu4LvF0HLE+/k8mt/coA87cGjqLSNXCoPTFYbbO?=
 =?us-ascii?Q?D4wEuM1iLbMH7A6H1B65PmDA/jjYCZbAZWxlRMAQmogX0NHRRSrFoX06tmHy?=
 =?us-ascii?Q?yD67ENd3zTcs/R/FSbSSti2m+TpgHysZT+TYtDwIi8QWKcJ5/2o0XUJHNz0J?=
 =?us-ascii?Q?LddOs+r/PHTdx0lpP4yfK0FMeW/dFmXNVl1k3v8yshQA7L0frNjCZSOR0qW4?=
 =?us-ascii?Q?ycPqo2UBPmlOJ7xk2pJAWQBr7z0usApgwmsSckM/GaBmS5i123Ksr2XyXFKg?=
 =?us-ascii?Q?LdpCCLjVjRBdWuHtfWx9ptEGaYjJNqSqeX5dmm7qnnqBg7oKjSpgryoP0yMZ?=
 =?us-ascii?Q?8X4WRqoRMw5H9RrIAY68Pt/+49bbET9UYRx6xikKh/Pgzojz3qLFj5asCRpj?=
 =?us-ascii?Q?3PNOeCZuWUQP1MQm7kgdptQTqwX0Nn3P27KZK1fKHyLS2u690VO6ivlDvpWp?=
 =?us-ascii?Q?eFqiKLyDAR2uFVs3F8RXWQYzIz3KzxA6aa+zA85muFuv6ovHczpHWpE/NTc8?=
 =?us-ascii?Q?lbCm8I+Zgae8BD75IMQpMJowaBS4rGILhGOEALjN7X6Mm21odEI1Sxypil1H?=
 =?us-ascii?Q?P0Thks26pzEV9BK4jR1bTtovE46+hyHuCsBNUNepF7hqYhUvPk1cZ1xBkHNz?=
 =?us-ascii?Q?N8lFzz80HbK+EB9egrBZNTJwG1oBQHJtdc7buIt0xUBfHNnUkqvXcvDN+Cy8?=
 =?us-ascii?Q?kuu8vaIRDWMzN5MoS4o/MelSYH3NpRl4af9Fbb4Htdj3OUSJ1Ypq9BMgJjd0?=
 =?us-ascii?Q?JHRUyDSSzxo80iJI3lq/X4ERGtu7jBg5SXWKmVm4VQMqCVyfHCzjEJRgfqH1?=
 =?us-ascii?Q?hBNcyABvOVn5y7gRmhCBzw149qZS27Iw3dI10D2yKEypqRN6NevlrVSgOTUX?=
 =?us-ascii?Q?fjpffuh+j1RwT2l3LFiVhS5fze0AmqmT0e25LFVv+5g/4SFwz1hKPsNOS3fe?=
 =?us-ascii?Q?jcwNWMA+iQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 01bb0e9c-47ff-4649-296f-08df5d04c77d
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:45:22.0554
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3ZBZy75YuSVZJMw3uC6JGSsNJ7Z/uXh2qWJIrDQ9kZRaHiaRvMuLaOrfQqxSiOLQzOAG6Cw16zgstTloWPXD6UkOUrP62+5W+tqsFJOujXI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4P189MB2112
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 12:45:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253291
Content-Type: text/plain; charset="utf-8"

Upgrade apr-util, libsoup, liburcu, lttng-tools, babeltrace2,
util-linux and perl to their latest stable point releases. These are
bug fix and security releases, and the CVE patches they include are
dropped.

perl-cross has no patchset for perl 5.38.5, so the 5.38.4 one is
reused, as its README advises.

In this series I am bit doubtful about apr-util upgrade, but please share y=
our feedback.

Jaipaul Cheernam (8):
  apr-util: upgrade 1.6.3 -> 1.6.6
  libsoup: upgrade 3.4.4 -> 3.4.5
  liburcu: upgrade 0.14.2 -> 0.14.3
  lttng-tools: upgrade 2.13.13 -> 2.13.15
  babeltrace2: upgrade 2.0.6 -> 2.0.7
  util-linux: upgrade 2.39.3 -> 2.39.4
  perl-cross: add patches for perl-5.38.5
  perl: upgrade 5.38.4 -> 5.38.5

 ...2.39.3.bb =3D> util-linux-libuuid_2.39.4.bb} |    0
 meta/recipes-core/util-linux/util-linux.inc   |    4 +-
 .../util-linux/CVE-2024-28085-0001.patch      |   36 -
 .../util-linux/CVE-2024-28085-0002.patch      |   34 -
 ...l-linux_2.39.3.bb =3D> util-linux_2.39.4.bb} |    0
 ...rl-cross-add-patches-for-perl-5.38.5.patch |  114 +
 .../perl-cross/perlcross_1.6.2.bb             |    1 +
 .../perl/files/CVE-2025-40909.patch           |  412 ----
 .../perl/{perl_5.38.4.bb =3D> perl_5.38.5.bb}   |    3 +-
 ...eltrace2_2.0.6.bb =3D> babeltrace2_2.0.7.bb} |    2 +-
 ...ools_2.13.13.bb =3D> lttng-tools_2.13.15.bb} |    2 +-
 ...ion-Check-if-transform-is-supported-.patch |   37 -
 .../apr/apr-util/CVE-2025-49506.patch         |  310 ---
 .../apr-util/CVE-2026-32327-dependent.patch   |   34 -
 .../apr/apr-util/CVE-2026-32327.patch         | 2162 -----------------
 .../apr/apr-util/CVE-2026-34501.patch         |  128 -
 .../apr/apr-util/CVE-2026-34502_p1.patch      |  106 -
 .../apr/apr-util/CVE-2026-34502_p2.patch      |   38 -
 .../apr/apr-util/configfix.patch              |   20 +-
 .../{apr-util_1.6.3.bb =3D> apr-util_1.6.6.bb}  |   11 +-
 .../libsoup-3.4.4/CVE-2024-52531-3.patch      |  136 --
 .../libsoup-3.4.4/CVE-2024-52532-0001.patch   |   42 -
 .../libsoup-3.4.4/CVE-2024-52532-0002.patch   |   36 -
 .../libsoup-3.4.4/CVE-2025-32050.patch        |   29 -
 .../libsoup-3.4.4/CVE-2025-32051-1.patch      |   29 -
 .../libsoup-3.4.4/CVE-2025-32051-2.patch      |   57 -
 .../libsoup-3.4.4/CVE-2025-32052.patch        |   31 -
 .../libsoup-3.4.4/CVE-2025-32053.patch        |   40 -
 .../CVE-2024-52530.patch                      |    0
 .../CVE-2024-52531-1.patch                    |    0
 .../CVE-2024-52531-2.patch                    |    0
 .../CVE-2025-11021.patch                      |    0
 .../CVE-2025-12105.patch                      |    0
 .../CVE-2025-14523.patch                      |    0
 .../CVE-2025-2784.patch                       |    0
 .../CVE-2025-32049-1.patch                    |    0
 .../CVE-2025-32049-2.patch                    |    0
 .../CVE-2025-32049-3.patch                    |    0
 .../CVE-2025-32049-4.patch                    |    0
 .../CVE-2025-32906-1.patch                    |    0
 .../CVE-2025-32906-2.patch                    |    0
 .../CVE-2025-32907-1.patch                    |    0
 .../CVE-2025-32907-2.patch                    |    0
 .../CVE-2025-32908-1.patch                    |    0
 .../CVE-2025-32908-2.patch                    |    0
 .../CVE-2025-32909.patch                      |    0
 .../CVE-2025-32910-1.patch                    |    0
 .../CVE-2025-32910-2.patch                    |    0
 .../CVE-2025-32910-3.patch                    |    0
 .../CVE-2025-32911_CVE-2025-32913-1.patch     |    0
 .../CVE-2025-32911_CVE-2025-32913-2.patch     |    0
 .../CVE-2025-32912-1.patch                    |    0
 .../CVE-2025-32912-2.patch                    |    0
 .../CVE-2025-32914.patch                      |    0
 .../CVE-2025-4476.patch                       |    0
 .../CVE-2025-46420.patch                      |    0
 .../CVE-2025-46421.patch                      |    0
 .../CVE-2025-4945.patch                       |    0
 .../CVE-2025-4948.patch                       |    0
 .../CVE-2025-4969.patch                       |    0
 .../CVE-2026-2369.patch                       |    0
 .../{libsoup_3.4.4.bb =3D> libsoup_3.4.5.bb}    |   10 +-
 .../{liburcu_0.14.2.bb =3D> liburcu_0.14.3.bb}  |    2 +-
 63 files changed, 136 insertions(+), 3730 deletions(-)
 rename meta/recipes-core/util-linux/{util-linux-libuuid_2.39.3.bb =3D> uti=
l-linux-libuuid_2.39.4.bb} (100%)
 delete mode 100644 meta/recipes-core/util-linux/util-linux/CVE-2024-28085-=
0001.patch
 delete mode 100644 meta/recipes-core/util-linux/util-linux/CVE-2024-28085-=
0002.patch
 rename meta/recipes-core/util-linux/{util-linux_2.39.3.bb =3D> util-linux_=
2.39.4.bb} (100%)
 create mode 100644 meta/recipes-devtools/perl-cross/files/0001-perl-cross-=
add-patches-for-perl-5.38.5.patch
 delete mode 100644 meta/recipes-devtools/perl/files/CVE-2025-40909.patch
 rename meta/recipes-devtools/perl/{perl_5.38.4.bb =3D> perl_5.38.5.bb} (99=
%)
 rename meta/recipes-kernel/lttng/{babeltrace2_2.0.6.bb =3D> babeltrace2_2.=
0.7.bb} (98%)
 rename meta/recipes-kernel/lttng/{lttng-tools_2.13.13.bb =3D> lttng-tools_=
2.13.15.bb} (99%)
 delete mode 100644 meta/recipes-support/apr/apr-util/0001-test_transformat=
ion-Check-if-transform-is-supported-.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2025-49506.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-32327-depend=
ent.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-32327.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-34501.patch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-34502_p1.pat=
ch
 delete mode 100644 meta/recipes-support/apr/apr-util/CVE-2026-34502_p2.pat=
ch
 rename meta/recipes-support/apr/{apr-util_1.6.3.bb =3D> apr-util_1.6.6.bb}=
 (86%)
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-525=
31-3.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-525=
32-0001.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2024-525=
32-0002.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
50.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
51-1.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
51-2.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
52.patch
 delete mode 100644 meta/recipes-support/libsoup/libsoup-3.4.4/CVE-2025-320=
53.patch
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2024-52530.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2024-52531-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2024-52531-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-11021.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-12105.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-14523.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-2784.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32049-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32049-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32049-3.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32049-4.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32906-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32906-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32907-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32907-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32908-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32908-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32909.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32910-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32910-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32910-3.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32911_CVE-2025-32913-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32911_CVE-2025-32913-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32912-1.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32912-2.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-32914.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-4476.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-46420.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-46421.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-4945.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-4948.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2025-4969.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup-3.4.4 =3D> libsoup-3.4.5}/CVE=
-2026-2369.patch (100%)
 rename meta/recipes-support/libsoup/{libsoup_3.4.4.bb =3D> libsoup_3.4.5.b=
b} (89%)
 rename meta/recipes-support/liburcu/{liburcu_0.14.2.bb =3D> liburcu_0.14.3=
.bb} (91%)

