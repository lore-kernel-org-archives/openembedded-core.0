Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14747.1796307541759927494
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 06:19:06 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=t9XrLSYk;
 spf=pass (domain: est.tech, ip: 52.101.70.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MwRTzwhUSlndCbJsd4GNE6m3ag1Ww4zEaAqp8x8KzxI3g/ZgNRHsdINruLz9vqecdY8wmJoV07MyqVwwu6mnmpuVLaytrxfXQFbAr319VF4uJ5H1PWDYGXzFYGLvsIPu37uzqnqG6ZcM2v/YW258g1xmUvJCiZUmh4koNttJ+4hzWACK6p+QTqMZiwyHWXVZSIOwt6ckqTnb012ZDjDN5KVPIG3T1p8+gCJnAWQP2l9ONxdmRg1R7pe0JCPNNu31CBpaWGzWZI09avUqTrm0r6f0QSIW6rwUfU4MCPoLTwx1RQXgkCTITrQIrRBCHQ5wJg89cmg9y+RLnHKl5KqjxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XIjOxHDrn1bd0rZ6G06ynO7nBkXj3TZv3Tc51acRg1g=;
 b=JIiYchVFSM+/1KF5KJKCL6ntzsngvBGdHsb93w2M1PGrLx4MQXCGVAkdOW+WcqJZGalQUpEKeM6yyXkjysmyAH0sqim6fy1ZrPJKKl+mv2IXpIK4BvbKNN/2Po+QRHSSA0FmuqQYT1bYeJgYsJW59uHYV9J/0PATKJw6rBqTgJa4pu+18CjK3TzPNmhbonUxTTdfBbWfNXxzy8Vd1MPB95+n5WkyMi+PjYtA3L4SP05dyU7H7R/R6jH9vFPyfXu5w+ImsXRsS73eDLDVrFf4jgXyYb8uneGh5mhL3aZOn9I0RN5v7saxo+HGBEz+6fdQduXP5RYsPCJsRJNLuvIk5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XIjOxHDrn1bd0rZ6G06ynO7nBkXj3TZv3Tc51acRg1g=;
 b=t9XrLSYkazYpw0BTzkgu9hx5hBhDHhlAdAn+uWzEps9IyNPL4YPQ2d5qk3WC9tFaDM58X2rPSRYhI8EhOQnn/HaM6R0JfLpI5uq9zK2Re4hgEGVfG2AfS9Q/8uaf73syl4D0xkUZpiEjtWX+/M6r2cR3iPk052E/Wf+V3OQpa/T4P9STWnv8XnThBr4+1xBcqeC+VBESOm05v9N3FLJeZ5Tk24rED1F4sYAfryEx3S9bwJlzh6gF3ade4HF6sDdcstxcALWAukOMEh48AwNCoOnoy2DqlP4mFJFtBYYxnqmEJDXEwZDxNZsP4NCxQ8t7rEBZlYz21dD9dvon/8XX/w==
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
 14:18:58 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/4] elfutils: use PTEST_SKIP for run-stackprof-system.sh
Date: Thu,  3 Dec 2026 15:18:48 +0100
Message-ID: <20261203141849.81105-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261203141849.81105-1-jaipaul.cheernam@est.tech>
References: <20261203141849.81105-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0279.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37a::18) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DBBP189MB1178:EE_
X-MS-Office365-Filtering-Correlation-Id: 8aec751a-3d01-445e-6210-08df51485df7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: cBJA30Eu45H1O+e9oewK/TCvq6gnYR+kr/GtqkhGI9rxyIgBGoshq4NyUHIB6UpppXlvYAjwva4yw54bLNFLFVAsTRa1T1KwR/S1pjNLjC5z4XjQQEIPu7buGqIL7PEIlM2QmycHJuQ94X/QXiRn302trrSQYdnOdaAh8IX54Kb+zGkYTKKq8VMA+3PN6N8aSyEEhC/D6yx5zTj8qQmcZbjuIVhueHvZIaum4ami+0I1eaIOwL9iHOdlJNCcYNWLw2SC8NdPrCvqg1YffmFk85NsP6F1leKOTm9gNSdT2yH23klD4AsA289/ASibO5l50y/ZvtqOjEB3A2s526U32AviiQvtkg1XfjK4Tw/pDSli4M1ujaJ0g5LaCZ+x7+CEDCErcxJGTKgmj5z45y55E46HWR+/w4LQDi9FICgZhEFL64BZGdX6AGmOatljGKdmAvEO2UX5DHyG+tOjWrYfPBdzrqSNhwwsg/UuDeEAgtgUZZWLjCbYUaCTshCYM66THIyYrsxyxiPgr6sUtxMiQdrskTsDzsGTMUbe6UdPuAN3dL15kZ4UXGBP0Y2H7BTMwBjIHuDGESVNAYgIPa56jog7+X9nvMWikFPMS0JQFCg/jk840rje4ymmJiUtvldozZqObY6Cp5fc4BEhkuPqdqXOo/rdL9ONkDdO75wvGbw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TzeoUrXnlREoFd0TfmYXg72zUGlGu/raN5Lnw/WYreBr51XIN9rB7E4JrqMu?=
 =?us-ascii?Q?46Xg2fZh7Ie37E8mk71BEAp0xSv6P97gW67lA9uvv55RRtvHBTCgYjREtdmT?=
 =?us-ascii?Q?rIg2Prs7mkP6bqOiuBOMDaJJSwiDfsKHcgHfqCTb1Wb65Fthric3pcuQ9z8P?=
 =?us-ascii?Q?1Gx4X8XX1XAZb5OkKgIj1sfuVQkkzxUR9M1YnMRFMaQB9CEwtPlcF8mOzDqs?=
 =?us-ascii?Q?xzrLgD4Dt2TNgQHAYipNb4nba2+dw0Zn69/woK+GouAhpaSVBrWADRyGbokd?=
 =?us-ascii?Q?QMW0leCuHtwL7PO1ICCA7oDNsn9X0OavWCYD1FgQ48oTR0SaFcSSr9w3Lqv7?=
 =?us-ascii?Q?gyRBswvs+lcswE6vpQaBKbesscYA8KQX68pavVCDZM0K5Lx0UfE17FpgTeyK?=
 =?us-ascii?Q?SgVz1mqGtKJTbwM6ztbtYef4CxiL8FUy0t+GSgLpLWAbHxufjjk3WOj/iHkq?=
 =?us-ascii?Q?BaTe6NkAAorDUNxBKVipe4omsy5LdQsjah8QWtkqm6GY6aGFLqmJHStvsDuw?=
 =?us-ascii?Q?5kPUTLjT/FKgRHesJHbNJso4rzQk1eGlMPX+hyBCi+tvqqvl+KPePR8bpqDe?=
 =?us-ascii?Q?FUV57NdUyr/lCN5ODgahb8GixL+zvTIq6/j3YdAn8VxwNlTMHqENptH/WH1I?=
 =?us-ascii?Q?LaZVSAsNIHtOMWwQ5fNBHklT4dx2zghKI/gIsrWENpGi8C9eBWZ4KJvQvXZq?=
 =?us-ascii?Q?L7vA+fMeJMoGU2kul/IplHUplU/wa1qj0crwNpIxftIqbjBNm4608eqScfGv?=
 =?us-ascii?Q?ZxqCO27O7WkpelLGEYePbIbT1uPz/Xc8qMOdVYSV8+VRkeY8ws5YSIwZtsdI?=
 =?us-ascii?Q?v5nqvCvg78Ex0nwqOkAmh1sQYBxQN8nV3dkJAwFBh9eas3eofDkJYvxjyZGZ?=
 =?us-ascii?Q?mlDhZA0mWp+YPZKCKdyRZwghTehq/VzZkC8OvMcOo/32StFGsqWq5YKzfY5p?=
 =?us-ascii?Q?CYnfFoPkgGYm4nra00Gz4sbFHGAoSLs/I0gT55JZI0nR46+2+g4qC7iaLx34?=
 =?us-ascii?Q?guKeIOGDydfUbDNX8xAuZyz5fD1802Xh8WsJTYzBgtQQIqUJs5Ykr+7ZYYDp?=
 =?us-ascii?Q?bWav27O1jLshdFyxl4HU5NTfBWh/V6lQahRJ4o1taxNQG3ptA0uE5js24ziy?=
 =?us-ascii?Q?pAflK0q4SGfsihZggsM7zavpNd6RB77Z8mOZgG7A3/NpMcJ3lA7hHe8Fwp3J?=
 =?us-ascii?Q?wFwsUDwLstS8HhKFav2bQ1lRKLOJO+sSF9iTBCnhcpH9JAchW7qfIo9JL7eC?=
 =?us-ascii?Q?VoEUB/q3iWrKJGAWHaW2qkoARo8iWRXJHZwPo47ZlmOkwB/9LLYMz/3Tpyu0?=
 =?us-ascii?Q?Yz3ixh+xSp8oFwFUaZzF/Fr+8kSDlPRLkO1NymSUGRuXE610Ock4jiwy3D9e?=
 =?us-ascii?Q?GiqgoxZuGz9Uq+sLRa2YQDNiG1INMApkNtO8FM+97qRHHERXPtfaiprsM4iQ?=
 =?us-ascii?Q?Xf7w8uLgwkp+mf5tuRvxbmdOG9ZJ+ropeJSZadZcAchtO4Vs5WhZYcEzZ26Q?=
 =?us-ascii?Q?MgPjz0m+ofjphEKiQvOckBdX1m2UiXCjz965d2up8qJPsvEJJOhuAx9HM3wp?=
 =?us-ascii?Q?onXcTLscYVq+erjYdHzSgyEIkg9EjD71EUtAMYMU2ITSHgVjBb6gx0oWQyw2?=
 =?us-ascii?Q?8O0R2s/LSzjgYy28lxESVd3ksJo9nUFzwukTqtp3KHEV3EqwsyZnPyKv+6de?=
 =?us-ascii?Q?318P13GgvzhQOXbypEZ+no7xz51qTaO6loT088h/65I3N+UDk7XHJeADpPdC?=
 =?us-ascii?Q?9ODB/4Czhw=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 8aec751a-3d01-445e-6210-08df51485df7
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:18:56.7163
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +oX32sdaN2MKD4fB4W4wiGXTw4kJWD9xK9C7tub7I025fFOP9EkmH5zYoXIz6kpS9WF3ImpnljxWAny7XuukenCRn7VDLPMEoSQ4RuKtjNk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1178
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:19:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251893
Content-Type: text/plain; charset="utf-8"

ptest-summary (qemux86-64):
  PASSED: 262, SKIPPED: 46, FAILED: 0
  SKIPPED: run-stackprof-system.sh
  SKIP run-stackprof-system.sh: Unreliable under qemu (PR34544)

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-devtools/elfutils/elfutils_0.197.bb | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipe=
s-devtools/elfutils/elfutils_0.197.bb
index 253e1a65f0..0b647ee050 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -66,8 +66,8 @@ PTEST_XFAILS ?=3D ""
 PTEST_XFAILS:append =3D "${@bb.utils.contains('DISTRO_FEATURES', 'ld-is-ll=
d', ' run-strip-strmerge.sh run-elflint-self.sh run-backtrace-data.sh run-r=
everse-sections-self.sh', '', d)}"
 PTEST_XFAILS:append:libc-musl =3D " run-large-elf-file.sh run-backtrace-da=
ta.sh run-backtrace-native.sh run-backtrace-native-core.sh run-stack-d-test=
.sh run-stack-i-test.sh run-stack-demangled-test.sh run-deleted.sh run-comp=
ress-test.sh"
=20
-ELFUTILS_PTEST_SKIP ?=3D ""
-ELFUTILS_PTEST_SKIP:append:qemuall =3D " run-stackprof-system.sh"
+PTEST_SKIP_DIR =3D "${PTEST_PATH}/tests"
+PTEST_SKIP[run-stackprof-system.sh] =3D "${@ptest_skip_if('qemuall', 'Unre=
liable under qemu (PR34544)', d)}"
=20
 do_install_ptest() {
 	# copy the files which needed by the cases
@@ -110,13 +110,6 @@ do_install_ptest() {
 	sed -i -e 's|@XFAIL_TESTS@|${PTEST_XFAILS}|' ${D}${PTEST_PATH}/run-ptest
 }
=20
-do_install_ptest:append() {
-	for t in ${ELFUTILS_PTEST_SKIP}; do
-		sed -i -e '\|stackprof-subr.sh|a echo "unreliable under qemu, skipping (=
PR34544)"; exit 77' \
-			${D}${PTEST_PATH}/tests/$t
-	done
-}
-
 EXTRA_OEMAKE:class-native =3D ""
 EXTRA_OEMAKE:class-nativesdk =3D ""
=20
