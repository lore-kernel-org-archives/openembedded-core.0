Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9101.1796985575632276588
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:39:35 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=M8mnTsQi;
 spf=pass (domain: est.tech, ip: 52.101.65.46, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GhAb/j3M6N3c0+bhwJRH4wuZEOOM8pvlK78axfOvp4lGM7L7LRcA9RsfsoMUkgqDYynE+tk9HAD8iXnvvH/CxUeSA2JaHXi7+xWMmLHxp/cjYgrmHDz2J7d+314ANqJJ9mVg3kmtAJJYttW93KaexxnNMwVrnhLQOowPu0vgcIiqiPHr1NJquhUrY21piuW/bRXHyEHUG4l8abQmie+7cGQvpes1Ta4uqf403jb70m+1d9qnVQWewschkpbGmhAsUdMcxIJXOgMo7yvlv/Nc3g6LPn/BwHbUDOLoSUjX4gdB2hpi2tpLrZjro2ewinMcaAISYgwleNudxYsqT0uDfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=is5h/63ioJtUdhjxd2no61O9BKiN41Veb/kUNzJZqE4=;
 b=E67k38sb+D/XweZydEmG2lU/S1UEr40S5kX4yMg/sK3J6eYuSKdkaz+5MuICd5RDYjKjA5n3SR2ylpPDwYYsTTfoJslNpweoVAYEcWR7JoGC+RqgGMP59/ugXaHD+6KoeG+oExEfxfqXMBe3eNVPf2ZyXIgnSRo6N/RXT5LNpEpppOcgwnT/l7mXOYV02Bset5KKx8bR11vxEu4W83L9zuFmdZOWO8P+EZWR/MFqig60wEDgfhqOAR1ruaJwDnm0zkuGy2AO3+ahb1sccNKrzbWMVB0zQAM26T2TjuNGqUNuOFc1Z7L262BbsuKgKuGOqvcjWPGC2ctuSecx7n8Sqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=is5h/63ioJtUdhjxd2no61O9BKiN41Veb/kUNzJZqE4=;
 b=M8mnTsQiOXHUAHKbVkG9b1LGC+l76Mh40Nmipwuv+1ax6RSizN1MEe3lhSKQhtlvDqGlrtMsOPBBSag3zOGnoCOhUfZ8RB27lE6fN/cmlnZFgV/1Xjkg0ph/dNfAwvSSPO9O3qIvrz2Pp3zMgNY6a062KD/7LWO1vqxG7+Q7mZrM45Ic2/CFIdthmVUSOec4RLZRHvm62LUwCDbcdgVUXpeOEki5x1wzHqx8tTFHykmwaiA4vg/xIbuHKGPbrQWbowbHP+XlT6xafuXEo01KFdC27+wNy1UGCj5Dm45kbRO1mp0G9Ndjs3jIo1u+9ooxR7YtDmZUvL3oBDXZq0Nzjg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PAWP189MB2761.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 10:39:26 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 10:39:26 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/3] valgrind: drop s390x_vec_op_t.patch
Date: Fri, 11 Dec 2026 11:39:20 +0100
Message-ID: <20261211103921.70288-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261211103921.70288-1-jaipaul.cheernam@est.tech>
References: <20261211103921.70288-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0227.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:315::13) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PAWP189MB2761:EE_
X-MS-PublicTrafficType: Email
client-request-id: 21e768ad-a26a-4674-bba1-03eeb090f40c
request-id: c079ae11-f12f-4f19-bdf4-08df57730751
X-MS-Office365-Filtering-Correlation-Id: c079ae11-f12f-4f19-bdf4-08df57730751
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003|12006099003|3023799007;
X-Microsoft-Antispam-Message-Info: wJ/zW1Du4FnSzskENz1cb5FOAiOAMhfNVaQOhUVx/iO7f2ejxumexaxML0Q/tVIglYUNrlXNyvbSn6ei5ge+iHsu8b2M2VQ3VbWuWZVUx3SEy2taZlOPMJmG8lJlQfAng22eQcSeS/FCXBomCLREvJmtgDTXQoXTv8SSJq9eznnW52WpSMman6awiVJNn9Mji1RE409q2+M0FXkO0ruk+6QEUgNciHkHZoDfmNQJNNv3U4Qo5t2ic8o7JW4byPnPjIw5LsHbwbaFAqHwRi+J9wAv0/14CuCItjJCOqb5XKQ6q+Vimow6WNljMVyIevYg75Cv9y53G+Nyo80FL0DbC8aZw4FCbO/GfC6qke5Jtxd5Hgepg/6HxLsdNLFTjCcHNbw3Q9GxkaKK8/Md8ehsGhasLr1Mq2TDykKHc/g/5Wn3TDV7sMlANLhSd3HFe83F8z/alvQ3fHQ5qBafxmqFajOmg/1BeIohX7r5JQES7LZEsZJw9Re6TkcF0iKK8KCUZuWotL+siloB3/VIbcanc8wkhn9ppdAcfVgC6biJ68Qt8NY0Wv+fSNhiBagb5fpbBnHN5dN2O0tx2zy6uC8o5S37ITPsI9N0/6EELt7W9X95ag0YcXqfFeXntci8ylHY
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(12006099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TAhYur20XQaExbrJRytYO+Mk0BufV2A/PstyTydJ4UJc2pcon/K+UCA9LMxF?=
 =?us-ascii?Q?OHm0krU4hSd0Y70KjCdJXodZyphO+QggQaUb/vMs+s7kj2C706jjN0/v/9hq?=
 =?us-ascii?Q?kWbc1fOyVH3eqp7976MWvsbZBzskV1I7DNsOLPfWLCZ2PkAeKtZ7tlE9pvhs?=
 =?us-ascii?Q?9QtE1N2qvw5tuhhSw0cWhgVUzT9Af8rbpXMPOKZGvXOhJcKgfsXs4Jc2Odoe?=
 =?us-ascii?Q?e6JS7DQDfG54aVMsPqUxODaK7lK2PX7idiKwXVVHq3/4d+XCrAdYahMA56GX?=
 =?us-ascii?Q?1L9b2gTvvXD9i/c1ahZtP7o++EAi+odOFG/vq9GF+vuAezQpHVsFB4woKGN5?=
 =?us-ascii?Q?05OGwEDSRMtgfv68M0Orqx7cE/sI8O9IRlxKPDJG6IF0cTvaFXoECSu/SPxc?=
 =?us-ascii?Q?PpoI0NrLDeofym/uupmejGF3iFN9MIS5V/I7wVyFZbBIWDBBQ8ipbiTBzNH3?=
 =?us-ascii?Q?vcjAmhcSAH5mvE7qSeUaiqB7q6sk53Vzvga/E+1hnUp5rINjPpSJoXfFRMUH?=
 =?us-ascii?Q?Z5POLLwc86k6lNbYZxSeGf+NVk/GueANRDgZecVSf2OhrRfkDnd5dilk8wyp?=
 =?us-ascii?Q?zLq43FauNkEN4VOCEZXKCS7WZ2U0vFQ5UeiZMFzYQ3B3KmCAB46fM7gpjrRl?=
 =?us-ascii?Q?VgMAfzI47XaH5k0hA0su+SJcju1mQ1skbp1uGTdTzGRRXpTWkDAi4tKnBMFW?=
 =?us-ascii?Q?4324zY2pZQdV0e/CkafSz/mauxlwi13d7Xl7HD7VUOVSB8YRn0H+HYlzcYrX?=
 =?us-ascii?Q?n+rogBBAfTF34NARKQBDGxo9pg4guj6GAFtCXV9s4sNtyx0h3HBNKwH7wCIw?=
 =?us-ascii?Q?rOsJMUWrPr1KXmlRZF8IE5fPxwuZ3Pv5j2DHtBoZLWXBh0SwXjCBubBgZ1T2?=
 =?us-ascii?Q?+KROlFKDtjSlt8y9CV6JM85DyMdynxMOF9A7+VlaQWaPyIjViZsYW3AfCbtr?=
 =?us-ascii?Q?2BJEURnGd8r76C9RGKCl2HsMXGE4vO1J563jXarOLkHMNXi7hbCN+hf2PkWR?=
 =?us-ascii?Q?h0ZdjWBYonQ8xfjNKdYi5ZZiSS4CHC1lUJ18ZR3Q7tL5ELtSJwmSW8Mz3QM/?=
 =?us-ascii?Q?g67GWjKMbVL0QQIzP5BCcqd8oKu3kUhc60lUgwWQKzmOzuF7TanQmdNZ5FoK?=
 =?us-ascii?Q?Q66+Vtz0qnPZ3fEwGaLoi3t9FDKB9BLscTL9ARyTcVqAN/a8R6vecdYQlgcS?=
 =?us-ascii?Q?Z+kheumsPDA2g3mTJoTyjLGPkesU4IXx+pLdRPpg1O9Otr83zIEGrAlbG0v9?=
 =?us-ascii?Q?7n4wXp3zoeoa54UMkJR5stQmWBBTrA172/X+Wkr77pkx/dmb6DOQymdd56Wf?=
 =?us-ascii?Q?LS8rbnaZasRqHJsx7rE21JE3mfRydoZVF+cgt5YSvp8uhW+ZnLaTfKjixjDx?=
 =?us-ascii?Q?nwtZnNk+7hoKLaa7UJ2VvF9ryMKWF2GVESq7FmFNlhqJynPKGAGNvzY/kt4Y?=
 =?us-ascii?Q?FHNEXgEQqGgq3Z2X4AKh//C206tNc6gHyNhfHVyemvE5XXNZrTLTDWcb8K9t?=
 =?us-ascii?Q?+ydtQtCVuCFQmyE4Nbx5hk/mUL9V+ZellhAPka21V6In9Td48Il8gf/Tmj+L?=
 =?us-ascii?Q?DYZ9m2p9Ms4zDYd86XynpfBNu/qO5k8PYX2nGd7AiERQNHSaTD4JZHQXmm9c?=
 =?us-ascii?Q?wVO2Dostg+wbod2JHJef5J2q05Y/7xpuXtZY2fuSH3C8jC4C9/M7Ud5eg3Ut?=
 =?us-ascii?Q?RBGyXTuVddIoO4+dL4xdOcTPH0iLQeR0nBiTqEANWCIrYyq3/plgEfbmMm76?=
 =?us-ascii?Q?iLcl16huuQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: c079ae11-f12f-4f19-bdf4-08df57730751
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:39:26.7354
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fdSwjGbC0rt59vDzhD5S82q0/JYaAWRg5EIRoJxXgHUaaeRgadaG2vjd5D1idNLAcJXkNOS05dTABQdCc+K4Z954y5cfk+WncfX+e4mmiQA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWP189MB2761
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:39:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252614
Content-Type: text/plain; charset="utf-8"

patch was added for 3.15.0, but upstream fixed the -fno-common
build in 3.16.0 by making s390x_vec_op_t typedef [1].

[1] https://sourceware.org/git/?p=3Dvalgrind.git;a=3Dcommit;h=3Dee18ab11ddf=
41a7a484fea01e8738c32bae630d9

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../valgrind/valgrind/s390x_vec_op_t.patch    | 32 -------------------
 .../valgrind/valgrind_3.28.0.bb               |  1 -
 2 files changed, 33 deletions(-)
 delete mode 100644 meta/recipes-devtools/valgrind/valgrind/s390x_vec_op_t.=
patch

diff --git a/meta/recipes-devtools/valgrind/valgrind/s390x_vec_op_t.patch b=
/meta/recipes-devtools/valgrind/valgrind/s390x_vec_op_t.patch
deleted file mode 100644
index 9b4bfd2a876..00000000000
--- a/meta/recipes-devtools/valgrind/valgrind/s390x_vec_op_t.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From dcb40da8ebf6ad6fe1ab308973c7896717f7e199 Mon Sep 17 00:00:00 2001
-From: Yi Fan Yu <yifan.yu@windriver.com>
-Date: Wed, 17 Mar 2021 12:16:31 -0400
-Subject: [PATCH] remove s390x_vec_op_t
-
-s390x_vec_op_t is not needed anywhere, only elements of enum are accessed
-removing it ensures that valgrind can be built with -fno-common option
-
-Fixes
-ld: ../../VEX/libvex-amd64-linux.a(libvex_amd64_linux_a-guest_s390_helpers=
.o):/usr/src/debug/valgrind/3.15.0-r0/build/VEX/../../valgrind-3.15.0/VEX/p=
riv/guest_s390_defs.h:289: multiple definition of `s390x_vec_op_t'; ../../V=
EX/libvexmultiarch-amd64-linux.a(libvexmultiarch_amd64_linux_a-multiarch_ma=
in_main.o):/usr/src/debug/valgrind/3.15.0-r0/build/VEX/../../valgrind-3.15.=
0/VEX/priv/guest_s390_defs.h:289: first defined here
-
-Upstream-Status: Pending
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
-
-Signed-off-by: Yi Fan Yu <yifan.yu@windriver.com>
----
- VEX/priv/guest_s390_defs.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/VEX/priv/guest_s390_defs.h b/VEX/priv/guest_s390_defs.h
-index 5c87d2b..9210822 100644
---- a/VEX/priv/guest_s390_defs.h
-+++ b/VEX/priv/guest_s390_defs.h
-@@ -281,7 +281,7 @@ typedef enum {
-    S390_VEC_OP_VCLFNL,
-    S390_VEC_OP_VCRNF,
-    S390_VEC_OP_LAST             // supposed to be the last element in enu=
m
--} s390x_vec_op_t;
-+};
-=20
- /* Arguments of s390x_dirtyhelper_vec_op(...) which are packed into one
-    ULong variable.
diff --git a/meta/recipes-devtools/valgrind/valgrind_3.28.0.bb b/meta/recip=
es-devtools/valgrind/valgrind_3.28.0.bb
index 94802267c8c..ea2cb35459c 100644
--- a/meta/recipes-devtools/valgrind/valgrind_3.28.0.bb
+++ b/meta/recipes-devtools/valgrind/valgrind_3.28.0.bb
@@ -20,7 +20,6 @@ SRC_URI =3D "https://sourceware.org/pub/valgrind/valgrind=
-${PV}.tar.bz2 \
            file://0003-correct-include-directive-path-for-config.h.patch \
            file://0001-valgrind-filter_xml_frames-do-not-filter-usr.patch =
\
            file://0001-memcheck-vgtests-remove-fullpath-after-flags.patch =
\
-           file://s390x_vec_op_t.patch \
            file://0001-none-tests-fdleak_cmsg.stderr.exp-adjust-tmp-paths.=
patch \
            file://0001-memcheck-tests-Fix-timerfd-syscall-test.patch \
            file://0001-docs-Disable-manual-validation.patch \
