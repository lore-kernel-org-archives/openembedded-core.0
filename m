Received: from AS8PR04CU009.outbound.protection.outlook.com (AS8PR04CU009.outbound.protection.outlook.com [52.101.70.62])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10435.1796729215419363953
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:26:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=raV0VFLB;
 spf=pass (domain: est.tech, ip: 52.101.70.62, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IjvqGFrl70QKxjvnlgmMV1bguDFcjsJxdycwdfwB/EpluP2dI16EruDFh1cn+3AnlAwJf7wn1G94IqMuxdVmIbuDyGPAtZu1xlXggH0fg+01dNPZQftdb7nmkBJ/P59mJeYvo35WQHsSevv58U8Tz9CAnAKF6NTGztq6NQylaihDEV+wJTh/+aSYF3CsV5cztax/KF04IYR5wZS0jli0xXhLfAS2kFbOUFKr21LrR+0XyxOhW7se5a+EnQk2LtxEG21mqNivXV+BTRpC+fQWWqxO00r6cFSUv56qgNfDHCeNVEhDSlOrHLa0fc4ayXUjBtLxwwxO5yfiRb8wCA8IWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fWWi+SC65zxD6hZLtMejAdVQE4cKl6moEItvyr8+mP0=;
 b=rnux/omJ96I7SDuI4R55kcZmxhzyaPLy2LRSkPcYNMng8+86ASRzC8DXJ1Ui3/ie6IYRRGMFXLpbUWwguc0+cbppfXSxv5fRrzU+p65iD4WGDM+5TWDLH54QKxWkacGEz+QbAeXSiWP9rvjk+1gFTVigNRlH8jXnUDSV0r6/3eDSIJP+9dOHBu4xksJqmicGTHmD7RXROxSZSyCxx7vZ3Mh9HfVsdHJhrBgkUd9AozWz/2jDAATOrmB5HcnAN51sT4rQYjS/TV++OH3pq5WT1fPeZY+eDLmoMlR7ukziE6rjVonwwjb6tRWQQDv3cvg0oFObV/VrGGSyLhij8T2zMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fWWi+SC65zxD6hZLtMejAdVQE4cKl6moEItvyr8+mP0=;
 b=raV0VFLBXK0CyZAGq1EjbYy96dCQgSkrAjbqyqO/AdDiF+6YIHGb2QAgYesh97C7w93MVbrxy0sPnCqRhhRuJWUUqbtl1vop4Xsjp3tktPUuqp6A6M7MejJ/edvaTqA5n0QDTKVBGKzkR78n5rPX3jzomuvCGndKbOidG+AQEVTmkjaa8swhfnIRq97VhKFFdLujJmRMiYTR6E/9OYU9lw5VrjB4YOk84mxMhj32d4N6nwZsZya4cJ3hdrqTuK1ID3yGSOeCHq0qaAfU0E3eG1xY/d0+6zJY5/MNd295LvzdMIAKVMHhMXuKy9WB/N0zdBEs8kJtl+KuZH9VrE5Wpg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB3321.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 8 Dec 2026
 11:26:52 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 11:26:52 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 26/30] gn: upgrade to 7a47910abe409c182157155f733ce531710787b0
Date: Tue,  8 Dec 2026 12:25:56 +0100
Message-ID: <20261208112600.18869-27-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P265CA0314.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:390::6) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB3321:EE_
X-MS-PublicTrafficType: Email
client-request-id: e62ec3aa-c6de-49f1-823e-c021cd20f428
request-id: 2afa8378-c391-459c-f9bc-08df551e283a
X-MS-Office365-Filtering-Correlation-Id: 2afa8378-c391-459c-f9bc-08df551e283a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|10067099003|261022075727099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022113327099003|261021123027099003|261021121427099003|261009223027099003|18002099003|11063799006|5023799004|6133799003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info: KESMt2xGJrvqMDTSF+WJwjwuNWCseoJNJ1ebb5Mj5yeg1eencxUaohmfqGBdnou0fqWfk3Vmscweda8mqPwnNuttp/5M3ck2/v4iiQJ6vABYXPMl9eCoQQ27FHdgfpmZ78v54LqRnm82WoM5EfbW8a1S4dsBzAZHneqch0Qd9cIG4vOm/0Sz5N5kt1A/efBKmg0v0T7X2t9V3929hhMFw3IW9irUF8tca2v/AC6F8MWqcV+7YBvN15wXp2uNjuZ4UK5wMR2urj6uPm79FXHMIP3++pjj+G/VeEasqAcFkhrqFWcslxht2ch/nzLFhN0v7hm2TqHw+R2jsRjJ0+8rH2t4zyN/NnEzAOsNfmYbfVioxL8/ep9uTh8peUv6I7YJeNmrgmlIeC8J7U5hlxWwNjlfKTEFIiyscoCSxabSLI13utieV4dVEDCkVCJpsUzfxqOYwaUgFNBy4RSrNuMHCB58fkHmW8XeTMGjLKgscsQa4Rs3KJfQbibCrncKQk/iWhXoUgPTMTBRoH6x/JKE+v80hil58VKXsBJzgLKT4bKfTI6j1iNWZpXQ/Hy30MjbyZCVI0Eg1q8GmDF/pQoyhkftEffBSlQW7uVb7Cb2UMUJi+T21mERHr7EOekm4a7v9WBISG5qt8QpEpvbsZsdKmF9hCXlLylCU3UM5DAblyE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(10067099003)(261022075727099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(11063799006)(5023799004)(6133799003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HaFO+dXMcZ7d4JBW9CbJz4oUA8k+C+1RKiY3OCnp0VixgKAkjM99cT5DaOB2?=
 =?us-ascii?Q?TEC39sf4JBuKLW/vR/1mFS0HUlnQ9AqvrxmnIAUXVM2mRl+WPS+tbHXmqhcw?=
 =?us-ascii?Q?uLoowxG5x0ojG98OZjQvEwYFYz/LGSOTl8Aw8HT2cFefWpbowd+THqBFhZ6d?=
 =?us-ascii?Q?VGKL/SCBR7BdsDJNmq4arpGTbG8ygsfLULLxSomwKOMDYviGNqgs63EFv/ls?=
 =?us-ascii?Q?w80pPLGIAwxFOIIXeZKSG1GSUQqCTWFkKVSMnsARGbO2r9mhzMGr/HtA2Dw3?=
 =?us-ascii?Q?n4B3Jf625oA8NZJ45wtkvxwdXKH3MrcYGZCR6CTf/XqYJPInJ7+JudBhz9IB?=
 =?us-ascii?Q?VbG63uorCleqLZLH6jUjIk70OylyIrnKY6Jfm/g33XzTNEo89FPOlBSLLhDh?=
 =?us-ascii?Q?OT/LlG1dnoGL+dHnKztwUfbMsyaQoRXMLy1aRgdZZZUhcBzGYnky/ZcbBBdZ?=
 =?us-ascii?Q?HoVYCvJRBXuEgtgrBYXAsLwD8j9qIepjrW5VtHEK98Br8VGcjNsD7zaFe5Zp?=
 =?us-ascii?Q?0lsj8oz6PLkUZP0hLzjR3MRuNI78aTPoqhRA/ze+HehZJSNN+0wCUhNv/PxY?=
 =?us-ascii?Q?xWHtT7PbSyaYZdoIlDwIHpVzEM/wwclthwZpGjIXhCcNCRA4W9JlmdnGT1ZL?=
 =?us-ascii?Q?ZV1icIRJgd7GupmAu2+dBAMwX/sxdrUyWhi8Fb7Et/HhJu74bONEn6EGS7Mo?=
 =?us-ascii?Q?uJaScku3N7hxwgZ/HzJfnSIa6px+sCR2s1AMPNDTnW59TySiAsjE3WPLBxlx?=
 =?us-ascii?Q?j5iKid5BXpwsvyq3A4X2t8tfhD76ogmpe8ZR17yLGZtDnz8G4iRKpzv5oTep?=
 =?us-ascii?Q?ORDZKm02Oi5MTWSryrwt8IscVCUJjVHxOu534cOKJBgg3UPVOFdgOUcio9LG?=
 =?us-ascii?Q?ICZri7WYq+/tlR/P3pl+sVkO26y0dN8606s651A8mxK3PwWbaGrVZ9hLczMM?=
 =?us-ascii?Q?tw23K00zz9kE14RSl0pAhk0fiwOU5AZHI7WqSKSgqC2SpYr2s+HEl1wE1Hwy?=
 =?us-ascii?Q?/0J4HjHjfGYWq1i4F5SkTVuiiZ2Oy/zbyf4qBv/4LW+donp37TkKRX7mf+UO?=
 =?us-ascii?Q?clsMEIW1TCPirgpDkZtVDq3E64K3rTpg2RjR+3sdSqiSBKTQ/cY5VXJnmV99?=
 =?us-ascii?Q?izMFOyUh1WRgjaRmExtBIlCBqxM83H+2ry5Zu3ynbFrkhJb5oX9uF9FZP7Rr?=
 =?us-ascii?Q?sMBi5OP0NLvH++O0NSMOdjsfzXutneaiH/2Mpq08wMOZwcyEmpbzzFpsXyip?=
 =?us-ascii?Q?guIkpV3ho2v1S1IDXs82PgD/svcJTQrzBmiJkVE3Ac4SQUnsYwVuxKNjaqpa?=
 =?us-ascii?Q?8rN3sN5cfkKcv0Sb0B59tXoAlSpwZ2C7dOf3ieph9IWwoKFjLN8Tt6lxFIq7?=
 =?us-ascii?Q?hB0X4wDqcGQf/tSbtzIt4QEmqIqsX7Uk1DpA5mao9RUCcZj2yQg7yFQ/ih10?=
 =?us-ascii?Q?RpHdAgj4U6Xhgp+vQn31nzyN0nfHRrR3X0vr8LPqSZJNBfypui97cjEkVY4H?=
 =?us-ascii?Q?nMgEZBNvpktgjKR6ay4VS6zPM2HHjhycB41EpSUMFGB4DqZu+lI8Vv3S7RQI?=
 =?us-ascii?Q?awGrirr2ixGcZeJDA4oC3M5lAVZivdPOTztZL5tLXP+vIV7Oex0Ou3beR6Lj?=
 =?us-ascii?Q?EbLuPvKhUZ3XwGNr6nGK3YICK+JYqE2u10AAFMePAgrwIRk8yEmgnBePsPTN?=
 =?us-ascii?Q?uF6XMTC53boSis7EVOumJQFQHpYVaDQGgh5gmEz7IJEmxPuwb+8qozGAvDXI?=
 =?us-ascii?Q?G5pDFhWrmA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 2afa8378-c391-459c-f9bc-08df551e283a
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:26:52.4095
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o9pUWr3anziYPkCAWCn7bsgCEpBmy8cBlq5BYJ3GQypH7P2dOC2lpwYVAevApSw0XZiFSz+YKbCs6uu/m65kPe79DjITa6s/3xB9+rUxky8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB3321
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:27:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252285
Content-Type: text/plain; charset="utf-8"

Apply post-merge feedback on CompatibilityLevel.
Add CompatibilityLevel type for backwards-incompatible GN changes
Remove unused src/base/strings/string_tokenizer.h
Replace Semaphore with std::counting_semaphore
Remove ContainsKey and dead code from stl_util.h
Fix sorting imports with comments
Remove unused locals, fields, params in src/gn
Remove base::Erase{,If} and use std::erase_if
Remove redundant base::ElapsedTimer
Remove unused methods in commands, tools, writers
Replace base::span with C++20 std::span
Delete incomplete BuildSettings/Args copy ctors
Enable unused/unneeded member function warnings
Remove src/base/numerics/
Remove legacy OutputType setter from Target.
Migrate tests to use new Target constructor
Migrate target generators to use the new target overload
Remove -Wno-deprecated-copy from build/gen.py
Remove -Wno-redundant-move and fix warnings
Initialize output type in Target constructor.
Make item non-copyable and non-movable.
Remove -Wno-unused-variable and fix warnings
Allow usage of swift tool outputs in other targets' inputs
Allow expansion of {{framework_dirs}} in swift tool
Make "/C:/<source root>" source-relative on Windows
Don't pass an empty refspec to git fetch in gn trybuilds
Fix Python path handling across Windows drives
Add myself to GN owners
Remove undefined declarations in src/gn headers
Move inactive owners to last resort
Fix release stripping and test_with_scope target
Add dep_keys to generated_file()
Avoid temporary allocations in Scope and Template
Remove 15 unreferenced files in base and build
Allow script_executable in .gn to be a list of strings
Add walk_deps to generated_file()
Don't pass diagnostic switches to the regeneration command
Check headers as well as sources for generated files.
Report programs that can't be started

rust: Omit non-Rust link deps from rlib order-only deps
rust: Treat config inputs as implicit rebuild deps

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 meta/recipes-devtools/gn/gn_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/gn/gn_git.bb b/meta/recipes-devtools/gn/=
gn_git.bb
index 6011ff6f12e..f4f4abfed8e 100644
--- a/meta/recipes-devtools/gn/gn_git.bb
+++ b/meta/recipes-devtools/gn/gn_git.bb
@@ -8,7 +8,7 @@ UPSTREAM_CHECK_COMMITS =3D "1"
=20
 SRC_URI =3D "git://gn.googlesource.com/gn;protocol=3Dhttps;branch=3Dmain \
 "
-SRCREV =3D "311003f8ea3500f8ce87c43ff61aec6f4066dac2"
+SRCREV =3D "7a47910abe409c182157155f733ce531710787b0"
 PV =3D "0+git"
=20
 BB_GIT_SHALLOW =3D ""
