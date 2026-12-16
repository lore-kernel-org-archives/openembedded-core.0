Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.8])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5498.1797404693024910819
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 23:04:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=djgmATCo;
 spf=pass (domain: est.tech, ip: 52.101.69.8, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qkn09rrf/lBXYCyOvQtaMsBhh6Bv9NjOy/LQmA7yw+Sqg9IW/lFlJGMhjgEgJiGt9fwo6dYiLD4ILQVUaUkS1Tui3PVGs/H8VnueApY5Ywn26VXkUCMSpy32XlENiXEYvpY3L/Wl++P/hUpqUWYczCNIQ/Etb0uzUuXpJ/HU4i0v0AJ8uL2hehC2YauahsuukOzPsj+b6HNZSQEdazK6JGrY7HaNVlJaE4CG7mSQ33Ye88uwLXmBvNczbJSQbtRfYaZbk/3fSXNbaXxmuzgA+5l6r0LnKd3A4axRk2mSHvILuAPwMfvvhonQelQW2DJG3tAETYflr/TB6e/5iXGPBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ZZq7GXrwcaam/Zk2Xw0xhLae0P24Kpg6H5F6DThlwI=;
 b=MeukGXraRGPQ0JPz6bGByAaaUOdJxmlQMpjd2cciCBaQjoeE7f/0rPpeX/0PB2Ly5kxU1mIl1tf2KwkaWcoxan71oBY5OVz6bx2WN/XfPqNQRGGL/64XWvnuSUCKcuEaNKjgAJfWlMPXhZ/l7Iuf8ta7pm/QALadDko6vM/TQ7nm8+jAsq5BKyP4KP1bOJgrXRbRfvDMW6rF9SCqYMCqpCurhlfaePo43gyQM7BDyMHO/g0SbU46BE7jR/NZkfvvW6oAntqjK2Rh0gQ7GN7fuinrew7JbbffVqh6N9uC7cQMp1+msefiFnK2Ddmp7QlcP9KcuPjsaxha9jSSUq6N4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ZZq7GXrwcaam/Zk2Xw0xhLae0P24Kpg6H5F6DThlwI=;
 b=djgmATCo1vhVRM863PS48DWziMLK16j8rB7xwopIg0e2nKTSYGO+EeSl6/qeU5twSmTuqkWXX5bTaOAVrKHXzUzmVPB6oew0qsgYxrIlUY9VzLjMlQIgKdpKOdbrCVqnkbYTZqTodHOnEP0n3+ivW1QNI+f9ajmZnWNAn/HhXPYEG0JrAy4iAaI1lSrGhjjAMGMgVJbSBlPipIJn74yl7YbnPziC9do9nGeg4FgVyTeUi8K4XMYElSiB1Ay1nOQTID/eo/Z+ociN6yZwV6j3Zr2rIBi3YlvRLiYwsx1oN9TGrgo/H2ZM9mIXlUf56XNDs+Hk/1dIkhyF2YWpn/oNsQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7PPFFC3D2F303.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec
 2026 07:04:48 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 07:04:45 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/3] boost-build-native: upgrade 1.92.0 -> 1.93.0
Date: Wed, 16 Dec 2026 08:04:41 +0100
Message-ID: <20261216070443.17004-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0347.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b8::20) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7PPFFC3D2F303:EE_
X-MS-PublicTrafficType: Email
client-request-id: 660c1422-060d-46d3-a658-069505d2b1c7
request-id: c0d10d82-9964-49ae-da85-08df5b42dd75
X-MS-Office365-Filtering-Correlation-Id: c0d10d82-9964-49ae-da85-08df5b42dd75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|261028144727099003|261026121527099003|261102124527099003|261102123227099003|261021123027099003|261022075727099003|261026140227099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: UfqjqK5XVEgBipLdzq/iP/fSlB0sFq3ILiVBwPl89tgneF/lM0gjouZIRBeN7f8yT8DOjk+zGSHvvD/DW/40bIYdszTYpZ268MMqdp0Ctp/iU3zSpYYbtZ9jOv0wgjeAySJpV8SLyXnF5iAPzXU+E3fH5ebD2F/rx8hzNWuBAhqVNQFuOzXMXBDaA/IM1TrDVonh5Z8L79y9lvX2+p8UPcLPIzEy3ypVfjtdEhEB0P5rmyjm313UUs8kcKnTQMmYBLA6+yg7moK7Qzf0KiLwCO0Gj+oPlMfZ+b5ACQ0toYfMdhoHu+FNpR0YUs9iQZUSbBqxTBGCrdA3ybkWIz9v809nTw1zSxHHdZaBHpBGovGqexf5uEI3rdx4bERjOQ+Lm/Md36olfKpOeRDsrVTQnoPQaZW3M2iJDF7IGya2l+/PumyLVf6PPnwYeP02X+LGmqAJttYEVisnt9IIQsAZ9Uib9RTHdBspcjJSroYXf//SAAB8z90y1nevowjVIy1q4KmiMenjVYbg3sVAQHuTH0q2jTVbddIl2MoqcbPgzhwQWz860JjqzIWStq8jv/dO4uZA+TRj1xEaYhRWl6DtIDNrzjAXNOFhnI9pSjVq7eQIgFMTyVOuxcUomuqeFSM4j+MwcDj13Fa+APXEnGxc+ILaNxfCIxTutz3RgrE1jZk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(261028144727099003)(261026121527099003)(261102124527099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?JAyFvZICcub3/w7PWctMvAtv7xJ4jC/n8lGpyGCxVZuD20SNowrc/0GN49fW?=
 =?us-ascii?Q?qfYEYYjamkqEnZigYXBw6zHsV/F6tV8TVXWO/q4phst17jXUpoGTgIFfMltW?=
 =?us-ascii?Q?MkOfXTA8HXApmDk69Jbje6okG1ZPlNBLqr/PV+wKO+GWx+NNFBCwfgwW/wOp?=
 =?us-ascii?Q?uLBoa+vttdiJal1WPlN/eJsXzn9RM2cDc3yj15OwwBMhRtKXazJ/Y1I//m1g?=
 =?us-ascii?Q?SZcqYSLiHOpjILm6yUncjFvSrdm+mMsUOZwpx1xcrWvA9VZpLjMM9I81KEVh?=
 =?us-ascii?Q?IpN6dpF92VZ+YhFQwP9k3sYkKMsXhLgnTVW2W0sNoMONMHoHRF+UoeiReqhI?=
 =?us-ascii?Q?OEJVv7ltdfcoGv+UYhsQR+0d7gQKFWgr1ua2TADvyedB1nb/FSmF46DV3jR6?=
 =?us-ascii?Q?POTCblfvPNNXzn6LsgCup64I3Zkfrn1Tr9zHaummsYLpC4H6cny6OUN/zcoa?=
 =?us-ascii?Q?bY5hA8ynzxe3dhfDEY8tTsCFqYDg6HcWc2SRv1Yz/6cJ/Vg5JKZ17Ma+EStF?=
 =?us-ascii?Q?U1zVCjG0rohJMmaNf5yVtZeTVmvHB2kbtoK8PD9zzECHVjtL+jSaKk+1CzIz?=
 =?us-ascii?Q?SZfkIfhxMd/e/7YU+m4TKzxvFqUSaWy6RvyUt8pq/feVHWD3ijt4ZldiMZma?=
 =?us-ascii?Q?1+zbYA5fI4XUDFM6+J2eQLASqHjKlM9as637xHv8W0ht6BmggVnk+ImIJQDd?=
 =?us-ascii?Q?HKdRLK7Mk8WnQur79YX7OZigGsrC2zWnFj1nRl7+ETHD/9Vyut7FbJvTOUsf?=
 =?us-ascii?Q?uTVtFLM3lFXOBkWJjzKMZ86ThDvkRbuU15nr4TLmfVST17wGfQh/FySLlSXU?=
 =?us-ascii?Q?kGXmpvq6xFvrMrBlzhfNtaOFmcmyk8qvrUGvJBh/afXRZVoFSJOKd7qtqlht?=
 =?us-ascii?Q?cXzmQnVjnx9Soj4JNLaGptE5SPpa67bOIEulmyB+4FA4vc3o9bTL6E/DrORw?=
 =?us-ascii?Q?1hnrbN5XKm3aEjHSsa+k4ulBApimw+6Lm2lZ9iJTTjO7WUyLuIMKjrBkwkCp?=
 =?us-ascii?Q?qpBZWEz59upNJErG6s11KHzc0oIkRMFGjtAY9eUhgcsHOVhcuDvVaUIt2AOL?=
 =?us-ascii?Q?jdsXH+34OhUXfjHvJ6RasKExkdEmiHDBCAwzLwUe/3VKoSQJ6Qo1U0eq50/D?=
 =?us-ascii?Q?/5ThNIvE7nZWEXF2O8VFfaCZU5+kxX+H8eUdyC2W4TdCI65MBHbaU40iavJy?=
 =?us-ascii?Q?sjkXlVUCwQ2JNCj3BDtpt0Ri+mLvDfRtyOIJdMWAgb7xxg/2QUqF3rndthtI?=
 =?us-ascii?Q?7R2uDuCD8SQSjs4+SdwcTsY/91SW/3bhbpQc3/bu+dVDOZaeAE9XGG0NDRHR?=
 =?us-ascii?Q?ppgJ/8MX58C8dBBhR87DgLW9F7tOYhuM/RXox/lqwYzLbJgI8o9mTaRc7wB6?=
 =?us-ascii?Q?QSWNnAEq/IhgSbF44HmJqI6yZz1Z49L79B+hy7kaog0XX8NoO7HpvR3UVu28?=
 =?us-ascii?Q?pgDADZYSzSyody2IS5oQhI0/qwSg3mjdSTQHQvtFOT+2jGkxxe8kTnwy/kXz?=
 =?us-ascii?Q?RdCZF4q77IJMaFeZ0QswWFLdhzHsZfpMdxXVkVgGyUY7xCt2k12KCISG9em1?=
 =?us-ascii?Q?qbvdUFoEdEP7YKbCgv/3STzMbuvHlD7ndV3pvgTP+ipcTnApxj0u8wDUkoBM?=
 =?us-ascii?Q?jcAuim9efwMfBGoXGN1D2y7zwCSH+O/marApwLwPryyGU5EhSb/lhorXSJWy?=
 =?us-ascii?Q?vGLFsPjF+5yqpCThqInlufmxJZjp9OgPsxjuoKp2FBmQkvXS6F5EbqKuB+mH?=
 =?us-ascii?Q?DJci+uHLYw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: c0d10d82-9964-49ae-da85-08df5b42dd75
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:04:45.3049
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f97UYP/T7AhzinkbYZZq+YXzDoh/wrjE8sBe09cPCmwYIO3c4zAW6833KOqsby/tX1zU1mUzMp83INoYFwJRvz/D0a3AytRK3MopRilP95s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PPFFC3D2F303
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 07:04:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253061
Content-Type: text/plain; charset="utf-8"

CompareLog: https://github.com/boostorg/build/compare/boost-1.92.0...boost-=
1.93.0

Drop add-python-numpy-include-feature.patch is part of release.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...1.92.0.bb =3D> boost-build-native_1.93.0.bb} |  3 +-
 .../add-python-numpy-include-feature.patch    | 74 -------------------
 meta/recipes-support/boost/boost.inc          |  2 +-
 3 files changed, 2 insertions(+), 77 deletions(-)
 rename meta/recipes-support/boost/{boost-build-native_1.92.0.bb =3D> boost=
-build-native_1.93.0.bb} (86%)
 delete mode 100644 meta/recipes-support/boost/boost-build/add-python-numpy=
-include-feature.patch

diff --git a/meta/recipes-support/boost/boost-build-native_1.92.0.bb b/meta=
/recipes-support/boost/boost-build-native_1.93.0.bb
similarity index 86%
rename from meta/recipes-support/boost/boost-build-native_1.92.0.bb
rename to meta/recipes-support/boost/boost-build-native_1.93.0.bb
index fed11eef445..87f19b50c14 100644
--- a/meta/recipes-support/boost/boost-build-native_1.92.0.bb
+++ b/meta/recipes-support/boost/boost-build-native_1.93.0.bb
@@ -7,9 +7,8 @@ LICENSE =3D "BSL-1.0"
 LIC_FILES_CHKSUM =3D "file://LICENSE.txt;md5=3De4224ccaecb14d942c71d31bef2=
0d78c"
=20
 SRC_URI =3D "git://github.com/boostorg/build;protocol=3Dhttps;branch=3Dmas=
ter;tag=3Dboost-${PV} \
-           file://add-python-numpy-include-feature.patch \
            file://python-glibc.patch"
-SRCREV =3D "05b6b638b54e1f013fb8b281f5020e337be31363"
+SRCREV =3D "257f09ad9c3b1b8f2c69d36088f1d9fd35ab748c"
 PE =3D "1"
=20
 UPSTREAM_CHECK_GITTAGREGEX =3D "boost-(?P<pver>(\d+(\.\d+)+))"
diff --git a/meta/recipes-support/boost/boost-build/add-python-numpy-includ=
e-feature.patch b/meta/recipes-support/boost/boost-build/add-python-numpy-i=
nclude-feature.patch
deleted file mode 100644
index 12d7bef73c9..00000000000
--- a/meta/recipes-support/boost/boost-build/add-python-numpy-include-featu=
re.patch
+++ /dev/null
@@ -1,74 +0,0 @@
-Add python-numpy-include feature
-
-The Boost python.jam file attempts to import the NumPy module to determine
-whether the Boost.Python NumPy extension should be enabled. This approach
-is problematic when cross-compiling, particularly when NumPy includes
-native extensions built for the target architecture.
-
-Introduce the new python-numpy-include feature to avoid probing for NumPy
-at build time by allowing the include path to be specified explicitly.
-
-This enables BitBake to provide the correct NumPy include directory from
-the recipe sysroot, eliminating the need to import the target NumPy
-module from site-packages.
-
-Upstream-Status: Submitted [https://github.com/bfgroup/b2/pull/611]
-
-Signed-off-by: Rob Woolley <rob.woolley@windriver.com>
-
---- a/src/tools/python.jam
-+++ b/src/tools/python.jam
-@@ -65,6 +65,9 @@
- # installed in the development system's default paths.
- feature.feature pythonpath : : free optional path ;
-=20
-+# Declare python-numpy-include as a free feature accepting a path
-+feature.feature python-numpy-include : : free path ;
-+
- # The best configured version of Python 2 and 3.
- py2-version =3D ;
- py3-version =3D ;
-@@ -866,21 +869,33 @@
-     # Discover the presence of NumPy
-     #
-     debug-message "Checking for NumPy..." ;
--    local full-cmd =3D "import sys; sys.stderr =3D sys.stdout; import num=
py; print(numpy.get_include())" ;
--    local full-cmd =3D $(interpreter-cmd)" -c \"$(full-cmd)\"" ;
--    debug-message "running command '$(full-cmd)'" ;
--    local result =3D [ SHELL $(full-cmd) : strip-eol : exit-status ] ;
--    if $(result[2]) =3D 0
--    {
-+
-+    local custom-numpy =3D [ feature.get-values <python-numpy-include> : =
$(condition) ] ;
-+
-+    if $(custom-numpy)
-+    {=20
-         .numpy =3D true ;
--        .numpy-include =3D $(result[1]) ;
-+        .numpy-include =3D $(custom-numpy) ;
-         debug-message "NumPy enabled" ;
-     }
-     else
-     {
--        debug-message "NumPy disabled. Reason:" ;
--        debug-message "  $(full-cmd) aborted with " ;
--        debug-message "  $(result[1])" ;
-+        local full-cmd =3D "import sys; sys.stderr =3D sys.stdout; import=
 numpy; print(numpy.get_include())" ;
-+        local full-cmd =3D $(interpreter-cmd)" -c \"$(full-cmd)\"" ;
-+        debug-message "running command '$(full-cmd)'" ;
-+        local result =3D [ SHELL $(full-cmd) : strip-eol : exit-status ] =
;
-+        if $(result[2]) =3D 0
-+        {
-+            .numpy =3D true ;
-+            .numpy-include =3D $(result[1]) ;
-+            debug-message "NumPy enabled" ;
-+        }
-+        else
-+        {
-+            debug-message "NumPy disabled. Reason:" ;
-+            debug-message "  $(full-cmd) aborted with " ;
-+            debug-message "  $(result[1])" ;
-+        }
-     }
-=20
-     #
diff --git a/meta/recipes-support/boost/boost.inc b/meta/recipes-support/bo=
ost/boost.inc
index c34b9c3e3e5..2aba0a3754a 100644
--- a/meta/recipes-support/boost/boost.inc
+++ b/meta/recipes-support/boost/boost.inc
@@ -177,7 +177,7 @@ do_configure() {
 	# If we want Python then we need to tell Boost *exactly* where to find it
 	if ${@bb.utils.contains('BOOST_LIBS', 'python', 'true', 'false', d)}; the=
n
 		if ${@bb.utils.contains('PACKAGECONFIG', 'numpy', 'true', 'false', d)}; =
then
-                        # Use the python-numpy-include feature patched in =
to boost-build-native
+                        # Use the python-numpy-include feature of b2
 			ENABLE_NUMPY=3D"<python-numpy-include>${STAGING_LIBDIR}/${PYTHON_DIR}/s=
ite-packages/numpy/_core/include"
 		fi
 		echo "using python : ${PYTHON_BASEVERSION} : ${STAGING_DIR_NATIVE}${bind=
ir}/python3-native/python3 : ${STAGING_DIR_HOST}${includedir}/${PYTHON_DIR}=
${PYTHON_ABI} : ${STAGING_DIR_HOST}${libdir}/${PYTHON_DIR} : ${ENABLE_NUMPY=
} ;" >> ${WORKDIR}/user-config.jam
