Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6612.1796809675822781526
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:47:56 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=S0MzZ12c;
 spf=pass (domain: est.tech, ip: 52.101.70.54, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iRx3/eDPSiITKUM/h1fL7thaBX6aQ+0I2y3kg6RO/yct3cxYcloSOmZTJkVbG19G9OEzTMNzRARq07ApwCkdkqRC132sedSsBneoxHUgfkq4PT2/BWd0vjWUHSyH8MZ2Cy8Kk+O1/7RSUp5NMVbCvbzhuyesSgU+uvkEqxOk/srjSZfo+I0TgnUwptQRVO/Tbc+ORMMp1vop5DeJ6Uj6VbmjFRGDIlyIO73i3KmIfzr2B1uF84Hh58PRiqUgP9YhzTe8tNjyLHuMo0GoPb4VWTk7UIOttS2JERkKEs+De1i72OWC7HUnEKpvxdu2V+JxbE+1+7eEi0kxt/laUGXKGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bLdhR1pkAD75Q3V7jdFHTl4KqhBE7CKucCXne10TcM8=;
 b=nH5n5SkzojUJVUdqxIt2XO6sqGmTQE3fWs+zuMwd6FigHZlj3NWp4bEJ1tqaMs3DIg1GUUpVEBJnfxW/nD+UtjY32DEWkwIIvd8HOYjGzpIg9XHnlZPlnExJzbSlmh2m3lVaCOMY+H68QRT5uH/uu1X0d/nU40RWqSIdXi6JvWYYz7tkYddIcVBMkI5Fxbgrtlpont8W4/ihNsoZp/dGiee/159upyGqtGieT8Unb9sjK8di8uwSew9d2JobkQM2chQ18JlBNyIKooKbXQwNYxWAltf+1ZFI0xVNxV4oNII7xK1dENqNwzDbz7rlqEJQdzLqHWoWbgInOxVsJNf3zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bLdhR1pkAD75Q3V7jdFHTl4KqhBE7CKucCXne10TcM8=;
 b=S0MzZ12cu1ROfLOpix7j7GplQvobfE9bbWZrPUaZXz88NDdb/D4nOqIeyTGS6oadNNI8tDQuR7mZrOwR+vGdG2Dn35aR5kSEPLM25CZjZl1qauFJTWETgqc5idPcfD7xuRHPUPPaXJHTeKxV9vNzD5xMg+WV1OMTqaK/x7/srL1e8r7/P/aIVdbAcOnvcKjDsQ6c1NIHcFGchRgA3nx/E3ONycBptwreaZi6UUDUZJW4WIPVEii8eUB+WEhxmoqJfC7WQ7qrqL+3r13Nuwt7ryflvtzXwAhqc/fBOB3Rf1tWyqHgCK1uh0QBQ5ge02Khcsn7Vr+P6fYoBg95Jnq03Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU4P189MB3500.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 09:47:48 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:47:48 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 4/5] libsoup: use ptest-skip-executable for the skipped ptests
Date: Wed,  9 Dec 2026 10:47:39 +0100
Message-ID: <20261209094740.36789-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
References: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0017.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46b::8) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU4P189MB3500:EE_
X-MS-PublicTrafficType: Email
client-request-id: 53f785b4-6722-4791-9724-ca35d1c1330a
request-id: 11db5931-0b33-4b10-ed2b-08df55d97b9f
X-MS-Office365-Filtering-Correlation-Id: 11db5931-0b33-4b10-ed2b-08df55d97b9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|11063799006|261009223027099003|3023799007|13003099007|18002099003|22082099003|10067099003|261026121527099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 3AM4T9BZwNmDlLdJumPrh0aigChmZ23/sATmZf1pAiaXPig6APY8ykl8Wqqg//gILX/SL0Z7OBtAmz5sOjkpKgOKIM8PCnOfv8/rXKVOZDpoVgtrzp/b98IG5LLJPGY6JQYoyo34gkZktL1zz0WLoOwHYiwH5GTkXP+mWDdiQV3gxNtbDZ79Zfc+TMBqyWzncd+pgDYO5IqqBHP6Lm3K1DaSmGPiW9Djpj1WidnSU1bXJcEc6HehpAz7KN/U3NN7sT69pFQbWHOjj/n3BRpRQ+jrifFJQRjwVKtTYVHXpTN9uib3NYeiwvBzn3/vB4W0mIbdG4Fg0+LJEw9Cm6Ba5hEADA1bVuzUncjF6We2LrgA/ypcgiysBKsjDG5YKxZVTQ5kHAX/VaH6j/w95i8+ahJNjEJjN2bNsoSNjU1BGgjytNvm8iSqy4g81a4oZZabCJNp2D+OAcpyEUIDTjMwEsPlDKK6JncWDe+4Vy0EHhb4V173dmhRqzfpPHskfmokOxFTqG2W3ofKVc211YE5Q5BPcrcvSMR5dSI4jktYZCawL+Y3zZ7WzJbM8oknDAC6TJwVkLX8FJcJR+N1niWg9FJ1Ptu4WgdgU5TldYi9BjM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?I6fVtmob6Amrnh/r+b2mMcY7ia7MVDQyu/ymCpoBAXwJ0TUuqqcUawoXH+7z?=
 =?us-ascii?Q?rmrnteMkJV4IElmpeOQK6yIBoUqjmLNx061gC7/p23alocV9blqomrHmuhAk?=
 =?us-ascii?Q?jEuNBH7QdFwPLCobIFaWNSIPi5uYMcnCCkXP2j/u+4TgfwCCl+Ld6Ue2MSXY?=
 =?us-ascii?Q?LaFXXXjJuiY4tehVBFJQMKps6LIMIUWo/g1q7vG6Cj90QO38O4LTEqITG3xF?=
 =?us-ascii?Q?0VwBtQEtx4qytBjsNtigkuPMA/zNOXX68B4Fj6/iSR3nd5SSAScejW9aIIDH?=
 =?us-ascii?Q?t3M0oNsR5/zR7z8V8W8+3+QDn4yb1FEGYfZegpdRvmSDg2QITlkuUE4afgKU?=
 =?us-ascii?Q?I6CfKzdjxG2Go0u19rAyUGwKGKlDmkudHYyZeQHlTTxcB3G7cSJwcd6p8vpQ?=
 =?us-ascii?Q?75ZsvSjkYWGdg0AS0rK4A/eM1IQlESQHhi3+oLQ7SHdRqOzYE/8EZnlyG7fj?=
 =?us-ascii?Q?rg6VBGpU3y1RFMrfGMa491eetkbPLKyEX6H1dpacjgEDokteCDr1avCk3lK3?=
 =?us-ascii?Q?0a/hns1Wl2rBigOPyWg6tX/UjXtMSJUliswKLLbZdOMnmiLDJti/vz4TmiXN?=
 =?us-ascii?Q?qKvutB3r/nm6Spiq15Plybj/J0cunbd5wMEldgzgDKH4c0qzzB0NePWKTxNl?=
 =?us-ascii?Q?AMdh5b5Svd7/gjLs+k/eKb7ND2yPdPKSOyp4GjA51RxRNYc648gsogrRPSt7?=
 =?us-ascii?Q?tFRbsAmaBvOZZLFTHljd2Jxe5iYHjoPpdWZf+Ur2C0nN4os3hrEPRqjpAuuk?=
 =?us-ascii?Q?A1D0IN4bzfW5jyUqbHjPnu52FgZvBQ9MWMcHCtMZMDHytTwCqSOd154M9LKK?=
 =?us-ascii?Q?FUshG/nNG9OibcWqZ69fRFJlRcldP7FA+25yTPcKXIWbTEJohJRjyXbxpKit?=
 =?us-ascii?Q?vEYZUAmH5FE8Bd7t3GlY/bOJgrMmnVZ/3XRJ2Ka0eBwks7Uw9EalrgqqlYNI?=
 =?us-ascii?Q?BAA3lKUAV754JLvqVcF4H7qlMtfweOLdNcQylZY0VLBqVdfgHETI4D+kmmzw?=
 =?us-ascii?Q?VYwDTDQsygwQNl+0IuIoMF9usq4qxs80C2E5wx6zTNAS+28C0MYkIe95tydb?=
 =?us-ascii?Q?t50JdKx600e6sh2wk2zUMyWALKKwdgELoZbgzbl8B6juLv2I4aRH4HC+zeYD?=
 =?us-ascii?Q?sjoELyY0DrrVGa14Q2+xUi/ZlGR22B2RKVvHGLDv9/7xd9r02tLEc86G9ZPk?=
 =?us-ascii?Q?IwY7ASXba3mjwP1l0a2M28IgsHKH7yLUR+Io4dIlbZ8eHrRco84lAThf+eq8?=
 =?us-ascii?Q?81mfatPyaP6Uz5NkS6q2oo/IHTjhz3ay8659XZdxUQ4jhXdR2iJh4UuHBVa1?=
 =?us-ascii?Q?vPS0pGuU5pMH7ETH3mTEHj2/5R8nEbfc11rmWhO9P7h9puJlTBzKD55mDfki?=
 =?us-ascii?Q?NvpaJJByDAyWANYeruvf1ZbJ/3RjGN92e6W741STThZXBMSdz8HP/hpALfX5?=
 =?us-ascii?Q?NIEooDT1lCxBr3+ECZHPS4gfNycL0hn3lkHFlAVqEJttHjrAT8vV+bT7NjC9?=
 =?us-ascii?Q?0x0YUBSHeurO5wCIO7rk2sTIcCm2WRkoPoq3zuSwRWRCM0vvS0SRRDxjTy3k?=
 =?us-ascii?Q?H3zo0O6MBmfQ94S5E0mh1W8IpMoE7L4AMt4hBfGrb7Rg/1sXDp1748oYbgEb?=
 =?us-ascii?Q?1t3IpESWfU/MqWND5lDW5v28GkKEtGpOgsxG+Fd7CDwuSW8mUgj1CX/t7lOX?=
 =?us-ascii?Q?K7E2kifKA99bJ3iA0Tz41SQDRn/1yyYYZz8a1NK4jYdd5QkBEmiu7ClCP7sI?=
 =?us-ascii?Q?YryQziWf5Q=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 11db5931-0b33-4b10-ed2b-08df55d97b9f
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:47:48.2722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VpZEHzcYgZcEHGb9Ja/PjBsya7l+iGewHKYj1xLH1IdNIBAaE/ucXJNuNxSkgg+fWyqQWArsTbX/I36jV0G/3pgLscToMGPyjNm4/tNJDJ0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4P189MB3500
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:48:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252359
Content-Type: text/plain; charset="utf-8"

ptest-summary (qemux86-64):
  PASSED: 34, SKIPPED: 3, FAILED: 0
  SKIPPED: libsoup-3.0/header-parsing-test.test
  SKIPPED: libsoup-3.0/http2-body-stream-test.test
  SKIPPED: libsoup-3.0/logger-test.test
  logger-test: skipped by PTEST_SKIP_EXECUTABLE: Killed by the OOM killer o=
n memory-constrained ptest machines
  PASSED: libsoup-3.0/http2-test.test (skipped on riscv64 only)
  PASSED: libsoup-3.0/multithread-test.test (skipped on aarch64 only)

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/libsoup/libsoup_3.8.1.bb | 36 ++++++++-----------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/meta/recipes-support/libsoup/libsoup_3.8.1.bb b/meta/recipes-s=
upport/libsoup/libsoup_3.8.1.bb
index 073a76bd7c..317b67c501 100644
--- a/meta/recipes-support/libsoup/libsoup_3.8.1.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
@@ -9,7 +9,7 @@ LIC_FILES_CHKSUM =3D "file://COPYING;md5=3D5f30f0716dfdd0d9=
1eb439ebec522ec2"
=20
 DEPENDS =3D "glib-2.0 glib-2.0-native libxml2 sqlite3 libpsl nghttp2"
=20
-inherit gettext gnomebase upstream-version-is-even gobject-introspection g=
i-docgen vala ptest-gnome
+inherit gettext gnomebase upstream-version-is-even gobject-introspection g=
i-docgen vala ptest-gnome ptest-skip-executable
=20
 SRC_URI[archive.sha256sum] =3D "5013dcef9136f6f861e6529fca578af50c1f52a392=
19027fb5aff652d1371a04"
=20
@@ -47,28 +47,22 @@ GIDOCGEN_MESON_OPTION =3D 'docs'
 GIDOCGEN_MESON_ENABLE_FLAG =3D 'enabled'
 GIDOCGEN_MESON_DISABLE_FLAG =3D 'disabled'
=20
-# These tests abort under ptest and leave the binaries in place:
-# - header-parsing-test: the /header-parsing/param-list subtest aborts as
-#   soup_header_parse_semi_param_list() returns one parameter instead of
-#   three for a header with invalid-UTF-8 extended (*=3D) parameters:
-#   https://gitlab.gnome.org/GNOME/libsoup/-/work_items/560
-# - logger-test (long-invalid-body-length) and http2-body-stream-test
-#   (large_data) exercise multi-GiB allocations and are killed by the OOM
-#   killer on the memory-constrained ptest machines.
-PTEST_SKIP_TESTS =3D "header-parsing-test logger-test http2-body-stream-te=
st"
+PTEST_SKIP_EXECUTABLE_BASEDIR =3D "${libexecdir}/installed-tests/libsoup-3=
.0"
+
+# The /header-parsing/param-list subtest aborts as
+# soup_header_parse_semi_param_list() returns one parameter instead of thr=
ee
+# for a header with invalid-UTF-8 extended (*=3D) parameters:
+# https://gitlab.gnome.org/GNOME/libsoup/-/work_items/560
+PTEST_SKIP_EXECUTABLE[header-parsing-test] =3D "Aborts on invalid-UTF-8 ex=
tended parameters"
+# long-invalid-body-length and large_data exercise multi-GiB allocations
+PTEST_SKIP_EXECUTABLE[logger-test] =3D "Killed by the OOM killer on memory=
-constrained ptest machines"
+PTEST_SKIP_EXECUTABLE[http2-body-stream-test] =3D "Killed by the OOM kille=
r on memory-constrained ptest machines"
=20
 # These tests intermittently abort (SIGABRT) during teardown under the slo=
wer
-# emulated targets, so skip them there:
-# - http2-test on qemuriscv64.
-# - multithread-test on qemuarm64 (glibc and musl).
-PTEST_SKIP_TESTS:append:riscv64 =3D " http2-test"
-PTEST_SKIP_TESTS:append:aarch64 =3D " multithread-test"
-
-do_install_ptest:append() {
-    for t in ${PTEST_SKIP_TESTS}; do
-        rm -f ${D}${datadir}/installed-tests/libsoup-3.0/$t.test
-    done
-}
+# emulated targets (http2-test on qemuriscv64, multithread-test on qemuarm=
64
+# with glibc and musl)
+PTEST_SKIP_EXECUTABLE[http2-test] =3D "${@ptest_skip_executable_if('riscv6=
4', 'Aborts intermittently during teardown on riscv64', d)}"
+PTEST_SKIP_EXECUTABLE[multithread-test] =3D "${@ptest_skip_executable_if('=
aarch64', 'Aborts intermittently during teardown on aarch64', d)}"
=20
 # When built without gnome support, libsoup will contain only one shared l=
ib
 # and will therefore become subject to renaming by debian.bbclass. Prevent
