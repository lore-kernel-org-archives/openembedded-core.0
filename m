Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7513.1797588044107080887
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 02:00:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=PPVX8KIG;
 spf=pass (domain: est.tech, ip: 52.101.69.50, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LHWAEMuNhT9hVUhl9rhBz2PbqkLgLUaWvbczBtOLsiDSOXWBfPTuBLbHAWkSXWA4BUlW3b8cpxhmpnK1QfTN7/Aja78+kLgkJqNykiDPzFDSX05bW8zrXs5CCTfRjCI5seTxVftciUx5pUHymWf9o2r3CJ8d5pGh/cxeCxgfpEowV13ody+99uA+aGdL2jY/LTovo3C95GqRE0vQAovc+L0TvhvZubWJbe0OI1SIfJVhlBVWTUIYWkzs+EB4k0rTJeeVcvG2uJ0OUi8roUp5dIYxVVi/Qog6kKyYC9qX9R/9LOCHcSf1bE42XowRYDYOIu7Och96vnPJM2gptt3IRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/av9uE0s8C6PXnu7UkbQNS6KrkuIVjNi13yT+0smM9g=;
 b=RJYETzVJyHYIfQTCzGyoZ6Rf1cHZFZKV7bawyFMOIwF41I2iIAH97bxY1tly03Cle+GlwUDi/+Fb2ZzAmGTSr9rl/RvV2qxp1l54vph1d94LXV9wnfn3THR0K4TCoW57JJHQk2REjhtNcrVmsyE9w0N/FmREyjSndFvI4OGifFRybZHV81AVMBZl8892SGRoQDbOyfl7Zg3b0wUWjGa6wUetfwN2NZBS5erSy5XqHlPFZgmV5gjXivjuYSRwgDUqU98H+FwFmZiY7CDT6MjJPK+o9ZYsNoJtDf3vz6iz8vw0qkizkbazKLwSaX3MpjfVKuRAB2lIONgcZ0m5+ITO7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/av9uE0s8C6PXnu7UkbQNS6KrkuIVjNi13yT+0smM9g=;
 b=PPVX8KIGAqxCOukozCFa4wQE/0zu/5t6k3s3gQsh12uoCdERcjHohFHWZMEjGoG5q+Vcjridu1Gg5oBdvmUx9WLtaZiDWE/BAsBW5QXn69UuCZypEmbzaJnNExqfQRgkS6jfBkAnBueFlFgExc/jojQuxlQNYgowuPGfZVlDfeJ94nzUV5XNuK2DIsGA3ZUkyqy9eoK2mIE0ZGuk4/6FIHaGwXGFbITyaF6GvEJFs7W22JGiiK57yml9VdIt5oD/XG6h0UTfhzPeKV5tUeBP5CYVldnhzq+AuvlLMqy+MzL43EAeoGxE1jJ8XYosU3P4rZ2oL8lMZButind08V051Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS2P189MB2469.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 10:00:36 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 10:00:35 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] gnutls: use ptest-skip-executable for the skipped ptests
Date: Fri, 18 Dec 2026 11:00:34 +0100
Message-ID: <20261218100034.52458-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LN2PEPF000202B5.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5b1) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS2P189MB2469:EE_
X-MS-PublicTrafficType: Email
client-request-id: da050810-bc65-488a-afbd-8cbe1813c07d
request-id: 033abe62-28d4-4f21-3a2e-08df5cedc2e4
X-MS-Office365-Filtering-Correlation-Id: 033abe62-28d4-4f21-3a2e-08df5cedc2e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|261009223327099003|261021123027099003|261021121427099003|261009220027099003|261009223027099003|261009221227099003|261009221727099003|261102130727099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261022115727099003|29003799003|6133799003|12006099003|25016099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: hhsN8HIttcM2/vu8Py7U7+midhVdokgdM08rPylHfcw1CC4ihESifalSIk1PtyGfmCQew2DBpNV9uoN4To6zZMm9Z7GACvLdzTw8kYm2XBuvcKE+lHug1Ji8VtYyBQhELafOq7W8dAWw/gZtxslil5+x7brXvolVSOvGfW153GaTLXpgC5q+bXX7L1tBYHw4mJN0zpowxdjQTMJJ37A0zL8tHB5Elv9jz7sN0oZhO+RPTsfXPM/GPvYyBebUK/YmSrT/U/nLwmPViur5hp+8unKZaksce1UA6WjxJY1skYigF2QTkTwlJo/nWuT66cJJZh6+wWgdsuT9R+L8Lyi8TtFHzrGpVp+4CONHOmmPHReJmAx91733dnGYUX3sJuyxO8hNh+QossCgecpAbYuKjsJbmmSakVCNIBZtQM4XYSOiiFGnW6FeVGIWTi3WXWSyGNNNV8dit9T1sgGcmgxPclItKrXF0OTLxgkMuZjsjwiQK2hekWNTxJIxOvnKDJAm4HJbLeBFQAE2paJI9St2qfyhZ1JEJijcG5T6TjCAXSlWg9dcAN11NI92OdWiP2kdBE+jDrn/IvihLDIKtrJ0NXGz68VGxy0YC0PVxXUGzlS09Ac6vXlT20rAiokH0A3y
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(261009223327099003)(261021123027099003)(261021121427099003)(261009220027099003)(261009223027099003)(261009221227099003)(261009221727099003)(261102130727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022115727099003)(29003799003)(6133799003)(12006099003)(25016099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?A/0T7nhEKuqTRGQkLUU0CU5AGAeXVlcQj0ATnB5Z2yA7ibi17sOHDkv40OA3?=
 =?us-ascii?Q?Z/P69aLNnguOwBxqnCkzXO9MeGl70sDMW2XslY3nuaHe2TUd2yqWVsSKs9IB?=
 =?us-ascii?Q?ZBQ53Lp82eJK+Qx8egspwPbMP2tgCvGIN4/9AVGwce6vawwsujF9/XC3iY/v?=
 =?us-ascii?Q?VvlFigqc3ghuUmKRXkRzTPJTbPEnz6qzRY6YJABVkHZs2vamCMq1CAkB6SGB?=
 =?us-ascii?Q?0aa0AFoDPgRVjORZFcCwt88ylVjHz5M8fpjOJ0ZfOtiBDpnBMOjvaPY49bYb?=
 =?us-ascii?Q?ft9mFVhoWZEfrp1aHKKnlyuPFO51MCW/KtWjUcy8i4rbUIOiAiY2dqPjrwrx?=
 =?us-ascii?Q?QMNHdWDsscnQhTAvyG52wR7RKHahWZZe7thPYS5Nm+95G1/WhV3hMJiFs3Pc?=
 =?us-ascii?Q?4t357XCrxHm/8I4DeKAiYmFoKPHjozem3gAfb2t/n8sfVo6vPngwmcoB2OKn?=
 =?us-ascii?Q?gfyFE9kBJmN21h1LNqWYojS21/uH3ig8gh1OW1QhSoDnsql3ibP7UKwJflQe?=
 =?us-ascii?Q?tgdbGRMAWxcOyVxB9jMEz5W5LH+GmpUDFnCgaOCNLeUXRAGu/z5LBvfVkY/I?=
 =?us-ascii?Q?1uVDbCUQ2XhIVfsjmQGYy7P5mO57D783VsShhum0ayRZiofu/x6SwkHq5vBs?=
 =?us-ascii?Q?uL0GD5ACtWBGW+/MkJHarNcvH5ZBYZtMk5bsQMwDNMOdjULjyjJBxZNohZ4W?=
 =?us-ascii?Q?V4OmpE/HRNgr3fRATiE3ENtZCF4xDWzQIsVI60bWMUiceBp/Tb2LgT5mTqSc?=
 =?us-ascii?Q?TppuT/eVpUfS7gdUYu3Afd2XEo3Zqr+KwCLjuAF9bCU8CmB+JCZBBXMLNW5b?=
 =?us-ascii?Q?HLv9837j0PlCaPjJsvDB4AGGITowRqSTNjL+lT0YEY76k42OqFM8Ggt+lj/a?=
 =?us-ascii?Q?xP4QzuP++Jq/DAaPRcViYLO6m2vR1+XWXa7oAt53lW+DWsq4rSVScIMy0Ajr?=
 =?us-ascii?Q?gYrCif4r+poDyS4ZDE75PCHod2azFfVntUmJ8Mf6Jl5X80TQtyc3QlIiAQ1T?=
 =?us-ascii?Q?dmIKCK/JBs3lgumFEskCexVAauwTwHmyY0LLh0/2bFqmoIJF1yHYzW0k2Km1?=
 =?us-ascii?Q?af+CZ5Bg+vDIsIG0gUvWoDfQqp9MiOmLDq42UozNOu/080VqiC0BeGGvjCfs?=
 =?us-ascii?Q?hZ/jEu8JCQtNaAR5U+++4XpQJ0GkYNfufnujI/luXjPHlYm2hoQxKxmCBwrs?=
 =?us-ascii?Q?dumv2ZQ16Avy8/LhU0tE6jB83br4/XcNXpJ542EAcd3eF/tNR8VQ7cqmoq+f?=
 =?us-ascii?Q?AGGBVKWILK/a5HsOY8pI2QDPf9eqt7rBhxP1CF7mSQswmkBiZoadPLvepMeg?=
 =?us-ascii?Q?iwOPkhI7lwgaKxWhD86snF0znvPUZlBJTOjgoSiN+Aw7lSBMJyWpv5W00UMb?=
 =?us-ascii?Q?hFwht+ZvcHiOalQUxX+uSyx/sHrPjyP9+QkQdcV9tRAXkupW30Mlvh5Q8xND?=
 =?us-ascii?Q?8lhretqoMq0OQ26+M26NszSPtUDSwdi9PBaqaX2KvW4iSA+jeICRlxOrL0i7?=
 =?us-ascii?Q?9fiB7yKDTn98vOPSe6PRBvHASNM/1/MpfkFkMLwAzCiOrhmtZMunq2aDsI4p?=
 =?us-ascii?Q?YrgtVvHRvBQhmWgaDZlwLuEiqrZMrKHCGFdoqLTIjCWg+uaOSgxYVAI7f4KT?=
 =?us-ascii?Q?LY3cq63vvOUVfFizAbLGYmEyCBlc5gT2WhuF53M0j5vA2dp0JpqLYzp8mbUe?=
 =?us-ascii?Q?mfUlZaZ6k812bwCzmZXkmjkCrXWwj6K3bG6sSUToDTpTXZReOYkrIK6mx8fv?=
 =?us-ascii?Q?WyFA22cPVXyr4WMWpgOeZ9Ta3fnfxb8=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 033abe62-28d4-4f21-3a2e-08df5cedc2e4
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:00:35.8549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GKiKToEeTWO/ZHBmxGx2/n1iYiqg7x9FiaaAgoekLvOk27BZg0nAAEFUR3ooAfLjV9FG6IJEZZissb4U5z+HEQH5nT1VaJa1aM3vWCnQX0A=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2469
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 10:00:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253276
Content-Type: text/plain; charset="utf-8"

Replace the run-ptest disallow list and EXTRA_TEST_DISALLOWLIST with
PTEST_SKIP_EXECUTABLE, so the skipped tests are reported with a reason

core-image-ptest-gnutls: 379 passed, 16 skipped, 0 failed before;
379 passed, 34 skipped, 0 failed after.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/gnutls/gnutls/run-ptest | 43 ---------------
 meta/recipes-support/gnutls/gnutls_3.8.14.bb | 55 +++++++++++++-------
 2 files changed, 37 insertions(+), 61 deletions(-)

diff --git a/meta/recipes-support/gnutls/gnutls/run-ptest b/meta/recipes-su=
pport/gnutls/gnutls/run-ptest
index c59912868e6..f0b4c4016a4 100644
--- a/meta/recipes-support/gnutls/gnutls/run-ptest
+++ b/meta/recipes-support/gnutls/gnutls/run-ptest
@@ -29,46 +29,6 @@ rjob() {
     esac
 }
=20
-is_disallowed() {
-    # grep -w treats '-' as a word boundary, so tests whose names also app=
ear in
-    # others e.g. "mini-dtls-hello-verify" in "mini-dtls-hello-verify-48" =
are
-    # unintentionally skipped as well. Make it more precise by checking if
-    # test_disallowlist is in '<anything> <test_case> <anything>' for each=
 test
-    # case, which should also be faster than running grep or another proce=
ss
-    # each time.
-    case " ${test_disallowlist} " in
-    *" $1 "*) return 0 ;;
-    esac
-    return 1
-}
-
-# TODO
-# This list should probably be in a external file
-# Testcases defined here either take very long time (dtls-stress)
-# or are dependent on local files (certs, etc) in local file system
-# currently not exported to target.
-
-test_disallowlist=3D""
-test_disallowlist=3D"${test_disallowlist} @EXTRA_TEST_DISALLOWLIST@"
-test_disallowlist=3D"${test_disallowlist} compress-cert-conf"
-test_disallowlist=3D"${test_disallowlist} dtls-stress"
-test_disallowlist=3D"${test_disallowlist} handshake-large-cert"
-test_disallowlist=3D"${test_disallowlist} id-on-xmppAddr"
-test_disallowlist=3D"${test_disallowlist} mini-dtls-hello-verify-48"
-test_disallowlist=3D"${test_disallowlist} mini-x509-cas"
-test_disallowlist=3D"${test_disallowlist} pkcs12_simple"
-test_disallowlist=3D"${test_disallowlist} protocol-set-allowlist"
-test_disallowlist=3D"${test_disallowlist} psk-file"
-test_disallowlist=3D"${test_disallowlist} rawpk-api"
-test_disallowlist=3D"${test_disallowlist} set_pkcs12_cred"
-test_disallowlist=3D"${test_disallowlist} system-override-curves-allowlist=
"
-test_disallowlist=3D"${test_disallowlist} system-override-hash"
-test_disallowlist=3D"${test_disallowlist} system-override-sig"
-test_disallowlist=3D"${test_disallowlist} system-override-sig-tls"
-test_disallowlist=3D"${test_disallowlist} system-prio-file"
-test_disallowlist=3D"${test_disallowlist} tls12-ffdhe"
-test_disallowlist=3D"${test_disallowlist} x509cert-tl"
-
 LOG=3D${PWD}/tests.log
 cd tests
 max_njobs=3D$(grep -c ^processor /proc/cpuinfo)
@@ -80,9 +40,6 @@ for t in *; do
     [ -x $t ] || continue
     [ -f $t ] || continue
=20
-    is_disallowed ${t}
-    [ $? -eq 0 ] && continue
-
     rjob ${t} ${LOG} &
     one=3D1
     njobs=3D$(expr ${njobs} + ${one})
diff --git a/meta/recipes-support/gnutls/gnutls_3.8.14.bb b/meta/recipes-su=
pport/gnutls/gnutls_3.8.14.bb
index 2d672bfd854..a7bb8c8a7f0 100644
--- a/meta/recipes-support/gnutls/gnutls_3.8.14.bb
+++ b/meta/recipes-support/gnutls/gnutls_3.8.14.bb
@@ -26,7 +26,7 @@ SRC_URI =3D "https://www.gnupg.org/ftp/gcrypt/gnutls/v${S=
HRT_VER}/gnutls-${PV}.tar
=20
 SRC_URI[sha256sum] =3D "7e2d258071f5db9620aa7ff34259331d004f7beafa3eb18560=
cfaf60acfbf02a"
=20
-inherit autotools texinfo pkgconfig gettext lib_package gtk-doc ptest
+inherit autotools texinfo pkgconfig gettext lib_package gtk-doc ptest ptes=
t-skip-executable
=20
 PACKAGECONFIG ??=3D "libidn ${@bb.utils.filter('DISTRO_FEATURES', 'seccomp=
', d)}"
 PACKAGECONFIG:append:class-native =3D " p11-kit"
@@ -85,23 +85,42 @@ do_install:append:class-target() {
         fi
 }
=20
-EXTRA_TEST_DISALLOWLIST ?=3D ""
-
-EXTRA_TEST_DISALLOWLIST:riscv64 =3D "\
-    dtls-rehandshake-anon \
-    dtls-rehandshake-cert \
-    dtls-rehandshake-cert-2 \
-    mini-loss-time \
-    mini-record-2 \
-    record-retvals \
-    rng-op-key \
-    rng-op-nonce \
-    rng-op-random \
-"
-
-do_install_ptest_base:append() {
-    sed -i 's:@EXTRA_TEST_DISALLOWLIST@:${EXTRA_TEST_DISALLOWLIST}:g' ${D}=
${PTEST_PATH}/run-ptest
-}
+PTEST_SKIP_EXECUTABLE_BASEDIR =3D "${PTEST_PATH}/tests"
+
+# Need test data files from the source tree
+PTEST_SKIP_EXECUTABLE[handshake-large-cert] =3D "Needs test data files"
+PTEST_SKIP_EXECUTABLE[id-on-xmppAddr] =3D "Needs test data files"
+PTEST_SKIP_EXECUTABLE[mini-x509-cas] =3D "Needs test data files"
+PTEST_SKIP_EXECUTABLE[pkcs12_simple] =3D "Needs test data files"
+PTEST_SKIP_EXECUTABLE[psk-file] =3D "Needs test data files"
+PTEST_SKIP_EXECUTABLE[rawpk-api] =3D "Needs test data files"
+PTEST_SKIP_EXECUTABLE[set_pkcs12_cred] =3D "Needs test data files"
+PTEST_SKIP_EXECUTABLE[system-prio-file] =3D "Needs test data files"
+PTEST_SKIP_EXECUTABLE[x509cert-tl] =3D "Needs test data files"
+
+# Only run upstream from wrapper scripts
+PTEST_SKIP_EXECUTABLE[compress-cert-conf] =3D "Needs a wrapper script and =
brotli"
+PTEST_SKIP_EXECUTABLE[protocol-set-allowlist] =3D "Needs a wrapper script"
+PTEST_SKIP_EXECUTABLE[system-override-curves-allowlist] =3D "Needs a wrapp=
er script"
+PTEST_SKIP_EXECUTABLE[system-override-hash] =3D "Needs a wrapper script"
+PTEST_SKIP_EXECUTABLE[system-override-sig] =3D "Needs a wrapper script"
+PTEST_SKIP_EXECUTABLE[system-override-sig-tls] =3D "Needs a wrapper script=
"
+
+# Long run time [YOCTO #16162]
+PTEST_SKIP_EXECUTABLE[dtls-stress] =3D "Long run time"
+PTEST_SKIP_EXECUTABLE[mini-dtls-hello-verify-48] =3D "Long run time"
+PTEST_SKIP_EXECUTABLE[tls12-ffdhe] =3D "Long run time"
+
+# Over 60s each under QEMU on riscv64 [YOCTO #16162]
+PTEST_SKIP_EXECUTABLE[dtls-rehandshake-anon] =3D "${@ptest_skip_executable=
_if('riscv64', 'Too slow on riscv64', d)}"
+PTEST_SKIP_EXECUTABLE[dtls-rehandshake-cert] =3D "${@ptest_skip_executable=
_if('riscv64', 'Too slow on riscv64', d)}"
+PTEST_SKIP_EXECUTABLE[dtls-rehandshake-cert-2] =3D "${@ptest_skip_executab=
le_if('riscv64', 'Too slow on riscv64', d)}"
+PTEST_SKIP_EXECUTABLE[mini-loss-time] =3D "${@ptest_skip_executable_if('ri=
scv64', 'Too slow on riscv64', d)}"
+PTEST_SKIP_EXECUTABLE[mini-record-2] =3D "${@ptest_skip_executable_if('ris=
cv64', 'Too slow on riscv64', d)}"
+PTEST_SKIP_EXECUTABLE[record-retvals] =3D "${@ptest_skip_executable_if('ri=
scv64', 'Too slow on riscv64', d)}"
+PTEST_SKIP_EXECUTABLE[rng-op-key] =3D "${@ptest_skip_executable_if('riscv6=
4', 'Too slow on riscv64', d)}"
+PTEST_SKIP_EXECUTABLE[rng-op-nonce] =3D "${@ptest_skip_executable_if('risc=
v64', 'Too slow on riscv64', d)}"
+PTEST_SKIP_EXECUTABLE[rng-op-random] =3D "${@ptest_skip_executable_if('ris=
cv64', 'Too slow on riscv64', d)}"
=20
 PACKAGES =3D+ "${PN}-dane ${PN}-openssl ${PN}-xx ${PN}-fips"
=20
