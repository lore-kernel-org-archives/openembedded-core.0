Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.19])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10412.1796729170613407597
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=r7rG+NH8;
 spf=pass (domain: est.tech, ip: 52.101.69.19, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZM9H2tUzyKsMp6ggOaYRIxFFnxd6RWvrCdHBnwFLGXcPWtS6B9VkKW+b0LmWuQCzftVlq60zHpT250RHt6GJ44/42zZvxlIKwxSg6PZcTO8JWrDcN8DTaM1Vh52SiOQX2wNEHWIAkcbRPuKEJpBAZtOwxHnaaOcHSr3XITMLKbisVNRo03yQmQgSgJ0JIhaWA3zHNolMFcWE9iZHfp+xr3rJ3EArOFupKt2GMyPznCy9P3ThzXWBdnOf7mCSZkXqaaNa3zTbPNj4Nt9w3i640voC1BTdBFuH0ju8lwlZiF2OVSOGmyFOAQaXmD4+kuvhjTBj98Ur7b7zhg4H0E0Qfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mOuhcABCPbF7GfHQjydSjGgkX/lp7EtmM+i4fJrnuVw=;
 b=GCKURUclbM0sdeaAmLFW6v7QqrRsb+PTgkYmXFFktuYxIObUSUqnY1HH33vVBkS5/1WCxyDx/IjkyQ2JgsfMIKYq6tOZWdleGCOpeTwItsdVwIL9i2avxRtaO3Pl1arLcsjqiDe0H6TTlj0Y3Wr4Aby0qytE9w3R14N3SRieM/6kAbszLEeo5VYem8lqeCMQP9Kb2qAu8R98yMxhImfUQYFx0yNXeKus9CZVlz3SCD2+HrNFOFakOJ3a6fltB79tpMuBycWkoZjesGSH2RVwJjg8+jwvmBf1v7HOZ7JazuXWeUF5jNl1SsSFFFHrAbv3dlsuOl0qdI3GHiF+r7/NyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mOuhcABCPbF7GfHQjydSjGgkX/lp7EtmM+i4fJrnuVw=;
 b=r7rG+NH8/deP5OrixYIpRhZos5H+zhGxQGkkzo+8KtQCeKCxw6dcePEoJccPQJvbHyVfs6nsLI3/sAUeEgGJl0UJgrl66+akcWy3PjZuTVD3mIAsDp7R1jL9LA1kPzvQZoTCSF5FD0UtnOpx3pi+5WQPaCpkRFZA/55yUihFYckMzszzZPiX4qhnP4jefUhg4hy0/U9dzV1U+lrWZyW9cqb/z/cHMPe/LyUE+8aiJU0HkM9jw84/Cm15MoJjA2E8CiLTlCCRARFiscQI1jz9C8Pkly+ZnZkwtFF9aObWelgU/3NaNY1ANqi32t+5ojebVA/Tfh23EeHY4dN7KU4SzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS2P189MB2605.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:04 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:04 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 01/30] bash-completion: upgrade 2.18.0 -> 2.19.0
Date: Tue,  8 Dec 2026 12:25:31 +0100
Message-ID: <20261208112600.18869-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU2PR04CA0080.eurprd04.prod.outlook.com
 (2603:10a6:10:232::25) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS2P189MB2605:EE_
X-MS-PublicTrafficType: Email
client-request-id: ef1e4d36-60fe-4024-8eeb-c44983d18b14
request-id: 740559c8-c759-4578-5ffc-08df551e0bd4
X-MS-Office365-Filtering-Correlation-Id: 740559c8-c759-4578-5ffc-08df551e0bd4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|261102130727099003|10067099003|261102123227099003|56012099006|260925021911599003|260925022911599003|260925021311599003|261022075727099003|261022115727099003|261026135527099003|261026130827099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022113327099003|261021121427099003|261021130227099003|261021135927099003|261021123027099003|261009223027099003|261021133027099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: rw21Uvqsua44xCukGDX7MWQahnQLRx0L+FHduxFYVIdPyfcU8I5pSBGvKuho6glFtwSNNagW6Gs2VhtFXtU31OLv4t+zj7omx3qjClzL00RzvF4OvniCIMEjKCG0tX3+VvsERoyT1uiuEqTO4DkH4wK0ZfIVu3HbmwTCkGuiMe7in1+0JKAUD+ui781KUz6kn1a1uuBPGJpju4ZzhTGZBAsmrM8OnHl8DtfE2Lv4tTEqtPDRsifBUpa8fGpNaXRghPB2GonKhE2FOsDJp0b7qFYI1C27OCYP2y47EVfQj6LROSwGkYArT35fG7jVqYfsEkUuDSATR+pSzfEZGX1gRNnBTVKGCg5B8igPOIkdRGU5KwPHtHHBmGHrKZ5balo9JAg4kVKpRGtZkCOZfmuomLvM3lcRSxY/gnbxUV7jC+etQNrq3OzBmfcn2tZnG93WE2bcmiB3o0cYRlVALB+KTherHzTGa6T/QwUTfoBJ1SNmizbw8XTO4NDcH/PA1cmBYKtSQY1A5bVq9Hq973UhbwbKW6E20nrocbN9pSUzkD86JEfc6+/AUGerg1/5lRxQudFSYPaWsNQ3Ckgvr870nNkvJ/vKbJXpaM2JGajsg10BzG+URHcFLur4MfFP61y2ugbca11yv04W213XuI0F49WAVqpFGuP8pwy/J4pRPe0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261102130727099003)(10067099003)(261102123227099003)(56012099006)(260925021911599003)(260925022911599003)(260925021311599003)(261022075727099003)(261022115727099003)(261026135527099003)(261026130827099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021121427099003)(261021130227099003)(261021135927099003)(261021123027099003)(261009223027099003)(261021133027099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sQ56lOFQM8POVxCjIq8c99AKQg9uJUiocy98MfE6NY3or8beVhZXtzfGOpdY?=
 =?us-ascii?Q?ABkY1NN3XuvReOTqe/ymLNQYNn+W68zQCuta3Q/ccFKHrjr8v5i06EdWXVrK?=
 =?us-ascii?Q?YZYZ4fixQsIzRPpUe2/0pfWX80AqCG6/tAKYeEC6TVq67J5ROuP17EC49rch?=
 =?us-ascii?Q?tNCxZXFdB4wcp0t47WH3GrdE/l1JPKyMtV+kQGJFWI3vnb40IsQ1SdlHRrMW?=
 =?us-ascii?Q?oY8zzXbruUnTiahxQLXl8lCu13mwa7NhRfOkLNXGXi9nyTBuD6VNh6kX4s8O?=
 =?us-ascii?Q?As0j0p9qcXY4G67sA61Y1OZPhcSexXVNsV+NLr6F7+ufoOJlleUXXQ1Ihj/H?=
 =?us-ascii?Q?iaVF2mGczG4MnatJBx+Fiznh+bg+lPDssZV+aJsofb4rQrrHO4JLVH2TzdF8?=
 =?us-ascii?Q?VD3yFR3hNJuFwdMyojt9NLpTKf8JlQQ01mo1LBbuLN0aU505oTsxFqNpeYkO?=
 =?us-ascii?Q?VKNQa7Uu9TDomHsLx/gSM4N9CL0EzLKEArNA32v0pXD2yIUzm4nxwzuJrn3B?=
 =?us-ascii?Q?wqkqbuejVDxi59YZFcKBWzN5AFhghDCLVzog4ffZa1AgrW8DmU52TuSlAYE9?=
 =?us-ascii?Q?guTQj9qwQlKx4x8mVT6xlXR2uhhKMEAsWvZINC6nUs9rL6VmPxAqrJCCXJ1x?=
 =?us-ascii?Q?zXpzgz3MEHpSbQAvcGNWIOBzHYJVOzzl9YKdrgZ5G5Q6b1GvqSvONsITTtC1?=
 =?us-ascii?Q?tYte/sHozy2t1gMCg+kfQeXPIqwS0kBuFPwR91b7zonvmk3+h7pjppJHFfWZ?=
 =?us-ascii?Q?VpE7dfXKW7STY7XPsoKC7fZk4/48QIYmI820xs443yaPhFgwG3jGh9DfH3Tl?=
 =?us-ascii?Q?8kYjIGQ+ZG3ipSCMq4cffA+ynXbbUUgp+MSPm8QD4CBj6dQJiK6qQwIqUZCM?=
 =?us-ascii?Q?N+lw04LjN2ENxMKsAkpZFOyqyYvOJH4bgOAISjdBqBIR5vLAGfDkDLllafVx?=
 =?us-ascii?Q?rtJarXpqErZ0gckAlQYdM4lD4bZ6sNm6YYUhGIPw6dAtm+HaXIgnZi/vkJ98?=
 =?us-ascii?Q?wH7yfNranHnwqhH/v+HDbTCVmtGUxG17Zowz98REGSqcKMQTJcVkD+QUjyOG?=
 =?us-ascii?Q?8IRVaqnZomIUbz3Lx24AvY4syMNCBd/hZgOdY8EecKh0R1RRpdddm58fwGOE?=
 =?us-ascii?Q?I2Fs1k7wMwNjDfXeF8foxq8dKw0vgGEUfEgTvUbfYW/ajjn59CZeeTy+uB6L?=
 =?us-ascii?Q?i17j74oK/GMdXoO5+CKCCqRJURnqzfiw9Lnf5/8dCd9riDvBgKpMBST9oD0f?=
 =?us-ascii?Q?iICz1+qC9NmHGYIFZaCqliGYPmSn1i9ANbcGAQfv1Awf/kJn6aBWR8B58vx3?=
 =?us-ascii?Q?7X9+EKdl45o4ZGKenNdtvvDQyPYXLZ4iOymgHdQvMJZc8+aBisKcn/YDqg9d?=
 =?us-ascii?Q?DRl4WkDhmJXUn8sxzFb2oPP9a73srrc9tzGXEb41X+7/zTNBXNB3e46y8KpD?=
 =?us-ascii?Q?RjsdLbaaAjJ9/8UdYfrnyd0JThExSj3V0qrx2AO2mZtctvt2xVkNtP4D6D9s?=
 =?us-ascii?Q?7aJd3kVAjSMEN0WWKouyx1XiqFRoPXEFErJQ3/8G/VaBFibI8yHGocKjl5L5?=
 =?us-ascii?Q?tCzEvlg799ERO05Jp8/2xFg/4z46n68ZATh+LHZqsOFwnSJD0EZWPLtoxbtC?=
 =?us-ascii?Q?OXFc+omSxvXtm4cnlZu1yk4WqyfQHUcCwQNzsfWlw5vxSvs1rBTkP/jI/MeU?=
 =?us-ascii?Q?FmY9vKj+46LIQLZxJbcoTjnSYyFf7IjFwZYJXvhXafBvUHTi0Yj2KP6GxKBU?=
 =?us-ascii?Q?OdEeXCDzhg=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 740559c8-c759-4578-5ffc-08df551e0bd4
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:04.8138
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7cljcg11p3QTdTk2Q7ehXI+ooPO41FZ9aSBZgGI6iSFtRIb6Zt3T9RLy6QYOc+++XEAylefK5MX6M92MyvZxZ6ZjS1UNFTbyI+VqFVzTJtM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2P189MB2605
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:26:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252260
Content-Type: text/plain; charset="utf-8"

ChangeLog: https://github.com/scop/bash-completion/blob/2.19.0/CHANGELOG.md

## [2.19.0](https://github.com/scop/bash-completion/compare/2.18.0...2.19.0=
)
(2026-12-05)

### Features

* *sum: treat uppercase variant of *sums as checksum file (941f472)
* awless: add 3rd-party fallback completion loader (c70b75b)
* aws: add 3rd-party fallback completion loader (1522dac)
* curl: add more option arg (non-)completions (ee74f36)
* dockerfmt: add fallback 3rd party completion loader (0f9e255)
* flutter: add 3rd-party fallback completion loader (ad988d0)
* go: add 3rd-party fallback completion loader (9030f99)
* herdr: add 3rd-party fallback completion loader (4097523)
* hermes: add 3rd party fallback completion loader (eff6adf)
* jq: complete *.ndjson input files (5ffa3d7)
* jq: complete *.ndjson input files (a5fd0dc)
* node: add fallback 3rd party completion loader (0eb8681)
* nono: add 3rd party fallback completion loader (11e1f90)
* pandoc: add fallback 3rd party completion loader (dbfb252)
* pass-cli: add fallback 3rd party completion loader (e2848b1)
* pew: add 3rd-party fallback completion loader (906735d)
* pipx: add 3rd-party fallback completion loader (4ad8970)
* prek: add fallback 3rd party completion loader (23361e3)
* sbx: add fallback 3rd party completion loader (da92dce)
* sudo: recognize --preserve-env taking an arg (a33deaa)
* svu: add fallback 3rd party completion loader (4fccd7f)
* taplo: add fallback 3rd party completion loader (a8f687e)
* topgrade: add fallback 3rd party completion loader (c285005)
* xh: add 3rd party fallback completion loader (f5c4c0d)
* zizmor: add fallback 3rd party completion loader (864ce41)

### Bug Fixes

* _modules: exclude source trees from kernel module lookup (#1736) (43d0dc5=
)
* apt-get: handle options after subcommands (b7b7573)
* apt-get: handle options after subcommands (87631cd), closes #1690
* avoid consuming stdin on remote scp/ssh/rsync completion wait (30f9da8)
* chronyc: nounset error when a command has no arguments to offer (b5ce2b9)
* do not export functions and variables with set -a (ca868af), closes #1422
* ipmitool: nounset error when no subcommand is given (35074da)
* iscsiadm: nounset error when words[2] is not a known mode (c69d5d3)
* make: exclude .NOTINTERMEDIATE and .WAIT from target completion (#1715) (=
6feb28c)
* make: offer phony targets as-is instead of collapsing them (b29d4ea), clo=
ses #1219
* make: properly skip the "Not a target" block in the helper AWK (6bb9953)
* opencode: make 3rd party fallback loader work with v2 too (b111f5c)
* rdesktop: avoid nounset error when --help yields no options (8f4ecc3)
* rpcdebug: avoid nounset error for -s/-c without -m (3b90e25)
* rpmbuild: avoid nounset error when no build mode is given (1820c96)
* scp,sftp: query ssh for -c ciphers (7150f45)
* scp: respect completion-ignore-case for local paths (78ad4a9)
* scp: use less remote filename escaping where supported (d6ad3ce)
* sudo: do not offer completions after --help/--version (35df24e)

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../{bash-completion_2.18.0.bb =3D> bash-completion_2.19.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/bash-completion/{bash-completion_2.18.0.bb =3D=
> bash-completion_2.19.0.bb} (92%)

diff --git a/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb=
 b/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb
similarity index 92%
rename from meta/recipes-support/bash-completion/bash-completion_2.18.0.bb
rename to meta/recipes-support/bash-completion/bash-completion_2.19.0.bb
index c14681bc966..55ec1262431 100644
--- a/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb
+++ b/meta/recipes-support/bash-completion/bash-completion_2.19.0.bb
@@ -14,7 +14,7 @@ SECTION =3D "console/utils"
=20
 SRC_URI =3D "${GITHUB_BASE_URI}/download/${PV}/${BPN}-${PV}.tar.xz"
=20
-SRC_URI[sha256sum] =3D "88bcf85124f77f74f2f2f8bcd16ac4382d807a827ede742a64=
940c7116aea33f"
+SRC_URI[sha256sum] =3D "2cd4103fedb5ab801d5dcee45fecc894a5452a76c9d4986039=
692b2f8899829f"
 GITHUB_BASE_URI =3D "https://github.com/scop/bash-completion/releases"
=20
 PARALLEL_MAKE =3D ""
