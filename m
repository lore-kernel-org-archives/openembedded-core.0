Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.34])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10239.1796729178823585469
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:19 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=aPD7uuhj;
 spf=pass (domain: est.tech, ip: 52.101.65.34, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ooKMengNuxt3+tKX71wVoQMsnBEMGnnIK+nbkWNVFtzwRr2wTrP8/lLl2//z+WXSZKJZeMxqmyRH4Rm/oPqkLuqvz6/pxXnxnScBqvEJOvcV2jCHrNdTcVKmP7aRcsRLW7PjkkoDiKoC1ts5DYaNprCPcN1d/oJqML+4mDKPfsatTHHj81RJBZyFYiyHeHAG2doX2Terr/7ANgoc6xi0NaodVKncCy1uPLU8v/S231Je6StluK2Fd2qAwGNxrZJlRfQGrv2Iy2k1JfC7Ad7iYVYD1nlvcP/ucfjQ1ELRi0B+6B0TPueS+SnWxZhISqv+cIX94ubwW30bFwYSuT9Ygg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Oa8935bUpRX/hhglxr6sJHJzAV8JbLzKzDHcEZjMXwM=;
 b=Kja8Eb+Boeg7ZbfPS+8bq1XyAk15r8GkPjoLU7AUANDbdOJREhKDEjKpQYbLf1Uerx/3Pi5iDl9sPMEYht79WGlyyyb4UQ2IsSGHcE7b51a7e71Yf+pKvDMXvDp09P5ZT525TEudFIW+mJl/9zRpidFXZqxQQfCp5RsN/UbeC/1bR9O+1LNQgXcdqI0Nc1SP18ilpZkvgZbHacWccw1eXrZLGeXNfc018cB9UmDyWXrz9xBB77R936ZDhvVmUQcBSiK8eEmaC02RhhS+lNARTYD/tbAdKEuaOy0lA/BDyQwbvwYvId8S8DDALOK/6uAA9hOuoE4XVGtmLrRzWwcl2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Oa8935bUpRX/hhglxr6sJHJzAV8JbLzKzDHcEZjMXwM=;
 b=aPD7uuhjsW8av9XtLg38L9R6bFoGmBKXejMfaqEs9+mdycywUpC/co++N1iVRsGyh9csbUzjnrO0TN102GBjn6fXSMKFFP4oArB5sI+uoSDPCELVWahZk78HxBWDLAGW9SjTTo+9v71qi7dl7D0oDEcwPRE53Q6vBMajk31ZnG2zfS8rCgvV2WIS5t+Ro78UUyX5Y9rryUOn0Mlf+XcHAygS4w+Jxuj5XZzozc8ZtzUL5zYhIQx49UE+hn70sFpdOZQkd9zv8Zb5HQjEjQtmcc/YquJeKK4s6w/lLe2sRsTR/NBKtlKAoYIJO6Au8R4hZwdPNaKKQI2rm42Re0/IVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS2P189MB2555.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:06 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:06 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 02/30] wireplumber: upgrade 0.5.19 -> 0.5.20
Date: Tue,  8 Dec 2026 12:25:32 +0100
Message-ID: <20261208112600.18869-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU7P191CA0022.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:54e::22) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS2P189MB2555:EE_
X-MS-PublicTrafficType: Email
client-request-id: 91b7e5bc-a967-4683-9bd9-1a0e7f16b078
request-id: 06a0b43e-48e4-4015-8259-08df551e0cfb
X-MS-Office365-Filtering-Correlation-Id: 06a0b43e-48e4-4015-8259-08df551e0cfb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|5023799004|11063799006|18002099003|22082099003|3023799007|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: rKMJl0lLpMaceKt9RfsF45eiVvbJ5XSljk05A46VFL3FYMDbqsN5B3Wk3bECXj01SLmJKBVBvVOF6zV+5ye7VOf7VoKehnfj1yKgyJq6wq8z92b/qCdiElLY3Vlg60FPAQC3eXVWzhpoocFFVqav9c+vZHcO6umzywYM6Yet/CmICPbSqkhXp2aDmShD96enqITE4P6S3yFYgA1xJptTEGis0NiHztPethyHwBrPh4hlRve9d78Dp+OgzhCkVa9XiBrJyW5Pj5b0HXr1N5yMUP1NIQZ5ryitrPVkazPbGEzuNGkeUKFSd8y+qQ4UuMYmDExWgsw7WMCBIT7805dbvwjOSNt1+8x2QL9Sj+monxO5og7OpLC9uB+h+WMzLZPJ05F4Okanxp7KDWbbRaGxlCg1zxbITGLnSe8YmkDcwVl80q9faC+RP1jzF4ZpY0pVYyijy1BG/XM12AshbB6kE0QZF+CWjIzEsmw7wYF8m6JgIxGGD7Ea5coxwL7NW/30T6MTEenc2NRVQG8mRfHOoO47uvhSQs1DwRO3zGo0it1tlodirfqJyKOjTLZZNkMRz0wGshgzugSNig+IgMKt8Z8s3cj7H5q0ysRmMDcDhLSGTIxMhzC+002sZKHswKmlIYYklpXIUgxOBCKi85luYNFOyq6yQbBynoq/LuYEtk4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9nh+AzRsatjug+HoqjCNw1olzzw6+yuFFd2D9c+QCO1y4sv9C9q+KfOw7D0G?=
 =?us-ascii?Q?UOtiI9WKTFGu/P8XOR7E8s8URP8B8/h19wxUHNMniWj57gVGpdaY7lLiX4w/?=
 =?us-ascii?Q?BgI+ZS684Z6PUT/GuNhNAMXGHnWCf2/VrJn5uWMxgJi5Vo6oKww0VOF+i03O?=
 =?us-ascii?Q?LDpCUcO0kr51EiMLbvr/hQz+Fvtu+MAIUO5gL6bzaPFafYt9d+j1WksRvQIa?=
 =?us-ascii?Q?ZRGQoJAa9OMAzjxrIzBaeb2CD98z6+oxm+zs2GmTKiv2+EWrbHMang8zk7PH?=
 =?us-ascii?Q?3/JChWtTFPSbXvdyGQpocvqlc80i0P4I1QOMb016yRHOqIQxOm7Jx+tv0/8q?=
 =?us-ascii?Q?VaRoITbThDJiKlZqYi5ZLYimPEKOBQtZud0SkyLRTAkGZUz4CTrgy88PbjY9?=
 =?us-ascii?Q?hq89W8eUfRQVxL6DcgHbhxXNDsUu1dBHh98igyiTefmxn0xp/3WehNJpXICN?=
 =?us-ascii?Q?uIJ7JPjDwS2/SJ0E9vRVJCGb7iwTRwYqnnI9hifrv0sqF0X9E1OWLLujnFcQ?=
 =?us-ascii?Q?fIyutktlXGcAvFKli6ZrvipfES1YujiCl6EgioOTkHK8pxUeKitbgyx/2PDM?=
 =?us-ascii?Q?u0QPJMFULHTZHOLg4pYrQmgWUJ7DJezd7Bm/2mnEfvZwELVx6nECgIOCEABS?=
 =?us-ascii?Q?gIspuFK7N+WRaczy4bTqd4/JrIc4DiXCNvnP9lM7W8E1uXnBjf+8vqFn89yI?=
 =?us-ascii?Q?5WPsxykgoIfmXkFsv932m5uQxeS/hTixh3946C+EJnY0LF/xxR6bZ3o4bo3c?=
 =?us-ascii?Q?lQJnaluX1DoS6ediTgGwz950AStN3gX+AK9meObB7Ix8FaOlQGaNNeU4uJuO?=
 =?us-ascii?Q?HAdrtbtn6KJb7o8D8A+Pr0H7U3/sF62k5b+Q+ufFWZeTSEHApdPy+tqJ+9lF?=
 =?us-ascii?Q?WdEa5UfXJwTrwW/i3QUTMhukhYxIS8trzCt+9poCmXmmCkGWwHvYW+FvtQpW?=
 =?us-ascii?Q?G1l2yqPPikL/sTrqq77UlwaAZO5ZGXcrQij+M/Ng4wkeg05ClSDFg35vVIAH?=
 =?us-ascii?Q?L0YLXF5ec4tBvvfAwvB2QLKF/e2LSPpNkTq/WuZF4d6CKbZ9qLI34pj9z13U?=
 =?us-ascii?Q?0Ru3f0PhcEFn/QNZGf5qIfb758eIt1+Ll4WIkVDuGDZ4S68k+EDvDcEoY3By?=
 =?us-ascii?Q?CwumBau5g7mIhnSMwT5g1UB296HeZ4Mqj2RfNQ6mUWLcwmxYwKH4CKjizZwo?=
 =?us-ascii?Q?9ZmIvWEXAjINs4j8veptNp2zj8u4F5lyzvnJpSci31oxpprUhjdCkhsHzF0J?=
 =?us-ascii?Q?fSNu0VvTg9+YyCt8lh42hgD6xsuZethu7EFw6Q39IRCyphS9aIz7vKVNCKXg?=
 =?us-ascii?Q?2cHHuVB2+m+JPSNe2/6bnk+roiqx+XmOUtRhdnQbcObjDqJ+VqD9GnS0wf6+?=
 =?us-ascii?Q?CGDaYi194+V2jR8TocBAUcFeQsm4qILNm/EXdMHTo5HW76Biq+PilgN/HgDX?=
 =?us-ascii?Q?E0RAfEyaTWq7PeN5pIN54bZLREmDGlAcWlXVKwFnfTANlZ6EYEQJI1cgsl4l?=
 =?us-ascii?Q?RafU7bZHv+D7qp7y016K9XPGeBsJDde6PNNq8AGB0xzAF1MOhofpUam8UvRq?=
 =?us-ascii?Q?KHM0ZnnfP5bH+UWk13jP3qh1xghKYmOgtvg0CiassetLhhpAkTT837Y7mrHJ?=
 =?us-ascii?Q?F2IkQMX6e0YPPem2UEm5orjQD5DasLp54+TZD7zrXu5rJ0zHwXzCNuv3ysx+?=
 =?us-ascii?Q?po6uBU7RJI5u++AgcaLKv+5OyB+H++65L4H5ogLzMitiB35PwFMxd+LCNfBA?=
 =?us-ascii?Q?uaqtHDi73w=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 06a0b43e-48e4-4015-8259-08df551e0cfb
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:06.8125
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1th7zK89yXzJPeLhq7penOYvPg2lk5GuepCHMF16a8FNghVdso9gqOI8e4vuEY1e7ncwssq67/CucKOwZ9APDJ+nQ2/LZwldk+5n6pErLKk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2555
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252264
Content-Type: text/plain; charset="utf-8"

WirePlumber 0.5.20
Additions & Enhancements:

  - ASHA hearing aid outputs are now named after the set's HiSyncId, and th=
eir
    volume, mute and balance are saved for the set, so that they persist wh=
en
    the other hearing aid becomes the leading device (!988)

  - Settings changes now also push a ``setting-changed`` event, so that scr=
ipts
    can handle them with event hooks (!943)

  - Reimplemented the event hook sorting using Kahn's algorithm, which is
    simpler and allocates less memory (!986)

  - Non built-in PCI sound cards from NVIDIA, AMD and Intel are now named
    "Graphics Card" instead of after their chip or kernel driver (!993)

Fixes:

  - Fixed sandboxed screencast clients being given access to all objects,
    overriding the restrictions set by the portal, which allowed them to se=
e
    all nodes (!948)

  - Fixed camera portal clients no longer being linked with recent PipeWire
    versions, which also check for port permissions, by giving ports the
    permissions of their node (!968)

  - Fixed changes to other device entries of the permission store, such as =
the
    microphone, granting or revoking camera access to portal clients (!970)

  - Fixed a second ALSA node with a ".2" name suffix being created when its
    info changes while it is still being created (!991)

  - Fixed streams failing to link and getting destroyed when toggling the m=
ono
    audio setting (!943)

  - Fixed the Xen VM type being reported as "zen", the VMware/VirtualBox re=
gex
    in the ALSA VM rules, and VMs of types unknown to WirePlumber not being
    detected, so that the VM rules apply to them (#1054; !946, !950)

  - Fixed objects being left partially activated when their activation fail=
s
    or is cancelled. The features enabled by that activation are now
    deactivated again (!973)

  - Fixed proxies of registry objects not being able to be bound again afte=
r
    destroying them (!972)

Past releases
~~~~~~~~~~~~~

WirePlumber 0.5.19

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../{wireplumber_0.5.19.bb =3D> wireplumber_0.5.20.bb}  | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)
 rename meta/recipes-multimedia/wireplumber/{wireplumber_0.5.19.bb =3D> wir=
eplumber_0.5.20.bb} (96%)

diff --git a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb b/me=
ta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
similarity index 96%
rename from meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb
rename to meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
index 3f1f13a56cd..24a7dbde089 100644
--- a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.19.bb
+++ b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
@@ -10,12 +10,11 @@ DEPENDS =3D "glib-2.0 glib-2.0-native lua pipewire \
     ${@bb.utils.contains("DISTRO_FEATURES", "gobject-introspection-data", =
"python3-native python3-lxml-native doxygen-native", "", d)} \
 "
=20
-SRCREV =3D "4ab992fa2931ae2b17ef73508b1370030b7878c3"
-SRC_URI =3D " \
-    git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=3Dmaster;=
protocol=3Dhttps;tag=3D${PV} \
-    file://run-ptest \
-    file://90-OE-disable-session-dbus-dependent-features.lua \
-"
+SRCREV =3D "98b35b54a20b601b8861c1d780a9de008dadfbf0"
+SRC_URI =3D "git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=
=3D0.5;protocol=3Dhttps;tag=3D${PV} \
+           file://run-ptest \
+           file://90-OE-disable-session-dbus-dependent-features.lua \
+           "
=20
=20
 inherit meson pkgconfig gobject-introspection systemd bash-completion ptes=
t
