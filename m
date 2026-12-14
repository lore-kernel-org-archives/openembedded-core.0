Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.66])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74325.1797252662531862768
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=RWLOHx7w;
 spf=pass (domain: est.tech, ip: 52.101.66.66, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WA0nXfFWWw3kTeWoFuoGrclBn2uK2p646NMsSBkHkYoqQnmccuEM5crebHxZE85/acXKIx0G/L3SmsAnamz7PzVYYllqni8slY9wAKN73uMQD9VrQBC35JQOIiKS77xGgf+hG889yDBy32oku8TsWYH5y/OwLU/Jx2Iyb3eEeMyS2eBbgJyIIxF7mn0sOfi5e9sqMXe+vA0nry39ZIPS7iBt8/T4sGrcPEYYpb7tcnT8an/BdM3/W7P3Hkess0MhghlKXJyVjQmgHg0oOs0kR6+gxVFZMPoXG6ig0YTbZWBBZqomeUjPd88VlSG/CIM4p5gjTg7OW+xML72ecTOn7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zqw5ZyaCNj2L+sWW1aG7oAPwjkBUnIdsic5ZNJrfIqY=;
 b=NOtC3KHDNvQbDj3a2ytDy3cHjryPehfbFctXkYhNac307KhoZFyQXNur6mBYA0HJRIaqXgwyx6qQml4tu2kcqBikMdM9+dpwvKRb6gUGzJ2aXE2ptNu0C6lyqwU7h+bMZ5CEskumIDIk5Y1mEBnEDVH+5HrCGE/IHy5L8h5VIl7as8Ho0HCkvFPsdFyQl2yYHF7uZ9/R5M5NBIVxYZgb6RiuUJmUHxX5AXfPeSgYH+KcmmajPzNK7+vah1RB2aGdFnWcmr9e0fOP3vj32B8ii6kGgdbZ2PkisfAvJwb4TtenteebtKycQvrtbtKtolq1U8nogMPw5+6t8j3U3oX4VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zqw5ZyaCNj2L+sWW1aG7oAPwjkBUnIdsic5ZNJrfIqY=;
 b=RWLOHx7wnfh8RcJZZfvPIFYfDQ5bdywaq6NEq88cJypFMNAChxAIFR3hhFB0xIFlcSXGcMkBE3zVKqjq1c/quY3GjCHEBIpan43X8EoF24ZtZk5g000q+b6nNA6i+9ZB4QmyuQ5FesPHj7drgIZ0oWjk6qbtE7xVtXiJRoytf9xsGEm5hm7maiEli/Iq33TWkO4je1Pvn9eyFC9QrHfjNURkJBlsOKqqGug2T5GmzSu6Ocppm6KwskTXFeebevXv9aJR+Uq10y5cDUqWvczyFOh0+e2Np5x2l8W6nhK21lJSDHYkZRJ9WlT7Kbswbi5g+V/TDKq8aML+6DDGvljWzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS4P189MB2088.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:58 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:58 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 21/29] numactl: drop 0001-define-run-test-target.patch
Date: Mon, 14 Dec 2026 13:49:11 +0100
Message-ID: <20261214124919.96271-22-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO3P265CA0019.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:387::18) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS4P189MB2088:EE_
X-MS-PublicTrafficType: Email
client-request-id: 33f97f40-540d-46ca-93d2-5da0d12b9b01
request-id: 3fd6177e-4e62-4e40-2087-08df59e0cc06
X-MS-Office365-Filtering-Correlation-Id: 3fd6177e-4e62-4e40-2087-08df59e0cc06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|261009223027099003|3023799007|18002099003|22082099003|261022115727099003|261022075727099003|261028144727099003|261102130727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 13Wwy22583dsXMBOffR5EGNfbDA69BAPvoT49+fsqP83ExOFRVwgjhC76GzzCgZC3199J+dVAbbqEYrPENKcra0l7eRFENiRpMZQc1z7L6EoHdj3pKTqqejE9ttoXJz5ZhJpDuL/mCdf8t1acl1SF4AcA5Ou9ur/OYJm537u57uFJ8nT+RC5ORU/orwKtG7tQGnIyCNoZlK4Cg6iTveHogESWbF/g4psi1ysfUPWvks3rAvdY6U6hUI3kI0fVFoynUg5MaAhA8xIByooDSFX5MLb1vKTXRGDCttjj8Gk3GGGAQHez5l8V4QTZqVJFOlZpvuxe9fBEgx1Yu2lGYxUjFwEPRi8kpVx5oAUbLLiJZJ0JfaxlkaSH7W8A1xMMLo6NMoW0rBYs1KZ+EcQG1IZ7g0FmXQT6Vb+XPFc85n7dI/ZmlJ67fM+mWGrRjlBASquyO6WujiANR/zA5NtLMSeoWP3GjaxnOU5LA8wgBLkcUZUpMKD6ZKRWHLSq9nItnjPuaMPJYMY6YHoGel8xJ0bjX4p9K+eAeUfqNVUoe7rn7qlgAfjOzsUTnKKR+Ehzq9OiUFaqECcwqIaVut4B1Nmd0MtF0LALGGJvGZcJtxIJKR3mjkTjcTqQavwlbM0EwqlL7T45B5N/eT5XAk8pMTyex0YFS1D5qgFWFwL3kDtHKs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261022115727099003)(261022075727099003)(261028144727099003)(261102130727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ENwYTBXRtvHynDZUCBdvlJDqBHTY213v/Dghn2n9ccq62FSltg6vk0yqErXj?=
 =?us-ascii?Q?gZYgR9FK3tc0ijLMo6/uuUwM9ct8kSD2rScsZs9UinL3QdVEIYKTnJXOdlAW?=
 =?us-ascii?Q?9RoSuKcgtkf/fDxzL60LZda8ogUjLzUAyZM+q4IaD9wyt/kb5tlCSn7B2iDp?=
 =?us-ascii?Q?Z6qN451gu+O52BtPWqgkv7qn1VMEdDkASJGEndox85ddBk+kX+mQlfzDhe2R?=
 =?us-ascii?Q?xkc0gCSK5R5nmdKhGBV0eFA3jGg2M5DTM40Vr3kviZoMiJ15DFkolemtcSQi?=
 =?us-ascii?Q?U9p7BGaMQUaCfhwPeiYY7poiMUYhJEG/tqF1NDLVlb5t/O55OBFE2/mBn9oC?=
 =?us-ascii?Q?Li3WYkksfl02OVRNDrCHVWwqkMOW+w1vm6iKjhIk/6CLuTjhMqeaj1VtqVDX?=
 =?us-ascii?Q?IAoavpKGSylSmP6APuccTmIM32AeHnK8vmVW766BjEmKNefk57nAgHFMvp18?=
 =?us-ascii?Q?EJG/+61myoQNU0m22drCcx5ixFOrqsexkMWlGUs0Nd1hnTM9xYHHICe8NkRf?=
 =?us-ascii?Q?gsn8oGZTSZd91/rl9ZGO6uIvFFZ/vMIu1lmMR8KwC7ufjj97vH2eIFSKB8Lk?=
 =?us-ascii?Q?PStzw/6k0xkgsQn/zwbDjrIifb9GrV97vLqBofGhYuE72r08l9Twnzq14zok?=
 =?us-ascii?Q?SVkVsLL4egV/Mna5YnS3KHe3A9Nucg7VX5rSzcFv0EMzZNORPNMKzf12Delv?=
 =?us-ascii?Q?Kxp8GaM7hj6wVulyWjnHnm8vzq/aee+BacMk4Br6EJpF3/Dvf0rjdNQmeGaF?=
 =?us-ascii?Q?blihENNcocIxtpsbnmukVYvte/iqHHD+yPsWeI29Piir8OPxwvIO8rlpeOri?=
 =?us-ascii?Q?t0VTl76vJZ/kNL7gEUJcCubJPSag7D9FrLtOMvO7yQx74HuJWJXScUEx010B?=
 =?us-ascii?Q?rSndX9rCZy5l7PLe6VRRALnt56AdmCyKokal1D5OJApFHgCsPu7zYzCdVCgE?=
 =?us-ascii?Q?I6YHbmzNCF8Gktzp/Tgu+aIqK0m3P4pErW1i+XOmf2NopSlhF8xgEHzKuTUD?=
 =?us-ascii?Q?pYbUBRKXa3cvmG5TfF2CPo4Sil6xSUZSvrXpZIX0Ge0dQjXbDW4zAyhTEV6j?=
 =?us-ascii?Q?wrHlTsGeX74q8kgFhtf+jmVHKZ1fZHT6gcZMIpvnFKnWWorPf9ZQVQt3F+mu?=
 =?us-ascii?Q?4HqNNll5soiSGdxBkGJeH8GkpIyNI0k464vJ9CVoqPBD122koaTxrugexqGm?=
 =?us-ascii?Q?ykLYySnsVa70cW/pNYaIjze7K+oqnSGcc2rEmnRotq7H5oqA/Qh5Dwqhi1qg?=
 =?us-ascii?Q?O1XM8PGT5cHIoOkNWNjaY1/DAtLWlsh61pMcXsT9Mo0vxR2aT4bvCET4vGiA?=
 =?us-ascii?Q?XmveTTL3qhENkH+PaZjQEiWIKM8DgNrjjiocpbvMLK4q0xcWjhdwogY3/T4s?=
 =?us-ascii?Q?JP90tC0knWci2ZMrRcCKF1F3KfZOb86fa6UNRiRkTM+tETOfp/2o3oHGnlEu?=
 =?us-ascii?Q?OCb6N7390G2fFcek29hlBfC6eAFOHuQeIjgPn3lFypTnlvw2uqWbzyxQE2Pp?=
 =?us-ascii?Q?+tFlTmYLnI7+vutixq5AtGxjSdVFU1ekoeCt901eaoy8LfstUpJsWIBklcH0?=
 =?us-ascii?Q?SARJ5ObUYdo4upLzAjW/1afi5pfEuooHLQSTOZg09Em80vCVJBZIuTiR79NW?=
 =?us-ascii?Q?/49iMMy+zN+DiGcjXXHtlNpAMGWEkVgik6t6epNa+0JZ5prJVScJCTs1a5oS?=
 =?us-ascii?Q?7mFmJEJ/cmuWo42zZciPSMLGFwL2FjTZC+4L2zub9Xx2kSCSAB7h0k8yQNmo?=
 =?us-ascii?Q?3pwYLx0q/g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fd6177e-4e62-4e40-2087-08df59e0cc06
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:50:14.2492
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vlJeIB8atokW1wZH2aqIUYV1WKGqfOuw6IzwuSBwZf176ndaiUTuC0KXasKPgcsxH/tqiypgJ8K2wLsBz2443nY5XeEA4s5KFP4ZRaUbQc8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4P189MB2088
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252787
Content-Type: text/plain; charset="utf-8"

The patch changed the test target to only build the test programs.
Build check_PROGRAMS with makefile-getvar in do_compile_ptest instead.

The ptest image runs, but all 8 tests skip as qemu has no NUMA support.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../numactl/0001-define-run-test-target.patch | 33 -------------------
 .../recipes-support/numactl/numactl_2.0.19.bb |  3 +-
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 meta/recipes-support/numactl/numactl/0001-define-run-te=
st-target.patch

diff --git a/meta/recipes-support/numactl/numactl/0001-define-run-test-targ=
et.patch b/meta/recipes-support/numactl/numactl/0001-define-run-test-target=
.patch
deleted file mode 100644
index 68b3e2491ff..00000000000
--- a/meta/recipes-support/numactl/numactl/0001-define-run-test-target.patc=
h
+++ /dev/null
@@ -1,33 +0,0 @@
-From a5e1fa272f294e739d6caaf629968478796ca53a Mon Sep 17 00:00:00 2001
-From: Roy Li <rongqing.li@windriver.com>
-Date: Mon, 19 Oct 2020 14:42:11 -0700
-Subject: [PATCH] rename test target as run-test
-
-Upstream-Status: Pending
-
-test target not only compile the test files, but also run them, which is
-not suitable for cross-compile environment, so rename it as run-test.
-
-and define test target to compile the test files.
-
-Signed-off-by: Roy Li <rongqing.li@windriver.com>
-
----
- Makefile.am | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/Makefile.am b/Makefile.am
-index da01d27..c738b93 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -126,7 +126,9 @@ regress2: $(check_PROGRAMS)
- test_numademo: numademo
- 	./numademo -t -e 10M
-=20
--test: all $(check_PROGRAMS) regress1 regress2 test_numademo
-+test: all $(check_PROGRAMS)
-+
-+run-test: all $(check_PROGRAMS) regress1 regress2 test_numademo
-=20
- TESTS_ENVIRONMENT =3D builddir=3D'$(builddir)'; export builddir;
-=20
diff --git a/meta/recipes-support/numactl/numactl_2.0.19.bb b/meta/recipes-=
support/numactl/numactl_2.0.19.bb
index 80468472ee9..17785f39cbf 100644
--- a/meta/recipes-support/numactl/numactl_2.0.19.bb
+++ b/meta/recipes-support/numactl/numactl_2.0.19.bb
@@ -16,7 +16,6 @@ SRC_URI =3D "git://github.com/numactl/numactl;branch=3Dma=
ster;protocol=3Dhttps;tag=3Dv${
            file://Fix-the-test-output-format.patch \
            file://Makefile \
            file://run-ptest \
-           file://0001-define-run-test-target.patch \
            "
=20
 LDFLAGS:append:riscv64 =3D " -latomic"
@@ -29,7 +28,7 @@ do_install() {
 }
=20
 do_compile_ptest() {
-    oe_runmake test
+    oe_runmake $(makefile-getvar ${B}/Makefile check_PROGRAMS)
 }
=20
 do_install_ptest() {
