Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.22])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9279.1796127078219381863
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:11:24 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=cSg1lr6t;
 spf=pass (domain: est.tech, ip: 52.101.69.22, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NlBCde1ewBXaPW8o1pLWTBVB+/VwKGu4ItsXsSMI2OldfvWR/1638HTVFvT9bGfmSmOujjVduCJpegnPorBtrMh9hY8IsvfQZLazTAxK5aNkqZtWOl1h/p2sOvFhLEIXddwdHQLoE9tQ4SsRmL+NWyiY/q3I2rv6K/LOSyucfXpCLKNYsZYnAQTkddiFWnBuetRxWoUGLnxZhsAUUZ+rBVAM2MWPiYHyyRrYJOuY3lRZE42tTFNzoCbOn7FSeLkIG9lpwnoUDzApXyk0ePdmImnMKBG2lYoPdIMFgYnDzS8VlwY4yIAJU2g9rFjOUnqde68gsq+I4fcPkRT0636i7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YU56vZEguAvau/JM3pZIJ7GdMtktG19EKQcLAuVBpYQ=;
 b=AC5oDc5PCul6lm5Joy4Eh5EhtclYRw7beRdATrTiW21LMcKrJeEB8pYMBSYoYahn0j3F8M2gOEMWq6/WdFVBMRb/LEjZbpLizUE+wQYPo0+Myv+YDBiL0F7rfYbBQ83kFbH5cduLscf3hblxrpunnbpc4KrkokZzMppEdvhTZxlAgSpLa5VbHv2SU164FW4HfHMoHuw3SThPWnk91OqIV29w0NSswYwUt9axScCIl+C1HJ8JhbP1i1kPNac54vMroxnh75lQcIDiv4rY9IzdmbcXJTrYkIODk/d3d2/iZZstFKKKt7SZhvW8TDMqauc0Ze7fp4i476OjWfizHQNYuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YU56vZEguAvau/JM3pZIJ7GdMtktG19EKQcLAuVBpYQ=;
 b=cSg1lr6tiF7PBQ4rVcwWayKa5EcsStqeTzmIfVwvGZt/JV1D8wZIxOCEvn18gH6I2VkAg2q3Uqh3+qanxMThP2awapSTbBUt7GFXEso2WrrtJ6ybEiosk96oqdSxF+1J4GygyB3cdObZOIHLunmvBVUAgKEpawuk6Gy+38hhk+F6TAdbEpWI7FMLtJNm0y4xhLNgOLFrXuWAlgIbGsKmINGhuLkkXcKM4xT8GKUNqMaBHvfDoCSYWNBFt5UFHcREF2WcN64wt95wH8ij3HcdYWWoAB2NBCBYdyC3jo4flpKDH9z6BdbULFvsqgpQHszbnT4YWvxkZ53X1y1Xydbuvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by VI1P189MB2535.EURP189.PROD.OUTLOOK.COM (2603:10a6:800:1c1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:11:21 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:11:21 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 6/7] gtk-doc: upgrade 1.37.0 -> 1.37.1
Date: Tue,  1 Dec 2026 13:11:05 +0100
Message-ID: <20261201121106.51697-7-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
References: <20261201121106.51697-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0228.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::23) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|VI1P189MB2535:EE_
X-MS-Office365-Filtering-Correlation-Id: 79d001ab-6ecf-4d2e-d876-08df4fa4362b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|260925022911599003|260925021311599003|260925021911599003|56012099006|10067099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: rhBcXqzWul8ILbn0FyseEkB253Gy2dlhf2NS0mcmgtZM5IErB2QmEcBUKMAGjK5Zg05nx6okC5Ke5BH9hs9iCQEG91lEzXOGPMc7yZWTgDem4/xh0mTP1QywBpHxfvovyEL5wH31K69sRhfAYudkwmhopEyFn4yETE9NBSBF9vIarTlbpXxmnOm5/PJBbfm5ZWZ+k8iCM6QYAA4ogl1j8TNNhMZbEo6esKmJoWQCMZrtPsuhrxY6t2XtZszqPYe48VmD8VHiPhCqRe4fYEp965eOrtJO/dYdRbjZMxFMu9tYFOh9PYNPAiD3tAfoKqp94ShnOQ3kPe+y/pDhO526vAPJjoFfoYGaEWMwQY0t2ZcsC33xvt8cwCYlYUy7nkMb7DUGi6MnGdnRxqQgVdyFtV8Z4sIzyA1RkM2TO9mBYPLxZQL6or7FUCbJQULvcDzXAtgoG30HRFBkCTNc+D2LKPL9LuuTfZdkqVTZLZVWB8UaQsEHgxcoEJUNPT/Kcysr50tclcro3x/z6A3dagOqGmt4/+FBHd9WLLGJ4SX6522jtuJ/2UaCOqDlrFcBjiu8s9WXKEKGzbdZPR+zzboRjC5RKrsJaY6HVNZ9scnsX9YcICbjWHc2egUeldALpdPzBY5Bhh6Q6ifAmBrC5o2TDefZUzIOO/EYRbMYNX4vvYo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(260925022911599003)(260925021311599003)(260925021911599003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?hGHYTUM/ar6zP4q48Ud+F90W2yJ7ys0ZGsU83pdQ+mRFPl+0nPIckQwhPCcg?=
 =?us-ascii?Q?8lpDzicS1neLuaIxNIpVWJe2fGh2EkGj7TJlIH/y441N2O17BW/quYJGMQXU?=
 =?us-ascii?Q?GiUYIVgfGcndVC+qhVEbn0+mJoqIqstwJoUnwiohLgHATE95Vk8kyn6Jh2TN?=
 =?us-ascii?Q?iaKty4DtG2HVaq9g6CUV/PvMYzjs4uusFu7eqCmJVjqOAeIpKVV1aTB9p2CG?=
 =?us-ascii?Q?8wBcnvxPCrfmrxvprWdPYkfRS+/b6dBXigfjhm7e6ynoqyFKHEChxb2Se6q4?=
 =?us-ascii?Q?Q5DGxCPueSZOesc4WP0paVEXwzfmogjiZehOXjVDQW/Kr2x5NTbeHwMX2R24?=
 =?us-ascii?Q?yhz3cArgzNv69fKIEGUV25m/F8UCQrbG9AMNuqXxp7UuUcO6xzGCKXU5KROl?=
 =?us-ascii?Q?0JLVI5Ugq/pW0jLOw2ZKgv/MHehUk7FqapiNEsFI0b9IKfA3VVn38aZYz3C6?=
 =?us-ascii?Q?z6HKYfxyFgS0ms4L/5HUCl1RT2nhw+2of/Mo+aVLUMKDjH35xfchqcPiLWdH?=
 =?us-ascii?Q?z0f+ELJXHP6oK6B6G3qgfmeJIiqaFbO+C4wXWK8YotZWTUaTsxWOmB/mrYdw?=
 =?us-ascii?Q?tqs03EodNWeMt5DnIHiTvaOoFSj1NDjACZgXUBFGQA+XkEqhxvT968qdDp2K?=
 =?us-ascii?Q?PMSRx350gap51f5WDy9Pjvqtcct5Q441LNv+imtu7Bv0cgRDqbf4psmkB1yw?=
 =?us-ascii?Q?PCj6IFMt5tRb0s8M2CRPGYP6xwzezyyjaSwigiFBnMvnBi2qgEhVu1YjzeV/?=
 =?us-ascii?Q?nDX8vsAOqae8RVZJIXg4O7qbeARuErQCm06uqmvrCRGm4ojHO+RJfMDANNeL?=
 =?us-ascii?Q?7RJunto+JBOCAFZEvU4BJvia2r8ryB1sdnwvwKyhTfu2Dih8EOsGh/LpzG3f?=
 =?us-ascii?Q?9LuZHMWOyS0xzOouz3KI+CYL2iPxsa/73JVUWkbZ31A7sGE3GMuseS4zbGVS?=
 =?us-ascii?Q?TUui6WQ5e3Bk+Pc+ftWjAXm9d2FwPuGSCkI7rx7piGakS8LfLiZO/A2kxy24?=
 =?us-ascii?Q?cKAUGNveTEFaUbslM9ShqADG6pE84kmhOPRv7FlW8nIwfa2q8nFvIE2c6fBU?=
 =?us-ascii?Q?lVrOwF7ooT2pRvwYOMquYyOsVk/Xd9FgguXUbw6p6reMfgIKoiLNliaH4WAk?=
 =?us-ascii?Q?nxlmKNlIOggGwV2jM8MRo4ExcvHelSV71L/1iNhoyCFtkQvep8l1PZQMNyFP?=
 =?us-ascii?Q?cI65Q3cyGHOzAFmByB7UyzKSrmM9NJ+iLUjyn7t4QQY7cVqrWDi3/g4joso1?=
 =?us-ascii?Q?ruceHmP3FwTW7e4Fm1xbELLOMuGu+AuW2klqYQgM4vyfyrxXQnT+IyvZ2XGW?=
 =?us-ascii?Q?OWfw26b+2RR2e+nAb04QJSE0gPZOzOJdvX/tGO1v3d2iTkuVGcVRRxQuxjro?=
 =?us-ascii?Q?eJMi53Nfb2pyb81Cz+3DgKPzBJQNlBFGLBit7R3t3Yr6Z0hKNsrnZY8eBcLZ?=
 =?us-ascii?Q?EdI6dx0weWPgkw69Mr+96kyZi1HZvxQueFi6YCi+GZ7yA+6AUWDpcziKmM7z?=
 =?us-ascii?Q?JGE7HaKQlpriV+qq8xtRQcs+P2OjrU1mCq/uF7povPxq4nBo03JMczpGohOm?=
 =?us-ascii?Q?O36IpjrTSACkdmBjQdIcqmIzJw+e3TbDojrb4ppCx0jcM86s3wB8yKck6/XU?=
 =?us-ascii?Q?PyitGzTEynhdve6f6xBi+3jqXO9iDtIms+ZYE3KAspN0gou0DLB2JP9aRKjL?=
 =?us-ascii?Q?Xz9lCJklvP43H/UUzWDWYJaOOqgjpq9+rfLLdMY/gBJLtguzC0mjN8RSznxU?=
 =?us-ascii?Q?zTHFSeoEKw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 79d001ab-6ecf-4d2e-d876-08df4fa4362b
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:11:21.3395
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HXSZH/yeNgYyKg55f6jIU00TdOCZhaGiCwzCSYjcsRWCB3VjgL6GIC5eOVaQC4ENBKTFALN0yYSRB/21dY2pVhj8dycJ2KIT5qe9Gc05FdU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1P189MB2535
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:11:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251719
Content-Type: text/plain; charset="utf-8"

GTK-Doc 1.37.1, 2026-11-30
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
- mkdb: Escape <> characters in annotations.
- Translation updates.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../0001-Do-not-hardocode-paths-to-perl-python-in-scripts.patch | 2 +-
 meta/recipes-gnome/gtk-doc/files/no-clobber.patch               | 2 +-
 meta/recipes-gnome/gtk-doc/files/pkg-config-native.patch        | 2 +-
 .../gtk-doc/{gtk-doc_1.37.0.bb =3D> gtk-doc_1.37.1.bb}            | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-gnome/gtk-doc/{gtk-doc_1.37.0.bb =3D> gtk-doc_1.37.1.b=
b} (94%)

diff --git a/meta/recipes-gnome/gtk-doc/files/0001-Do-not-hardocode-paths-t=
o-perl-python-in-scripts.patch b/meta/recipes-gnome/gtk-doc/files/0001-Do-n=
ot-hardocode-paths-to-perl-python-in-scripts.patch
index 1203b7e6ce..89cf8c3a2e 100644
--- a/meta/recipes-gnome/gtk-doc/files/0001-Do-not-hardocode-paths-to-perl-=
python-in-scripts.patch
+++ b/meta/recipes-gnome/gtk-doc/files/0001-Do-not-hardocode-paths-to-perl-=
python-in-scripts.patch
@@ -1,4 +1,4 @@
-From e069b394874be4a8ce55ee0e50b08deb5633b358 Mon Sep 17 00:00:00 2001
+From 3b9a6874883807bb4158040ed36dc8bcbcb95cb4 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Wed, 31 Aug 2016 16:44:46 +0300
 Subject: [PATCH] Do not hardocode paths to perl/python in scripts.
diff --git a/meta/recipes-gnome/gtk-doc/files/no-clobber.patch b/meta/recip=
es-gnome/gtk-doc/files/no-clobber.patch
index 6c92920b55..f4c33132fb 100644
--- a/meta/recipes-gnome/gtk-doc/files/no-clobber.patch
+++ b/meta/recipes-gnome/gtk-doc/files/no-clobber.patch
@@ -1,4 +1,4 @@
-From b2607b8ed3a3468fe3bae3b24577406feca1004f Mon Sep 17 00:00:00 2001
+From 900451504bbc149ec0ed5d9c1dce9bb8dd575b65 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Wed, 21 Mar 2018 14:47:29 +0000
 Subject: [PATCH] gtk-doc: don't regenerate gtk-doc in do_install
diff --git a/meta/recipes-gnome/gtk-doc/files/pkg-config-native.patch b/met=
a/recipes-gnome/gtk-doc/files/pkg-config-native.patch
index a3bef8af8e..b07f313676 100644
--- a/meta/recipes-gnome/gtk-doc/files/pkg-config-native.patch
+++ b/meta/recipes-gnome/gtk-doc/files/pkg-config-native.patch
@@ -1,4 +1,4 @@
-From 2d704126396de04b99a4090e1f36ef7479748a81 Mon Sep 17 00:00:00 2001
+From 6fca33f17ee461c58f8954da9d9fcd0d315821bf Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Mon, 5 Sep 2016 22:25:44 +0100
 Subject: [PATCH] Use native pkg-config when looking for gtk-doc.
diff --git a/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.0.bb b/meta/recipes-gn=
ome/gtk-doc/gtk-doc_1.37.1.bb
similarity index 94%
rename from meta/recipes-gnome/gtk-doc/gtk-doc_1.37.0.bb
rename to meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb
index 52746a01f1..af17353927 100644
--- a/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.0.bb
+++ b/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb
@@ -15,7 +15,7 @@ PACKAGECONFIG[tests] =3D "-Dtests=3Dtrue,-Dtests=3Dfalse,=
glib-2.0"
=20
 EXTRA_OEMESON =3D "-Dyelp_manual=3Dfalse -Dcheck_runtime_deps=3Dfalse"
=20
-SRC_URI[archive.sha256sum] =3D "2facfb530ddcd20c03ed4758ef934e832626c393e2=
cacd23fc1249b7ed0e4246"
+SRC_URI[archive.sha256sum] =3D "2dfab35ba4568b979590af2a7694714ed964bffff0=
ae0e22a1b64e8d73ddbae0"
 SRC_URI +=3D "file://0001-Do-not-hardocode-paths-to-perl-python-in-scripts=
.patch \
            file://no-clobber.patch \
            "
