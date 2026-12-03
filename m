Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.1])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14747.1796307541759927494
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 06:19:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=vfF4YtwQ;
 spf=pass (domain: est.tech, ip: 52.101.70.1, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xNS5ZGQTD+O3Ypcq5KbglE4/STdbSaUP05fJla1IzxXmDRaeCB5IXLcHWpYtlYLX8qTmkK+OQNo9dvSlEVTTNrxRpb6ypIOe389AJFke4wSAKPPZIhGbklDnSgZpvQuXD6WYCFzSP5k0OV/2Npt8ZbquMSqXj4gKXpev+n2kmhFM4+VQKIGMwq0bslSngEK/eKeoQBAe/1iDjhTxJ8UzUK9tLlpSQBlRHypS0mRUBVFgS8ygi6HGCrhwbMW9IIrnXbiG3Spa6gY2Q0u3jRWWESNHj5QCMsFMP/Aq1/dDmC4RHzfmYc1PtHchWZAUABb7yRpalUR1VqYnSv7RzHc9Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K/xBlSRaWr0N0JKpJGvm2VaQc0/Ufz4Wrwny0z3I+fo=;
 b=QRXnPFIXyEBlCnKBRxPwZkHwofcDVk2RqGf6tMpacfI8j7Ul4ujSXjVUgypJVpj3vt++8XC/CmcmzuXzsww5BJucQD2K7dis7lyBwBTPwVJHPhDPL0TObKSX503cBj4iUw9XQJfxbesMUn4ya4240iPawo7HpdOVKY/hHW9XgTFZu1HsDADcE0RJJBPL/Pgt2z+nSh2/czVHbKmM88s3oHua6YdtqvWmeRJi7s+p4kSTvNCn4HmxivaH5mJaCfTEqUYejXnWNZw1jaHSyb5pPycerKehRKEUSKgP/yNWpnXW4xZWpNWNgsGr7f8uliXX1HOL75WQngk5xLfXA2sZtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K/xBlSRaWr0N0JKpJGvm2VaQc0/Ufz4Wrwny0z3I+fo=;
 b=vfF4YtwQLbW18CqeIQH4fGUbc+i42+uykWBvSEEK9CAFetTftnhqM+vRqxUumNYgO6idM8ciVDhUsT2u4+h++tRoGNLiWmFmZIDqkIwez4LDqE06EyPlTeKmtz66TI53T9qqg3Vq+Rz3a8lFzTb52AcoMedtItrJ31KlzHgfj9AGXFW8ZJXQteibq2XguAgyhxY3EbOEKleTPuWNBYCZQoMiO5ZcCnTlYFvoaDDhfC7TMXE1Uua94qveVPTs+8qCjKWFCUCdLkMb5Tm+UIf13kt1rNXR1Fo5KsIbA4/j4xoQR18uTwaqIxtisV/zeKO39pF/vpjVAiDCpiBBdQNNcg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DBBP189MB1178.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:1ec::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 14:18:58 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:18:58 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/4] ptest.bbclass: add PTEST_SKIP to skip individual tests
Date: Thu,  3 Dec 2026 15:18:46 +0100
Message-ID: <20261203141849.81105-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261203141849.81105-1-jaipaul.cheernam@est.tech>
References: <20261203141849.81105-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0368.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18e::13) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DBBP189MB1178:EE_
X-MS-Office365-Filtering-Correlation-Id: e4a55a25-91c2-43ef-b28a-08df51485c05
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: kfqHLgH7GS1Rl55+sU21TKDMaBD9FrO8l/G9usHs3cpl5PlbgbifguEDHbOjR0pPXQgUcx/UaRGfmcIowfvGm+Pr8F4Ja+q+gtuVqMAD71NCE1Ota5A9PumHa2ObEtFbhPsh+0HFg4OpSUjwjydfS3QLfq1VLcTdNxoHUcFBzaRQEqnRjss94mjSnWOp+0yRN/xsxkAHnYgLK2Jz+6zZvp8+sPtczHSTwbvNuOBV6kGz640HA8fV491qZ++U0/laPCsiJTVcxm6pQKvIB/YaeGSTtCEfRwIVqRQO1x2xqQWXCQa3/xguoMm3x3Nla/1V6Gba5qeFdrZQ4y30iMo3E5BTCZsyJYV7vsvmMCNzI9atV3JjBPJk6Qu8tFm5b09ik38LL2Y2FHHzSkMagUTv3PgKLh8I8kR5T+6LkiGZGtzZFHI071s7xheK3VFi/2i7akd093ZQQGgDqO7uhvfzjP1nUAvl1XHlEXs2xlXVE/egZUJWD42mDFmxSoYE3S6CMPGNpK1ua1tayDuprdsn/OLjQiPimy5koqE2aUg9g2A7qhOS/gxIfqJZ9wImOAYaK+xGWVtonODHwf5OPqsaPkJdaPLR4dE/GF3tzRj3wou7unSJa6FQnKsSW2ZBOZjYvjwAexXWfLIIvu2Xu8q0FZEsc8EFAAZCMITezvYH2Qg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?e3XpI9v3znIu2cfKcZ98qLfInjIkKO1cn4cTXe191MwSCT2Lg69VOqjqiWeP?=
 =?us-ascii?Q?ziJVTk9lMnvuciuf6q2bgOyWE3+Ln6LpsvAPI4+ugP6wfVrfQR/eG3SjVDxv?=
 =?us-ascii?Q?0kxW8JPLIfxw/jGsUleoKDjxFeSzkoWcgvJEXUatoZmGkeeVqxWQsIPRrxJH?=
 =?us-ascii?Q?EA8xnq3HS//w7FHOcXWUXowTGPvBitgCNutStyW1RZznAADaly1qSbSOXzhf?=
 =?us-ascii?Q?kgoelQWWR+hAaVjwPjWvDRl7td0I5wHn6wpekcknb441FlT/nCOhrxG6RI3/?=
 =?us-ascii?Q?rAJXp2CLCoDEbdGunieTFvC+jpUEOlrxKsRw6+Uu9l/oFaiAgZj0O4886DOz?=
 =?us-ascii?Q?mWlfGwoIDF3bBrzgPFLwJzXATcl/97WCo2b9EKaMF8uNSjUePdxb/6eHN0I/?=
 =?us-ascii?Q?NfID0Gn4Rg6aDwcWKo05rPPADx/dMQYiUbEnamsSIsyr79SC2aKI3mYc+uks?=
 =?us-ascii?Q?3btoGtVAtbR9XBPhG5dRm2+o3iWHwACk4GKI4ue1lpjylhqSN6wGrx1t7ICA?=
 =?us-ascii?Q?LaaD1LjXeNSXW/e2xv8kxK7PzD4kz689tzNPa3SdM7mLL/huvC6x4TBg0C5S?=
 =?us-ascii?Q?l9kOdaqYs3Q0vlmlWC7L60YPy2w6Z1U1oXu0ckUL0H6gab2GGF/oLB+XPyQ/?=
 =?us-ascii?Q?caY2pLRx2VTgbyj47A1SaheTrNtF5vwWJnKXx2PXldn45vS5N5Itz5u8QZNp?=
 =?us-ascii?Q?oG8UYwK/1GOs6YPh+UcQcaoQIqzx2FgkvzvY8StgFZJ2h0JAEhSpXwgwN69T?=
 =?us-ascii?Q?d7h+pHMbgjGXf0S6sjgmPCumKk6pqTkKIAJ8iayWYOyVq2NYW8GWc1Ou/mp1?=
 =?us-ascii?Q?V8xNw+kzDq5yFHH8/JcaQPXAbcIUKL3tUd0kLGC90OZJUag/yvgajppdGTXV?=
 =?us-ascii?Q?U1i0RFsBVLStjAr20jZvmd9cMHDFEHInSCYd7rSCUGNXYTEYD7YCtK4WQYM8?=
 =?us-ascii?Q?96hZOOQ4z9n2GfoIvDQ+xixdTbaKzK6eXjllqKLdPBo82s7b4mx96RHNSvn/?=
 =?us-ascii?Q?7LEyxSd2yL3i7U0FXX4zCGK7esPZThYoUnCgnMbpay1l7T+wZ+af3y9tGV02?=
 =?us-ascii?Q?09GI6Alr0JLkKw7wBicr2QxM/ubsujof+9w8bWAieX9CjWoXnsMtxMuXeTK2?=
 =?us-ascii?Q?iNYbexFG3LEO4Hma6m94KZ8x2Nh7/j7VNi1HN6zoZmQNNUU5DdtXSKkpvpfS?=
 =?us-ascii?Q?koYih8iiW74/xcYh3iybH13urZdnSaBRSLeytzaTeqNX6tHDGW5s+wY5vq8G?=
 =?us-ascii?Q?OFjXbvG752+k5rJviR5aMgodTby8BP4clVHZFqxlkR7ITrtld5tdUiUHHw8B?=
 =?us-ascii?Q?Nsu/uqUBv2nbl4tD41BaCFFZuovwYgcaOaO6QcIAB5vLAvV+FugjaGGdX0s/?=
 =?us-ascii?Q?2sF6DnEFMOhahdgSfFq1zlATkSpJwM6mQvAkK++ziw5XCm1SZQECTcQjZlyM?=
 =?us-ascii?Q?wd38Me/askUmOZ9I/hcLTJZV83sRV4OZKNmJkQYZRcvOuQXcWQUp7WA2qDCf?=
 =?us-ascii?Q?zft8rSOIY2I3IbRBLJLRSZpMHxgZdkmsxxodooXGSlD/aI1LrNTzv5PffdwP?=
 =?us-ascii?Q?HkF11t9lFQ8FPLSaOLKNW2NHPK2VgdoMTcZwEwXqDwBGAyWiQcZ2GZ5BBeqg?=
 =?us-ascii?Q?aUXBzTO0wp6wQPz85/jmSVUiREmyiANB0HmJW4rrPZWvdkqm1Hl4hiYZOABX?=
 =?us-ascii?Q?LXTNysqfpcb7rJ47x4wST9I3ZqrUJukfuKEfMYHJ6OTiRO6Bk/1TfLJ9DD7G?=
 =?us-ascii?Q?Kn3JbXALLA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: e4a55a25-91c2-43ef-b28a-08df51485c05
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:18:53.4533
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: avj6zBJgmftndQav8qZT20fpx4YDNNZn9lyOVncNKZrgGaWekWbS1WXh8EvjnQTEwggzF/SAeBcfzSqI/e9779wrHoDJa+j77yLzWHZq0lE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP189MB1178
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:19:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251891
Content-Type: text/plain; charset="utf-8"

Recipes each skip unreliable ptests their own way (sed loops, deleting
tests, patches). The reason is only a comment, and the skip silently
stops working when an upgrade renames the test.

PTEST_SKIP[<test>] =3D "<reason>" gives one way to do it: the test reports
SKIP with its reason, and a missing test fails the build.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/classes-recipe/ptest.bbclass | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/meta/classes-recipe/ptest.bbclass b/meta/classes-recipe/ptest.=
bbclass
index 0f80fbc1d8..1721d215e7 100644
--- a/meta/classes-recipe/ptest.bbclass
+++ b/meta/classes-recipe/ptest.bbclass
@@ -118,6 +118,47 @@ python ptest_update_alternatives() {
                 os.symlink(alt_target, os.path.join(ptest_bindir, alt_name=
))
 }
=20
+# PTEST_SKIP varflags name tests relative to PTEST_SKIP_DIR, with the
+# skip reason as value. Empty values mean no skip.
+#
+# Skipped tests are replaced with scripts exiting 77. Missing tests
+# are fatal. Supports skipping a directory also=20
+PTEST_SKIP_DIR ?=3D "${PTEST_PATH}"
+
+PACKAGE_PREPROCESS_FUNCS:append =3D "${@bb.utils.contains('PTEST_ENABLED',=
 '1', ' ptest_apply_skips', '', d)}"
+
+def ptest_skip_if(override, reason, d):
+    return reason if override in d.getVar('OVERRIDES').split(':') else ''
+
+def ptest_skip_entries(d):
+    flags =3D d.getVarFlags('PTEST_SKIP') or {}
+    return [(t, d.getVarFlag('PTEST_SKIP', t)) for t in sorted(flags) if d=
.getVarFlag('PTEST_SKIP', t)]
+
+# Entries are dynamic varflags, so hash them via PTEST_SKIP_SIGNATURE (set=
 below)
+ptest_apply_skips[vardeps] +=3D "PTEST_SKIP_SIGNATURE PTEST_SKIP_DIR"
+
+python ptest_apply_skips() {
+    import shlex
+    skip_dir =3D d.getVar('PKGD') + d.getVar('PTEST_SKIP_DIR')
+    for test, reason in ptest_skip_entries(d):
+        path =3D os.path.join(skip_dir, test)
+        if os.path.isdir(path):
+            files =3D [os.path.join(root, f) for root, _, names in os.walk=
(path) for f in names
+                     if not os.path.islink(os.path.join(root, f))]
+            if not files:
+                bb.fatal("PTEST_SKIP: directory %s contains no files" % te=
st)
+            bb.note("PTEST_SKIP: %s is a directory, skipping all %d files =
in it" % (test, len(files)))
+        elif os.path.isfile(path):
+            files =3D [path]
+        else:
+            bb.fatal("PTEST_SKIP: %s not found in %s" % (test, d.getVar('P=
TEST_SKIP_DIR')))
+        for file in files:
+            name =3D os.path.relpath(file, skip_dir)
+            with open(file, 'w') as f:
+                f.write('#!/bin/sh\necho %s >&2\nexit 77\n' % shlex.quote(=
"SKIP %s: %s" % (name, reason)))
+            bb.note("PTEST_SKIP: skipping %s (%s)" % (name, reason))
+}
+
 do_configure_ptest_base[dirs] =3D "${B}"
 do_compile_ptest_base[dirs] =3D "${B}"
 do_install_ptest_base[dirs] =3D "${B}"
@@ -136,6 +177,8 @@ python () {
     if not(d.getVar('PTEST_ENABLED') =3D=3D "1"):
         for i in ['do_configure_ptest_base', 'do_compile_ptest_base', 'do_=
install_ptest_base']:
             bb.build.deltask(i, d)
+
+    d.setVar('PTEST_SKIP_SIGNATURE', ' '.join('%s=3D%s' % e for e in ptest=
_skip_entries(d)))
 }
=20
 QARECIPETEST[missing-ptest] =3D "package_qa_check_missing_ptest"
