Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31284.1796042326528370855
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 04:38:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=QVQi7jGZ;
 spf=pass (domain: est.tech, ip: 40.107.159.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xog8Djvzr6u4SnV/CjE0E1gGjr+HcknqqQdtxIcqF6HjmlMJtAlzBihvRYZuJ1jtdXuWFNYLi/YpGRjsd7uonsmLRyN8S5ruCZ9pTvGPnTac91LWz2Ew/6ZZpq1tmIE1/De03m7VZK8zxUsjD7ptctvXiRuTxgRqLp21lkSmhzy401NqqmTwKzxdbg00lUamclDT0qVv8vg8W2VfX4ebJRvPt4eOwxmXLOJz4TctLIb7bkKKuLnBh0/KVs3Secr/yBAifAZdV7eDfWbXAF7IaKDHYKV0r1Y7uVM4IbpQY2eysivXq/6IyJbI+vhHr4FBQ7WhwzXXhlvNBRsYXfufcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iPhagTdE7KXDIobKGpywwvX9Xt7mwH5XoJqTtTSq8QE=;
 b=QmZ6FVkgL1q8+f7uGIT6Fev8kAhjSEmgxeFPt7IYwhGcDbT3ebF3AiIff+2iyobqVDI338tjYDxquLPEdk2ifbqSzwZZ5a2pAY7LmZai5lwiULV1A6430PSVY2thFJqAYle8O8NYzmEvp6dDnIWWKw4LF51gD5wXYiIelDtQxnqgK/hsYQ0WeWZY/JjdGkc1Slzl+wPtqmTv+/ZA445x68Ok3TDyS8n/h4EhDGpnjk62Rg4ZlXCf2fiYxe6ZG2e90tnypJ0eXPXntyn5l/SPS1Sq5oHcl0RRQidbl4en5WmBEEcVtXmlItQHaBb9N8dS5dKAsN6fNd80W0KSFkAfaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iPhagTdE7KXDIobKGpywwvX9Xt7mwH5XoJqTtTSq8QE=;
 b=QVQi7jGZSHu4U4euv+WhWuRQ5oVw4cQ0XcZzITC30FA51UMTtNs2W5OxJsPzs9IvD8c4MPN3qQT7Agke2Qz9hLgXP0KBOXt6ekHdzYYZ+1GxHb46X0gW13rQBbHMm07QXT6BY1ZcHbKOt6/2FS7hXyF4KS+Sb7Iu5kQZi1Ek6XmzkWIlHe6wvBPOAWBT3SQgzzFy3LRE45ki+mLoy4VrIEK2jSCU8H2IDrrAnACsDywpD5O3+ohacn+mo+6kvuDI9fl4MOWqbMeaCkxWem7bzd/w288UahUdAOAQBOVaPzb3rliVZxrSC3bunXjjolLTtij0+T27EOxuehCZys8Nsg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB8P189MB0809.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:122::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:38:44 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:38:44 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/5] which: upgrade 2.25 -> 2.26
Date: Mon, 30 Nov 2026 13:38:35 +0100
Message-ID: <20261130123838.40497-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
References: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0162.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB8P189MB0809:EE_
X-MS-Office365-Filtering-Correlation-Id: a92b1dca-9c46-4f57-8f6e-08df4ededf24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: LBtDD27qKl7GQ1ag9jSAATlXq7OFEU3+kMzA4Yn7oAqTe31Kyq+bBkkDHsX5YtYJowvV4HCQJ/1vuaJUqy3lNOpmIvhTfFlrQvdUGi2qP5MZmeUbkLVwNQipcre2pXHvBZINpbSHQ026f4UsCQZPsJ96l06UlzH5d1o8HCuLcvyDxIRE9sXPM3ylB86uStR1TV/O0WgvxVgx3AReg4BS4iZ9itOJ42K9cMJ/KkU/sJCm/PuEOm3FnPAr9bw9xfYpF1Xu1EKs+KBQJeUMcWGHIWK/McMtdycnrsGVbc63FeAdBsSUVGPJDOhCv2j8Ohh7s4QHZCKwOu7hGr9FU1/n9XUBDZccTAuzv01D/ZNQGNkSXzQaE+SrwmOaeyGSwQOzclwXCjkF+thF6Dza8hmkjE1zSRD05rBPiIlxPGxjPLYVknh1pTanwIEAoqu+WC6KoN9NFSti+6KEDfhjlkSmhP8xhMjdAvhwEcznfgvAZejzfaTH7djxDtS1dQESho4HdgGfYDC1cM2mXzCBsrzuxSaMG5P0eFQuFxUxbd2F3EEIVW8hNQxm2G+W7+XupSFp706sfFzeb/qflKrUCssQyxY1gYDY1wh+rd9aaoup+U/NglfXhHgx5T/a0iqoFVb6xnMbGQDF8B0KFfVXDRNO8/zMUFoSl7C//AUMsvJsGik=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DDogqXVD9OuUzGh39xyhKhTGbfc0jNHDGqsmi+AwDkoqCRjNrDtirxPSfHOF?=
 =?us-ascii?Q?G+4a9fADBvgQAoAqdB6sIzGOh24jJKN5PdFQCiDy7dvfu5xx7hvTRgdRNzqm?=
 =?us-ascii?Q?37hf/mJFhQ9QjnHaOfUJ8v6RFVK5/GP7DcdNps4kuEYxOEi74rY7ciKmSUoY?=
 =?us-ascii?Q?ZdWT3BI8IPhxyFZ2YLNwNPatk3EbWTe3S2JAcMn6dhlWmDENqpTg9imlJZhX?=
 =?us-ascii?Q?15slQoWISc1QWP0Ef9dmk3qrqvgZSBmOfGrU5i0CXhsieh+qrtsACsuNTvqe?=
 =?us-ascii?Q?J309BcDiPHVDgeYp7ZSxkZ1ENZofOHbaa2Rb1X4HsRg1SOQkYGG80VB17kFb?=
 =?us-ascii?Q?b7RC4UcE1zhukwSmJlGYPGgxh+AETLw9QNl8gy8CKveDQEeX66ZNEXBrg1c+?=
 =?us-ascii?Q?v4eqe3FR2JNTM724V4jpU0+Y7/ektgTWaCZmD5ztYuN/e7fpg1TpnnsH5OZ+?=
 =?us-ascii?Q?3EwjPG86i45/vNrlsp8sNNgRoSeOsDtMAcd/kiH7uzNnF+utjKLuNI2L1W30?=
 =?us-ascii?Q?OUGXkvCFCY0SCzSHf8Zc0vrynYDbN6w6Xm/p/udFPMOVYyPZaXUuLEbqSPvX?=
 =?us-ascii?Q?UK8g2N5r0KuUpu3uaDiHHujE3wsWRSb8gDpgFMvCN97k/WevRBhGq9QASb24?=
 =?us-ascii?Q?ju1dUTshZncwDeENgTHAVo5ZGKxx6rBgQl+gYpju+gn4QHZaMuEtwunaxojL?=
 =?us-ascii?Q?UW8pV3nV55hI/RuvYwprNpv0py3p7fkp4oiDX17gh2ow06mNzOKKBkULBFVu?=
 =?us-ascii?Q?X63dzeO/7IVxjC+nmlb/rD9+m6uQW/5P9XTABTKWjyK+s3SSrzBU1A+Yv5bk?=
 =?us-ascii?Q?jLWtLI9n5/M3xMS1mDt2T5pAs+UCkmWk1ruvm61SqCIQFJmdRLFhWtQSLirU?=
 =?us-ascii?Q?bvUUe2jFryL7bHqayqAhPnEnvzy7DM1aeV/WrOt2xTJgrK8nzpSQS5BAGNGn?=
 =?us-ascii?Q?NGfctM7ttrJGiBYyz6SlX1IoVO1PqLLNy42VkFnEodCOWiGnzR0u1pMFLbMr?=
 =?us-ascii?Q?Y4g3ar/JNygpdpQfbUtbF/IMadRTiWxb7VlD50WDxyyx2zQYO8sApSnhpq3h?=
 =?us-ascii?Q?hdqndacakIkflx29xBs/Fwt9lT8cRr10rEyuxpzVPMk1iKlR0x6jEMm/egL+?=
 =?us-ascii?Q?iZjuDCeWuezp/bpnCjIsWxBq/NTHS0WD6S3ReHqhYEL7eKlMNS5lBg87zqtT?=
 =?us-ascii?Q?TBDvZmO6R9i2d7AeF5hDCy4QypxRaqGUn2RF6S+v3UZQzHeRW9A9Lm+SAO1j?=
 =?us-ascii?Q?zmFtF2S1bITbN+T3VF0FXQLHtVk5bGGwSARgmM5r46IaV0ZXR5Ee1kvLGi20?=
 =?us-ascii?Q?CIM/A/790LI9r1Uh8QWQLUcyD9H1OXCsV4wxrAbLXniGQs/NbX4NmIyJ6tjr?=
 =?us-ascii?Q?6Tscm3SckmqWbn9PSfV2q6ZQ/Xnc/PNQkuKy0baupStlEcuPKyocqQZHNZQF?=
 =?us-ascii?Q?TeO7eh2sIeyNddirZKvMYJWi9TzqKCskx5MzHAPaHTsf9kJlB9Uk1qdMiCyL?=
 =?us-ascii?Q?vjfAoL2ySwBtvmyQ7GipEaMVXK2+L5LfF2F+kxUb/dfOB7fYgoVESA5kxzrX?=
 =?us-ascii?Q?figYux2dc2hyhkiVBe6UhKDrIvxAntEYQUNvDAARrDW+QvusqG11xz0xh6uU?=
 =?us-ascii?Q?GpYCNx7MdvF2JhEQoydcd4Dvjjyi9hWDZZJRADSQUX2tG+D01wqjW9nFyDSe?=
 =?us-ascii?Q?reowLhf5Vmhn3nxXGdFWnXr+KIOQfa2kc6kLKhk3q/2i+bXymWg2/oPiuq4U?=
 =?us-ascii?Q?7qttU5vKxg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: a92b1dca-9c46-4f57-8f6e-08df4ededf24
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:38:44.5785
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7t7h6HJ4Go0TulOh1OoQrweTasz00ozr79i9uq2GEJblZ6anIQ3K/a+ql4TQm5Tsfz2TbAK727PE5Sk9D1qqHyC4xg6A82ssSQq1XQ+EXc0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0809
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 12:38:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251592
Content-Type: text/plain; charset="utf-8"

Version 2.25 --> 2.26

* Fixed two low priority bugs found by AI. Neither is exploitable as far as=
 I know.

- Update version in local meson.build

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../0001-getopt-Fix-signature-of-getenv-function.patch          | 2 +-
 .../which/{which-2.25 =3D> which-2.26}/meson.build                | 2 +-
 meta/recipes-extended/which/{which_2.25.bb =3D> which_2.26.bb}    | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)
 rename meta/recipes-extended/which/{which-2.25 =3D> which-2.26}/0001-getop=
t-Fix-signature-of-getenv-function.patch (96%)
 rename meta/recipes-extended/which/{which-2.25 =3D> which-2.26}/meson.buil=
d (98%)
 rename meta/recipes-extended/which/{which_2.25.bb =3D> which_2.26.bb} (92%=
)

diff --git a/meta/recipes-extended/which/which-2.25/0001-getopt-Fix-signatu=
re-of-getenv-function.patch b/meta/recipes-extended/which/which-2.26/0001-g=
etopt-Fix-signature-of-getenv-function.patch
similarity index 96%
rename from meta/recipes-extended/which/which-2.25/0001-getopt-Fix-signatur=
e-of-getenv-function.patch
rename to meta/recipes-extended/which/which-2.26/0001-getopt-Fix-signature-=
of-getenv-function.patch
index 457d11fb44..bca63e5ce6 100644
--- a/meta/recipes-extended/which/which-2.25/0001-getopt-Fix-signature-of-g=
etenv-function.patch
+++ b/meta/recipes-extended/which/which-2.26/0001-getopt-Fix-signature-of-g=
etenv-function.patch
@@ -1,4 +1,4 @@
-From 3b823f4fbd3135c27287621ee3c315ae5975382d Mon Sep 17 00:00:00 2001
+From 0bc3c93285be014d6c2c054f7c03b72e97dee5b7 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Sat, 22 Mar 2025 17:56:19 -0700
 Subject: [PATCH] getopt: Fix signature of getenv function
diff --git a/meta/recipes-extended/which/which-2.25/meson.build b/meta/reci=
pes-extended/which/which-2.26/meson.build
similarity index 98%
rename from meta/recipes-extended/which/which-2.25/meson.build
rename to meta/recipes-extended/which/which-2.26/meson.build
index 045dfceb66..9b40222459 100644
--- a/meta/recipes-extended/which/which-2.25/meson.build
+++ b/meta/recipes-extended/which/which-2.26/meson.build
@@ -3,7 +3,7 @@
 #
 # SPDX-License-Identifier: MIT
 #
-project('which', 'c', version: '2.23')
+project('which', 'c', version: '2.26')
=20
 add_project_arguments('-DHAVE_CONFIG_H', language : 'c')
=20
diff --git a/meta/recipes-extended/which/which_2.25.bb b/meta/recipes-exten=
ded/which/which_2.26.bb
similarity index 92%
rename from meta/recipes-extended/which/which_2.25.bb
rename to meta/recipes-extended/which/which_2.26.bb
index fff8e97cf2..35916c47f4 100644
--- a/meta/recipes-extended/which/which_2.25.bb
+++ b/meta/recipes-extended/which/which_2.26.bb
@@ -18,7 +18,7 @@ SRC_URI =3D "${GNU_MIRROR}/which/which-${PV}.tar.gz \
            file://0001-getopt-Fix-signature-of-getenv-function.patch \
            "
=20
-SRC_URI[sha256sum] =3D "1cb83e4f702e60b8211ab5ec4c2afbab1b1dec80209456a7d2=
faf7584ed225ea"
+SRC_URI[sha256sum] =3D "758dc7d6fb44b9a2812a2884cacc6d19227dd3258d16535738=
1a752cfa94f4b2"
=20
 do_configure:prepend() {
        cp ${UNPACKDIR}/meson.build ${S}
