Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.6])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13813.1796640755862273595
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 02:52:36 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=AHIeMINS;
 spf=pass (domain: est.tech, ip: 52.101.66.6, mailfrom: adarsh.jagadish.kamini@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v+FjlJJFc1XNWPhhhpXAnfdB71XwkuPiJyu1Gee0eUJ9oewap7QZizAD7OxVB1VrpXMD+1s0DOzpjHcEuFHbRMzGr+ARehbeU+Ys3mGUv/8+ViUV21Gp9EJFcpJdfwUJk/p3t9w+RpcHKAycrA0YNINcuVPyrUgxL87Qrh6vR9mbvit4FTzTn/LXBTQkBrrPPzEnvB5jzP3JGqIDQsl/mhqQu4xaUuRlnVc/dqskvzcQ/2vnPrZV3wYiIq+MOINs+PDF42nD2fFdEZlH649TlbC5Ctc45+jIZHOhD1gVbD7bHJUovCj9hqwjfmaM04VRmGHXOpKQk3X2ZW4RyP97sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qjYIVjqguylA/ylSe6uo9ykLVCMyphPSvaYwSynptDE=;
 b=PL+bK/C9+TWTea/f+OC98azGhpImhETZhK++k5XeGOja30bhVakZdu1QYnigmaac9j0KJkl3AJJXak5jwzoUJ+jfX9F9IZa0WmLmn6c+rrbIxaWPXxoyQgxeaW56AN4FXmJnpNWYpQ/8S3d4yR8K0VBSeDcF3F3jZY2/71O4gCTZwwCBByNckMZKkD4I8xnqAblRjlysot6wwrjrezHZ8J1u6yoJP3fxVCN1mnsD471Nk9caLvCguk62j4df2icro89uArHOTF/OhkKMq76W2ZicP0r1C7/JkEDh6+ACqGN+AJkPRMGvALcmTqIPMDDlFocTuJaYpI4O5cOsE5JCGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qjYIVjqguylA/ylSe6uo9ykLVCMyphPSvaYwSynptDE=;
 b=AHIeMINS5jIogOXMdx0uB8sQgP/WoZSfqgBxct0DR+eURkiq5nmJVpXWYlA7lPUbMlEhv35twT5f0dGsbOzBL8I8uUUh6sk4CisXy3JTGVR4DQsx8IuBheqwssqMVgzxfI8gSMdGDVtcrdpZha7oxa/e6abZGum6E/cdESRx/Ll6mJBh7X3LmFnDcinWSjr4z3lX/309C4WjegGBA/ojuPw80FDpsEo7TLle36Gye2dBvwUMtquahSm3Nri3qv8mh+Wp2urxovbA8oN4xElB7UE7Vu1TB+nc9GALyZ87edDBhK+HwAdc2woMvPWLnkY83zDrwIPq3nwaixTp90/iXQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:396::9)
 by PAWP189MB2376.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 10:52:29 +0000
Received: from AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff]) by AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 ([fe80::f147:85e5:34de:eeff%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:52:29 +0000
From: Adarsh Jagadish Kamini <adarsh.jagadish.kamini@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v3 0/2] gpg_sign: avoid unsupported gpg-agent argument passing
Date: Mon,  7 Dec 2026 11:52:26 +0100
Message-ID: <20261207105228.776445-1-adarsh.jagadish.kamini@est.tech>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZP195CA0028.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::18) To AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:396::9)
Return-Path: adarsh.jagadish.kamini@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8P189MB1672:EE_|PAWP189MB2376:EE_
X-MS-PublicTrafficType: Email
client-request-id: 05cf6c74-e7df-41f8-aa53-edabb499da90
request-id: 4b3f4c61-8033-4409-10ac-08df54503077
X-MS-Office365-Filtering-Correlation-Id: 4b3f4c61-8033-4409-10ac-08df54503077
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|10070799003|23010399003|366016|10067099003|56012099006|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261022115727099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: RyTj/TqVdxYtTwq7f5pyeGv6u66JQkENHOJAsTj/nq7IDtEx3PU5twO9XquvMZpcCJQ/54a9+EYK7aOeOjSc+hxKsdINTzdNoTxm7IbS/cCDIxFxO7BLFkgZz1/vtTnRgjz7WfMzgCS1URxkt5NSmErDfEQaj5h9lEeMxz5KQpOY3GqVdwDq4+AE7AKVES+hw1hmsFIic3UE2c/z6ec2YdmRpYr0c889bbc1WjOUMWoxtenjoXyhX6D01oiSbWmX+xsfjjHK7c1MOLBGc/Aj8alAazV+uS5Ie2lEjeRi4KK0TvIp0R9X5w3voo8gWwr+8RWq7nToJ2pqoY8FEd+u+Ghk5GpEgvB5yzrA2eehDrLZAlAgKcCOzm9yv5Bp5aOPIxbHnS41tRBPBMfVYq2mXICbidvGtWUpK0FCBu4OWxPlUtACUku7xvUlKWqIXehuWBpdB6zkBv3jLTbMZgFe2hEgS6mfo9vlz396PoatQ3tt3zVpcktyZ32VoJKLpCsy2IHJ1pZEVKV6At6VVgctgsHNDv57sMKT64D5JRu5+YTitFAkF6fvTVjtI2tZMFyetrpu60wSliurWHWxcofwigLcz8hxb0VbIJ6S5DD3GojVAl6epQ6XUDQ0+yzs3526qoO9+SnmzEalMaoPkxyASvBGe+clU6PAMfZ3xrzS2yE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(23010399003)(366016)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261022115727099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LWcevDKualiA7rcC/G/dGzAQPgVZcMnIGEnWlkIlpMKU2mvXn4+cVQCPvbbz?=
 =?us-ascii?Q?5icghYIkwfMCwL3Tk5oRM7NiHoSW3PO1ZPFAvO2kMlVo5ANQFSO+Hn5NvlVf?=
 =?us-ascii?Q?ItFj7vLrt8JVZ4NkcQCacVWouZQXDFerlolNaFATwrHAwsgg2kExHBEqa+5v?=
 =?us-ascii?Q?w+Y4IYGtAjAq12Hrc4d4UXfuMcRF02wR6xBm04fT/jsoL9O+fpwpwfvca3Cn?=
 =?us-ascii?Q?OUVzP6t7lWmRGBR592zNRZU6U9mNLcm+/dFVqDEyFH6/oLtlBK+jTl7GqCVs?=
 =?us-ascii?Q?jpPCPnw3i8REQzujOMjpyFujipuMRNqX4fqlRtnQ+mkoMIUKiLlQAzBBbU6B?=
 =?us-ascii?Q?2AQPnoHWT+Q4AuEyE5bWMJ0bDv/esG50DwFp6387kR/Dho8mSDHA3jDfNHZl?=
 =?us-ascii?Q?jd6wtPJK4KnbjNjTsyCnlYE3AOjPzRn43Xl5TiPhm64YZUIsj9ijUdTC16El?=
 =?us-ascii?Q?xcCtgg6SBhA2MIGFCs1budAs3jJq6xVchCq2gKDMnFXXVPUyofp+f2PUWEAv?=
 =?us-ascii?Q?Km5DPBcso7ybObapsR7R3fKO/YI9t1mcuNA5ErGYmQynDirCGlxdmjo14+uu?=
 =?us-ascii?Q?PrVT21J4BJY50zJP5EtOmfl+y+gMzER//WZAA9ggUZrxezTNohjie+jG1uvX?=
 =?us-ascii?Q?i9X2/Cu2aohK7fZhzAZhoW/hL156eXgH7W4NNWQfkEQH8nNElDzd6ozapy5V?=
 =?us-ascii?Q?dzS58RsoNpiDq/hP9my/dAdx6fMlKO81+HyPFQXG/lUD1iRmnBShuBOZkrFL?=
 =?us-ascii?Q?rHhVOmp+bnnTUNXO7EhzM9wVPaqKT4sDVomD0KVcIrz3SmcWD9YI7NNcA/nz?=
 =?us-ascii?Q?b6LKEdccSYDo78W+OtVwYFSn4Gl92Xumqr9gq0AShgwd7yKQHleUobndEDJt?=
 =?us-ascii?Q?fuNh3v5vxjwZk42tntCmOyZR9UuYxWZrHammlUiP4iDUqjXtvjRFPRUIIOZq?=
 =?us-ascii?Q?JvxobSTrgd+vXlw1txpwlTLfEQ34+LRbyIFMHqiJpMTEvtqvtT2of7NmIZn2?=
 =?us-ascii?Q?UEimjIcWg+PS9xcqvJnl0AjV8YgCEMXSb5239cZ9CVDBHBsRl5uZ2YRGvcKD?=
 =?us-ascii?Q?0pS8L/qguz08u9Pcy70ZFVRooTgnKoOO7KBJ0PF05aX9uzebE9cy1hr0AXWj?=
 =?us-ascii?Q?bdm9GqyBleBDSqGCxNHwfHad7SvIiEhsvvDO+kFUyvSUzjaM4u8S81NnLxNq?=
 =?us-ascii?Q?5UVs/n1xQ47qykXbbh39pbfcA77MaQMHJ27jQaIEHQ97HApHmltSNwOGyCIl?=
 =?us-ascii?Q?ZvGHZIYRhcafL7+z21bQHu7DSG/1NrUYVBS43DPK41vZzJAZ+9OLSAUC6xmD?=
 =?us-ascii?Q?5j2iNZNQTe7CH3QL+7cowdYE7Bvl3+G6gSfna3aPBh6QhscLCy1Sf3QC5Rwn?=
 =?us-ascii?Q?t4TB8Y6uuvbWfamCFr+kdwsq7k5HrFL87OUtf+t3VEiWlFMbCvdfICoSt9cF?=
 =?us-ascii?Q?7z/Jkcsx3wzE2f6mSss377bFiXuC64eUiXXvLNSr92g0J4mGPfMKyJPsv6ZM?=
 =?us-ascii?Q?dayGycokZgdDgcd1oiBZEkwAgfH2E0fZVPjCTMQkwWzW7/GPrJZf6Kj3NfTV?=
 =?us-ascii?Q?+9Iez1iwZqhsViFOZtun4arexfErkFAsiig0fcy73awDdzsAazHsg665LA0e?=
 =?us-ascii?Q?SxRxu+plwh1poEToaZ01D6TNi3X8pnNgYIbAHDaVABEWidtNZz9eyodyObgt?=
 =?us-ascii?Q?eww//DhsH2Z23E4gOfOXhY1KwWf/QNAuFrRYTj+S3PyMyqbhmFt0JaZ8pWdF?=
 =?us-ascii?Q?AFOL8Q2T0zU2mnKxHCSMr1QcWFQJJXTtVl2GF0nUJSEdlE4RBjm0zClRurAQ?=
X-MS-Exchange-AntiSpam-MessageData-1: BhMK/VnSGNrxjgTNhrAEGJewobvfA/aZfFM=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b3f4c61-8033-4409-10ac-08df54503077
X-MS-Exchange-CrossTenant-AuthSource: AS8P189MB1672.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:52:29.7860
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RpOSxRYHucjaDvDQ0z25CLNYZLYCff7mpqgKr2zeP9xB9Vx3AXipsau7acMl8vOVkgfO33tbFXzvzUs1YHc1foT9CLFkjGZIf47HqBKbNSY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWP189MB2376
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:52:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252187
Content-Type: text/plain; charset="utf-8"

Replace the "--agent-program=3Dgpg-agent|--auto-expand-secmem" hack with a
lock around signing, with GPG_SIGN_SERIALIZE =3D "0" as an opt-out. Neither
GETINFO nor gpgconf reports whether a running agent has
auto-expand-secmem (GnuPG 2.4.4 and 2.5.24), so this can't be decided
per agent.

A launcher was also tested: a script passed with --agent-program that
starts gpg-agent with --auto-expand-secmem. gpg only runs it if no
agent is already running for GPG_PATH.

Signed core-image-minimal --runall=3Dpackage_write_rpm, 141 tasks,
BB_NUMBER_THREADS =3D 64, gnupg-native 2.5.24. "Plain" is an agent
started without auto-expand-secmem:

  agent before build        lock  launcher  failed tasks
  plain, already running    no    no        138
  plain, already running    no    yes       137
  plain, already running    yes   no          0
  none                      no    yes         0
  none (auto-expand-secmem  no    no          0
  set in gpg-agent.conf)

No clear slowdown was observed in this build: with auto-expand-secmem
enabled, medians were 929s with the lock and 924s without, over three
runs each. The cost for sstate signing, which also takes the lock, was
not measured. The lock only serializes signing that shares a TMPDIR.

Changes in v3:
- Rebase on master. setup_gpg() now returns the gnupg-native bindir
  (02992fd430), so the new tests no longer append usr/bin to it and
  call the native tools by full path. This fixes both autobuilder
  failures.
- Tested with oe-selftest -r signing on current master (all pass,
  including test_signing_packages with package_rpm). With
  gpg_sign.py from master, both new tests fail.

Changes in v2:
- Replace the agent option with a lock, add GPG_SIGN_SERIALIZE and
  selftests.
- The yocto-docs patch is sent separately.

Adarsh Jagadish Kamini (2):
  lib/oe/gpg_sign.py: serialize signing instead of passing agent options
  oeqa: selftest: signing: test parallel signing and GPG_SIGN_SERIALIZE

 meta/classes/sign_ipk.bbclass           |  3 +
 meta/classes/sign_package_feed.bbclass  |  3 +
 meta/classes/sign_rpm.bbclass           |  3 +
 meta/lib/oe/gpg_sign.py                 | 22 +++---
 meta/lib/oeqa/selftest/cases/signing.py | 95 ++++++++++++++++++++++++-
 5 files changed, 114 insertions(+), 12 deletions(-)

