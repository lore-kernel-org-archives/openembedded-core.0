Received: from OSPPR02CU001.outbound.protection.outlook.com (OSPPR02CU001.outbound.protection.outlook.com [40.107.159.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31284.1796042326528370855
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 04:38:49 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=C4j4SC/J;
 spf=pass (domain: est.tech, ip: 40.107.159.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l9S/2QDVioDOoOw5CPXAMSJ3/hziIoQjBy9nG1OqmxxcA5h6urOeZTUvJWTttDUQyfh8wY2j54YZEj64nrBCGz2AmYg7yPkFrxn7n7Vzh9covHP8LT3Nt8jkd3R7ZuTaUoJ4aIoxfj7wU4ba7Pch8G/kw7Mf9IA0c148w+u5UiLlArHyJLzT//KdLU5H6CwVJQhpEurvEFq512WEFd/FsAyRC4Z35BgSgLUEB7R3IN0J3Xfa9IGiyTPDxtcXyQWxhSreXLN72hCWR3rGRTAwKm3IhJ4JfcZSrGRq8sBnE5aRlKrxYyg2keaHNi0XhuCyJbuEoyY56rDO4BmYAkJ4BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9M/LwArRXq1Y/Anvg7fcV1FOVUwtZfznK936D/421gM=;
 b=VS83wwMN1mP6+3dmttjYL74rZwGtXgdc2P0g5uiEoY6eYTTnDoY+ysN3cVVH8J+v4X6tV/35tKTQVzcGWDJUqjjZBgWQDi29MBbjdwAz2F90Bno7RvWkb9v51W708E1TemFsC9WY4wnpibqni4NW6MsMHg/cEmA0KbLGzAHJly0kh3dCXfkawrDQTlgizZ4mjwnpbLsV5niYNSbWyHy6z8qnkkXk1BBFGwp/dBUcAUos6R02OIkZ2rUkwB7QSuwicxX1TtuOBieSo2Fi2d0Ao4et8sgIPu9I/7eClIjeF11wB+2Im/mz/41qUiMALVoRyvQngpN9zV5w504zzGkfEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9M/LwArRXq1Y/Anvg7fcV1FOVUwtZfznK936D/421gM=;
 b=C4j4SC/JyEBYWMCwg4+foMs2GdaXx27o9ED6q8WKguFmfQQx9RzqkH9/zDmKSoTWAO7uHi4QyeN9T7K7cac0pm68cuAcBreeZ54ntithCeFek9gnzCUQdzmORXXI3BvJRgfYkZW/HDsh4k9Cxamw0oVd6mB3K7trsTEIAvl/kOATFolhyFx5m/E1HAvZBuC+acQ6e7rmNZ5gh5bwJBlDUUnMcsaOxKvFT9ujObNdKn5U/PXGklofon9eyWxI/oBPKmSh9qyIY+YUthVW5U9FU/1dTQlw7yoHwZjVBX0hPWnM6rOuyE761WXeEGVFfw8r1y4lc1HAM9nSB8iz3DtwJw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB8P189MB0809.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:122::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:38:46 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:38:46 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/5] dbus-glib: upgrade 0.114 -> 0.116
Date: Mon, 30 Nov 2026 13:38:36 +0100
Message-ID: <20261130123838.40497-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
References: <20261130123838.40497-1-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0357.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4::32) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB8P189MB0809:EE_
X-MS-Office365-Filtering-Correlation-Id: 0aa56447-9d87-4b31-13a8-08df4edee068
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|12006099003|261009223027099003|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: DOAUl//ElHTnrMaBrZDGN4bsUU/0iN26VBXsaT3QX1No1UfU66JMKFUAisBVD0W4Phu7HJUDIsyo5I5qkqyASy9mbGO3L9CnH131mrESlo7+4ffO9AjM+TXXJNGkplrnQeE5BWD0aDrXyaH70fkgm2OjWXLevU1noiOxu4S1NOAgxBysdp1uMIX7OBWXVHaepyG0LgSTwApxVzG/R/oXz1Cd0DI+XAGWkqFE8x+XfKXvbbTGK0xhHU3H8MXJ4SgH+5WR+apAz02iGLMrtQ1DlEr8jcjts2ViYxx/n+00tvZAnOWwC9frebNNbnsXxRs1ANJP5I6W3PxfHHz7eA7cogm+syH5vjUytimMHjGL43LG0tAh7SQToufHMGHvjRJ+emuSdKK840KBTl+SU8pugdXV3AixsmsnckqC7OzFaBczK7noVVrET5N4gEV28NOXFqFcZu6G5AUZEhsU6Cz3w0noFRYS5v56Sa87caM9IK6QPrU8rLd6rtHbPMqc6BL6MdRe9Yy8JUM6zahhutWcfzyCpd4duKfBrFDN/YpPWoG+w7YiPJg5YiXTJglK+swSnZ3URn8Ij+zQIO8dZ5ocTk5DX5VLk6xt5fQ1SQL7IPJFhwS+y5CMwUxaM7n6jyH1
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(12006099003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gzPPWS+lyq0LvkEI2mSmcMJwBrYMILChahvDRWOMRCWWyDpTxuZeg+R4HAo4?=
 =?us-ascii?Q?VQfAcQSlbGOixd96El/iAI40Vh1a58GIXkB2EunjFGRXguk98xjJ4Z5A1e8x?=
 =?us-ascii?Q?8rdSLgaHa9XA6ItNEpPs+QdEFuoY8Ehgqrucgk2qLag+nyDjHFeaW2SC9vNk?=
 =?us-ascii?Q?130l/RnSN/TwhrN9Oms9bNnQV2NRtgJ77nQA6CjMHFcHosoevO907l52s+j8?=
 =?us-ascii?Q?24oe5K5AaSCHqIQew1nCo9/vMvvDLxuM9zf1oTJYNe+wbNNnxDaYVOYdXPdg?=
 =?us-ascii?Q?v9rglLaCDZ1V8r8gfkYPDpFHtws8kRUFNop+GE1uzr7Fmai+FZ3WJ8jUGl2Y?=
 =?us-ascii?Q?YQ660E5VgYCUXjd2z898E078huKeTBGppfZSXgmopne3FaO6i36kmyfGN1xW?=
 =?us-ascii?Q?a+8B385EPSGLwLNN4TJjuplqbyGijUXxiaHflHpJn4ys9xBlq3cLgvXFaN4p?=
 =?us-ascii?Q?k6EBdZqcnGxdY7tO0ksHxrwQYeeCd0Y3QqFVToUe1lY8r+okqwCque+Aop3U?=
 =?us-ascii?Q?W0K0pIA3igYEktvCeLIee/HyjNSfUEl5uv/zxEMI2wPiErf7VwwMcziY2JKH?=
 =?us-ascii?Q?QSzB3dXU4Oi/qrtVgV/mJLf199S1AD8OfvPzjyaFcnM1t7wMKod9fiJYIsZa?=
 =?us-ascii?Q?mgOzwHt4CeGgnTE21LJVtgsdsCg04OyNAVj/fjBLMU9542JnmKW968x+0aJ7?=
 =?us-ascii?Q?RxEfYAmMv5rM0q4ZQmQb869NVkrakWbXLjxkI0nZUXEFsz8iHinoKsVpkUKo?=
 =?us-ascii?Q?GP3qu7zsfigd2YExDcvL7mA26vVHpOug6rWX76B+iR6Yz2yN//6Y7bqia9xt?=
 =?us-ascii?Q?nd2Dm4uFjvRJrTk9o2cKPktGnXncDgKl6z+S/3fpALLSYmfmO7xP0XuOSoLF?=
 =?us-ascii?Q?Y0uc4L2Plucy47PQ+JqXJwZ9E9oOr/D2ocZBzXLask1gGOq5vc34gL9Ib5CS?=
 =?us-ascii?Q?7M2rB4ej/o9PiF0ZO4ttu2YJd20ptk5E6iyVqxOpQCuIZJJsL9aXVTnji3z5?=
 =?us-ascii?Q?DtVAuWCfZ/h3KKfZ+GQz4CehRJAlAKjqHh+0CwALeUW+0ajc9EfW1r8L5Cly?=
 =?us-ascii?Q?7X+cFfvF6C2pfgb7XaCXskZumNeP9mHA3yH6ht4a+ygK0B7eL8qxQkhXXD+y?=
 =?us-ascii?Q?wcLV/RceYBwuwEC8jMycha7eZW/PDNMiuiHgQDKeAQ8RVbaZp3zzc61FHF3n?=
 =?us-ascii?Q?P+7TDwQOo0f730EgWp/vSsGKfMtHBu8QbZ7KhgOCh7o2CWkC2/GOPKWeuR6/?=
 =?us-ascii?Q?A+oharQm8mQj0bt5LjDWF/EiuLCjtgzm9VELr7rr6vbgFg97gAP5gFG3yIJj?=
 =?us-ascii?Q?6Icz/aLwQYwWkJ+WPMoNTaNiQZYczIwu2P8ASSkAoX5RYILHy06QOTc66lBu?=
 =?us-ascii?Q?8hrjea6KsZuZj1+Q8GFpqZIDA83kGTc0kv7R4WtG6BXrVmBRVi+Wq5SunTOz?=
 =?us-ascii?Q?kmOE6kfZxANHQ/1hK6K2C48uSokpMJtM414CkAQs299LOjixIBrGRzSW/gh6?=
 =?us-ascii?Q?i2yrPVKcnzg6/8Q7MnPAvnuo61q8btRrLEyFix5yLuVBqe7zXdYFPvvhQkVn?=
 =?us-ascii?Q?bywWInjFqZshGJRLULCOCEj+SEoOGYPHMet88v20PW5huMvtSqB1aW6lfRkR?=
 =?us-ascii?Q?vGlk/2uSCvtyI/NJB+J+DS9WL5q6fZD0153KSecMj3rHOkYbReMIAaJnQ7Xj?=
 =?us-ascii?Q?IjL8cA+6G3DJLEXEc3kqYEfr1m8RjuxFpUY2aMKzsEeR+OLnpKEzQExbHGtC?=
 =?us-ascii?Q?tSHW7QaDaA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0aa56447-9d87-4b31-13a8-08df4edee068
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:38:46.5460
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PjXjirlFFyAhjh5ssYPoJOSF+8dI2E4P21h55QrmyJspaWsi/XMui57vej3d+66pULNdrLIdSuIjpOqD8l9nvZum8QsDDAUL2uSs2HD5+cM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P189MB0809
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 12:38:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251593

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

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../dbus/{dbus-glib_0.114.bb =3D> dbus-glib_0.116.bb}             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-core/dbus/{dbus-glib_0.114.bb =3D> dbus-glib_0.116.bb}=
 (95%)

diff --git a/meta/recipes-core/dbus/dbus-glib_0.114.bb b/meta/recipes-core/=
dbus/dbus-glib_0.116.bb
similarity index 95%
rename from meta/recipes-core/dbus/dbus-glib_0.114.bb
rename to meta/recipes-core/dbus/dbus-glib_0.116.bb
index c6824d5688..6244815d30 100644
--- a/meta/recipes-core/dbus/dbus-glib_0.114.bb
+++ b/meta/recipes-core/dbus/dbus-glib_0.116.bb
@@ -16,7 +16,7 @@ DEPENDS =3D "expat glib-2.0 virtual/libintl dbus-glib-nat=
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
 inherit autotools pkgconfig gettext bash-completion gtk-doc
=20
