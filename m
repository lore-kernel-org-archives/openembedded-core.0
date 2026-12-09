Received: from MA0PR01CU012.outbound.protection.outlook.com (MA0PR01CU012.outbound.protection.outlook.com [40.107.57.8])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9088.1796820511983325337
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 04:48:32 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bmwtechworks.in header.s=selector1 header.b=2URVMqPC;
 spf=pass (domain: bmwtechworks.in, ip: 40.107.57.8, mailfrom: upstream_ip-am@bmwtechworks.in)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oUZgD+bG+0tLHp4v12Zyjh1fPOVM39DZ8Jgm/KrTDVKh/r1WXzdFa4fqsWyOoQbr+itTEaSs5xrGcb3PsTjNCr2ZzKZwqmi6w1/LszOm2izcBdmaRB2vcBBwgIfkj21s+euJkRzMcJqBCwiqXqV9yUq6gTIPc8ckLIUhFRBUTFyhyzctvHmxWq85mMVGQA3E5gNLUWnZSyXcMqAPOIqUmtiiQ0EPnReOJecSzGCvu4LgWK0ocAcq8NZywKw24rzHp9BgOoWa3/t+YpHnUTkI4ZTtYPAlIb694FiDijknX2gYIIxLSUm06trKec6pqLAVB4PtJ8UCZVXnpCxRyPDN2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u0rdtFgf0mXsKzM6hbnYwRf/tHbaKTFjSLEKSrB9At0=;
 b=f4M2iQB7gWfk2KRGiu6qQFjL9pQEvPl/vlsyoN6SHaX+TL/rS8VC6jjEPfw00Vn6oPP5ZaTmUeLZd4D7TNIzT4Kiz7pL7fwEE8HRkLVBTzx7poHzmXVKjqkcYLMVBYrgCzCUHbyijH/PrPNUUDe5NSP8jybuyNkvqMtzevDPPsGIja+dLkRoPZVlJfsCLMKAPVf9i17JxU5YH4XU33TXug2gcdjMO1OyrvAB4TXN8svlSgNvHqlCxosj+mb6pJtMbliG+CL7AgPEJPHcbD96uZR/1P0NB5GtTmWDg8KJMSBECQlYNwknue8oHl2dFrmAosw+0C36v0XIYStnIvIo0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bmwtechworks.in; dmarc=pass action=none
 header.from=bmwtechworks.in; dkim=pass header.d=bmwtechworks.in; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bmwtechworks.in;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u0rdtFgf0mXsKzM6hbnYwRf/tHbaKTFjSLEKSrB9At0=;
 b=2URVMqPCwHsosI25s6L6dJt78pLtl9OZLCn7Pz3sTEfUU7HlQbs3Ay2im679YP4onwzkt53fRVbLPyYDVgODfsJNxe6VPcJNTdRJSww91jmBakqQKXwJOTtWlmn12S4E38foWFwu2JWNaAxtuhkvd3JdVsEFPdKHNK5WlEifBqg3uAcLODsfgoiKzxhnfJh4nxbaE8r+keKpsbguqJDBbFKgp+ImXhIgm8vejlkqXgeZGkJIAxgA8SoB8t/REEapG6sml5oYRyum/gGm+XSZ+D6PRrxI1qsIp1S0jPcOup9+8x/WwzhDglcw20MhPr79Jbgzp/RlDmYhvsdqwHjyMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bmwtechworks.in;
Received: from PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM (2603:1096:c04:1::e1)
 by PN0P287MB1154.INDP287.PROD.OUTLOOK.COM (2603:1096:c01:142::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 12:48:24 +0000
Received: from PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM
 ([fe80::7b16:4091:d0cd:58ea]) by PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM
 ([fe80::7b16:4091:d0cd:58ea%8]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 12:48:24 +0000
From: AshishKumar Mishra <UpStream_IP-AM@bmwtechworks.in>
To: openembedded-core@lists.openembedded.org
CC: AshishKumar Mishra <ashishkumar.mishra@bti.bmwgroup.com>
Subject: [PATCH] vex: fix "same package twice" error after an interrupted build
Date: Wed,  9 Dec 2026 12:48:13 +0000
Message-ID: <20261209124813.3390305-1-UpStream_IP-AM@bmwtechworks.in>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: PN5PR01CA0019.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:25e::11) To PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c04:1::e1)
Return-Path: UpStream_IP-AM@bmwtechworks.in
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PN3PPFF42E67540:EE_|PN0P287MB1154:EE_
X-MS-Office365-Filtering-Correlation-Id: f053293e-45f2-42a1-1652-08df55f2b66f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|1800799024|376014|366016|23010399003|18002099003|10067099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261022115727099003|261026121527099003|261026140227099003|55112099003|11063799006|5023799004|261028144727099003|56012099006|38350700014|261102123227099003;
X-Microsoft-Antispam-Message-Info: dLK45lI+m0iK8ITHmNjvn/l1GIwkQR1l/bOtPSjQUZWbq1l8D5u7kPCcXoTdTA2puFWF9LYVyq9iUVYFIAqhditdRLatYQQdj/xAJznxOjFSctfaqzKWb5yf/uPGQMk8jPF1/upOR+d1dozd3zU1GF0Vh3U9WXKJ5ShD5HuqbuSGltsICVca+tykrjs7bPtWkDzLdbuGYIyeS6s8+CPE1NW25pedhFuyhPPm2isem+ZDQ+LDhXgDdOUFq9oC56nG7H1z6uQrNdwHiDNClHklJKRe1e5KQ+ipS9Ec9P2bkj7+D2fFZ9tUuOvizbfH7NoqYnjxNmUgmXw8uwtv64JwLHFVVcqDWwoArIxAhJZs9y4h79BJZxpSsr66iQQwZw5VF7HtGc6o6tFP+EJ+wIvEdSZ2wzMu6UNyHMBZA18/yRiFE2PAKBI8FcSr0IoURjzOOvdvSKkQS1FANZKntdlJJwaD9PViaaHdofg1nCxqzkWD9cpPxoV1suLYu7lzAEb1o5rkOF2IJeRXs1qxtlSEaKxXs77Fdp/pMnksaVPBGljG4ehc5P3LiFHm98wecg5sphjU6EZZ7kJFHzyIbgt7s+d1Bvoj3sVOAqG7puSbmPhGMiPBdFOWgNooKfrtJri/0VLYNc7rw1NYnL2/0YP55nyTCy2ftbQFikPC9dIoJzcxCmU5bxo8+7sbb0V05p3Snu3nVlFoTP9p1vuuf4iCkQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(1800799024)(376014)(366016)(23010399003)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026140227099003)(55112099003)(11063799006)(5023799004)(261028144727099003)(56012099006)(38350700014)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?IKX+cmjtYwSthM/e3JTZs/5xnOnRfAhXxchMVW6PQAH/5HjjnKNGLzA+rpyw?=
 =?us-ascii?Q?a3Bmi4L11VA92c8cgMsHlrQGk9WyHpWnEJ3/p4U7P4dtHT9I4aKQlxKFLxu7?=
 =?us-ascii?Q?LP4rOOwCj9Z+tflm6+cYXmYkYvVSUGAaM5wH5Sj7Ye2fvSQbpoHs9CHIbbOY?=
 =?us-ascii?Q?zTYT8H3X0zJUaeFERBYNdQrgI9qUZoKgikPyQymmAEc0QmgkgxvJoMncmSGb?=
 =?us-ascii?Q?seV6f//hzdT6Re+HLGGpx3lQP849sc9LpmjihQWDC2AQg4L5OTGlvYHAu/V/?=
 =?us-ascii?Q?uUglRd04fcwXQlYFy4xc6wll725DN6xqxNUC3su5IJddZXdwXCpop0jV4OQH?=
 =?us-ascii?Q?0zDj5AI3BTve/IH5uSGq6Szq1JkgpccccgZTPprR4L5kKJDykY+c+AyIiABO?=
 =?us-ascii?Q?gx3qTMMtDChxLrioisj1LZtQh15VxsK4ltb9/tzwzs4ke5BMI8aPO3hrj+bP?=
 =?us-ascii?Q?N5/KYxyfMT/nKHrSwqBmc4T9jcwW6I5Y8n8mg9XGQGkK0vDV88aDRVp0uQIX?=
 =?us-ascii?Q?ik9fcIOpbW/+2cavfSRAkdKab0F+RjxKiQKmMilgHwt7inBY5GA9RvYxdDEK?=
 =?us-ascii?Q?w2OkFeQZPllhqbgzY2Zu3bgyNCi3JQOaxew7dT4E89fcO5FvuBBEScZ5NnZc?=
 =?us-ascii?Q?n5rSbYdk7XegkAJzPAQbsBc4UBCJVyaqnBF66Yd5zjPs8MO+J1AKdK8MiV0/?=
 =?us-ascii?Q?CQnj6lgAPGKPscOrjSenCqjyAP5NeBNa2K8R6pSJ8FrGPZu6Nw/N6DDM0Kj7?=
 =?us-ascii?Q?CM7kD7yBGWH4blMXGzR4FvDCE3+I3e/QAqWEuln/TrEal3N/ZDlaoC7UkYMt?=
 =?us-ascii?Q?YKkyICPtVHym6anvfXDw1njttuMHW+kUy3mXkQpkJKDBpw4LnMN7vwakutNw?=
 =?us-ascii?Q?3jp5a2EYsucjy7OGIKDqDnOibmpV+yQ4Q+0iSFclbh3wGSSm+7u3MMWtCRZO?=
 =?us-ascii?Q?hEeV3r1TdDCYLFs+SUDzBfjHCXDqTFRYA/TsrbM6Owxw+wubNZBpTIBmoRYN?=
 =?us-ascii?Q?QoDdOQ/y3hq+ubU2lkLiLBlrxBTacYJeaTUUQ+spZfr8/mHsOKw7S9IhX/C/?=
 =?us-ascii?Q?yE14839mQr/keZ34lfcGkdkKFIDX0nHA5CTbHs9+8Q1NWw5xGg7FIflWS/Yp?=
 =?us-ascii?Q?31PcmzFY30ZmxrghXxv8W5jRGjhexBIbAxV+24gGGys0Gz+fKkOyeAwBeVJy?=
 =?us-ascii?Q?nxQyg+R1s+lKMPGwqOPdMrTq6tZO6Uo3YMw1KpskryIzp9qSB/P+x98bBvxG?=
 =?us-ascii?Q?uy1gHqnyJfKN2/7j4gOQIsmGaDmZHk60kTxDqocOS0HeG7tUGcCUcYLuYTPE?=
 =?us-ascii?Q?LuaYZKlvYksxWkOd9LTvglG+yguHpM3/aKFft9LL3qN461+Q+6mCIlGsO3U1?=
 =?us-ascii?Q?Uw7DrRe42mytPSftUi7D2B4+a7GguzVmPhP4vbmA5+ucKAk0WlG6cJ/H+8em?=
 =?us-ascii?Q?MjuxuSnvbdnmW+Re8iNVzhfgl342fnLLHVHMOeLlvIKsOC83KS2ddwSj1A0j?=
 =?us-ascii?Q?tw1L2qYntp7K/ARlY8FsU/9aVxmeewwaRMRX54PAG4/bmbLG0QLnnqRoIh4R?=
 =?us-ascii?Q?LiOc932EdjQubahbmrPlGguIRtRYz3zENsaC8ZrJDV4DHuzIDYcGoTaWAHyg?=
 =?us-ascii?Q?ntIU6a2iju1OsuR+hTZRqCjiRqo9be+pDjrVAGgx3of0Al48nca34ZHkb9EF?=
 =?us-ascii?Q?ZR8mzswrxNfX1Py5PjXklW6+P9BjXSbLwDGMpgz8m2L8O9HSGvcctdhROBz8?=
 =?us-ascii?Q?p+uFv9MTGterAxr/1wy18IKDp+elYkY=3D?=
X-OriginatorOrg: bmwtechworks.in
X-MS-Exchange-CrossTenant-Network-Message-Id: f053293e-45f2-42a1-1652-08df55f2b66f
X-MS-Exchange-CrossTenant-AuthSource: PN3PPFF42E67540.INDP287.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:48:24.4494
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 970fa6fd-1031-4cc6-8c56-488f3c61cd05
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nNdfX2n1poSc2uwnSYUuZD2R9dZDyLAdJa3xn85OHDhI/kHehDh5BBxQ19n4O0FLP3+1GdZtJmHnYrHh5HHq7HIIfLes6uuJ+iP2g+/IVRY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN0P287MB1154
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 13:14:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252387
Content-Type: text/plain; charset="utf-8"

From: AshishKumar Mishra <ashishkumar.mishra@bti.bmwgroup.com>

do_generate_vex appends the path of each recipe's CVE JSON file to
cve-summary-index.txt. The index is deleted by vex_cleanup, which runs
on bb.event.BuildCompleted, so a build that is killed or interrupted
(e.g. host shutdown) leaves it behind.

The next build appends to the stale index, so any recipe whose
do_generate_vex runs again is listed twice. This causes "Error adding
the same package <PN> twice" for each repeat and BitBake exits with an
error, although all tasks succeeded and the images are fine.

Merge each recipe JSON file only once, and skip blank lines
A repeated path refers to the same, overwritten file, so nothing is lost
A different file claiming the same package name is still reported

Signed-off-by: AshishKumar Mishra <ashishkumar.mishra@bti.bmwgroup.com>
---
 meta/classes/vex.bbclass | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/meta/classes/vex.bbclass b/meta/classes/vex.bbclass
index b4f78a5d49..c5110fe6e5 100644
--- a/meta/classes/vex.bbclass
+++ b/meta/classes/vex.bbclass
@@ -86,13 +86,20 @@ def generate_json_report(d, out_path, link_path):
         bb.note("Generating JSON CVE summary")
         index_file =3D d.getVar("CVE_CHECK_SUMMARY_INDEX_PATH")
         summary =3D {"version":"1", "package": []}
-        with open(index_file) as f:
-            filename =3D f.readline()
-            while filename:
-                with open(filename.rstrip()) as j:
-                    data =3D json.load(j)
-                    cve_check_merge_jsons(summary, data)
-                filename =3D f.readline()
+
+        # The index lists one CVE fragment file per line and is append-onl=
y.
+        # After an interrupted build the same fragment can be listed more
+        # than once, so merge each fragment only once.
+        merged_fragments =3D set()
+        with open(index_file) as index:
+            for line in index:
+                fragment_path =3D line.rstrip()
+                if not fragment_path or fragment_path in merged_fragments:
+                    continue
+                merged_fragments.add(fragment_path)
+
+                with open(fragment_path) as fragment:
+                    cve_check_merge_jsons(summary, json.load(fragment))
=20
         summary["package"].sort(key=3Dlambda d: d['name'])
=20
--=20
2.43.0

