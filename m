Received: from AM0PR02CU008.outbound.protection.outlook.com (AM0PR02CU008.outbound.protection.outlook.com [52.101.72.38])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77849.1797262359515775853
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:32:39 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=jPd9vwwa;
 spf=pass (domain: est.tech, ip: 52.101.72.38, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aN+FyLv+Dlv3UOyKHlh3HltQhCJT8y2NT0OGsRtY/0MX1e5qfiTzB3CEbFjHWOgNtuDrs/4Sn8cXqp0ttzLKJKAAS6kzORZwSNchRrB/wJS8NPlrsB3mHti7bc0OCvDTNMOsd29Ezgq4Ul2QMJxtCEY4PWPOF1uJJqw/OYAhV/NfHrU4P+h4yCLxkuANRafDhdW/Nn6x/1n+wSWjS+scxIJelT6RluFU8yx3cosCn1CIorU9/xIufCb8Q0VrOhEDUNGYEINuHNJpye4jyCL0eHsIiz5IOoSt5ynZq5lo9CfIzc7t6tUccrkLG3ASU8Thc2E3WRTNkW1G/12WSfONDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BvfLIiVt0TkqE6n8MU+9mGHcT6eYt2h+0j9QIIQqX8I=;
 b=tn/hRcagLUY87lDthCosbPTQiIz4ytHq6bmgGH5bW0mMcS2zQ/TRBZ7h70+ptEhEU5Rdg9T2f1VO9FRvlDJIqzgjGEPnGhGFFuGaqqFVRgKrjIaJD6qHGkDt4kPnY/HI7yM3dtdcUrDklGwiYLrDG99XU5m0EY5X2l/x9M0VujzT68aIzKp0grEtdAXUIz3tKZwn0qQGwWt3Jd2d0xmuicvKxDH9NTWJTo38Yf+CWZvahbOidrsrIYzVXnURXXKu0eWPEahtUw6o5o6PyVE8IAYHnHviHhMyt+ApHzfhIk90QbzvG/ASA/zUwDO/jq8kAGQkzc124JtWT+xk+wPe7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BvfLIiVt0TkqE6n8MU+9mGHcT6eYt2h+0j9QIIQqX8I=;
 b=jPd9vwwab2PVYnypgqCZzDkErRaaC5lbYpOWN7zQ99tq23HoyPerNqphiF6ezGTBIMJQIdLnMn5S0kHpmBdiJlSIj6eFG0p9WIRtQQcSrpcCxw+8kBSHMGXDScofJEPL2iKz9zzgwNDohrJ5WpzW1Bo8SyUbDU/78ggRP9Ow4FzNkfD2pc//udZcbpi7jyHsk9iYi5Z4nOSs6jNeBK3uWK4nlx5VmQLRtS6147kK0DgLKSsozv5SqH3KP8dHDct5Bv5HTZS/Luwc3yLjunl3r2pj9zWc+nARbAjAbvPm2jew+JhejxJjqVR5KgRtWZ1aK9N/vQQCUm1HSwVYt1Dqaw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB4P189MB2413.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 15:32:02 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:32:02 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 1/2] elfutils: replace test_nlist CFLAGS patch with a make override
Date: Mon, 14 Dec 2026 16:31:59 +0100
Message-ID: <20261214153159.98543-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261204120821.88472-5-jaipaul.cheernam@est.tech>
References: <20261204120821.88472-5-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO0P265CA0002.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:355::15) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB4P189MB2413:EE_
X-MS-PublicTrafficType: Email
client-request-id: beb233b0-89ab-4324-a350-644baf5cf536
request-id: 3b791542-5266-4e93-470d-08df59f7664f
X-MS-Office365-Filtering-Correlation-Id: 3b791542-5266-4e93-470d-08df59f7664f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|12006099003|29003799003|261009223027099003|25016099003|6133799003|3023799007|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: q8FmC4MsZOP1+rMb833LMwNMOWBOMZKJg/v7XE7iWx5yeBJrw1xIk7VRTLCyCHB2AeL3eZNA4BwDgUWxm9mC7kSEDrO3CuMOq8pacsmH6xSQQsWKTJFLogvGzuixZ/ZZt1cbLDgfk3lWV72ZYqiETuwigOBfF1W1Olca79US+ytvVOIqax1euNNrmIuyUS19EOe5+9rFtYwhN+SiA+CaUmDnHD1TA47nXl+GCKmOoXRszk5Ns0LvVmqv2uSC5fv7RtQVtr23coRSo/1+3wj7filVzb1hwpkAZ0TDQ2Q5WDD9ZPe2Cn9e2wsgcqI1c+PGMnliQ90lme+RIIzdAGhdy5DdkA9c5mfHvx8GmDh15WLkepV30iya8R67yE2xdvQrzEgJTkQi+435gStAyXRWIJbhn6GnapmMFaFjgVX6Zpvh/TPUX67MtBha/py060awecSP/+B/sLwYmludz8Z/b3jVNvB2RS461osCGzGpL9pbYmhGKDFrCu6RlwkSvYQCPc+qLwEAGV8KvFX/+Hb2UhqGY9LePNlles8YyPB0/YzoQNZCN5sKA/HBGTZ51lkE3ECZd2E7EGTvrfUsgLDWzOA4PoPGdbRqEueZyJlR+ijxHX35/cGiLlwMJ0Z/9/sel6m0ntl5eD7oseGxH74YPo5bEU3ssfuY3VN4jGpsdBk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(12006099003)(29003799003)(261009223027099003)(25016099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2/BEgL6fD51fZu5u7ku9voGwCUtcPpPzKo3T7kkxhbXg8XYlpLq/FkGrtp1s?=
 =?us-ascii?Q?MzDrWcPK6PQMdDCM7sVYfI7qexEkX/S8/Kvz3g3ePWTKWDrsaA6syN1YgqI0?=
 =?us-ascii?Q?+ih+jt+I8ScVU/n7N2mx33ikdEWwJ+VOVIj9zpS2Sbj6c8KSE+AXdwPv7DOQ?=
 =?us-ascii?Q?pdos6l0HLr5nySQm//XcY8fxgU6NZPsCN8brW7Z9AJaV7RzweSfK1W/hLSwm?=
 =?us-ascii?Q?k0Y1PBqx2jeNqTas/5jXHq4uTZZ1RVXlMuQnGrqMZJjOOzwE6DdZCTFWrq3e?=
 =?us-ascii?Q?aoma4KEcSqaxSe42ANFd7cOwilU+vhxjlQgvKFKXExGnnDOCh3VZPk2Y384G?=
 =?us-ascii?Q?kDUrmsPZFSm/bsfRlPWZv7D/ParnNXtHvSPZUT/c0MS7ID+jUC9zSb5FeDbt?=
 =?us-ascii?Q?2lzntZnYg848UemuUz5r4/5o97pNoybH7XiulDmUya9HbRHm3hjYtlh8mkDZ?=
 =?us-ascii?Q?y4PfhTXoFc+OIDNLhPGOrIm4pj9xCE06ysbnKKqU5URQCUoyNyddMplGpyrO?=
 =?us-ascii?Q?kOF9OcdxpLcDTy8Da5u0eOjLXN1ODfEcdiEMPZSJZqxK0HwFR8cJQp5zkKWk?=
 =?us-ascii?Q?K9goJp1N0G2vjnHvKJta3fA9DKwzuk/QikfxIXhbKCzrWDiJ/j+wdEORZuLz?=
 =?us-ascii?Q?ohfv6yP2juLdwhs4TwtXbYltFbFnjkMM+ma7Fk0cR1zOs5tg5PQhOcweS+07?=
 =?us-ascii?Q?HfQN6hzfUSFUzldN/7L0F4sEbaPPim/kJ674QjEU2XsNwTgAg52E7ry7a1vl?=
 =?us-ascii?Q?aRkG9zWuwPGn268RHHlIHVWR1LHB2dMwGeyIzr+LOHe0WyFEdwdEXwpspxwx?=
 =?us-ascii?Q?iRK06jUtqYJXssLj4cFfeVFTg2ftGazarWFLbGxOSxj1EaUuGxZuuYHqs1ew?=
 =?us-ascii?Q?8m+eqvFfaep+aMl51MmeQQHTbUKy9FaPm65oMD+qh3QJCy7QXyYy+OWntfyP?=
 =?us-ascii?Q?J1ZrMJ05/3n8ou9gkIHKdgw3ovFQmYkGw9HwKbYX4zIbvSTIDdKa9h7AOmlT?=
 =?us-ascii?Q?VTyQIHAiwsQVkWYB6WrQIJlMeA0EX60OYb9k8wQharXUOSAsTAd7O+2EE0+e?=
 =?us-ascii?Q?NGmxwxAc+K02KTkuuqICIkWsZTo70gk+g3Xu+ngD0ndWrueqMLPq0k4r0qee?=
 =?us-ascii?Q?JiH6lZXbjzZE+6CpuRDuefIodTXkZcVxl2GqThCvjEYe+R34oF97B9RrZ+EY?=
 =?us-ascii?Q?MH2XH6eds31aIBAF/m8rvSJEk9DSN7P7+JWCrx+ve31rGjkmyVXgTVQIN36v?=
 =?us-ascii?Q?rj5ubhYHDFiGHR6ak3qqcDts55YdFh4IgeBiGKuILKAYS0jUPPARJbDTQcFW?=
 =?us-ascii?Q?mBSHjq3b3c0fN2erytgDKuvj/Lqkm/LN9a4uW1U/rLvGR/GZjLPXNYk1pNxb?=
 =?us-ascii?Q?OqlXDQ6byNkUi4TpKKSqF3KuR21ID8TcQOAOVcQ2DBO+ngaLA74czTgIQ4HF?=
 =?us-ascii?Q?vLDWx3HxadKNzZ0H88gp9qv+/bwp9zGJSEz5EJ/yhkuN7rAOEviRUxYL8IP6?=
 =?us-ascii?Q?WalwCqS6xugf5WHTmyDrXkN4LRzTbTa4rZ4YvguCgrGgCN/w/1ZddmV5VptE?=
 =?us-ascii?Q?MahZIIjQbzFO9ebCbEFdaP+F1LU7YobFmYDulsLIHb45j8N4HUshY6mdF/GV?=
 =?us-ascii?Q?FtJxrGUSz8dTe5iIqcR4zLPnCqdPNXfLy9Pq7FnMsocYwE5GULB5DTCpDyuv?=
 =?us-ascii?Q?feG0kqxOwN0ktMVxPnYlF8e3rXqibxhz5tSJeO39SrQpWz2Fy68beO1ojx+i?=
 =?us-ascii?Q?9GEVM+Wx2d8sKYQdld6nSF2DYAHIzkQ=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b791542-5266-4e93-470d-08df59f7664f
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:32:01.9602
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5v+izlVMzYaInBjrW+Pvg1ogYkk2Ci0jXf2hD5qbLEajzZGmjaijOwO9fTr47xfyuHT+liHZjE8TyCM4UgECRz6ldlKrMTrBIx6nyONVBP4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4P189MB2413
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252846
Content-Type: text/plain; charset="utf-8"

Override test_nlist_CFLAGS with $(CFLAGS) so test-nlist gets the debug
prefix maps; the binary is bit-identical.

AI-Generated: Uses Kiro CLI (claude-opus-5.5)
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../elfutils/elfutils_0.197.bb                |  5 ++--
 ...m-compile-test_nlist-with-standard-C.patch | 27 -------------------
 2 files changed, 3 insertions(+), 29 deletions(-)
 delete mode 100644 meta/recipes-devtools/elfutils/files/0001-tests-Makefil=
e.am-compile-test_nlist-with-standard-C.patch

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipe=
s-devtools/elfutils/elfutils_0.197.bb
index e5e62c3991e..2171d41c1f5 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -15,7 +15,6 @@ SRC_URI =3D "https://sourceware.org/elfutils/ftp/${PV}/${=
BP}.tar.bz2 \
            file://0002-Fix-elf_cvt_gunhash-if-dest-and-src-are-same.patch =
\
            file://0003-fixheadercheck.patch \
            file://ptest.patch \
-           file://0001-tests-Makefile.am-compile-test_nlist-with-standard-=
C.patch \
            file://0001-config-eu.am-do-not-force-Werror.patch \
            file://0001-tests-run-stackprof-system-.sh-run-stackprof-with-t=
i.patch \
            "
@@ -56,7 +55,9 @@ INSANE_SKIP:${PN}-ptest =3D "debug-deps dev-deps"
=20
 do_compile_ptest() {
 	cd ${B}/tests
-	oe_runmake buildtest-TESTS oecheck
+	# test-nlist has a custom rule using test_nlist_CFLAGS (-g -O0), which la=
cks
+	# the debug prefix maps and leaks build paths; use the standard CFLAGS
+	oe_runmake buildtest-TESTS oecheck 'test_nlist_CFLAGS=3D$(CFLAGS)'
 }
 PTEST_PARALLEL_MAKE =3D ""
=20
diff --git a/meta/recipes-devtools/elfutils/files/0001-tests-Makefile.am-co=
mpile-test_nlist-with-standard-C.patch b/meta/recipes-devtools/elfutils/fil=
es/0001-tests-Makefile.am-compile-test_nlist-with-standard-C.patch
deleted file mode 100644
index d5a1f281b0e..00000000000
--- a/meta/recipes-devtools/elfutils/files/0001-tests-Makefile.am-compile-t=
est_nlist-with-standard-C.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 4af78e885d764bcc4078ccf810c125159ad327f2 Mon Sep 17 00:00:00 2001
-From: Alexander Kanavin <alex.kanavin@gmail.com>
-Date: Tue, 23 Jun 2020 07:49:35 +0000
-Subject: [PATCH] tests/Makefile.am: compile test_nlist with standard CFLAG=
S
-
-Otherwise, it will contain build paths in it and wont
-be reproducible.
-
-Upstream-Status: Inappropriate [oe-core specific]
-Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
----
- tests/Makefile.am | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index bb36d3a..3e98162 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -122,7 +122,7 @@ endif
- test-nlist$(EXEEXT): test-nlist.c
- 	$(AM_V_CC)$(CC) $(DEFS) $(DEFAULT_INCLUDES) $(INCLUDES) \
- 	  $(AM_CPPFLAGS) $(CPPFLAGS) \
--	  $(test_nlist_CFLAGS) $(GCOV_FLAGS) -o $@ $< $(test_nlist_LDADD)
-+	  $(CFLAGS) $(GCOV_FLAGS) -o $@ $< $(test_nlist_LDADD)
-=20
- TESTS =3D run-arextract.sh run-arsymtest.sh run-ar.sh newfile test-nlist =
\
- 	run-ar-N.sh \
