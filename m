Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15995.1796649796406123892
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 05:23:16 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=XOYcKTnY;
 spf=pass (domain: est.tech, ip: 52.101.66.50, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=waOFS608TCO8ry1WoqZv+RpLdkPCuBaksIyMAWVi+LE90qKodpEj/3sI9DcYoiIwR4tu4rUv5M9vlPLjW/IQx5EzPtzjpjDE83AEXtDhyheS2hnbRTFThDiDTWuvNx/h/oFvgjindFjSD4HzT935I9RbEFjmoVuS5CMFB14G96VgHo0xHw5KH+9BncOzckSwt+0ea05jiqlEr5aqn5903ocBU6tQFC4rHQJvEvbTOchev4W09Y1uV7BcU8rHCaF0HKWrruQnJ733AA9Ljr5kxZADdQliPgiyG26Y6iK2ScBZo9OOfUcMcyCdh4T8KmBbVimMr++vgzgmbOX6/ZPbAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DhmAriqS/ISq21qgf+qrZlo1MSuCtPuxD4zLYJkvLNc=;
 b=bwoBtSeY2Qz+YBv4BD1rx+sC8t81KJqpILfChHKeAxIcenVr0YuhsJXqe6H0uwC6HbvdPdjKtyeMOFIOQyQj7Y998PfHmkjUThujHecJHYp86UpgbfRJfac8f8HLA7NjwExQbcMv1J4k4dGgujgNFYpbsSIY7WLO4eLBT4GJUI1XHkJVVRNApLe84kxhLLA5lN2t2HoffN/i0niUbdICqbwO1P7prFCBR4KkjK2FZ8d06582GcwwJaPeFBRWQELrE27QnmWpVGyoNUTd78HQ1jMMToXezxDwYRz4O0rRLgNI5AivNY3vSiEWIXaVCXwZv5N3iQ2Dlm8EoBiCLvhXLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DhmAriqS/ISq21qgf+qrZlo1MSuCtPuxD4zLYJkvLNc=;
 b=XOYcKTnYH0n+Ab8IzjeCTapxruF5CAQ8OxVtmQChY9ztgntb7Jn4QxORasJ1yCHh80PA8saqw9SmIqYjb116JgYkkt/uOQlkvfHzOvn7jMmZ79JnQSuS4nT8wGYWY2X7ZKc2VmpeLEbWWP4e230HfjpgNkuSjTw63JN1bUnjU4+qhV3tqYvYhV19qOM9vqIhTiJhLzgUB3BBNNtrx5qHLhXrMjPwK+keCQBcq1yugmeB1lHMaApzu/aPesd3MaEjhBWvSTnsizXLFjFNwz3ttT8OHAXlGfyQbtNCBdqbqQimPZQegmK+ObVDRFnx1TwB/igCUbXbPCPY6st1FRDgZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM7PPFFC3D2F303.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec
 2026 13:23:07 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:23:07 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/8] diffutils: drop patch skipping strip-trailing-cr test
Date: Mon,  7 Dec 2026 14:22:56 +0100
Message-ID: <20261207132301.12424-4-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
References: <20261207132301.12424-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0469.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a8::6) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM7PPFFC3D2F303:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7c8a504e-cb55-4c5d-bf75-e23c973bda5c
request-id: 26d6d305-0538-4ec1-8fec-08df54653b47
X-MS-Office365-Filtering-Correlation-Id: 26d6d305-0538-4ec1-8fec-08df54653b47
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|261009223027099003|22082099003|261028144727099003|261022115727099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261021123027099003|11063799006|260925021911599003|56012099006|260925021311599003|260925022911599003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Bq/rAoilx0Rbc1WPdeLEiw2VjlylqNDxM/RKsjhEyIaHIryNYvEOuouSY2QREB+mGh3M9rQapCS5AzRF+eTHHxEnWqzLvCq+sKEFq3BQ1BjMZNuO2Whf2CkK6fsVkwk2CsTPCqANmKe6/N41MRi/9ojlqccudLIGwAClodztb5ZLgLbPG74UaKY6qh0FpvFgUWPQ0nnWQ1jDB4b7s1moNHOw/HZkGaqp1dmyJEGs9zuCmxgTwYhiE/wZKY8a59F5QzJvlLrl47x0w3gGoJDrLYpzN4KZFwjW6PcS7SUdfJRTGWzcT5l5spVlJbr2m/0WHW6lITLeJ9oIxXlPsygdFpmdqb0YfYWL092P/M3V5PVoIJRog88/SeUzcP1JpQWngRVunw1H5kFqITjtwtiyQwDe3RbKuLopdipcmCgVN8+73Xqb0Hro6XAmmdWIR8lcGtpdBuQowGQrO9bA4EJUmaNJC3q7oSo7fMQ9dWeVi2x8C3+QPdvOixyEUpEQmnTgeHN9Qsx2UhJt9jRmFYdOEigYRd6dk9I8OYV5PcNizzAE4DzCloHJ6jmxTQeZGR66xihaduljVcjgD6nYR2dHoBOfTM1+BmSSLWyPcH7drIuxuP3ELBrJvbpU9/z5Be7dvq5kmzVmCvpyYj8X7PN9Vi03EDqxAxpBWi+1CGCjc3g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(261009223027099003)(22082099003)(261028144727099003)(261022115727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261021123027099003)(11063799006)(260925021911599003)(56012099006)(260925021311599003)(260925022911599003)(10067099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mIfw9YdVN5om6QGy4AwlBn2JaxXIEIL162l15Qm4BkpOc0W8icgYFLXxWyoX?=
 =?us-ascii?Q?EWHAVhQpmcwqmG/dn0ESUIEont4Q1+y8F3F/lKlT3u3WSyXyCgHuRLIeSMSv?=
 =?us-ascii?Q?RUHSZ77ieGhtx9yOT3WWWMXOpC40jlkAcuVy8gyJqiDEv2MWFhBy57g3JUNe?=
 =?us-ascii?Q?VfUZ0XmmjibTq/2E7BJUf0MHzq8tIhxQev5otQJYgOyZJpYD1dL3N5jaRkOz?=
 =?us-ascii?Q?sIjy99XHsk7wK2WE+6xU0UN73qD4++7g7Qm2s6pC8nOTc8oxSa6zzL0PpNoB?=
 =?us-ascii?Q?OZt6R542jJKU8NcT3l+J/j27w864vBFo9BwCqvy9OxA5fwhAHySQT+wn7ROd?=
 =?us-ascii?Q?LAPZwz7Op1hPsvRm1mcTVF2qvNMkoahX+H4fd8i11nb+aZPTAtge3+hjG1uP?=
 =?us-ascii?Q?oQDoG9SvTOrx9UvXeT1B/Ay+PNSKwjNg8+3yaXtltjsBLWVo9uy3EQaxL2IF?=
 =?us-ascii?Q?6XEBYFVNV2JXGDvUHvh7ou3DNQhMjsz85S7Tiyxl2EF0TanVX6T7ntM+jpa+?=
 =?us-ascii?Q?32Az0r6CznyotF7ixlJAaAcmPDyVQSnrXKj8eVtq0nBrpYt1rRb5XzDmK60s?=
 =?us-ascii?Q?+v1Ar11OW9O/Dy9JOLBIrRPOvq23xYGdeTwNNoeZQIcch6SWKp/fIZQ26OfN?=
 =?us-ascii?Q?/SZa95peX7zgpYoH8WAirDskdwht69DzRCrfI9WNB8TsB1JRtHA0WTaCTOXd?=
 =?us-ascii?Q?OyxplEC0zOR+BoGjnFJhZ7RlJ5WbG2pvLMSPpA7j4KW6RRGELY7d+4Rayb83?=
 =?us-ascii?Q?MJDc0ayodFI8XRP5cEM1eL7rrD1YAxsWk6fRIdjMhv9GddySuWYlZ2SPqCoG?=
 =?us-ascii?Q?3yuuZhtjHctV69N4rNA+hgtlwXuzjm4z0alwGD0WJzUA6obCTD7hPwBusqr2?=
 =?us-ascii?Q?6JqmkjcH8tGb7hmWko3qUcaaLAk6OIbfmuCSiGTvGBmhsAU4DFT+1t3Q5TPO?=
 =?us-ascii?Q?2pyB6yDlz6aMd5HGy3Fbg6v6pZp6J9WhwNN+tyhbkSrWbmH5OD3PT2zNVj3u?=
 =?us-ascii?Q?h/QYfGx+8PflZm98iN8Cf/h+aZ27wfPx0xixWv03Ge/uGqjPA8Vcicdsj2xm?=
 =?us-ascii?Q?hPjofASZYLltfmpf4BLsMMmJ3n6yoqYdDNbMcX6NLMCnAaRuRjgtK05YL0lt?=
 =?us-ascii?Q?H0WryErFGeKIgGOCQOo9LfV+tbpbes7N+oOXjPP1t1ZDeE71xsK1a69r9psb?=
 =?us-ascii?Q?oXjs8lYquk7DDUgijg8R7SWFm9ohUSR3IyekHnzuUTXdYIYfpJAF+CS7H36H?=
 =?us-ascii?Q?aomZOq2psX6XmRzKzxn8TMSj5CwNDEmnYVBigb1hkPyg3wChe04pqKZItSAQ?=
 =?us-ascii?Q?BuX0nUibgSX4VHVL1nMcdZt8S3E2Adxqlp6iqxMmZZc/siiQrSrqFl+nMYd8?=
 =?us-ascii?Q?LGG0g1L40BviugWth5nWxdHHYVj7NIFWqAeqMzL99eRDaaewEhhllPgbDMd7?=
 =?us-ascii?Q?CFkHHUlyvceuS/enH2U0EdVEbjXNibLl32m6REyQoM7wCO6Whq/N82ShXjif?=
 =?us-ascii?Q?qrjzcxN511wz1IU/rUx4gaRNPkAYOkmkI+5Z+ID9fWb/eRTo2F2yO5X/if0G?=
 =?us-ascii?Q?TWqMHUwrrDDMpd38pwCoLYBiElecrLc8k4XeuPaoOWW7BI6RNKxiu2RiOFJ6?=
 =?us-ascii?Q?mTfTylg40euJBhjA77+znogzAjvqLlmOJqBmnUp/ZSdmny2EW/6CkB+/yrIl?=
 =?us-ascii?Q?jArJHowOWGIz8JPNyy1JSy9DoQ4z8yCLfcMuyAG1bqbwGM+vukTwC7tyLrjn?=
 =?us-ascii?Q?xpCNYopcHqhfCKPvl4w40quFcd0BL0E=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 26d6d305-0538-4ec1-8fec-08df54653b47
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:23:07.4238
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m4FBiV/5/t8jueOcW5mEf2Umck8KZPS2kP3WKE6KZ3pxxWf8PUbCxYwUsqZO9vgHICS80BBFqli3CZCX+4X7wGw4cQp9Bh47XLEEO6QUYis=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PPFFC3D2F303
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 13:23:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252201
Content-Type: text/plain; charset="utf-8"

test checks require_valgrind_, which already skips it when
valgrind is not available

verified ith core-image-ptest-diffutils on qemux86-64, the test is
reported as SKIP.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...001-Skip-strip-trailing-cr-test-case.patch | 29 -------------------
 .../diffutils/diffutils_3.12.bb               |  1 -
 2 files changed, 30 deletions(-)
 delete mode 100644 meta/recipes-extended/diffutils/diffutils/0001-Skip-str=
ip-trailing-cr-test-case.patch

diff --git a/meta/recipes-extended/diffutils/diffutils/0001-Skip-strip-trai=
ling-cr-test-case.patch b/meta/recipes-extended/diffutils/diffutils/0001-Sk=
ip-strip-trailing-cr-test-case.patch
deleted file mode 100644
index 32793233f9..0000000000
--- a/meta/recipes-extended/diffutils/diffutils/0001-Skip-strip-trailing-cr=
-test-case.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From f31395c931bc633206eccfcfaaaa5d15021a3e86 Mon Sep 17 00:00:00 2001
-From: Peiran Hong <peiran.hong@windriver.com>
-Date: Thu, 5 Sep 2019 15:42:22 -0400
-Subject: [PATCH] Skip strip-trailing-cr test case
-
-Skip the test "strip-trailing-cr" since it requires valgrind to
-work, but valgrind is considered too heavy-weight for diffutils
-package.
-
-Upstream-Status: Inappropriate [embedded specific]
-
-Signed-off-by: Peiran Hong <peiran.hong@windriver.com>
-
----
- tests/Makefile.am | 1 -
- 1 file changed, 1 deletion(-)
-
-diff --git a/tests/Makefile.am b/tests/Makefile.am
-index 79bacfb..4adb4d7 100644
---- a/tests/Makefile.am
-+++ b/tests/Makefile.am
-@@ -22,7 +22,6 @@ TESTS =3D \
-   stdin \
-   strcoll-0-names \
-   filename-quoting \
--  strip-trailing-cr \
-   timezone \
-   colors \
-   y2038-vs-32bit
diff --git a/meta/recipes-extended/diffutils/diffutils_3.12.bb b/meta/recip=
es-extended/diffutils/diffutils_3.12.bb
index 5bf0540eab..0195e46aa3 100644
--- a/meta/recipes-extended/diffutils/diffutils_3.12.bb
+++ b/meta/recipes-extended/diffutils/diffutils_3.12.bb
@@ -5,7 +5,6 @@ require diffutils.inc
=20
 SRC_URI =3D "${GNU_MIRROR}/diffutils/diffutils-${PV}.tar.xz \
            file://run-ptest \
-           file://0001-Skip-strip-trailing-cr-test-case.patch \
            file://CVE-2026-53910-01.patch \
            file://CVE-2026-53910-02.patch \
            "
