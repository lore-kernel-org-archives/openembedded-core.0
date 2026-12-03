Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14747.1796307541759927494
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 06:19:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=wXxoFTn+;
 spf=pass (domain: est.tech, ip: 52.101.70.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hlp6LGqJtWm+uiQ7XxkdcXP2jhTvYb9/uXgVaUGAiOXbQ8W8Kc/gYSrPXrAsU+OQWqc8XivqFVVX8+wDrsnZBJqKMN0dTPbEYQ0oA8GX12ygwUOcwMi8cfRRNegUC9cJsjLwiKkz7cicw1tFf+VK8qdaFLwQ0630p92slHe6g9Eo7C8qFCyqDmFr2x74zsgZyiPGJQwv8/WS1bFDidcHSBV5GF79/3mplFrvsXUagVxx2RXvJ28HK6E5G3mcTA98vzAcVykJ9xPRWcMxZL8WlmvYfrIitP6/COvb5Z2mbQlQ047Wyb8UHziAVM0M3qzekmBoEbjt3g6zdf7xU+Xe9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5whXOw31kRoHQOYMs2/qbIGgoFIgqub4v+LZEaAYtOQ=;
 b=FNkNzes9UFiuPZn2EmgITbwV8cRFZXz1p777iLoxdgMIkD18KYReHo+LQIZOt3d/yc24z00P6004ldNeI5Bi4z171A5ih4ne81ERsOJgHBRvzxdAp6IG2buG+K3NjmxEJbJ3C2ySO5BhKhe3//CosnxUCUA1dFrkSLu2eEPXNiFMpwLAxllcoGjhSCTZ3xuu4x25ItbriJV+s7RdVk+Spoz17s6FJvIG5evPX7xG/qgKhnuavD0hKUki1DdfiWHycreMgUVG4wc+GkM6w5bIzIEOdFznBtkp5fMV50ZjrG0q4b5725dkYtDoHbSaSaBO4T4yxwTWCW8BMM8xlDZ/bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5whXOw31kRoHQOYMs2/qbIGgoFIgqub4v+LZEaAYtOQ=;
 b=wXxoFTn+o1HMkqXcw4mO3M3sI4jLq6v/5AXQ2yzinXgRpLimeNWyHQqn26QLL5N00CnTx0Y2iYWeaw5JEIiP+aZ2QWDb3TGYMOl/mDHwwp/eHOXwPp1EYoowvvvqpeOY72bxpmzZKXcxmOIWyBvOHMTtnGw6rQJrK4yhdpUH0VVEcZkdOExvhNGXyFUhixyoba3Vv97q1mBwKLZHFctxxbBarA4m0bKC2RPs41PI7kE2gpumnISwCJstcRn4xUFZboARfNYk8BoF8EO8uQe/5WRb1boj/6LkTimh/T5weN2OkIAIkiNIfCKxV858WynDWCGdJo4xeI5sjuaec8ShqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DBBP189MB1178.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:1ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 14:18:59 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:18:59 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/4] libsoup: use PTEST_SKIP for the skipped ptests
Date: Thu,  3 Dec 2026 15:18:49 +0100
Message-ID: <20261203141849.81105-5-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261203141849.81105-1-jaipaul.cheernam@est.tech>
References: <20261203141849.81105-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0459.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1aa::14) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DBBP189MB1178:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f5a6221-ffb4-4592-3c1b-08df51485f09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|3023799007|13003099007|18002099003|22082099003|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261022075727099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: rcwTN3M0yPAwru0Hzl8wdUl7yNlgFJfOlqxqlgZiG/RrVkNCGtLUYFQ0Tcc9vgRGSFz3BrSg74js7292LT33UFxEdGnvyOeAO6upmxjl6y65y9l8iFgK1HKhCyPSUvSu7HWdrwTe7j23eam86uuC36MxqqNO4RSEZXmFz5HXr2gvbzLi7K2KLybFOxEdbPFzjGUwLVKOTJZ3cbt1S/AH+xPXfYrQBKtlkyKLJIOqdWhuu9/s6hzzS4peYqM7WUQx92a3EQixMnpuQzAvlwS6WUsYsFH/Mu7HMhkp1dVv5oBlOFYNx4mVJZA+s5D0TE1NhWWnisJ5XgmyVaPe/xnNS3gZeGPPS4hyuT9CjT5FrwpMs3i7px48PJyozLSiaTlGwkHtXz5VPv5bH9aclKsfWvN/vCVVJ38Ys8ejOCO8PsC8EpuNunIZFep3WI4X8qfG6wFXYwLCh2lcu4JUPfs4PuI9M71Shekd0gTd9MsZvt2jsuYiIZZWkcCYTeBYNexj2lcMCMZgBkWlqRGfxTWjOPd/daIKcrVi4yUlta//03Py8vRwqDwOlIf6KD1Rm6skir3VGNG/+4VjkqEr0lPGNGFMyqX+cNqHGV49g3raZzM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(3023799007)(13003099007)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/rHKKUKnQzfWrHiklCQ18Z/tcq406wSOk4oXdlti8UURvlTkycwU3W4JWtBm?=
 =?us-ascii?Q?eeGv7L6RtpZlmhZIWKme6fiy2RUWKMtF/kfKO7qc0SoqNs86h/V1E/CJ+rlI?=
 =?us-ascii?Q?Oi+t/t2Q1e44e1zhkpOI2XPp9NfNP3Fu1EmENJrn/pFAXF0ZpiQT19DY43uz?=
 =?us-ascii?Q?e22Avw1GzTnyxGcZLtEuaPCGzPbikRiV7+9uimm/R4BXFEFwyoaFQj29Y4+T?=
 =?us-ascii?Q?eaaLbjwpewxWuiwYQcOsQcz+Tm8ukTJ385zwhQFJITMX/0gdpphwy7hv+T32?=
 =?us-ascii?Q?enyzkgsCE9q6XYr9sq0mFnFaw+ZEEnkQw7BXNjAOMXegOZKkAgmCJYCUPxVs?=
 =?us-ascii?Q?t5Ea252ic+1GU1mXz3/jctr39N4fNlDbHwPxsHD2eXh8+SSHgjbFbiRDCACR?=
 =?us-ascii?Q?zI0z4e/1E9UimqpLSuOa7oV2ceQy/rA4ZBslLjNpWs4XZtN9UJpxYjTdFl/H?=
 =?us-ascii?Q?cf5rnbHdCDIsjYjdTWOKljhvf81WMzGMsinZ0ijHeXFVl/1SvMj6bv4AKXaT?=
 =?us-ascii?Q?XziDtJEJbWdtBsw3hszXFRrgmwEZUfgo8erqtFugGQj0ZnPD8ZaEltiPhRum?=
 =?us-ascii?Q?tQoAFAw24JUifpM5tkPRjQCCMyJjdROHOuh6kcEX30YcQskc18lhCG7jKbQh?=
 =?us-ascii?Q?rjCgTYn2drZBIHSpJj+c9nq4CvpYLLeT7hIobcNVGvold5YU8NL+0d468j4h?=
 =?us-ascii?Q?wiCi2bRgTCdSniC7vb9l6Xu30jJ8VVejQWQRtXgzMqHzjTmwj9cK0Wsx+E90?=
 =?us-ascii?Q?iQ0QdX+2+zXnQCyuUhBfQKt82h0gpUt/ZgsgIPkyInBlII9I2go3bo98jDyv?=
 =?us-ascii?Q?JNb3mHnNHErkbFhlxR2RRqHTdJjo0CgoDhckawpn59z/DgritUWspE8LSuQX?=
 =?us-ascii?Q?vBKYb1/Jsy0nnkmJfRFxoaMaC8xDS2uhiapXuNZ6MY5Lhl5Ehw7bKYuLet1H?=
 =?us-ascii?Q?HibjhjcnydXyt+E4tY/cu+2OLP8uD6Y+LBVHeDUTmWrCPatGewNn6U4HHwF5?=
 =?us-ascii?Q?QJ64B+riKzTpium53d4helG+pNJStRqX68p17T1/gls6tsuENY1vDcP0bOtf?=
 =?us-ascii?Q?LqCF/olDWT+7W796i/thHWRp9rpDmxLYntC45Sg5bQhQmbsPyD/kZPhvypbd?=
 =?us-ascii?Q?Wo/Dgd11YEculkVmymVuLWaN3IQPs2CBhln8/8woZr3AvuVUKBD2pwrNIHXp?=
 =?us-ascii?Q?owKCtV5yE2AVk1jo0NKT8LXaXuXBr5gKZK8eNOu2CO3oBZ0iCzDc64rx3mvK?=
 =?us-ascii?Q?j8jQPwlaU+Rmi2G1tP18En95SeGS8/5l9C1E0NGLGgRFZz9ooZ+rL6oLqWj/?=
 =?us-ascii?Q?l1G3ssXk2N4rvrxbwQJfPwVj3su1GUdX1+yUsaDmVnfEmpuuPsqwMyjAdCQJ?=
 =?us-ascii?Q?v9iT4Nd7NdBIJf7mdbpEthYvLR0mOWFy/ZI2FkJlv0aULCtyHLeuKHivvZMF?=
 =?us-ascii?Q?aQPzSbzcyMAyS15AI/1Fj6b8NUXzcLsANnbroLp6a9zcmdm9gynn3tTbRSW0?=
 =?us-ascii?Q?vsIBY5XL/orKnaW4/A+jweNBInGCms1t9KRIy7pgzq2WwXIYKoHKMMF7bLwh?=
 =?us-ascii?Q?nV1JBdSZTq6UtrBN1HB2MQeUnngFr9lRr51746tsv6jU8/yTmXNuCXXXx4sz?=
 =?us-ascii?Q?rJZfWcTSx4hWKGp5SqPMa/B9lSAVtzQKOnfzeXlC6oF635n3qY+ufZ3Z7NTE?=
 =?us-ascii?Q?l811+Ww/bemuIOk8ZGHFPp5qb/XxiEiWgAwMOE1xNw+08jNrYXAdRMAiZHG9?=
 =?us-ascii?Q?MM/RvIcrkQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f5a6221-ffb4-4592-3c1b-08df51485f09
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:18:58.5367
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uESw8Dissodwo8g90ON6TnnIYoNYlyVl5T6nC9iBCGJk6dgJxUtGTw80m5JAj9VqyrWoiyCIBGWHhGIHztPqFXGJQjSCHdDlgtNttpnggac=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1178
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:19:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251895
Content-Type: text/plain; charset="utf-8"

ptest-summary (qemux86-64):
  PASSED: 35, SKIPPED: 3, FAILED: 0
  SKIPPED: libsoup-3.0/header-parsing-test.test
  SKIPPED: libsoup-3.0/http2-body-stream-test.test
  SKIPPED: libsoup-3.0/logger-test.test
  PASSED: libsoup-3.0/http2-test.test (skipped on riscv64 only)
  PASSED: libsoup-3.0/multithread-test.test (skipped on aarch64 only)

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-support/libsoup/libsoup_3.8.1.bb | 34 ++++++++-----------
 1 file changed, 14 insertions(+), 20 deletions(-)

diff --git a/meta/recipes-support/libsoup/libsoup_3.8.1.bb b/meta/recipes-s=
upport/libsoup/libsoup_3.8.1.bb
index c2af4d6632..d8dff58d87 100644
--- a/meta/recipes-support/libsoup/libsoup_3.8.1.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
@@ -46,28 +46,22 @@ GIDOCGEN_MESON_OPTION =3D 'docs'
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
+PTEST_SKIP_DIR =3D "${libexecdir}/installed-tests/libsoup-3.0"
+
+# The /header-parsing/param-list subtest aborts as
+# soup_header_parse_semi_param_list() returns one parameter instead of thr=
ee
+# for a header with invalid-UTF-8 extended (*=3D) parameters:
+# https://gitlab.gnome.org/GNOME/libsoup/-/work_items/560
+PTEST_SKIP[header-parsing-test] =3D "Aborts on invalid-UTF-8 extended para=
meters"
+# long-invalid-body-length and large_data exercise multi-GiB allocations
+PTEST_SKIP[logger-test] =3D "Killed by the OOM killer on memory-constraine=
d ptest machines"
+PTEST_SKIP[http2-body-stream-test] =3D "Killed by the OOM killer on memory=
-constrained ptest machines"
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
+PTEST_SKIP[http2-test] =3D "${@ptest_skip_if('riscv64', 'Aborts intermitte=
ntly during teardown on riscv64', d)}"
+PTEST_SKIP[multithread-test] =3D "${@ptest_skip_if('aarch64', 'Aborts inte=
rmittently during teardown on aarch64', d)}"
=20
 # When built without gnome support, libsoup will contain only one shared l=
ib
 # and will therefore become subject to renaming by debian.bbclass. Prevent
