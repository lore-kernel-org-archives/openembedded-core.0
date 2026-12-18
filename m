Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.17])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14623.1797613413439980533
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 09:03:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=DHKkH1hg;
 spf=pass (domain: est.tech, ip: 52.101.69.17, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lUxfYkB+K5REVcSD9mNoTfupg1QXsOe9H8KQIWtVy8pw6ePxqbf2sn6fuyeHC1fph2TOqt3b8moEMIRQ31eRm9uBmww2S8L7hsvulDjzE8SeBdnxn/hPc7RpVyVASPpIpkkk4ki11mL3WW/mAvvr/Ce/T2wK0N8IVJRsFPipsMDH/gLJLGfPexdq0W2zmYYKv29OIZl7Ez9jNhMaZo6ei6B8mY1NFg/Tfc+Wr1HRTJDx6pRcAGB84oB8/CqN6o86MwbbSSsqr5aIQEu+kU5jjFWGfXHtLSgzhhxE8/KMkJNHXXiQiUnq7WD7yDrMgdpLbBcPUrN2mw0RnsyRuRzC8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IeH57HYDR1ExI2lI7t7ShNsKh0Rzx9Schco/9QSwQnc=;
 b=ImJpa0bOQcS6RgflJY/vSXsaGu2U2tO9jpUs8ap2JhOhDKCLexgAIApdH1+Fsbu2V4IeN9eN8ipYzA273Z0eXdqipp+/Rb9TQ3TDHCutQX1DdPsWsieB34nbDF9wp8FArUC8vGA2ZAfZO/5PDp0KswmISOb1Zy8yUuh5CJk3dr/pvV4wj8ZOlvYwaQISMlfqvuO7iCvCSOgpPPQXNr158ECsS7tGsCeBg1r/H/lwnyslBmKhkWoDHem/1PdL47VKRAzcPFH/91Htq3EbpoDJzJgsDUs6CI1WpUk5FTn9PIyBIPK9YNKfDJT+h+MNK3RAybcPifIg1y2WA49ihI1Yow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IeH57HYDR1ExI2lI7t7ShNsKh0Rzx9Schco/9QSwQnc=;
 b=DHKkH1hgJMMOcPgun3vhVIabjrysxH88mylkr2G7MvtgTAWNjZtzeLpgeIRK0EG/Ui/HU3vkws9l9TgWdkwTq158jHpdvviV1RZw/g9FbEre6hBlkly0xNr0WMuguvL/1+TdNv5GXNTW4KEv9dZ1Qqg1IYNpBsARL/XqxS0gSZLROPzRoP3aezdirj5Qj8CQ3WIvrTpLkA82cCttDKRhG6rkBLH1BjasbwsMpzZsioH9x9RaGRjNrHQ6dyHVIh7pAFOj5IrXR1tbmzTBBAZguZCJ55TIs7BrXkQS6ku7OKLACmBl1nhyFfOk+Lt86X1vkF4BFQ+YxgfRpzGTP31UMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AM4P189MB3689.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 17:03:29 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:03:29 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/2] bind: upgrade 9.20.31 -> 9.20.32
Date: Fri, 18 Dec 2026 18:03:24 +0100
Message-ID: <20261218170325.60107-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218170325.60107-1-jaipaul.cheernam@est.tech>
References: <20261218170325.60107-1-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0275.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:195::10) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AM4P189MB3689:EE_
X-MS-PublicTrafficType: Email
client-request-id: 67a6d0e5-baf2-4843-8b57-7aab8f500532
request-id: 8a5bd68e-9945-4f49-e17e-08df5d28d6a4
X-MS-Office365-Filtering-Correlation-Id: 8a5bd68e-9945-4f49-e17e-08df5d28d6a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261102123227099003|10067099003|260925021911599003|260925021311599003|56012099006|260925022911599003|261028144727099003|261009223327099003|261009223027099003|261009220027099003|261009221227099003|261009221727099003|261022113327099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|6133799003|12006099003|5023799004|11063799006|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: fK6CDRlLAwTSO5U70dbxNUaTHn3WsaqxRH8ZDBHWOygwvjGlJHHlX4yML3KwkWj+D38xzsIrn5vp5Z1+SbbG5ZM6k9+1tBeYUfLm+HaqD3OIISxYcTGYaRnBi16OhhuoNtyYv3SlmiJsAG6vVOy0eNhC1HEE35lQyqoA61ooK9VFIBsTnquSgLMOd6UIt55gwmA+Sp6tYx7om6rqcXuzm8ejbBXaTjGWSTgbwF1rRUVp2KmaGrs/gmJsXbOdyziDDgeWzEmQyCQOwHR/B2YHvHxKbxjWexoSZMGuFYTGeIwJ9n2E+TJ/qFD7d4kZAEUbURULrM1zbonMrIb09cKETtIhkomfmUTBkW9uFF6TYnRI5GSiOVlV3Hq1/ITGklnfRagGJDaYBlSfqremgFuR8ZRdzgpOjxgkClNF5ebfRwko/GM/vHAWranemFq4Jnwp36Ge+By02CMME7Hb/4Q9MrRpg4TFIESIu8NFfHcIIuOR2bJr4TItqAKCQyfBw9Cfm87Yq1DClLa78dqVU7voM0gq1mxUw+QhiNENkHtTG4AsrupW4MHET0Mw6uC/JaK0zqZurZj+QkFq/TseJIiknbBO5IwoPnBTuLFA25bVfm4IUSrVBijJ74USKXf1IXlP
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(260925021911599003)(260925021311599003)(56012099006)(260925022911599003)(261028144727099003)(261009223327099003)(261009223027099003)(261009220027099003)(261009221227099003)(261009221727099003)(261022113327099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(6133799003)(12006099003)(5023799004)(11063799006)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FJrY+B2VbWxy5m/z05y4EAlPu6kjv9SCzeprYgTC1ZdWeESSlpws8QCTU6ib?=
 =?us-ascii?Q?M9AMAOlxo4zXXkHE0v1WL+gifrm53ZAo5rEgttBD7EY5XTgj0fanRWBcCWLV?=
 =?us-ascii?Q?3HpStVtiUyEX3/5WKocDleFI4plGtVnj1McKz5wJjOEnzvexct5XabtwC9rt?=
 =?us-ascii?Q?MR93VPoelPL4/QAIjN4dCav1f6uE4t3z73h6RsXkZ5/BwJPY2sVlBxdaKd+h?=
 =?us-ascii?Q?IHpLZDIoS+jDMrdDw/CsQ6E50VQw1rDjRmdCGMOGDNRXCyEHvHE8ki9ydoUO?=
 =?us-ascii?Q?1ULp50LYFgK4iTfQOAb7K2P1QYCUtWkUH/pBNoeIfvjhiUmaohNn5OaFyHPj?=
 =?us-ascii?Q?jogeJDL+LnNxhNXjxjvKmSn4HVbwwBc5jnQ8Fo1IE7Jd3tgNB7xu6pVcgiTK?=
 =?us-ascii?Q?C2TvUjHc2qk/vurHwpKYanKJwvR7Y0WDB/kap32qA9iJl5rq3XRxjHD/GUNh?=
 =?us-ascii?Q?kwbTFjr0/WnLMev4DQHZfpVOD6FE5PM4u21K0uSG7ljke313YuA1gBFdBdm8?=
 =?us-ascii?Q?6yA6Tj+ScjNSOXglYm1sdTYJloeagMaF01mQbvfy91bHx17SYPyJ2QJc6nKL?=
 =?us-ascii?Q?4c5atuEv4VY7QxTk5TeUolY1MuAbqsQzrWXiMVMzzV63hnQw2Qol88r924sZ?=
 =?us-ascii?Q?KPzUDhfzlW7/qmqQ+rg+6XmabiZJWT1E+cit7xK+aC1t6UlkS/1q5fsM1HzX?=
 =?us-ascii?Q?ZruW3crWxOPYixbWn5uGihXUXX5zUZmEDRhN/XMb7ilsy4fTwVvu5QEHPnPl?=
 =?us-ascii?Q?860OQb+Dhi3u8bYQizE0gsqAD7OetlKHq0DE74z7VzwAPQ2s1tUwkToKQSJJ?=
 =?us-ascii?Q?stZDhLO6jsHGxgCYE5diG/XYlQoL9oCb3ZcRORafVzO21xXJjoG4aktqsdJm?=
 =?us-ascii?Q?KccdMIOp90S0tq8ZB+1t27yob81ij5lixbK5RWKEm3voo1kDdoGvy0z84Do4?=
 =?us-ascii?Q?txG9Vztb9Uc+uziMtRNHNz5bJRSLYbuzKDh9BQf1c4gSLC4xnEHWhXuGsctx?=
 =?us-ascii?Q?8UnkPAjIvDpj1VNWvFQQA3p/ODR/GLA4yOTN7WI8SKaf7wdxGCKu1vLvo7JA?=
 =?us-ascii?Q?DF00IhBGJFOw7iprupLYCSxnLBjwpQqesIbDvqTpQ/26Q8O5gc6HCr6fSWmZ?=
 =?us-ascii?Q?AnpSKkMqujn3u7WWLuv/juMRSGNBC04eQL8TtFAptC5vTta97mFtPD0oN2CS?=
 =?us-ascii?Q?3RANN7XIqOiyssKJJ8RnfdoEtyRYCtzumSXo7EiNAa08TJpGxWmbDXHqnxqF?=
 =?us-ascii?Q?g8ItM+FXtob31+Qj6IBIikZhnT3puA2QMyORJh1HVA4b9VSO7/cqi6Hx8KIO?=
 =?us-ascii?Q?1Tu+Fo4RT1mtP7/mDPp+269CdemEkkk3XOV4j1kFf+VqaeCOaVUWmc40+9O5?=
 =?us-ascii?Q?2xjNXfEqB2Rxa2ZDWDzhrPB42cgGTWCjh4E9qTg9ORjJZAstIL+0V4PG9Kxh?=
 =?us-ascii?Q?lrfWQlUqDrsFw9QctUH2Mc4gj4ami2kfOMd/zss3SPEoZ4fLpZlC4fUXKnKV?=
 =?us-ascii?Q?XrkLpShxB7HeFSrSOC3oDIf+yWCh1lQ5W29iF+5Fw3uBAQfUBpBebmSMurya?=
 =?us-ascii?Q?bluXH0dMcsHHTWhR/X53jD7JlJpVAjPqhhEN/X9zEd3pYbR9yJMeQpBV36SD?=
 =?us-ascii?Q?tybDloM1mK76e599F5tzkRpRdoIkZVY8ZOrjLEbcW/tWN/s+iHVWK0GZY1MQ?=
 =?us-ascii?Q?g3d7zLAuoakdPCawqeD/IpIFKGaa9bZPahkVMu1WlclwahyVLg47gbwN2nBk?=
 =?us-ascii?Q?0C3Pjq9ZbQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a5bd68e-9945-4f49-e17e-08df5d28d6a4
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:03:29.2234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A6sN13PoPv89cugaLe6Zh/4tIDrK39zddnkO0ngSk1TVN7pR1cFN1blsdfrXFZDKhke3wgdYRAWl62WtpaZFNKfU08eH+Nqdb8FGYe1zFkY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM4P189MB3689
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 17:03:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253326

BIND 9.20.32
------------

Removed Features
~~~~~~~~~~~~~~~~

- Remove legacy special handling for SIG, NXT, and KEY records.
  ``4766c9fdd2``

  BIND no longer applies legacy :rfc:`2535` handling to the obsolete
  `SIG`, `NXT` and `KEY` record types; they are now served as plain zone
  data. Zones with both a `CNAME` and a `KEY` and or `NXT` at the same
  name =E2=80=94 invalid under :rfc:`2181` =E2=80=94 will now fail to load =
and must be
  corrected. :gl:`#6007` :gl:`!13088`

Feature Changes
~~~~~~~~~~~~~~~

- Do not cache synth-from-dnssec anchors. ``7e61a19f6b``

  Synth-from-dnssec needs to avoid shadowing local zones. This was
  achieved by building a cached table with local zones, forward-only
  zones and root hints.

  Building this table was surprisingly expensive at start time for the
  1m zone synthetic test, and removing it doesn't show any impact in
  Shotgun, so we simplify zone and view configuration by removing it.
  :gl:`!13105`

- Drop the Assisted-by commit trailer requirement. ``eca8762f2b``

  Commits to BIND 9 no longer need an Assisted-by trailer, and new
  commits should not carry one. The contribution guidelines now state
  that LLMs are tools like any other and that the human submitter is
  always responsible for the result. The danger checks no longer
  validate the trailer; AI tools named in Co-Authored-By or
  Signed-off-by are still rejected. :gl:`!13203`

- Reject standalone RRSIG queries with FORMERR. ``cbc4d0d184``

  Queries for type RRSIG alone are now rejected with FORMERR by
  authoritative and recursive servers; signatures are returned with the
  records they cover when DNSSEC is requested. The resolver and delv no
  longer send such queries upstream. :gl:`!13087`

Bug Fixes
~~~~~~~~~

- Allow values > 255 for "delv +maxtotalqueries" ``1cb5883cde``

  The `dns_client_setmaxqueries()` function took a `uint8_t` parameter,
  but `delv +maxtotalqueries` was range-checked as an `unsigned int`.
  This has been corrected by allowing `unsigned int` in `dns_client`.
  :gl:`#6311` :gl:`!13197`

- Suppress "error reading" logs when using Offline KSK. ``c920f82756``

  When in Offline KSK mode, "error reading" log warnings were still
  being emitted when the key files could not be found. With this feature
  enabled it is expected that the key files for the KSK are not
  available, and these log messages are now being suppressed.
  :gl:`#6370` :gl:`!13101`

- Fix an issue with outgoing shared TCP connections. ``bbb2b72494``

  In certain situations, like when the answer to a query arrived after
  the resolver has given up on it, BIND could treat it as unexpected and
  close the shared TCP connection instead of ignoring the outstanding
  answer. This has been fixed. :gl:`#6469` :gl:`!13106`

- Correctly silence "type redirect" deprecation warning. ``909b5576f0``

  `named-checkconf -i` should silence warning messages about deprecated
  options, but the messages about `type redirect` zones were still
  printed. This has been fixed. :gl:`#6480` :gl:`!13078`

- Fix excessive retries when key files are missing. ``931f337418``

  When key files are not available to `named`, the rekey code was
  retried excessively. This has been fixed and now it will retry in 10
  minutes, or the `dnssec-loadkeys-interval`, whichever is shorter.
  :gl:`#6523` :gl:`!13127`

- Timeout error on send command in interactive nsupdate mode.
  ``c38deafe10``

  When using `nsupdate` in interactive mode, the `send` command could
  fail with an immediate timeout error. This is now fixed. :gl:`#6544`
  :gl:`!13187`

- Fix fuzzing. ``b810b3568e``
  :gl:`!13176`

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../bind/bind/0001-avoid-start-failure-with-bind-user.patch   | 2 +-
 .../0001-m4-Backport-ax_prog_cc_for_build.m4-macros.patch     | 2 +-
 ...0001-named-lwresd-V-and-start-log-hide-build-options.patch | 4 ++--
 ...bind-ensure-searching-for-json-headers-searches-sysr.patch | 4 ++--
 meta/recipes-connectivity/bind/bind/conf.patch                | 2 +-
 .../bind/bind/init.d-add-support-for-read-only-rootfs.patch   | 2 +-
 .../bind/bind/make-etc-initd-bind-stop-work.patch             | 2 +-
 .../bind/{bind_9.20.31.bb =3D> bind_9.20.32.bb}                 | 2 +-
 8 files changed, 10 insertions(+), 10 deletions(-)
 rename meta/recipes-connectivity/bind/{bind_9.20.31.bb =3D> bind_9.20.32.b=
b} (97%)

diff --git a/meta/recipes-connectivity/bind/bind/0001-avoid-start-failure-w=
ith-bind-user.patch b/meta/recipes-connectivity/bind/bind/0001-avoid-start-=
failure-with-bind-user.patch
index 3a38cf93f14..b094ca4879b 100644
--- a/meta/recipes-connectivity/bind/bind/0001-avoid-start-failure-with-bin=
d-user.patch
+++ b/meta/recipes-connectivity/bind/bind/0001-avoid-start-failure-with-bin=
d-user.patch
@@ -1,4 +1,4 @@
-From afe4b5d9a541f5efeb8011742cf3b93fb27dc21e Mon Sep 17 00:00:00 2001
+From f3567bc0db4d83eab90209e66868081f1c391bc3 Mon Sep 17 00:00:00 2001
 From: Chen Qi <Qi.Chen@windriver.com>
 Date: Mon, 15 Oct 2018 16:55:09 +0800
 Subject: [PATCH] avoid start failure with bind user
diff --git a/meta/recipes-connectivity/bind/bind/0001-m4-Backport-ax_prog_c=
c_for_build.m4-macros.patch b/meta/recipes-connectivity/bind/bind/0001-m4-B=
ackport-ax_prog_cc_for_build.m4-macros.patch
index d8fff6ffb78..7249c5b48e4 100644
--- a/meta/recipes-connectivity/bind/bind/0001-m4-Backport-ax_prog_cc_for_b=
uild.m4-macros.patch
+++ b/meta/recipes-connectivity/bind/bind/0001-m4-Backport-ax_prog_cc_for_b=
uild.m4-macros.patch
@@ -1,4 +1,4 @@
-From 1e61b2de8a8b08d189008fca9ddb06b6e841bcca Mon Sep 17 00:00:00 2001
+From 823904a69b9a564b58d86a74f81224223047fabf Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
 Date: Fri, 10 Apr 2026 23:33:49 +0000
 Subject: [PATCH] m4: Backport ax_prog_cc_for_build.m4 macros
diff --git a/meta/recipes-connectivity/bind/bind/0001-named-lwresd-V-and-st=
art-log-hide-build-options.patch b/meta/recipes-connectivity/bind/bind/0001=
-named-lwresd-V-and-start-log-hide-build-options.patch
index 7302c78614b..5e99ca211df 100644
--- a/meta/recipes-connectivity/bind/bind/0001-named-lwresd-V-and-start-log=
-hide-build-options.patch
+++ b/meta/recipes-connectivity/bind/bind/0001-named-lwresd-V-and-start-log=
-hide-build-options.patch
@@ -1,4 +1,4 @@
-From baad654564c727f12528783f4921f323c6cf578c Mon Sep 17 00:00:00 2001
+From e463319621ee5591f9b0a025215695a2944e54f9 Mon Sep 17 00:00:00 2001
 From: Hongxu Jia <hongxu.jia@windriver.com>
 Date: Mon, 27 Aug 2018 21:24:20 +0800
 Subject: [PATCH] `named/lwresd -V' and start log hide build options
@@ -20,7 +20,7 @@ Signed-off-by: Armin Kuster <akuster@mvista.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
=20
 diff --git a/configure.ac b/configure.ac
-index 86ebf44..bfef855 100644
+index 3969b3b..e66aaf6 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -35,7 +35,7 @@ AC_DEFINE([PACKAGE_VERSION_EXTRA], ["][bind_VERSION_EXTR=
A]["], [BIND 9 Extra par
diff --git a/meta/recipes-connectivity/bind/bind/bind-ensure-searching-for-=
json-headers-searches-sysr.patch b/meta/recipes-connectivity/bind/bind/bind=
-ensure-searching-for-json-headers-searches-sysr.patch
index 4779ca7589b..86ebe80fe0b 100644
--- a/meta/recipes-connectivity/bind/bind/bind-ensure-searching-for-json-he=
aders-searches-sysr.patch
+++ b/meta/recipes-connectivity/bind/bind/bind-ensure-searching-for-json-he=
aders-searches-sysr.patch
@@ -1,4 +1,4 @@
-From f28e5124ddc30a24f2ef31e0bab1fbbd19b6dab7 Mon Sep 17 00:00:00 2001
+From acc752b67d7f5b23f95579bc16af677c92d63131 Mon Sep 17 00:00:00 2001
 From: Paul Gortmaker <paul.gortmaker@windriver.com>
 Date: Tue, 9 Jun 2015 11:22:00 -0400
 Subject: [PATCH] bind: ensure searching for json headers searches sysroot
@@ -32,7 +32,7 @@ Signed-off-by: Paul Gortmaker <paul.gortmaker@windriver.c=
om>
  1 file changed, 1 insertion(+), 1 deletion(-)
=20
 diff --git a/configure.ac b/configure.ac
-index 9993b41..86ebf44 100644
+index e030b69..3969b3b 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -872,7 +872,7 @@ AS_CASE([$with_lmdb],
diff --git a/meta/recipes-connectivity/bind/bind/conf.patch b/meta/recipes-=
connectivity/bind/bind/conf.patch
index ec45a611fd7..cf54b297460 100644
--- a/meta/recipes-connectivity/bind/bind/conf.patch
+++ b/meta/recipes-connectivity/bind/bind/conf.patch
@@ -1,4 +1,4 @@
-From d2634205b11e4831d62b27ccaf382c1a3ddb2439 Mon Sep 17 00:00:00 2001
+From ee7fb26801681d786ac94e84cc4fec0c99e0800a Mon Sep 17 00:00:00 2001
 From: Qing He <qing.he@intel.com>
 Date: Tue, 30 Nov 2010 13:35:42 +0800
 Subject: [PATCH] bind: add new recipe
diff --git a/meta/recipes-connectivity/bind/bind/init.d-add-support-for-rea=
d-only-rootfs.patch b/meta/recipes-connectivity/bind/bind/init.d-add-suppor=
t-for-read-only-rootfs.patch
index 7716731396b..24118ad6123 100644
--- a/meta/recipes-connectivity/bind/bind/init.d-add-support-for-read-only-=
rootfs.patch
+++ b/meta/recipes-connectivity/bind/bind/init.d-add-support-for-read-only-=
rootfs.patch
@@ -1,4 +1,4 @@
-From 045016c1e720c91c5e0821a8d64e550de1c823af Mon Sep 17 00:00:00 2001
+From e83e6c36c8a690264679aff20e51e73c9b717ee1 Mon Sep 17 00:00:00 2001
 From: Chen Qi <Qi.Chen@windriver.com>
 Date: Thu, 27 Mar 2014 02:34:41 +0000
 Subject: [PATCH] init.d: add support for read-only rootfs
diff --git a/meta/recipes-connectivity/bind/bind/make-etc-initd-bind-stop-w=
ork.patch b/meta/recipes-connectivity/bind/bind/make-etc-initd-bind-stop-wo=
rk.patch
index 2d59a54b8d4..a7ebb45ff41 100644
--- a/meta/recipes-connectivity/bind/bind/make-etc-initd-bind-stop-work.pat=
ch
+++ b/meta/recipes-connectivity/bind/bind/make-etc-initd-bind-stop-work.pat=
ch
@@ -1,4 +1,4 @@
-From 198caf2507a3b51b11e3abc3a3ac27cd75152dab Mon Sep 17 00:00:00 2001
+From aa66d9da2967596808929b896f2cb71548631dbc Mon Sep 17 00:00:00 2001
 From: Roy Li <rongqing.li@windriver.com>
 Date: Thu, 15 Nov 2012 02:27:54 +0000
 Subject: [PATCH] bind: make "/etc/init.d/bind stop" work
diff --git a/meta/recipes-connectivity/bind/bind_9.20.31.bb b/meta/recipes-=
connectivity/bind/bind_9.20.32.bb
similarity index 97%
rename from meta/recipes-connectivity/bind/bind_9.20.31.bb
rename to meta/recipes-connectivity/bind/bind_9.20.32.bb
index f4fe3555e78..561f1ec4de7 100644
--- a/meta/recipes-connectivity/bind/bind_9.20.31.bb
+++ b/meta/recipes-connectivity/bind/bind_9.20.32.bb
@@ -21,7 +21,7 @@ SRC_URI =3D "https://ftp.isc.org/isc/bind9/${PV}/${BPN}-$=
{PV}.tar.xz \
            file://0001-m4-Backport-ax_prog_cc_for_build.m4-macros.patch \
            "
=20
-SRC_URI[sha256sum] =3D "9bfecd503ec79209d321053689c794da9f8dba993a24e9cd6b=
d7aa87cdf4122f"
+SRC_URI[sha256sum] =3D "309b1acdd82cf7da0d43c2d4b6d995a41f8764dec9df7f214a=
cdd741199bbf3c"
=20
 UPSTREAM_CHECK_URI =3D "https://ftp.isc.org/isc/bind9/"
 # follow the ESV versions divisible by 2
