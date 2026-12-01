Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.69])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13806.1796139960618868126
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 07:46:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=YusxeMbN;
 spf=pass (domain: est.tech, ip: 52.101.70.69, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=obUma3V2cgWDW/YZfJ73C+/ZkGk3eJkYX93vcoQRhvc7tE/U2iE93TBNa23ZexEI6sCperbs3rSBh70AOCFXWLE24O4rN2BngRMvuyeMU0NxatZjP/JmRKoqAyX+xAz0lSmXwdpBGZGyd0KXJYHv0V07+yc2gff9gqktaId41Yr2Z9yaH8ocXhEMNmKk1dev7tK/qCpI8pcavPsPcbmqmy7d2wIrZJ49mJCQY54lIFS6Ncg8+ifIQCyD6rSMWniA2bFNIcM6lbC9hJr0O/emc4OKyJkFLkiy/zeY3r0aFtausUarW7yt52kcjCYK+qBaCLWnd+Nr/suWzB1NSe1WRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sx7a3OTn9b5jxYtDwDpP2CHCMBlLIPb3vHqNuQj6pJg=;
 b=mwEu1oVTMGRStVtofh16EoQIWJXH3S59NyTXdh31b6dUZmilHhES/hwcNyyBkCACbvNWCG6hrWiR57k6eKsljPU7OtiOQL+13hTM+1XQ7mmsPSGpcw70Aa/wqmE5WlrI92njTduDRcsjxtqRtnBNJjadKO8rszNR2JJxx0SK5QhrMvpf5AzhghbDqoIcwQpRYOFWDarXy7ve+w6waYFxhxmLHx8WInOguq1iiKZH1xKIYlWHKyNHXdgRlzUDik82aQHp1i7U9YfFBVHPciKR/KWM/45w1Apr3k96puejDec+sL8iul5H0pvqS/43AvOO65AYgIkZR8QclparSjypvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sx7a3OTn9b5jxYtDwDpP2CHCMBlLIPb3vHqNuQj6pJg=;
 b=YusxeMbNKTGiXy1f9SeInkA3NfCJXZ3UIfkjsd6x+uPc4mJEO45pi51FUiiOIuW6N1AQ6z+gdMOuUlj1NgibPmoHs+UMNdeTqiWyof6neiCb8eo1wBsqctb4g/JH28CltoxpA5aVwmXUjPXHWKJNp2rV8+hi/uQlripoSlhrSzmgsAZCCNk9G0P4w0goHpQR2UEy4ghRx+SQEomQAnMhCq+mRjkjcRwtJK6ct27pHZTFPzvJ9fNanuqnrp+kKdDMv1y4Nb2Haw0oGTKSTtjfh93vPtWvdQs70j5z1ILG7ECgryLoJc+K81FXDvKYZUSZ4dkrchBJxv/8L5dC3RJumQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AMBP189MB510771.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:816::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:45:56 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:45:56 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2] dbus-glib: upgrade 0.114 -> 0.116
Date: Tue,  1 Dec 2026 16:45:54 +0100
Message-ID: <20261201154554.56306-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261130123838.40497-4-jaipaul.cheernam@est.tech>
References: <20261130123838.40497-4-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0289.eurprd04.prod.outlook.com
 (2603:10a6:10:28c::24) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AMBP189MB510771:EE_
X-MS-Office365-Filtering-Correlation-Id: e456085d-ec68-4b36-f6e2-08df4fc23061
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|10067099003|260925022911599003|261026140227099003|260925021911599003|260925021311599003|261026121527099003|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|12006099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: lC9e9K4Bm/fsw3lNQm3Ge7r78dN8yk1YqaAk4hlApMjoUpVkS5yd34PlIEPwLspr0xaaDLAETg0bVB+7xjb9+iR878q86MehNmHuntvv/KNFqA7Hxu//j2VFE9mMo9DOyAGDFEENWEOq1L0usuYZ9b5CxOpCb7lBX7I45WVtUcsmWKx2cU58s3rVEZ6ueWqNpeRY5TCFJeDDPeZhV+Vb83KNl4fyB9xudZgYJd5/HRYhTq0SSZ0HMuoR60H8X2NoUdZEu6MdvVD6OXF6DOiFTvxIFbl0QvlG3JdZi1omYv6oZuQSzyO04samBr7IJ1X9cO9ca6AS0TyC1WmiEagtMnCOSvjpyTygwqYCS0+822f2bbAfYq/psgIi7YOn4RbE4SbtWbUqch/pZEmiVCcD4WOROZ2d3ysg/KxPoqlXkER6BxiQVGDybUxczdm0WVb3LYGDfu+WtH0Ve5yJUfSuHMWHGKFhdVGLoUKFxXHlpjqW8u0EUH/yWXO5BaZwgEhrbGo36o25UQ8Mqc3rftEawUcj5PxHCEmy8bS+bllZMbckD3rc6SxHkMpxCcSkf8WgsGQcmUSD4vW1OItMmGQ6tWIEMFEqPZxIv4gyOwptGjr8vKA4G2GrMRiMAhdL04CZ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(10067099003)(260925022911599003)(261026140227099003)(260925021911599003)(260925021311599003)(261026121527099003)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(12006099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gm6px1wiOuZ5Gsf87kguQ/f6zNjgY5FIhMsfhdgybmMxz1k1+q0k2Hz7vPES?=
 =?us-ascii?Q?PAwnMg2Fx5rq6PTCsCX4bFTBYY++gPJVtkYUceiJ+uRrKH1GUS/ZlFujtfL6?=
 =?us-ascii?Q?VH5b36jyJPrNwTcMQ1M+ZYzEXshH3kIlMFSiRrpI93OndoruGh2MBrXSMgkH?=
 =?us-ascii?Q?lrNU+cAScLMeCibvyrSnvm7m14eOqsBiO93HG+M8+ntm37T8FXZmpk38seYH?=
 =?us-ascii?Q?MtjwGMiF28EE3Fd+VqK4TXwfxH7T3KnFwR94ZOcOFB5FtO+Ah3TiMXKAi9x3?=
 =?us-ascii?Q?W4navrFfDDc3CogBGZ4qSRwK77/NV2B1o9iGadH9/Jhps71Wv04vn9wShwHs?=
 =?us-ascii?Q?F6oRX5rcEi+6n1E9sYUWqJjb873GYEDSFRF9RfT92w8J5fnY80IF7tZNmzmG?=
 =?us-ascii?Q?RBBomVNQyMON1nJdJeZe81GpEVjGicGbsLC3vzqmdCI+a6L4wRygR8++FL34?=
 =?us-ascii?Q?d7gAMkwsr/hyoBueHSTQ8yWD7MaHoF1WHpXrX40Xe7iYv/+VjY57KDLbqQjD?=
 =?us-ascii?Q?FtchsP+we3AoNE/TV+2h8WODONMmYS/1+vBnQfMAXheegs7FNUNup5lUGg3q?=
 =?us-ascii?Q?rl4Rffzs2iubNarP+XMK9KjnO7mY69CuDgzaU5XwVg7Gr2l3egbZFOzwyzuh?=
 =?us-ascii?Q?0pzw93OrE1z08FaRQn/1QOJK7FA1g5NZ5Gi+ckai1yn7WMDwW6f+J30tOWJp?=
 =?us-ascii?Q?fuvL35G7eVlRuHdO7iORPKiLH7K3E+Oh8vx+nid04FWihH3hZny6wdqBsvQP?=
 =?us-ascii?Q?pcnEi21YKh9jKUvWPBdmtOLgMwajIhfItd6CUQiEGdd7AcmlfyhQgglOBm68?=
 =?us-ascii?Q?Y8sc0qAJJnj4MKHmk4p+Ca7U2+cB/yh7gF/j1nPXggUKbgoes/fvTaVtLV6s?=
 =?us-ascii?Q?MVz3H9oMJw9oUkMj7dw8qlsGJUoB2YaTPPihLokwYAQq+92a5CH3wFvFSy0v?=
 =?us-ascii?Q?tGS1xEmiM55UDrjbHJQ2POJoQdZdnqO63lA8/Chc/pJvBRmkdYg54i5zSjIu?=
 =?us-ascii?Q?6yGDBWLyn6InigsuZOhPbgMSfLNoafLNSoSVPRHJVyxaZhxuGeIaHq+tggFf?=
 =?us-ascii?Q?rVX+SH/y/aKhg6ZsWrfozcUadaUwxs+8EXnBuyfiFy5geo+spXri6+pyEkRv?=
 =?us-ascii?Q?vtoZlBKmOWFKITd2LeDT4KXzt9S3xUpO2L/rAQMOGqjC/ra4lGEfPMoCyhlf?=
 =?us-ascii?Q?Q48G0HkgbpZpIFD9RJMMn/Dj23DqQEvBty1MphMod7Lda1TBUm0EMKh92suV?=
 =?us-ascii?Q?VYghmftIqJU74VeA5NIukCuZCGqVno6/AojLcxwfWc3xFlO2bX/qLYQ/HJZ/?=
 =?us-ascii?Q?5/YiOtsuSQSu8oEpKHmhNKZu1Qmjy/oWFfYu2fZXn979QcvnACQbW2WpNX+Q?=
 =?us-ascii?Q?BCHgm1jo8ZZFM+FrUQ1uyMTUyCBUtVHmp4DlndJzvSds/4XWPsDgM9BcudbH?=
 =?us-ascii?Q?k8YTDodUI1bX9Q06pSaexk1Lw0zxZ5fnyueWAY4aHfKVTTYF/GE2NDJjvd3g?=
 =?us-ascii?Q?VP2cJQ0SfI3CuDyY1SUK4QW4cgaVVzmN54z/QY+8uxUqzuHjISvvrRrcYhjh?=
 =?us-ascii?Q?ZIOloY0Rda+fnkmY4rUKCPANNtxcvbdWxRzeyqe81N4UR0magxm+VL2oHPsl?=
 =?us-ascii?Q?G0nFnR9aXB6IdfcFSJ8p1/xlmKzw8KlKnZ5MZFhvsjhNJQ0t+jtJ/UiuDwcN?=
 =?us-ascii?Q?vS7zyUA+uVYjZe0uswQFuM//2EmG4E92S+ovGQ/tJj3edXWUPGLsJEYoLE+Q?=
 =?us-ascii?Q?IYxjIuHwyX8+wwoMlsLKikWD02hC/Bw=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e456085d-ec68-4b36-f6e2-08df4fc23061
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:45:56.6090
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: atKtzZSEk1hCaheBq0eLbyFonSwtMCZ+koM7rDKxWFv0d9kN49o0Y44RHrfPTWdbu6me8REgvAyfYEtjOa52qm91zrwULFccU4iVGw/Ypxk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBP189MB510771
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 15:46:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251744

dbus-glib 0.116 (2026-09-27)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D

The =E2=80=9CThis is wrong tool! No. Not good. No. Never use this=E2=80=9D =
release.
Bug fixes:

=E2=80=A2 Remove `G_GNUC_CONST` from `_get_type()` functions.
  This can cause miscompilation with gcc-16.
  (dbus-glib!7, David North)

=E2=80=A2 Disable bash completion by default.
  This is an unmaintained bash completion for dbus-send(1),
  which is not part of GLib, and apparently doesn't work as intended.
  For a dbus-send equivalent with shell completion, please try GLib's
  gdbus(1) or systemd's busctl(1). (dbus-glib!5, Simon McVittie)

- Upstream now disables the unmaintained dbus-send bash completion by
default, so drop the bash-completion inherit and related overrides.
It can still be enabled with --enable-bash-completion in a bbappend.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
Changes since v1:
- drop the bash-completion inherit and related overrides

 .../dbus/{dbus-glib_0.114.bb =3D> dbus-glib_0.116.bb}         | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)
 rename meta/recipes-core/dbus/{dbus-glib_0.114.bb =3D> dbus-glib_0.116.bb}=
 (84%)

diff --git a/meta/recipes-core/dbus/dbus-glib_0.114.bb b/meta/recipes-core/=
dbus/dbus-glib_0.116.bb
similarity index 84%
rename from meta/recipes-core/dbus/dbus-glib_0.114.bb
rename to meta/recipes-core/dbus/dbus-glib_0.116.bb
index c6824d5688..ef30961b33 100644
--- a/meta/recipes-core/dbus/dbus-glib_0.114.bb
+++ b/meta/recipes-core/dbus/dbus-glib_0.116.bb
@@ -16,9 +16,9 @@ DEPENDS =3D "expat glib-2.0 virtual/libintl dbus-glib-nat=
ive dbus"
 DEPENDS:class-native =3D "glib-2.0-native dbus-native"
=20
 SRC_URI =3D "https://dbus.freedesktop.org/releases/dbus-glib/dbus-glib-${P=
V}.tar.gz"
-SRC_URI[sha256sum] =3D "c09c5c085b2a0e391b8ee7d783a1d63fe444e96717cc1814d6=
1b5e8fc2827a7c"
+SRC_URI[sha256sum] =3D "e3f3d4487e2883800770ed5899ed111bdc4ba7056af34a255c=
4c46ad8a2486f3"
=20
-inherit autotools pkgconfig gettext bash-completion gtk-doc
+inherit autotools pkgconfig gettext gtk-doc
=20
 EXTRA_OECONF:class-target =3D "--with-dbus-binding-tool=3D${STAGING_BINDIR=
_NATIVE}/dbus-binding-tool"
 EXTRA_OECONF:class-nativesdk =3D "--with-dbus-binding-tool=3D${STAGING_BIN=
DIR_NATIVE}/dbus-binding-tool"
@@ -26,8 +26,6 @@ EXTRA_OECONF:class-nativesdk =3D "--with-dbus-binding-too=
l=3D${STAGING_BINDIR_NATIVE
 PACKAGES +=3D "${PN}-tools"
=20
 FILES:${PN} =3D "${libdir}/lib*${SOLIBS}"
-FILES:${PN}-bash-completion +=3D "${libexecdir}/dbus-bash-completion-helpe=
r"
-LICENSE:${PN}-bash-completion =3D "GPL-2.0-or-later"
=20
 RDEPENDS:${PN}-dev +=3D "${PN}-tools"
=20
