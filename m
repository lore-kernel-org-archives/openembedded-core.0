Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.32])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.74306.1797252622454457948
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:50:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=iGroKT+0;
 spf=pass (domain: est.tech, ip: 52.101.66.32, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GtNxVta0OvHdOrCg+K1rYLWHICSyGQSPyob1CL1OyMcBJ/nOUA30SzUiBNQwQUWwWuw2XeNhdnOk8hxY5ECm/zxferniKGDYwjRI/dKeLuBlC0WOWFT80ogjJpLYhsjZhRVa6J7EW6mwMb7EU+OkG8A2DFjkYWxss29m4y+k6+vp5NptAKIeY/rWphcVvUd2SCH3qvaG433vzB5cXGgMbbc82cq5KRFVEjQVxqmcF3J0OYj5iUhraY8l5N2cTu4kPlbg5SPzqMxUY+KQlPbwbWVHBPbewPrqA+S3mmeYoIt3zNloqTeQo8bjg/4iEFKizUTQXfWJF5LuxBaj1EZGKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nfMHvoOiWoy6ac1zjLh7Rp9LDzxKI/23BRMVIE+xolM=;
 b=kjhpJsYNg7cOHINhehxVaoXwB+5HHnFmUeOBKnXmWDeFf+NMssUX542lqwT/HanFJFlFkT3ObEtTWqNyUEwx2QE20KXJ205GLJCyeqzH0b2cVVB7k5FNxGywpgh7kAKZ3k+vgKUQaksTFH1nEECp8ZgOBNyfBLplIuODOhiBN6cckPNE/RGje7+6SoWZ53v0+4h8Ym9AfPFMNKwdWM+IlKQTD1K0qUcqpzr1c2oyHQtRvtplXu3bepriUYAYHebuHHuwCLJ7wuBOM5NJP8trQc8fx6Dzv1JRSU5SMWCFfkwAbRwqeEoCm8mqSXKfRcJpxjgmgKn9F73+PY1THGPdDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nfMHvoOiWoy6ac1zjLh7Rp9LDzxKI/23BRMVIE+xolM=;
 b=iGroKT+0fiRNmD8IrSgotgDtQbAAC3FPrJUj28IEq0utlhnblnd+ICR4j1manHRgMGPP2Bpj6bW99cyD6jXga+dbVm9HYVdkDkRWmrPzsFSSEjiRvKTUOm/YvdzOJ7J9wdpVxpgstoFFLboFt+GbdfnADh9EkX0aCn77r3i79vmBQ4Cp4U2vgk2MCN6nJCQ2Ljbp7+lpzVIVzx4jfF8OMekp2Vx7EyZm/ygDx8Cgp2tMo8zp0HFeUCM3zDqUZ6yKPNmNazLjI4bZVEhhG9afmfUb3YhONoDDHng0OPnH8INLRCitg0s8O5deZZw9eOSo9tCGd3QHCfZMOhOniEujlQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by PA1P189MB3626.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:18 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:17 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH 05/29] ruby: drop 0002-Obey-LDFLAGS-for-the-link-of-libruby.patch
Date: Mon, 14 Dec 2026 13:48:55 +0100
Message-ID: <20261214124919.96271-6-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0042.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2ac::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|PA1P189MB3626:EE_
X-MS-PublicTrafficType: Email
client-request-id: 917b6a47-2f7b-4d03-8a50-99f134f987ed
request-id: 390d2357-e8f5-4648-fdeb-08df59e0b44d
X-MS-Office365-Filtering-Correlation-Id: 390d2357-e8f5-4648-fdeb-08df59e0b44d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|56012099006|18002099003|22082099003|12006099003|6133799003|10067099003|261022075727099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: gbDpAZEMn7b0iuK2///ec1h5b6AZ7sy9vUEIoxV/VG3pnZInGjI6tAXtrxtPJq/M2IYTWEkIvXKeb+rcyrRA/tX5W/+fG+Vs0GnlllvAKK+KdbGmZeDvVbAc9HCCPRbheg55/loclQcKmC7QtskJc5A2EJs1SfoQUmszrnLQrslbxbwPX0s26ZyzAPP1oqJSaDet61gWzARzGOJPfw7suQJHrn6m8Mb3WNdJ90EKdwy04nK3qY71RTmKFzZqQn2+buBp4oT97TimpBwNGc6QaGBP2PaPWPURxCsy1NLET/uxpG+bHhulxdBxXXeRAE2xhSoY9mc51lNuSM6hWbmRD1rMYTYNydzuBvvNO4eIDqXJsfgGWr0LV2EVDCupQV+5Bcc6quPIwV2l0cIpcYPyI/RmprIoGo6zCurtOqEJ1LRRAORgrkg4Rt3jol7NuErnagIQ2TpbisJtW4GEnpjjRo5tSHNJid88EpY8WCPFHazfBV52v9OaGLmmEr+/3t4BR2HhZYeFxbA5srmD0glMMA79wgrwWGQksK1vZNjVhcuTVnfGZRjC7MlAYRyUUhU1T8ytQ58yWrCjYBxWQZDLRgT81seFokR4bQre0AO2irjpGOMjAoXaZ2/AOO9WktjE
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(12006099003)(6133799003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PA83o1c9eTLNsJLp2zCUESE97fZk8xS3JgKp6UiiAutfxAqOx84/Jg3Han1R?=
 =?us-ascii?Q?mdoiritdMSt3Q7zPemKY99ImfuNS4A9FPQEWgPauioqA2xBflyFxDKWOTrPW?=
 =?us-ascii?Q?aseOPq31RRei7KlXFXDmG+voE821n/DFAFZhvOLxkNsJHnVE9b9fzN1OAvNl?=
 =?us-ascii?Q?qYTnrsDJhETxdCrXl4ZCPecGyvYD7MoQKT/XoK92vMS4IDa8MXPor22ueoFA?=
 =?us-ascii?Q?ekzSCipSZF73XMWzPD36zSux4aed3uumuWzYZqq46zg8JaWdjb+nJqt5eGqp?=
 =?us-ascii?Q?8BphrJMr3qmB/C24NLOxhRP22Cr/KejyxBZYPK6xkJBkYd41WyIseKZ4xLbM?=
 =?us-ascii?Q?7vAKMBUusBxQ47b6TYfUOiEj8mQS1cq/MEZ9ePtWGgBCjgzs8TXAtmzOMUxM?=
 =?us-ascii?Q?tWSKF+YN5af0lvLcJlLkGDXeTnQJfbggzg0rOrnTCH5VhISzETatCXRlyyOc?=
 =?us-ascii?Q?M+WAq6DC1zyl6YwFWBID9wH8eMKYiBefKeELsX1ZjersSnYO91BUgdWpqKyQ?=
 =?us-ascii?Q?knmU1Zj1O/rY1D2P3NxCsgQ0JdFgzufv9zfuRioZqNVWCVBI2Ln+Cddd++iq?=
 =?us-ascii?Q?Yd5Gh9K5/ozLETzrxZVZcmYTJbjrtJH4qHd0sbzzIi1amX7p2gt5zRJj+8D3?=
 =?us-ascii?Q?vBZuMfNHka/LQNSwfu+HgpMYymvxt8qyT+crhsnI0u/FK95hMGRR/k1WnaT+?=
 =?us-ascii?Q?EXGs+D7uG3whU22tq/OTYr9c5dHlYFJbxQLzSVcT29BgUBqFhrpKQTKBldD4?=
 =?us-ascii?Q?01+nsWlLuqp4ISuE/CiHgtHXGzT36UDnUL5Fe61hjDN+3hMdrxfm7Ywm3v1W?=
 =?us-ascii?Q?f+KAfDq6brmgNGUZeOfOak4NnwRoxypzRVahmQhIiY5jfXCcNGqbNG4KaFzX?=
 =?us-ascii?Q?Tojq81a+O4DEe+a+Y0ajF/hJbjB50ICCaBBXMJqLJSlkpxF3906jFhOpMteN?=
 =?us-ascii?Q?touYFoh2nShurJ/snLz2SbpuZGIfw1VYj0gMMqqM1B3ceVh/4DtQhriY7div?=
 =?us-ascii?Q?RFCupz53zFs97N7s59b4DMDzJPvJEyGbjxM8Uj6mhuNVOkuqZQEVbWqblYL6?=
 =?us-ascii?Q?8b9rZ1lwJSQ7e4XJqm5iP4bJ7EX17jZJSmDyCe+HsgLQ7ofb1++YwbsPhtvM?=
 =?us-ascii?Q?BR+8cbnU8dlKO0OubFKA7LDwlbh14iqVGWpDiK/RhW5d4wHPt7hCydj3AYFV?=
 =?us-ascii?Q?/uzI4w3duTv+g8Ret/J2youL0IMLzkUp1nOBTAqux//ZOuZDtuTOSD+HuJpR?=
 =?us-ascii?Q?lmg4ZHJfAbvFI0s2kyP0inwmVzV8MYunVotV4TSH1waKPAt8ckzTzClfaEAi?=
 =?us-ascii?Q?jXlHpgxbk8TI8Ea6du//gtZWYWuFzFXofJxKdlo/ZdxkXLcOYNzOCgVI1LDs?=
 =?us-ascii?Q?V5z2UbXHmfLDCD48WqPN6JamrXkhbIfFcTyHpdCayTGBH8Fvyw4nuqpB7rHo?=
 =?us-ascii?Q?j7cbyiSxoVh9So/aZuGI3KIB1bOyof4sfyPG+uslMQe0Wn7uyB6P8FhlQ0IY?=
 =?us-ascii?Q?22yba8jw+DOcjKg5tfAOjXmfcfowFDgW8BfQcAdx07ToWxolB015K258XwEd?=
 =?us-ascii?Q?mID2njVZoqL7sFkVt69YZPVSpZG5lKo13wZrTRdIkNIKyfiP5M3AGtuesEjo?=
 =?us-ascii?Q?Zh1qaoAR5fraaCPFLicEzNJVC3/dn4xaxt4PLtA171rh/QSL2m/MEiG0lPws?=
 =?us-ascii?Q?lFrbm+6oZEzFSe4uNnQj6njJElPW1btlprLgQArwono4p2GHqMisDP0a89Qr?=
 =?us-ascii?Q?e8bw+h76xA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 390d2357-e8f5-4648-fdeb-08df59e0b44d
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:34.4211
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1P6BB8ds9P2j7LZ0HGWmZ51SEqRZj3KRb4K/AR8FVBDv0AZ+rjOd80M+OVJOvcd5rgz0LZdsSUPWleI14fe5mRdeT5iEVpdYkc1g8v7wUSI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1P189MB3626
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:50:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252770
Content-Type: text/plain; charset="utf-8"

ruby 2.4.0, configure defaults DLDFLAGS to LDFLAGS [1], so
libruby is already linked with LDFLAGS.

[1] https://github.com/ruby/ruby/commit/5caaef7ad9b384969a037284272645939ec=
3c9c6

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...Obey-LDFLAGS-for-the-link-of-libruby.patch | 24 -------------------
 meta/recipes-devtools/ruby/ruby_4.0.10.bb     |  1 -
 2 files changed, 25 deletions(-)
 delete mode 100644 meta/recipes-devtools/ruby/ruby/0002-Obey-LDFLAGS-for-t=
he-link-of-libruby.patch

diff --git a/meta/recipes-devtools/ruby/ruby/0002-Obey-LDFLAGS-for-the-link=
-of-libruby.patch b/meta/recipes-devtools/ruby/ruby/0002-Obey-LDFLAGS-for-t=
he-link-of-libruby.patch
deleted file mode 100644
index d76a31cdec4..00000000000
--- a/meta/recipes-devtools/ruby/ruby/0002-Obey-LDFLAGS-for-the-link-of-lib=
ruby.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 1093a46b7a4b9e7981921ead5818bccd03e05830 Mon Sep 17 00:00:00 2001
-From: Christopher Larson <chris_larson@mentor.com>
-Date: Thu, 5 May 2016 10:59:07 -0700
-Subject: [PATCH] Obey LDFLAGS for the link of libruby
-
-Signed-off-by: Christopher Larson <chris_larson@mentor.com>
-Upstream-Status: Pending
----
- template/Makefile.in | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/template/Makefile.in b/template/Makefile.in
-index 443c394..5f706db 100644
---- a/template/Makefile.in
-+++ b/template/Makefile.in
-@@ -129,7 +129,7 @@ ENABLE_SHARED =3D @ENABLE_SHARED@
- LDSHARED =3D @LIBRUBY_LDSHARED@
- DLDSHARED =3D @DLDSHARED@
- XDLDFLAGS =3D @DLDFLAGS@
--DLDFLAGS =3D @LIBRUBY_DLDFLAGS@ $(XLDFLAGS) $(ARCH_FLAG)
-+DLDFLAGS =3D @LIBRUBY_DLDFLAGS@ @LDFLAGS@ $(XLDFLAGS) $(ARCH_FLAG)
- SOLIBS =3D @SOLIBS@
- ENABLE_DEBUG_ENV =3D @ENABLE_DEBUG_ENV@
- MAINLIBS =3D @MAINLIBS@
diff --git a/meta/recipes-devtools/ruby/ruby_4.0.10.bb b/meta/recipes-devto=
ols/ruby/ruby_4.0.10.bb
index 3151cbbccf9..02e5c0ef568 100644
--- a/meta/recipes-devtools/ruby/ruby_4.0.10.bb
+++ b/meta/recipes-devtools/ruby/ruby_4.0.10.bb
@@ -20,7 +20,6 @@ DEPENDS:append:class-nativesdk =3D " ruby-native"
 SHRT_VER =3D "${@oe.utils.trim_version("${PV}", 2)}"
 SRC_URI =3D "http://cache.ruby-lang.org/pub/ruby/${SHRT_VER}/ruby-${PV}.ta=
r.gz \
            file://0001-extmk-fix-cross-compilation-of-external-gems.patch =
\
-           file://0002-Obey-LDFLAGS-for-the-link-of-libruby.patch \
            file://run-ptest \
            file://0003-rdoc-build-reproducible-documentation.patch \
            file://0004-lib-mkmf.rb-sort-list-of-object-files-in-generated-=
M.patch \
